# MAGI Home

The NERV home screen, its 17 widgets and the NERV Staff app from the 2012 Sharp SH-06D, made to run on a modern phone.

**Keep this repository private.** It contains Sharp's original apps and the fonts and artwork inside them.

## Put it on a phone with Obtainium

1. On GitHub, [make a fine-grained token](https://github.com/settings/personal-access-tokens/new) that can only see `magi-home`, with **Contents: Read-only**.
2. In Obtainium, open **Settings** and paste it under **GitHub Personal Access Token**. Skip these two steps if the token already there can read this repository.
3. Download `obtainium.json` from the [latest release](https://github.com/x3cca/magi-home/releases/latest). In Obtainium, go to **Import/Export → Obtainium import** and choose that file. All 19 apps appear.

## Make a release

Push the changes to `main`, then on GitHub: **Actions → Release → Run workflow**. The version fills itself in. It can also be started with:

    gh workflow run release.yml -f notes="What changed"

It builds all 19 apps, but a release only includes the ones that changed, so Obtainium doesn't ask for updates that do nothing.

## The signing key

Phones only accept an update signed with the same key as the installed app. Ours is `port.jks`, with its password in `.kspass`. Neither is in git. The release workflow has encrypted copies (`KEYSTORE` and `KEYSTORE_PASSWORD` under Settings → Secrets → Actions), but GitHub won't give those back, so keep a separate backup.

## Build on a computer

Needs Java 17 or later, Python 3.12 or later and Linux, plus `port.jks` and `.kspass` in this folder.

    ./build_all.sh        # everything -> dist/
    ./go.sh               # just the launcher, then install it
    ./mm.sh               # just the memo pad
    ./wsign.sh EvaWeather # install a widget that has been built
    ./wx.sh NervStaff-release.apk

The last four need an `env.sh` that says how to reach the phone:

    A=adb
    adbx(){ $A -s SERIAL "$@"; }

Redrawing artwork also needs a Python environment in `venv/` with numpy, scipy, pillow, opencv, resvg-py, uharfbuzz and fonttools. Finished drawings are kept in `drawn/`, so an ordinary build doesn't.

## What is where

| Folder | What it holds |
|---|---|
| `apps/` | Sharp's original apps |
| `smali.r2/`, `patch3.py`, `patches.py`, `java/` | the launcher, and our changes to it |
| `w/`, `wbuild*.py`, `live.py`, `japps/` | the widgets and NERV Staff |
| `en/` | the English translation of NERV Staff |
| `hires/`, `vec/`, `drawn/`, `sr/out/` | sharper artwork |
