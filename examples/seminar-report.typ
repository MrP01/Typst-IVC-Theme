#import "/lib/lib.typ": abstract, render-references, render-title-block, report, thesis-appendix

#show: report.with(
  title: [Interpretable EEG Classification],
  author: "Leonhard Euler",
  keywords: ("EEG", "Interpretability", "Visual Analytics"),
)

#render-title-block(subtitle: [A Short Survey], supervisors: [Carl Friedrich Gauss], date: datetime(
  day: 27,
  month: 9,
  year: 2026,
))
#abstract[#lorem(60)]

#include "thesis-content.typ"

#render-references(path("sources.bib"))

#show: thesis-appendix
#include "thesis-appendix.typ"
