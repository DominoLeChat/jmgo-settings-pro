# jmgo-workbench (PRIVATE — never make public)

Full reproducible pipeline: **original stock settings APK (8.1.1158, firmware 1.1.52.6) → community-mod delta (layer 2) → maintainer layer (layer 3) → signed APK identical 1:1 to `JMGO_SettingsPlus_L11.apk`** (signature aside).

Contains proprietary/third-party material (stock APK, vendor-derived delta and overlay, framework resources). Keep this repository private.

```
./setup.sh                 # tools (see network domains in the file)
./build.sh                 # stock -> L11 with 3 hash checkpoints; prints "RESULT: 1:1 reproduction confirmed"
./build.sh --tree-only     # stop after the source tree (faster)
./build.sh --reference /path/JMGO_SettingsPlus_L11.apk   # extra direct comparison
```
Layout: `inputs/` (stock APK, frameworks, overlay) · `layer2/` (delete list, `modify.patch`, `files/`) · `public/` (copy of the public repo: layer 3 public part + tools) · `checkpoints/` (hash lists) · `tools_*` · `PIPELINE_FEASIBILITY.md` · `CLAUDE.md` · `AUDIT.md`.
The signing key is generated on first run (`public/keys/`, git-ignored); the maintainer's historical key is **not** here, so SHA-256 of the APK differs from L11 but every entry is identical.
