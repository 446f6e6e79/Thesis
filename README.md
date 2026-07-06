# Thesis

Master's Degree in Computer Science - University of Trento (DISI).

## Structure

```
chapters/
  00_front-matter/      title page
  01_acknowledgements/
  02_abstract/
  03_introduction/
  04_appendix/
resources/               shared assets (logo, images, bibliography, spellcheck wordlist)
donà_davide_computerscience_20262027.tex   main document
```

New chapters get their own numbered folder under `chapters/` (e.g. `05_related-work/`), inserted between the introduction and the appendix, and are wired up with an `\input` in the main `.tex` file.

## Building

Requires a TeX distribution with `latexmk` (e.g. [MacTeX](https://www.tug.org/mactex/)).

```
./build.sh          # compile to build/donà_davide_computerscience_20262027.pdf
./build.sh clean    # remove build artifacts
./build.sh watch    # rebuild continuously on save
./build.sh check    # spelling/grammar/style check with TeXtidote
```

VS Code users with the LaTeX Workshop extension can also build directly from the editor; the recipe is configured in `.vscode/settings.json`.

## Spelling/grammar check

`./build.sh check` runs [TeXtidote](https://github.com/sylvainhalle/textidote) over the chapter files. Install it with:

```
brew install textidote
```

Technical terms, names, and other words that aren't misspellings go in `resources/wordlist.txt` (one per line). The report also gets saved to `build/textidote-check.txt`.
