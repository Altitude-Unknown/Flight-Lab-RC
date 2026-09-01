# Flight Lab RC

Flight Lab RC is a noncommercial derivative of PicaSim for use with the
Altitude Unknown RC Bluetooth transmitter.

The aircraft, scenery, simulation engine, and most of the application are
PicaSim, created by Danny Chapman and contributors. The upstream source is at
https://github.com/Rowlhouse/PicaSim. The complete upstream license remains in
`LICENSE.txt`; third-party components and assets retain their own licenses.

Flight Lab-specific changes are intentionally small so that the proven PicaSim
flight models remain untouched:

- separate macOS preferences under `Altitude Unknown/Flight Lab RC`;
- Altitude Unknown RC Tx four-axis defaults and a loadable controller preset;
- Flight Lab RC window and start-screen identity; and
- a Flight Lab RC macOS application bundle.

## Apple Silicon debug build

```sh
VCPKG_ROOT=/path/to/vcpkg cmake --preset macos-arm64
VCPKG_ROOT=/path/to/vcpkg cmake --build --preset macos-arm64-debug
cd data && ../build/macos-arm64/Debug/PicaSim
```
