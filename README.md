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

| Device          | Codename |
| --------------- | -------- |
| Moto G40 Fusion | `hanoi`  |
| Moto G60        | `hanoip` |

### Moto Camera 3

| Device               | Codename |
| -------------------- | -------- |
| Moto G Stylus (2021) | `minsk`  |

> Your device isn't listed? Feel free to reach out (see [Support](#-support)).

---

## 📦 Cloning the repos

All repos use the `android-17` branch. Run these commands from the root of your ROM source.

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
