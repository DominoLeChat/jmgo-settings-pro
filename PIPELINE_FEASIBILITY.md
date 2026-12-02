# PIPELINE_FEASIBILITY — original stock APK → L11, 1:1

Date 2026-12-02. Read-only analysis, then a pipeline built and verified.

## A. Original APK
* **Not present** in `/workspace/tools/stock` and **no adb** in this sandbox (also no device access by rule) → I used the copy of the same file that sits in the 1.1.52.6 firmware package you supplied (`firmware_new/…/JmGOSetting_OS8.0.apk`, byte-identical to `/workspace/JmGOSetting_OS8.0.apk`), copied to `/workspace/tools/stock/`.
* SHA-256 `47ccbf02ca7f748c5b58c4da077cdd98eb33b021eeb21669007102708f8f4cc6`, package `com.jmgo.setting.x`, versionName **8.1.1158** (vc 3795), signer (platform key) `b2692f5af3e09bad02cfda14f9c9ea9bdc0f678e18c10bcd8a88c5a964fc31e9`, firmware 1.1.52.6.
* **To ask you:** run `adb connect <IP>:5555; adb shell pm path com.jmgo.setting.x; adb pull <path>` and send me `sha256sum` of the pulled file (it should equal the hash above). `install.sh` does this check itself. Full package list of the projector: `adb shell pm list packages -f > packages.txt` (not available to me; not needed by the pipeline).

## B. Origin of every difference (current stock 8.1.1158 → L11, 17 517 files)
| Origin | Files | Lines / notes |
|---|---:|---|
| (1) Vendor code, identical to current stock | 14 391 | unchanged |
| (1') Vendor code of the **older** stock 8.1.987 (fw 1.1.31.25), which the mod is built on; differs from the current stock | 1 264 | the mod reverts 8.1.1158 files to 8.1.987 |
| (1'') Files of stock 1.1.52.6 absent from the mod base (removed) | 398 | |
| (2a) Russian mod layer (v1.19 beta) | 1 138 | vs 8.1.987: 308 files changed + 1 036 added, ≈ 26 900 changed lines (includes package rename `.x`→`.clone`) |
| (2b) Hotfix author layer (en9) | 431 (+64 deleted) | ≈ 6 400 changed lines |
| (3) My layers K1…L11 | 238 files (231 modified, 19 added, 74 deleted vs hotfix) | ≈ 21 900 changed lines (incl. blanked locales); public part: 18 added + 41 diffs (362 added lines); private overlay: 16 vendor-derived files |

**Is layer 2 expressible as patches applied to the original APK? Yes — proven.** Delta stock 8.1.1158 → hotfix tree: 464 deletions, 1 541 text diffs (8.7 MB, 134 k lines, `git apply --unidiff-zero`), 1 436 file copies (1 401 added + 35 binary-modified; 19 MB; 53 binaries = png/webp/so, 1.3 MB). Largest file 8.7 MB (< 90 MB). Caveat: because the mod descends from 8.1.987, this delta *contains* older vendor code too, so it is vendor-derived and **private only**.

## C. Other firmware / other original APK
No guarantee. 8.1.987 → 8.1.1158 differ in 1 394 files / 115 k lines. The delta is pinned to the exact stock hash: other APK ⇒ different tree ⇒ hunks fail or checkpoint 1 (tree hash) fails; the pipeline refuses before building. Detection: SHA-256 + `aapt2 dump badging` (versionName/Code) + signer cert + `getprop ro.system_ext.build.version.incremental` (done by `install.sh` and `build.sh`). Supporting another firmware = regenerate layer 2 from that stock (`tools_make_layer2.py`) and port the mod to it, then test on device.

## Decision (automatic fallback rule)
* **Private `jmgo-workbench`:** complete pipeline stock → L2 delta → L3 → signed APK, with 3 hash checkpoints.
* **Public `jmgo-settings-plus-kd11cn`:** layer 3 public part + tools + installer only. Layer 2, vendor code and the 16-file overlay stay out; the public script requires *your own* mod APK (SHA-256 checked). **Not made public** without your written approval in chat (and the audit still shows 192 verbatim base lines in diffs, so it would not qualify anyway).

## Result
`./build.sh` (workbench): checkpoint 1 tree after layer 2 = mod tree (17 517 files) ✔ · checkpoint 2 final tree = L11 source tree (17 462 files) ✔ · checkpoint 3 APK entries (3 728, signature aside) = delivered L11 ✔ and direct comparison with `/workspace/out/JMGO_SettingsPlus_L11.apk` ✔ (0 differences). L11 SHA-256 (maintainer key) `38f45e93…41a5`; the rebuilt one differs only by signature (new key).
