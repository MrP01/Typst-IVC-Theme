#import "definitions.typ": *
#import "ivc-presentation.typ": *
#import "ivc-open-projects.typ": title-slide-open-projects, project-type
#import "ivc-poster.typ": placard, card
#import "ivc-thesis.typ": (
  abstract,
  acknowledgements,
  bachelor-thesis,
  blank-page,
  figure-number,
  kurzfassung,
  list-of-figures,
  list-of-listings,
  list-of-tables,
  main-matter,
  master-thesis,
  phd-thesis,
  render-acronyms,
  render-affidavit,
  render-references,
  render-title-block,
  render-title-page,
  report,
  thesis-appendix,
  thesis-part,
)
#import "@preview/glossarium:0.5.10": gls, gls-long, gls-short, glspl // for the acronyms of reports and theses
#import "ivc-thesis-theorems.typ": axiom, corollary, definition, example, lemma, proof, proposition, remark, theorem
#import "ivc-thesis-macros.typ": *

// submodules: #import "@preview/ivc-theme:0.1.0": poster, presentation, open-projects, thesis
#import "ivc-presentation.typ" as presentation
#import "ivc-open-projects.typ" as open-projects
#import "ivc-poster.typ" as poster
#import "ivc-thesis.typ" as thesis
