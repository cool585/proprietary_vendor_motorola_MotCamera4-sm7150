# Motorola Moto Camera 4

<center><img src="https://play-lh.googleusercontent.com/lZdjF6o_NmM8TdH61jW0DUbkF-vfmOtEHNOaFbraMUqo9ZE8A2JqMGLoTesg9aPe2NHA=w416-h235-rw"/></center>


Getting started
---------------

To clone MotCamera4-sm7150 trees, use these commands:

Moto Camera 4 repos:
```
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera4-sm7150.git -b android-16 vendor/motorola/MotCamera4-sm7150
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera-common.git -b android-16 vendor/motorola/MotCamera-common
```

Moto Photo Editor repo: (needed for some MotCamera4 variants)
```
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotoPhotoEditor.git -b android-16 vendor/motorola/MotoPhotoEditor
```

Moto Camera AI repo: (needed for some MotCamera4 variants)
```
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCamera3AI-sm7150.git -b android-15 vendor/motorola/MotCamera3AI-sm7150
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotCameraAI-common.git -b android-15 vendor/motorola/MotCameraAI-common
```

Moto Signature App repo: (needed to update moto apps in Play Store)
```
git clone https://github.com/Deivid-21s-Sources/proprietary_vendor_motorola_MotoSignatureApp.git -b android-16 vendor/motorola/MotoSignatureApp
```

Motorola Settings Provider repo: (this will make the application works)
```
git clone https://gitlab.com/Deivid21/proprietary_vendor_motorola_MotorolaSettingsProvider.git -b android-16 vendor/motorola/MotorolaSettingsProvider
```


Then, find your device in the next list:
----------------------------------------

### Devices list:

- Moto G40 Fusion (hanoi)
- Moto G60 (hanoip)


Then Add this in your device makefile:
----------------------------------------

```
# Moto Camera 4
TARGET_MOTCAMERA4 := {device_codename}

$(call inherit-product, vendor/motorola/MotCamera4-sm7150/motcamera4.mk)
```

Check this [commit](https://github.com/Deivid21/android_device_motorola_dubai/commit/211b978bab18b17636684f6a21985cbd92e9e567) as reference.


Then, just do a build and enjoy! :D
----------------------------------


Any questions? DM me via Telegram: Deivid_21 [@Deivid21Hub](https://t.me/Deivid21Hub)