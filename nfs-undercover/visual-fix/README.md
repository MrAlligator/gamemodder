# NFS Undercover — Visual Fix & ReShade Preset Pack

**Language:** **English** | [Bahasa Indonesia](README.id.md)

A lightweight, customizable graphics enhancement pack for **Need for Speed: Undercover (PC / DirectX 9)**.
Designed to clean up the vanilla game's heavy yellow-orange color filter, tame overblown sky bloom, and sharpen textures without modifying any original game files.

---

## What's Included

1. **`shaders/NFSUC_DeYellow.fx`** — Custom HLSL ReShade shader tailored for NFS Undercover:
   - **De-Yellow Strength**: Neutralizes the heavy yellow-orange tint.
   - **Color Temperature**: Fine-tunes cool/warm color balance.
   - **Highlight / Bloom Tame**: Compresses blown-out highlights and glare.
   - **Contrast Boost & Saturation**: Adds natural depth and color clarity.
   - **Crispness / Sharpen**: Subtle sharpening for roads and car bodies.
   - **Before / After Split-Screen**: Real-time comparison slider right inside the game.
   - **Bilingual UI**: Supports **English** (default) and **Bahasa Indonesia**.
2. **4 ReShade Presets (`presets/`):**
   - `01_Natural_Clean.ini` — Ultra-lightweight, clean, natural colors (minimal FPS impact).
   - `02_Realistic_Daylight.ini` — Crisp, modern daylight look with balanced vibrance.
   - `03_Cinematic_Modern.ini` — Dramatic filmic contrast with subtle vignette.
   - `04_NextGen_Realistic.ini` — Enhanced realism with **MXAO** (contact shadows) + **SSR** (reflections), tuned for 1080p performance.
3. **`scripts/install-mod.ps1`** — Optional PowerShell helper to copy the shader and presets into your game directory.
4. **`preview/reshade-simulator.html`** — Offline browser simulator to preview the shader sliders on any screenshot.

---

## Installation

### Step 1: Install ReShade
1. Download the official **ReShade** installer from https://reshade.me
2. Run the installer, click **Browse**, and select `nfs.exe` inside your **Need for Speed: Undercover** installation folder.
3. Select **DirectX 9** (`Direct3D 9`) as the rendering API.
4. Select at least these effect packages:
   - **Standard effects**
   - **SweetFX by CeeJay.dk** *(required for `SMAA`, `Curves`, `Vibrance`, `LumaSharpen`, `DPX`, `Vignette`)*
   - **qUINT by Marty McFly** *(required for `MXAO` & `SSR` in `04_NextGen_Realistic.ini`)*
5. Finish the installation.

### Step 2: Copy Shader & Presets
**Manual method:**
- Copy `shaders\NFSUC_DeYellow.fx` into `<NFS Undercover Folder>\reshade-shaders\Shaders\`
- Copy all `.ini` files from `presets\` into `<NFS Undercover Folder>\`

**Or use the included PowerShell script:**
```powershell
powershell -ExecutionPolicy Bypass -File ".\scripts\install-mod.ps1" -GameDir "C:\Path\To\Need for Speed Undercover"
```

### Step 3: Select a Preset In-Game
1. Launch **Need for Speed: Undercover**.
2. Press **`Home`** to open the ReShade overlay.
3. Use the preset dropdown at the top to pick one of the 4 `.ini` presets.
4. Press **`Home`** again to close the overlay.

---

## Switching Shader UI Language (English / Bahasa Indonesia)

The custom shader `NFSUC_DeYellow.fx` supports both **English** and **Bahasa Indonesia** inside ReShade:
1. Open the ReShade overlay (`Home`).
2. Under **NFS Undercover Visual Fix**, open **Preprocessor Definitions** (or click **Edit global preprocessor definitions**).
3. Add or set:
   - `NFSUC_LANG_ID=0` → **English** *(default)*
   - `NFSUC_LANG_ID=1` → **Bahasa Indonesia**
4. ReShade will automatically reload the shader with the selected language.

---

## Notes for `04_NextGen_Realistic.ini` (MXAO & SSR)
For depth-based effects (**MXAO** and **SSR**) to render properly in DirectX 9:
1. In the game's **Options → Video**, set **Anti-Aliasing** to **Off** (SMAA from ReShade replaces it, and native DX9 MSAA can block Depth Buffer access).
2. If MXAO/SSR is not visible, open ReShade (`Home`) → **Add-ons** / **Direct3D 9** tab → enable **`Copy depth buffer before clear operations`** and select the depth buffer matching your game resolution.

---

## Comparing Before vs After In-Game
- **Split-Screen Mode:** Open ReShade (`Home`) → select `NFS Undercover Visual Fix` → check **`Enable Before/After Split-Screen`** and drag **`Split Position`**.
- **Instant Toggle Hotkey:** Go to ReShade **Settings** → bind **Effect Toggle Key** (e.g., `F2` or `Scroll Lock`) to toggle all effects on/off while driving.

---

## Uninstallation
No original game files are modified. To completely remove the mod, delete these files from your game folder:
- `d3d9.dll`, `ReShade.ini`, `ReShade.log`
- `reshade-shaders\` folder
- `01_Natural_Clean.ini`, `02_Realistic_Daylight.ini`, `03_Cinematic_Modern.ini`, `04_NextGen_Realistic.ini`
