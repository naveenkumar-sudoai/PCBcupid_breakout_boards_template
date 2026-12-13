# 🚀 PCBCupid Portable KiCad Template

A self-contained, portable KiCad project template pre-configured with the official **PCBCupid** hardware libraries (Symbols, Footprints, and 3D Models). 

This template uses relative paths (`${KIPRJMOD}`) for all libraries, meaning you can copy, rename, or move this entire folder anywhere (or to a different PC) and everything will still work perfectly without breaking links.

## 📦 What's Inside

*   `PCBCupid_Template.kicad_pro` - The main KiCad project file.
*   `pcbcupid_symbol_lib.kicad_sym` - Pre-linked PCBCupid schematic symbols.
*   `pcbcupid_footprint.pretty/` - Pre-linked PCBCupid PCB footprints.
*   `pcbcupid_3dmodels/` - Official 3D models (`.step` and `.wrl`) for PCBCupid components.
*   `sym-lib-table` & `fp-lib-table` - The configuration files that make this template portable.
*   `update_libs.sh` - A bash script to automatically fetch the latest libraries from PCBCupid's GitHub.

## 🛠️ How to Use This Template

1. **Clone or Download** this repository to your local machine.
2. **Rename the folder** to whatever your new project is called (e.g., `MyNewBreakoutBoard`).
3. Open the `.kicad_pro` file in KiCad.
4. Start designing! Press `A` in the Schematic Editor to place a PCBCupid component.

---

## 🔄 Keeping the Libraries Updated

PCBCupid frequently adds new components to their hardware library. To ensure your template has the absolute latest symbols, footprints, and 3D models without manually re-downloading, use the included update script.

1. Open your terminal and navigate to the template folder.
2. Make the script executable (first time only):
   ```bash
   chmod +x update_libs.sh
   ```
3. Run the update script:
   ```bash
   ./update_libs.sh
   ```

The script will automatically pull the latest files from the official PCBCupid GitHub repo, overwrite your local ones, and preserve your portable `${KIPRJMOD}` path configurations. *(Tip: Restart KiCad if it was open to load the new components).*

---

## 🖼️ How to Link 3D Models

The `pcbcupid_3dmodels` folder contains the official `.step` and `.wrl` files. To ensure they show up in the KiCad 3D Viewer:

1. Open the **Footprint Editor** in KiCad.
2. Open the properties of a PCBCupid footprint.
3. Go to the **3D Models** tab.
4. Add the model and set the path using the `${KIPRJMOD}` variable. For example:
   ```text
   ${KIPRJMOD}/pcbcupid_3dmodels/step/your_component_name.step
   ```
   *(Or point to the `.wrl` file if that's what is provided for that specific part)*
5. Save the footprint. Now, the 3D viewer will find the model automatically whenever you use this project.

---

## 🔌 Recommended Plugins for Fabrication

If you are on a new PC, you will need to reinstall your favorite KiCad plugins. 

*Note: If the official KiCad Plugin Manager throws a network error (503 or 0:00:00), use this working GitLab Mirror URL in the repository manager:*
`https://gitlab.com/kicad/addons/repository/-/raw/main/repository.json`

**Essential Plugins for Hackathons:**
*   **JLCPCB Tools**: Generates Gerber, BOM, and CPL files with one click for easy manufacturing.
*   **KiKit**: Excellent for panelizing (putting multiple copies of your board on one manufacturing panel).
*   **Interactive Html Bom**: Visually maps where components go on the board—perfect for hand-soldering prototypes.

---

## 📝 Credits & Licensing

*   **Original Hardware Libraries:** All symbols, footprints, and 3D models are sourced from the official [PCBCupid Hardware Library](https://github.com/pcbcupid/pcbcupid-hardware-libraries). Huge thanks to the PCBCupid team for making these open-source and accessible!
*   **Template Configuration:** This portable project structure was created using KiCad's `${KIPRJMOD}` relative path variables to ensure the template works anywhere.
*   **License:** The configuration files and scripts in this repository are provided as-is. Please refer to the original PCBCupid repository for the specific licensing terms of the hardware libraries.# 🚀 PCBCupid Portable KiCad Template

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
   ```
3. Run the update script:
   ```bash
   ./update_libs.sh
   ```

The script will automatically pull the latest `.kicad_sym` and `.pretty` files from the official PCBCupid GitHub repo, overwrite your local ones, and preserve your portable `${KIPRJMOD}` path configurations. *(Tip: Restart KiCad if it was open to load the new components).*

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
   ```
7. Save the footprint. Now, whenever you open this project, the 3D viewer will find the model automatically.

---

## 🔌 Recommended Plugins for Fabrication

If you are on a new PC, you will need to reinstall your favorite KiCad plugins. 

*Note: If the official KiCad Plugin Manager throws a network error (503 or 0:00:00), use this working GitLab Mirror URL in the repository manager:*
`https://gitlab.com/kicad/addons/repository/-/raw/main/repository.json`

**Essential Plugins for Hackathons:**
*   **JLCPCB Tools**: Generates Gerber, BOM, and CPL files with one click for easy manufacturing.
*   **KiKit**: Excellent for panelizing (putting multiple copies of your board on one manufacturing panel).
*   **Interactive Html Bom**: Visually maps where components go on the board—perfect for hand-soldering prototypes.

---

## 📝 Credits & Licensing

*   **Original Hardware Libraries:** All symbols and footprints are sourced from the official [PCBCupid Hardware Library](https://github.com/pcbcupid/pcbcupid-hardware-library). Huge thanks to the PCBCupid team for making these open-source and accessible!
*   **Template Configuration:** This portable project structure was created using KiCad's `${KIPRJMOD}` relative path variables to ensure the template works anywhere.
*   **License:** The configuration files and scripts in this repository are provided as-is. Please refer to the original PCBCupid repository for the specific licensing terms of the hardware libraries (symbols/footprints).
