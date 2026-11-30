#!/usr/bin/env bash
# =============================================================================
#  scripts/q1i_words.sh - Q1(i)  Count the words in a file and their total size
#
#  What it does, step by step:
#    1. flex  src/words.l           -> build/words.yy.c   (Lex rules -> C source)
#    2. gcc   build/words.yy.c      -> build/words        (C source  -> program)
#    3. runs  build/words on an input file and shows input + output
#    4. saves everything to results/words.txt (for your submission)
#
#  Usage (from the repo root):
#    ./scripts/q1i_words.sh                 # use the sample input tests/inputs/words.txt
#    ./scripts/q1i_words.sh myfile.txt      # use your own input file instead
#    ./scripts/q1i_words.sh -               # type input live; finish with Ctrl+D
#
#  Expected on the sample input: Words: 6 / Total size: 28 characters
# =============================================================================

set -e                       # stop on the first error

# If you passed your own file, turn it into a full path NOW, before we
# change folder below (otherwise "myfile.txt" would no longer be found).
if [ -n "$1" ] && [ "$1" != "-" ]; then
    INPUT="$(realpath -- "$1")"
else
    INPUT="${1:-tests/inputs/words.txt}"   # "-" for live mode, or the sample file
fi

# Work from the repo root (one level above this scripts/ folder), so the
# script behaves the same wherever it is called from.
cd "$(dirname "$0")/.."
OUT="results/words.txt"         # where the transcript is saved

# --- 0. make sure the tools exist -------------------------------------------
if ! command -v flex >/dev/null || ! command -v gcc >/dev/null; then
    echo "flex/gcc not found. Run ./scripts/setup.sh first." >&2
    exit 1
fi

mkdir -p build results       # build/ = generated files, results/ = transcripts
                             # (both are git-ignored: never commit them)

# --- 1 & 2. generate the scanner and compile it -----------------------------
echo ">> flex src/words.l  ->  build/words.yy.c"
flex -o build/words.yy.c src/words.l

echo ">> gcc build/words.yy.c  ->  build/words"
gcc build/words.yy.c -o build/words
echo

# --- live mode: read from the keyboard, nothing is saved --------------------
if [ "$INPUT" = "-" ]; then
    echo "Type your input, then press Enter and Ctrl+D:"
    ./build/words
    exit 0
fi

if [ ! -f "$INPUT" ]; then
    echo "Input file '$INPUT' not found." >&2
    exit 1
fi

# --- 3 & 4. run it, show it, save it ----------------------------------------
# Everything inside { } is printed AND copied into $OUT by "tee".
{
    echo "============================================="
    echo "Q1(i)  Count the words in a file and their total size"
    echo "Run on: $(date)"
    echo "============================================="
    echo "--- INPUT ($INPUT) ---"
    cat "$INPUT"
    echo "--- OUTPUT ---"
    ./build/words "$INPUT"
} | tee "$OUT"

echo
echo "Saved to $OUT"
