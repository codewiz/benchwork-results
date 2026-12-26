# Benchwork results

Measurements of compilers under development with
[Benchwork](https://github.com/codewiz/benchwork), an AmigaOS benchmark suite
for CPU workloads: the raw data, the charts and the scripts. Benchwork has the
[results of the released compilers](https://github.com/codewiz/benchwork/tree/main/results).

What each PR changed in
[m68k-amigaos-gcc](https://github.com/AmigaPorts/m68k-amigaos-gcc):

- [from rc28 to rc29](since-rc28/README.md)
- [from rc27 to rc28](since-rc27/README.md)

## Adding a PR

Add a line to the set's `steps.txt`, then:

```shell
tools/run.sh --prefix <toolchain> --libs-dir <Libs> since-rc28
tools/report.py since-rc28
tools/chart.py since-rc28
```

`run.sh` only measures what isn't in the set's `raw` directory. `<toolchain>`
is an installed m68k-amigaos-gcc, and `<Libs>` a directory with AmigaOS's
mathieee libraries. `run.sh` takes the sources from checkouts of
m68k-amigaos-gcc and Benchwork next to this one.

All the runs of a set have the same versions of Benchwork and volamos, the
ones in its `versions.txt`. The next release starts a new set.
