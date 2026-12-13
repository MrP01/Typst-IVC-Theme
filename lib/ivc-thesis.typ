// Report and thesis templates for the IVC, extending definitely-not-isec-thesis
// (https://typst.app/universe/package/definitely-not-isec-thesis, MIT, Ernesto Martínez García).
//
//   report           seminar report: title block, numbered sections
//   bachelor-thesis  front matter (roman page numbers, until #show: main-matter), chapters
//   master-thesis    other wording on the title page
//   phd-thesis       + large chapter numbers
//
// The templates only set the layout and the info shared by several places (title, author, keywords, kind, acronyms).
// What is rendered, and in which order, is up to the document: #render-title-page(..), #abstract[..], ...
#import "@preview/glossarium:0.5.10": make-glossary, print-glossary, register-glossary
#import "definitions.typ": ivc-color, tug-color
#import "ivc-thesis-macros.typ": compact-lines, in-outline, keywords-line, small-heading
#import "ivc-thesis-theorems.typ": theorem-boxes

#let _defaults = (
  title: [Title],
  author: "Author",
  keywords: (),
  kind: [Seminar Report],
  degree: none,
  programme: none,
  acronyms: (),
  chapters: false,
  chapter-heading: none,
  line-spacing: 1,
  link-color: true,
  link-underline: false,
  blank-pages: false,
  print-mode: false,
)
#let _info = state("ivc-thesis-info", _defaults) // the options of the template, for the functions below
#let _appendix = state("ivc-thesis-appendix", false)

// figure and equation numbers: "2.3" in chapters ("B.3" in the appendix), "3" otherwise.
// Hand it to packages with their own numbering: subpar.grid(numbering: figure-number, numbering-sub-ref: figure-number)
#let figure-number(..n) = if _info.get().chapters {
  numbering(if _appendix.get() { "A.1a" } else { "1.1a" }, counter(heading).get().first(), ..n.pos())
} else {
  numbering("1a", ..n.pos())
}

#let _as-array(x) = if type(x) == array { x } else { (x,) }
#let _date(d) = if type(d) == datetime { d.display("[month repr:long] [year]") } else { d }
#let _plural(label, names) = label + if names.len() > 1 { "s" }
#let _logos(height) = grid(
  columns: (1fr, 1fr),
  align(left, image("assets/ivc-logo.pdf", height: height)),
  align(right, image("assets/tugraz-logo.pdf", height: height)),
)

// ---------------------------------------------------------------------------
// Page breaks

// new page, in print mode a right-hand one, blank: after an empty page;
// the markers tell the header and footer which page was skipped.
// Only pagebreaks here: page()[] in the show rule of a heading would leave the heading's location on the empty page
#let _break(print-mode, blank: false) = {
  [#metadata(none)<ivc-thesis-break-from>]
  // two strong ones for an empty page, a weak one would collapse
  if blank and not print-mode {
    pagebreak()
    pagebreak()
  } else {
    pagebreak(weak: true, to: if print-mode { "odd" })
  }
  [#metadata(none)<ivc-thesis-break-to>]
}
#let _skipped-page() = {
  let p = here().page()
  query(<ivc-thesis-break-from>)
    .zip(query(<ivc-thesis-break-to>))
    .any(((from, to)) => from.location().page() < p and p < to.location().page())
}

#let _empty-page = page(header: none, footer: none)[]
// an empty page; nothing in print mode, which already starts everything on a right-hand page
#let blank-page = context if not _info.get().print-mode { _empty-page }

// page without header and footer, in print mode with an empty back
#let _single-page(print-mode, ..args) = {
  _break(print-mode)
  page(header: none, footer: none, ..args)
  if print-mode { _empty-page }
}

// ---------------------------------------------------------------------------
// Title pages and front matter. auto: the info given to the template

// title at the top of a report
#let render-title-block(
  author: auto, // content, e.g. with academic titles
  subtitle: none,
  supervisors: (),
  institute: [Institute of Visual Computing],
  date: datetime.today(),
) = context {
  let o = _info.get()
  _logos(1.2cm)
  v(1.5cm)
  text(size: 0.85em, weight: "bold", tracking: 0.08em, fill: tug-color, upper(o.kind))
  block(above: 0.6em, below: 0.6em, text(size: 2em, weight: "bold", fill: ivc-color, o.title))
  if subtitle != none { text(size: 1.3em, subtitle) }
  block(above: 1.2em, below: 1.2em, {
    text(size: 1.1em, _as-array(if author == auto { o.author } else { author }).join(", "))
    set text(size: 0.9em, fill: luma(60))
    let sup = _as-array(supervisors)
    if sup.len() > 0 [ \ #_plural("Supervisor", sup): #sup.join(", ") ]
    [ \ #institute, Graz University of Technology \ #_date(date) ]
  })
  line(length: 100%, stroke: 0.5pt)
}

#let render-title-page(
  author: auto, // content, e.g. with academic titles
  subtitle: none,
  supervisors: (),
  assessors: (),
  institute: [Institute of Visual Computing],
  date: datetime.today(),
  degree: auto,
  programme: auto,
  curriculum: none,
  title-bar: true, // purple bar on the left, never in print mode
) = context {
  let o = _info.get()
  let programme = if programme == auto { o.programme } else { programme }
  _single-page(
    o.print-mode,
    margin: (x: 2.5cm, top: 2cm, bottom: 2.5cm),
    background: if title-bar and not o.print-mode { place(left, rect(width: 6mm, height: 100%, fill: ivc-color)) },
    {
      set align(center)
      set par(justify: false, first-line-indent: 0pt, spacing: 0.8em)
      _logos(1.3cm)
      v(2.5cm)
      text(size: 14pt, _as-array(if author == auto { o.author } else { author }).join(", "))
      v(1cm)
      text(size: 22pt, weight: "bold", fill: ivc-color, o.title)
      if subtitle != none { block(text(size: 14pt, subtitle)) }
      v(1fr)
      text(size: 12pt, weight: "bold", tracking: 0.08em, upper(o.kind))
      [ \ to achieve the university degree of \ #if degree == auto { o.degree } else { degree } ]
      if curriculum != none [ \ #if programme != none [#programme: ]#curriculum ]
      v(1cm)
      [#text(size: 10pt)[submitted to] \ *Graz University of Technology*]
      v(1cm)
      set text(size: 10pt)
      for (label, names) in (("Supervisor", supervisors), ("Assessor", assessors)) {
        let names = _as-array(names)
        if names.len() > 0 { block(above: 1.4em)[*#_plural(label, names)* \ #names.join(linebreak())] }
        if label == "Supervisor" { institute }
      }
      v(1cm)
      text(size: 9pt)[Graz, #_date(date)]
    },
  )
}

#let render-affidavit() = context _single-page(_info.get().print-mode, {
  v(1fr)
  align(center, text(weight: "bold", tracking: 0.08em)[AFFIDAVIT])
  v(1em)
  [I declare that I have authored this thesis independently, that I have not used other than the declared
    sources/resources, and that I have explicitly indicated all material which has been quoted either literally
    or by content from the sources used. The text document uploaded to TUGRAZonline is identical to the present
    #lower(_info.get().kind).]
  v(3cm)
  line(length: 100%, stroke: 0.5pt)
  align(center, text(size: 8pt)[Date, Signature])
  v(2fr)
})

// unnumbered chapter in theses, small label in reports
#let _front-heading(title) = context if _info.get().chapters {
  heading(numbering: none, outlined: false, title)
} else {
  small-heading(title)
}

#let acknowledgements(body) = _front-heading[Acknowledgements] + body
#let abstract(body) = {
  _front-heading[Abstract]
  body
  context keywords-line([Keywords], _info.get().keywords)
}
#let kurzfassung(keywords: (), body) = {
  set text(lang: "de")
  _front-heading[Kurzfassung]
  body
  keywords-line([Schlagwörter], keywords)
}

// #show: main-matter — ends the front matter: page numbers 1, 2, ... and numbered chapters
#let main-matter(body) = {
  context _break(_info.get().print-mode)
  set page(numbering: "1")
  counter(page).update(1)
  set heading(numbering: "1.1", outlined: true)
  body
}

// ---------------------------------------------------------------------------
// Back matter

#let _list-of(title, kind) = {
  heading(numbering: none, title)
  outline(title: none, target: figure.where(kind: kind))
}
#let list-of-figures(title: [List of Figures]) = _list-of(title, image)
#let list-of-tables(title: [List of Tables]) = _list-of(title, table)
#let list-of-listings(title: [List of Listings]) = _list-of(title, raw)

// the acronyms given to the template that are used in the text; args: see glossarium's print-glossary
#let render-acronyms(title: [Acronyms], ..args) = {
  heading(numbering: none, title)
  context print-glossary(_info.get().acronyms, ..args)
}

// #render-references(path("a.bib"), path("b.bib")); packages cannot open plain strings. Named args: see bibliography
#let render-references(..args) = bibliography(args.pos(), style: "ieee-comp.csl", ..args.named())

// ---------------------------------------------------------------------------
// Headings

// chapter start (called from a show rule, on a new page): figure/equation numbers restart,
// `top` draws what goes above the title and gets the chapter number (none if unnumbered)
#let _chapter(it, top) = {
  for kind in query(figure).map(f => f.kind).dedup() {
    counter(figure.where(kind: kind)).update(0)
  }
  counter(math.equation).update(0)
  block(width: 100%, below: 2.4em, sticky: true, {
    set par(leading: 0.5em) // long titles, independent of line-spacing
    top(if it.numbering != none { numbering(it.numbering, ..counter(heading).get()) })
    text(size: 1.7em, weight: "bold", it.body)
  })
}

// "Chapter 3" above the title
#let chapter-heading(it) = _chapter(
  it,
  num => {
    v(0.8cm)
    if num != none { block(below: 0.8em, text(size: 1.2em, weight: "bold", fill: ivc-color)[#it.supplement #num]) }
  },
)

// a page with only the roman number and the title of a part, centred, between chapters. An unnumbered chapter heading
// ("Part I. Title" in contents and bookmarks), so the chapter numbers continue; the label tells it apart from chapters
#let _part = counter("ivc-thesis-part")
#let thesis-part(title) = {
  _part.step()
  context {
    let o = _info.get()
    let num = numbering("I", .._part.get())
    let prev = query(heading.where(level: 1).before(here()))
    if o.blank-pages and prev.len() > 0 and prev.last().numbering != none { _break(o.print-mode, blank: true) }
    show heading: it => {
      set par(leading: 0.5em)
      block(below: 2.5em, text(size: 7em, weight: "bold", fill: ivc-color, num))
      block(text(size: 1.9em, weight: "bold", title))
    }
    _single-page(o.print-mode, align(center + horizon)[#heading(numbering: none)[Part #num. #title] <ivc-thesis-part>])
  }
}

// large chapter number at the top right, above a rule
#let phd-chapter-heading(it) = _chapter(it, num => {
  block(
    width: 100%,
    height: if num != none { 4em } else { 2em },
    align(right + bottom, text(size: 5em, weight: "bold", fill: ivc-color, num)),
  )
  line(length: 100%, stroke: 1pt)
  v(0.4em)
})

// running header: the current chapter (none where one starts), or the report title
#let _running-title(o) = {
  if not o.chapters { return o.title }
  let page = here().page()
  if query(heading.where(level: 1)).any(c => c.location().page() == page) { return none }
  let prev = query(heading.where(level: 1).before(here()))
  if prev.len() == 0 { return none }
  let c = prev.last()
  if c.numbering != none [#c.supplement #numbering(c.numbering, ..counter(heading).at(c.location())). ]
  c.body
}

// ---------------------------------------------------------------------------
// Templates

// Seminar report, and the base of the theses below.
// Info: title, author ("Name" or an array of names), keywords (strings), kind, degree, programme,
// acronyms (glossarium entries, for #gls and #render-acronyms).
// Layout: line-spacing (factor, like \linespread), blank-pages (an empty page after every chapter),
// link-color, link-underline (URLs, citations and references in ivc-color / underlined; not contents and acronyms),
// print-mode (for two-sided printing: mirrored margins, headers and footers, chapters start on right-hand pages).
// Hooks for derived templates: chapters, chapter-heading(it).
#let report(..args) = {
  let o = _defaults + (chapter-heading: chapter-heading) + args.named()
  // typst compile --input print-mode=true, wins over the option in the document
  if "print-mode" in sys.inputs { o.print-mode = sys.inputs.print-mode == "true" }
  // options of the render functions or typos would otherwise be ignored silently
  let unknown = o.keys().filter(k => k not in _defaults)
  assert(
    unknown.len() == 0,
    message: "unknown template options: " + unknown.join(", ") + " (see #render-title-page, #abstract, ...)",
  )

  set document(title: o.title, author: o.author, keywords: o.keywords)
  // alignment of headers and footers: the outer edge in print mode
  let edge(default) = if not o.print-mode { default } else if calc.odd(here().page()) { right } else { left }
  set page(
    paper: "a4",
    // margins and positions of the header and footer as in prettytex (base.sty, thesis.sty), which has
    // 1.25cm at the top and bottom, but including the header and footer
    margin: (top: 2.5cm, bottom: 2.3cm) + if o.print-mode { (inside: 2.5cm, outside: 1.5cm) } else { (x: 2cm) },
    header-ascent: 0.72cm, // line to body text, less than in prettytex
    footer-descent: 0.9cm,
    numbering: if o.chapters { "i" } else { "1" }, // see main-matter
    header: context {
      let running = if here().page() > 1 and not _skipped-page() { _running-title(o) }
      if running != none {
        set text(hyphenate: false)
        set par(justify: false, leading: 0.5em) // long titles take two lines
        // chapter on the left, author on the right; mirrored on the right-hand pages of print mode
        let dot = box(baseline: -0.12em, inset: (left: 0.5mm, right: 1.4mm), circle(radius: 0.15em, fill: ivc-color)) // centred on the lowercase letters
        let author = _as-array(o.author).join(", ")
        block(width: 100%, stroke: (bottom: 0.5pt + luma(180)), inset: (bottom: 0.6em), if edge(left) == left {
          grid(
            columns: (1fr, auto),
            gutter: 1.5em,
            align: bottom,
            running, [#author #dot],
          )
        } else {
          grid(
            columns: (auto, 1fr),
            gutter: 1.5em,
            align: (left + bottom, right + bottom),
            [#dot #author], running,
          )
        })
      }
    },
    // "3 / 42" on arabic pages; the front matter (roman) shows only its own number
    footer: context if not _skipped-page() {
      align(edge(right), {
        text(fill: ivc-color, weight: "bold", counter(page).display())
        if here().page-numbering() == "1" { text(fill: luma(120), " / " + str(counter(page).final().first())) }
      })
    },
  )
  set text(size: 11pt, font: "New Computer Modern")
  // 1.26em is the baseline distance at line-spacing 1 (0.6em leading + the cap height of the font)
  let leading = 0.6em + (o.line-spacing - 1) * 1.26em
  set par(justify: true, leading: leading, spacing: leading + 0.35em, first-line-indent: 1.2em) // \parskip, 0.75em in prettytex
  show bibliography: compact-lines
  set list(marker: text(fill: ivc-color)[•])
  // links: URLs, citations, references to figures, sections, ...
  let link-style(it) = {
    let it = if o.link-underline { underline(it) } else { it }
    if o.link-color { text(fill: ivc-color, it) } else { it }
  }
  show link: it => if type(it.dest) == str { link-style(it) } else { it } // the others: contents, acronyms, ...
  show cite.where(form: "normal"): link-style
  show ref: it => {
    let el = it.element // none: a citation, see above
    if el == none or (el.func() == figure and el.kind == "glossarium_entry") { it } else { link-style(it) }
  }

  set heading(numbering: if not o.chapters { "1.1" }, outlined: not o.chapters) // see main-matter
  show heading.where(level: 5): set heading(numbering: none, outlined: false) // \paragraph
  show heading: set par(justify: false)
  show heading: it => {
    let size = (1.4em, 1.2em, 1.1em).at(calc.max(0, it.level - 1 - int(o.chapters)), default: 1em)
    let num = if it.numbering != none { text(fill: ivc-color, counter(heading).display(it.numbering)) + h(0.6em) }
    block(above: 1.9em, below: 1.15em, sticky: true, text(size: size, weight: "bold", num + it.body))
  }
  show heading.where(level: 1): set heading(supplement: if o.chapters [Chapter] else { auto })
  show heading.where(level: 1): it => if o.chapters {
    let prev = query(heading.where(level: 1).before(here(), inclusive: false))
    let after-chapter = prev.len() > 0 and prev.last().numbering != none
    _break(o.print-mode, blank: o.blank-pages and after-chapter)
    (o.chapter-heading)(it)
  } else {
    it
  }

  set figure(numbering: figure-number)
  show figure.where(placement: none): set block(spacing: 1.6em)
  show: theorem-boxes // #definition, #theorem, ...
  set math.equation(numbering: n => [(#figure-number(n))])
  show math.equation.where(block: true): set block(spacing: leading + 0.35em)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: set text(size: 10pt)
  show figure.caption: it => align(center, box(inset: (x: 1.5em), align(left, compact-lines(if it.numbering == none {
    it.body
  } else [
    #text(weight: "bold", fill: ivc-color)[#it.supplement~#it.counter.display(it.numbering)#it.separator]#it.body
  ]))))
  show raw.where(block: true): set block(fill: luma(245), inset: 0.8em, radius: 3pt, width: 100%)
  show outline: it => in-outline.update(true) + it + in-outline.update(false) // for flex-caption

  _info.update(o)
  show: if o.acronyms.len() > 0 { make-glossary } else { it => it }
  if o.acronyms.len() > 0 { register-glossary(o.acronyms) }
  args.pos().first()
}

#let bachelor-thesis(..args) = report(
  kind: [Bachelor's Thesis],
  degree: [Bachelor of Science (BSc)],
  programme: [Bachelor's degree programme],
  chapters: true,
  ..args,
)

#let master-thesis(..args) = bachelor-thesis(
  kind: [Master's Thesis],
  degree: [Diplom-Ingenieur (Dipl.-Ing.)],
  programme: [Master's degree programme],
  ..args,
)

#let phd-thesis(..args) = master-thesis(
  kind: [Doctoral Thesis],
  degree: [Doktor der technischen Wissenschaften (Dr. techn.)],
  programme: none, // just the curriculum
  chapter-heading: phd-chapter-heading,
  ..args,
)

// #show: thesis-appendix — chapters (sections in reports) and their figures numbered A, B, ...
#let thesis-appendix(body) = {
  set heading(numbering: "A.1")
  show heading.where(level: 1): set heading(supplement: [Appendix])
  _appendix.update(true)
  counter(heading).update(0)
  body
}
