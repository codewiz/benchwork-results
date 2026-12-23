# m68k-amigaos-gcc since rc28: tables

The numbers of the [charts](README.md). Less is better in every table.

## Merged PRs

The changes since rc28, with all the merged PRs: the geometric mean of the times, and Benchwork's code size.

|  | application workloads | memory and C library | all benchmarks | code size |
|---|---:|---:|---:|---:|
| 68000 -O2 | -6.0% | -5.3% | -5.7% | -2.9% |
| 68000 -Os | -10.5% | -5.3% | -8.5% | -1.4% |
| 68040 -O2 | +0.1% | -8.3% | -3.4% | -0.3% |
| 68040 -Os | 0 | +0.2% | +0.1% | -0.3% |
| 68060 -O2 | +0.1% | -4.4% | -1.7% | -0.3% |

## Code size of each part

The code size of each part of Benchwork, with all the merged PRs, and the change from rc28.

|  | 68000 -O2 | 68000 -Os | 68040 -O2 | 68040 -Os | 68060 -O2 |
|---|---:|---:|---:|---:|---:|
| zlib | 40252 (-2.9%) | 33652 (-0.2%) | 40376 (0) | 33276 (0) | 40464 (0) |
| libpng | 133936 (-5.4%) | 107312 (-1.4%) | 135284 (0) | 105472 (0) | 135676 (0) |
| LHa | 11504 (-5.9%) | 8688 (0) | 11720 (0) | 8416 (0) | 11812 (0) |
| FreeType | 4564 (-1.9%) | 4184 (-1.1%) | 4460 (0) | 4056 (0) | 4476 (0) |
| wipEout | 700 (-2.2%) | 536 (-4.3%) | 584 (0) | 512 (0) | 588 (0) |
| NFS3 | 6616 (-8.2%) | 3452 (-2.2%) | 5980 (0) | 3304 (0) | 6004 (0) |
| AmiSSL | 112752 (-0.1%) | 94328 (-1.0%) | 91580 (0) | 86084 (0) | 106960 (0) |
| cJSON | 14140 (-4.3%) | 9444 (-0.8%) | 13660 (0) | 9252 (0) | 13700 (0) |
| Dhrystone | 1644 (0) | 1248 (0) | 1548 (0) | 1280 (0) | 1560 (0) |
| own code | 52024 (-1.1%) | 43828 (-0.8%) | 47428 (0) | 43232 (-0.1%) | 47548 (-0.2%) |
| newlib and libgcc | 93704 (-2.5%) | 93772 (-2.7%) | 110008 (-1.0%) | 110188 (-1.0%) | 110008 (-1.0%) |
| all of Benchwork | 471836 (-2.9%) | 400444 (-1.4%) | 462628 (-0.3%) | 405072 (-0.3%) | 478796 (-0.3%) |

## Each PR

The change from the step before: the geometric mean of all the times, and the code size in bytes. The
minor PRs merged in a row share one line.

| PR | 68000 -O2 | 68000 -Os | 68040 -O2 | 68040 -Os | 68060 -O2 |
|---|---:|---:|---:|---:|---:|
| [#334](https://github.com/AmigaPorts/gcc/pull/334) | -1.09%<br>-1436 | -1.97%<br>-2684 | -0.08%<br>-212 | +0.06%<br>-72 | +0.02%<br>-196 |
| [#335](https://github.com/AmigaPorts/gcc/pull/335) | -0.20%<br>-1256 | -0.20%<br>-848 |  |  |  |
| [#343](https://github.com/AmigaPorts/gcc/pull/343) | -0.76%<br>+16 | -3.12%<br>+40 |  |  |  |
| [#344](https://github.com/AmigaPorts/gcc/pull/344) | -0.25%<br>-1824 | -0.25%<br>-1944 | -0.05%<br>-1096 | +0.03%<br>-1096 | +0.07%<br>-1096 |
| [#347](https://github.com/AmigaPorts/gcc/pull/347) | -3.15%<br>-452 | -2.87%<br>+240 |  |  |  |
| [#349](https://github.com/AmigaPorts/gcc/pull/349) | -0.36%<br>-968 | -0.34%<br>-756 |  |  |  |
| minor: [#356](https://github.com/AmigaPorts/gcc/pull/356) | -0.03%<br>+164 | -0.03%<br>+164 |  |  |  |
| [#339](https://github.com/AmigaPorts/gcc/pull/339) | +0.01%<br>-8200 |  |  |  |  |
| [#340](https://github.com/AmigaPorts/gcc/pull/340) |  |  | -3.24%<br>+144 |  | -1.83%<br>+68 |

## Benchmarks that changed

The benchmarks that each PR changes by 3% or more, without the minor PRs.

- [#334](https://github.com/AmigaPorts/gcc/pull/334): m68k-amigaos: pass the arguments of the integer helpers in registers
  - 68000 -O2: scene-2d -8.4%, quantize-floyd -4.4%, ftgrays -5.6%, json-print -4.4%, printf -6.4%
  - 68000 -Os: scene-2d -13.3%, quantize-floyd -4.2%, ftgrays -5.4%, json-print -4.3%, printf -6.4%, chacha20poly1305 -9.0%, x25519 -11.7%
  - 68040 -O2: printf +3.1%, math-trans -5.8%
- [#343](https://github.com/AmigaPorts/gcc/pull/343): m68k-amigaos: faster 32-bit and 64-bit multiply helpers
  - 68000 -O2: json-print -4.2%, printf -9.9%
  - 68000 -Os: json-print -4.1%, printf -9.9%, chacha20poly1305 -31.4%, x25519 -29.0%
- [#344](https://github.com/AmigaPorts/gcc/pull/344): m68k-amigaos: one division for the four 64-bit divide helpers
  - 68000 -O2: json-print -7.3%
  - 68000 -Os: json-print -7.1%
- [#347](https://github.com/AmigaPorts/gcc/pull/347): m68k-amigaos: soft-float arithmetic in libgcc, with register arguments
  - 68000 -O2: wipeout-tris -20.0%, math-trans -25.8%, nfs3-project -20.0%, nfs3-clip -14.2%
  - 68000 -Os: wipeout-tris -19.7%, math-trans -25.8%, nfs3-project -16.2%, nfs3-clip -10.9%
- [#349](https://github.com/AmigaPorts/gcc/pull/349): m68k-amigaos: soft-float conversions in libgcc, with register arguments
  - 68000 -O2: printf -3.2%
  - 68000 -Os: printf -3.2%
- [#340](https://github.com/AmigaPorts/gcc/pull/340): m68k: inline memmove with a known overlapping pointer offset
  - 68040 -O2: memmove-small -64.6%, math-trans +3.1%
  - 68060 -O2: memmove-small -42.4%
