#!/usr/bin/env python3
"""MIUISecurityCenterGlobal battery-health patch (HyperHT reference).

Diffing HyperHT vs STOCK MIUISecurityCenterGlobal.apk (annibale
OS4.0.2.0, 2026-12-29) shows one functional change, in
com/miui/powercenter/nightcharge/ChargeProtectFragment: it reads
/sys/class/power_supply/battery/{charge_full,charge_full_design,
cycle_count} and shows capacity in mAh, temperature in °C, using the
reference_battery_charge_full{,_design} preference keys. The rest of
the apk is re-obfuscation noise.

This patcher verifies the anchor class/keys exist in a decompiled
tree and reports whether the HyperHT change is already present; the
smali injection itself is version-specific and must be ported from
the HyperHT ChargeProtectFragment when anchors differ.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ANCHOR = "com/miui/powercenter/nightcharge/ChargeProtectFragment.smali"
MARKERS = ["charge_full_design", "cycle_count", "reference_battery_charge_full"]


def check(root: Path) -> int:
    hits = list(root.rglob("ChargeProtectFragment.smali"))
    if not hits:
        print("[securitycenter] ChargeProtectFragment.smali not found", file=sys.stderr)
        return 1
    text = hits[0].read_text(encoding="utf-8", errors="ignore")
    present = [m for m in MARKERS if m in text]
    print(f"[securitycenter] anchor={hits[0]} markers={present}")
    if len(present) == len(MARKERS):
        print("[securitycenter] battery-health already present (HyperHT)")
        return 0
    print(
        "[securitycenter] battery-health missing; port the HyperHT "
        "ChargeProtectFragment battery block for this version",
        file=sys.stderr,
    )
    return 2


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--dir", required=True, help="apktool decompile dir")
    return check(Path(ap.parse_args().dir))


if __name__ == "__main__":
    sys.exit(main())
