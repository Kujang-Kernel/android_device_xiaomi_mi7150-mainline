# Kujang x — Sweet Mainline (Linux 6.18 / LineageOS 24 = Android 17) BRINGUP WIP

Berdasarkan `LineageOS/android_device_xiaomi_mi7150-mainline@lineage-24.0`
(fork: `Kujang-Kernel/android_device_xiaomi_mi7150-mainline`).

## Status
- [x] Fork device tree LineageOS + aktifkan `lineage_sweet_mainline` di `AndroidProducts.mk`
- [x] Scaffold `sweet_mainline/` (1080x2400, density 352, super 9.126.805.504 B, fstab/init/firmware)
- [ ] `sweet_mainline/socinfo/` (WAJIB: bukan salinan davinci — lihat `sweet_mainline/socinfo-README.txt`)
- [ ] `vendor/xiaomi/sweet` dari `sm7150-mainline/firmware-xiaomi-sweet` (130 MB, 555 file)
- [ ] Kernel `sm7150-mainline/linux` + patch Android (lihat bawah)
- [ ] U-Boot `sm7150-mainline/u-boot` ke boot + `fastboot erase dtbo`
- [ ] Build `lunch lineage_sweet_mainline-userdebug && mka bacon` + uji boot

## Repo wajib (manifest)
| Path | Source | Branch |
|---|---|---|
| `device/xiaomi/mi7150-mainline` | `Kujang-Kernel/android_device_xiaomi_mi7150-mainline` | `lineage-24.0` |
| `kernel/mainline/sm7150-mainline` | `sm7150-mainline/linux` | `v6.18.0` (baseline) / `v7.2` (README LineageOS) |
| `vendor/xiaomi/sweet` | ekstrak `sm7150-mainline/firmware-xiaomi-sweet` | - |
| `device/mainline/qcom-common` | `LineageOS/android_device_mainline_qcom-common` | `lineage-24.0` |
| `device/mainline/common` | LineageOS | `lineage-24.0` |
| `device/virt/virtio_arm64` | LineageOS | `lineage-24.0` |
| `kernel/mainline/configs` | LineageOS | `lineage-24.0` |
| `prebuilts/bootmgr` | LineageOS | `lineage-24.0` |

## Patch kernel WAJIB (dari README LineageOS)
1. `ANDROID: usb: gadget: configfs: Add Uevent to notify userspace`
   https://android.googlesource.com/kernel/common-patches/+/refs/heads/main-kernel/android-mainline/ANDROID-usb-gadget-configfs-Add-Uevent-to-notify-userspace.patch
2. `ANDROID: mm/memfd-ashmem-shim: Introduce shim layer`
   https://android.googlesource.com/kernel/common-patches/+/refs/heads/main-kernel/android-mainline/ANDROID-mm-memfd-ashmem-shim-Introduce-shim-layer.patch
3. `ANDROID: mm: shmem: Use memfd-ashmem-shim ioctl handler`
   https://android.googlesource.com/kernel/common-patches/+/refs/heads/main-kernel/android-mainline/ANDROID-mm-shmem-Use-memfd-ashmem-shim-ioctl-handler.patch
4. Di `mm/Kconfig`, pada `MEMFD_ASHMEM_SHIM`, **hapus dependensi `ASHMEM_C`**.
5. Patch LineageOS `jniClatCoordinator: Do not crash on BPF SELinux context mismatch`
   https://review.lineageos.org/c/LineageOS/android_packages_modules_Connectivity/+/494663 (wajib v7.2+)

Kernel config: `defconfig efi.config sm7150.config` + fragment `kernel/mainline/configs`.
Di `sm7150.config` sweet sudah aktif: `CONFIG_DRM_PANEL_SAMSUNG_AMS667YR01=y`, `CONFIG_SND_SOC_AW88261=m`,
dan `sm7150-xiaomi-sweet.dts` sudah ada sejak `v6.18.0`.

## Flash (HANYA di perangkat uji / slot cadangan, setelah backup penuh!)
1. `fastboot erase dtbo`
2. `fastboot flash boot <u-boot build untuk sweet>` (dari `sm7150-mainline/u-boot/releases`)
3. Flash rootfs Android 17 hasil build, atau boot image kernel 6.18.

## Catatan
- Ini **Linux mainline**, BUKAN Kujang 4.14: tidak ada KSU/SUSFS, MiuiCamera/Leica, 90Hz DTBO, DC dimming, atau fast-charge 6 A.
- Charging (`WIP smb5`), kamera (`WIP cam`), audio (`WIP WCD`) di upstream masih WIP.
- Backup penuh ada di `/sdcard/Download/TermuxBackup-20261222/`.
