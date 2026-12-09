# GCC since rc27: tables

The numbers of the [charts](README.md). Less is better in every table.

## Merged PRs

The changes from rc27 with all the merged PRs: the geometric mean of the times, and Benchwork's code size.

|  | application workloads | memory and C library | all benchmarks | code size |
|---|---:|---:|---:|---:|
| 68000 -O2 | -2.3% | -7.3% | -4.1% | -4.2% |
| 68000 -Os | -1.7% | -10.0% | -4.7% | -6.9% |
| 68000 -Oz | -1.7% | -10.0% | -4.7% | -6.9% |
| 68040 -O2 | -3.0% | -12.0% | -6.3% | +1.1% |
| 68040 -Os | -7.3% | -17.8% | -11.2% | -1.0% |
| 68040 -Oz | -7.4% | -17.8% | -11.2% | -1.0% |
| 68040 -O3 | -3.4% | -13.3% | -7.1% | +3.3% |
| 68060 -O2 | -6.1% | -5.2% | -5.8% | +0.8% |
| 68060 -O3 | -5.6% | -5.1% | -5.4% | +3.2% |

## Merged and open PRs

The changes from rc27 with the open PRs too.

|  | application workloads | memory and C library | all benchmarks | code size |
|---|---:|---:|---:|---:|
| 68000 -O2 | -2.3% | -7.3% | -4.1% | -4.2% |
| 68000 -Os | -1.8% | -10.0% | -4.8% | -6.9% |
| 68000 -Oz | -1.8% | -9.2% | -4.5% | -7.0% |
| 68040 -O2 | -3.0% | -12.0% | -6.3% | +1.1% |
| 68040 -Os | -7.8% | -17.8% | -11.5% | -1.0% |
| 68040 -Oz | -7.6% | -14.2% | -10.0% | -1.0% |
| 68040 -O3 | -3.4% | -13.3% | -7.1% | +3.3% |
| 68060 -O2 | -6.1% | -5.2% | -5.8% | +0.8% |
| 68060 -O3 | -5.6% | -5.1% | -5.4% | +3.2% |

## Each PR

The change from the step before: the geometric mean of all the times, and the code size in bytes.

| PR | 68000 -O2 | 68000 -Os | 68000 -Oz | 68040 -O2 | 68040 -Os | 68040 -Oz | 68040 -O3 | 68060 -O2 | 68060 -O3 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| [#264 dbra](https://github.com/AmigaPorts/gcc/pull/264) | -0.27%<br>+184 | +0.04%<br>+244 | +0.04%<br>+244 | +0.51%<br>+668 | -0.23%<br>+304 | -0.26%<br>+304 | -0.03%<br>+1212 | -0.06%<br>+680 | -0.08%<br>+1044 |
| [#264 inline](https://github.com/AmigaPorts/gcc/pull/264) | -1.61%<br>+46052 | -0.33%<br>+9792 | -0.33%<br>+9792 | -1.43%<br>+40268 | +0.06%<br>+9440 | +0.06%<br>+9440 | -1.16%<br>+33944 | -2.76%<br>+41736 | -1.67%<br>+35952 |
| [#264 regrename](https://github.com/AmigaPorts/gcc/pull/264) |  |  |  | +0.24%<br>-1204 | +0.54%<br>-876 | +0.55%<br>-876 | -0.07%<br>-2144 | +0.49%<br>-1428 | +1.08%<br>-2388 |
| [#264 pre](https://github.com/AmigaPorts/gcc/pull/264) | -0.28%<br>-416 | 0<br>-236 | 0<br>-236 | +0.08%<br>-272 | +0.03%<br>-128 | +0.01%<br>-128 | +0.45%<br>-400 | +0.33%<br>-172 | -0.60%<br>-332 |
| [#264 autoinc](https://github.com/AmigaPorts/gcc/pull/264) | -1.20%<br>-516 | -1.15%<br>-260 | -1.15%<br>-260 | -0.37%<br>-520 | -0.14%<br>-260 | -0.14%<br>-260 | -0.10%<br>-708 | -0.65%<br>-504 | -0.38%<br>-696 |
| [#271](https://github.com/AmigaPorts/gcc/pull/271) | -0.02%<br>-532 | -0.01%<br>-300 | -0.01%<br>-300 | +0.11%<br>-360 | +0.06%<br>-376 | +0.10%<br>-376 | -0.57%<br>-496 | +0.09%<br>-56 | -0.06%<br>-60 |
| [#266](https://github.com/AmigaPorts/gcc/pull/266) | -0.49%<br>+1624 | -0.08%<br>+64 | -0.08%<br>+64 | 0<br>+84 | -0.08%<br>+12 | -0.08%<br>+12 | +0.19%<br>+508 | -0.28%<br>-12 | -0.10%<br>+156 |
| [newlib#68](https://github.com/AmigaPorts/newlib-cygwin/pull/68) | +0.04%<br>-304 | +0.04%<br>-304 | +0.04%<br>-304 | -0.05%<br>+4 | -0.68%<br>+4 | -0.73%<br>+4 | +0.04%<br>+4 | +0.06%<br>+4 | +0.16%<br>+4 |
| [#274](https://github.com/AmigaPorts/gcc/pull/274) |  | 0<br>-112 | 0<br>-112 |  |  | +0.05%<br>+0 |  |  |  |
| [newlib#70](https://github.com/AmigaPorts/newlib-cygwin/pull/70) | 0<br>-124 | 0<br>-124 | 0<br>-124 | -0.03%<br>-564 | -0.02%<br>-564 | -0.06%<br>-564 | -0.03%<br>-564 | +0.03%<br>-564 | -0.02%<br>-564 |
| [#277](https://github.com/AmigaPorts/gcc/pull/277) | 0<br>-12 | 0<br>-12 | 0<br>-12 |  |  | +0.04%<br>+0 |  |  |  |
| [newlib#72](https://github.com/AmigaPorts/newlib-cygwin/pull/72) | 0<br>+12 | 0<br>+12 | 0<br>+12 |  |  | -0.04%<br>+0 |  |  |  |
| [#276](https://github.com/AmigaPorts/gcc/pull/276) | 0<br>+12 | -0.41%<br>+144 | -0.41%<br>+144 |  | -0.07%<br>+112 | -0.03%<br>+112 |  |  |  |
| [#282](https://github.com/AmigaPorts/gcc/pull/282) | 0<br>+16 | 0<br>-4 | 0<br>-4 | -0.29%<br>-168 | -0.18%<br>-4 | -0.18%<br>-4 | -0.19%<br>+112 | +0.04%<br>-32 | -0.04%<br>-48 |
| [#279](https://github.com/AmigaPorts/gcc/pull/279) | -0.01%<br>-20 | -0.01%<br>-48 | -0.01%<br>-48 |  |  |  |  |  |  |
| [newlib#73](https://github.com/AmigaPorts/newlib-cygwin/pull/73) | 0<br>-88 | 0<br>-88 | 0<br>-88 | -0.15%<br>-88 | +0.21%<br>-88 | +0.16%<br>-88 | +0.19%<br>-88 | 0<br>-88 | 0<br>-88 |
| [newlib#76](https://github.com/AmigaPorts/newlib-cygwin/pull/76) | -1.96%<br>+20 | -1.94%<br>+20 | -1.94%<br>+20 | -4.34%<br>-4 | -4.60%<br>-4 | -4.59%<br>-4 | -4.85%<br>-4 | -2.41%<br>-4 | -2.46%<br>-4 |
| [#285](https://github.com/AmigaPorts/gcc/pull/285) |  |  |  | +0.05%<br>-64 | +0.04%<br>-340 | +0.08%<br>-340 | +0.24%<br>-48 | -0.11%<br>-40 | +0.01%<br>-44 |
| [#287](https://github.com/AmigaPorts/gcc/pull/287) |  |  |  |  | -0.83%<br>+152 | -0.83%<br>+152 |  |  |  |
| [#283](https://github.com/AmigaPorts/gcc/pull/283) |  | -1.15%<br>-88 | -1.15%<br>-88 |  | -1.81%<br>+56 | -1.81%<br>+56 |  |  |  |
| [#288](https://github.com/AmigaPorts/gcc/pull/288) |  | -0.27%<br>-140 | -0.27%<br>-140 |  | -0.07%<br>-128 | -0.07%<br>-128 |  |  |  |
| [#294](https://github.com/AmigaPorts/gcc/pull/294) |  | -0.12%<br>+40 | -0.12%<br>+40 |  | -0.07%<br>+40 | -0.07%<br>+40 |  |  |  |
| [#295](https://github.com/AmigaPorts/gcc/pull/295) |  | -0.19%<br>+20 | -0.19%<br>+20 |  | -0.60%<br>+32 | -0.60%<br>+32 |  |  |  |
| [#296](https://github.com/AmigaPorts/gcc/pull/296) |  |  |  | -0.08%<br>-68 | -0.13%<br>-48 | -0.13%<br>-48 | -0.06%<br>-140 |  |  |
| [#284](https://github.com/AmigaPorts/gcc/pull/284) |  |  |  | +0.34%<br>+596 |  |  | +0.35%<br>+340 |  |  |
| [#298](https://github.com/AmigaPorts/gcc/pull/298) | -0.09%<br>-8 | -0.05%<br>-12 | -0.05%<br>-12 |  |  |  |  |  |  |
| [#305](https://github.com/AmigaPorts/gcc/pull/305) | -0.38%<br>-964 | -0.19%<br>-544 | -0.19%<br>-544 | -0.73%<br>-828 | -0.62%<br>-528 | -0.62%<br>-528 | -0.41%<br>-1440 | -0.47%<br>-824 | -0.68%<br>-1516 |
| [#291](https://github.com/AmigaPorts/gcc/pull/291) |  |  |  | -1.06%<br>-1520 | -2.46%<br>-3516 | -2.46%<br>-3516 | -1.13%<br>-2908 | -0.93%<br>-2316 | -1.04%<br>-4852 |
| [#306](https://github.com/AmigaPorts/gcc/pull/306) | +1.38%<br>-35992 | +0.21%<br>-7900 | +0.21%<br>-7900 | +0.94%<br>-31148 | -0.05%<br>-7332 | -0.05%<br>-7332 | +0.05%<br>-7332 | +0.74%<br>-32432 | +0.38%<br>-7332 |
| [#289](https://github.com/AmigaPorts/gcc/pull/289) | -0.07%<br>-140 | +0.01%<br>+56 | +0.01%<br>+56 | -0.12%<br>+0 | -0.03%<br>-32 | -0.03%<br>-32 | -0.08%<br>-236 |  |  |
| [newlib#78](https://github.com/AmigaPorts/newlib-cygwin/pull/78) | +0.79%<br>-29152 | +0.77%<br>-29264 | +0.77%<br>-29264 |  |  | -0.04%<br>+0 |  |  |  |
| [#292](https://github.com/AmigaPorts/gcc/pull/292) |  | -0.09%<br>-4 | -0.09%<br>-4 |  | -0.28%<br>+0 | -0.25%<br>+0 |  |  |  |
| [#309](https://github.com/AmigaPorts/gcc/pull/309) |  |  | +0.32%<br>-56 |  |  | +1.62%<br>-68 |  |  |  |

## Benchmarks that changed

The benchmarks that each PR changes by 3% or more.

- [#264 dbra](https://github.com/AmigaPorts/gcc/pull/264): m68k: count down outer loops with dbra and dbcc
  - 68000 -O2: zlib-deflate -6.6%
  - 68040 -O2: strtod +3.1%, printf +4.2%, aesgcm +4.0%
  - 68040 -Os: memcpy-small -8.7%
  - 68040 -Oz: memcpy-small -8.7%
  - 68040 -O3: memcpy-small -14.0%, json-parse +4.3%, nfs3-clip +9.5%
  - 68060 -O2: dhrystone +3.9%, zlib-deflate -4.9%
  - 68060 -O3: quantize-floyd +3.2%, zlib-deflate -3.2%, nfs3-project -4.3%
- [#264 inline](https://github.com/AmigaPorts/gcc/pull/264): m68k: inline larger callees early at -O2
  - 68000 -O2: scene-2d -3.5%, lha-pack -9.8%, zlib-deflate -9.5%, json-parse -7.5%, json-print -4.4%, nfs3-project -3.2%
  - 68000 -Os: json-parse -4.2%
  - 68000 -Oz: json-parse -4.2%
  - 68040 -O2: scene-2d -4.6%, lha-pack -5.9%, zlib-deflate -3.7%, ftgrays +4.8%, nfs3-project -18.4%, aesgcm -6.6%, x25519 +3.8%
  - 68040 -O3: scene-2d -7.7%, lha-pack -7.3%, zlib-deflate -3.8%, ftgrays +6.0%, json-parse +3.5%, printf -4.1%, nfs3-clip -22.4%, x25519 +5.1%
  - 68060 -O2: dhrystone -3.8%, scene-2d -10.2%, lha-pack -9.5%, zlib-deflate +8.2%, ftgrays -4.4%, json-parse -9.8%, json-print -6.3%, nfs3-project -32.4%, nfs3-clip +3.9%
  - 68060 -O3: scene-2d -13.0%, lha-pack -10.9%, zlib-deflate +7.9%, ftgrays -3.9%, json-parse -7.5%, json-print -4.1%, nfs3-clip -9.7%
- [#264 regrename](https://github.com/AmigaPorts/gcc/pull/264): m68k: run regrename at -O2 and -Os from the 68020 on
  - 68040 -O2: memmove-small +4.2%, memmove-large +13.3%, json-parse +6.5%, printf -3.2%, sha512 -5.2%, aesgcm -3.5%, x25519 -6.9%
  - 68040 -Os: memmove-small +4.2%, memmove-large +13.2%, sha512 -6.6%, aesgcm +8.2%, x25519 -3.6%
  - 68040 -Oz: memmove-small +4.2%, memmove-large +13.2%, sha512 -6.6%, aesgcm +8.2%, x25519 -3.6%
  - 68040 -O3: memmove-small +4.2%, memmove-large +13.3%, json-parse -9.1%, sha512 -5.1%, x25519 -3.8%
  - 68060 -O2: memmove-small +4.1%, memmove-large +40.2%, sha512 -9.2%, aesgcm -10.9%
  - 68060 -O3: dhrystone +4.6%, memmove-small +5.7%, memmove-large +40.2%, nfs3-project +4.5%, sha512 -8.5%
- [#264 pre](https://github.com/AmigaPorts/gcc/pull/264): tree-ssa-pre: no code hoisting into a loop exit test
  - 68000 -O2: aesgcm -4.0%
  - 68040 -O3: json-parse +9.1%, json-print +3.4%
  - 68060 -O2: zlib-deflate -4.2%, aesgcm +7.5%
  - 68060 -O3: zlib-deflate -3.9%, memmove-small -3.9%, aesgcm -10.2%
- [#264 autoinc](https://github.com/AmigaPorts/gcc/pull/264): m68k, auto-inc-dec: fixes after review
  - 68000 -O2: zlib-inflate -5.8%, png-decode -4.1%, memmove-small -3.7%, memmove-large -15.2%
  - 68000 -Os: zlib-inflate -5.7%, png-decode -3.5%, memmove-small -3.6%, memmove-large -15.2%
  - 68000 -Oz: zlib-inflate -5.7%, png-decode -3.5%, memmove-small -3.6%, memmove-large -15.2%
  - 68040 -O2: memmove-large -3.1%
  - 68040 -Os: memmove-large -3.1%
  - 68040 -Oz: memmove-large -3.1%
  - 68040 -O3: memmove-large -3.1%, json-print -4.4%, wipeout-tris +5.5%, nfs3-clip +3.2%
  - 68060 -O2: memmove-large -7.2%
  - 68060 -O3: memmove-large -8.3%
- [#271](https://github.com/AmigaPorts/gcc/pull/271): m68k: price iorsi_zext as an or.w or or.b
  - 68040 -O2: printf -3.3%
  - 68040 -Os: memcpy-small +9.5%, json-parse +5.3%, aesgcm -8.5%
  - 68040 -Oz: memcpy-small +9.5%, json-parse +5.3%, aesgcm -8.5%
  - 68040 -O3: json-print +3.6%, wipeout-tris -4.0%, printf -3.0%, aesgcm -6.2%
- [#266](https://github.com/AmigaPorts/gcc/pull/266): m68k: x % 40 with muls.l, no loop invariants folded into loops, LRA splits around cold reloads
  - 68000 -O2: scene-2d -8.5%, zlib-inflate -4.3%
  - 68040 -O3: json-parse +4.6%, wipeout-tris +3.6%
- [newlib#68](https://github.com/AmigaPorts/newlib-cygwin/pull/68): strtod, strtof, strtold, strtol: pass libc-test
  - 68040 -O2: strtod +3.0%
  - 68040 -Os: memcpy-small -8.7%, json-parse -10.4%
  - 68040 -Oz: memcpy-small -8.7%, json-parse -10.5%
- [newlib#70](https://github.com/AmigaPorts/newlib-cygwin/pull/70): vfscanf: edge cases that C, glibc and musl reject
  - 68040 -O2: aesgcm -3.9%
- [#276](https://github.com/AmigaPorts/gcc/pull/276): bb-reorder: at -Os, STC enters a loop with a jump to its bottom test
  - 68000 -Os: png-decode -3.5%
  - 68000 -Oz: png-decode -3.5%
  - 68040 -Os: png-encode -4.1%, png-decode -4.7%, json-parse +7.7%, aesgcm +5.3%
  - 68040 -Oz: png-encode -4.1%, png-decode -4.7%, json-parse +7.8%, aesgcm +5.3%
- [#282](https://github.com/AmigaPorts/gcc/pull/282): late-combine: keeping a pseudo across a call costs a call-saved register
  - 68040 -Os: json-parse -5.9%
  - 68040 -Oz: json-parse -5.9%
- [newlib#73](https://github.com/AmigaPorts/newlib-cygwin/pull/73): amigaos: pipe(), a buffer in memory as in clib2 and ixemul
  - 68040 -O2: json-parse -4.9%
  - 68040 -O3: json-parse +3.1%, printf +4.5%
- [newlib#76](https://github.com/AmigaPorts/newlib-cygwin/pull/76): amigaos: an unrolled memmove for the m68k
  - 68000 -O2: memmove-small -29.4%, memmove-large -18.2%
  - 68000 -Os: memmove-small -29.1%, memmove-large -18.2%
  - 68000 -Oz: memmove-small -29.1%, memmove-large -18.2%
  - 68040 -O2: memmove-small -56.5%, memmove-large -32.0%
  - 68040 -Os: memmove-small -56.1%, memmove-large -32.1%, json-parse -5.2%
  - 68040 -Oz: memmove-small -56.1%, memmove-large -32.1%, json-parse -5.3%
  - 68040 -O3: memmove-small -56.5%, memmove-large -32.0%, json-parse -14.3%
  - 68060 -O2: memmove-small -23.2%, memmove-large -32.7%
  - 68060 -O3: memmove-small -24.3%, memmove-large -32.9%
- [#285](https://github.com/AmigaPorts/gcc/pull/285): m68k: regrename keeps dbra's counter in a data register
  - 68040 -Os: json-parse -3.5%
  - 68040 -Oz: json-parse -3.4%
  - 68040 -O3: wipeout-tris +3.6%
- [#287](https://github.com/AmigaPorts/gcc/pull/287): m68k: at -Os, muls.l by 2^k+-1 and divs.l by 2^k cost their 6 bytes
  - 68040 -Os: quantize-floyd -23.3%, nfs3-clip -5.5%
  - 68040 -Oz: quantize-floyd -23.3%, nfs3-clip -5.5%
- [#283](https://github.com/AmigaPorts/gcc/pull/283): m68k: at -Os, copy a constant block with a dbra loop rather than a call
  - 68000 -Os: dhrystone -7.2%, memcpy-small -19.4%
  - 68000 -Oz: dhrystone -7.2%, memcpy-small -19.4%
  - 68040 -Os: dhrystone -7.2%, memcpy-small -26.2%, wipeout-tris -7.4%
  - 68040 -Oz: dhrystone -7.2%, memcpy-small -26.2%, wipeout-tris -7.4%
- [#288](https://github.com/AmigaPorts/gcc/pull/288): m68k: at -Os, a DImode shift by 32 or more costs its move and clear
  - 68000 -Os: aesgcm -7.3%
  - 68000 -Oz: aesgcm -7.3%
  - 68040 -Os: aesgcm -3.3%
  - 68040 -Oz: aesgcm -3.3%
- [#294](https://github.com/AmigaPorts/gcc/pull/294): m68k: at -Os, a copy loop has two moves where it had one
  - 68000 -Os: memcpy-small -3.3%
  - 68000 -Oz: memcpy-small -3.3%
  - 68040 -Os: memcpy-small -3.5%
  - 68040 -Oz: memcpy-small -3.5%
- [#295](https://github.com/AmigaPorts/gcc/pull/295): At -Os, strcpy of a constant string can become a block copy
  - 68000 -Os: dhrystone -4.9%
  - 68000 -Oz: dhrystone -4.9%
  - 68040 -Os: dhrystone -17.6%
  - 68040 -Oz: dhrystone -17.6%
- [#296](https://github.com/AmigaPorts/gcc/pull/296): m68k: on the 68040, -(An) costs less than subq and (An)
  - 68040 -O2: json-parse -3.6%
  - 68040 -Os: aesgcm -3.0%
  - 68040 -Oz: aesgcm -3.0%
- [#284](https://github.com/AmigaPorts/gcc/pull/284): m68k: on the 68040/060, a spilled DImode value is read from its stack slot
  - 68040 -O2: json-parse +6.3%, sha512 -5.0%, x25519 +7.6%
  - 68040 -O3: json-parse +16.5%, wipeout-tris -3.9%, printf -3.5%, nfs3-clip +3.3%, sha512 -5.1%, x25519 +8.0%
- [#305](https://github.com/AmigaPorts/gcc/pull/305): m68k: align local arrays and structures as a word
  - 68000 -O2: dhrystone -10.2%
  - 68000 -Os: dhrystone -5.1%
  - 68000 -Oz: dhrystone -5.1%
  - 68040 -O2: dhrystone -12.9%
  - 68040 -Os: dhrystone -13.4%, aesgcm -4.6%
  - 68040 -Oz: dhrystone -13.4%, aesgcm -4.6%
  - 68040 -O3: dhrystone -14.4%, aesgcm +5.6%
  - 68060 -O2: dhrystone -7.3%, json-print -3.7%
  - 68060 -O3: dhrystone -11.8%
- [#291](https://github.com/AmigaPorts/gcc/pull/291): m68k: give a data-register temporary the class of the data registers
  - 68040 -O2: nfs3-clip -4.8%, sha512 -8.7%, aesgcm -6.0%
  - 68040 -Os: quantize-floyd -4.7%, json-parse +3.8%, sha512 -9.3%, aesgcm -3.2%, x25519 -38.1%
  - 68040 -Oz: quantize-floyd -4.7%, json-parse +3.8%, sha512 -9.3%, aesgcm -3.2%, x25519 -38.1%
  - 68040 -O3: json-parse -11.0%, printf -3.9%, nfs3-clip +6.1%, sha512 -8.6%, aesgcm -5.0%, chacha20poly1305 -3.4%
  - 68060 -O2: dhrystone -4.6%, sha512 -19.0%, chacha20poly1305 -4.2%
  - 68060 -O3: sha512 -18.7%, chacha20poly1305 -5.7%
- [#306](https://github.com/AmigaPorts/gcc/pull/306): m68k: the early-inlining limit at -O2 is 40; -O3 keeps 160
  - 68000 -O2: scene-2d +14.6%, zlib-deflate +10.8%, json-parse +5.1%, json-print +4.1%
  - 68000 -Os: json-parse +4.9%
  - 68000 -Oz: json-parse +4.9%
  - 68040 -O2: zlib-deflate +3.5%, json-parse +11.8%, wipeout-tris +3.5%, aesgcm +3.4%
  - 68040 -Os: json-parse +4.0%, printf -4.2%, aesgcm -3.1%
  - 68040 -Oz: json-parse +4.0%, printf -4.2%, aesgcm -3.1%
  - 68040 -O3: nfs3-clip -4.7%
  - 68060 -O2: scene-2d +6.4%, zlib-deflate -4.0%, ftgrays +4.7%, json-parse +5.7%, json-print +5.4%
  - 68060 -O3: memmove-small +3.1%, json-parse +5.4%
- [#289](https://github.com/AmigaPorts/gcc/pull/289): m68k: price (d16,An) above (An), so block copies by pieces use (An)+
  - 68040 -O2: json-parse -3.8%, printf -3.5%, nfs3-clip +3.2%
  - 68040 -O3: nfs3-clip -3.2%
- [newlib#78](https://github.com/AmigaPorts/newlib-cygwin/pull/78): amigaos: optimize for size in the multilibs without an FPU
  - 68000 -O2: json-parse +6.3%, strtod +7.0%, printf +3.2%, qsort +5.8%
  - 68000 -Os: json-parse +5.9%, strtod +7.0%, printf +3.2%, qsort +5.8%
  - 68000 -Oz: json-parse +5.9%, strtod +7.0%, printf +3.2%, qsort +5.8%
- [#292](https://github.com/AmigaPorts/gcc/pull/292), open: m68k: copy a struct argument with a dbra loop, as one insn
  - 68040 -Os: wipeout-tris -7.6%
  - 68040 -Oz: wipeout-tris -7.6%
- [#309](https://github.com/AmigaPorts/gcc/pull/309), open: At -Oz, keep the one-move copy loop and the call to strcpy
  - 68000 -Oz: dhrystone +5.4%, memcpy-small +3.4%
  - 68040 -Oz: dhrystone +26.2%, memcpy-small +17.0%, printf +4.0%
