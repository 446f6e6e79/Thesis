#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

MAIN="donà_davide_computerscience_20262027.tex"

case "${1:-build}" in
  build)
    latexmk -pdf "$MAIN"
    ;;
  clean)
    latexmk -C "$MAIN"
    ;;
  watch)
    latexmk -pdf -pvc "$MAIN"
    ;;
  check)
    # Spelling/grammar/style check via TeXtidote (https://github.com/sylvainhalle/textidote).
    # --read-all: chapter files have no \begin{document}, so check them in full.
    # --dict: technical terms/names to exempt from spell-checking, see resources/wordlist.txt.
    # JAVA_HOME is forced to the brew-installed JDK: textidote's jar requires a
    # newer class file version than whatever JVM the user's shell may default to.
    mkdir -p build
    JAVA_HOME="/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home" \
      textidote --check en --read-all --no-color --dict resources/wordlist.txt chapters/*/*.tex \
      | tee build/textidote-check.txt
    ;;
  *)
    echo "Usage: $0 [build|clean|watch|check]" >&2
    exit 1
    ;;
esac
