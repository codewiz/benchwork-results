# GCC since rc27: tables

The numbers of the [charts](README.md). Less is better in every table.

## Merged PRs

The changes from rc27 with all the merged PRs: the geometric mean of the times, and Benchwork's code size.

|  | application workloads | memory and C library | all benchmarks | code size |
|---|---:|---:|---:|---:|
| 68000 -O2 | -2.6% | -8.0% | -4.7% | -3.7% |
| 68000 -Os | -2.2% | -10.4% | -5.4% | -6.3% |
| 68000 -Oz | -2.0% | -8.4% | -4.4% | -6.3% |
| 68040 -O2 | -4.2% | -12.2% | -7.3% | +0.5% |
| 68040 -Os | -8.4% | -17.0% | -11.8% | -1.1% |
| 68040 -Oz | -7.5% | -11.8% | -9.2% | -1.1% |
| 68040 -O3 | -4.4% | -12.1% | -7.4% | +2.7% |
| 68060 -O2 | -6.1% | -7.1% | -6.5% | +0.8% |
| 68060 -O3 | -5.6% | -6.6% | -6.0% | +3.1% |

## Merged and open PRs

The changes from rc27 with the open PRs too.

|  | application workloads | memory and C library | all benchmarks | code size |
|---|---:|---:|---:|---:|
| 68000 -O2 | -2.6% | -8.0% | -4.7% | -3.7% |
| 68000 -Os | -2.2% | -10.4% | -5.4% | -6.3% |
| 68000 -Oz | -2.0% | -8.4% | -4.4% | -6.3% |
| 68040 -O2 | -4.2% | -12.2% | -7.3% | +0.5% |
| 68040 -Os | -8.4% | -17.0% | -11.8% | -1.1% |
| 68040 -Oz | -7.5% | -11.8% | -9.2% | -1.1% |
| 68040 -O3 | -4.4% | -12.1% | -7.4% | +2.7% |
| 68060 -O2 | -6.1% | -7.1% | -6.5% | +0.8% |
| 68060 -O3 | -5.6% | -6.6% | -6.0% | +3.1% |

## Each PR

The change from the step before: the geometric mean of all the times, and the code size in bytes.

| PR | 68000 -O2 | 68000 -Os | 68000 -Oz | 68040 -O2 | 68040 -Os | 68040 -Oz | 68040 -O3 | 68060 -O2 | 68060 -O3 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| [#264 dbra](https://github.com/AmigaPorts/gcc/pull/264) | -0.26%<br>+76 | +0.04%<br>+136 | +0.04%<br>+136 | +0.15%<br>+720 | -0.08%<br>+356 | -0.08%<br>+356 | -0.02%<br>+1264 | -0.39%<br>+732 | +0.37%<br>+1092 |
| [#264 inline](https://github.com/AmigaPorts/gcc/pull/264) | -1.54%<br>+46052 | -0.31%<br>+9792 | -0.31%<br>+9792 | -1.05%<br>+40272 | -0.02%<br>+9440 | -0.02%<br>+9440 | -0.33%<br>+33948 | -2.47%<br>+41740 | -1.56%<br>+35952 |
| [#264 regrename](https://github.com/AmigaPorts/gcc/pull/264) |  |  |  | -0.21%<br>-1192 | +0.29%<br>-864 | +0.29%<br>-864 | -0.42%<br>-2132 | +0.85%<br>-1416 | +0.66%<br>-2376 |
| [#264 pre](https://github.com/AmigaPorts/gcc/pull/264) | -0.27%<br>-416 | 0<br>-236 | 0<br>-236 | +0.26%<br>-272 | 0<br>-128 | 0<br>-128 | +0.34%<br>-404 | +0.28%<br>-172 | -0.70%<br>-332 |
| [#264 autoinc](https://github.com/AmigaPorts/gcc/pull/264) | -1.16%<br>-520 | -1.11%<br>-264 | -1.11%<br>-264 | -0.54%<br>-524 | +0.06%<br>-260 | +0.06%<br>-260 | -0.10%<br>-704 | -1.04%<br>-508 | -0.39%<br>-696 |
| [#271](https://github.com/AmigaPorts/gcc/pull/271) | -0.01%<br>-532 | -0.01%<br>-300 | -0.01%<br>-300 | +0.06%<br>-360 | -0.30%<br>-376 | -0.30%<br>-376 | -0.41%<br>-496 | -0.09%<br>-56 | -0.01%<br>-60 |
| [#266](https://github.com/AmigaPorts/gcc/pull/266) | -0.47%<br>+1628 | -0.08%<br>+64 | -0.08%<br>+64 | -0.03%<br>+84 | -0.30%<br>+12 | -0.30%<br>+12 | -0.36%<br>+508 | -0.11%<br>-12 | -0.06%<br>+156 |
| [newlib#68](https://github.com/AmigaPorts/newlib-cygwin/pull/68) | +0.04%<br>-304 | +0.04%<br>-304 | +0.04%<br>-304 | -0.02%<br>+4 | +0.10%<br>+4 | +0.10%<br>+4 | +0.05%<br>+4 | -0.05%<br>+4 | +0.05%<br>+4 |
| [#274](https://github.com/AmigaPorts/gcc/pull/274) |  | 0<br>-112 | 0<br>-112 | +0.05%<br>+0 | +0.04%<br>+0 | +0.04%<br>+0 | +0.04%<br>+0 | +0.01%<br>+0 | +0.01%<br>+0 |
| [newlib#70](https://github.com/AmigaPorts/newlib-cygwin/pull/70) | 0<br>-124 | 0<br>-124 | 0<br>-124 | -0.03%<br>-564 | +0.02%<br>-564 | +0.02%<br>-564 | +0.06%<br>-564 | -0.04%<br>-564 | -0.01%<br>-564 |
| [#277](https://github.com/AmigaPorts/gcc/pull/277) | 0<br>-12 | 0<br>-12 | 0<br>-12 | +0.07%<br>+0 | +0.05%<br>+0 | +0.05%<br>+0 | +0.04%<br>+0 | +0.01%<br>+0 |  |
| [newlib#72](https://github.com/AmigaPorts/newlib-cygwin/pull/72) | 0<br>+12 | 0<br>+12 | 0<br>+12 | -0.07%<br>+0 | -0.05%<br>+0 | -0.05%<br>+0 | -0.04%<br>+0 | -0.01%<br>+0 |  |
| [#276](https://github.com/AmigaPorts/gcc/pull/276) | 0<br>+12 | -0.39%<br>+148 | -0.39%<br>+148 | +0.07%<br>+0 | -0.47%<br>+108 | -0.47%<br>+108 | +0.04%<br>+0 | +0.01%<br>+0 |  |
| [#282](https://github.com/AmigaPorts/gcc/pull/282) | 0<br>+16 | 0<br>-4 | 0<br>-4 | -0.13%<br>-176 | +0.13%<br>-4 | +0.13%<br>-4 | -0.10%<br>+104 | +0.10%<br>-32 | +0.01%<br>-48 |
| [#279](https://github.com/AmigaPorts/gcc/pull/279) | -0.01%<br>-20 | -0.01%<br>-48 | -0.01%<br>-48 |  |  |  |  |  |  |
| [newlib#73](https://github.com/AmigaPorts/newlib-cygwin/pull/73) | 0<br>-88 | 0<br>-88 | 0<br>-88 | -0.19%<br>-88 | +0.20%<br>-88 | +0.20%<br>-88 | +0.18%<br>-88 | -0.04%<br>-88 | -0.05%<br>-88 |
| [newlib#76](https://github.com/AmigaPorts/newlib-cygwin/pull/76) | -1.90%<br>+20 | -1.88%<br>+20 | -1.88%<br>+20 | -4.14%<br>-4 | -4.32%<br>-4 | -4.32%<br>-4 | -4.48%<br>-4 | -2.35%<br>-4 | -2.32%<br>-4 |
| [#285](https://github.com/AmigaPorts/gcc/pull/285) |  |  |  | +0.02%<br>-60 | -0.20%<br>-340 | -0.20%<br>-340 | +0.15%<br>-52 | +0.01%<br>-40 | +0.16%<br>-44 |
| [#287](https://github.com/AmigaPorts/gcc/pull/287) |  |  |  |  | -1.05%<br>+152 | -1.05%<br>+152 | -0.02%<br>+0 |  |  |
| [#283](https://github.com/AmigaPorts/gcc/pull/283) |  | -1.11%<br>-88 | -1.11%<br>-88 |  | -1.41%<br>+56 | -1.41%<br>+56 |  |  |  |
| [#288](https://github.com/AmigaPorts/gcc/pull/288) |  | -0.26%<br>-140 | -0.26%<br>-140 |  | -0.17%<br>-128 | -0.17%<br>-128 | +0.01%<br>+0 |  |  |
| [#294](https://github.com/AmigaPorts/gcc/pull/294) |  | -0.11%<br>+40 | -0.11%<br>+40 |  | -0.11%<br>+40 | -0.11%<br>+40 |  |  |  |
| [#295](https://github.com/AmigaPorts/gcc/pull/295) |  | -0.18%<br>+20 | -0.18%<br>+20 |  | -0.65%<br>+32 | -0.65%<br>+32 |  |  |  |
| [#296](https://github.com/AmigaPorts/gcc/pull/296) |  |  |  | +0.21%<br>-68 | -0.06%<br>-48 | -0.06%<br>-48 | +0.08%<br>-140 |  |  |
| [#284](https://github.com/AmigaPorts/gcc/pull/284) |  |  |  | +0.04%<br>+596 |  |  | +0.41%<br>+340 |  |  |
| [#298](https://github.com/AmigaPorts/gcc/pull/298) | -0.08%<br>-8 | -0.05%<br>-12 | -0.05%<br>-12 |  |  |  |  |  |  |
| [#305](https://github.com/AmigaPorts/gcc/pull/305) | -0.37%<br>-964 | -0.18%<br>-544 | -0.18%<br>-544 | -0.24%<br>-828 | -0.59%<br>-528 | -0.59%<br>-528 | -0.67%<br>-1440 | -0.44%<br>-824 | -0.89%<br>-1516 |
| [#291](https://github.com/AmigaPorts/gcc/pull/291) |  |  |  | -1.26%<br>-1552 | -2.30%<br>-3544 | -2.30%<br>-3544 | -1.07%<br>-2932 | -0.87%<br>-2340 | -0.71%<br>-4880 |
| [#306](https://github.com/AmigaPorts/gcc/pull/306) | +1.33%<br>-35992 | +0.20%<br>-7900 | +0.20%<br>-7900 | +0.80%<br>-31148 | +0.05%<br>-7332 | +0.05%<br>-7332 | +0.12%<br>-7332 | +0.55%<br>-32432 | +0.34%<br>-7332 |
| [#289](https://github.com/AmigaPorts/gcc/pull/289) | -0.07%<br>-140 | +0.01%<br>+56 | +0.01%<br>+56 | -0.07%<br>+0 | -0.07%<br>-32 | -0.07%<br>-32 | +0.06%<br>-184 |  |  |
| [newlib#78](https://github.com/AmigaPorts/newlib-cygwin/pull/78) | +0.78%<br>-30668 | +0.76%<br>-30780 | +0.76%<br>-30780 | -0.06%<br>+0 | -0.05%<br>+0 | -0.05%<br>+0 | -0.08%<br>+0 | -0.01%<br>+0 | -0.01%<br>+0 |
| [#309](https://github.com/AmigaPorts/gcc/pull/309) |  |  | +0.91%<br>-232 | +0.06%<br>+0 | +0.05%<br>+0 | +2.78%<br>-240 | +0.08%<br>+0 | +0.01%<br>+0 | +0.01%<br>+0 |
| [#292](https://github.com/AmigaPorts/gcc/pull/292) |  | -0.08%<br>-4 | -0.04%<br>-8 |  | -0.25%<br>+0 | -0.07%<br>-8 |  |  |  |
| [newlib#81](https://github.com/AmigaPorts/newlib-cygwin/pull/81) | -0.64%<br>+3700 | -0.63%<br>+3808 | -0.63%<br>+3808 | -0.06%<br>+0 | -0.05%<br>+0 | -0.05%<br>+0 | -0.08%<br>+0 | -0.01%<br>+0 | -0.01%<br>+0 |
| [newlib#83](https://github.com/AmigaPorts/newlib-cygwin/pull/83) | 0<br>+36 | 0<br>+36 | 0<br>+36 | -0.08%<br>+32 | -0.04%<br>+32 | -0.01%<br>+32 | +0.03%<br>+32 | +0.06%<br>+32 | +0.03%<br>+32 |
| [#312](https://github.com/AmigaPorts/gcc/pull/312) | -0.12%<br>-360 | -0.12%<br>-360 | -0.12%<br>-360 | -0.52%<br>-348 | -0.81%<br>-352 | -0.84%<br>-352 | -0.46%<br>-348 | -0.61%<br>-344 | -1.06%<br>-344 |
| [#315](https://github.com/AmigaPorts/gcc/pull/315) |  |  |  |  |  |  |  |  |  |
| [newlib#85](https://github.com/AmigaPorts/newlib-cygwin/pull/85) |  |  |  | -0.03%<br>+0 | -0.04%<br>+0 | -0.03%<br>+0 | -0.07%<br>+0 | -0.01%<br>+0 | -0.01%<br>+0 |
| [newlib#84](https://github.com/AmigaPorts/newlib-cygwin/pull/84) |  |  |  |  |  |  |  |  |  |
| [#313](https://github.com/AmigaPorts/gcc/pull/313) |  |  |  | +0.03%<br>+0 | +0.04%<br>+0 | +0.03%<br>+0 | +0.07%<br>+0 | +0.01%<br>+0 | +0.01%<br>+0 |
| [#316](https://github.com/AmigaPorts/gcc/pull/316) |  |  |  |  |  |  |  |  |  |
| [#319](https://github.com/AmigaPorts/gcc/pull/319) |  |  |  |  |  |  |  |  |  |
| [#321](https://github.com/AmigaPorts/gcc/pull/321) |  |  |  | -0.60%<br>-2088 |  |  | -0.61%<br>-3344 |  |  |
| [#314](https://github.com/AmigaPorts/gcc/pull/314) |  |  |  |  |  |  |  |  |  |
| [#318](https://github.com/AmigaPorts/gcc/pull/318) |  |  |  |  |  |  |  |  |  |

## Benchmarks that changed

The benchmarks that each PR changes by 3% or more.

- [#264 dbra](https://github.com/AmigaPorts/gcc/pull/264): m68k: count down outer loops with dbra and dbcc
  - 68000 -O2: zlib-deflate -6.6%
  - 68040 -Os: json-parse -4.8%
  - 68040 -Oz: json-parse -4.8%
  - 68040 -O3: json-parse +3.4%, math-trans +9.3%, nfs3-clip -7.0%
  - 68060 -O2: dhrystone +3.7%, zlib-deflate -4.8%, math-trans -8.4%
  - 68060 -O3: quantize-floyd +3.1%, zlib-deflate -3.1%, math-trans +14.1%, nfs3-project -4.3%
- [#264 inline](https://github.com/AmigaPorts/gcc/pull/264): m68k: inline larger callees early at -O2
  - 68000 -O2: scene-2d -3.5%, lha-pack -9.8%, zlib-deflate -9.5%, json-parse -7.1%, json-print -4.4%, nfs3-project -3.2%
  - 68000 -Os: json-parse -3.9%
  - 68000 -Oz: json-parse -3.9%
  - 68040 -O2: scene-2d -4.6%, lha-pack -6.2%, zlib-deflate -4.3%, nfs3-project -18.4%
  - 68040 -Os: printf +3.8%
  - 68040 -Oz: printf +3.8%
  - 68040 -O3: scene-2d -7.7%, lha-pack -8.2%, zlib-deflate -4.0%, ftgrays +5.6%, memcpy-var-small +3.2%, strtod +3.2%, math-trans -6.0%, nfs3-clip -6.2%, x25519 +6.1%
  - 68060 -O2: dhrystone -3.6%, scene-2d -10.2%, lha-pack -10.2%, zlib-deflate +7.6%, ftgrays -4.8%, json-parse -9.0%, json-print -6.2%, math-trans +4.2%, nfs3-project -31.5%, nfs3-clip +3.7%
  - 68060 -O3: scene-2d -13.0%, lha-pack -11.6%, zlib-deflate +7.3%, ftgrays -3.7%, json-parse -7.8%, json-print -4.8%, math-trans +3.9%, nfs3-clip -9.8%
- [#264 regrename](https://github.com/AmigaPorts/gcc/pull/264): m68k: run regrename at -O2 and -Os from the 68020 on
  - 68040 -O2: memmove-small +4.2%, memmove-large +11.8%, json-parse +7.8%, math-trans -7.2%, sha512 -5.4%, aesgcm -6.6%, x25519 -5.9%
  - 68040 -Os: memmove-small +4.2%, memmove-large +11.7%, json-parse +5.6%, sha512 -7.1%, aesgcm +6.1%
  - 68040 -Oz: memmove-small +4.2%, memmove-large +11.7%, json-parse +5.6%, sha512 -7.1%, aesgcm +6.1%
  - 68040 -O3: memmove-small +4.2%, memmove-large +11.8%, json-parse -8.2%, nfs3-clip -7.0%, sha512 -5.5%, x25519 -4.6%
  - 68060 -O2: memmove-large +39.7%, math-trans +11.7%, sha512 -9.2%, aesgcm -10.4%
  - 68060 -O3: memmove-small +7.2%, memmove-large +40.0%, math-trans -15.4%, nfs3-project +4.5%, sha512 -8.4%
- [#264 pre](https://github.com/AmigaPorts/gcc/pull/264): tree-ssa-pre: no code hoisting into a loop exit test
  - 68000 -O2: aesgcm -4.0%
  - 68040 -O2: math-trans +3.8%
  - 68040 -O3: json-parse +7.1%, math-trans +3.6%
  - 68060 -O2: zlib-deflate -4.2%, wipeout-tris +4.3%, aesgcm +7.0%
  - 68060 -O3: zlib-deflate -3.9%, json-parse +3.4%, aesgcm -10.1%
- [#264 autoinc](https://github.com/AmigaPorts/gcc/pull/264): m68k, auto-inc-dec: fixes after review
  - 68000 -O2: zlib-inflate -5.8%, png-decode -4.1%, memmove-small -3.7%, memmove-large -15.2%
  - 68000 -Os: zlib-inflate -5.7%, png-decode -3.5%, memmove-small -3.6%, memmove-large -15.2%
  - 68000 -Oz: zlib-inflate -5.7%, png-decode -3.5%, memmove-small -3.6%, memmove-large -15.2%
  - 68040 -O2: json-parse -4.1%
  - 68040 -Os: math-trans +3.5%
  - 68040 -Oz: math-trans +3.5%
  - 68040 -O3: memcpy-var-small -3.6%, json-parse +3.1%, nfs3-clip +6.7%
  - 68060 -O2: memmove-large -7.1%, wipeout-tris -5.5%, math-trans -8.5%
  - 68060 -O3: memmove-large -7.1%
- [#271](https://github.com/AmigaPorts/gcc/pull/271): m68k: price iorsi_zext as an or.w or or.b
  - 68040 -O2: json-parse +3.9%, wipeout-tris +3.7%, math-trans -6.0%, aesgcm +3.5%
  - 68040 -Os: aesgcm -7.1%
  - 68040 -Oz: aesgcm -7.1%
  - 68040 -O3: math-trans +3.9%, nfs3-clip -5.7%, aesgcm -5.5%
- [#266](https://github.com/AmigaPorts/gcc/pull/266): m68k: x % 40 with muls.l, no loop invariants folded into loops, LRA splits around cold reloads
  - 68000 -O2: scene-2d -8.5%, zlib-inflate -4.3%
  - 68040 -O2: math-trans +5.6%, aesgcm -3.3%
  - 68040 -Os: math-trans -4.5%
  - 68040 -Oz: math-trans -4.5%
  - 68040 -O3: math-trans -7.6%
- [newlib#70](https://github.com/AmigaPorts/newlib-cygwin/pull/70): vfscanf: edge cases that C, glibc and musl reject
  - 68040 -Os: memcpy-small +3.0%
  - 68040 -Oz: memcpy-small +3.0%
- [#276](https://github.com/AmigaPorts/gcc/pull/276): bb-reorder: at -Os, STC enters a loop with a jump to its bottom test
  - 68000 -Os: png-decode -3.5%
  - 68000 -Oz: png-decode -3.5%
  - 68040 -Os: png-encode -4.2%, png-decode -5.7%, memcpy-small -4.3%, math-trans +3.8%, aesgcm +5.1%
  - 68040 -Oz: png-encode -4.2%, png-decode -5.7%, memcpy-small -4.3%, math-trans +3.8%, aesgcm +5.1%
- [#282](https://github.com/AmigaPorts/gcc/pull/282): late-combine: keeping a pseudo across a call costs a call-saved register
  - 68040 -Os: json-parse +4.8%
  - 68040 -Oz: json-parse +4.8%
- [newlib#73](https://github.com/AmigaPorts/newlib-cygwin/pull/73): amigaos: pipe(), a buffer in memory as in clib2 and ixemul
  - 68040 -O2: json-parse -3.2%
  - 68040 -Os: memcpy-small +4.5%
  - 68040 -Oz: memcpy-small +4.5%
  - 68040 -O3: json-parse +6.3%
- [newlib#76](https://github.com/AmigaPorts/newlib-cygwin/pull/76): amigaos: an unrolled memmove for the m68k
  - 68000 -O2: memmove-small -29.4%, memmove-large -18.2%
  - 68000 -Os: memmove-small -29.1%, memmove-large -18.2%
  - 68000 -Oz: memmove-small -29.1%, memmove-large -18.2%
  - 68040 -O2: memmove-small -56.5%, memmove-large -28.4%, json-parse -4.0%
  - 68040 -Os: memmove-small -56.1%, memmove-large -28.7%, json-parse -8.9%
  - 68040 -Oz: memmove-small -56.1%, memmove-large -28.7%, json-parse -8.9%
  - 68040 -O3: memmove-small -56.5%, memmove-large -28.5%, json-parse -15.1%
  - 68060 -O2: memmove-small -23.2%, memmove-large -32.8%
  - 68060 -O3: memmove-small -23.2%, memmove-large -31.7%
- [#285](https://github.com/AmigaPorts/gcc/pull/285): m68k: regrename keeps dbra's counter in a data register
  - 68040 -Os: memcpy-small -4.0%, strtod +3.0%
  - 68040 -Oz: memcpy-small -4.0%, strtod +3.0%
  - 68060 -O2: memcpy-var-small +3.9%
- [#287](https://github.com/AmigaPorts/gcc/pull/287): m68k: at -Os, muls.l by 2^k+-1 and divs.l by 2^k cost their 6 bytes
  - 68040 -Os: quantize-floyd -23.6%, json-parse -3.1%, nfs3-clip -5.4%
  - 68040 -Oz: quantize-floyd -23.6%, json-parse -3.1%, nfs3-clip -5.4%
- [#283](https://github.com/AmigaPorts/gcc/pull/283): m68k: at -Os, copy a constant block with a dbra loop rather than a call
  - 68000 -Os: dhrystone -7.2%, memcpy-small -19.4%
  - 68000 -Oz: dhrystone -7.2%, memcpy-small -19.4%
  - 68040 -Os: dhrystone -7.9%, memcpy-small -25.2%, json-parse +3.5%, wipeout-tris -6.0%
  - 68040 -Oz: dhrystone -7.9%, memcpy-small -25.2%, json-parse +3.5%, wipeout-tris -6.0%
- [#288](https://github.com/AmigaPorts/gcc/pull/288): m68k: at -Os, a DImode shift by 32 or more costs its move and clear
  - 68000 -Os: aesgcm -7.3%
  - 68000 -Oz: aesgcm -7.3%
  - 68040 -Os: aesgcm -3.9%
  - 68040 -Oz: aesgcm -3.9%
- [#294](https://github.com/AmigaPorts/gcc/pull/294): m68k: at -Os, a copy loop has two moves where it had one
  - 68000 -Os: memcpy-small -3.3%
  - 68000 -Oz: memcpy-small -3.3%
  - 68040 -Os: memcpy-small -3.2%
  - 68040 -Oz: memcpy-small -3.2%
- [#295](https://github.com/AmigaPorts/gcc/pull/295): At -Os, strcpy of a constant string can become a block copy
  - 68000 -Os: dhrystone -4.9%
  - 68000 -Oz: dhrystone -4.9%
  - 68040 -Os: dhrystone -17.5%
  - 68040 -Oz: dhrystone -17.5%
- [#296](https://github.com/AmigaPorts/gcc/pull/296): m68k: on the 68040, -(An) costs less than subq and (An)
  - 68040 -O2: math-trans +5.1%, aesgcm -3.2%
  - 68040 -O3: math-trans +3.9%, nfs3-clip +3.4%, aesgcm -4.3%
- [#284](https://github.com/AmigaPorts/gcc/pull/284): m68k: on the 68040/060, a spilled DImode value is read from its stack slot
  - 68040 -O2: math-trans -3.4%, sha512 -5.4%, x25519 +11.7%
  - 68040 -O3: json-parse +11.9%, nfs3-clip -3.4%, sha512 -5.4%, x25519 +10.4%
- [#305](https://github.com/AmigaPorts/gcc/pull/305): m68k: align local arrays and structures as a word
  - 68000 -O2: dhrystone -10.2%
  - 68000 -Os: dhrystone -5.1%
  - 68000 -Oz: dhrystone -5.1%
  - 68040 -O2: dhrystone -13.4%, math-trans +3.9%
  - 68040 -Os: dhrystone -13.4%
  - 68040 -Oz: dhrystone -13.4%
  - 68040 -O3: dhrystone -14.2%
  - 68060 -O2: dhrystone -6.0%, memcpy-var-small -3.7%, json-print -3.2%
  - 68060 -O3: dhrystone -11.8%, json-print -3.7%, wipeout-tris -4.5%
- [#291](https://github.com/AmigaPorts/gcc/pull/291): m68k: give a data-register temporary the class of the data registers
  - 68040 -O2: math-trans -5.2%, sha512 -9.7%, aesgcm -7.8%
  - 68040 -Os: quantize-floyd -4.8%, json-parse +9.4%, math-trans -3.3%, sha512 -10.3%, aesgcm -4.2%, x25519 -39.1%
  - 68040 -Oz: quantize-floyd -4.8%, json-parse +9.4%, math-trans -3.3%, sha512 -10.3%, aesgcm -4.2%, x25519 -39.1%
  - 68040 -O3: json-parse -10.2%, math-trans -5.7%, nfs3-clip +3.1%, sha512 -9.6%, chacha20poly1305 -3.3%
  - 68060 -O2: dhrystone -5.9%, sha512 -18.9%, chacha20poly1305 -4.2%
  - 68060 -O3: math-trans +10.9%, sha512 -18.7%, chacha20poly1305 -5.7%
- [#306](https://github.com/AmigaPorts/gcc/pull/306): m68k: the early-inlining limit at -O2 is 40; -O3 keeps 160
  - 68000 -O2: scene-2d +14.6%, zlib-deflate +10.8%, json-parse +4.8%, json-print +4.1%
  - 68000 -Os: json-parse +4.6%
  - 68000 -Oz: json-parse +4.6%
  - 68040 -O2: zlib-deflate +3.5%, memcpy-var-small -3.4%, json-parse +9.6%, printf -3.4%, math-trans +8.4%, nfs3-clip +3.5%
  - 68040 -Os: json-parse +4.8%, printf -3.1%
  - 68040 -Oz: json-parse +4.8%, printf -3.1%
  - 68040 -O3: json-parse +4.7%
  - 68060 -O2: scene-2d +6.4%, zlib-deflate -3.5%, ftgrays +4.4%, json-parse +4.8%, json-print +3.7%, strtod +4.1%
  - 68060 -O3: json-parse +5.7%, math-trans +3.5%
- [#289](https://github.com/AmigaPorts/gcc/pull/289): m68k: price (d16,An) above (An), so block copies by pieces use (An)+
  - 68040 -O2: json-parse -3.1%
  - 68040 -O3: printf -3.5%, math-trans +6.0%
- [newlib#78](https://github.com/AmigaPorts/newlib-cygwin/pull/78): amigaos: optimize for size in the multilibs without an FPU
  - 68000 -O2: json-parse +6.4%, strtod +7.0%, printf +3.2%, qsort +5.8%
  - 68000 -Os: json-parse +6.1%, strtod +7.0%, printf +3.2%, qsort +5.8%
  - 68000 -Oz: json-parse +6.1%, strtod +7.0%, printf +3.2%, qsort +5.8%
- [#309](https://github.com/AmigaPorts/gcc/pull/309): At -Oz, keep the one-move copy loop and the call to strcpy
  - 68000 -Oz: dhrystone +7.5%, memcpy-small +18.1%
  - 68040 -Oz: dhrystone +30.3%, memcpy-small +33.7%, memcpy-large +11.0%, wipeout-tris +7.6%
- [#292](https://github.com/AmigaPorts/gcc/pull/292): m68k: copy a struct argument with a dbra loop, as one insn
  - 68040 -Os: wipeout-tris -7.3%
- [newlib#81](https://github.com/AmigaPorts/newlib-cygwin/pull/81): amigaos: optimize qsort, strtod, malloc and a few others for speed
  - 68000 -O2: json-parse -5.5%, strtod -5.4%, qsort -5.5%
  - 68000 -Os: json-parse -5.2%, strtod -5.4%, qsort -5.5%
  - 68000 -Oz: json-parse -5.2%, strtod -5.4%, qsort -5.5%
- [#312](https://github.com/AmigaPorts/gcc/pull/312): amigaos: sincos() for the sin() and cos() of the same argument, not cexp()
  - 68000 -O2: math-trans -3.4%
  - 68000 -Os: math-trans -3.5%
  - 68000 -Oz: math-trans -3.5%
  - 68040 -O2: json-parse +3.1%, math-trans -17.2%
  - 68040 -Os: json-parse -7.0%, math-trans -16.1%
  - 68040 -Oz: json-parse -5.1%, math-trans -16.1%
  - 68040 -O3: json-parse +3.7%, math-trans -18.4%
  - 68060 -O2: math-trans -18.6%
  - 68060 -O3: memmove-small +4.3%, math-trans -28.6%
- [#321](https://github.com/AmigaPorts/gcc/pull/321): m68k: no DImode class change on the 68040 and 68060
  - 68040 -O2: sha512 -6.4%, x25519 -7.7%
  - 68040 -O3: json-parse -5.8%, sha512 -6.4%, x25519 -6.4%
