# GameModder

**Bahasa:** [English](README.md) | **Bahasa Indonesia**

Koleksi mod game ringan dan *open-source*, *custom shader*, serta preset yang disusun rapi berdasarkan nama game.

---

## Daftar Game & Mod

### Need for Speed: Undercover (PC / DirectX 9)

| Mod | Kategori | Deskripsi | Panduan |
| :--- | :--- | :--- | :--- |
| **[Visual Fix & Paket ReShade](nfs-undercover/visual-fix/)** | Grafik / Shader | *Custom shader* HLSL 2 bahasa (`NFSUC_DeYellow.fx`), 4 preset ReShade, serta simulator browser offline untuk mengurangi filter kuning-oranye bawaan dan meredam *bloom* silau. | [EN](nfs-undercover/visual-fix/README.md) · [ID](nfs-undercover/visual-fix/README.id.md) |
| **[Handling Overhaul (Gaya MW)](nfs-undercover/handling-overhaul/)** | Gameplay / Fisika | Skrip NFS-VltEd (`.nfsms`) global + skrip backup `GLOBAL` untuk rasa setir lebih lincah ala NFS Most Wanted. | [EN](nfs-undercover/handling-overhaul/README.md) · [ID](nfs-undercover/handling-overhaul/README.id.md) |

---

## Struktur Repository

```text
gamemodder/
└── <nama-game>/
    └── <nama-mod>/
        ├── README.md
        ├── README.id.md
        └── ...
```

## Tool & Dependensi
Tool pihak ketiga (seperti [ReShade](https://reshade.me)) **tidak** didistribusikan ulang di dalam repository ini. Silakan unduh langsung dari situs resminya sesuai panduan di README masing-masing mod.

## Lisensi
Dirilis di bawah [Lisensi MIT](LICENSE).
