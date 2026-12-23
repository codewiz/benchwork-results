#!/bin/bash
# Measures a set: Benchwork with a growing stack of gcc and newlib PRs, the steps of <set>/steps.txt.
# The output of each run goes to <set>/raw/<step>-<config>.txt, with Benchwork's code size at the end, and
# the code size of each part of Benchwork to <set>/raw/<step>-<config>.sizes.
#
# - It skips the runs that are already there, so a new PR only needs a new line in steps.txt. A run without
#   its .sizes file is built again, not run, and must have the code size it had.
# - It builds only cc1, cc1plus, libgcc and newlib. The rest of the toolchain is the same for every step:
#   a copy of --prefix, with the binutils of --binutils, another toolchain, if a PR needs newer ones.
# - gcc and newlib come from the checkouts in --toolchain, and Benchwork from the one in --benchwork, at
#   the commit in <set>/versions.txt. Its "opt" line has options to add to every -O option: Benchwork
#   prints its options, and a longer string moves the code after it, which changes some times by a few
#   percent, so all the runs of a set need the same ones.
# - The builds go to --work (tmp/<set> by default), with a git worktree of gcc that it removes at the
#   end. Each set needs its own, with its own copy of --prefix and Benchwork.
# - --libs-dir has AmigaOS's mathieee libraries.
# - volamos is the official release in <set>/versions.txt, from --volamos (~/amiga/volamos by default):
#   <version>/volamos. Its timings can differ between versions, so all the runs of a set need the same one.
# - volamos counts cycles, so it runs several at once, and while the next compiler builds.
set -Eeuo pipefail
trap 'echo "$0: line $LINENO: $BASH_COMMAND failed" >&2' ERR

usage() {
    echo "Usage: $0 --prefix <dir> --libs-dir <dir> [--binutils <dir>] [--toolchain <dir>] [--benchwork <dir>]" \
        "[--volamos <dir>] [--work <dir>] <set>" >&2
    exit 2
}

top=$(realpath "$(dirname "$0")/..")
toolchain=$top/../m68k-amigaos-gcc
benchwork=$top/../benchwork
releases=$HOME/amiga/volamos
work='' prefix='' libs='' binutils=''
while [[ ${1-} == --* ]]; do
    [ $# -ge 2 ] || usage
    case $1 in
        --prefix) prefix=$(realpath "$2") ;;
        --libs-dir) libs=$(realpath "$2") ;;
        --binutils) binutils=$(realpath "$2") ;;
        --toolchain) toolchain=$(realpath "$2") ;;
        --benchwork) benchwork=$(realpath "$2") ;;
        --volamos) releases=$(realpath "$2") ;;
        --work) work=$(realpath "$2") ;;
        *) usage ;;
    esac
    shift 2
done
[ $# -eq 1 ] && [ -f "$1/steps.txt" ] && [ -d "$prefix" ] && [ -d "$libs" ] || usage
set=$(realpath "$1")
work=${work:-$top/tmp/$(basename "$set")}
raw=$set/raw
extra=$(awk '$1 == "opt" { $1 = ""; print }' "$set/versions.txt")
gcc_repo=$toolchain/projects/gcc
newlib_repo=$toolchain/projects/newlib-cygwin

version=$(awk '$1 == "volamos" { print $2 }' "$set/versions.txt")
volamos=$releases/$version/volamos
if [ ! -x "$volamos" ] || [ "$("$volamos" --version)" != "volamos $version" ]; then
    echo "$volamos isn't volamos $version, the version in $set/versions.txt" >&2
    exit 1
fi
mkdir -p "$raw" "$work"/{logs,cc,bench,lib,newlib-src}
cd "$work"
if [ ! -d prefix ]; then
    rm -rf prefix.new
    cp -a "$prefix" prefix.new
    if [ -n "$binutils" ]; then
        for tool in "$binutils"/m68k-amigaos/bin/*; do
            cp -a "$tool" prefix.new/m68k-amigaos/bin/
            cp -a "$binutils/bin/m68k-amigaos-${tool##*/}" prefix.new/bin/
        done
        rm -rf prefix.new/m68k-amigaos/lib/ldscripts
        cp -a "$binutils/m68k-amigaos/lib/ldscripts" prefix.new/m68k-amigaos/lib/
    fi
    mv prefix.new prefix
fi
if [ ! -d benchwork-src ]; then
    mkdir benchwork-src
    git -C "$benchwork" archive "$(awk '$1 == "benchwork" { print $2 }' "$set/versions.txt")" | tar -x -C benchwork-src
fi
export PATH=$work/prefix/bin:$PATH

log() { echo "$(date +%H:%M:%S) $*"; }

# name, CPUFLAGS, -O option, newlib, volamos arguments. tools/regen-results.sh in Benchwork explains
# the --mem-wait values.
configs=(
    "000-O2|-m68000|-O2|000|--clock-mhz 7.09 --cpu 68000"
    "000-Os|-m68000|-Os|000|--clock-mhz 7.09 --cpu 68000"
    "040-O2|-m68040 -m68881|-O2|020fp|--clock-mhz 25 --cpu 68040 --fpu --cache --mem-wait a3640"
    "040-Os|-m68040 -m68881|-Os|020fp|--clock-mhz 25 --cpu 68040 --fpu --cache --mem-wait a3640"
    "060-O2|-m68020-60 -m68881|-O2|020fp|--clock-mhz 50 --cpu 68060 --fpu --cache --mem-wait 13.1,9.1"
)

# cc1, cc1plus and libgcc of a commit, in cc/<step>, rebuilt when the step's commit changes. libgcc-<name>.a
# is the one for the newlib of that name.
build_gcc() {
    local step=$1 commit=$2 d
    if [ -f "cc/$step/libgcc-020fp.a" ] && [ "$(cat "cc/$step/commit" 2>/dev/null)" = "$commit" ]; then
        return 0
    fi
    rm -rf "cc/$step"
    log "gcc $step ($commit)"
    if [ -d src ]; then
        git -C src checkout -q --detach "$commit"
    else
        git -C "$gcc_repo" worktree add -q --detach "$work/src" "$commit"
    fi
    if [ ! -f build/Makefile ]; then
        mkdir -p build
        (
            cd build
            CFLAGS=-O2 CXXFLAGS=-O2 ../src/configure --prefix="$work/prefix" --target=m68k-amigaos \
                --enable-languages=c,c++ --enable-version-specific-runtime-libs --disable-libssp --disable-nls \
                --without-zstd --disable-shared --enable-threads=amigaos --disable-libquadmath \
                --with-gcc-major-version-only
        ) >logs/configure.log 2>&1
    fi
    nice make -C build -j"$(nproc)" all-gcc >"logs/gcc-$step.log" 2>&1
    rm -rf build/m68k-amigaos
    nice make -C build -j"$(nproc)" CFLAGS_FOR_TARGET=-O2 all-target-libgcc >"logs/libgcc-$step.log" 2>&1
    mkdir -p "cc/$step/bin"
    # the driver and g++ of the prefix, with this compiler
    for d in gcc g++; do
        printf '#!/bin/sh\nexec %s/prefix/bin/m68k-amigaos-%s -B%s/cc/%s/ "$@"\n' "$work" "$d" "$work" "$step" \
            >"cc/$step/bin/m68k-amigaos-$d"
        chmod +x "cc/$step/bin/m68k-amigaos-$d"
    done
    cp build/gcc/cc1 build/gcc/cc1plus "cc/$step/"
    cp build/m68k-amigaos/libgcc/libgcc.a "cc/$step/libgcc-000.a"
    cp build/m68k-amigaos/libm020/libm881/libgcc/libgcc.a "cc/$step/libgcc-020fp.a"
    echo "$commit" >"cc/$step/commit"
}

# newlib's libraries for a step and its libgcc, in lib/<step>-<name>, rebuilt when the step's gcc or
# newlib commit changes
build_newlib() {
    local step=$1 cc=$2 commit=$3 gcc=$4 n name cpuflags build
    for n in "000|-m68000" "020fp|-m68020-60 -m68881"; do
        name=${n%%|*} cpuflags=${n#*|}
        if [ -f "lib/$step-$name/libgcc.a" ] &&
            [ "$(cat "lib/$step-$name/commits" 2>/dev/null)" = "$gcc $commit" ]; then
            continue
        fi
        rm -rf "lib/$step-$name"
        build=lib/$step-$name/build
        rm -rf "$build"
        mkdir -p "$build"
        (
            cd "$build"
            CC="$cc-gcc $cpuflags" CXX="$cc-g++ $cpuflags" CFLAGS=-O2 CXXFLAGS="-O2 -fno-exceptions -fno-rtti" \
                CC_FOR_BUILD=cc "$work/newlib-src/$commit/newlib/configure" --host=m68k-amigaos \
                --prefix="$work/unused" --disable-multilib --enable-newlib-io-long-long \
                --enable-newlib-io-c99-formats --enable-newlib-reent-small --disable-newlib-mb \
                --enable-newlib-long-time_t --disable-newlib-reent-check-verify --enable-newlib-retargetable-locking
            nice make -j10
        ) >"logs/newlib-$step-$name.log" 2>&1
        mv "$build"/lib[cm].a "lib/$step-$name/"
        # the startup file
        mv "$build"/newlib-crt0.o "lib/$step-$name/"
        cp "${cc%/bin/*}/libgcc-$name.a" "lib/$step-$name/libgcc.a"
        rm -rf "$build"
        echo "$gcc $commit" >"lib/$step-$name/commits"
    done
}

# Runs a step's Benchwork, bench/<name>/benchwork, from its directory: the program's memory moves with
# the length of the name it is started by, and some times on the 68040 and 68060 by 1%.
run() {
    local name=$1 dir=$work/bench/$1
    shift
    if ! (cd "$dir" && nice timeout 1800 "$volamos" "$@" --libs-dir "$libs" --stack 65536 -- benchwork REPEAT 1) \
        >"bench/$name.txt" 2>&1; then
        log "FAILED to run $name"
        return 0
    fi
    m68k-amigaos-size "$dir/benchwork" | awk 'END { print "text size: " $1 }' >>"bench/$name.txt"
    mv "bench/$name.txt" "$raw/"
    rm -r "$dir"
}

# The text size of each part of a Benchwork build: each directory of third_party/, Benchwork's own code,
# and the libraries it links, the rest of the program
parts() {
    local build=$1 program=$2
    (cd "$build" && find . -name '*.o' | sort | xargs m68k-amigaos-size) | awk -v total="$(m68k-amigaos-size "$program" |
        awk 'END { print $1 }')" '
        NR > 1 {
            n = split($6, path, "/")
            part = path[2] == "third_party" && n > 3 ? path[3] : "benchwork"
            size[part] += $1
            objects += $1
        }
        END {
            for (part in size) {
                print part, size[part]
            }
            print "libraries", total - objects
        }' | sort
}

# Builds newlib and Benchwork with a compiler, and runs it.
bench() {
    local step=$1 cc=$2 commit=$3 gcc=$4 c name cpuflags opt lib vargs out
    for c in "${configs[@]}"; do
        IFS='|' read -r name cpuflags opt lib vargs <<<"$c"
        [ ! -s "$raw/$step-$name.txt" ] || [ ! -s "$raw/$step-$name.sizes" ] || continue
        build_newlib "$step" "$cc" "$commit" "$gcc"
        read -ra vargs <<<"$vargs"
        out=$work/bench/$step-$name
        rm -rf "$out"
        mkdir "$out"
        if ! nice make -s -C benchwork-src -j10 VERSION=stack DATE=stack CC="$cc-gcc" CPUFLAGS="$cpuflags" OPT="$opt$extra" \
            LIBS="-B$work/lib/$step-$lib/ -L$work/lib/$step-$lib -lm" BUILD="$out/build" TARGET="$out/benchwork" \
            >"logs/bench-$step-$name.log" 2>&1; then
            log "FAILED to build $step-$name"
            continue
        fi
        parts "$out/build" "$out/benchwork" >"$work/bench/$step-$name.sizes"
        rm -rf "$out/build"
        if [ -s "$raw/$step-$name.txt" ]; then
            if [ "$(m68k-amigaos-size "$out/benchwork" | awk 'END { print "text size: " $1 }')" = \
                "$(grep '^text size: ' "$raw/$step-$name.txt")" ]; then
                mv "$work/bench/$step-$name.sizes" "$raw/"
            else
                log "FAILED: $step-$name has another code size than its run"
            fi
            rm -r "$out"
            continue
        fi
        mv "$work/bench/$step-$name.sizes" "$raw/"
        run "$step-$name" "${vargs[@]}" &
    done
    wait
}

# Whether a step has all its runs.
complete() {
    local c
    for c in "${configs[@]}"; do
        [ -s "$raw/$1-${c%%|*}.txt" ] && [ -s "$raw/$1-${c%%|*}.sizes" ] || return 1
    done
}

compiler='' last=''
while read -r step commit newlib _; do
    [ "$step" != '#' ] || continue
    # a newlib PR has the compiler of the step before
    if [ "$commit" != "$last" ]; then
        compiler=$step last=$commit
    fi
    ! complete "$step" || continue
    build_gcc "$compiler" "$commit"
    if [ ! -d "newlib-src/$newlib" ]; then
        mkdir "newlib-src/$newlib"
        git -C "$newlib_repo" archive "$newlib" | tar -x -C "newlib-src/$newlib" --exclude=winsup
    fi
    while [ "$(jobs -rp | wc -l)" -ge 4 ]; do sleep 1; done
    log "$step"
    bench "$step" "$work/cc/$compiler/bin/m68k-amigaos" "$newlib" "$commit" &
done <"$set/steps.txt"
wait

if [ -d src ]; then
    git -C "$gcc_repo" worktree remove "$work/src"
    rm -rf build
fi
rm -rf newlib-src

status=0
while read -r step _; do
    if [ "$step" != '#' ] && ! complete "$step"; then
        echo "$step is incomplete" >&2
        status=1
    fi
done <"$set/steps.txt"
if grep -lE 'fail|changed|unknown benchmark' "$raw"/*.txt; then
    echo "failed benchmarks above" >&2
    status=1
fi
exit $status
