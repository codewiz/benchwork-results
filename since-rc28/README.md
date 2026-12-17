# Since rc28: speed and code size, PR by PR

How the PRs merged in [AmigaPorts/gcc](https://github.com/AmigaPorts/gcc) and
[newlib-cygwin](https://github.com/AmigaPorts/newlib-cygwin) since
m68k-amigaos-gcc 16.2-rc28 change Benchwork's speed and code size.

On the 68000, Benchwork is 2.3% faster at `-O2` and 5.4% at `-Os` with the PRs
merged up to 2026-12-17, and 5.4% and 8.2% with AmigaPorts/gcc#347, which is still
open. All of it comes from libgcc's helpers, the functions that gcc calls for what
the CPU has no instruction for:

- AmigaPorts/gcc#334: 32-bit and 64-bit multiplications and divisions take their
  arguments in registers.
- AmigaPorts/gcc#335: so do comparisons of floats.
- AmigaPorts/gcc#343: faster multiplications. At `-Os`, where gcc calls them more,
  chacha20poly1305 and x25519 take about 30% less time.
- AmigaPorts/gcc#344: one function for the four 64-bit divisions.
- AmigaPorts/gcc#347 (open): `+`, `-`, `*` and `/` on floats in libgcc, with the
  arguments in registers, instead of calls to the system's math libraries. The
  benchmarks that calculate with floats take 11% to 26% less time.

The 68040 and 68060 need few of these functions, and the programs measured here use
their FPU, so they change by no more than cache layout does.

These PRs have no step of their own. Benchwork's times didn't change with them, or
they don't change code that it has:

- AmigaPorts/gcc#314, #320, #328, #330, #332, #333, #341 and #342, and
  AmigaPorts/newlib-cygwin#88: measured, and every time is the same as rc28's.
- AmigaPorts/gcc#329, #331 and #345 are part of the step of #334, and #346 of
  #347.
- AmigaPorts/gcc#324, #325, #326 and #327 change only libstdc++, the tests or the
  compiler's timing report.

The [tables](tables.md) have the numbers.

![Speed and code size since rc28](summary.svg)

## How it's measured

Each step adds a PR to the ones before, in the order they were merged, and
builds libgcc, newlib and Benchwork with the new compiler. [steps.txt](steps.txt)
lists the commits. The rest of the toolchain is rc28's, except for binutils: libgcc
needs AmigaPorts/binutils-gdb@f4b54ca46a1 or later since AmigaPorts/gcc#334. All
steps use it, and it doesn't change rc28's times.

The benchmarks check their results. nfs3-project and nfs3-clip have other results on
the 68000 with AmigaPorts/gcc#347, the same as with an FPU:
`mathieeesingbas.library` rounds some floats wrongly.

The times are cycle counts from
[volamos](https://github.com/sidick/volamos):

| CPU | compiler options | volamos options |
|---|---|---|
| 68000 | `-m68000`, soft float | `--clock-mhz 7.09 --cpu 68000` |
| 68040 | `-m68040 -m68881` | `--clock-mhz 25 --cpu 68040 --fpu --fpsp --cache --mem-wait a3640` |
| 68060 | `-m68020-60 -m68881` | `--clock-mhz 50 --cpu 68060 --fpu --fpsp --cache --mem-wait 13.1,9.1` |

A PR can also move unrelated code and data to other cache lines. On the 68040
and 68060, this can change the time of a benchmark by 3% to 4%.

volamos is sidick/volamos@7c98ead, and Benchwork codewiz/benchwork@b5333f6. Since the
[rc27 set](../since-rc27/README.md), volamos has other timings for the 68040, and
Benchwork has the sort-long benchmark and the AmiSSL 6.2 sources, so the times of the
two sets can't be compared.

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
