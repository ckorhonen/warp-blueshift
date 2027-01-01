# Blueshift 1.2.0 checks

Run `./build.sh` and the host check in the [README](../README.md). Run `./Tests/CheckFrameRate.sh` to check Save, Cancel, restoration and GPU frame counts in a disposable copy with isolated preferences. For Apple TV, run the scheme’s remote tests and check the [Frame rate row](controls.jpg) after relaunch.

The default scene and the Metal shader are unchanged. The release includes the same 15 seconds at 24 fps (360 frames) and 60 fps (900 frames). Both MP4s are 1920 × 1080. A 60 Hz output holds alternating frames for two and three refreshes in Cinematic mode.

## Previous release evidence

### Blueshift 1.1 preview 8 verification

Xcode 27.3 built version 1.1 (build 9) of the Mac viewer, tvOS device and simulator Release targets from clean exports. The Mac screen saver and both apps use the same [Metal program](../Resources/Flight.msl).

| Check | Result |
| --- | --- |
| Mac screen saver | Developer ID signature, notarization and stapled ticket verified on the extracted universal arm64 and x86_64 bundle |
| Mac host | Preview and full-size views passed all 11 checks. The pause test waits for pending GPU work and injects a late animation tick before checking the frame count |
| Motion | Landscape and portrait renders remained animated across the 64-second shader clock boundary |
| Tunnel continuity | Each of 16 raw Metal frames matched Preview 7 byte for byte. Both orientations were checked at 4.5, 5, 8, 63.95, 64, 64.05, 127.95 and 128 seconds |
| Mac viewer | All three exposure settings exported 960 × 540 PNGs |
| Apple TV simulator | The remote test passed for presets, exposure, color, speed, trail density, bloom, brightness, sleep, wake, pause and restoration after relaunch |
| Replay jump | The remote test selected Replay jump and dismissed the controls. The first capture shows stars and the next one, six seconds later, shows the tunnel |
| Apple TV 4K simulator | Two 3840 × 2160 captures of the Release build showed motion |

[Default flight](preview.jpg)

Metal source SHA-256 `7d524d9b698150f35803b78e94bbed2e6e88f3b362746e67c5d101c215f4bdfe`

Rendered 900 frames at 1920 × 1080. Mean GPU time 1.091 ms. The timing covers GPU execution during offscreen capture on the development Mac. A physical Apple TV, a physical Siri Remote, an Intel Mac, installation through System Settings and the Mac save panel remain untested.
