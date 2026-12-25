# sway

floating-focused sway configuration using catppuccin mocha pink (`#f38ba8`) as the primary accent.

## screenshots
![desktop](screenshots/desktop.jpg)

| terminal | apps |
| :---: | :---: |
| ![terminal](screenshots/terminal.jpg) | ![apps](screenshots/apps.jpg) |

## stack
- **terminal:** foot
- **launcher:** fuzzel
- **notifications:** mako
- **lock:** swaylock
- **screenshots:** grim + slurp
- **init:** openrc

## keybinds
`mod` = `Alt` (`Mod1`)

| key | action |
| --- | --- |
| `mod + Return` | open terminal (`foot`) |
| `mod + d` | open launcher (`fuzzel`) |
| `mod + q` | kill window |
| `mod + f` | fullscreen |
| `mod + Shift + d` | toggle floating |
| `mod + space` | toggle focus (tiling/floating) |
| `mod + Shift + -` | minimize window (move to scratchpad) |
| `mod + -` | restore window (toggle scratchpad) |
| `mod + a` | audio control (`pavucontrol`) |
| `mod + p` | lock screen (`swaylock`) |
| `Print` | screenshot (full) |
| `mod + Print` | screenshot (area) |
| `mod + r` | reload config |
| `mod + Shift + e` | exit sway |

## setup
```sh
cp config status.sh ~/.config/sway/
chmod +x ~/.config/sway/status.sh
```
