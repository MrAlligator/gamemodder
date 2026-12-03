# NFS Undercover — Visual Fix & Paket Preset ReShade

**Bahasa:** [English](README.md) | **Bahasa Indonesia**

Paket peningkatan grafis ringan dan dapat dikustomisasi untuk **Need for Speed: Undercover (PC / DirectX 9)**.
Dirancang untuk membersihkan filter warna kuning-oranye bawaan game, meredam efek *bloom* langit yang terlalu silau, serta menajamkan tekstur tanpa mengubah file asli game.

---

## Isi Paket

1. **`shaders/NFSUC_DeYellow.fx`** — *Custom shader* HLSL ReShade khusus NFS Undercover:
   - **Kekuatan De-Yellow**: Menetralkan filter warna kuning-oranye bawaan.
   - **Suhu Warna (Temperature)**: Menyesuaikan nuansa warna sejuk/hangat.
   - **Redam Highlight / Bloom**: Menekan area terang dan silau berlebih.
   - **Peningkatan Kontras & Saturasi**: Memberi kedalaman warna yang lebih natural.
   - **Ketajaman (Crispness)**: Menajamkan jalanan dan bodi mobil secara halus.
   - **Split-Screen Before / After**: Perbandingan langsung di dalam game.
   - **UI 2 Bahasa**: Mendukung **English** (default) dan **Bahasa Indonesia**.
2. **4 Preset ReShade (`presets/`):**
   - `01_Natural_Clean.ini` — Paling ringan, bersih, warna natural (dampak FPS minimal).
   - `02_Realistic_Daylight.ini` — Tampilan siang hari modern yang jernih dan tajam.
   - `03_Cinematic_Modern.ini` — Nuansa dramatis ala film dengan *vignette* halus.
   - `04_NextGen_Realistic.ini` — Realisme ekstra dengan **MXAO** (bayangan kontak) + **SSR** (pantulan), dikalibrasi seimbang untuk 1080p.
3. **`scripts/install-mod.ps1`** — Skrip PowerShell opsional untuk menyalin shader & preset ke folder game.
4. **`preview/reshade-simulator.html`** — Simulator offline di browser untuk mencoba slider mod pada screenshot apa pun.

---

## Cara Pemasangan

### Langkah 1: Install ReShade
1. Unduh installer resmi **ReShade** dari https://reshade.me
2. Jalankan installer, klik **Browse**, lalu pilih `nfs.exe` di dalam folder instalasi **Need for Speed: Undercover** kamu.
3. Pilih **DirectX 9** (`Direct3D 9`) sebagai *Rendering API*.
4. Centang minimal paket efek berikut:
   - **Standard effects**
   - **SweetFX by CeeJay.dk** *(wajib untuk `SMAA`, `Curves`, `Vibrance`, `LumaSharpen`, `DPX`, `Vignette`)*
   - **qUINT by Marty McFly** *(wajib untuk `MXAO` & `SSR` pada preset `04_NextGen_Realistic.ini`)*
5. Selesaikan instalasi sampai muncul **Finish**.

### Langkah 2: Salin Shader & Preset
**Cara manual:**
- Salin `shaders\NFSUC_DeYellow.fx` ke `<Folder NFS Undercover>\reshade-shaders\Shaders\`
- Salin semua file `.ini` dari folder `presets\` ke `<Folder NFS Undercover>\`

**Atau gunakan skrip PowerShell yang disediakan:**
```powershell
powershell -ExecutionPolicy Bypass -File ".\scripts\install-mod.ps1" -GameDir "C:\Lokasi\Need for Speed Undercover"
```

### Langkah 3: Pilih Preset di Dalam Game
1. Jalankan **Need for Speed: Undercover**.
2. Tekan **`Home`** untuk membuka menu ReShade.
3. Pilih salah satu dari 4 preset `.ini` pada dropdown di bagian atas.
4. Tekan **`Home`** lagi untuk menutup menu.

---

## Cara Mengganti Bahasa UI Shader (English / Bahasa Indonesia)

Shader `NFSUC_DeYellow.fx` mendukung **English** dan **Bahasa Indonesia** langsung di dalam ReShade:
1. Buka menu ReShade (`Home`).
2. Pada bagian **NFS Undercover Visual Fix**, buka **Preprocessor Definitions** (atau klik **Edit global preprocessor definitions**).
3. Tambahkan atau ubah nilainya:
   - `NFSUC_LANG_ID=0` → **English** *(default)*
   - `NFSUC_LANG_ID=1` → **Bahasa Indonesia**
4. ReShade akan memuat ulang shader secara otomatis dengan bahasa pilihanmu.

---

## Catatan Khusus untuk `04_NextGen_Realistic.ini` (MXAO & SSR)
Agar efek berbasis *depth* (**MXAO** dan **SSR**) bekerja optimal di DirectX 9:
1. Di menu **Options → Video** dalam game, set **Anti-Aliasing = Off** (anti-aliasing sudah ditangani oleh **SMAA** ReShade, dan MSAA bawaan DX9 dapat memblokir *Depth Buffer*).
2. Jika MXAO/SSR belum muncul, buka menu ReShade (`Home`) → tab **Add-ons** / **Direct3D 9** → centang **`Copy depth buffer before clear operations`** lalu pilih *depth buffer* yang sesuai resolusi layar.

---

## Cara Melihat Before vs After di Dalam Game
- **Mode Split-Screen:** Buka ReShade (`Home`) → pilih `NFS Undercover Visual Fix` → centang **`Aktifkan Split-Screen Before/After`** lalu geser **`Posisi Garis Split`**.
- **Tombol Toggle Instan:** Buka tab **Settings** di ReShade → atur **Effect Toggle Key** (misalnya `F2` atau `Scroll Lock`) untuk menyalakan/mematikan efek kapan saja saat bermain.

---

## Cara Hapus Mod (Uninstall)
Tidak ada file asli game yang diubah. Untuk menghapus mod sepenuhnya, cukup hapus file berikut dari folder game:
- `d3d9.dll`, `ReShade.ini`, `ReShade.log`
- Folder `reshade-shaders\`
- `01_Natural_Clean.ini`, `02_Realistic_Daylight.ini`, `03_Cinematic_Modern.ini`, `04_NextGen_Realistic.ini`
