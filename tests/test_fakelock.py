#!/usr/bin/env python3
"""Unit tests for fakelock binary (arm64/x86_64) and SELinux CIL/file_contexts patcher."""

from __future__ import annotations

import importlib.util
import shutil
import struct
import subprocess
import tempfile
import unittest
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
PATCHER_PATH = REPO_ROOT / "scripts" / "patches" / "fakelock_patcher.py"
ARM64_BIN = REPO_ROOT / "tools" / "fakelock" / "out" / "fakelock"
X86_64_BIN = REPO_ROOT / "tools" / "fakelock" / "out" / "fakelock-x86_64"
RC_PATH = REPO_ROOT / "templates" / "fakelock" / "fakelock.rc"
CONF_PATH = REPO_ROOT / "templates" / "fakelock" / "fakelock.conf"

PROP_AREA_SIZE = 128 * 1024
PROP_AREA_HDR = 128
PROP_AREA_MAGIC = 0x504F5250
PROP_AREA_VERSION = 0xFC6ED0AB
PROP_VALUE_MAX = 92
PROP_SERIAL_LONG = 1 << 16


def _load_patcher():
    spec = importlib.util.spec_from_file_location("fakelock_patcher", PATCHER_PATH)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def _align4(n: int) -> int:
    return (n + 3) & ~3


def _cmp_prop_name(a: bytes, b: bytes) -> int:
    if len(a) != len(b):
        return -1 if len(a) < len(b) else 1
    return -1 if a < b else (1 if a > b else 0)


class PropAreaBuilder:
    """Minimal byte-accurate Android Bionic prop_area trie builder/reader for tests."""

    def __init__(self, initial_serial: int = 10) -> None:
        self.buf = bytearray(PROP_AREA_SIZE)
        # Root prop_bt at data offset 0 (namelen=0, prop=left=right=children=0) + 92B dirty backup area.
        self.used = _align4(20 + 1)
        self.used = max(self.used, 112)
        self.serial = initial_serial
        self._flush_header()

    def _flush_header(self) -> None:
        struct.pack_into("<IIII", self.buf, 0, self.used, self.serial, PROP_AREA_MAGIC, PROP_AREA_VERSION)

    def _alloc(self, size: int) -> int:
        off = _align4(self.used)
        end = off + _align4(size)
        assert end <= PROP_AREA_SIZE - PROP_AREA_HDR
        self.used = end
        self._flush_header()
        return off

    def _read_bt(self, off: int) -> tuple[int, int, int, int, int, bytes]:
        abs_off = PROP_AREA_HDR + off
        namelen, prop, left, right, children = struct.unpack_from("<IIIII", self.buf, abs_off)
        name = bytes(self.buf[abs_off + 20 : abs_off + 20 + namelen])
        return namelen, prop, left, right, children, name

    def _write_bt_field(self, off: int, field_idx: int, value: int) -> None:
        struct.pack_into("<I", self.buf, PROP_AREA_HDR + off + field_idx * 4, value)

    def _new_bt(self, seg: bytes) -> int:
        off = self._alloc(20 + len(seg) + 1)
        abs_off = PROP_AREA_HDR + off
        struct.pack_into("<IIIII", self.buf, abs_off, len(seg), 0, 0, 0, 0)
        self.buf[abs_off + 20 : abs_off + 20 + len(seg)] = seg
        self.buf[abs_off + 20 + len(seg)] = 0
        return off

    def set(self, name: str, value: str, *, counter: int = 0, flags: int = 0) -> None:
        name_b = name.encode("ascii")
        val_b = value.encode("ascii")
        assert len(val_b) < PROP_VALUE_MAX

        cur_off = 0
        rem = name_b
        while True:
            dot = rem.find(b".")
            seg = rem if dot == -1 else rem[:dot]
            _, _, _, _, child_off, _ = self._read_bt(cur_off)
            if child_off == 0:
                new_off = self._new_bt(seg)
                self._write_bt_field(cur_off, 4, new_off)
                cur_off = new_off
            else:
                node_off = child_off
                while True:
                    _, _, left, right, _, node_name = self._read_bt(node_off)
                    cmp_r = _cmp_prop_name(seg, node_name)
                    if cmp_r == 0:
                        cur_off = node_off
                        break
                    elif cmp_r < 0:
                        if left == 0:
                            new_off = self._new_bt(seg)
                            self._write_bt_field(node_off, 2, new_off)
                            cur_off = new_off
                            break
                        node_off = left
                    else:
                        if right == 0:
                            new_off = self._new_bt(seg)
                            self._write_bt_field(node_off, 3, new_off)
                            cur_off = new_off
                            break
                        node_off = right
            if dot == -1:
                break
            rem = rem[dot + 1 :]

        pi_off = self._alloc(96 + len(name_b) + 1)
        abs_pi = PROP_AREA_HDR + pi_off
        serial = (len(val_b) << 24) | flags | counter
        struct.pack_into("<I", self.buf, abs_pi, serial)
        self.buf[abs_pi + 4 : abs_pi + 4 + len(val_b)] = val_b
        self.buf[abs_pi + 4 + len(val_b)] = 0
        self.buf[abs_pi + 96 : abs_pi + 96 + len(name_b)] = name_b
        self.buf[abs_pi + 96 + len(name_b)] = 0
        self._write_bt_field(cur_off, 1, pi_off)

    def write_to(self, path: Path) -> None:
        path.write_bytes(self.buf)


def _read_prop(path: Path, name: str) -> tuple[int, str, bytes] | None:
    data = path.read_bytes()
    used, _, magic, version = struct.unpack_from("<IIII", data, 0)
    if magic != PROP_AREA_MAGIC or version != PROP_AREA_VERSION:
        return None
    parts = name.encode("ascii").split(b".")
    cur_off = 0
    for seg in parts:
        child_off = struct.unpack_from("<I", data, PROP_AREA_HDR + cur_off + 16)[0]
        if child_off == 0:
            return None
        node_off = child_off
        found = False
        while node_off != 0 and node_off < used:
            namelen, _, left, right, _ = struct.unpack_from("<IIIII", data, PROP_AREA_HDR + node_off)
            node_name = data[PROP_AREA_HDR + node_off + 20 : PROP_AREA_HDR + node_off + 20 + namelen]
            cmp_r = _cmp_prop_name(seg, node_name)
            if cmp_r == 0:
                cur_off = node_off
                found = True
                break
            node_off = left if cmp_r < 0 else right
        if not found:
            return None
    prop_off = struct.unpack_from("<I", data, PROP_AREA_HDR + cur_off + 4)[0]
    if prop_off == 0:
        return None
    abs_pi = PROP_AREA_HDR + prop_off
    serial = struct.unpack_from("<I", data, abs_pi)[0]
    raw_val = data[abs_pi + 4 : abs_pi + 96]
    val_len = serial >> 24
    val_str = raw_val[:val_len].decode("ascii", errors="replace")
    return serial, val_str, raw_val


def _read_global_serial(path: Path) -> int:
    return struct.unpack_from("<I", path.read_bytes(), 4)[0]


def _make_mock_plat_cil() -> str:
    return """(class security (compute_av))
(class capability (dac_override dac_read_search))
(class file (getattr open read write map execute entrypoint execute_no_trans))
(class dir (getattr open read search))
(class process (transition noatsecure rlimitinh siginh sigchld))
(classorder (security capability file dir process))
(sid kernel)
(sidorder (kernel))
(user u)
(role r)
(role object_r)
(userrole u r)
(userrole u object_r)
(sensitivity s0)
(sensitivityorder (s0))
(level low (s0))
(levelrange lowlow (low low))
(userlevel u low)
(userrange u lowlow)
(typeattribute domain)
(typeattribute coredomain)
(typeattribute mlstrustedsubject)
(typeattribute file_type)
(typeattribute exec_type)
(typeattribute system_file_type)
(typeattribute fs_type)
(typeattribute property_type)
(type init)
(type device)
(type properties_device)
(type properties_serial)
(type system_file)
(type bootloader_prop)
(roletype r init)
(roletype object_r device)
(roletype object_r properties_device)
(roletype object_r properties_serial)
(roletype object_r system_file)
(roletype object_r bootloader_prop)
(typeattributeset domain (init))
(typeattributeset file_type (system_file))
(typeattributeset property_type (bootloader_prop))
(sidcontext kernel (u r init lowlow))
(neverallow init file_type (file (execute_no_trans)))
(neverallow init fs_type (file (execute_no_trans)))
(typeattribute not_init)
(typeattributeset not_init (and domain (not init)))
(neverallow not_init property_type (file (write)))
"""


class TestFakeLockPatcher(unittest.TestCase):
    def setUp(self) -> None:
        self.mod = _load_patcher()

    def test_cil_and_file_contexts_idempotent(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            t = Path(td)
            cil = t / "plat_sepolicy.cil"
            cil.write_text(_make_mock_plat_cil(), encoding="utf-8")

            self.assertEqual(self.mod.patch_plat_sepolicy_cil(cil, cil), 1)
            txt1 = cil.read_text(encoding="utf-8")
            self.assertIn("(type fakelock)", txt1)
            self.assertIn("(type fakelock_exec)", txt1)
            self.assertIn("property_type (file (getattr open read write map))", txt1)

            # Second pass is a strict no-op.
            self.assertEqual(self.mod.patch_plat_sepolicy_cil(cil, cil), 0)
            self.assertEqual(cil.read_text(encoding="utf-8"), txt1)

            # Replacing a stale block updates cleanly without duplicating markers.
            stale = txt1.replace("(type fakelock_exec)", "(type fakelock_exec)\n; stale line")
            cil.write_text(stale, encoding="utf-8")
            self.assertEqual(self.mod.patch_plat_sepolicy_cil(cil, cil), 1)
            txt2 = cil.read_text(encoding="utf-8")
            self.assertNotIn("; stale line", txt2)
            self.assertEqual(txt2.count(self.mod.FAKELOCK_BEGIN), 1)

            # file_contexts add, replace wrong label, and idempotency.
            fc = t / "plat_file_contexts"
            fc.write_text("/system/bin/sh u:object_r:shell_exec:s0\n", encoding="utf-8")
            self.assertEqual(self.mod.patch_plat_file_contexts(fc, fc), 1)
            self.assertIn("/system/bin/fakelock u:object_r:fakelock_exec:s0", fc.read_text())
            self.assertEqual(self.mod.patch_plat_file_contexts(fc, fc), 0)

            fc.write_text("/system/bin/fakelock u:object_r:system_file:s0\n", encoding="utf-8")
            self.assertEqual(self.mod.patch_plat_file_contexts(fc, fc), 1)
            self.assertEqual(fc.read_text().strip(), "/system/bin/fakelock u:object_r:fakelock_exec:s0")

    def test_secilc_compiles_patched_cil(self) -> None:
        secilc = shutil.which("secilc")
        if not secilc:
            self.skipTest("secilc not installed")
        with tempfile.TemporaryDirectory() as td:
            t = Path(td)
            cil = t / "plat_sepolicy.cil"
            out_bin = t / "sepolicy"
            cil.write_text(_make_mock_plat_cil(), encoding="utf-8")
            self.mod.patch_plat_sepolicy_cil(cil, cil)
            proc = subprocess.run(
                [secilc, "-m", "-M", "true", "-G", "-N", "-c", "30", str(cil), "-o", str(out_bin), "-f", "/dev/null"],
                capture_output=True,
                text=True,
                check=False,
            )
            self.assertEqual(proc.returncode, 0, msg=f"secilc failed:\n{proc.stderr}\n{proc.stdout}")
            self.assertGreater(out_bin.stat().st_size, 0)

    def test_stage_system_tree(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            t = Path(td)
            cil = t / "plat_sepolicy.cil"
            fc = t / "plat_file_contexts"
            cil.write_text(_make_mock_plat_cil(), encoding="utf-8")
            fc.write_text("/system/bin/sh u:object_r:shell_exec:s0\n", encoding="utf-8")

            fake_bin = t / "fakelock"
            fake_bin.write_bytes(b"\x7fELF")
            stage = t / "stage"

            placed = self.mod.stage_system_tree(
                stage_dir=stage,
                binary_path=fake_bin,
                rc_path=RC_PATH,
                cil_in=cil,
                fc_in=fc,
                conf_path=CONF_PATH,
            )
            self.assertEqual(len(placed), 5)
            self.assertEqual((stage / "system/bin/fakelock").stat().st_mode & 0o777, 0o755)
            self.assertEqual((stage / "system/etc/init/fakelock.rc").stat().st_mode & 0o777, 0o644)
            self.assertTrue((stage / "system/etc/fakelock.conf").is_file())
            self.assertIn("(type fakelock)", (stage / "system/etc/selinux/plat_sepolicy.cil").read_text())
            self.assertIn("/system/bin/fakelock", (stage / "system/etc/selinux/plat_file_contexts").read_text())


class TestFakeLockBinary(unittest.TestCase):
    def _available_runners(self) -> list[tuple[str, list[str]]]:
        runners: list[tuple[str, list[str]]] = []
        if X86_64_BIN.is_file():
            runners.append(("x86_64", [str(X86_64_BIN)]))
        qemu = shutil.which("qemu-aarch64")
        if ARM64_BIN.is_file() and qemu:
            runners.append(("arm64", [qemu, str(ARM64_BIN)]))
        return runners

    def _populate_dir(self, d: Path) -> tuple[Path, Path, Path]:
        serial_f = d / "properties_serial"
        PropAreaBuilder(initial_serial=7).write_to(serial_f)

        area1 = PropAreaBuilder()
        area1.set("ro.boot.flash.locked", "0", counter=0)
        area1.set("ro.boot.verifiedbootstate", "orange", counter=0)
        area1.set("ro.boot.vbmeta.device_state", "unlocked", counter=2)
        area1.set("ro.boot.serialno", "ABCD1234", counter=0)
        area1.set("ro.boot.longprop", "legacy error", counter=0, flags=PROP_SERIAL_LONG)
        f1 = d / "u:object_r:exported_default_prop:s0"
        area1.write_to(f1)

        area2 = PropAreaBuilder()
        area2.set("vendor.boot.verifiedbootstate", "orange", counter=0)
        area2.set("vendor.boot.vbmeta.device_state", "unlocked", counter=0)
        area2.set("ro.secureboot.lockstate", "unlocked", counter=0)
        area2.set("ro.boot.veritymode", "logging", counter=0)
        f2 = d / "u:object_r:vendor_boot_prop:s0"
        area2.write_to(f2)

        return serial_f, f1, f2

    def test_binary_behavior_matrix(self) -> None:
        runners = self._available_runners()
        if not runners:
            self.skipTest("no compiled fakelock binary / qemu-aarch64 available")

        for arch, cmd in runners:
            with self.subTest(arch=arch):
                self._run_suite(cmd)

    def _run_suite(self, base_cmd: list[str]) -> None:
        with tempfile.TemporaryDirectory() as td:
            d = Path(td) / "props"
            d.mkdir()
            serial_f, f1, f2 = self._populate_dir(d)

            # 1) --dry-run modifies nothing.
            r = subprocess.run(base_cmd + ["--dir", str(d), "--dry-run"], capture_output=True, text=True, check=False)
            self.assertEqual(r.returncode, 0, msg=r.stderr)
            self.assertIn("ro.boot.verifiedbootstate=green", r.stdout)
            self.assertEqual(_read_prop(f1, "ro.boot.verifiedbootstate")[1], "orange")
            self.assertEqual(_read_global_serial(serial_f), 7)

            # 2) --minimal --init patches only the 3 core ro.boot.* props with counter=0 and no global bump.
            r = subprocess.run(base_cmd + ["--dir", str(d), "--minimal", "--init", "-v"], capture_output=True, text=True, check=False)
            self.assertEqual(r.returncode, 0, msg=r.stderr)
            s_fl, v_fl, _ = _read_prop(f1, "ro.boot.flash.locked")
            s_vb, v_vb, raw_vb = _read_prop(f1, "ro.boot.verifiedbootstate")
            s_ds, v_ds, _ = _read_prop(f1, "ro.boot.vbmeta.device_state")
            self.assertEqual((v_fl, s_fl), ("1", 1 << 24))
            self.assertEqual((v_vb, s_vb), ("green", 5 << 24))
            self.assertTrue(raw_vb.startswith(b"green\x00\x00"))  # old 'e' zero-wiped
            self.assertEqual((v_ds, s_ds), ("locked", 6 << 24))
            self.assertEqual(_read_prop(f1, "ro.boot.serialno")[1], "ABCD1234")
            self.assertEqual(_read_prop(f2, "vendor.boot.verifiedbootstate")[1], "orange")
            self.assertEqual(_read_global_serial(serial_f), 7)

            # 3) Normal run patches remaining vendor.boot.* + ro.secureboot.lockstate, bumps serials.
            r = subprocess.run(base_cmd + ["--dir", str(d), "-v"], capture_output=True, text=True, check=False)
            self.assertEqual(r.returncode, 0, msg=r.stderr)
            s_vv, v_vv, _ = _read_prop(f2, "vendor.boot.verifiedbootstate")
            self.assertEqual(v_vv, "green")
            self.assertEqual(s_vv & 0xFFFF, 2)  # counter bumped 0 -> 2
            self.assertEqual(_read_prop(f2, "vendor.boot.vbmeta.device_state")[1], "locked")
            self.assertEqual(_read_prop(f2, "ro.secureboot.lockstate")[1], "locked")
            self.assertEqual(_read_prop(f2, "ro.boot.veritymode")[1], "logging")  # not in defaults
            self.assertEqual(_read_global_serial(serial_f), 8)

            # 4) Re-running when already matching is a strict no-op (no serial bump).
            r = subprocess.run(base_cmd + ["--dir", str(d)], capture_output=True, text=True, check=False)
            self.assertEqual(r.returncode, 0)
            self.assertEqual(_read_global_serial(serial_f), 8)

            # 5) --config + CLI override + long-prop skip.
            conf = Path(td) / "extra.conf"
            conf.write_text("# comment\nro.boot.veritymode=enforcing\nro.boot.longprop=short\n", encoding="utf-8")
            r = subprocess.run(
                base_cmd + ["--dir", str(d), "--config", str(conf), "ro.boot.veritymode=disabled"],
                capture_output=True,
                text=True,
                check=False,
            )
            self.assertEqual(r.returncode, 0, msg=r.stderr)
            # CLI overrides config.
            self.assertEqual(_read_prop(f2, "ro.boot.veritymode")[1], "disabled")
            # Long prop untouched (kLongFlag still set).
            s_lp, v_lp, _ = _read_prop(f1, "ro.boot.longprop")
            self.assertTrue(s_lp & PROP_SERIAL_LONG)
            self.assertEqual(v_lp, "legacy error")
            self.assertEqual(_read_global_serial(serial_f), 9)

            # 6) Corrupt / truncated / cyclic files never crash.
            (d / "u:object_r:bad_magic:s0").write_bytes(b"\x00" * 256)
            (d / "u:object_r:bad_used:s0").write_bytes(
                struct.pack("<IIII", 0x7FFFFFFF, 0, PROP_AREA_MAGIC, PROP_AREA_VERSION) + b"\x00" * 256
            )
            cyclic = bytearray(PROP_AREA_SIZE)
            struct.pack_into("<IIII", cyclic, 0, 200, 0, PROP_AREA_MAGIC, PROP_AREA_VERSION)
            struct.pack_into("<IIIII", cyclic, PROP_AREA_HDR + 0, 0, 0, 0, 0, 112)
            struct.pack_into("<IIIII", cyclic, PROP_AREA_HDR + 112, 2, 0, 112, 112, 0)
            cyclic[PROP_AREA_HDR + 112 + 20 : PROP_AREA_HDR + 112 + 23] = b"ro\x00"
            (d / "u:object_r:cyclic:s0").write_bytes(cyclic)

            r = subprocess.run(base_cmd + ["--dir", str(d)], capture_output=True, text=True, check=False)
            self.assertEqual(r.returncode, 0, msg=r.stderr)


if __name__ == "__main__":
    unittest.main()
