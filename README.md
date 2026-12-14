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
├── Checksum.ini                   # Original checksums
├── MT6768_Android_scatter.txt     # Scatter file (text)
├── MT6768_Android_scatter.xml     # Scatter file (XML)
├── preloader_k69v1_64_k419.bin    # Preloader (512 KB)
├── lk.img / lk                    # Little Kernel (A/B)
├── boot.img / boot-debug.img      # Kernel + ramdisk (A/B, 32 MB)
├── dtbo.img                       # Device tree overlay (A/B, 8 MB)
├── vbmeta.img                     # Verified boot (A/B, 4 KB)
├── vbmeta_system.img              # Verified boot system (A/B, 4 KB)
├── vbmeta_vendor.img              # Verified boot vendor (A/B, 4 KB)
├── tee.img                        # TrustZone OS (A/B, 2 MB)
├── scp.img                        # Sensor processor (A/B, 646 KB)
├── sspm.img                       # Secure processor (A/B, 491 KB)
├── spmfw.img                      # Power management (A/B, 48 KB)
├── md1img.img                     # Modem firmware (A/B, 48 MB)
├── dtbo.img                       # Device tree overlay (8 MB)
├── gz.img                         # GZ partition (A/B, 2.7 MB)
├── logo.bin                       # Boot logo (1.6 MB)
├── super.img                      # Dynamic partitions (5 GB)
├── userdata.img                   # User data (12 MB)
├── vmlinux                        # Kernel debug symbols (300 MB)
├── database/                      # Modem calibration databases
├── googlekey/                     # AVB/DRM keys
├── modem_bin/                     # Modem debug ELF + DBs
└── mtk-client-dumps/              # (Optional) MTK client partition dumps
```

---

## Partition Map (from Scatter)

| Partition | Slot | File | Size | Downloadable | Critical |
|-----------|------|------|------|--------------|----------|
| preloader | — | `preloader_k69v1_64_k419.bin` | 512 KB | Yes | Bootloader |
| pgpt | — | (GPT) | 32 KB | No | Partition table |
| proinfo | — | **MISSING** | 3 MB | No | **IMEI, MAC, SN** |
| misc | — | (none) | 512 KB | No | Misc |
| nvcfg | — | **MISSING** | 32 MB | No | Modem config |
| nvdata | — | **MISSING** | 64 MB | No | Modem data |
| nvram | — | **MISSING** | 64 MB | No | **Calibration** |
| persist | — | **MISSING** | 48 MB | No | Sensor/Modem |
| protect1 | — | **MISSING** | 8 MB | No | DRM keys |
| protect2 | — | **MISSING** | 8 MB | No | DRM keys |
| lk | A/B | `lk.img` / `lk` | 1.1/4.7 MB | Yes | Little Kernel |
| boot | A/B | `boot.img` / `boot-debug.img` | 32 MB | Yes | Kernel |
| dtbo | A/B | `dtbo.img` | 8 MB | Yes | DT overlay |
| vbmeta | A/B | `vbmeta.img` | 4 KB | Yes | Verified boot |
| vbmeta_system | A/B | `vbmeta_system.img` | 4 KB | Yes | AVB system |
| vbmeta_vendor | A/B | `vbmeta_vendor.img` | 4 KB | Yes | AVB vendor |
| tee | A/B | `tee.img` | 2 MB | Yes | TrustZone |
| scp | A/B | `scp.img` | 646 KB | Yes | Sensor proc |
| sspm | A/B | `sspm.img` | 491 KB | Yes | Secure proc |
| spmfw | A/B | `spmfw.img` | 48 KB | Yes | Power mgmt |
| md1img | A/B | `md1img.img` | 48 MB | Yes | Modem |
| super | — | `super.img` | 5 GB | Yes | Dynamic parts |
| userdata | — | `userdata.img` | 12 MB | Yes | User data |
| gz | A/B | `gz.img` | 2.7 MB | Yes | ? |
| logo | — | `logo.bin` | 1.6 MB | Yes | Boot logo |

**MISSING from factory dump (device-specific, need MTK client):**
- `proinfo` (IMEI, WiFi MAC, BT MAC, Serial)
- `nvram`, `nvdata`, `nvcfg` (Modem calibration)
- `persist` (Sensor/Modem persistent data)
- `protect1`, `protect2` (DRM/Widevine keys)
- `md_udc`, `sec1`, `seccfg`, `frp` (Modem/Security)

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
3. **Protect Partitions** — `protect1/2` contain DRM keys. Losing them = no Widevine L1.
4. **Proinfo** — Contains IMEI/MAC/SN. **Never flash another device's proinfo.**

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

## Checksums

See `Checksum.ini` for original factory checksums.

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

## Sources

- Factory firmware dump: `/home/mark/projects/mtk-dump/mione-u1-mt6768-firmware-v03.3-20240120/`
- MTK client: https://github.com/bkerler/mtkclient
- SP Flash Tool: MediaTek official
