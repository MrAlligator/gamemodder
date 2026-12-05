# GameModder

**Language:** **English** | [Bahasa Indonesia](README.id.md)

Open-source graphics shaders, physics tuning scripts, and PowerShell automation utilities for PC games, starting with *Need for Speed: Undercover* (DirectX 9).

## The Problem

The PC release of *Need for Speed: Undercover* suffers from three practical issues out of the box:
1. **Harsh post-processing filter:** A heavy yellow-orange color grading tint and overblown sky bloom wash out road detail and vehicle paint colors.
2. **Unnatural default physics:** Stock global tire and chassis parameters (`ATTRIBUTES.BIN`) produce stiff, "on-rails" cornering compared to earlier titles like *Need for Speed: Most Wanted (2005)*.
3. **Error-prone manual modding:** Installing shaders or binary VltEd scripts manually risks overwriting `GLOBAL/` game files without a clean rollback path.

## Solution & Included Mods

This repository packages modular visual and physics fixes paired with automated backup/install scripts and an interactive browser preview:

| Mod Package | Category | What It Solves & Includes | Detailed Docs |
| :--- | :--- | :--- | :--- |
| **[Visual Fix & ReShade Pack](nfs-undercover/visual-fix/)** | Graphics / HLSL | Custom DirectX 9 HLSL pixel shader (`NFSUC_DeYellow.fx`) with split-screen comparison and EN/ID UI toggle, 4 ReShade `.ini` presets, an offline browser shader simulator, and a PowerShell installer (`install-mod.ps1`). | [EN](nfs-undercover/visual-fix/README.md) · [ID](nfs-undercover/visual-fix/README.id.md) |
| **[Handling Overhaul (MW Style)](nfs-undercover/handling-overhaul/)** | Physics / ModScript | Global `NFS-VltEd` ModScript (`01_MostWanted_Global_Handling.nfsms`) retuning global tire grip and chassis responsiveness toward *Most Wanted* feel, paired with a reversible `GLOBAL/` backup utility (`backup-global.ps1`). | [EN](nfs-undercover/handling-overhaul/README.md) · [ID](nfs-undercover/handling-overhaul/README.id.md) |

## Tech Stack

- **Graphics & Shaders:** HLSL (DirectX 9 / ReShade FX shading language), ReShade `.ini` configuration presets
- **Automation & Backup:** PowerShell (`install-mod.ps1`, `backup-global.ps1` with `-Restore` rollback support)
- **Game Data Scripting:** `NFS-VltEd` ModScript (`.nfsms`)
- **Interactive Preview:** Standalone HTML5 / CSS / JavaScript shader simulator (`reshade-simulator.html`)

## How to Run & Install

### 1. Preview the Shader in Browser (No Game Required)
To test the color-correction parameters without installing *Need for Speed: Undercover*:
```bash
git clone https://github.com/MrAlligator/gamemodder.git
```
Open `nfs-undercover/visual-fix/preview/reshade-simulator.html` directly in any desktop browser.

### 2. Install the Visual Fix Shader Pack
1. Install [ReShade](https://reshade.me) (select **Direct3D 9** along with Standard, SweetFX, and qUINT effect packages) targeting `nfs.exe`.
2. Run the automated PowerShell installer from `nfs-undercover/visual-fix/`:
   ```powershell
   powershell -ExecutionPolicy Bypass -File ".\scripts\install-mod.ps1" -GameDir "C:\Path\To\Need for Speed Undercover"
   ```

### 3. Install the Handling Overhaul
1. Create a backup of your game's `GLOBAL/` folder from `nfs-undercover/handling-overhaul/`:
   ```powershell
   powershell -ExecutionPolicy Bypass -File ".\scripts\backup-global.ps1" -GameDir "C:\Path\To\Need for Speed Undercover"
   ```
   *(Pass `-Restore` to revert to vanilla files at any time.)*
2. Open the game directory in **NFS-VltEd**, select `File -> Import -> ModScript`, choose `modscripts\01_MostWanted_Global_Handling.nfsms`, and save (`Ctrl+S`).

## Repository Structure

```text
gamemodder/
└── nfs-undercover/
    ├── visual-fix/
    │   ├── shaders/NFSUC_DeYellow.fx
    │   ├── presets/            # 4 ReShade .ini presets
    │   ├── preview/            # Standalone HTML shader simulator
    │   └── scripts/install-mod.ps1
    └── handling-overhaul/
        ├── modscripts/01_MostWanted_Global_Handling.nfsms
        └── scripts/backup-global.ps1
```

## Third-Party Tools

Third-party binaries such as [ReShade](https://reshade.me) and **NFS-VltEd** are not redistributed in this repository. Download them from their official sources as documented in each mod's README.

## License

Released under the [MIT License](LICENSE).
