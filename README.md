# Blueshift

Start in a field of stars. Blue streaks stretch across the sky, then a brief white flash opens into a rolling tunnel of blue and violet cloud.

![Blueshift rendered in Metal](Docs/preview.jpg)

[Build checks](Docs/Verification.md) · [Apple TV controls](#apple-tv) · [Mac viewer](#mac-viewer)

The entry plays once, lasting about five seconds at normal speed. It includes one bright flash. The tunnel then runs continuously.

## Mac screen saver

Run `./build.sh` on a Mac with the Xcode command line tools. Open **Output/Blueshift.saver** to install for your account, then select **Blueshift** in Screen Saver settings. The universal binary requires a Metal-capable Mac running macOS 13 or later. Local builds use an ad hoc signature.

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

The original Warp Drive macOS host is covered by [the upstream MIT notice](Mac-LICENSE). All other rights reserved. See [security reporting](SECURITY.md).

## Viewer checks

Run `./Tools/CheckViewer.sh` on a Mac with Metal. It builds the Swift renderer, exercises all three modes in a hidden window and saves the resulting PNG files under `build/ViewerCheck/`. See [store copy and review instructions](Docs/Store.md).
