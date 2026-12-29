![image](https://user-images.githubusercontent.com/106916061/179006347-497d24c0-9bd6-45b7-8c49-d5cc8ecfe5d7.png)
# BambuStudio with Fisheye3D's changes

> [!IMPORTANT]
> This branch is an **unofficial** build of Bambu Studio with my own fixes and additions. It is not made or supported by Bambu Lab. For the official version, use [bambulab/BambuStudio](https://github.com/bambulab/BambuStudio). If something goes wrong with this version, check whether the official one does it too before you report it to Bambu Lab.

## Download

[Download the Windows installer](https://github.com/Fisheye3D/BambuStudio/releases): under the newest release's **Assets**, take the file that ends in `_Installer.exe`. It is for 64-bit Windows and unsigned, so Windows may warn you. It installs next to the official Bambu Studio and uses the same settings and presets.

## Fixes

- **Support interface filament** ([#13835](https://github.com/bambulab/BambuStudio/pull/13835)): With "Avoid interface filament for base" on, the base of the support no longer prints with the interface filament.
- **Extra walls at modifiers** ([#13889](https://github.com/bambulab/BambuStudio/pull/13889)): A modifier that only changes settings such as wall speed no longer adds walls inside the part along its edge. The part of the wall inside the modifier still uses the modifier's settings.

## Additions

Both are off by default.

- **Z contouring** ([#13904](https://github.com/bambulab/BambuStudio/pull/13904)): Smooths the stair steps on domes and other gentle slopes that face up, by changing the nozzle height inside a layer. Turn it on under Quality > Z contouring, in Advanced mode. Originally created by [adob](https://github.com/adob) in [BambuStudio-ZAA](https://github.com/adob/BambuStudio-ZAA), and ported from [OrcaSlicer#12736](https://github.com/OrcaSlicer/OrcaSlicer/pull/12736).
- **Purge in chute instead of prime tower** ([#13936](https://github.com/bambulab/BambuStudio/pull/13936)): For the H3C and P3C. Keeps a filament off the prime tower, for example a PETG support interface that makes the tower of a PLA print weak. You set how much it purges into the chute, or choose "No purge" to only wipe the nozzle. The options are in the filament settings, in Advanced mode.

## What has been tested

| Change | Tested |
|---|---|
| Support interface filament | In the slicer |
| Extra walls at modifiers | In the slicer and the exported G-code |
| Z contouring | In the slicer, not printed yet |
| Purge in chute | Printed on an H3C |
| No purge | In the slicer, not printed yet |
| P3C | In the slicer, not printed yet |

All of these are open pull requests to Bambu Lab. The rest of this page is Bambu Lab's own README, and its download links are for the official version.

---

# BambuStudio
Bambu Studio is a cutting-edge, feature-rich slicing software.  
It contains project-based workflows, systematically optimized slicing algorithms, and an easy-to-use graphic interface, bringing users an incredibly smooth printing experience.

Prebuilt Windows, macOS 64-bit and Linux releases are available through the [github releases page](https://github.com/bambulab/BambuStudio/releases/).

Bambu Studio is based on [PrusaSlicer](https://github.com/prusa3d/PrusaSlicer) by Prusa Research, which is from [Slic3r](https://github.com/Slic3r/Slic3r) by Alessandro Ranellucci and the RepRap community.

See the [wiki](https://github.com/bambulab/BambuStudio/wiki) and the [documentation directory](https://github.com/bambulab/BambuStudio/tree/master/doc) for more information.

> [!NOTE]
> For an update on the availability of previous Bambu Studio releases, please see our [official announcement](https://github.com/bambulab/BambuStudio/issues/13814).

# What are Bambu Studio's main features?
Key features are:
- Basic slicing features & GCode viewer
- Multiple plates management
- Remote control & monitoring
- Auto-arrange objects
- Auto-orient objects
- Hybrid/Tree/Normal support types, Customized support
- multi-material printing and rich painting tools
- multi-platform (Win/Mac/Linux) support
- Global/Object/Part level slicing parameters

Other major features are:
- Advanced cooling logic controlling fan speed and dynamic print speed
- Auto brim according to mechanical analysis
- Support arc path(G2/G3)
- Support STEP format
- Assembly & explosion view
- Flushing transition-filament into infill/object during filament change

# How to compile
Following platforms are currently supported to compile:
- Windows 64-bit, [Compile Guide](https://github.com/bambulab/BambuStudio/wiki/Windows-Compile-Guide)
- Mac 64-bit, [Compile Guide](https://github.com/bambulab/BambuStudio/wiki/Mac-Compile-Guide)
- Linux, [Compile Guide](https://github.com/bambulab/BambuStudio/wiki/Linux-Compile-Guide)
  - currently we only provide linux appimages on [github releases](https://github.com/bambulab/BambuStudio/releases) for Ubuntu/Fedora, and a [flathub version](https://flathub.org/apps/com.bambulab.BambuStudio) can be used for all the linux platforms

# Report issue
You can add an issue to the [github tracker](https://github.com/bambulab/BambuStudio/issues) if **it isn't already present.**

# License
Bambu Studio is licensed under the GNU Affero General Public License, version 3. Bambu Studio is based on PrusaSlicer by PrusaResearch.

PrusaSlicer is licensed under the GNU Affero General Public License, version 3. PrusaSlicer is owned by Prusa Research. PrusaSlicer is originally based on Slic3r by Alessandro Ranellucci.

Slic3r is licensed under the GNU Affero General Public License, version 3. Slic3r was created by Alessandro Ranellucci with the help of many other contributors.

The GNU Affero General Public License, version 3 ensures that if you use any part of this software in any way (even behind a web server), your software must be released under the same license.

The bambu networking plugin is based on non-free libraries. It is optional to the Bambu Studio and provides extended networking functionalities for users.
By default, after installing Bambu Studio without the networking plugin, you can initiate printing through the SD card after slicing is completed.

