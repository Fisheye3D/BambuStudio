An unofficial build of Bambu Studio with my own changes. It is not made or supported by Bambu Lab.

## Install

| Computer | File |
|---|---|
| Windows, 64-bit | `..._Windows_Installer_..._x64.exe` |
| Mac with an M-series chip | `..._Mac_..._AppleSilicon.dmg` |
| Intel Mac | `..._Mac_..._Intel.dmg` |
| Linux PC | `..._Linux_..._x86_64.AppImage` |
| Linux on ARM64 | `..._Linux_..._aarch64.AppImage` |

If your computer isn't listed under Assets, that build isn't ready yet. None of these are signed with a paid developer certificate, so your computer may warn you the first time.

- **Windows:** run the installer. If SmartScreen appears, choose **More info**, then **Run anyway**.
- **Mac:** open the .dmg and drag the app to Applications. If macOS blocks it, go to **System Settings > Privacy & Security** and choose **Open Anyway**.
- **Linux:** make the AppImage executable (`chmod +x`), then run it. It is built on Ubuntu 24.04, so older distributions may not run it.

It installs next to the official Bambu Studio and doesn't replace it, but both use the same settings and presets. Back up your presets first if they matter to you.

## Changes

- Support interface filament fix ([#13835](https://github.com/bambulab/BambuStudio/pull/13835))
- No extra walls at modifier boundaries ([#13889](https://github.com/bambulab/BambuStudio/pull/13889))
- Z contouring for smoother sloped tops, off by default ([#13904](https://github.com/bambulab/BambuStudio/pull/13904)). Originally created by [adob](https://github.com/adob/BambuStudio-ZAA), ported from [OrcaSlicer](https://github.com/OrcaSlicer/OrcaSlicer/pull/12736).
- Purge in chute and no purge options for the H3C and P3C, off by default ([#13936](https://github.com/bambulab/BambuStudio/pull/13936))
