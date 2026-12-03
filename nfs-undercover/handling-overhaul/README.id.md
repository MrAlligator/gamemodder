# NFS Undercover — Handling Overhaul (Gaya Most Wanted)

**Bahasa:** [English](README.md) | **Bahasa Indonesia**

Skrip ModScript **NFS-VltEd** (`.nfsms`) ringan untuk **Need for Speed: Undercover (PC)** yang menyetel fisika dasar global (`tires/default` dan `chassis/default`) agar terasa lebih mirip **NFS Most Wanted (2005)** — setir lebih responsif, mengurangi kesan kaku seperti "di rel kereta", dan lebih natural saat menikung di kecepatan tinggi.

---

## Isi Paket

1. **`modscripts/01_MostWanted_Global_Handling.nfsms`** — Penyesuaian fisika global untuk `ATTRIBUTES.BIN` melalui **NFS-VltEd**.
2. **`scripts/backup-global.ps1`** — Skrip PowerShell 1-klik untuk mem-*backup* (dan me-*restore*) folder `GLOBAL/` sebelum modifikasi.

---

## Cara Pemasangan

### Langkah 1: Backup Folder `GLOBAL` (Wajib)
Jalankan skrip backup berikut sebelum mengubah file game:
```powershell
powershell -ExecutionPolicy Bypass -File ".\scripts\backup-global.ps1"
```
*(Atau salin manual `<Folder NFS Undercover>\GLOBAL\` ke `<Folder NFS Undercover>\GLOBAL_BACKUP\`.)*

### Langkah 2: Pasang ModScript via NFS-VltEd
1. Unduh **NFS-VltEd** (*Vault Editor*) dari situs resmi NFS-Tools / NFSMods.
2. Buka **NFS-VltEd** → **File → Open** → pilih folder instalasi **Need for Speed: Undercover** kamu.
3. Pilih **File → Import → ModScript** lalu pilih file:
   `modscripts\01_MostWanted_Global_Handling.nfsms`
4. Klik **Install** saat diminta, lalu tekan **Ctrl + S** (atau **File → Save**) untuk menyimpan perubahan ke `ATTRIBUTES.BIN`.
5. Jalankan game dan rasakan perbedaannya!

---

## Cara Hapus Mod / Kembali ke Handling Asli
Jalankan perintah restore berikut:
```powershell
powershell -ExecutionPolicy Bypass -File ".\scripts\backup-global.ps1" -Restore
```
*(Atau hapus folder `GLOBAL\` lalu ubah nama `GLOBAL_BACKUP\` kembali menjadi `GLOBAL\`.)*
