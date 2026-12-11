# GCC since rc27

What each PR merged in [AmigaPorts/gcc](https://github.com/AmigaPorts/gcc) and
[newlib-cygwin](https://github.com/AmigaPorts/newlib-cygwin) since
m68k-amigaos-gcc 16.2-rc27 changed, as of 2026-12-11, followed by the open PRs
that aren't drafts. The [tables](tables.md) have the numbers.

The PRs that change neither Benchwork's speed nor its size are omitted:
AmigaPorts/gcc#273, #275, #280, #307, #308, #310, #311, #317 and #322, and
AmigaPorts/newlib-cygwin#66, #74, #80, #82 and #86. newlib-cygwin#79 adds about
32 bytes.

AmigaPorts/gcc#315, #316 and #319, newlib-cygwin#84, and the open
AmigaPorts/gcc#314 and #318 were measured too, and change nothing either: their
rows in the tables are empty.

![Speed and code size since rc27](summary.svg)

## How it's measured

Each step adds a PR to the ones before, in the order they were merged, and
builds newlib and Benchwork with the new compiler. AmigaPorts/gcc#264 has a
step for each of its changes. [steps.txt](steps.txt) lists the commits.

The times are cycle counts from
[volamos](https://github.com/sidick/volamos):

| CPU | compiler options | volamos options |
|---|---|---|
| 68000 | `-m68000`, soft float | `--clock-mhz 7.09 --cpu 68000` |
| 68040 | `-m68040 -m68881` | `--clock-mhz 25 --cpu 68040 --fpu --fpsp --cache --mem-wait a3640` |
| 68060 | `-m68020-60 -m68881` | `--clock-mhz 50 --cpu 68060 --fpu --fpsp --cache --mem-wait 13.1,9.1` |

A PR can also move unrelated code and data to other cache lines. On the 68040
and 68060, this can change the time of a benchmark by 3% to 4%.

volamos is sidick/volamos@0e830b1, which replaces a random line of a cache set,
as the 68040 does (sidick/volamos#547). Benchwork is codewiz/benchwork@56a3720,
with the math-trans benchmark of `sin()`, `cos()`, `tan()`, `atan2()`, `exp()`,
`log()`, `pow()` and `sqrt()` in the C library group, but without the
sort-long benchmark: these runs came before it, so a build of that commit lays
its code out differently.

At `-Oz`, the code is the same as at `-Os`, except with AmigaPorts/gcc#309.

## 68000

### -O2

![Time of each benchmark on the 68000 at -O2](000-O2.svg)

### -Os

![Time of each benchmark on the 68000 at -Os](000-Os.svg)

### -Oz

![Time of each benchmark on the 68000 at -Oz](000-Oz.svg)

## 68040

### -O2

![Time of each benchmark on the 68040 at -O2](040-O2.svg)

### -Os

![Time of each benchmark on the 68040 at -Os](040-Os.svg)

### -Oz

![Time of each benchmark on the 68040 at -Oz](040-Oz.svg)

### -O3

![Time of each benchmark on the 68040 at -O3](040-O3.svg)

## 68060

### -O2

![Time of each benchmark on the 68060 at -O2](060-O2.svg)

### -O3

![Time of each benchmark on the 68060 at -O3](060-O3.svg)
