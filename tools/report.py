#!/usr/bin/env python3
# Writes a set's tables, <set>/tables.md: the changes in total and from each PR.
# Usage: report.py <set>
from itertools import pairwise

from results import (
    BASE,
    CONFIGS,
    GROUP_OF,
    HEAD,
    INFO,
    LAST,
    LIBRARY,
    SET,
    STEPS,
    WORKLOADS,
    check,
    config_name,
    geomean,
    label,
    size,
    times,
    url,
)

ALL = list(GROUP_OF)
out = []


def change(old, new, digits=2):
    c = (new / old - 1) * 100
    return f"{c:+.{digits}f}%" if round(abs(c), digits) else "0"


def table(*header):
    out.append("| " + " | ".join(header) + " |")
    out.append("|---" + "|---:" * (len(header) - 1) + "|")


def totals(step):
    table("", "application workloads", "memory and C library", "all benchmarks", "code size")
    for c in CONFIGS:
        cells = [change(geomean(BASE, c, names), geomean(step, c, names), 1) for names in (WORKLOADS, LIBRARY, ALL)]
        out.append(f"| {config_name(c)} | " + " | ".join(cells) + f" | {change(size(BASE, c), size(step, c), 1)} |")
    out.append("")


check()
out += [f"# GCC since {BASE}: tables", "",
        "The numbers of the [charts](README.md). Less is better in every table.", "",
        "## Merged PRs", "",
        f"The changes from {BASE} with all the merged PRs: the geometric mean of the times, and Benchwork's code size.", ""]
totals(STEPS[HEAD])
if LAST > HEAD:
    out += ["## Merged and open PRs", "", f"The changes from {BASE} with the open PRs too.", ""]
    totals(STEPS[LAST])

out += ["## Each PR", "",
        "The change from the step before: the geometric mean of all the times, and the code size in bytes.", ""]
table("PR", *map(config_name, CONFIGS))
for old, new in pairwise(STEPS):
    cells = []
    for c in CONFIGS:
        speed, size_change = change(geomean(old, c, ALL), geomean(new, c, ALL)), size(new, c) - size(old, c)
        cells.append("" if speed == "0" and not size_change else f"{speed}<br>{size_change:+d}")
    out.append(f"| [{label(new)}]({url(new)}) | " + " | ".join(cells) + " |")
out.append("")

out += ["## Benchmarks that changed", "", "The benchmarks that each PR changes by 3% or more.", ""]
for old, new in pairwise(STEPS):
    lines = []
    for c in CONFIGS:
        before, after = times(old, c), times(new, c)
        moved = [f"{n} {change(before[n], after[n], 1)}" for n in before if abs(after[n] / before[n] - 1) >= 0.03]
        if moved:
            lines.append(f"  - {config_name(c)}: " + ", ".join(moved))
    if lines:
        state = ", open" if INFO[new][0] == "open" else ""
        out.append(f"- [{label(new)}]({url(new)}){state}: {INFO[new][1]}")
        out += lines
(SET / "tables.md").write_text("\n".join(out) + "\n")
