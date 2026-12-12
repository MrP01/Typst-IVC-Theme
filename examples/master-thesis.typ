#import "/lib/lib.typ": *
#import "acronyms.typ": acronyms

#show: master-thesis.with(
  title: [Interpretable EEG Classification in the Browser],
  author: "Leonhard Euler",
  keywords: ("EEG", "Interpretability", "Visual Analytics"),
  acronyms: acronyms,
  print-mode: true, // two-sided; leave it out for the digital version
)

#render-title-page(
  subtitle: [Explaining a Small Neural Network to Clinicians],
  author: [Leonhard Euler, BSc],
  curriculum: [Computer Science],
  supervisors: ([Carl Friedrich Gauss], [Emmy Noether]),
  date: datetime(day: 27, month: 9, year: 2026),
)
#render-affidavit()
#acknowledgements[#lorem(60)]
#abstract[We classify #gls("eeg") recordings. #lorem(150)]
#kurzfassung(keywords: ("EEG", "Interpretierbarkeit", "Visual Analytics"))[
  Deutsche Kurzfassung der Arbeit. #lorem(80)
]
#thesis-outline()

#show: main-matter
#include "thesis-content.typ"

#list-of-figures()
#list-of-tables()
#render-acronyms()
#render-references(path("sources.bib"))

#show: thesis-appendix
#include "thesis-appendix.typ"
