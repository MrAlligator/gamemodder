# NFS Undercover — Handling Overhaul (Most Wanted Style)

**Language:** **English** | [Bahasa Indonesia](README.id.md)

A lightweight **NFS-VltEd** ModScript (`.nfsms`) for **Need for Speed: Undercover (PC)** that tunes the global base physics (`tires/default` and `chassis/default`) to feel closer to **NFS Most Wanted (2005)** — sharper turn-in, less "on-rails" stiffness, and natural high-speed cornering.

---

## What's Included

1. **`modscripts/01_MostWanted_Global_Handling.nfsms`** — Global physics adjustment for `ATTRIBUTES.BIN` via **NFS-VltEd**.
2. **`scripts/backup-global.ps1`** — One-click PowerShell script to back up (and restore) your `GLOBAL/` folder before modding.

---

## Installation

### Step 1: Back Up Your `GLOBAL` Folder (Required)
Run the included backup script before making any changes:
```powershell
powershell -ExecutionPolicy Bypass -File ".\scripts\backup-global.ps1"
```
*(Or manually copy `<NFS Undercover>\GLOBAL\` to `<NFS Undercover>\GLOBAL_BACKUP\`.)*

### Step 2: Apply the ModScript via NFS-VltEd
1. Download **NFS-VltEd** (Vault Editor) from the official NFS-Tools community blog / NFSMods.
2. Open **NFS-VltEd** → **File → Open** → select your **Need for Speed: Undercover** installation folder.
3. Go to **File → Import → ModScript** and select:
   `modscripts\01_MostWanted_Global_Handling.nfsms`
4. Click **Install** when prompted, then press **Ctrl + S** (or **File → Save**) to save changes to `ATTRIBUTES.BIN`.
5. Launch the game and test!

---

## How to Uninstall / Restore Vanilla Handling
Run the restore command:
```powershell
powershell -ExecutionPolicy Bypass -File ".\scripts\backup-global.ps1" -Restore
```
*(Or delete `GLOBAL\` and rename `GLOBAL_BACKUP\` back to `GLOBAL\`.)*
