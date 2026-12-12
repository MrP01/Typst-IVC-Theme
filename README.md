# ivc-theme

Presentation slides (built on [Touying](https://typst.app/universe/package/touying)), posters,
seminar reports and theses for the [Institute of Visual Computing (IVC)](https://ivc.tugraz.at), Graz University of Technology.
The report and thesis templates extend Ernesto Martínez García's
[definitely-not-isec-thesis](https://typst.app/universe/package/definitely-not-isec-thesis)
([source](https://github.com/ecomaikgolf/typst-isec-master-thesis-template)).

## Usage

```typ
#import "@preview/touying:0.7.4": *
#import "@preview/ivc-theme:0.1.0": *

#show: ivc-theme.with(aspect-ratio: "16-9", config-info(
  title: [My Talk],
  author: [Jane Doe],
  date: datetime.today(),
  institute_url: [ivc.tugraz.at],
))

#title-slide()

= Section
== Slide
Hello!
```

For two-line slide titles, give the header more room with `ivc-theme.with(header-title-height: 4em, header-title-size: 1.3em, ..)`.
`header-aside[..]` in a slide's body puts content right of that slide's title.

Open projects: `#title-slide-open-projects(area: .., image_person: ..)`, then `#project-type("B", "S", "M")` on each topic slide to show which of Bachelor's Thesis, Seminar Project and Master's Thesis it is offered as.

Poster:

```typ
#import "@preview/ivc-theme:0.1.0": placard, card

#show: placard.with(title: [My Poster], authors: ([Jane Doe],), paper: "a0")

#card(title: [Intro])[...]
```

Reports and theses (extending [definitely-not-isec-thesis](https://typst.app/universe/package/definitely-not-isec-thesis)):

```typ
#import "@preview/ivc-theme:0.1.0": *
#import "acronyms.typ": acronyms // ((key: "eeg", short: "EEG", long: "Electroencephalography"), ..)

// layout, and the info used in several places
#show: phd-thesis.with(
  title: [My Thesis],
  author: "Jane Doe",
  keywords: ("A", "B"),
  acronyms: acronyms,
)

// the document, in the order you want it
#render-title-page(
  author: [Dipl.-Ing. Jane Doe, BSc],
  curriculum: [Computer Science],
  supervisors: ([Supervisor],),
)
#render-affidavit()
#acknowledgements[...]
#abstract[...]
#thesis-outline()

#show: main-matter // page numbers 1, 2, ... and numbered chapters from here on
= Introduction
We record @eeg ...

#list-of-figures()
#list-of-tables()
#render-acronyms()
#render-references(path("sources.bib"))

#show: thesis-appendix
= Additional Material
```

Nothing is rendered unless you call it, so **remember `#render-affidavit()`** in master's and doctoral theses.

| Template          | For                                                                                     |
| ----------------- | --------------------------------------------------------------------------------------- |
| `report`          | seminar reports: `#render-title-block(..)`, numbered sections, no front matter (and no `main-matter`) |
| `bachelor-thesis` | roman page numbers until `#show: main-matter`, chapters on new pages, figures numbered per chapter |
| `master-thesis`   | the same with the title page wording of a master's thesis                               |
| `phd-thesis`      | large chapter numbers at the top right                                                  |

Template options:

- `title`, `author` (a name or an array of names), `keywords` (strings): PDF metadata, title page, running header, abstract
- `kind`, `degree`, `programme`: wording of the title page and affidavit, preset by each template
- `acronyms`: [glossarium](https://typst.app/universe/package/glossarium) entries, see [Acronyms](#acronyms)
- `line-spacing`: factor, like `\linespread`
- `link-color` (default `true`), `link-underline` (default `false`): URLs, citations and references in the IVC purple and/or underlined; contents and acronyms stay plain
- `blank-pages: true`: an empty page after every chapter (`#blank-page` adds one anywhere else)
- `print-mode: true`: for two-sided printing. Mirrored margins, headers and page numbers on the outer edge, everything
  starts on a right-hand page (so `blank-pages` and `#blank-page` add nothing), no purple bar on the title page.
  Also without editing the document: `typst compile --input print-mode=true main.typ print.pdf` (wins over the option)

Functions:

| Function | Renders |
| -------- | ------- |
| `render-title-page(..)` | title page; `author` (with academic titles), `subtitle`, `supervisors`, `assessors`, `institute`, `date`, `curriculum`, `degree`, `programme`, `title-bar` |
| `render-title-block(..)` | title of a report; `author`, `subtitle`, `supervisors`, `institute`, `date` |
| `render-affidavit()` | affidavit |
| `acknowledgements[..]`, `abstract[..]`, `kurzfassung(keywords: (..))[..]` | these sections, the abstract with the `keywords` of the template |
| `thesis-outline()` | contents |
| `thesis-part[Title]` | page with only the roman number and the title of a part, between chapters |
| `list-of-figures()`, `list-of-tables()`, `list-of-listings()` | lists of figures, tables and listings |
| `render-acronyms(..)` | the acronyms used in the text; takes the options of glossarium's `print-glossary` |
| `render-references(path("a.bib"), ..)` | bibliography, IEEE style by default; takes the options of `bibliography` |

Helpers (also usable without the templates): `chapter-outline()` (contents of the current chapter),
`this-chapter-is-based-on(<key>, ..)`, `flex-caption[short][long]` (short caption in the lists of figures),
`small-heading[..]`, `compact-lines[..]` (line-spacing 1, as in captions and references), and `figure-number` for packages with their own figure numbering,
e.g. `subpar.grid.with(numbering: figure-number, numbering-sub-ref: figure-number)`.

Each part is also available as a submodule:

```typ
#import "@preview/ivc-theme:0.1.0": poster
#import poster: placard, card
// or in one line:
#import "@preview/ivc-theme:0.1.0": poster.placard, poster.card
```

Full examples: [`examples/presentation.typ`](examples/presentation.typ), [`examples/poster.typ`](examples/poster.typ),
[`examples/seminar-report.typ`](examples/seminar-report.typ), [`examples/bachelor-thesis.typ`](examples/bachelor-thesis.typ),
[`examples/master-thesis.typ`](examples/master-thesis.typ), [`examples/phd-thesis.typ`](examples/phd-thesis.typ).

### Acronyms

The theme loads [glossarium](https://typst.app/universe/package/glossarium) and sets it up with the `acronyms` you pass
to the template, so do not import it yourself. Print the list with `#render-acronyms()`: without it, the references
below have no target and fail to compile.

Prefer the `@` notation, it needs no import in chapter files:

| Write                     | For                                                  |
| ------------------------- | ---------------------------------------------------- |
| `@eeg`                    | normal use, written out the first time               |
| `@eeg:pl`                 | plural                                               |
| `@eeg:short`, `@eeg:long` | always the short or the long form                    |
| `@Eeg`                    | capitalised, e.g. at the start of a sentence         |
| `@eeg\-based`, `@eeg[]s`  | directly followed by a hyphen or letter              |

`#gls("eeg")` and `#glspl("eeg")` do the same, and are needed for options (`#gls("eeg", first: true)`,
`#gls("eeg", display: [..])`) and for keys in variables. Suffixes cannot be chained (`@eeg:short:pl`), and a key must
not also be a label or a bibliography key.

Avoid first-use acronyms in content that is measured, e.g. to fit a diagram to the page width: the layout may not
converge. Use a fixed `scale(96%, reflow: true, ..)` there.

### Definitions and theorems

In reports and theses, `#definition`, `#theorem`, `#proposition`, `#lemma`, `#corollary`, `#axiom`, `#remark` and
`#example` draw a box in the style of [prettytex](https://github.com/MrP01/prettytex)'s sharp tcolorbox theorems
(using [showybox](https://typst.app/universe/package/showybox)), `#proof` is plain text with a box at the end:

```typ
#definition[Band power][The mean square of a signal ...] <def:band-power> // with a title
#theorem[By @def:band-power, ...] <thm:scaling>                           // without
#proof[...]
```

They are figures of their own kind (`figure(kind: "theorem", ..)`), each numbered on its own like figures and tables,
and `@thm:scaling` gives "Theorem 2.1". A box does not break across pages, so it must be shorter than a page.

### Passing your own files

Package code cannot read files from your project via plain strings. Wherever the
template accepts a file (poster `header-logo-left`, `header-logo-right`, `footer.logo`,
`title-slide-open-projects(image_person: ..)`), pass either content or a `path`:

```typ
header-logo-left: path("figures/my-logo.pdf"),   // sized by the template
header-logo-left: image("figures/my-logo.pdf", height: 3cm), // sized by you
```

### Fonts

The title slide uses **PT Sans Caption**. Fonts cannot be shipped in packages; install it
locally (or pass `--font-path`), otherwise Typst falls back to the default font.

## Local installation

```sh
make install   # extracts the tarball to $XDG_DATA_HOME/typst/packages/local/ivc-theme/<version>
make link      # symlinks this repo there instead (edits apply live)
make           # just builds dist/ivc-theme-<version>.tar.gz
```

Then import with `#import "@local/ivc-theme:0.1.0": *`.

To compile the examples from within this repo (no install needed): `make examples`.

## License

The report and thesis templates (`lib/ivc-thesis.typ`) are adapted from
[definitely-not-isec-thesis](https://typst.app/universe/package/definitely-not-isec-thesis) by Ernesto Martínez García (MIT):
title page, affidavit, abstract/Kurzfassung pages and per-chapter numbering follow its layout.

Code: MIT. The TU Graz and IVC logos and the building photo in `lib/assets/` are
property of Graz University of Technology and are not covered by the MIT license.
