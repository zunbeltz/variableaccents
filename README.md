# l3variableaccents

Width-adaptive math accents for LaTeX (expl3).

Some math fonts provide each accent in several widths, e.g. `\bar`,
`\wbar` and `\wwbar`. This package picks the right width for the
character being accented, from a table of characters you assign.

Based on a patch by Steven B. Segletes:
<https://tex.stackexchange.com/questions/739965>

## Usage

```latex
\usepackage{l3variableaccents}

% New adaptive accent: needs \wwbar, \wbar and \bar to exist.
\NewVariableAccent\varbar{bar}

% Assign characters to a variant: plain, w or ww.
\VarAccentsAssign{plain}{a, b, \delta}
\VarAccentsAssign{w}{f, k, \alpha}
\VarAccentsAssign{ww}{m, W, \Gamma}

$\varbar{a} \varbar{\alpha} \varbar{W}$
```

- `\NewVariableAccent{<command>}[<variant commands>]{<name>}` defines
  `<command>{<char>}`, which typesets `<char>` with the command of its
  variant. By default these are `\<name>`, `\w<name>` and `\ww<name>`.
- `\VarAccentsAssign{<variant>}{<comma list>}` adds characters to the
  table. The table is shared by all adaptive accents.
- A character belongs to only one variant. Moving it to a different
  variant is a fatal error. Assigning it again to the same variant is
  allowed.
- An unsupported character or a multi-token argument prints
  `ERROR: bad input: <input>` in the document and writes a warning to the
  log.

### Choosing the command of each variant

The optional argument of `\NewVariableAccent` sets the command of a
variant with the keys `plain`, `w` (wide) and `ww` (very wide). Variants
without a key keep the default from `<name>`:

```latex
% \bar, \wbar and \overline instead of \wwbar
\NewVariableAccent\varbar[ww=\overline]{bar}

% No name: give all three commands
\NewVariableAccent\varhat[plain=\hat, w=\widehat, ww=\widehat]{}

% Several tokens: use braces
\NewVariableAccent\vartilde[ww={\overset{\sim}}]{tilde}
```

- A value may be any tokens that take the character as their last
  argument.
- Commands are looked up when the accent is used, so they may be defined
  after `\NewVariableAccent`, e.g. by a font package loaded later.
- With an empty `<name>`, a missing key is an error.

The package defines no accents and no characters itself. For example,
`variable-accents.sty` uses it for the MathTime Professional 2 accents
`\barmtp`, `\hatmtp` and `\tildemtp`.

## Options

| Option | Values | Default |
|---|---|---|
| `bad-input` | `warning`, `error`, `none` | `warning` |

`bad-input` sets how bad input is reported in the log. `error` is useful
to catch mistakes in a book, but stops runs that use `-halt-on-error`.
Set it as a package option, `\usepackage[bad-input=error]{l3variableaccents}`,
or anywhere with `\VarAccentsSetup{bad-input=error}`.

## Installation

This folder is linked into the TeX tree:

```sh
ln -s ~/latex-packages/l3variableaccents ~/texmf/tex/latex/l3variableaccents
```

**Do not run `l3build install` while this link exists.** `install` first
empties `~/texmf/tex/latex/l3variableaccents/`, which through the link is
this folder, and deletes the sources.

## Tests

The tests use l3build and need no special fonts: the accent commands are
mocks that write to the log (`testfiles/support/helpers.tex`).

| Test | What it checks |
|---|---|
| `lookup` | Variant selection, shared table, spaces in arguments and lists, repeated assignments |
| `errors` | Bad input (unsupported, several tokens, math command, empty), `bad-input` values set with `\VarAccentsSetup`, unknown variant |
| `options` | `bad-input=error` as a package option |
| `commands` | Variant commands from the optional argument of `\NewVariableAccent`: defaults, overrides, empty name, missing and unknown keys |
| `reassign` | Moving a character to another variant stops the run |

```sh
l3build check      # run all tests (pdfTeX and LuaTeX)
l3build save <t>   # accept the current output of test <t>
l3build clean      # remove build/
```

`errors` has a separate LuaTeX reference (`errors.luatex.tlg`) because
LuaTeX prints box dimensions with different precision.
