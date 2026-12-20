# m68k-amigaos-gcc since rc28: tables

The numbers of the [charts](README.md). Less is better in every table.

## Merged PRs

The changes since rc28, with all the merged PRs: the geometric mean of the times, and Benchwork's code size.

|  | application workloads | memory and C library | all benchmarks | code size |
|---|---:|---:|---:|---:|
| 68000 -O2 | -6.0% | -5.3% | -5.7% | -1.2% |
| 68000 -Os | -10.5% | -5.3% | -8.5% | -1.5% |
| 68040 -O2 | 0 | -0.1% | -0.1% | -0.3% |
| 68040 -Os | 0 | +0.2% | +0.1% | -0.3% |
| 68060 -O2 | +0.1% | -0.2% | 0 | -0.3% |

## Each PR

The change from the step before: the geometric mean of all the times, and the code size in bytes.

| PR | 68000 -O2 | 68000 -Os | 68040 -O2 | 68040 -Os | 68060 -O2 |
|---|---:|---:|---:|---:|---:|
| [#334](https://github.com/AmigaPorts/gcc/pull/334) | -1.09%<br>-1436 | -1.97%<br>-2684 | -0.02%<br>-212 | +0.07%<br>-72 | -0.10%<br>-196 |
| [#335](https://github.com/AmigaPorts/gcc/pull/335) | -0.20%<br>-1256 | -0.20%<br>-848 |  |  |  |
| [#343](https://github.com/AmigaPorts/gcc/pull/343) | -0.76%<br>+16 | -3.12%<br>+40 |  |  |  |
| [#344](https://github.com/AmigaPorts/gcc/pull/344) | -0.25%<br>-1824 | -0.25%<br>-1944 | -0.04%<br>-1096 | +0.02%<br>-1096 | +0.09%<br>-1096 |
| [#347](https://github.com/AmigaPorts/gcc/pull/347) | -3.15%<br>-452 | -2.87%<br>+240 |  |  |  |
| [#349](https://github.com/AmigaPorts/gcc/pull/349) | -0.36%<br>-968 | -0.34%<br>-756 |  |  |  |

## Benchmarks that changed

The benchmarks that each PR changes by 3% or more.

- [#334](https://github.com/AmigaPorts/gcc/pull/334): m68k-amigaos: pass the arguments of the integer helpers in registers
  - 68000 -O2: scene-2d -8.4%, quantize-floyd -4.4%, ftgrays -5.6%, json-print -4.4%, printf -6.4%
  - 68000 -Os: scene-2d -13.3%, quantize-floyd -4.2%, ftgrays -5.4%, json-print -4.3%, printf -6.4%, chacha20poly1305 -9.0%, x25519 -11.7%
  - 68040 -Os: printf -3.1%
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
