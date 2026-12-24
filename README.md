# ScreenOff

Power off your monitors from Linux without locking the session or disconnecting
the displays. They stay off when you touch the mouse or keyboard; run
`screen-off` again to turn them back on.

It sends the power command to the monitor itself (DDC/CI, through `ddcutil`),
rather than only cutting the video signal as `xset dpms force off` does.

> **Your PC will not lock itself while the screens are off.** The
> keyboard and mouse still work too, so keys and clicks go to your open apps.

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
screen-off              # all monitors off after 1 second; run again to turn on
screen-off 5            # wait 5 seconds first
screen-off list         # show the monitors: name, model, on or off
screen-off -m DP-2      # only one monitor, by its name from the list
screen-off -w           # also turn on at any key press or mouse movement
screen-off --on         # turn the monitors back on
```

Try one monitor first with `-m`, so you still have a working screen if it does
not wake. If a monitor stays dark, press its power button.

A hotkey is the easiest way to turn the monitors back on, since you can't see the
screen. Add a custom keyboard shortcut that runs
`/home/YOUR_USER/.local/bin/screen-off`; the same keys then switch them off and on.
If you started it in a terminal, Ctrl+C there also turns them on.

## Uninstall

```
rm ~/.local/bin/screen-off
sudo rm /etc/udev/rules.d/60-screen-off-ddc.rules /etc/modules-load.d/screen-off.conf
```
