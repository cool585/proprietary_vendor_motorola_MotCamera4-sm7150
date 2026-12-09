# Moto Camera 4 — liber (Motorola One Fusion+) build prerequisites

The camera on liber still needs several vendor repos, but `MotCamera-common` and
`MotCameraAI-common` are now **vendored inside the two camera trees**. Clone the
5 repos below into your ROM tree (`<ROM-root>/vendor/motorola/…`) or the build
will fail with missing `vendor/motorola/*` makefiles.

## Final clone set (5 repos)

```bash
# --- must come from the cool585 fork (liber fixes + merged common files) ---

# Patched liber APK + merged MotCamera-common (Camera 4 only):
# MCF tuning fallback, video colour fix, dead AI features hidden
git clone https://github.com/cool585/proprietary_vendor_motorola_MotCamera4-sm7150 \
    -b android-17 vendor/motorola/MotCamera4-sm7150

# Adds %liber to the MotCamera3AI device filter + merged MotCameraAI-common
git clone https://github.com/cool585/proprietary_vendor_motorola_MotCamera3AI-sm7150 \
    -b android-17 vendor/motorola/MotCamera3AI-sm7150

# --- upstream (Deivid21) is fine ---

# Motorola Settings Provider (required by the app)
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotorolaSettingsProvider \
    -b android-17 vendor/motorola/MotorolaSettingsProvider

# Moto Photo Editor
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotoPhotoEditor \
    -b android-17 vendor/motorola/MotoPhotoEditor

# Moto Signature App (signature verification)
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotoSignatureApp \
    -b android-17 vendor/motorola/MotoSignatureApp
```

> The APKs are stored in **Git LFS**. Run `git lfs install` before cloning and
> check that `MotCamera4-liber.apk` is ~178 MB. A 134-byte file is an LFS
> pointer, not the APK.

### Not needed

- **MotCamera-common** — merged into `MotCamera4-sm7150` (Camera 4 packages,
  props, sepolicy and framework JARs are now in that tree).
- **MotCameraAI-common** — merged into `MotCamera3AI-sm7150`.
- **MotCamera2AI** — only used by the `minsk` (Moto G Stylus 2021) target, which
  this fork has removed. Do **not** clone it.
- **MotCamera3** (minsk) — removed entirely (see `motcamera4.mk`).

## Why each one

| Repo | Needed for liber? | Reason |
| --- | --- | --- |
| `MotCamera4-sm7150` | Yes | The app APK + `motcamera4.mk` entry point; owns the merged Camera 4 common files |
| `MotCamera3AI-sm7150` | Yes | `motcamera4.mk` inherits it for `%liber`; owns the merged AI common permission |
| `MotorolaSettingsProvider` | Yes | Inherited unconditionally; app needs it |
| `MotoPhotoEditor` | Yes | Inherited unconditionally |
| `MotoSignatureApp` | Yes | Inherited unconditionally |
| `MotCamera-common` | **Bundled** | Vendored into `MotCamera4-sm7150`; do not clone |
| `MotCameraAI-common` | **Bundled** | Vendored into `MotCamera3AI-sm7150`; do not clone |
| `MotCamera2AI` | **No** | Only the removed `minsk` target used it |

## Device tree wiring

In `device/motorola/liber/device.mk`:

```makefile
# Moto Camera 4
TARGET_MOTCAMERA4 := liber
$(call inherit-product-if-exists, vendor/motorola/MotCamera4-sm7150/motcamera4.mk)
```

See the parent [README](../README.md) for the liber port notes and the full list
of verified working camera modes.
