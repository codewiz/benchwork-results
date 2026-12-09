# GCC since rc27

What each PR merged in [AmigaPorts/gcc](https://github.com/AmigaPorts/gcc) and
[newlib-cygwin](https://github.com/AmigaPorts/newlib-cygwin) since
m68k-amigaos-gcc 16.2-rc27 changed, as of 2026-12-09, followed by the open PRs
that aren't drafts. The [tables](tables.md) have the numbers.

The PRs that change neither Benchwork's speed nor its size are omitted:
AmigaPorts/gcc#273, #275, #280, #307, #308, #310, #311 and #312, and
AmigaPorts/newlib-cygwin#66, #74 and #80. newlib-cygwin#79 adds about 32
bytes.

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

This version of volamos (sidick/volamos@93aaa5e) replaces the least recently
used cache line, unlike the real CPUs (sidick/volamos#547). Benchwork is
codewiz/benchwork@a02bd49, with a fix for the check value of qsort. Its
options include `-fomit-frame-pointer`, which GCC 16 uses anyway: Benchwork
prints them, and a shorter string would move the code after it.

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
