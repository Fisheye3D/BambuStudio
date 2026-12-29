An unofficial build of Bambu Studio with my own changes. It is not made or supported by Bambu Lab.

## Install

For 64-bit Windows. Download the file that ends in `_Installer.exe` under **Assets** and run it.

It is unsigned, so Windows may warn you. If SmartScreen appears, choose **More info**, then **Run anyway**.

It installs next to the official Bambu Studio and doesn't replace it, but both use the same settings and presets. Back up your presets first if they matter to you.

## Changes

- Support interface filament fix ([#13835](https://github.com/bambulab/BambuStudio/pull/13835))
- No extra walls at modifier boundaries ([#13889](https://github.com/bambulab/BambuStudio/pull/13889))
- Z contouring for smoother sloped tops, off by default ([#13904](https://github.com/bambulab/BambuStudio/pull/13904)). Originally created by [adob](https://github.com/adob/BambuStudio-ZAA), ported from [OrcaSlicer](https://github.com/OrcaSlicer/OrcaSlicer/pull/12736).
- Purge in chute and no purge options for the H3C and P3C, off by default ([#13936](https://github.com/bambulab/BambuStudio/pull/13936))

## What has been tested

| Change | Tested |
|---|---|
| Support interface filament | In the slicer |
| Extra walls at modifiers | In the slicer and the exported G-code |
| Z contouring | In the slicer, not printed yet |
| Purge in chute | Printed on an H3C |
| No purge | In the slicer, not printed yet |
| P3C | In the slicer, not printed yet |

The prints were made with my own build of the same changes, not with this installer.
