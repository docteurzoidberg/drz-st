# drz-st

My personal fork of [st](https://st.suckless.org/), the simple terminal: st 0.9.3 merged into
[Luke Smith's build](https://github.com/LukeSmithxyz/st). The program is called `st`.

It has scrollback, ligatures, emojis, transparency, colours from `Xresources`, and shortcuts to open links and to copy the
output of a command. I added Ctrl + Shift + C and V, and `USR1`, which makes it read the colours again.

This repository is a copy, taken on 2026-12-30, of the version I use on my ClockworkPi uConsole. That one lives in my
NixOS configuration, where changes are made first, so this copy can be behind.

## Requirements

To build, on Debian or Ubuntu:

```shell
sudo apt install build-essential pkg-config libx11-dev libxft-dev libxrender-dev libfontconfig-dev libfreetype-dev libharfbuzz-dev
```

To run: MesloLGS NF or the font set in `Xresources`, Noto Color Emoji, and `dmenu`, `xclip` and `xdg-open` for the links and
the outputs.

## Install

```shell
make
sudo make install
```

Everything goes to `/usr/local`; add `PREFIX=...` to change that.

## Change the settings

Edit `config.def.h`, never `config.h`: that one is a copy made by the build, and `make clean` deletes it. Then:

```shell
make clean
make
sudo make install
```

## Keys

| Keys | Effect |
|---|---|
| Ctrl + Shift + C, Alt + C | Copy the selection |
| Ctrl + Shift + V, Alt + V, Shift + Insert | Paste |
| Alt + K, Alt + J, mouse wheel | Scroll up, scroll down |
| Alt + Shift + K, Alt + Shift + J | Larger text, smaller text |
| Alt + L, Alt + Y | Open a link, copy a link |
| Alt + O | Copy the output of a command |

## Colours

`st` reads its font, colours and transparency from `Xresources` when it starts:

```shell
xrdb -merge ~/.Xresources
pkill -USR1 -x st
```

The second command recolours the open terminals.
