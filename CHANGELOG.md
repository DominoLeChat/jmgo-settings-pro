# Changelog

All versions target the **JMGO N5S Ultra Max (KD11CN)** on firmware **1.1.52.6**. From 1.0.1 on, each one installs directly over the previous one and keeps your settings.

## 1.3.4 · Focus that follows the lens more closely

*2026-12-26 · Not tested on a projector at release.*

### ✨ New
- **Focus on the phone page:** small and large − / + steps and an **Autofocus** button. After a step by hand, the temperature is followed again from the next autofocus or start.

### ⚡ Improved
- **Finer focus tracking.** The focus follows the lens about every two degrees instead of three to five, with at least two minutes between corrections.
- **Nobody in front can disturb it.** Corrections reuse the distance of your last autofocus. The distance is only measured after a start, usually once, to notice that the wall is farther than before.
- **Sharp sooner.** The first correction comes about one minute after a start.
- **Motor zero kept out of films.** After 80 autofocuses JMGO sends the lens to its end stop to count its steps from zero again, which should blur the picture for a moment. The app does this at a start, once 60 are reached.
- **Iris choices on two lines** on the phone page instead of three.

## 1.3.3 · Focus tracking by default, phone remote and iris

*2026-12-26 · Focus correction used for an hour and a half on a projector: the picture stayed sharp. The phone page changes were not tested at release.*

### ✨ New
- **Iris on the phone page:** choose Dynamic or a fixed position from F/2 to F/7.

### ⚡ Improved
- **Follow lens temperature** is on by default. If you had already turned it on or off, your choice stays. JMGO's own **Autofocus** switch is left as it is.

### 🐛 Fixed
- **Phone remote:** the arrows move through every menu page, including short ones, and quick taps are no longer lost. The main menu's left column is listed and the selected line is highlighted.

## 1.3.2 · Focus that follows the lens temperature

*2026-12-25 · Used for an hour and a half on a projector the next day: the picture stayed sharp.*

### ✨ New
- **Follow lens temperature**, at the end of **Projection → Focus**. The focus point of this resin lens moves as it warms up, and JMGO's own check misses a slow warm-up. The app asks JMGO's autofocus for a new position after a start and while the lens warms up, without a test pattern or keystone change.
- **It waits for a clear view.** Three distance measures, half a minute apart, must agree, and JMGO's eye protection must not be dimming the picture for someone. If in doubt, the lens stays where it is.
- **Your manual focus is respected** until the next start. The option's help text shows the last correction, or why one is waiting.

## 1.3.1 · Lighter background work and a stability log

*2026-12-24 · Not tested on a projector at release.*

### ✨ New
- **Stability log** in **Projector health**: app memory, free memory, last sudden restart and last abnormal stop of the app. It survives a power cut and stays on the projector.

### ⚡ Improved
- **Lighter in the background.** The settings button service no longer looks for the stock menu 20 times a second all day, and the temperature history is written once a minute instead of every five seconds.

### 🐛 Fixed
- **Memory leak** on the Hotspot page, which stayed in memory each time it was opened.

## 1.3.0 · Laser hours, dust detection and a new phone page

*2026-12-22 · Not tested on a projector at release.*

### ✨ New
- **Laser hours:** the total and the time at each power level, counted from this version on.
- **Dust detection:** compares the cooling over several weeks and tells you when the projector has to work clearly harder. It learns during the first ten measured evenings.
- **Remote button actions:** Freeze picture, Black screen and Shutdown timer.

### ⚡ Improved
- **New phone page** with five tabs, larger controls, light or dark, and plain words instead of raw values.
- **DLP diagnostics** opens on a verdict and six cards. The technical values are below, the other pages under **Tools**.

### 🔒 Privacy
- Removed Tencent's crash reporter, the old Settings+ report upload and the JMGO request that sent the serial number and MAC addresses.

## 1.2.1 · Fan speed fix and iris / DBL recording

*2026-12-22 · Not tested on a projector at release.*

### ✨ New
- **Iris and AI DBL recording:** records the laser levels and the iris position for one minute, then shows the lowest level, how smooth the changes are and how the colours drift. It only reads.

### 🐛 Fixed
- **Fan speed** is shown in real RPM again, and the seven-day history is repaired. Versions 1.1.8 to 1.2.0 showed five-digit values. Home Assistant keeps the wrong values that it recorded.

## 1.2.0 · Fresher temperatures and iris wear

*2026-12-22 · Not tested on a projector at release.*

### ✨ New
- **Iris wear counter:** movements of the day, total and motor steps, in Projector health, on the phone page and in Home Assistant.
- **Measured VRR rate** in JMGO's gaming bar, for example **118 Hz**.
- **Picture → Show VRR rate** turns on an overlay that JMGO built into the firmware and left off.

### ⚡ Improved
- **Fresher temperatures**, taken from the messages that the JMGO service sends about every 10 seconds, with no extra hardware reading.
- **Home Assistant and the phone page** get current temperatures at each update instead of one sample for 15 minutes.
- **First laser alert** at 55.5 °C instead of 55 °C.
- **JMGO style** on the remaining screens and dialogs.

## 1.1.9 · AI DBL state on the switch

*2026-12-22 · OFF reading confirmed on a projector. ON reading and correction not confirmed at release.*

### ✨ New
- **Real state on the switch.** The AI dynamic black 2.0 switch shows whether the DLP chip reports it as active. The state is also published over MQTT.

### ⚡ Improved
- Every AI DBL change is checked, and corrected once if needed.
- The menu closes when the installer opens after an update download.

## 1.1.8 · AI DBL chip check, heat and fan alerts

*2026-12-21 · Not tested on a projector at release.*

### ✨ New
- **AI DBL chip state** in DLP diagnostics, next to the requested state. The app sends one correction if they differ after boot, wake or **Read DLP**.
- **Stopped fan alert.**

### ⚡ Improved
- Temperature monitoring starts with the app, and laser alerts come earlier.
- Automatic AI DBL activation waits for safe laser and DMD temperatures.
- Added menus follow the JMGO look and navigation.

### ⚠️ Known issues
- A badly timed chip read can briefly show a temperature sensor warning.
- Fan speeds are wrong in this version. Fixed in 1.2.1.

## 1.1.7 · Clearer manual focus and calibration

*2026-12-21 · Not tested on a projector at release.*

### ⚡ Improved
- **Manual focus** starts on the live source without the app's dimming, followed by rings and line pairs.
- **Guided SDR calibration** adds hints for each step, Before / After for each control and a final review.

## 1.1.6 · Guided SDR calibration

*2026-12-21 · Not tested on a projector at release.*

### ✨ New
- **Guided visual calibration** with a live source preview, undo for each setting, and separate black level and light output.
- **Manual focus on the live source**, with a 3840 × 2160 HDMI target included.

### 🐛 Fixed
- Top spacing of the Applications page.

## 1.1.5 · More calibration charts and an HCFR relay

*2026-12-21 · Not tested on a projector at release.*

### ✨ New
- **Six more visual SDR charts** with adjustment tips, and a third manual focus chart.
- **Windows relay for HCFR** when the projector cannot listen directly. HCFR also shows the failing port.

### ⚡ Improved
- Applications is the first entry in General, and Stock layout the last one in System.

## 1.1.4 · App management and direct HCFR mode

*2026-12-21 · Not tested on a projector at release.*

### ✨ New
- **General → Applications** can uninstall apps and clear their data. Clearing the cache applies to all apps and asks first.
- **HCFR direct mode** (experimental SDR), with a Python fallback.

### ⚡ Improved
- Native weather, AI sound and confirmation dialogs.

### 🐛 Fixed
- In-window focus charts are back.

## 1.1.3 · Web control, file manager and HCFR

*2026-12-21 · Not tested on a projector at release.*

### ✨ New
- **Native Web control, Applications and Management pages** under System.
- **File manager** inside the paired Web control. Use it only on a trusted network.
- **HCFR pattern generator** (experimental SDR), with an optional Python bridge.
- **UHD surfaces** for focus and calibration, and **Stock layout** in JMGO Temp.

## 1.1.2 · Local web control and focus charts

*2026-12-21 · Not tested on a projector at release.*

### ✨ New
- **Local web control** from a phone or computer, with a separate file mode. Traffic is not encrypted, so use it only on a trusted network.
- **Android app management** and **manual focus charts**.
- **Confirmation** before automatic positioning.
- **DMD temperature alerts.**

### ⚡ Improved
- Region Guard asks for Android's VPN consent unless it is turned off.

## 1.1.1 · Management page

*2026-12-21 · Not tested on a projector at release.*

### ✨ New
- **System → Management** for Home Assistant, projector health and optional local control.
- **Calibration patterns** in Picture, adjusted with Up / Down.

## 1.1.0 · White point for each AI DBL state

*2026-12-20 · Not tested on a projector at release.*

### ✨ New
- **Automatic white point profiles.** Kelvin and DUV are remembered together for AI DBL on and off, in each picture mode. Set each state once and the app switches between them, including when Gaming mode changes AI DBL.

## 1.0.9 · Laser speckle reduction check

*2026-12-20 · Not tested on a projector at release.*

### ✨ New
- **LSR page** in DLP diagnostics compares the driver and the service, with an experimental 10-second trial when both report OFF.

## 1.0.8 · RGB trace

*2026-12-20 · Not tested on a projector at release.*

### ✨ New
- **RGB trace** shows up to 90 seconds of laser driver samples without extra readings.
- **Read DLP** adds two experimental LSR values and the visible driver node names.

## 1.0.7 · Read DLP

*2026-12-20 · Not tested on a projector at release.*

### ✨ New
- **Read DLP** requests ten service values once, slowly and read-only.

### ⚡ Improved
- The optional AI DBL restart also recognises a sleep and wake pair from the existing monitor.

## 1.0.6 · Wake log

*2026-12-20 · Not tested on a projector at release.*

### ✨ New
- **Wake log** in DLP diagnostics: the last 12 wake events, timer, cooldown and AI DBL checks.

### 🐛 Fixed
- A missed screen-off event is handled at a later wake.

## 1.0.5 · Optional AI DBL restart

*2026-12-20 · Activation by the chip not confirmed at release.*

### ✨ New
- **DBL restart**, off by default: turns AI DBL off and on after boot or wake when it is saved as ON and the picture settings allow it.

## 1.0.4 · Clearer app updates

*2026-12-20*

### ⚡ Improved
- **New update window** for TV remotes, with megabytes, progress and verification. Hide it and find it again in **System → Check for app updates**.

## 1.0.3 · Readable DLP diagnostics

*2026-12-20 · Scrolling panel tested on a projector.*

### 🐛 Fixed
- DLP readings are no longer cut off. Up / Down scrolls, Left / Right selects an action.

## 1.0.2 · DLP diagnostics

*2026-12-20 · The text could be cut off on the projector. Fixed in 1.0.3.*

### ✨ New
- **DLP diagnostics** panel under System. It only reads.

### ⚡ Improved
- Shorter All Settings button and aligned network indicators.

### ⚠️ Known issues
- Install this version by hand over 1.0.1, because the GitHub repository was renamed.

## 1.0.1 · App updates

*2026-12-20 · Tested on a projector.*

### ✨ New
- **Automatic update checks.** New versions are offered when you open the settings, or from **System → Check for app updates**. Android asks before installing. The projector firmware is never touched.

## 1.0.0 · First release

*2026-12-20 · Tested on a projector.*

### ✨ New
- First version of JMGO Setting Pro, based on Settings+ L13.

### ⚠️ Known issues
- It uses a new signing key. Save your preferences and uninstall the L13 clone before installing. Keep JMGO's original Settings app.
