#!/usr/bin/env python3
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts" / "patches"))
import hyperht_extras


class TestHyperhtExtras(unittest.TestCase):
    def test_apply_and_idempotent(self):
        with tempfile.TemporaryDirectory() as tmp:
            r = Path(tmp)
            (r / "system").mkdir(parents=True)
            (r / "system/build.prop").write_text("ro.product.device=annibale\n")
            (r / "system_ext/etc").mkdir(parents=True)
            (r / "system_ext/etc/build.prop").write_text("ro.miui.ui.version=4\n")
            (r / "system_ext/etc/cust_prop_white_keys_list").write_text("ro.facebook.partnerid")
            (r / "product/overlay").mkdir(parents=True)
            (r / "product/overlay/MiuiPOCOLockscreenOverlay.apk").write_bytes(b"x")
            (r / "product/overlay/KeepOverlay.apk").write_bytes(b"x")
            (r / "vendor/etc").mkdir(parents=True)
            (r / "vendor/etc/fstab.qcom").write_text(
                "overlay /product/app overlay ro,lowerdir=/mnt/vendor/mi_ext/product/app/:/product/app check,nofail\n"
                "/dev/block/by-name/userdata /data f2fs noatime,inlinecrypt,quota latemount,fileencryption=aes-256-xts,metadata_encryption=aes-256-xts\n"
            )
            s1 = hyperht_extras.apply(r)
            self.assertEqual(s1["overlays_dropped"], 1)
            self.assertTrue((r / "product/overlay/KeepOverlay.apk").exists())
            self.assertIn("persist.sys.background_blur_supported=true", (r / "system/build.prop").read_text())
            self.assertIn("ro.boot.verifiedbootstate", (r / "system_ext/etc/cust_prop_white_keys_list").read_text())
            fstab = (r / "vendor/etc/fstab.qcom").read_text()
            self.assertNotIn("mi_ext", fstab)
            self.assertNotIn("fileencryption", fstab)
            self.assertNotIn("inlinecrypt", fstab)
            s2 = hyperht_extras.apply(r)
            self.assertTrue(all(v == 0 for v in s2.values()), s2)


if __name__ == "__main__":
    unittest.main()
