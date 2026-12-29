# script-buttons

Buttons for your scripts, right on the [COSMIC](https://system76.com/cosmic) desktop.

Right-click the desktop, pick "New button…", point it at a script and choose a color and an icon. Double-click the button and the script runs.

![Two groups of buttons on a desktop, next to the form that makes a new one](screenshot.png)

## Making buttons

- A button runs a script file, or anything you'd type in a terminal.
- Pick one of 64 icons, use the first letters of the name, or bring your own picture.
- Tick "Show what it prints" and it runs in a terminal window.
- A button is an ordinary `.desktop` file in `~/Desktop`, so your app launchers, files and folders show up there too.

## Arranging them

- Buttons snap to an evenly spaced grid that shows while you drag. Turn the grid off and they go anywhere.
- Pull a box around buttons, or Ctrl+click them, and move the whole group. It keeps its shape.
- "Line up to the grid" straightens everything and keeps your groups. "Undo last change" puts it back.
- Make them bigger or smaller, all at once (Ctrl+scroll) or one by one (right-click).
- Drag files in and out from COSMIC Files or Nautilus. Nothing is overwritten: a taken name gets a number.

## Install

```sh
git clone https://github.com/nviiiivn/script-buttons
cd script-buttons
./install.sh
```

It needs GTK 3, gtk-layer-shell, PyGObject and pycairo. If one is missing, the installer lists the package names. No root needed: it adds three files to `~/.local/bin` and the icons to `~/.local/share/script-buttons`.

script-buttons takes the place of COSMIC's own desktop icons, which sort themselves into a column and can't be moved. COSMIC starts a program called `cosmic-files-applet` for those. The installer puts a script with that name in `~/.local/bin`, which COSMIC finds first. If script-buttons can't run, that script starts COSMIC's own icons instead.

To undo it:

```sh
script-buttons-off
```

COSMIC's own icons come back. Your files and buttons aren't touched.

## Good to know

- Tried on COSMIC 1.0.11 (Void Linux) and 1.12 (CachyOS). Other versions are untested, and so is more than one screen at a time.
- It doesn't show the trash or connected drives.
- Dragging from the desktop into a Nautilus window makes a copy. Into COSMIC Files it moves the file.
- Some builds of COSMIC Files (the one I use on Void, for example) open a see-through desktop of their own over this one. script-buttons notices and steps back in front, but a "Home > Desktop" line stays visible at the top while COSMIC Files is open.
- If your system has the home folder set as the desktop folder, `~/Desktop` is used instead.
- Arrangement: `~/.config/script-buttons/layout.json`. Log: `~/.cache/desktop-icons.log`.

COSMIC is working on movable desktop icons of its own in [cosmic-files #1653](https://github.com/pop-os/cosmic-files/pull/1653).

Written with Claude Code. Not a System76 project. MIT license. The icons are from [Lucide](https://lucide.dev), see [icons/LICENSE](icons/LICENSE).
