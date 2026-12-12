# MAGI Home — the NERV phone, brought back to life

Welcome! This project takes the home screen software from a piece of
2012 phone history and makes it run on a modern Android phone.

In 2012, Sharp sold the SH-06D, an Evangelion phone built around NERV,
the organisation from *Evangelion*. Its home screen was unlike anything
else at the time: a MAGI operating-system launcher surrounded by
purpose-built widgets, plus a companion app called NERV Staff.

Those apps were tied to that one phone, so they would otherwise be
lost. This repository ports them to modern Android so people can still
install and use them today. Think of it as a preservation project:
the original software, carefully adapted, rather than a remake from
scratch.

In total there are **19 apps**: the launcher, its 17 widgets, and
NERV Staff.

## Can I just install it?

Yes — you do not need to build anything, and you only need to install
one app yourself.

[<img src="png/obtainium.png" width="180" alt="Install MAGI Home with Obtainium">](https://apps.obtainium.imranr.dev/redirect?r=obtainium://app/%7B%22id%22%3A%22jp.co.evangelion.nervhome%22%2C%22url%22%3A%22https%3A%2F%2Fgithub.com%2Fx3cca%2Fmagi-home%22%2C%22author%22%3A%22x3cca%22%2C%22name%22%3A%22MAGI%20Home%20%28launcher%29%22%2C%22preferredApkIndex%22%3A0%2C%22additionalSettings%22%3A%22%7B%5C%22apkFilterRegEx%5C%22%3A%20%5C%22%5EMAGIHome%5C%5C%5C%5C.apk%24%5C%22%2C%20%5C%22versionDetection%5C%22%3A%20true%2C%20%5C%22fallbackToOlderReleases%5C%22%3A%20true%2C%20%5C%22appName%5C%22%3A%20%5C%22MAGI%20Home%20%28launcher%29%5C%22%7D%22%2C%22allowIdChange%22%3Afalse%2C%22pinned%22%3Afalse%7D)

1. On your phone, tap the button above to import just **MAGI Home**
   into Obtainium. Confirm the import and install the launcher.
   You can also download `MAGIHome.apk` directly from the
   [GitHub releases](https://github.com/x3cca/magi-home/releases).
   Once installed, make MAGI Home your home app.
2. A few seconds after it starts, the launcher notices which of its 18
   companion apps (the widgets, NERV Staff and the memo pad) are
   missing and offers to install them. Tap **Install**. If Android
   asks, allow MAGI Home to install unknown apps; it carries on by
   itself once you do.
3. It downloads the newest copy of each app from this repository's
   releases. Android asks you to confirm each one.
4. When it is done, long-press the home screen to add the widgets, and
   open NERV Staff once so its alarms work.

The launcher only installs apps that are missing; it does not update
them. To keep all 19 apps up to date, import `obtainium.json` (in this
repository, and attached to each release) into
[Obtainium](https://obtainium.imranr.dev/). It adds every app and
fetches new releases for you. You can also do this instead of steps
2–3: Obtainium installs all 19 apps itself.

One Android rule is worth knowing before you start: an update is
only accepted if it is signed with the same key as the copy already
installed. If you install a build signed with a different key, you
will need to uninstall the old app first, then install the new one.

## A tour of the repository

The folders mix Sharp's original work, the changes made to port it,
fresh artwork, and the build tools. Here is what lives where:

| Path | What it holds |
| --- | --- |
| `apps/` | Sharp's original APKs, as shipped on the SH-06D |
| `smali.r2/`, `patch3.py`, `patches.py`, `java/` | The launcher, and the changes made to it |
| `w/`, `wbuild*.py`, `live.py`, `japps/` | The widgets and NERV Staff |
| `en/` | The English translation of NERV Staff, including subtitles for Maya's calls in `en/calls.txt` |
| `hires/`, `vec/`, `drawn/`, `sr/out/` | Sharper artwork, redrawn from the originals |
| `tools/` | The smali and baksmali tools; `tools/get.sh` downloads the rest |

A few notes for anyone browsing further:

- The English subtitles in `en/calls.txt` were produced by listening
  to Maya's voice calls and translating what was heard, so an
  occasional word may be off.
- `survey.py` reads a firmware dump of the original phone. That dump
  is not included in this repository, so the script is mainly here as
  a record of how the original apps were studied.
- Scripts with no comment at the top were one-off experiments made
  during the port. They are kept for reference; they are not part of
  the supported build.

## Building it yourself

If you would like to build all 19 apps from source, you will need:

- Linux
- Java 21
- Python 3 (a plain `python3` is enough to build)
- `curl` and `unzip`

Then run:

```sh
./build_all.sh [VERSION]
```

This builds and signs every app and puts the finished APKs in
`dist/`.

Before building, the script runs `tools/get.sh`, which downloads the
larger build tools that do not belong in git — ecj, r8,
uber-apk-signer, `android.jar`, and aapt2 — and checks each download
against its known SHA-256 hash.

### Redrawing the artwork

Most builds do not need anything beyond the tools above. The one
exception is the sharper artwork in `vec/`, `hires.py`, and `sr/`:
redrawing pictures needs a virtual environment named `venv/` with
Pillow, numpy, scipy, fontTools, and potracer installed in it.

## Signing

Apps must be signed before Android will install them. Signing here
uses a keystore called `port.jks` (key alias `port`), with its
password kept in a `.kspass` file. Neither file is in git — they are
yours to create and keep safe.

To make your own keystore:

```sh
keytool -genkeypair -keystore port.jks -alias port -keyalg RSA -keysize 4096 -validity 20000
```

The finished build is signed with that keystore. There is a catch
worth planning for: because of the same-key rule described above,
apps signed with your new key will not update apps signed with a
different key. You would uninstall the old copies first.

### How releases are made

The release workflow, `.github/workflows/release.yml`, is started by
hand rather than running on its own. It decodes the keystore from
the `KEYSTORE` secret (stored base64-encoded) and reads the password
from the `KEYSTORE_PASSWORD` secret.

Before publishing, it checks every APK's signing certificate. If an
APK's certificate SHA-256 does not match the hash recorded in
`key.sha256`, the workflow refuses to release it. So if you fork
this repository and sign releases with your own key, put your own
certificate's SHA-256 in `key.sha256` first.

## Working on a phone from the command line

Several scripts install apps on a phone or capture what the phone is
doing. They load a small config file called `env.sh`, which is not
in git because it contains your phone's adb serial. These scripts
include `go.sh`, `wx.sh`, `mm.sh`, `run.sh`, `snap.sh`, and `rec.sh`.

To set it up:

1. Run `adb devices` and note your phone's serial.
2. Copy `env.sh.example` to `env.sh`.
3. Put your serial in `env.sh`.

That file defines an `adbx` helper — adb already aimed at your
phone — which the other scripts use.

A few of the scripts were written for a Pixel 9 Pro Fold. They pick
the inner or outer screen by display port, read the fold state, and
swipe at that phone's screen coordinates, so expect to adjust them
for other hardware.

Finally, `lean.sh` is there for computers with little spare memory.
It runs one heavy step with capped memory and low priority:

```sh
CAP=900M ./lean.sh CMD
```

Replace `CMD` with the command you want to run gently.

## Rights and credits

This is an unofficial fan project. It is not affiliated with, or
endorsed by, Sharp, khara, or NTT docomo.

The following belong to their respective owners:

- the original apps in `apps/`
- the code taken from them, in `smali.r2/` and `w/`
- their pictures, sounds, and voice lines
- the artwork redrawn from them

Only the porting code and the tools written for this project are
its own work.

Two of the bundled tools deserve a credit of their own:
`tools/smali.jar` and `tools/baksmali.jar` are
[smali](https://github.com/google/smali), distributed under the
BSD 3-Clause licence.

Thank you for stopping by — we hope the old NERV home screen finds a
happy second life on your phone.
