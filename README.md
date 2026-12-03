# GameModder

**Language:** **English** | [Bahasa Indonesia](README.id.md)

A personal collection of lightweight, open-source game mods, custom shaders, and presets organized by game.

---

## Games & Mods

### Need for Speed: Undercover (PC / DirectX 9)

| Mod | Category | Description | Docs |
| :--- | :--- | :--- | :--- |
| **[Visual Fix & ReShade Pack](nfs-undercover/visual-fix/)** | Graphics / Shader | Custom bilingual HLSL shader (`NFSUC_DeYellow.fx`), 4 ReShade presets, and an offline browser simulator to remove the vanilla yellow-orange tint and tame overblown bloom. | [EN](nfs-undercover/visual-fix/README.md) · [ID](nfs-undercover/visual-fix/README.id.md) |
| **[Handling Overhaul (MW Style)](nfs-undercover/handling-overhaul/)** | Gameplay / Physics | Global NFS-VltEd ModScript (`.nfsms`) + `GLOBAL` backup script for sharper, Most Wanted-style handling. | [EN](nfs-undercover/handling-overhaul/README.md) · [ID](nfs-undercover/handling-overhaul/README.id.md) |

---

## Repository Structure

```text
gamemodder/
└── <game-name>/
    └── <mod-name>/
        ├── README.md
        ├── README.id.md
        └── ...
```

## Tools & Dependencies
Third-party tools (such as [ReShade](https://reshade.me)) are **not** redistributed in this repository. Please download them from their official websites as listed in each mod's README.

## License
Released under the [MIT License](LICENSE).
