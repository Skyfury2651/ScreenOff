# ScreenOff

Power off your monitors from Linux without locking the session or disconnecting
the displays. They stay off when you touch the mouse or keyboard, until
you press the wake combo: Ctrl+Alt+O, or one you choose.

It sends the power command to the monitor itself (DDC/CI, through `ddcutil`),
rather than only cutting the video signal as `xset dpms force off` does.

> **Your PC will not lock itself while the screens are off.** The
> keyboard and mouse still work too, so keys and clicks go to your open apps.

## Requirements

- Linux with an X11 session (not Wayland)
- Intel graphics: the included permission rule only covers Intel
- A monitor that supports DDC/CI power control. Some have to have DDC/CI enabled
  in their own menu, and some only wake with their power button.

## Tested monitors

| Monitor | Graphics | Desktop | Result |
| --- | --- | --- | --- |
| AOC 24B2W1G5 | Intel | Cinnamon (X11) | Works |

Other models might not work: each monitor decides which power commands it accepts
and whether it can be woken again. See [Contributing](#contributing) to add yours.

## Install

For Ubuntu, Debian and Linux Mint:

```
curl -fsSL https://raw.githubusercontent.com/Skyfury2651/ScreenOff/main/install.sh | bash
```

Run it as your normal user, not with `sudo`. It asks for `sudo` itself to install
packages, load the `i2c-dev` module at boot, and add a udev rule that lets the
logged-in user control the monitors. You can read
[install.sh](install.sh) first, or install from a clone:

```
git clone https://github.com/Skyfury2651/ScreenOff.git
cd ScreenOff
./install.sh
```

## Upgrade

```
screen-off version         # show the installed version
screen-off upgrade         # get the latest release
screen-off install 1.0.0   # get a specific version, newer or older
```

Version 1.0.0 has no `install` command; from there, use `screen-off upgrade` to
return to the latest.

Your wake combo is kept. [CHANGELOG.md](CHANGELOG.md) lists what changed. Versions
from before this command existed need the curl line above once.

## Use

```
screen-off              # all monitors off after 1 second
screen-off 5            # wait 5 seconds first
screen-off list         # show the monitors: name, model, on or off
screen-off -m DP-2      # only one monitor, by its name from the list
screen-off combo        # show the wake combo
screen-off combo listen # change it by pressing the keys you want
screen-off combo ctrl+shift+f9   # or by typing it
screen-off -w           # also turn on at any key press or mouse movement
screen-off --on         # turn the monitors back on
```

Try one monitor first with `-m`, so you still have a working screen if it does
not wake. If a monitor stays dark, press its power button.

A combo is one or more of `ctrl`, `alt`, `shift` and `super`, plus one key. It has
to match exactly: extra modifiers don't count. It is saved in
`~/.config/screen-off/combo`. The app in focus receives the combo too, so pick one
your apps don't use.

Running `screen-off` again, or Ctrl+C in the terminal where it is running, also
turns the monitors on.

## Contributing

Everyone is welcome to open a pull request, for fixes, features or a monitor you
have tested. A model that does not work is just as useful to know about.

To add your monitor:

1. Run `screen-off list` to see its name and model.
2. Run `screen-off -m NAME`, check that it goes dark, and wake it with your combo.
3. Add a row to [Tested monitors](#tested-monitors) with the result, such as
   "Works" or "Turns off, but only wakes with its power button", and open a pull
   request.

## Uninstall

```
rm -rf ~/.local/bin/screen-off ~/.config/screen-off
sudo rm /etc/udev/rules.d/60-screen-off-ddc.rules /etc/modules-load.d/screen-off.conf
```
