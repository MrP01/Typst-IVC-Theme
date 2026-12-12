#import "/lib/lib.typ": *
#import "acronyms.typ": acronyms

#show: phd-thesis.with(
  title: [Interpretable Visual Analytics for Clinical EEG],
  author: "Leonhard Euler",
  keywords: ("EEG", "Interpretability", "Visual Analytics"),
  acronyms: acronyms,
  blank-pages: true, // after every chapter; #blank-page elsewhere
)

#render-title-page(
  author: [Dipl.-Ing. Leonhard Euler, BSc],
  curriculum: [Computer Science],
  supervisors: [Carl Friedrich Gauss],
  assessors: ([Emmy Noether], [David Hilbert]),
  date: datetime(day: 27, month: 9, year: 2026),
)
#blank-page
#render-affidavit()
#acknowledgements[#lorem(60)]
#abstract[We classify #gls("eeg") recordings. #lorem(150)]
#kurzfassung(keywords: ("EEG", "Interpretierbarkeit", "Visual Analytics"))[
  Deutsche Kurzfassung der Arbeit. #lorem(80)
]
#thesis-outline()
#blank-page

#show: main-matter

// a chapter based on a publication
= A Published Paper <chap:paper>
#this-chapter-is-based-on(<2025-Zanola-xEEGNet>, <2023-miltiadous-dataset>)
#chapter-outline()

== Abstract
#lorem(80)

== Introduction
#lorem(120)

== Conclusion
#lorem(60)

#include "thesis-content.typ"

#list-of-figures()
#list-of-tables()
#render-acronyms()
#render-references(path("sources.bib"))

#show: thesis-appendix
#include "thesis-appendix.typ"
