# Tray Manager

![The drawer expanding and collapsing on the panel](screenshot.gif)

A Cinnamon panel applet that hosts every kind of tray icon in one place and tucks away the ones you do not need to see.

- **A drawer for hidden icons**: the tray expands along the panel to show them.
- **All tray icon types**: XApp status icons, StatusNotifierItem / AppIndicator icons (Cinnamon's
  `xapp-sn-watcher` turns these into XApp icons), and legacy XEmbed icons.
- **Hides other applets too**: pick any applet on the same panel and it disappears while the tray
  is collapsed.
- **Several trays**: up to five tray groups on the panel, each showing its own icons, so other
  applets can be placed between them.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/fernandoromay/tray-manager/main/install.sh | bash
```

The script copies the applet into `~/.local/share/cinnamon/applets/` and compiles the
available translations; nothing else is kept, so run the same command again to update.

Tray Manager can also be installed directly from Cinnamon Spices
(*System Settings → Applets → Download*).

Then add **Tray Manager** from *System Settings → Applets*, and remove the stock **System Tray** and **XApp Status Applet**. This applet does both of their jobs; while the stock System Tray is running it keeps the legacy XEmbed icons, and the XApp Status Applet would show every XApp icon a second time.

## Use

- **Left-click the arrow** to expand or collapse the drawer
- **Middle-click the arrow** to show or hide the hidden applets
- **Scroll on the arrow** to open (up or left) or close (down or right)
- **Right-click the tray** (or Ctrl + right-click an icon) for two lists:
  - *Tray icons*: switch an icon on to keep it on the panel at all times. Click on the up and down arrows to change an icon's position or move it between tray groups
  - *All applets*: switch an applet on to tuck it away with the hidden icons

Set *Tray groups* in the settings (1 to 5) to add or remove tray groups; a new tray group starts empty and receives icons you move to it from the menu.

New icons start hidden; turn off *Hide new tray icons* in the settings to keep them on the panel.

## License and Attribution

- Original work Copyright (C) BeatLink (*Tray Drawer*).
- Modified work Copyright (C) 2026 Fernando Romay (*Tray Manager*).
- Licensed under the [GNU General Public License v3.0 or later](LICENSE).
