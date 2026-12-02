# AUDIT — jmgo-settings-plus-kd11cn (to become public) and jmgo-workbench (private)

Date 2026-12-02. Files **and** git history of both repos (each has 1 commit at audit time). Nothing pushed.

## jmgo-settings-plus-kd11cn
| Item | Result |
|---|---|
| Files > 90 MB | none (largest < 0.2 MB) |
| APK/dex/keys/keystores/logs/pcap | none tracked; `.gitignore` blocks them; `keys/`, `out/`, `inputs/*` ignored |
| Secrets/tokens (`testpass`, PEM, `ghp_`, API keys) | none; only grep-pattern text in `CLAUDE.md` |
| Credentials / broker | none; tests use `127.0.0.1` and throw-away `ha/secret` |
| IP / MAC / SSID / serial | none except `127.0.0.1`, `192.0.2.x` (documentation range) in tests, and `8.8.8.8`, `10.111.222.1` in the Region-Guard diff (public DNS / private tunnel constant) |
| Maintainer name/e-mail/private paths | none (`/workspace`, `/state`, user names, e-mail absent); git author is a placeholder |
| Russian mod / Chinese strings | only the search key `色温` in `scripts/step_english.py` and mentions in docs |
| Vendor/third-party code | **not zero**: 41 diffs contain 192 verbatim removed base lines; `patches/deleted-files.txt` = 74 base file names; `smali-added/` similarity 374/908 lines (generic API calls; `RegionGuardActivity`, `MemcSpeedItem` highest); `N3GithubUpdater` stub keeps vendor class/signatures; 3 credit handles of other people |
| Layer 2 content (Russian mod/hotfix) | **absent** (only the user-supplied `--mod` APK is required, SHA-256 checked) |
| **Verdict on going public** | **Do not flip to public yet** (rule: zero third-party code required). Also `gh` is not installed here, so nothing was created/pushed. Needs your written approval after you decide the points in `THIRD_PARTY.md` |

## jmgo-workbench (private)
Contains by design: stock APK (52 MB), vendor-derived layer-2 delta and overlay, framework resources. Checks: no file > 90 MB (largest: stock APK 52 MB; `layer2/modify.patch` 8.7 MB); no key/keystore/log/pcap; no maintainer e-mail/name; no API key or password. The maintainer's test key and its password (`build_E.sh`) were **not** copied; the cert fingerprint `b05da421…543e` appears in `CLAUDE.md` as an identifier only. Vendor/mod strings inside `layer2/` and `inputs/` (URLs, IPs of the vendor app, incl. a raw-IP diagnostics endpoint in the base app) are third-party content, not scanned for secrets by design — keep the repo private.

## To check by hand
1. Provenance of the stock APK: here it comes from the firmware package, **not** from an adb pull; confirm hash equality with `adb pull`.
2. Whether a private GitHub copy of vendor/mod files is acceptable to you (alternative: encrypted offline backup + keep only the public repo online).
3. Mod authors' permission/credits; JMGO terms.
4. `setup.sh`/Docker/installer on a real machine and projector (untested here).
5. Re-run the greps listed in `CLAUDE.md` before each push.
