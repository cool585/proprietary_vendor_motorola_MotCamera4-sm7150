# Moto Camera 4 — liber (Motorola One Fusion+) build prerequisites

The camera on liber is **not** a single repo. `MotCamera4-sm7150/motcamera4.mk`
unconditionally inherits several vendor repos, and the liber path
(`TARGET_MOTCAMERA4 := liber`) pulls two more transitively. Clone **all of the
following** into your ROM tree (`<ROM-root>/vendor/motorola/…`) or the build will
fail with missing `vendor/motorola/*` makefiles.

## Final clone set (6 repos)

```bash
# --- must come from the cool585 fork (has the liber fixes) ---

# Patched liber APK: MCF tuning fallback, video colour fix, dead AI features hidden
git clone https://github.com/cool585/proprietary_vendor_motorola_MotCamera4-sm7150 \
    -b android-17 vendor/motorola/MotCamera4-sm7150

# Adds %liber to the MotCamera3AI device filter (upstream lacks it)
git clone https://github.com/cool585/proprietary_vendor_motorola_MotCamera3AI-sm7150 \
    -b android-17 vendor/motorola/MotCamera3AI-sm7150

# --- upstream (Deivid21) is fine ---

# Moto Camera common (buffers/tuning schema, inherited by motcamera4.mk)
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera-common \
    -b android-17 vendor/motorola/MotCamera-common

# Moto Camera AI common (transitive dep of MotCamera3AI-sm7150)
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCameraAI-common \
    -b android-17 vendor/motorola/MotCameraAI-common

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

### Not needed

- **MotCamera2AI** — only used by the `minsk` (Moto G Stylus 2021) target, which
  this fork has removed. Do **not** clone it.
- **MotCamera3** (minsk) — removed entirely (see `motcamera4.mk`).

## Why each one

| Repo | Needed for liber? | Reason |
| --- | --- | --- |
| `MotCamera4-sm7150` | Yes | The app APK + `motcamera4.mk` entry point |
| `MotCamera3AI-sm7150` | Yes | `motcamera4.mk` inherits it for `%liber` |
| `MotCamera-common` | Yes | `common.mk` inherited unconditionally |
| `MotCameraAI-common` | Yes | Inherited by `MotCamera3AI-sm7150/motcamera3ai.mk` |
| `MotorolaSettingsProvider` | Yes | Inherited unconditionally; app needs it |
| `MotoPhotoEditor` | Yes | Inherited unconditionally |
| `MotoSignatureApp` | Yes | Inherited unconditionally |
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
