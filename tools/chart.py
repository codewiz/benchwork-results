#!/usr/bin/env python3
# Draws a set's charts, as changes from its first step:
#
# - <set>/summary.svg: the geometric means of the times and the code size of each configuration
# - <set>/<config>.svg: the time of each benchmark
# - <set>/<config>-size.svg: the code size of each part of Benchwork
#
# Usage: chart.py <set>
import math

from results import (
    BASE,
    CONFIGS,
    CPUS,
    GROUP_OF,
    HEAD,
    LAST,
    LIBRARY,
    MINOR,
    PARTS,
    SET,
    SPAN,
    STEPS,
    WORKLOADS,
    check,
    config_name,
    geomean,
    label,
    parts,
    size,
    times,
)

# light and dark
PALETTE = {
    "blue": ("#2a78d6", "#3987e5"), "orange": ("#eb6834", "#d95926"), "green": ("#1baf7a", "#199e70"),
    "amber": ("#eda100", "#c98500"), "pink": ("#e87ba4", "#d55181"), "violet": ("#8a63d2", "#9d7be0"),
    "ink": ("#0b0b0b", "#ffffff"),
}
CPU_COLORS = {"000": "amber", "040": "blue", "060": "green"}
DASHES = {"O2": "", "Os": "7 4", "Oz": "10 3 2 3", "O3": "2 3"}
# as in Benchwork's charts
GROUP_COLORS = {"compression": "blue", "memory": "orange", "graphics": "green", "crypto": "amber",
                "libc": "pink", "text": "violet"}

WIDTH, LEFT, RIGHT = 1280, 62, 190
TOP = 118  # the first panel
XLABELS = 84  # the names of the steps, below a panel
GAP = 40  # between the panels
CLOCKS = {
    "000": "a 7 MHz 68000", "040": "a 25 MHz 68040, with the caches and memory of an A3640",
    "060": "a 50 MHz 68060, with its caches and a BFG9060's memory",
}
FLAGS = {"000": "-m68000", "040": "-m68040 -m68881", "060": "-m68020-60 -m68881"}
STEP_NOTE = ("Each step adds a PR of AmigaPorts/gcc or newlib-cygwin, and builds newlib again"
             + ("; the PRs with small changes are the unnamed steps." if MINOR else "."))
LOG_NOTE = "The vertical axes are logarithmic, above and below 0."
TICKS = 0, 1, 2, 4, 8, 16, 32, 64


def esc(s):
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def x(i):
    return LEFT + i * (WIDTH - LEFT - RIGHT) / (len(STEPS) - 1)


def start(height, title, notes):
    css = (".t{font-family:system-ui,-apple-system,'Segoe UI',Helvetica,Arial,sans-serif;font-size:12px;fill:#0b0b0b}"
           ".muted{fill:#52514e;font-weight:400}.small{font-size:11px}.title{font-size:17px;font-weight:600}"
           ".bold{font-weight:600}.bg{fill:#fcfcfb}.grid{stroke:#e6e5e1}.zero{stroke:#52514e}.open{fill:#f1f0ec}"
           ".lead{stroke:#c9c8c2}")
    dark = (".t{fill:#fff}.muted{fill:#c3c2b7}.bg{fill:#1a1a19}.grid{stroke:#333331}.zero{stroke:#c3c2b7}"
            ".open{fill:#242422}.lead{stroke:#555}")
    for name, (light, d) in PALETTE.items():
        css += f".f-{name}{{fill:{light}}}.k-{name}{{stroke:{light}}}"
        dark += f".f-{name}{{fill:{d}}}.k-{name}{{stroke:{d}}}"
    out = [(f'<svg xmlns="http://www.w3.org/2000/svg" width="{WIDTH}" height="{height}" '
            f'viewBox="0 0 {WIDTH} {height}" role="img" aria-label="{esc(title)}">'),
           f"<style>{css}@media(prefers-color-scheme:dark){{{dark}}}</style>",
           # a dot of each color, for the steps on the lines
           "<defs>" + "".join(f'<marker id="dot-{name}" markerUnits="userSpaceOnUse" markerWidth="6" '
                               f'markerHeight="6" refX="3" refY="3"><circle class="f-{name}" cx="3" cy="3" '
                               f'r="2"/></marker>' for name in PALETTE) + "</defs>",
           f'<rect class="bg" width="{WIDTH}" height="{height}"/>',
           f'<text class="t title" x="16" y="30">{esc(title)}</text>']
    for i, note in enumerate(notes):
        out.append(f'<text class="t muted" x="16" y="{51 + 17 * i}">{esc(note)}</text>')
    return out


def scale(change):
    """A position on the vertical axis, where 0, 1, 2, 4, 8... percent are equally spaced, above and below
    0, so that the small changes are visible next to the large ones.  It's linear from -1% to 1%."""
    distance = abs(change)
    return math.copysign(1 + math.log2(distance) if distance > 1 else distance, change)


def panel(out, title, top, height, series):
    """Lines over the steps.  Each of the series is a name, its values in percent, a color, dashes and
    the line's width."""
    flat = [scale(v) for _, vs, *_ in series for v in vs]
    # at least from -1% to 1%, for a set with hardly any change
    if max(flat) - min(flat) < 1:
        flat += [-1, 1]
    margin = (max(flat) - min(flat)) * 0.04
    lo, hi = min(flat) - margin, max(flat) + margin

    def y(v):
        return top + (hi - scale(v)) / (hi - lo) * height

    out.append(f'<text class="t bold" x="16" y="{top - 14}">{title} '
               f'<tspan class="muted">(change from {BASE}, less is better)</tspan></text>')
    if LAST > HEAD:
        out.append(f'<rect class="open" x="{x(HEAD):.1f}" y="{top}" width="{x(LAST) - x(HEAD):.1f}" '
                   f'height="{height}"/>')
        for at, anchor, text in (x(HEAD) - 6, "end", "merged PRs"), (x(HEAD) + 6, "start", "open PRs"):
            out.append(f'<text class="t muted small" x="{at:.1f}" y="{top - 6}" text-anchor="{anchor}">{text}</text>')
    for tick in sorted({sign * t for t in TICKS for sign in (-1, 1)}):
        if lo <= scale(tick) <= hi:
            out.append(f'<line class="{"zero" if tick == 0 else "grid"}" x1="{LEFT}" y1="{y(tick):.1f}" '
                       f'x2="{x(LAST):.1f}" y2="{y(tick):.1f}"/>')
            out.append(f'<text class="t muted" x="{LEFT - 8}" y="{y(tick) + 4:.1f}" text-anchor="end">'
                       f'{f"{tick:+d}%" if tick else "0"}</text>')
    for i, s in enumerate(STEPS):
        if s in MINOR:
            out.append(f'<line class="grid" x1="{x(i):.1f}" y1="{top + height}" x2="{x(i):.1f}" '
                       f'y2="{top + height + 4}"/>')
            continue
        # a thin line up from each named step
        out.append(f'<line class="grid" x1="{x(i):.1f}" y1="{top}" x2="{x(i):.1f}" y2="{top + height}"/>')
        out.append(f'<text class="t muted small" text-anchor="end" transform="translate({x(i) + 4:.1f},'
                   f'{top + height + 14}) rotate(-50)">{esc(label(s))}</text>')
    # the names at the right end, pushed apart where they would overlap
    pitch = 14
    ends = sorted((y(vs[-1]), k) for k, (_, vs, *_) in enumerate(series))
    placed = []
    for ey, k in ends:
        placed.append([max(ey, placed[-1][0] + pitch) if placed else ey, k])
    over = placed[-1][0] - (top + height)
    if over > 0:
        placed[-1][0] -= over
    for a, b in zip(placed[-2::-1], placed[:0:-1]):
        a[0] = min(a[0], b[0] - pitch)
    at = {k: py for py, k in placed}
    end = x(LAST)
    for k, (name, vs, color, dash, width) in enumerate(series):
        points = " ".join(f"{x(i):.1f},{y(v):.1f}" for i, v in enumerate(vs))
        dashes = f' stroke-dasharray="{dash}"' if dash else ""
        dot = f"url(#dot-{color})"
        out.append(f'<polyline class="k-{color}" points="{points}" fill="none" stroke-width="{width}" '
                   f'stroke-linejoin="round"{dashes} marker-start="{dot}" marker-mid="{dot}" marker-end="{dot}">'
                   f'<title>{esc(name)}</title></polyline>')
        out.append(f'<path class="lead" d="M{end + 3:.1f},{y(vs[-1]):.1f} L{end + 14:.1f},{at[k]:.1f}" fill="none"/>')
        out.append(f'<line class="k-{color}" x1="{end + 16:.1f}" y1="{at[k]:.1f}" x2="{end + 34:.1f}" '
                   f'y2="{at[k]:.1f}" stroke-width="{width}"{dashes}/>')
        # the total, as the thick line
        bold = " bold" if width >= 3 else ""
        out.append(f'<text class="t{bold}" x="{end + 40:.1f}" y="{at[k] + 4:.1f}">{esc(name)} '
                   f'<tspan class="bold">{f"{vs[-1]:+.1f}%" if abs(vs[-1]) >= 0.05 else "0"}</tspan></text>')


def percent(values):
    return [(v / values[0] - 1) * 100 for v in values]


def chart(path, title, notes, panels, legend=()):
    """Panels below each other.  Each of them is a title, a height and the series."""
    out = start(TOP + sum(height + XLABELS + GAP for _, height, _ in panels) - 30, title, notes)
    top = TOP
    for panel_title, height, series in panels:
        panel(out, panel_title, top, height, series)
        top += height + XLABELS + GAP
    at = 400
    for name, color in legend:
        out.append(f'<rect class="f-{color}" x="{at}" y="82" width="11" height="11" rx="2"/>')
        out.append(f'<text class="t" x="{at + 16}" y="92">{name}</text>')
        at += 34 + 7 * len(name)
    out.append("</svg>")
    path.write_text("\n".join(out) + "\n")


def summary():
    options = {c.split("-")[1] for c in CONFIGS}
    styles = "Solid lines are -O2 and dashed -Os."
    if options > {"O2", "Os"}:
        styles = "Solid lines are -O2, dashed -Os, dash-dotted -Oz and dotted -O3."
    workloads, library, sizes = [], [], []
    for c in CONFIGS:
        cpu, opt = c.split("-")
        style = (CPU_COLORS[cpu], DASHES[opt], 2)
        workloads.append((config_name(c), percent([geomean(s, c, WORKLOADS) for s in STEPS]), *style))
        library.append((config_name(c), percent([geomean(s, c, LIBRARY) for s in STEPS]), *style))
        sizes.append((config_name(c), percent([size(s, c) for s in STEPS]), *style))
    chart(SET / "summary.svg", f"m68k-amigaos-gcc {SPAN}: speed and code size",
          [f"Benchwork, cycle-counted under volamos. {STEP_NOTE}",
           f"{styles} {LOG_NOTE}"],
          [(f"Time of the {len(WORKLOADS)} application workloads, geometric mean", 280, workloads),
           (f"Time of the {len(LIBRARY)} memory and C library benchmarks, geometric mean", 240, library),
           ("Code size of Benchwork, with newlib", 240, sizes)])


def benchmarks(config):
    cpu, opt = config.split("-")

    def lines(names):
        series = [(n, percent([times(s, config)[n] for s in STEPS]), GROUP_COLORS[GROUP_OF[n]], "", 1.6) for n in names]
        return series + [("geomean", percent([geomean(s, config, names) for s in STEPS]), "ink", "", 3)]

    chart(SET / f"{config}.svg", f"m68k-amigaos-gcc {SPAN}: {CPUS[cpu]} at -{opt}",
          [f"Benchwork built with {FLAGS[cpu]} -{opt}, cycle-counted under volamos: {CLOCKS[cpu]}.",
           f"{STEP_NOTE} {LOG_NOTE}"],
          [("Time of each application workload", 480, lines(WORKLOADS)),
           ("Time of each memory and C library benchmark", 280, lines(LIBRARY))],
          GROUP_COLORS.items())


def sizes(config):
    cpu, opt = config.split("-")
    series = [(name, percent([parts(s, config)[p] for s in STEPS]), GROUP_COLORS[group], "", 1.6)
              for p, (name, group) in PARTS.items()]
    series.append(("all of Benchwork", percent([size(s, config) for s in STEPS]), "ink", "", 3))
    chart(SET / f"{config}-size.svg", f"m68k-amigaos-gcc {SPAN}: code size on the {CPUS[cpu]} at -{opt}",
          [f"Benchwork built with {FLAGS[cpu]} -{opt}, with newlib. {STEP_NOTE}",
           f"The parts are the sources in Benchwork's third_party/ and its own code. {LOG_NOTE}"],
          [("Code size of each part of Benchwork", 360, series)],
          GROUP_COLORS.items())


check()
summary()
for c in CONFIGS:
    benchmarks(c)
    sizes(c)
