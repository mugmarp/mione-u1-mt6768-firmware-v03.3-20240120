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
├── userdata.img                   # User data (12 MB) — CRC32: 0x06F2
├── database/                      # Modem calibration databases (no factory checksum)
├── googlekey/                     # AVB/DRM keys (no factory checksum)
├── modem_bin/                     # Modem debug ELF + DBs (no factory checksum)
├── super.img                      # ⚠️ EXTERNAL — Dynamic partitions (5 GB) — CRC32: 0x5454
├── vmlinux                        # ⚠️ EXTERNAL — Kernel debug symbols (300 MB)
└── mtk-client-dumps/              # (Optional) MTK client partition dumps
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

## Partition Map (from Scatter)

| Partition | Slot | File in Repo | Size | In Git | Factory CRC32 | Critical |
|-----------|------|--------------|------|--------|---------------|----------|
| preloader | — | `preloader_k69v1_64_k419.bin` | 512 KB | ✅ | `0xD738` | Bootloader |
| pgpt | — | (GPT, not a file) | 32 KB | — | — | Partition table |
| proinfo | — | **MISSING** | 3 MB | — | — | **IMEI, MAC, SN** |
| misc | — | (none) | 512 KB | — | — | Misc |
| nvcfg | — | **MISSING** | 32 MB | — | — | Modem config |
| nvdata | — | **MISSING** | 64 MB | — | — | Modem data |
| nvram | — | **MISSING** | 64 MB | — | — | **Calibration** |
| persist | — | **MISSING** | 48 MB | — | — | Sensor/Modem |
| protect1 | — | **MISSING** | 8 MB | — | — | DRM keys |
| protect2 | — | **MISSING** | 8 MB | — | — | DRM keys |
| lk | A | `lk.img` | 1.1 MB | ✅ | `0x90FD` | Little Kernel |
| lk | B | `lk` | 4.7 MB | ✅ | — | Little Kernel |
| boot | A | `boot.img` | 32 MB | ✅ | `0xB1FB` | Kernel |
| boot | B | `boot-debug.img` | 32 MB | ✅ | — | Kernel |
| dtbo | A/B | `dtbo.img` | 8 MB | ✅ | `0x3A39` | DT overlay |
| vbmeta | A | `vbmeta.img` | 4 KB | ✅ | `0xE9A1` | Verified boot |
| vbmeta | B | (same file) | 4 KB | ✅ | — | Verified boot |
| vbmeta_system | A | `vbmeta_system.img` | 4 KB | ✅ | `0x732F` | AVB system |
| vbmeta_vendor | A | `vbmeta_vendor.img` | 4 KB | ✅ | `0xFFB5` | AVB vendor |
| tee | A | `tee.img` | 2 MB | ✅ | `0xD627` | TrustZone |
| scp | A | `scp.img` | 646 KB | ✅ | `0x3377` | Sensor proc |
| sspm | A | `sspm.img` | 491 KB | ✅ | `0x0CBE` | Secure proc |
| spmfw | A | `spmfw.img` | 48 KB | ✅ | `0x54AD` | Power mgmt |
| md1img | A | `md1img.img` | 48 MB | ✅ | `0x62C8` | Modem |
| super | — | `super.img` (EXTERNAL) | 5 GB | ❌ | `0x5454` | Dynamic parts |
| userdata | — | `userdata.img` | 12 MB | ✅ | `0x06F2` | User data |
| gz | A | `gz.img` | 2.7 MB | ✅ | `0x3897` | ? |
| logo | — | `logo.bin` | 1.6 MB | ✅ | `0xCE9B` | Boot logo |

**MISSING from factory dump (device-specific, need MTK client):**
- `proinfo` (IMEI, WiFi MAC, BT MAC, Serial)
- `nvram`, `nvdata`, `nvcfg` (Modem calibration)
- `persist` (Sensor/Modem persistent data)
- `protect1`, `protect2` (DRM/Widevine keys)
- `md_udc`, `sec1`, `seccfg`, `frp` (Modem/Security)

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
