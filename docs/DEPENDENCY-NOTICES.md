# Dependency and asset notices

Campus Café uses Odin and its `vendor:raylib` package. Odin is distributed under BSD-3-Clause (https://github.com/odin-lang/Odin/blob/master/LICENSE); Raylib is distributed under the zlib/libpng license (https://github.com/odin-lang/Odin/blob/master/vendor/raylib/LICENSE). The default font is embedded in Raylib, not separately distributed by this project. The project's seven PNGs and five WAVs were created specifically for the game with AI assistance; see root `ATTRIBUTION.md` for each source. No third-party game art, recordings, or fonts are separately bundled.

The release script attempts to copy the notices from the **installed** Odin toolchain and Raylib package. Review `licenses/` inside the candidate ZIP and include the applicable license notices from your exact installed distribution, plus any redistributable DLL and its applicable notice if needed. This avoids assuming the current upstream license file matches the local compiler version.
