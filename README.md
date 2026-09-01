# Flight Lab RC

Flight Lab RC is a free, noncommercial radio-control flight simulator with
realistic RC aircraft, panoramic and 3D flying sites, wind, thermals, challenges,
and transmitter/gamepad input.

It is a direct derivative of [PicaSim](https://github.com/Rowlhouse/PicaSim),
created by Danny Chapman and contributors. Flight Lab RC keeps PicaSim's proven
aircraft and physics together; it does not translate the models into another
flight-dynamics engine. The original project history, copyright notices, asset
permissions, and PolyForm Noncommercial 1.0.0 license are preserved.

## Downloads

Download the current package from the GitHub Releases page:

- **macOS:** `Flight-Lab-RC-macOS-*.dmg` (Apple Silicon and Intel)
- **Windows:** `Flight-Lab-RC-Windows-x64-*.zip`
- **Raspberry Pi:** `Flight-Lab-RC-Raspberry-Pi-*-aarch64.AppImage`

The Raspberry Pi build requires a 64-bit Raspberry Pi OS desktop with OpenGL.
After downloading the AppImage, mark it executable before launching it:

```sh
chmod +x Flight-Lab-RC-Raspberry-Pi-*.AppImage
./Flight-Lab-RC-Raspberry-Pi-*.AppImage
```

## Altitude Unknown RC Transmitter

Connect the transmitter before launching Flight Lab RC. On macOS, the validated
default HID layout is applied automatically:

| Tx2 axis | Flight control |
|---|---|
| 0 | Roll |
| 1 | Pitch |
| 2 | Yaw (reversed) |
| 3 | Throttle |

The same mapping is available from **Settings → Joystick → Load** as
`Altitude Unknown RC Tx`. Other SDL-compatible transmitters and gamepads can be
mapped in the same Joystick screen.

## Building

The complete source and pinned dependencies are included. Clone recursively:

```sh
git clone --recurse-submodules https://github.com/Altitude-Unknown/Flight-Lab-RC.git
```

Platform build details are in [FLIGHT_LAB.md](FLIGHT_LAB.md) and the upstream
PicaSim build documentation retained in the Git history. GitHub Actions builds
native macOS, Windows x64, and Linux ARM64 release packages.

## License and attribution

Flight Lab RC is available only for noncommercial purposes under the terms in
[LICENSE.txt](LICENSE.txt). PicaSim source and some data are covered by that
license. Bundled third-party code and aircraft/scenery assets retain their own
licenses and permissions. Images and model files authorized for PicaSim remain
inside this direct derivative and must not be extracted for unrelated projects
without permission from their respective authors.

Flight Lab-specific changes are summarized in [FLIGHT_LAB.md](FLIGHT_LAB.md).
