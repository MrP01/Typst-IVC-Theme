#import "/lib/lib.typ": *
#import "acronyms.typ": acronyms

#show: bachelor-thesis.with(
  title: [Interpretable EEG Classification in the Browser],
  author: "Leonhard Euler",
  keywords: ("EEG", "Interpretability", "Visual Analytics"),
  acronyms: acronyms,
)

#render-title-page(
  curriculum: [Computer Science],
  supervisors: [Carl Friedrich Gauss],
  date: datetime(day: 27, month: 9, year: 2026),
)
#abstract[We classify #gls("eeg") recordings. #lorem(120)]
#thesis-outline()

#show: main-matter
#include "thesis-content.typ"

#render-acronyms()
#render-references(path("sources.bib"))

#show: thesis-appendix
#include "thesis-appendix.typ"
