# Motorola Moto Camera 4 for sm7150

<p align="center">
  <img src="https://play-lh.googleusercontent.com/C7-93qnLZBbZSe0geh2tIalXLzyBoiq0pAnHLxDyC3Z96Sipfis9hzGJ-OSeZ9kwSO_qttNyvzSkoTaSvq-n=w416-h235-rw" alt="Moto Camera 4"/>
</p>

<p align="center">
  Prebuilt Moto Camera 4 (and Moto Camera 3) for custom ROMs on Motorola <b>sdmmagpie</b> (SM6150/SM7150) devices.
</p>

---

## ⚖️ Disclaimer & License

All proprietary files (APKs, libraries and other prebuilt binaries) included in this repository are the property of **Motorola Mobility LLC**. They are shared solely for personal, non-commercial use by the custom ROM community. This project is not affiliated with, endorsed by, or sponsored by Motorola Mobility LLC or Lenovo, and **must not be used for any commercial or profit-making purpose**.

The build files and scripts in this repository (makefiles, configuration files, etc.) are licensed under the **Apache License, Version 2.0**. You may obtain a copy of the license at:

```
http://www.apache.org/licenses/LICENSE-2.0
```

Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License for the specific language governing permissions and limitations under the License.

---

## 📋 Table of contents

- [Disclaimer & License](#%EF%B8%8F-disclaimer--license)
- [Supported devices](#-supported-devices)
- [Cloning the repos](#-cloning-the-repos)
- [Device tree setup](#%EF%B8%8F-device-tree-setup)
- [Build](#-build)
- [Support](#-support)

---

## 📱 Supported devices

### Moto Camera 4

| Device                 | Codename |
| ---------------------- | -------- |
| Moto G40 Fusion        | `hanoi`  |
| Moto G60               | `hanoip` |
| Motorola One Fusion+   | `liber`  |

### Moto Camera 3

| Device               | Codename |
| -------------------- | -------- |
| Moto G Stylus (2021) | `minsk`  |

> Your device isn't listed? Feel free to reach out (see [Support](#-support)).

---

## 🔧 liber (Motorola One Fusion+) port notes

This fork adds and fixes Moto Camera 4 (`com.motorola.camera3`, 9.0.18.68) for the
**Motorola One Fusion+ (`liber`, SM7150, Android 17)**. The `liber/MotCamera4-liber.apk`
prebuilt is patched for this device:

- **MCF tuning-provider fallback** — the Motorola IQ tuning provider
  (`com.motorola.imagertuning.content`) isn't present on the liber build, so
  `McfUtil.readTuningMcfConfig()` was patched to fall back to the bundled
  `mcf_config_liber` asset. Without it, MCF reported `missing JSON value: liber`
  and the viewfinder/photo came out **black**.
- **Video colour fix** — `ZOOM_BLENDING_VIDEO` was removed from `app_feature_liber`.
  Normal video was routed through the `ZOOM_BLENDING` logical camera whose AWB is
  broken on liber (cyan cast); it now uses the direct main sensor, matching
  slow-motion's correct colour.
- **Dead AI features hidden** (they need the MCF ML framework / neural models,
  which do not initialise on this A17 build — `Mcf is not Inception capable`,
  `SCENE_DETECTION model not loaded`):
  - `AUTO_SMILE_CAPTURE`, `GESTURE_CAPTURE`, `SMART_COMPOSITION`,
    `GOOGLE_AR_STICKERS_V2` removed from `app_feature_liber`.
  - Shot Optimisation (`AI_SCENE_DETECTION`) hidden via a smali patch to the
    `GeneralSettingsFragment` toggle-visibility chain.
  - Low Light AI is kept (ArcSoft AILS path, not the broken neural ML).
- All camera modes verified working on liber: Photo, Video, Portrait, Pro,
  Slow-motion, Cutout, Spot Colour, Night Vision, Cinemagraph, Panorama,
  Group Selfie (popup motor), Ultra-Res, Scan, Timelapse, Dual capture.

The Dolby Codec2 boot-crash guard (`zz-dolby-media-c2-delay.rc`, overriding the
HAL to `class late_start`) lives in the **device tree**
(`android_device_motorola_liber`), not here.

> A live KernelSU module (`motcamera4-liber-a17`) is also used for on-device
> testing; it installs the same patched APK to `/data/app` plus the required
> permission/framework overlays.

---

## 📦 Cloning the repos

All repos use the `android-17` branch. Run these commands from the root of your ROM source.

> **liber users:** clone this repo from the fork that carries the liber fixes:
> `https://github.com/cool585/proprietary_vendor_motorola_MotCamera4-sm7150.git`
> (the upstream GitLab URLs below do not include the liber patched APK).

### Required

```bash
# Moto Camera
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera4-sm7150.git -b android-17 vendor/motorola/MotCamera4-sm7150

git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera-common.git -b android-17 vendor/motorola/MotCamera-common

# Motorola Settings Provider (required for the app to work)
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotorolaSettingsProvider.git -b android-17 vendor/motorola/MotorolaSettingsProvider

# Moto Photo Editor
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotoPhotoEditor.git -b android-17 vendor/motorola/MotoPhotoEditor

# Moto Camera AI
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera2AI.git -b android-17 vendor/motorola/MotCamera2AI

git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera3AI-sm7150.git -b android-17 vendor/motorola/MotCamera3AI-sm7150

git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCameraAI-common.git -b android-17 vendor/motorola/MotCameraAI-common

# Moto Signature App
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotoSignatureApp.git -b android-17 vendor/motorola/MotoSignatureApp
```
---

## ⚙️ Device tree setup

Add the matching block to your device makefile (e.g. `device.mk`), replacing `<codename>` with your device's codename from the tables above.

**Moto Camera 4 devices:**

```makefile
# Moto Camera 4
TARGET_MOTCAMERA4 := <codename>

$(call inherit-product, vendor/motorola/MotCamera4-sm7150/motcamera4.mk)
```

**Moto Camera 3 devices:**

```makefile
# Moto Camera 3
TARGET_MOTCAMERA3 := <codename>

$(call inherit-product, vendor/motorola/MotCamera4-sm7150/motcamera4.mk)
```

> [!NOTE]
> Both variants inherit the same `motcamera4.mk`; the `TARGET_MOTCAMERA*` flags select which camera gets built.

See this [commit](https://github.com/Evolution-X-Devices/device_motorola_bangkk/commit/49025e7626cb2057be25acb57bee4795aeb74798) for a reference implementation.

---

## 🔨 Build

Build your ROM as usual — that's it. Enjoy! 😄

---

## 💬 Support

Questions or issues? Reach me on Telegram:

- Group: [@Deivid21Hub](https://t.me/Deivid21Hub)

---

```

SPDX-FileCopyrightText: The Android Open Source Project

SPDX-License-Identifier: Apache-2.0

```
