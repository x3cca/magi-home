# MAGI Home — the NERV phone, brought back to life

In 2012 Sharp released the SH-06D, a phone dressed up as the work
terminal of NERV, the organisation from *Evangelion*. Rather than a
themed skin over an ordinary launcher, it shipped a MAGI-branded home
screen with its own widgets throughout, plus a companion app called
NERV Staff. Because that software was bound to that one handset, it
had no life beyond it.

This project ports those apps to modern Android. The aim is
preservation: keep the original programs usable on a current phone,
with the smallest adaptations needed to run them there, instead of
rebuilding the look from scratch.

There are 19 apps in all:

- the MAGI Home launcher;
- 17 widget apps — analogue and digital clocks, calendar, battery,
  CPU, memory and storage counters, antenna level, earphone and USB
  detectors, Google Search, news, weather, location, phone number,
  MAGI Unique ID, and the memo pad;
- NERV Staff.

## Compatibility notes

Development and testing have centred on a **Pixel 9 Pro Fold**,
folded and unfolded, running a current Android release. The port
carries shims for platform APIs that newer Android versions have
removed, and several layouts were refitted for the folded and inner
screens.

Please expect a few edges:

- Other phones and aspect ratios are not equally exercised, so
  sizing that suits the test handset may need adjustment elsewhere.
- Weather, news and location features need network access.
- Pieces that once talked to SH-06D-only Sharp and NTT docomo
  services are adapted or stubbed for a modern phone, so behaviour
  tied to the original handset may differ or be inert.
- Release contents are selective (explained below): the newest
  release is not necessarily a complete set, and in particular it
  may not contain the launcher.
- The English subtitles for Maya's calls in NERV Staff (`en/calls.txt`)
  were translated by ear from the original voice lines, so an
  occasional word may be off.

## Installing on your phone

[<img src="png/obtainium.png" width="180" alt="Get all 19 apps on Obtainium">][install-all]

1. Install [Obtainium](https://obtainium.imranr.dev/) and tap the button
   above on your phone. Confirm the import of all 19 apps.
2. In Obtainium, select the MAGI Home apps you want and tap **Install**.
   Allow Obtainium to install apps and confirm Android’s prompts.
3. Set MAGI Home as your default home app. Long-press the home screen to
   add widgets and open NERV Staff once to initialise its alarms.

Obtainium tracks each app separately and looks back through older
releases for the newest copy of each APK. You can also import
[`obtainium.json`](obtainium.json) from a file if the button doesn't open.

For manual installation, download `MAGIHome.apk` and any widgets you
want from [Releases](https://github.com/x3cca/magi-home/releases).
Each release contains only the apps that changed.

One signing rule applies throughout: Android accepts an update only
when it is signed with the same key as the copy already installed.
An app signed with a different key (for example, one you built
yourself) cannot update a release build, or vice versa — uninstall
the old copy first, then install the new one.

## A tour of the repository

| Path | What it holds |
| --- | --- |
| `apps/` | Sharp's original APKs as shipped on the SH-06D |
| `smali.r2/`, `patch3.py`, `patches.py`, `java/` | The launcher and the changes made to port it |
| `w/`, `wbuild*.py`, `live.py`, `japps/` | The widgets and NERV Staff |
| `en/` | The English translation of NERV Staff, including the call subtitles in `en/calls.txt` |
| `hires/`, `vec/`, `drawn/`, `sr/out/` | Sharper artwork redrawn from the originals |
| `tools/` | The smali and baksmali tools; `tools/get.sh` downloads the rest |
| `build_all.sh`, `ver.sh`, `sign.sh` | Build all 19 apps, stamp the version, and sign them |
| `obtainium.json`, `obtainium.py`, `pick.py` | The full app list for Obtainium, and the changed-app selection used by releases |
| `.github/workflows/release.yml`, `key.sha256` | The manual release workflow and the expected signing-certificate hash |
| `env.sh.example`, `go.sh`, `wx.sh`, `mm.sh`, `run.sh`, `snap.sh`, `rec.sh`, `lean.sh` | On-phone development helpers (see below) |

Two further notes for anyone browsing: `survey.py` studies a
firmware dump of the original phone, but that dump is not in this
repository, so the script stands as a record rather than a runnable
step; and various scripts without a header comment are one-off
experiments from during the port, kept for reference and not part of
the supported build.

## Building it yourself

Building all 19 apps from source needs:

- Linux
- Java 21
- Python 3 (plain `python3` suffices for an ordinary build)
- `curl` and `unzip`

Then run:

```sh
./build_all.sh [VERSION]
```

This builds and signs every app into `dist/` (and fails if the count
is not 19). Before building, the script runs `tools/get.sh`, which
fetches the larger tools that do not belong in git — ecj, r8,
uber-apk-signer, an `android.jar` for platform 34, and aapt2
(extracted from Apktool) — verifying each download against its
pinned SHA-256 hash, so a build fetches the same tools every time.
The version stamped into the apps comes from `ver.sh`, which
defaults to the newest git tag so that hand-built apps install over
released ones.

### Redrawing the artwork

Most builds need nothing beyond the above. Regenerating the sharper
artwork in `vec/`, `hires.py`, and `sr/` is the exception: it needs
a virtual environment named `venv/` with Pillow, numpy, scipy,
fontTools, and potracer installed in it. (`build_all.sh` uses
`venv/bin/python` when that environment exists.)

## Signing

Android will not install an unsigned app. Builds here are signed
with a keystore named `port.jks` (key alias `port`) whose password
lives in a `.kspass` file. Neither belongs in git — create your own
and keep them safe, with a backup: losing them means nobody can
update apps signed with that key in place.

```sh
keytool -genkeypair -keystore port.jks -alias port -keyalg RSA -keysize 4096 -validity 20000
```

The finished build is signed with that keystore. Remember the
same-key rule above when mixing builds: your key will not update
apps signed with a different key, so uninstall the old copies first.

### How releases are made

Releases are produced by the manually started workflow in
`.github/workflows/release.yml`, never automatically. It takes an
optional version (validated as newer than the last release tag),
decodes the keystore from the base64-encoded `KEYSTORE` secret,
reads the password from `KEYSTORE_PASSWORD`, builds and signs all
19 apps, then verifies every APK's signing certificate against the
SHA-256 recorded in `key.sha256` — a mismatch aborts the release,
so a fork signing with its own key must record its own hash there
first.

Finally, `pick.py` compares each built app against the previous
release's `contents.json` (hashing manifests and entries while
ignoring version fields) and publishes only the apps that changed —
which is why a release such as 1.3 can contain a single app, the
Memo Pad. The release also carries the updated `contents.json` and
`obtainium.json`. If nothing changed, no release is made at all.
Obtainium checks older releases for apps omitted from the newest one.

## Working on a phone from the command line

Several scripts rebuild, install, screenshot, or record on a real
phone. They share a small config file, `env.sh`, which is not in git
because it holds your phone's adb serial:

1. Run `adb devices` and note the serial.
2. Copy `env.sh.example` to `env.sh`.
3. Put your serial in `env.sh`.

That file defines an `adbx` helper — adb already aimed at your
phone — used by scripts including `go.sh`, `wx.sh`, `mm.sh`,
`run.sh`, `snap.sh`, and `rec.sh`. Keep `env.sh`, `port.jks`, and
`.kspass` out of git; the repository's `.gitignore` already ignores
them (and most phone-sourced files generally).

Some of these scripts were written against a Pixel 9 Pro Fold: they
select the inner or outer screen by display port, read the fold
state, and swipe at that handset's coordinates, so adapt them for
other hardware. On a machine with little spare memory, `lean.sh`
runs one heavy command under a memory cap at low priority:

```sh
CAP=900M ./lean.sh CMD
```

Replace `CMD` with the command you want to run gently.

## Rights and credits

This is an unofficial fan project, not affiliated with or endorsed
by Sharp, khara, or NTT docomo.

The original apps in `apps/`, the code taken from them in
`smali.r2/` and `w/`, their pictures, sounds, and voice lines, and
the artwork redrawn from them all belong to their respective owners.
Only the porting code and the tools written for this project are
its own work.

Two bundled tools carry their own credit: `tools/smali.jar` and
`tools/baksmali.jar` are
[smali](https://github.com/google/smali), distributed under the
BSD 3-Clause licence.

Thank you for stopping by — we hope the old NERV home screen finds a
happy second life on your phone.

[install-all]: https://apps.obtainium.imranr.dev/redirect?r=obtainium://apps/%5B%7B%22id%22:%22jp.co.evangelion.nervhome%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22MAGI%20Home%20%28launcher%29%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EMAGIHome%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.nervagentapps%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Staff%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5ENervStaff%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.memopad%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22MAGI%20Memo%20Pad%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EMemoPad%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.analogclock%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Clock%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EAnalogClock%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.digitalclock%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Date%20/%20Time%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaDigitalClockWidget%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.calendar%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Calendar%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaCalendarWidget%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.batteryreceiver%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Battery%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EBatteryReceiver%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.cpucounter%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20CPU%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaCPUWidget%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.memorycounter%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Memory%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaMemoryWidget%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.storagecounter%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Storage%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaStorageCounterWidget%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.antennareceiver%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Antenna%20Level%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaAntennaLevelWidget%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.earphonedetector%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Earphone%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaDetectEarphoneWidget%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.usbdetector%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20USB%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaDetectUSBWidget%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.googletoolbar%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Google%20Search%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaGoogle%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.evanewsreceiver%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20News%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaNewsReceiver%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.evaweather%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Weather%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaWeather%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.locationreceiver%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Location%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5ELocationReceiver%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.telephonenumber%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22NERV%20Phone%20Number%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EEvaUserPhoneNoWidget%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D,%7B%22id%22:%22jp.co.evangelion.uniquenumber%22,%22url%22:%22https://github.com/x3cca/magi-home%22,%22author%22:%22x3cca%22,%22name%22:%22MAGI%20Unique%20ID%22,%22additionalSettings%22:%22%7B%5C%22apkFilterRegEx%5C%22:%5C%22%5EmagiUniqueId%5C%5C%5C%5C.apk$%5C%22,%5C%22versionDetection%5C%22:true,%5C%22fallbackToOlderReleases%5C%22:true%7D%22%7D%5D
