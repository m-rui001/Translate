// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 5:* F-distribution, right tail 1% \ points. Table entry: $b = F_(nu_1,nu_2,0.01)$ where \ $integral_b^infinity f(F_(nu_1,nu_2)) dif F_(nu_1,nu_2) = 0.01$ with $f(F_(nu_1,nu_2))$ being the density of an F-variable having $nu_1$ and $nu_2$ \ degrees of freedom]
#v(0.10cm)
#let hcell(c) = table.cell(stroke: (right: 0.35pt), inset: (x: 2pt, y: 3.4pt), c)
#let dcell(c) = table.cell(inset: (x: 2pt, y: 3.2pt), c)
#table(columns: (0.75cm, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (center, right, right, right, right, right, right, right, right, right, right, right, right), stroke: none,
  table.hline(stroke: 0.6pt),
  table.header(
    hcell([$nu_1 :$]),
    hcell([$1$]),
    hcell([$2$]),
    hcell([$3$]),
    hcell([$4$]),
    hcell([$5$]),
    hcell([$6$]),
    hcell([$7$]),
    hcell([$8$]),
    hcell([$10$]),
    hcell([$12$]),
    hcell([$24$]),
    hcell([$infinity$]),
  ),
  table.hline(stroke: 0.5pt),
  dcell([$1$]), dcell([4052.2]), dcell([4999.5]), dcell([5403.4]), dcell([5624.6]), dcell([5763.6]), dcell([5859.0]), dcell([5928.4]), dcell([5981.1]), dcell([6055.8]), dcell([6106.3]), dcell([6234.6]), dcell([6365.9]),
  dcell([$2$]), dcell([98.5]), dcell([99.0]), dcell([99.2]), dcell([99.2]), dcell([99.3]), dcell([99.3]), dcell([99.4]), dcell([99.4]), dcell([99.4]), dcell([99.4]), dcell([99.5]), dcell([99.5]),
  dcell([$3$]), dcell([34.1]), dcell([30.8]), dcell([29.5]), dcell([28.7]), dcell([28.2]), dcell([27.9]), dcell([27.7]), dcell([27.5]), dcell([27.2]), dcell([27.1]), dcell([26.6]), dcell([26.1]),
  dcell([$4$]), dcell([21.2]), dcell([18.0]), dcell([16.7]), dcell([16.0]), dcell([15.5]), dcell([15.2]), dcell([14.98]), dcell([14.80]), dcell([14.55]), dcell([14.37]), dcell([13.93]), dcell([13.46]),
  dcell([$5$]), dcell([16.3]), dcell([13.27]), dcell([12.06]), dcell([11.39]), dcell([10.97]), dcell([10.67]), dcell([10.46]), dcell([10.29]), dcell([10.05]), dcell([9.89]), dcell([9.47]), dcell([9.02]),
  dcell([$6$]), dcell([13.75]), dcell([10.92]), dcell([9.78]), dcell([9.15]), dcell([8.75]), dcell([8.47]), dcell([8.26]), dcell([8.10]), dcell([7.87]), dcell([7.72]), dcell([7.31]), dcell([6.88]),
  dcell([$7$]), dcell([12.25]), dcell([9.55]), dcell([8.45]), dcell([7.85]), dcell([7.46]), dcell([7.19]), dcell([6.99]), dcell([6.84]), dcell([6.62]), dcell([6.47]), dcell([6.07]), dcell([5.65]),
  dcell([$8$]), dcell([11.26]), dcell([8.65]), dcell([7.59]), dcell([7.01]), dcell([6.63]), dcell([6.37]), dcell([6.18]), dcell([6.03]), dcell([5.81]), dcell([5.67]), dcell([5.28]), dcell([4.86]),
  dcell([$9$]), dcell([10.56]), dcell([8.02]), dcell([6.99]), dcell([6.42]), dcell([6.06]), dcell([5.80]), dcell([5.61]), dcell([5.47]), dcell([5.26]), dcell([5.11]), dcell([4.73]), dcell([4.31]),
  dcell([$10$]), dcell([10.04]), dcell([7.56]), dcell([6.55]), dcell([5.99]), dcell([5.64]), dcell([5.39]), dcell([5.20]), dcell([5.06]), dcell([4.85]), dcell([4.71]), dcell([4.33]), dcell([3.91]),
  dcell([$11$]), dcell([9.65]), dcell([7.21]), dcell([6.22]), dcell([5.67]), dcell([5.32]), dcell([5.07]), dcell([4.89]), dcell([4.74]), dcell([4.54]), dcell([4.40]), dcell([4.02]), dcell([3.60]),
  dcell([$12$]), dcell([9.33]), dcell([6.93]), dcell([5.95]), dcell([5.41]), dcell([5.06]), dcell([4.82]), dcell([4.64]), dcell([4.50]), dcell([4.30]), dcell([4.16]), dcell([3.78]), dcell([3.36]),
  dcell([$13$]), dcell([9.07]), dcell([6.70]), dcell([5.74]), dcell([5.21]), dcell([4.86]), dcell([4.62]), dcell([4.44]), dcell([4.30]), dcell([4.10]), dcell([3.96]), dcell([3.59]), dcell([3.17]),
  dcell([$14$]), dcell([8.86]), dcell([6.51]), dcell([5.56]), dcell([5.04]), dcell([4.69]), dcell([4.46]), dcell([4.28]), dcell([4.14]), dcell([3.94]), dcell([3.80]), dcell([3.43]), dcell([3.00]),
  dcell([$15$]), dcell([8.68]), dcell([6.36]), dcell([5.42]), dcell([4.89]), dcell([4.56]), dcell([4.32]), dcell([4.14]), dcell([4.00]), dcell([3.80]), dcell([3.67]), dcell([3.29]), dcell([2.87]),
  dcell([$16$]), dcell([8.53]), dcell([6.23]), dcell([5.29]), dcell([4.77]), dcell([4.44]), dcell([4.20]), dcell([4.03]), dcell([3.89]), dcell([3.69]), dcell([3.55]), dcell([3.18]), dcell([2.75]),
  dcell([$17$]), dcell([8.40]), dcell([6.11]), dcell([5.18]), dcell([4.67]), dcell([4.34]), dcell([4.10]), dcell([3.93]), dcell([3.79]), dcell([3.59]), dcell([3.46]), dcell([3.08]), dcell([2.65]),
  dcell([$18$]), dcell([8.29]), dcell([6.01]), dcell([5.09]), dcell([4.58]), dcell([4.25]), dcell([4.01]), dcell([3.84]), dcell([3.71]), dcell([3.51]), dcell([3.37]), dcell([3.00]), dcell([2.57]),
  dcell([$19$]), dcell([8.18]), dcell([5.93]), dcell([5.01]), dcell([4.50]), dcell([4.17]), dcell([3.94]), dcell([3.77]), dcell([3.63]), dcell([3.43]), dcell([3.30]), dcell([2.92]), dcell([2.49]),
  dcell([$20$]), dcell([8.10]), dcell([5.85]), dcell([4.94]), dcell([4.43]), dcell([4.10]), dcell([3.87]), dcell([3.70]), dcell([3.56]), dcell([3.37]), dcell([3.23]), dcell([2.86]), dcell([2.42]),
  dcell([$21$]), dcell([8.02]), dcell([5.78]), dcell([4.87]), dcell([4.37]), dcell([4.04]), dcell([3.81]), dcell([3.64]), dcell([3.51]), dcell([3.31]), dcell([3.17]), dcell([2.80]), dcell([2.36]),
  dcell([$22$]), dcell([7.95]), dcell([5.72]), dcell([4.82]), dcell([4.31]), dcell([3.99]), dcell([3.76]), dcell([3.59]), dcell([3.45]), dcell([3.26]), dcell([3.12]), dcell([2.75]), dcell([2.31]),
  dcell([$23$]), dcell([7.88]), dcell([5.66]), dcell([4.76]), dcell([4.26]), dcell([3.94]), dcell([3.71]), dcell([3.54]), dcell([3.41]), dcell([3.21]), dcell([3.07]), dcell([2.70]), dcell([2.26]),
  dcell([$24$]), dcell([7.82]), dcell([5.61]), dcell([4.72]), dcell([4.22]), dcell([3.90]), dcell([3.67]), dcell([3.50]), dcell([3.36]), dcell([3.17]), dcell([3.03]), dcell([2.66]), dcell([2.21]),
  dcell([$25$]), dcell([7.77]), dcell([5.57]), dcell([4.68]), dcell([4.18]), dcell([3.85]), dcell([3.63]), dcell([3.46]), dcell([3.32]), dcell([3.13]), dcell([2.99]), dcell([2.62]), dcell([2.17]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

