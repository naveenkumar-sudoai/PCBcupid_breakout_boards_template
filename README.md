# 🚀 PCBCupid Portable KiCad Template

A self-contained, portable KiCad project template pre-configured with the official **PCBCupid** hardware libraries (Symbols and Footprints). 

This template uses relative paths (`${KIPRJMOD}`) for all libraries, meaning you can copy, rename, or move this entire folder anywhere (or to a different PC) and everything will still work perfectly without breaking links.

## 📦 What's Inside

*   `PCBCupid_Template.kicad_pro` - The main KiCad project file.
*   `pcbcupid_symbol_lib.kicad_sym` - Pre-linked PCBCupid schematic symbols.
*   `pcbcupid_footprint.pretty/` - Pre-linked PCBCupid PCB footprints.
*   `3Dmodels/` - A dedicated folder to store your `.step` files.
*   `sym-lib-table` & `fp-lib-table` - The configuration files that make this template portable.

## 🛠️ How to Use This Template

1. **Clone or Download** this repository to your local machine.
2. **Rename the folder** to whatever your new project is called (e.g., `MyNewBreakoutBoard`).
3. Open the `.kicad_pro` file in KiCad.
4. Start designing! Press `A` in the Schematic Editor to place a PCBCupid component.

---

## 🖼️ How to Add 3D Models (Crucial Step)

Because 3D models (`.step` files) are usually large and specific to manufacturers, this template does not include them by default. However, the folder structure is already set up for them.

1. Download the `.step` file for your component (from SnapEDA, GrabCAD, or the manufacturer).
2. Drop the `.step` file into the **`3Dmodels`** folder in this project.
3. In KiCad, open the **Footprint Editor**.
4. Open the properties of the footprint you want to link.
5. Go to the **3D Models** tab and click the `+` button.
6. Set the 3D Model Path using the `${KIPRJMOD}` variable. For example:
   ```text
   ${KIPRJMOD}/3Dmodels/your_component_name.step
