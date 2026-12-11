#!/bin/bash
# Measures a set: Benchwork with a growing stack of gcc and newlib PRs, the steps of <set>/steps.txt.
# The output of each run goes to <set>/raw/<step>-<config>.txt, with Benchwork's code size at the end.
#
# - It skips the runs that are already there, so a new PR only needs a new line in steps.txt.
# - It builds only cc1, cc1plus and newlib. The rest of the toolchain is the same for every step: a copy
#   of --prefix.
# - gcc and newlib come from the checkouts in --toolchain, and Benchwork from the one in --benchwork, at
#   the commit in <set>/versions.txt. Its "opt" line has options to add to every -O option: Benchwork
#   prints its options, and a longer string moves the code after it, which changes some times by a few
#   percent, so all the runs of a set need the same ones.
# - The builds go to --work (tmp by default), with a git worktree of gcc that it removes at the end.
# - --libs-dir has AmigaOS's mathieee libraries. volamos comes from the PATH, not from the toolchain,
#   which has its own.
# - volamos counts cycles, so it runs several at once, and while the next compiler builds.
set -Eeuo pipefail
trap 'echo "$0: line $LINENO: $BASH_COMMAND failed" >&2' ERR

usage() {
    echo "Usage: $0 --prefix <dir> --libs-dir <dir> [--toolchain <dir>] [--benchwork <dir>] [--work <dir>] <set>" >&2
    exit 2
}

top=$(realpath "$(dirname "$0")/..")
toolchain=$top/../m68k-amigaos-gcc
benchwork=$top/../benchwork
work=$top/tmp
prefix='' libs=''
while [[ ${1-} == --* ]]; do
    [ $# -ge 2 ] || usage
    case $1 in
        --prefix) prefix=$(realpath "$2") ;;
        --libs-dir) libs=$(realpath "$2") ;;
        --toolchain) toolchain=$(realpath "$2") ;;
        --benchwork) benchwork=$(realpath "$2") ;;
        --work) work=$(realpath "$2") ;;
        *) usage ;;
    esac
    shift 2
done
[ $# -eq 1 ] && [ -f "$1/steps.txt" ] && [ -d "$prefix" ] && [ -d "$libs" ] || usage
set=$(realpath "$1")
raw=$set/raw
extra=$(awk '$1 == "opt" { $1 = ""; print }' "$set/versions.txt")
gcc_repo=$toolchain/projects/gcc
newlib_repo=$toolchain/projects/newlib-cygwin

volamos=$(command -v volamos)
mkdir -p "$raw" "$work"/{logs,cc,bench,lib,newlib-src}
cd "$work"
[ -d prefix ] || cp -a "$prefix" prefix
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
    "000-Oz|-m68000|-Oz|000|--clock-mhz 7.09 --cpu 68000"
    "040-O2|-m68040 -m68881|-O2|020fp|--clock-mhz 25 --cpu 68040 --fpu --fpsp --cache --mem-wait a3640"
    "040-Os|-m68040 -m68881|-Os|020fp|--clock-mhz 25 --cpu 68040 --fpu --fpsp --cache --mem-wait a3640"
    "040-Oz|-m68040 -m68881|-Oz|020fp|--clock-mhz 25 --cpu 68040 --fpu --fpsp --cache --mem-wait a3640"
    "040-O3|-m68040 -m68881|-O3|020fp|--clock-mhz 25 --cpu 68040 --fpu --fpsp --cache --mem-wait a3640"
    "060-O2|-m68020-60 -m68881|-O2|020fp|--clock-mhz 50 --cpu 68060 --fpu --fpsp --cache --mem-wait 13.1,9.1"
    "060-O3|-m68020-60 -m68881|-O3|020fp|--clock-mhz 50 --cpu 68060 --fpu --fpsp --cache --mem-wait 13.1,9.1"
)

# cc1 and cc1plus of a commit, in cc/<step>, rebuilt when the step's commit changes
build_gcc() {
    local step=$1 commit=$2 d
    if [ -x "cc/$step/cc1plus" ] && [ "$(cat "cc/$step/commit" 2>/dev/null)" = "$commit" ]; then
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
    mkdir -p "cc/$step/bin"
    # the driver and g++ of the prefix, with this compiler
    for d in gcc g++; do
        printf '#!/bin/sh\nexec %s/prefix/bin/m68k-amigaos-%s -B%s/cc/%s/ "$@"\n' "$work" "$d" "$work" "$step" \
            >"cc/$step/bin/m68k-amigaos-$d"
        chmod +x "cc/$step/bin/m68k-amigaos-$d"
    done
    cp build/gcc/cc1 build/gcc/cc1plus "cc/$step/"
    echo "$commit" >"cc/$step/commit"
}

# newlib's libraries for a step, in lib/<step>-<name>, rebuilt when the step's gcc or newlib
# commit changes
build_newlib() {
    local step=$1 cc=$2 commit=$3 gcc=$4 n name cpuflags build
    for n in "000|-m68000" "020fp|-m68020-60 -m68881"; do
        name=${n%%|*} cpuflags=${n#*|}
        if [ -f "lib/$step-$name/newlib-crt0.o" ] &&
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
        rm -rf "$build"
        echo "$gcc $commit" >"lib/$step-$name/commits"
    done
}

# Runs a step's Benchwork.
run() {
    local name=$1 program=$2
    shift 2
    if ! nice timeout 1800 "$volamos" "$@" --libs-dir "$libs" --stack 65536 -- "$program" REPEAT 1 \
        >"bench/$name.txt" 2>&1; then
        log "FAILED to run $name"
        return 0
    fi
    m68k-amigaos-size "$program" | awk 'END { print "text size: " $1 }' >>"bench/$name.txt"
    mv "bench/$name.txt" "$raw/"
    rm "$program"
}

# Builds newlib and Benchwork with a compiler, and runs it.
bench() {
    local step=$1 cc=$2 commit=$3 gcc=$4 c name cpuflags opt lib vargs out
    for c in "${configs[@]}"; do
        IFS='|' read -r name cpuflags opt lib vargs <<<"$c"
        [ ! -s "$raw/$step-$name.txt" ] || continue
        build_newlib "$step" "$cc" "$commit" "$gcc"
        read -ra vargs <<<"$vargs"
        out=$work/bench/$step-$name
        rm -rf "$out.build"
        if ! nice make -s -C benchwork-src -j10 VERSION=stack DATE=stack CC="$cc-gcc" CPUFLAGS="$cpuflags" OPT="$opt$extra" \
            LIBS="-B$work/lib/$step-$lib/ -L$work/lib/$step-$lib -lm" BUILD="$out.build" TARGET="$out" \
            >"logs/bench-$step-$name.log" 2>&1; then
            log "FAILED to build $step-$name"
            continue
        fi
        rm -rf "$out.build"
        run "$step-$name" "$out" "${vargs[@]}" &
    done
    wait
}

# Whether a step has all its runs.
complete() {
    local c
    for c in "${configs[@]}"; do
        [ -s "$raw/$1-${c%%|*}.txt" ] || return 1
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
