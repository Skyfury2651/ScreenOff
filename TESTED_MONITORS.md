# Tested monitors

Other models might not work: each monitor decides which power commands it accepts
and whether it can be woken again.

| Monitor | Graphics | Desktop | Result |
| --- | --- | --- | --- |
| AOC 24B2W1G5 | Intel | Cinnamon (X11) | Works |

## Add your monitor

A model that does not work is just as useful to know about.

1. Run `screen-off list` to see its name and model.
2. Run `screen-off -m NAME`, check that it goes dark, and wake it with your combo.
3. Add a row to the table, in alphabetical order, with the result, such as "Works"
   or "Turns off, but only wakes with its power button".
4. Open a pull request.
