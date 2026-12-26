# From rc28 to rc29: speed and code size, PR by PR

How the PRs merged in [AmigaPorts/gcc](https://github.com/AmigaPorts/gcc) and
[newlib-cygwin](https://github.com/AmigaPorts/newlib-cygwin) between
m68k-amigaos-gcc 16.2-rc28 and 16.2-rc29 changed Benchwork's speed and code size.

On the 68000, Benchwork takes 6.4% less time with rc29 at `-O2` and 9.0% less at
`-Os`, and is 2.9% and 1.4% smaller. Most of the time comes from
libgcc's helpers, the functions that gcc calls for what the CPU has no instruction
for:

- AmigaPorts/gcc#334: 32-bit and 64-bit multiplications and divisions take their
  arguments in registers.
- AmigaPorts/gcc#335: so do comparisons of floats.
- AmigaPorts/gcc#343: faster multiplications. At `-Os`, where gcc calls them more,
  chacha20poly1305 and x25519 take about 30% less time.
- AmigaPorts/gcc#344: one function for the four 64-bit divisions.
- AmigaPorts/gcc#347: `+`, `-`, `*` and `/` on floats in libgcc, with the
  arguments in registers, instead of calls to the system's math libraries. The
  benchmarks that calculate with floats take 11% to 26% less time.
- AmigaPorts/gcc#349: the conversions between integers and floats, in the same
  way. printf takes 3% less time, and Benchwork opens no math library any more.

Three PRs change the code that gcc generates:

- AmigaPorts/gcc#339: less automatic inlining at `-O2` when tuning for the 68000.
  Benchwork is 8 KB (1.7%) smaller there, and no slower.
- AmigaPorts/gcc#340: inline code for `memmove()` when the two pointers overlap at
  a known offset. memmove-small takes 65% less time on the 68040 and 42% less on
  the 68060.
- AmigaPorts/gcc#360: inline loops for `strlen()`, `strcmp()` and `strncmp()`. On
  the 68000 and 68060, json-parse and qsort take 5% to 8% less time, and dhrystone
  4% to 7% less. On the 68040, qsort takes 5% less, but dhrystone 5% more: newlib's
  `strcmp()` compares four bytes at a time, which is faster there for dhrystone's
  long, aligned strings.

The 68040 and 68060 need few of the helpers, and the programs measured here use
their FPU, so apart from #340 and #360 they change by no more than cache layout does.

These PRs have no step of their own, or an unnamed one. Benchwork's times and code
size changed by less than 1% with them, or they don't change code that it has:

- AmigaPorts/gcc#314, #320, #328, #330, #332, #333, #341 and #342, and
  AmigaPorts/newlib-cygwin#88: measured, and every time is the same as rc28's.
- AmigaPorts/gcc#356, with #358, the unnamed step after #349: `long long`
  conversions, 64-bit shifts and bit counts in libgcc. Benchwork hardly uses them:
  on the 68000, strtod takes 0.9% less time and the code is 164 bytes larger.
- AmigaPorts/gcc#352 and #355: measured, and Benchwork's code is the same as
  before.
- AmigaPorts/gcc#329, #331 and #345 are part of the step of #334, and #346 and
  #348 of #347. AmigaPorts/newlib-cygwin#89 and #90 are newlib's part of #347 and
  #349.
- AmigaPorts/gcc#361 removes conversions from libgcc that no program calls any more.
- AmigaPorts/gcc#280, #324, #325, #326, #327, #353, #357 and #359, and
  AmigaPorts/newlib-cygwin#91, change only libstdc++, the tests, the CI, or the
  compiler's temporary files and timing report.

The rc29 step is built from the release's commits. The [tables](tables.md) have the
numbers.

![Speed and code size from rc28 to rc29](summary.svg)

## How it's measured

Each step adds a PR to the ones before, in the order they were merged, and
builds libgcc, newlib and Benchwork with the new compiler. [steps.txt](steps.txt)
lists the commits. The rest of the toolchain is rc28's, except for binutils: libgcc
needs AmigaPorts/binutils-gdb@f4b54ca46a1 or later since AmigaPorts/gcc#334. All
steps use it, and it doesn't change rc28's times.

The benchmarks check their results. nfs3-project and nfs3-clip have other results on
the 68000 with AmigaPorts/gcc#347, the same as with an FPU:
`mathieeesingbas.library` rounds some floats wrongly.

The code size is the size of the program's code section. Each part of Benchwork is
a directory of its `third_party/`, with the sources of zlib, libpng and the others,
or Benchwork's own code. newlib and libgcc are the rest of the program.

The times are cycle counts from
[volamos](https://github.com/sidick/volamos):

| CPU | compiler options | volamos options |
|---|---|---|
| 68000 | `-m68000`, soft float | `--clock-mhz 7.09 --cpu 68000` |
| 68040 | `-m68040 -m68881` | `--clock-mhz 25 --cpu 68040 --fpu --cache --mem-wait a3640` |
| 68060 | `-m68020-60 -m68881` | `--clock-mhz 50 --cpu 68060 --fpu --cache --mem-wait 13.1,9.1` |

A PR can also move unrelated code and data to other cache lines. On the 68040
and 68060, this can change the time of a benchmark by up to 6%.

volamos is the 0.28.0 release, and Benchwork codewiz/benchwork@b5333f6. Since the
[rc27 set](../since-rc27/README.md), volamos has other timings for the 68040, and
Benchwork has the sort-long benchmark and the AmiSSL 6.2 sources, so the times of the
two sets can't be compared.

## 68000

### -O2

![Time of each benchmark on the 68000 at -O2](000-O2.svg)

![Code size of each part of Benchwork on the 68000 at -O2](000-O2-size.svg)

### -Os

![Time of each benchmark on the 68000 at -Os](000-Os.svg)

![Code size of each part of Benchwork on the 68000 at -Os](000-Os-size.svg)

## 68040

### -O2

![Time of each benchmark on the 68040 at -O2](040-O2.svg)

![Code size of each part of Benchwork on the 68040 at -O2](040-O2-size.svg)

### -Os

![Time of each benchmark on the 68040 at -Os](040-Os.svg)

![Code size of each part of Benchwork on the 68040 at -Os](040-Os-size.svg)

## 68060

### -O2

![Time of each benchmark on the 68060 at -O2](060-O2.svg)

![Code size of each part of Benchwork on the 68060 at -O2](060-O2-size.svg)
