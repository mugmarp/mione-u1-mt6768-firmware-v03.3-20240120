# Mione U1 — MT6768 Factory Firmware (V03.3, 2024-01-20)

**Device:** Mione U1

**Brand:** Mione
**Model:** U1  
**Firmware Version:** V03.3  
**Build Date:** 2024-01-20  
**SoC:** MediaTek MT6768 (Helio G85)  
**Platform:** ALPS K69V1_64 (project `k69v1_64_k419`, kernel 4.19)  
**Storage:** eMMC (14.7 GB USER, 4 MB Boot1/2, 16 MB RPMB)  

**Scope:** This is the factory firmware package, not a full-device dump. It contains no MTK client partition capture. The capture in the separate `mione/` directory is incomplete. The assembly location is not established by these files.

---

## ⚠️ Legal Notice

**This repository contains proprietary firmware blobs.**  
No open-source license applies. Files are provided for **research, backup, and device recovery purposes only**.  
Do not redistribute commercially. Respect MediaTek's and Mione's intellectual property.

---

## Repository Structure

### Factory Firmware Files (small files in Git; large images external)
```
.
├── README.md                      # This file
├── Checksum.ini                   # Factory checksum references (A-slot only; algorithm unverified)
├── MT6768_Android_scatter.txt     # Scatter file (text)
├── MT6768_Android_scatter.xml     # Scatter file (XML)
├── preloader_k69v1_64_k419.bin    # Preloader (512 KB) — Checksum.ini reference: 0xD738
├── lk.img                         # Little Kernel A-slot (1.1 MB) — Checksum.ini reference: 0x90FD
├── lk                             # Little Kernel B-slot (4.7 MB) — no factory checksum
├── boot.img                       # Kernel+ramdisk A-slot (32 MB) — Checksum.ini reference: 0xB1FB
├── boot-debug.img                 # Kernel+ramdisk B-slot (32 MB) — no factory checksum
├── dtbo.img                       # Device tree overlay A-slot image (8 MB) — Checksum.ini reference: 0x3A39
├── vbmeta.img                     # Verified boot A-slot (4 KB) — Checksum.ini reference: 0xE9A1
├── vbmeta_system.img              # Verified boot system A-slot (4 KB) — Checksum.ini reference: 0x732F
├── vbmeta_vendor.img              # Verified boot vendor A-slot (4 KB) — Checksum.ini reference: 0xFFB5
├── tee.img                        # TrustZone OS A-slot (2 MB) — Checksum.ini reference: 0xD627
├── scp.img                        # Sensor processor A-slot (646 KB) — Checksum.ini reference: 0x3377
├── sspm.img                       # Secure processor A-slot (491 KB) — Checksum.ini reference: 0x0CBE
├── spmfw.img                      # Power management A-slot (48 KB) — Checksum.ini reference: 0x54AD
├── md1img.img                     # Modem firmware A-slot (48 MB) — Checksum.ini reference: 0x62C8
├── gz.img                         # GZ partition A-slot (2.7 MB) — Checksum.ini reference: 0x3897
├── logo.bin                       # Boot logo (1.6 MB) — Checksum.ini reference: 0xCE9B
├── userdata.img                   # User data (12 MB sparse) — Checksum.ini reference: 0x06F2
├── database/                      # Modem calibration databases (no factory checksum)
├── googlekey/                     # AVB/DRM keys (no factory checksum)
├── modem_bin/                     # Modem debug ELF + DBs (no factory checksum)
├── mione_U1_device_tree           # device tree mone_U1
├── super.img                      # ⚠️ EXTERNAL — Dynamic partitions (5 GB) — Checksum.ini reference: 0x5454
├── vmlinux                        # ⚠️ EXTERNAL — Kernel debug symbols (300 MB)
└── (No MTK client dumps; separate device capture is not part of this repository)
```

The partition-map column for a device capture refers to the separate, partial MTK client dataset; those files are not part of this factory firmware repository.

---

## ⚠️ External Files (Not in Git)

| File | Size | Location | Checksum.ini reference |
|------|------|----------|-------|
| `super.img` | 4.75 GB | [Google Drive](https://drive.google.com/drive/folders/1VPD7-xCtPLbOV-DWXMMcovXR1gyVf1QG?usp=drive_link) | `0x5454` |
| `vmlinux` | 298.5 MB | [Google Drive](https://drive.google.com/drive/folders/1VPD7-xCtPLbOV-DWXMMcovXR1gyVf1QG?usp=drive_link) | N/A |

**These are excluded from Git** (see `.gitignore`). Download from Google Drive above.

---

## Factory checksum references

`Checksum.ini` identifies its source as SP Flash Tool v5.2052.00 and contains
short hexadecimal checksum references for the listed factory images. I checked
the local images against standard zlib CRC-32 and the values do **not** match;
they must not be described or verified with the ordinary `crc32` command.
The exact MediaTek checksum algorithm has not been independently reproduced,
so treat these as references copied from the supplied `Checksum.ini`, not as
verified checksums. Recompute with the matching MediaTek CheckSum Generate
utility before using them to validate or flash images.

**Scope:** the file lists A-slot factory images only. B-slot images have no
entries in `Checksum.ini`.

```bash
# SHA-256 creates a reproducible local fingerprint; compare it with a
# separately trusted value before relying on it.
sha256sum preloader_k69v1_64_k419.bin
sha256sum boot.img
```

**Note:** SHA-256 output is useful only when compared with a trusted reference.

---

## Partition Map (from Scatter — 52 Partitions)

| Partition | Slot | Factory File | Separate device capture (if present) | Size | Checksum.ini reference | Critical |
|-----------|------|--------------|---------------|------|---------------|----------|
| preloader | — | `preloader_k69v1_64_k419.bin` | — | 512 KB | `0xD738` | Bootloader |
| pgpt | — | (GPT) | `gpt.bin` / `gpt_backup.bin` | 32 KB | — | Partition table |
| proinfo | — | **MISSING** | `proinfo.bin` | 3 MB | — | **IMEI, MAC, SN** |
| misc | — | (none) | `misc.bin` | 512 KB | — | Misc |
| nvcfg | — | **MISSING** | `nvcfg.bin` | 32 MB | — | Modem config |
| nvdata | — | **MISSING** | `nvdata.bin` | 64 MB | — | Modem data |
| nvram | — | **MISSING** | `nvram.bin` | 64 MB | — | **Calibration** |
| persist | — | **MISSING** | `persist.bin` | 48 MB | — | Sensor/Modem |
| protect1 | — | **MISSING** | `protect1.bin` | 8 MB | — | DRM keys |
| protect2 | — | **MISSING** | `protect2.bin` | 8.4 MB | — | DRM keys |
| lk | A | `lk.img` | `lk_a.bin` | 1.1 MB | `0x90FD` | Little Kernel |
| lk | B | `lk` | `lk_b.bin` | 4.7 MB | — | Little Kernel |
| boot | A | `boot.img` | `boot_a.bin` | 32 MB | `0xB1FB` | Kernel |
| boot | B | `boot-debug.img` | `boot_b.bin` | 32 MB | — | Kernel |
| dtbo | A | `dtbo.img` | `dtbo_a.bin` | 8 MB | `0x3A39` | DT overlay |
| vbmeta | A | `vbmeta.img` | `vbmeta_a.bin` | 4 KB | `0xE9A1` | Verified boot |
| vbmeta | B | — | `vbmeta_b.bin` | 4 KB | — | Verified boot |
| vbmeta_system | A | `vbmeta_system.img` | `vbmeta_system_a.bin` | 4 KB | `0x732F` | AVB system |
| vbmeta_system | B | — | `vbmeta_system_b.bin` | 4 KB | — | AVB system |
| vbmeta_vendor | A | `vbmeta_vendor.img` | `vbmeta_vendor_a.bin` | 4 KB | `0xFFB5` | AVB vendor |
| vbmeta_vendor | B | — | `vbmeta_vendor_b.bin` | 4 KB | — | AVB vendor |
| tee | A | `tee.img` | `tee_a.bin` | 2 MB | `0xD627` | TrustZone |
| tee | B | — | `tee_b.bin` | 2 MB | — | TrustZone |
| scp | A | `scp.img` | `scp_a.bin` | 646 KB | `0x3377` | Sensor proc |
| scp | B | — | `scp_b.bin` | 646 KB | — | Sensor proc |
| sspm | A | `sspm.img` | `sspm_a.bin` | 491 KB | `0x0CBE` | Secure proc |
| sspm | B | — | `sspm_b.bin` | 491 KB | — | Secure proc |
| spmfw | A | `spmfw.img` | `spmfw_a.bin` | 48 KB | `0x54AD` | Power mgmt |
| spmfw | B | — | `spmfw_b.bin` | 48 KB | — | Power mgmt |
| md1img | A | `md1img.img` | `md1img_a.bin` | 48 MB | `0x62C8` | Modem |
| md1img | B | — | `md1img_b.bin` | 48 MB | — | Modem |
| super | — | `super.img` (EXTERNAL) | `super.bin` (SKIPPED) | 5 GB | `0x5454` | Dynamic parts |
| userdata | — | `userdata.img` (sparse) | `userdata.bin` (SKIPPED) | 12 MB | `0x06F2` | User data |
| gz | A | `gz.img` | `gz_a.bin` | 2.7 MB | `0x3897` | ? |
| gz | B | — | `gz_b.bin` | 2.7 MB | — | ? |
| logo | — | `logo.bin` | `logo.bin` | 1.6 MB | `0xCE9B` | Boot logo |
| vendor_boot | A | — | `vendor_boot_a.bin` | ~32 MB | — | Vendor boot |
| vendor_boot | B | — | `vendor_boot_b.bin` | ~32 MB | — | Vendor boot |
| init_boot | A | — | `init_boot_a.bin` | ~8 MB | — | Init boot |
| init_boot | B | — | `init_boot_b.bin` | ~8 MB | — | Init boot |
| md_udc | — | **MISSING** | `md_udc.bin` | 23 MB | — | Modem |
| metadata | — | **MISSING** | `metadata.bin` | 32 MB | — | Metadata |
| expdb | — | **MISSING** | `expdb.bin` | 20 MB | — | — |
| boot_para | — | **MISSING** | `boot_para.bin` | 26 MB | — | — |
| flashinfo | — | **MISSING** | `flashinfo.bin` | 16 MB | — | — |
| frp | — | **MISSING** | `frp.bin` | 1 MB | — | FRP |
| sec1 | — | **MISSING** | `sec1.bin` | 2 MB | — | Security |
| seccfg | — | **MISSING** | `seccfg.bin` | 8 MB | — | Security config |
| otp | — | **MISSING** | `otp.bin` | 44 MB | — | OTP |
| gpt / sgpt | — | (GPT) | `gpt.bin` / `gpt_backup.bin` | — | — | GPT |

This package contains factory firmware files only. Scatter entries with `file_name: NONE` are not supplied as factory images. The separate device capture is partial and should be checked partition by partition.

---

## Flashing status

No flashing procedure, button combination, fastboot support, active slot, or
bootloader unlock state has been verified for this handset. The scatter file
describes factory package layout; it is not by itself a safe flashing guide.
Do not use example commands or infer that `fastboot boot` is supported. Before
writing any image, establish a device-specific restore method and confirm the
image, target partition, slot, AVB state, and checksum with the correct tools.

The MTK client capture is a separate, partial device-specific backup. Preserve
that data privately and do not flash its calibration, identity, security, or
key partitions onto another handset.

---

## Device Identity

- **Brand:** Mione
- **Model:** U1
- **Assembly location:** Not established by this firmware package
- **Firmware:** V03.3 (2024-01-20)
- **SoC:** MT6768 Helio G85
- **Platform:** ALPS K69V1_64 (k419 kernel)
- **Project:** `k69v1_64_k419`

---

## External File Storage

| File | Size | Stored At |
|------|------|-----------|
| `super.img` | 4.75 GB | [Google Drive](https://drive.google.com/drive/folders/1VPD7-xCtPLbOV-DWXMMcovXR1gyVf1QG?usp=drive_link) |
| `vmlinux` | 298.5 MB | [Google Drive](https://drive.google.com/drive/folders/1VPD7-xCtPLbOV-DWXMMcovXR1gyVf1QG?usp=drive_link) |

---

## References

- MTK Client: https://github.com/bkerler/mtkclient
- SP Flash Tool: MediaTek official
