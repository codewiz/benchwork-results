# m68k-amigaos-gcc from rc28 to rc29: tables

The numbers of the [charts](README.md). Less is better in every table.

## Merged PRs

The changes from rc28 to rc29, with all the merged PRs: the geometric mean of the times, and Benchwork's code size.

|  | application workloads | memory and C library | all benchmarks | code size |
|---|---:|---:|---:|---:|
| 68000 -O2 | -6.4% | -6.3% | -6.4% | -2.9% |
| 68000 -Os | -10.8% | -6.2% | -9.0% | -1.4% |
| 68040 -O2 | -0.2% | -8.0% | -3.4% | -0.2% |
| 68040 -Os | 0 | -0.2% | -0.1% | -0.3% |
| 68060 -O2 | -0.3% | -5.3% | -2.4% | -0.2% |

## Code size of each part

The code size of each part of Benchwork, with all the merged PRs, and the change from rc28.

|  | 68000 -O2 | 68000 -Os | 68040 -O2 | 68040 -Os | 68060 -O2 |
|---|---:|---:|---:|---:|---:|
| zlib | 40252 (-2.9%) | 33652 (-0.2%) | 40376 (0) | 33276 (0) | 40464 (0) |
| libpng | 133944 (-5.4%) | 107320 (-1.4%) | 135364 (+0.1%) | 105480 (0) | 135704 (0) |
| LHa | 11504 (-5.9%) | 8688 (0) | 11720 (0) | 8416 (0) | 11812 (0) |
| FreeType | 4564 (-1.9%) | 4184 (-1.1%) | 4460 (0) | 4056 (0) | 4476 (0) |
| wipEout | 700 (-2.2%) | 536 (-4.3%) | 584 (0) | 512 (0) | 588 (0) |
| NFS3 | 6616 (-8.2%) | 3452 (-2.2%) | 5980 (0) | 3304 (0) | 6004 (0) |
| AmiSSL | 112752 (-0.1%) | 94328 (-1.0%) | 91580 (0) | 86084 (0) | 106960 (0) |
| cJSON | 14212 (-3.8%) | 9476 (-0.4%) | 13728 (+0.5%) | 9284 (+0.3%) | 13748 (+0.4%) |
| Dhrystone | 1648 (+0.2%) | 1252 (+0.3%) | 1552 (+0.3%) | 1284 (+0.3%) | 1564 (+0.3%) |
| own code | 52044 (-1.1%) | 43844 (-0.8%) | 47448 (0) | 43256 (0) | 47580 (-0.1%) |
| newlib and libgcc | 93704 (-2.5%) | 93772 (-2.7%) | 110008 (-1.0%) | 110188 (-1.0%) | 110008 (-1.0%) |
| all of Benchwork | 471940 (-2.9%) | 400504 (-1.4%) | 462800 (-0.2%) | 405140 (-0.3%) | 478908 (-0.2%) |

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
| [#360](https://github.com/AmigaPorts/gcc/pull/360) | -0.66%<br>+104 | -0.58%<br>+60 | -0.07%<br>+172 | -0.18%<br>+68 | -0.63%<br>+112 |
| [rc29](https://github.com/AmigaPorts/m68k-amigaos-gcc/releases/tag/v16.2-rc29) |  |  |  |  |  |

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
- [#360](https://github.com/AmigaPorts/gcc/pull/360): m68k: inline strlen, strcmp and strncmp
  - 68000 -O2: dhrystone -4.2%, json-parse -6.7%, qsort -7.5%
  - 68000 -Os: dhrystone -3.6%, json-parse -5.1%, qsort -7.5%
  - 68040 -O2: dhrystone +4.7%, json-parse -5.3%, qsort -4.6%, math-trans +3.8%
  - 68040 -Os: dhrystone +4.5%, qsort -4.6%
  - 68060 -O2: dhrystone -6.7%, json-parse -7.0%, qsort -5.0%
