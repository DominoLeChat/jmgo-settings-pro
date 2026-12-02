# CLAUDE.md — jmgo-workbench (private). Read this first: local chat history is NOT transferable; everything you need is here.

## Mission
Maintain a modified JMGO KD11CN settings app ("JMGO Settings+", package `com.jmgo.setting.clone`) and reproduce it **1:1** from the original stock APK. Latest functional tested version: **L11** (versionCode 3862). Firmware targeted 1.1.52.6 (stock settings 8.1.1158); earlier 1.1.31.25 (8.1.987).

## First thing to do in a session
1. `./setup.sh` (< 5 min). 2. `./build.sh --out /tmp/x` is NOT possible if /tmp is `noexec` (apktool runs an extracted aapt2): use `--out "$PWD/out"`. 3. Success = `RESULT: 1:1 reproduction confirmed` (printed only if all checkpoints pass; any failure exits non-zero). Negative test: `./tools_test_negative.sh` (cp1/cp2/cp3 must each fail) (checkpoint 1 tree after layer 2 = 17 517 files, checkpoint 2 final tree = 17 462 files, checkpoint 3 = 3 728 APK entries identical, 0 differences).
**Network domains needed:** deb.debian.org (or archive.ubuntu.com), github.com, objects.githubusercontent.com, release-assets.githubusercontent.com, dl.google.com, maven.google.com. Nothing else.

## Layers
1. Vendor stock APK (`inputs/stock`, SHA-256 `47ccbf02…cc6`). 2. Community mod delta (`layer2/`, derived from Russian "Settings+ v1.19 beta" + hotfix en9 by its authors; descends from stock 8.1.987). 3. Maintainer layer K1…L11: public part in `public/` (src/java MQTT, smali-added, patches), vendor-ported part in `inputs/overlay/` (dynamic iris/aperture files, `lensAuto.json`).
A 1:1 difference is a pipeline bug: fix the pipeline, **never L11**. Functional changes (e.g. neutralising the base diagnostics upload to a raw IP, removing the iris menu, new features) must be **separate optional patches** in a new version with higher versionCode, signed with the maintainer's key, and a new checkpoint file.

## Rules (from the maintainer)
Never modify old files/deliverables (new work dir per variant); same package, strictly higher versionCode; always the maintainer's key for real builds (cert SHA-256 b05da421…543e — the key itself is NOT in any repo; ask the maintainer); report in French, UI in English; no change to firmware, protections, thresholds, fan, lasers, iris-motor logic; no thermal/fan writes; optional features default OFF; do not modify Region Guard; deliver a function only if screen/assets/inputs are proven present; no sub-agents; report as "prouvé / compilé / à tester"; one bug per version; rollback = reinstall previous APK. Same checks every time: linking, types, manifest, permissions, switch tables, resources, assets (`public/scripts/checks`, baselines in `public/CLAUDE.md`).

## Technical memory (hard-won)
* **JDK 17 mandatory** (pinned by `public/tools/jdk17.sh`, via `tools_env.sh` in setup.sh/build.sh; stops if java/javac ≠ 17): with JDK ≥19 `Float.toString` changed, so apktool writes `# 3.3229018E9f` instead of `# 3.32290176E9f` in `SettingService.smali` ⇒ checkpoint 1 fails (dex unchanged). Locale irrelevant (C.UTF-8 = POSIX).
* Tools: apktool 3.0.3 (`-Djava.io.tmpdir` on an exec-able dir), r8/d8 8.0.40 + android-34.jar for Java (added as the next `classesN.dex`, stored uncompressed), zipalign -p 4, apksigner v1/v2/v3. `apktool` from apt fails on `$` names.
* Class groups must come from the same version (obfuscated short names). After resource merges audit `packed-switch` on view ids (→ `sparse-switch`).
* UI model, firmware facts (AI DBL/HFR/VRR, 3D value 3), MQTT design: see `public/CLAUDE.md` and `public/CHANGELOG.md`.
* Pending/untested on device: Frame Packing (L11), dialog look (L9–L10), MQTT end to end. Base app still contains `SettingsPlusDiagnostics` (HTTPS to a raw IP) — unchanged.

## Don't
Commit keys, APKs (other than inputs/stock), logs, device identifiers, broker credentials, IP/MAC/SSID/serials. No API keys or passwords: if authentication is missing, stop and tell the maintainer the exact command.
