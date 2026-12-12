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

## Installing

Install `MAGIHome.apk` from the latest release and make it the home app. When it starts and some of its companion
apps (the widgets, NERV Staff, the memo pad) are missing, it offers to install them: it downloads each one's newest
copy from this repo's releases, and Android asks you to confirm each app. Afterwards, long-press the home screen to add
widgets, and open NERV Staff once so its alarms work. To keep them all updated, `obtainium.json` (attached to each
release) can be imported into Obtainium.
