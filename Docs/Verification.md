# Blueshift 1.1 preview 5 verification

Xcode 27.3 built version 1.1 (build 6) of the Mac viewer, tvOS device and simulator Release targets from clean exports. The Mac screen saver and both apps use the same [Metal program](../Resources/Flight.msl).

| Check | Result |
| --- | --- |
| Mac screen saver | Developer ID signature, notarization and stapled ticket verified on the extracted universal arm64 and x86_64 bundle |
| Mac host | Preview and full-size views passed all 11 checks. The pause test waits for pending GPU work and injects a late animation tick before checking the frame count |
| Motion | Landscape and portrait renders remained animated across the 64-second shader clock boundary |
| Mac viewer | Three 960 × 540 PNG exports. The exposure modes all gave distinct renders at 6.4 seconds |
| Apple TV simulator | The remote test passed for presets, exposure, color, speed, trail density, bloom, brightness, sleep, wake, pause and restoration after relaunch |
| Replay jump | The remote test selected Replay jump and dismissed the controls. The first capture shows stars and the next one, six seconds later, shows the tunnel |
| Apple TV 4K simulator | Two 3840 × 2160 captures of the Release build showed motion |

[Remote controls](controls.jpg) · [Default flight](preview.jpg)

Metal source SHA-256 `d3381817cc4e104bb00aaf2bba9294982446e24e7050a5b398fd38ef2aed9526`

Rendered 900 frames at 1920 × 1080. Mean GPU time 1.000 ms. The timing covers GPU execution during offscreen capture on the development Mac. A physical Apple TV, a physical Siri Remote, an Intel Mac, installation through System Settings and the Mac save panel remain untested.
