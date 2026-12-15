# variableaccents

Width-adaptive math accents for LaTeX.

Version 1.0, 2026-12-15.

Many accents come in more than one width: `\bar` and `\overline`, `\hat`
and `\widehat`, and some math fonts provide a third, very wide version.
Which width looks right depends on the character under the accent.

The `variableaccents` package defines *adaptive accents*: commands that
take a single character and typeset it with the accent width assigned to
that character in a table you fill.

```latex
\usepackage{variableaccents}

% Use \bar for narrow characters and \overline for wide ones
\NewVariableAccent\vbar[w=\overline, ww=\overline]{bar}

% Assign characters to a variant: plain (normal), w (wide), ww (very wide)
\VarAccentsAssign{plain}{i, x, \alpha}
\VarAccentsAssign{w}{m, W}
\VarAccentsAssign{ww}{\Gamma}

$\vbar{i} + \vbar{W}$
```

With a font whose accents are named `\<name>`, `\w<name>` and
`\ww<name>`, the name alone is enough: `\NewVariableAccent\vbar{bar}`.

See the documentation (`texdoc variableaccents`) for the full interface:
`\NewVariableAccent`, `\VarAccentsAssign`, `\VarAccentsSetup` and the
`bad-input` option.

The package is written in expl3 and needs LaTeX 2023-06-01 or later.

## Authors

Zunbeltz Izaola and Paulo Ney de Souza.

Based on a patch by Steven B. Segletes:
<https://tex.stackexchange.com/questions/739965>

## License

Copyright (C) 2026 Zunbeltz Izaola and Paulo Ney de Souza.

This work may be distributed and/or modified under the conditions of the
LaTeX Project Public License, either version 1.3c of this license or (at
your option) any later version. The latest version of this license is in
<https://www.latex-project.org/lppl.txt>.

This work has the LPPL maintenance status `maintained`. The Current
Maintainer of this work is Zunbeltz Izaola.

## Files

| File | Purpose |
|---|---|
| `variableaccents.dtx` | Source: code and documentation |
| `variableaccents.ins` | Generates `variableaccents.sty` from the `.dtx` |
| `variableaccents.pdf` | Documentation |
| `README.md` | This file |

## Installation

Once released on CTAN, the package is installed by TeX Live and MiKTeX.
To install it by hand, run

```sh
tex variableaccents.ins
```

and put the generated `variableaccents.sty` where TeX can find it, e.g.
`~/texmf/tex/latex/variableaccents/`.

## Development

The package is built and tested with
[l3build](https://ctan.org/pkg/l3build):

```sh
l3build check            # run the tests (pdfTeX and LuaTeX)
l3build doc              # typeset variableaccents.pdf
l3build install --full   # install .sty, sources and PDF into TEXMFHOME
l3build tag [version]    # set version and date in .dtx, build.lua, README
l3build ctan             # build variableaccents-ctan.zip for upload
```

GitHub Actions run the tests and build the documentation on every push
(`.github/workflows/ci.yml`).

### Making a release

```sh
l3build tag 1.1                       # version 1.1, today's date
git commit -am "Release 1.1"
git tag v1.1
git push origin main v1.1
```

Pushing a `v*` tag runs `.github/workflows/release.yml`. It checks that
the tag matches the version in `build.lua` and the `.dtx`, runs the
tests, builds `variableaccents-ctan.zip` and creates a GitHub release
with the zip and `variableaccents.pdf` attached. Upload the same zip to
CTAN at <https://ctan.org/upload>.

The tests in `testfiles/` need no special fonts: the accent commands are
mocks that write to the log (`testfiles/support/helpers.tex`). `errors`
has a separate LuaTeX reference (`errors.luatex.tlg`) because LuaTeX
prints box dimensions with different precision.

Do not replace `~/texmf/tex/latex/variableaccents` with a symlink to the
source folder: `l3build install` empties that folder first and would
delete the sources through the link.
