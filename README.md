# MAGI Home

The NERV home screen, its 17 widgets and the NERV Staff app from the 2012 Sharp SH-06D, made to run on a modern phone.

## What is where

| Folder | What it holds |
|---|---|
| `apps/` | Sharp's original apps |
| `smali.r2/`, `patch3.py`, `patches.py`, `java/` | the launcher, and our changes to it |
| `w/`, `wbuild*.py`, `live.py`, `japps/` | the widgets and NERV Staff |
| `en/` | the English translation of NERV Staff |
| `hires/`, `vec/`, `drawn/`, `sr/out/` | sharper artwork |
| `tools/` | smali and baksmali; `get.sh` downloads the rest |

## Installing

Each release has one APK per app. To get updates as well, import `obtainium.json` into [Obtainium](https://obtainium.imranr.dev/): it adds all 19 apps. Or install the APKs from the release page by hand.
Updates must be signed with the same key as the copy already installed, so a build signed with your own key needs the old app uninstalled first.

## Building

You need Linux, Java 21, Python 3, `curl` and `unzip`. `./build_all.sh [VERSION]` builds and signs every app into `dist/`. It runs `tools/get.sh` first, which downloads ecj, r8, uber-apk-signer, android.jar and aapt2 and checks their hashes.
A plain `python3` is enough to build. Redrawing artwork (`vec/`, `hires.py`, `sr/`) needs a `venv/` with Pillow, numpy, scipy, fontTools and potracer.

Signing uses a keystore `port.jks` with key alias `port` and its password in `.kspass`. Neither is in git. To build your own, make your own keystore:

    keytool -genkeypair -keystore port.jks -alias port -keyalg RSA -keysize 4096 -validity 20000

The release workflow (`.github/workflows/release.yml`, started by hand) takes the keystore from the `KEYSTORE` (base64) and `KEYSTORE_PASSWORD` secrets. It checks every APK against the certificate in `key.sha256`, so in a fork, put your own certificate's SHA-256 there.

## Working on a phone

The scripts that install to a phone or capture it (`go.sh`, `wx.sh`, `mm.sh`, `run.sh`, `snap.sh`, `rec.sh` and others) load `env.sh`, which isn't in git: copy `env.sh.example` and set your phone's adb serial (`adb devices`). Some of them were written for a Pixel 9 Pro Fold: they choose the inner or outer screen by display port, read the fold state, and swipe at that phone's screen coordinates.
`lean.sh` runs a heavy step with capped memory and low priority (`CAP=900M ./lean.sh CMD`), for a computer with little RAM.
Scripts with no comment at the top are one-off experiments from the port. `survey.py` reads a firmware dump of the original phone, which isn't included.

## Rights

This is an unofficial fan project, not affiliated with or endorsed by Sharp, khara or NTT docomo.
The original apps in `apps/`, the code taken from them (`smali.r2/`, `w/`), their pictures, sounds and voice lines, and the artwork redrawn from them belong to their owners.
Only the porting code and tools written for this project are ours.

`tools/smali.jar` and `tools/baksmali.jar` are [smali](https://github.com/google/smali) (BSD 3-Clause licence).
