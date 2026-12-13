// Demo body shared by the report and thesis examples: level-1 headings are sections in the report,
// chapters in the theses.
#import "/lib/lib.typ": corollary, definition, flex-caption, lemma, proof, remark, theorem
#import "macros.typ": placeholder

= Introduction <sec:intro>
#lorem(70)

#lorem(50) Interpretable models such as xEEGNet @2025-Zanola-xEEGNet are small enough to be inspected in full,
which matters for clinical use @2023-miltiadous-dataset.

- a first point,
- a second one, and
- a third.

== Contributions
#lorem(40) @fig:overview gives an overview, @tab:results the results, and @sec:methods the details.

#figure(
  placeholder[Overview],
  caption: flex-caption[Overview of the approach.][Overview of the approach. Only the figure shows this long
    caption, the list of figures shows the short one. #lorem(15)],
) <fig:overview>

= Methods <sec:methods>
#lorem(60)
$ bold(y) = arg max_k (M bold(x))_k $ <eq:model>
As @eq:model shows, #lorem(30)

== Data
#lorem(80)

#figure(
  table(
    columns: 3,
    stroke: none,
    table.hline(),
    table.header[*Model*][*Parameters*][*Accuracy*],
    table.hline(stroke: 0.5pt),
    [xEEGNet],
    [168],
    [0.62],
    [EEGNet],
    [3 k],
    [0.66],
    table.hline(),
  ),
  caption: [Results on the test set.],
) <tab:results>

=== Preprocessing
#lorem(50)

```python
def bandpower(x, axis=-1):
    return 10 * np.log10(np.mean(x**2, axis=axis))
```

== Theory
#definition[Band power][
  The _band power_ of a signal $x in RR^n$ is its mean square,
  $ P(x) = 1/n sum_(i = 1)^n x_i^2. $ <eq:band-power>
] <def:band-power>

#theorem[Scaling][For every $a in RR$, the band power of @def:band-power satisfies $P(a x) = a^2 P(x)$.] <thm:scaling>
#proof[Insert $a x$ into @eq:band-power and factor out $a^2$.]

By @thm:scaling, #lorem(25)

#lemma[$P(x) >= 0$, with equality only for $x = 0$.]
#corollary[The sign of a signal does not change its band power.]
#remark[Note][#lorem(25)]

== Training
// long enough for a page without a chapter title
#for n in (120, 90, 140, 110, 130) [#lorem(n) #parbreak()]

= Conclusion
#lorem(80)
