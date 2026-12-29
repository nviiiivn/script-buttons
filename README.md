# my-desktop

Desktop icons for the [COSMIC](https://system76.com/cosmic) desktop that stay where you put them.

COSMIC sorts desktop icons into a column by itself. This small program (one Python file, GTK 3 and gtk-layer-shell) shows `~/Desktop` instead, and you arrange it however you like.

![Four icons being moved together, with the grid showing](screenshot.png)

## What it does

- Icons snap to an evenly spaced grid that shows while you drag. Turn the grid off and they go anywhere.
- Pull a box around icons, or Ctrl+click them, and move the whole group. It keeps its shape.
- "Line up to the grid" straightens everything and keeps your groups. "Undo last change" puts it back.
- Bigger and smaller icons, all at once (Ctrl+scroll) or one by one (right-click).
- Drag files in from COSMIC Files or Nautilus and they land where you drop them. Drag them out again too.
- Drop files on a folder to move them into it. Files on another disk are copied. Nothing is overwritten: a taken name gets a number.
- Every screen remembers its own arrangement.

## Install

```sh
git clone https://github.com/nviiiivn/my-desktop
cd my-desktop
./install.sh
```

It needs GTK 3, gtk-layer-shell, PyGObject and pycairo. If one is missing, the installer lists the package names. It doesn't need root and only adds three files to `~/.local/bin`.

COSMIC starts a program called `cosmic-files-applet` for its desktop icons. The installer puts a script with that name in `~/.local/bin`, which COSMIC finds first. If my-desktop can't run, that script starts COSMIC's own icons instead.

## Undo

```sh
my-desktop-off
```

COSMIC's own icons come back. Your files aren't touched.

## Good to know

- Tried on COSMIC 1.0.11 (Void Linux) and 1.12 (CachyOS). Other versions are untested, and so is more than one screen at a time.
- It doesn't show the trash or connected drives.
- Dragging from the desktop into a Nautilus window makes a copy. Into COSMIC Files it moves the file.
- Some builds of COSMIC Files (the one on Void, for example) open a see-through desktop of their own over this one. my-desktop notices and steps back in front, but a "Home > Desktop" line stays visible at the top while COSMIC Files is open.
- If your system has the home folder set as the desktop folder, `~/Desktop` is used instead.
- Arrangement: `~/.config/my-desktop/layout.json`. Log: `~/.cache/desktop-icons.log`.

COSMIC is working on its own version of this in [cosmic-files #1653](https://github.com/pop-os/cosmic-files/pull/1653). This is for the time until then.

Written with Claude Code. Not a System76 project. MIT license.
