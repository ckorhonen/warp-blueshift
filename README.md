# Blueshift

Jump from a field of stars into a swirling blue tunnel. Bright folds of cloud rush past as you fly toward a steady white opening.

**[Download Blueshift for macOS](https://github.com/ckorhonen/warp-blueshift/releases/latest/download/blueshift-macOS.zip)** · [Watch 1.0 (MP4)](https://github.com/ckorhonen/warp-blueshift/releases/latest/download/blueshift-1080p60.mp4) · [Disk image and checksums](https://github.com/ckorhonen/warp-blueshift/releases/latest)

**[Watch 1.1 (MP4)](https://github.com/ckorhonen/warp-blueshift/releases/download/mac-v1.1.0-rc.6/blueshift-1080p60.mp4)** · [Download the 1.1 preview](https://github.com/ckorhonen/warp-blueshift/releases/tag/mac-v1.1.0-rc.6) · The image below shows this version.

[![Blueshift rendered in Metal. Watch the 15-second preview.](Docs/preview.jpg)](https://github.com/ckorhonen/warp-blueshift/releases/download/mac-v1.1.0-rc.6/blueshift-1080p60.mp4)

[Build checks](Docs/Verification.md) · [Apple TV controls](#apple-tv) · [Mac viewer](#mac-viewer)

The entry plays once, lasting about five seconds at normal speed. It includes one bright flash. The tunnel then runs continuously.

## Install on Mac

Unzip **blueshift-macOS.zip** and double-click **Blueshift.saver**. Choose **Install for this user** if prompted, then select **Blueshift** in System Settings under Screen Saver. The download is signed and notarized for Apple silicon and Intel Macs with Metal on macOS 13 or later.

To uninstall, select a different screen saver and remove `Blueshift.saver` from `~/Library/Screen Savers/`.

## Build the Mac screen saver

Run `./build.sh` on a Mac with the Xcode command line tools. Open **Output/Blueshift.saver** to install for your account, then select **Blueshift** in Screen Saver settings. Local builds use an ad hoc signature.

Run the offscreen preview, resize, pause and resume tests with the following command.

```sh
./build/HostCheck "$PWD/Output/Blueshift.saver"
```

## Apple TV

Open **Blueshift.xcodeproj** and select **Blueshift** on a tvOS 17 or later simulator. The app runs in the foreground. Press Select to open the controls, Up and Down to move, Left and Right to adjust, Back to dismiss, and Play/Pause to hold the current frame. The sleep timer releases the system idle lock. The app remembers your last look on this device.

| Control | Choices |
| --- | --- |
| Flight preset | Transit, Coast, Overdrive, Rush, Ice field |
| Exposure | Classic, Shutter, Long trails |
| Color | Ion, Nebula, Aurora, Solar, Frost |
| Speed | 0.25× to 2× |
| Trail density | 35–160% |
| Bloom | 40–160% |
| Brightness | 35–100% |
| Sleep timer | Off, 15, 30, 60 or 90 minutes |
| Replay jump | Press Select to close the panel and restart the entry with your current settings |

![Apple TV simulator controls](Docs/controls.jpg)

Use Product → Test on the TV scheme to exercise the remote controls, timer and settings restoration.

## Mac viewer

Move the pointer to show controls. Press **R** or click the circular arrow to replay the jump. Space pauses playback, H hides the controls and Shift-Command-E saves a still. Try the **Exposure** picker to switch the simulation between Classic, Shutter and Long trails.

The **BlueshiftMac** scheme builds the separate sandboxed viewer on macOS 14 or later. Both app targets share `codes.v1be.blueshift` for universal purchase. The screen saver has its own identifier and principal class. Supply your team in Xcode for distribution builds. Run `xcodegen generate` if you edit `project.yml`.

## Rendering and privacy

All three targets load the same [Metal source](Resources/Flight.msl). Frames are generated locally. No video, network services, audio, analytics or account is required.

This project is licensed under the [MIT License](LICENSE). The original Warp Drive macOS host notice remains in [Mac-LICENSE](Mac-LICENSE). See [security reporting](SECURITY.md).

## Viewer checks

Run `./Tools/CheckViewer.sh` on a Mac with Metal. It builds the Swift renderer, exercises all three modes in a hidden window and saves the resulting PNG files under `build/ViewerCheck/`. See [store copy and review instructions](Docs/Store.md).

<!-- BEGIN FLIGHT GALLERY -->
## The other flights

<div align="center">
<table>
<tr>
<td align="center" valign="top" width="33%">
<a href="https://github.com/ckorhonen/warp-drive">
<img src="Docs/Flights/warp-drive.jpg" width="240" alt="Warp Drive preview — Blue and amber starlight streaming toward a glowing horizon">
<br><strong>Warp Drive</strong></a>
</td>
<td align="center" valign="top" width="33%">
<a href="https://github.com/ckorhonen/warp-farpoint">
<img src="Docs/Flights/farpoint.jpg" width="240" alt="Farpoint preview — A distant sun through blue and copper clouds">
<br><strong>Farpoint</strong></a>
</td>
<td align="center" valign="top" width="33%">
<a href="https://github.com/ckorhonen/warp-crimson-drift">
<img src="Docs/Flights/crimson-drift.jpg" width="240" alt="Crimson Drift preview — Scarlet clouds with dark pockets and distant lightning">
<br><strong>Crimson Drift</strong></a>
</td>
</tr>
<tr>
<td align="center" valign="top" width="33%">
<a href="https://github.com/ckorhonen/warp-emberfall">
<img src="Docs/Flights/emberfall.jpg" width="240" alt="Emberfall preview — A rolling storm of glowing fragments and hot cinders">
<br><strong>Emberfall</strong></a>
</td>
<td align="center" valign="top" width="33%">
<a href="https://github.com/ckorhonen/warp-slipstream">
<img src="Docs/Flights/slipstream.jpg" width="240" alt="Slipstream preview — Blue shafts of light bending through a turning current">
<br><strong>Slipstream</strong></a>
</td>
<td align="center" valign="top" width="33%">
<a href="https://github.com/ckorhonen/warp-prism-run">
<img src="Docs/Flights/prism-run.jpg" width="240" alt="Prism Run preview — Fine white stars with restrained spectral edges on long trails">
<br><strong>Prism Run</strong></a>
</td>
</tr>
</table>
</div>
<!-- END FLIGHT GALLERY -->
