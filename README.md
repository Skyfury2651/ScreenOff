# ScreenOff

Power off your monitors from Linux without locking the session or disconnecting
the displays. Move the mouse or press a key to turn them back on.

It sends the power command to the monitor itself (DDC/CI, through `ddcutil`),
rather than only cutting the video signal as `xset dpms force off` does.

> **Your PC will not lock itself while the screens are off.** Anyone who moves
> the mouse gets into your session. Lock it yourself if that matters.

## Requirements

- Linux with an X11 session (not Wayland)
- Intel graphics: the included permission rule only covers Intel
- A monitor that supports DDC/CI power control. Some have to have DDC/CI enabled
  in their own menu, and some only wake with their power button.

Developed on Cinnamon with two AOC 24B2XH monitors. Other setups are untested.

## Install

For Ubuntu, Debian and Linux Mint:

```
git clone https://github.com/Skyfury2651/ScreenOff.git
cd ScreenOff
./install.sh
```

The installer uses `sudo` to install packages, load the `i2c-dev` module at boot,
and add a udev rule that lets the logged-in user control the monitors.

## Use

```
screen-off              # all monitors off after 1 second
screen-off 5            # wait 5 seconds first
screen-off -m DP-2      # only one monitor (names as shown by xrandr)
screen-off --on         # turn the monitors back on
```

Try one monitor first with `-m`, so you still have a working screen if it does
not wake. If a monitor stays dark, press its power button.

For a hotkey, add a custom keyboard shortcut that runs
`/home/YOUR_USER/.local/bin/screen-off`.

## Uninstall

```
rm ~/.local/bin/screen-off
sudo rm /etc/udev/rules.d/60-screen-off-ddc.rules /etc/modules-load.d/screen-off.conf
```
