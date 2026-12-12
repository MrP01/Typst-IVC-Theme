// Definitions, theorems, ...: figures of their own kind, so numbers, references and chapters work as for other figures.
// The boxes look like the sharp \thmbox of prettytex (https://github.com/MrP01/prettytex, boxes.sty, math-theorems.sty).
#import "@preview/showybox:2.0.4": showybox
#import "definitions.typ": ivc-color

#let _environments = (
  definition: ([Definition], rgb("#659157")),
  theorem: ([Theorem], ivc-color),
  proposition: ([Proposition], ivc-color),
  lemma: ([Lemma], rgb("#3D518C")),
  corollary: ([Corollary], rgb("#D9730D")),
  axiom: ([Axiom], rgb("#F25F5C").darken(15%)),
  remark: ([Remark], rgb("#B8860B")),
  example: ([Example], luma(100)),
)

// #definition[..] or #definition[Title][..]; referenced like a figure: #definition[..] <def:x>, @def:x
#let _environment(kind, ..args) = {
  let body = args.pos()
  assert(body.len() in (1, 2) and args.named().len() == 0, message: "use #" + kind + "[..] or #" + kind + "[Title][..]")
  figure(
    kind: kind,
    supplement: _environments.at(kind).first(),
    caption: if body.len() == 2 { body.first() },
    body.last(),
  )
}
#let definition = _environment.with("definition")
#let theorem = _environment.with("theorem")
#let proposition = _environment.with("proposition")
#let lemma = _environment.with("lemma")
#let corollary = _environment.with("corollary")
#let axiom = _environment.with("axiom")
#let remark = _environment.with("remark")
#let example = _environment.with("example")

#let proof(body) = block(width: 100%, below: 1.2em)[_Proof._ #body #h(1fr) $square$]

// these have their title in the text, the others in a bar above it
#let _plain = ("corollary", "remark", "example")

#let _environment-box(it) = {
  let color = _environments.at(it.kind).last()
  let plain = it.kind in _plain
  let title = [#it.supplement #it.counter.display(it.numbering)]
  if it.caption != none and it.caption.body != [] { title += [: #it.caption.body] }
  set align(start)
  showybox(
    spacing: 1.6em,
    frame: (
      border-color: color,
      title-color: color.lighten(70%),
      thickness: (left: 2pt),
      radius: 0pt,
      title-inset: (x: 1em, y: 0.5em),
      body-inset: (x: 1em, y: if plain { 0.3em } else { 0.7em }),
    ),
    title-style: (color: black, weight: "bold", sep-thickness: 0pt),
    title: if plain { "" } else { title },
    if plain [*#title*#h(0.6em)#it.body] else { it.body },
  )
}

// the show rules, part of the templates
#let theorem-boxes(body) = {
  show selector.or(.._environments.keys().map(k => figure.where(kind: k))): _environment-box
  body
}
