# LSR investigation · KD11CN · 1.1.52.6

## Checkpoint 1 · 1.0.8 baseline

The device returned 1 for DISPLAY_LSR_ENABLE (0x202). DISPLAY_LSR_WHEEL_SPEED (0x207) was unavailable. The driver directory lists lsr_enable. A service flag alone cannot establish mechanical operation. JMGO describes its [LSR technology](https://global.jmgo.com/pages/about-us) as vibration based. The generic speed field has no confirmed unit or supported setter on KD11CN.

Only the public SDK constants were found in the decoded app. No stock LSR control or documented speed range was found. Keep the existing OEM hardware gate. No speed writes, direct sysfs writes, DBL changes or automatic LSR activation. Contrast work is deferred. The RGB captures show one saved OFF run and two ON runs. F/2 does not identify the dynamic iris state.

## Checkpoint 2 · 1.0.9 implementation

Open System → DLP diagnostics → LSR. Opening the panel only reads 0x202 and the bounded first bytes of /sys/class/jmgo_dlp/lsr_enable. Solid patches are for visual comparison. At ON/ON leave the factory state untouched. At disagreement or missing data, no activation. If OFF/OFF is confirmed again on explicit request, a single foreground trial requests 1 through the existing gated OEM setter and checks both flags. No startup hook, speed adjustment, retry loop or permanent enable option.

The app records a pending restoration before requesting ON. STOP, Back, a detected sleep, closing the panel, failure or the 10-second timer requests restoration of the original OFF state. The stop request runs on the same worker and cannot interrupt a blocked Binder transaction. A process kill, suspend, power loss or rejected command can prevent timely restoration. Reopen LSR and verify both flags. If a pending trial is recorded and both flags are ON, a manual restore action is offered. Only use it if the original OFF state still applies. Never infer mechanical operation from these flags.

## Checkpoint 3 · verification and next step

The automated flag matrix covers both binary states, incomplete responses, transport failures and mismatches. Build and comparison results are attached to the GitHub Actions run. Physical acceptance remains open. Record both flags after opening LSR on 1.1.52.6. If both are ON, investigate optical performance or manufacturer support before considering further changes. If unreadable, inspect the matching Hippo service and native LSR implementation first. Do not infer a speed or an increased setting from the unavailable 0x207 result.
