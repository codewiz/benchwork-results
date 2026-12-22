# Reads a set of results, the directory in the script's first argument.
import math
import re
import sys
from functools import cache
from pathlib import Path

if len(sys.argv) != 2:
    sys.exit(f"Usage: {sys.argv[0]} <set>")
SET = Path(sys.argv[1])

# each step, with its state and title
INFO = {}
for line in (SET / "steps.txt").read_text().splitlines():
    if not line.startswith("#"):
        name, _, _, state, title = line.split(None, 4)
        INFO[name] = (state, title)
STEPS = list(INFO)
BASE = STEPS[0]
# the PRs that are measured, but not named in the charts and tables
MINOR = {s for s in STEPS if INFO[s][0] == "minor"}
# the last merged PR, and the last open one
HEAD = max(i for i, s in enumerate(STEPS) if INFO[s][0] != "open")
LAST = len(STEPS) - 1
# what the set covers, for the titles: up to a release, or to now
SPAN = f"from {BASE} to {STEPS[HEAD]}" if INFO[STEPS[HEAD]][0] == "release" else f"since {BASE}"

# those that the set has
CONFIGS = [c for c in ("000-O2", "000-Os", "000-Oz", "040-O2", "040-Os", "040-Oz", "040-O3", "060-O2", "060-O3")
           if (SET / "raw" / f"{BASE}-{c}.txt").exists()]
CPUS = {"000": "68000", "040": "68040", "060": "68060"}


def config_name(config):
    cpu, opt = config.split("-")
    return f"{CPUS[cpu]} -{opt}"


@cache
def output(step, config):
    return (SET / "raw" / f"{step}-{config}.txt").read_text()


@cache
def rows(step, config):
    """Each benchmark's time and check value."""
    return {m[1]: (float(m[2]), m[3]) for m in
            re.finditer(r"^([a-z0-9-]+) +\d+ +([\d.]+) .* ([0-9a-f]{8})$", output(step, config), re.MULTILINE)}


def times(step, config):
    return {n: t for n, (t, _) in rows(step, config).items()}


def size(step, config):
    return int(re.search(r"^text size: (\d+)$", output(step, config), re.MULTILINE)[1])


# The parts of Benchwork, in run.sh's .sizes files, with their names and the group of benchmarks that uses
# them
PARTS = {
    "zlib": ("zlib", "compression"), "libpng": ("libpng", "compression"), "lha": ("LHa", "compression"),
    "freetype": ("FreeType", "graphics"), "wipeout": ("wipEout", "graphics"), "nfs3": ("NFS3", "graphics"),
    "amissl": ("AmiSSL", "crypto"), "cjson": ("cJSON", "text"), "dhry": ("Dhrystone", "memory"),
    "benchwork": ("own code", "memory"), "libraries": ("newlib and libgcc", "libc"),
}


@cache
def parts(step, config):
    """The code size of each part of Benchwork."""
    sizes = {}
    for line in (SET / "raw" / f"{step}-{config}.sizes").read_text().splitlines():
        name, value = line.split()
        sizes[name] = int(value)
    if set(sizes) != set(PARTS) or sum(sizes.values()) != size(step, config):
        sys.exit(f"{step}-{config}.sizes: wrong parts or sizes")
    return sizes


# The memory and C library benchmarks are apart from the application workloads, because memmove()'s
# large changes would hide the others. A set has the ones of its version of Benchwork.
GROUPS = {
    "compression": "lha-pack lha-unpack zlib-deflate zlib-inflate png-encode png-decode",
    "graphics": "scene-2d quantize-floyd ftgrays wipeout-tris nfs3-project nfs3-clip",
    "crypto": "sha512 aesgcm chacha20poly1305 x25519",
    "text": "json-parse json-print",
    "memory": "dhrystone memcpy-small memcpy-large memcpy-var-small memcpy-var-large memmove-small memmove-large"
              " sort-long",
    "libc": "strtod printf qsort math-trans",
}
GROUP_OF = {n: g for g, names in GROUPS.items() for n in names.split() if n in rows(BASE, CONFIGS[0])}
LIBRARY = [n for n, g in GROUP_OF.items() if g in ("memory", "libc")]
WORKLOADS = [n for n in GROUP_OF if n not in LIBRARY]


def geomean(step, config, names):
    t = times(step, config)
    return math.exp(sum(math.log(t[n]) for n in names) / len(names))


def label(step):
    if step.startswith("newlib"):
        return step.replace("newlib", "newlib#")
    return "#" + step.replace("-", " ") if step[0].isdigit() else step


def url(step):
    if step.startswith("rc"):
        return f"https://github.com/AmigaPorts/m68k-amigaos-gcc/releases/tag/v16.2-{step}"
    if step.startswith("newlib"):
        return f"https://github.com/AmigaPorts/newlib-cygwin/pull/{step.removeprefix('newlib')}"
    return f"https://github.com/AmigaPorts/gcc/pull/{step.split('-')[0]}"


def check():
    """Every run has the same benchmarks, and the check values of the first one, except for those that
    the set's checks.txt changes."""
    changes = []
    if (SET / "checks.txt").exists():
        changes = [line.split() for line in (SET / "checks.txt").read_text().splitlines() if not line.startswith("#")]
    for c in CONFIGS:
        expected = {n: k for n, (_, k) in rows(BASE, c).items()}
        for s in STEPS:
            if set(rows(s, c)) != set(GROUP_OF):
                sys.exit(f"{s}-{c}: wrong benchmarks")
            expected |= {n: k for step, cpu, n, k in changes if step == s and cpu == CPUS[c.split("-")[0]]}
            wrong = [n for n, (_, k) in rows(s, c).items() if k != expected[n]]
            if wrong:
                sys.exit(f"{s}-{c}: unexpected check values: {' '.join(wrong)}")
