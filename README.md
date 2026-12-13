# 🚀 PCBCupid Portable KiCad Template

A self-contained, portable KiCad project template pre-configured with the official **PCBCupid** hardware libraries (Symbols and Footprints). 

This template uses relative paths (`${KIPRJMOD}`) for all libraries, meaning you can copy, rename, or move this entire folder anywhere (or to a different PC) and everything will still work perfectly without breaking links.

## 📦 What's Inside

*   `PCBCupid_Template.kicad_pro` - The main KiCad project file.
*   `pcbcupid_symbol_lib.kicad_sym` - Pre-linked PCBCupid schematic symbols.
*   `pcbcupid_footprint.pretty/` - Pre-linked PCBCupid PCB footprints.
*   `3Dmodels/` - A dedicated folder to store your `.step` files.
*   `sym-lib-table` & `fp-lib-table` - The configuration files that make this template portable.
*   `update_libs.sh` - A bash script to automatically fetch the latest libraries from PCBCupid's GitHub.

## 🛠️ How to Use This Template

1. **Clone or Download** this repository to your local machine.
2. **Rename the folder** to whatever your new project is called (e.g., `MyNewBreakoutBoard`).
3. Open the `.kicad_pro` file in KiCad.
4. Start designing! Press `A` in the Schematic Editor to place a PCBCupid component.

---

## 🔄 Keeping the Libraries Updated

PCBCupid frequently adds new components to their hardware library. To ensure your template has the absolute latest symbols and footprints without manually re-downloading, use the included update script.

1. Open your terminal and navigate to the template folder.
2. Make the script executable (first time only):
   ```bash
   chmod +x update_libs.sh
