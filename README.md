# Mione U1 — MT6768 Factory Firmware (V03.3, 2024-01-20)

**Device:** Mione U1 (Uganda)  
**Brand:** Mione (assembled at Mbale Industrial Park, Uganda)  
**Model:** U1  
**Firmware Version:** V03.3  
**Build Date:** 2024-01-20  
**SoC:** MediaTek MT6768 (Helio G85)  
**Platform:** ALPS K69V1_64 (project `k69v1_64_k419`, kernel 4.19)  
**Storage:** eMMC (14.7 GB USER, 4 MB Boot1/2, 16 MB RPMB)  

---

## ⚠️ Legal Notice

**This repository contains proprietary firmware blobs.**  
No open-source license applies. Files are provided for **research, backup, and device recovery purposes only**.  
Do not redistribute commercially. Respect MediaTek's and Mione's intellectual property.

---

## Repository Structure

### Factory Firmware (Sparse Images — In Git)
```
.
├── README.md                      # This file
├── Checksum.ini                   # Factory CRC32 checksums (A-slot only)
├── MT6768_Android_scatter.txt     # Scatter file (text)
├── MT6768_Android_scatter.xml     # Scatter file (XML)
├── preloader_k69v1_64_k419.bin    # Preloader (512 KB) — CRC32: 0xD738
├── lk.img                         # Little Kernel A-slot (1.1 MB) — CRC32: 0x90FD
├── lk                             # Little Kernel B-slot (4.7 MB) — no factory checksum
├── boot.img                       # Kernel+ramdisk A-slot (32 MB) — CRC32: 0xB1FB
├── boot-debug.img                 # Kernel+ramdisk B-slot (32 MB) — no factory checksum
├── dtbo.img                       # Device tree overlay A/B (8 MB) — CRC32: 0x3A39
├── vbmeta.img                     # Verified boot A-slot (4 KB) — CRC32: 0xE9A1
├── vbmeta_system.img              # Verified boot system A-slot (4 KB) — CRC32: 0x732F
├── vbmeta_vendor.img              # Verified boot vendor A-slot (4 KB) — CRC32: 0xFFB5
├── tee.img                        # TrustZone OS A-slot (2 MB) — CRC32: 0xD627
├── scp.img                        # Sensor processor A-slot (646 KB) — CRC32: 0x3377
├── sspm.img                       # Secure processor A-slot (491 KB) — CRC32: 0x0CBE
├── spmfw.img                      # Power management A-slot (48 KB) — CRC32: 0x54AD
├── md1img.img                     # Modem firmware A-slot (48 MB) — CRC32: 0x62C8
├── gz.img                         # GZ partition A-slot (2.7 MB) — CRC32: 0x3897
├── logo.bin                       # Boot logo (1.6 MB) — CRC32: 0xCE9B
├── userdata.img                   # User data (12 MB sparse) — CRC32: 0x06F2
├── database/                      # Modem calibration databases (no factory checksum)
├── googlekey/                     # AVB/DRM keys (no factory checksum)
├── modem_bin/                     # Modem debug ELF + DBs (no factory checksum)
├── super.img                      # ⚠️ EXTERNAL — Dynamic partitions (5 GB) — CRC32: 0x5454
├── vmlinux                        # ⚠️ EXTERNAL — Kernel debug symbols (300 MB)
└── mtk-client-dumps/              # MTK client full partition dumps (see below)
```

### MTK Client Full Partition Dumps (Not in Git — Stored Separately)
```
mtk-client-dumps/
├── proinfo.bin                    # 3 MB — IMEI, MAC, SN (CRITICAL)
├── nvcfg.bin                      # 32 MB — Modem config
├── nvdata.bin                     # 64 MB — Modem data
├── nvram.bin                      # 64 MB — Calibration (CRITICAL)
├── persist.bin                    # 48 MB — Sensor/Modem
├── protect1.bin                   # 8 MB — DRM keys (CRITICAL)
├── protect2.bin                   # 8.4 MB — DRM keys (CRITICAL)
├── seccfg.bin                     # 8 MB — Security config
├── frp.bin                        # 1 MB — Factory reset protection
├── sec1.bin                       # 2 MB — Security
├── otp.bin                        # 44 MB — OTP
├── md_udc.bin                     # 23 MB — Modem
├── metadata.bin                   # 32 MB — Metadata
├── expdb.bin                      # 20 MB
├── boot_para.bin                  # 26 MB
├── flashinfo.bin                  # 16 MB
├── misc.bin                       # 512 KB
├── para.bin                       # 512 KB
├── gpt.bin / gpt_backup.bin       # GPT tables
├── hwparam.json                   # Hardware params
└── All A/B slot partitions (complete):
    ├── vbmeta_a.bin, vbmeta_b.bin
    ├── vbmeta_system_a.bin, vbmeta_system_b.bin
    ├── vbmeta_vendor_a.bin, vbmeta_vendor_b.bin
    ├── boot_a.bin, boot_b.bin
    ├── dtbo_a.bin, dtbo_b.bin
    ├── tee_a.bin, tee_b.bin
    ├── scp_a.bin, scp_b.bin
    ├── sspm_a.bin, sspm_b.bin
    ├── spmfw_a.bin, spmfw_b.bin
    ├── md1img_a.bin, md1img_b.bin
    ├── lk_a.bin, lk_b.bin
    ├── gz_a.bin, gz_b.bin
    ├── vendor_boot_a.bin, vendor_boot_b.bin
    ├── init_boot_a.bin, init_boot_b.bin
    ├── dtbo_a.bin, dtbo_b.bin
    └── logo.bin
```

---

## ⚠️ External Files (Not in Git)

| File | Size | Location | CRC32 |
|------|------|----------|-------|
| `super.img` | 4.75 GB | [Google Drive](https://drive.google.com/drive/folders/1VPD7-xCtPLbOV-DWXMMcovXR1gyVf1QG?usp=drive_link) | `0x5454` |
| `vmlinux` | 298.5 MB | [Google Drive](https://drive.google.com/drive/folders/1VPD7-xCtPLbOV-DWXMMcovXR1gyVf1QG?usp=drive_link) | N/A |

**These are excluded from Git** (see `.gitignore`). Download from Google Drive above.

---

## Checksums (CRC32 from Factory `Checksum.ini`)

**Format:** CRC32 (hex) as provided by MediaTek SP Flash Tool v5.2052.00  
**Scope:** A-slot partitions only (factory default). B-slot images (`boot-debug.img`, `lk`, etc.) have **no factory checksums**.

### Verification Commands

```bash
# CRC32 (matches Checksum.ini format)
crc32 preloader_k69v1_64_k419.bin    # → D738
crc32 vbmeta.img                     # → E9A1
crc32 vbmeta_system.img              # → 732F
crc32 vbmeta_vendor.img              # → FFB5
crc32 md1img.img                     # → 62C8
crc32 spmfw.img                      # → 54AD
crc32 scp.img                        # → 3377
crc32 sspm.img                       # → 0CBE
crc32 gz.img                         # → 3897
crc32 lk.img                         # → 90FD
crc32 boot.img                       # → B1FB
crc32 dtbo.img                       # → 3A39
crc32 tee.img                        # → D627
crc32 logo.bin                       # → CE9B
crc32 userdata.img                   # → 06F2
crc32 super.img                      # → 5454 (external file)

# SHA256 (for stronger verification)
sha256sum preloader_k69v1_64_k419.bin
sha256sum boot.img
# etc.
```

**Note:** Only A-slot partitions have factory CRC32s. B-slot files (`boot-debug.img`, `lk` second file, etc.) must be verified by SHA256 against a known-good source.

---

## Partition Map (from Scatter — 52 Partitions)

| Partition | Slot | Factory File | MTK Dump File | Size | Factory CRC32 | Critical |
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
| dtbo | A/B | `dtbo.img` | `dtbo_a.bin` / `dtbo_b.bin` | 8 MB | `0x3A39` | DT overlay |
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

**Factory dump has 18 files covering ~19 partitions (A-slot mostly).**  
**MTK client dump has 51 files covering ALL 52 scatter partitions** (except userdata/super skipped due to size).

---

## Checksums (CRC32 from Factory `Checksum.ini`)

**Format:** CRC32 (hex) from MediaTek SP Flash Tool v5.2052.00  
**Scope:** A-slot partitions only. B-slot images have **no factory checksums**.

### Verification Commands

```bash
# CRC32 (matches Checksum.ini format)
crc32 preloader_k69v1_64_k419.bin    # → D738
crc32 vbmeta.img                     # → E9A1
crc32 vbmeta_system.img              # → 732F
crc32 vbmeta_vendor.img              # → FFB5
crc32 md1img.img                     # → 62C8
crc32 spmfw.img                      # → 54AD
crc32 scp.img                        # → 3377
crc32 sspm.img                       # → 0CBE
crc32 gz.img                         # → 3897
crc32 lk.img                         # → 90FD
crc32 boot.img                       # → B1FB
crc32 dtbo.img                       # → 3A39
crc32 tee.img                        # → D627
crc32 logo.bin                       # → CE9B
crc32 userdata.img                   # → 06F2
crc32 super.img                      # → 5454 (external file)

# SHA256 (for stronger verification)
sha256sum preloader_k69v1_64_k419.bin
sha256sum boot.img
# etc.
```

**Note:** Only A-slot partitions have factory CRC32s. B-slot files must be verified by SHA256 against a known-good source.

---

## Flashing Instructions

### Method 1: SP Flash Tool (Factory Images)
1. Install SP Flash Tool (Linux/Windows)
2. Load `MT6768_Android_scatter.txt`
3. Select partitions to flash (only those with files)
4. **Download Only** mode for: preloader, lk, boot, dtbo, vbmeta*, tee, scp, sspm, spmfw, md1img, super, logo, gz
5. Connect device in **BROM mode** (power off → Vol Up + Power → USB)

### Method 2: MTK Client (Partition-Level)
```bash
# Activate venv
source ~/.venv/mtkclient/bin/activate

# Full backup (RECOMMENDED FIRST)
mtk rl /path/to/backup/

# Flash single partition
mtk w boot /path/to/boot.img

# Flash preloader (DANGEROUS - can hard brick)
mtk w preloader /path/to/preloader_k69v1_64_k419.bin
```

### Method 3: Fastboot (for boot/dtbo/vbmeta)
```bash
fastboot flash boot_a boot.img
fastboot flash dtbo_a dtbo.img
fastboot flash vbmeta_a vbmeta.img
```

---

## Critical Warnings

1. **Preloader = Hard Brick Risk** — Only flash if absolutely necessary. Test with `mtk r preloader backup.bin` first.
2. **VBMeta Mismatch = Bootloop** — Always flash matching `vbmeta`, `vbmeta_system`, `vbmeta_vendor` together.
3. **Super.img = Dynamic Partitions** — Contains system/vendor/product/odm. Flash entire super.img or use `fastbootd` for dynamic partitions.
4. **Protect Partitions** — `protect1/2` contain DRM keys. Losing them = no Widevine L1.
5. **Proinfo** — Contains IMEI/MAC/SN. **Never flash another device's proinfo.**
6. **B-slot images** — No factory checksums. Verify via SHA256 against known-good source.

---

## Device Entry Modes

| Mode | Button Combo | Use Case |
|------|--------------|----------|
| **BROM** | Power off → Hold Vol Up + Power → USB | SP Flash Tool, MTK client (full access) |
| **Preloader** | Power off → No buttons → USB | MTK client (partition read/write) |
| **Fastboot** | Power + Vol Down | Fastboot flashing (boot/dtbo/vbmeta) |
| **Recovery** | Power + Vol Up | Factory reset, OTA |

---

## MTK Client Complete Backup (Recommended)

```bash
source ~/.venv/mtkclient/bin/activate
mtk rl ./complete-backup-$(date +%F)/
```

This dumps **ALL partitions** including missing ones (proinfo, nvram, nvdata, nvcfg, persist, protect1/2, plus A/B slots).

---

## Device Identity

- **Brand:** Mione (Uganda)
- **Model:** U1
- **Assembly:** Mbale Industrial Park, Uganda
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
