// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 3:* Chisquare, right tail. Table entry: $chi^2_(nu,alpha)$ where $integral_(chi^2_(nu,alpha))^infinity f(chi^2) dif chi^2 = alpha$ with $f(chi^2)$ being the \ density of a chisquare random variable having $nu$ degrees of freedom]
#v(0.15cm)
#let hcell(c) = table.cell(stroke: (right: 0.35pt), inset: (x: 2pt, y: 3.4pt), c)
#let dcell(c) = table.cell(inset: (x: 2pt, y: 3.2pt), c)
#table(columns: (0.6cm, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (center, right, right, right, right, right, right, right, right, right, right), stroke: none,
  table.hline(stroke: 0.6pt),
  table.header(
    hcell([$nu$]),
    hcell([$alpha = 0.995$]),
    hcell([$alpha = 0.99$]),
    hcell([$alpha = 0.975$]),
    hcell([$alpha = 0.95$]),
    hcell([$alpha = 0.1$]),
    hcell([$alpha = 0.05$]),
    hcell([$alpha = 0.025$]),
    hcell([$alpha = 0.01$]),
    hcell([$alpha = 0.005$]),
    hcell([$alpha = 0.001$]),
  ),
  table.hline(stroke: 0.5pt),
  dcell([$1$]), dcell([0.0000]), dcell([0.0002]), dcell([0.0010]), dcell([0.0039]), dcell([2.71]), dcell([3.84]), dcell([5.02]), dcell([6.63]), dcell([7.88]), dcell([10.83]),
  dcell([$2$]), dcell([0.0100]), dcell([0.0201]), dcell([0.0506]), dcell([0.1026]), dcell([4.61]), dcell([5.99]), dcell([7.38]), dcell([9.21]), dcell([10.60]), dcell([13.82]),
  dcell([$3$]), dcell([0.0717]), dcell([0.1148]), dcell([0.2158]), dcell([0.3518]), dcell([6.25]), dcell([7.81]), dcell([9.35]), dcell([11.34]), dcell([12.84]), dcell([16.27]),
  dcell([$4$]), dcell([0.2070]), dcell([0.2971]), dcell([0.4844]), dcell([0.7107]), dcell([7.78]), dcell([9.49]), dcell([11.14]), dcell([13.28]), dcell([14.86]), dcell([18.47]),
  dcell([$5$]), dcell([0.4117]), dcell([0.5543]), dcell([0.8312]), dcell([1.15]), dcell([9.24]), dcell([11.07]), dcell([12.83]), dcell([15.09]), dcell([16.75]), dcell([20.52]),
  dcell([$6$]), dcell([0.6757]), dcell([0.8721]), dcell([1.24]), dcell([1.64]), dcell([10.64]), dcell([12.59]), dcell([14.45]), dcell([16.81]), dcell([18.55]), dcell([22.46]),
  dcell([$7$]), dcell([0.9893]), dcell([1.24]), dcell([1.69]), dcell([2.17]), dcell([12.02]), dcell([14.07]), dcell([16.01]), dcell([18.48]), dcell([20.28]), dcell([24.32]),
  dcell([$8$]), dcell([1.34]), dcell([1.65]), dcell([2.18]), dcell([2.73]), dcell([13.36]), dcell([15.51]), dcell([17.53]), dcell([20.09]), dcell([21.95]), dcell([26.12]),
  dcell([$9$]), dcell([1.73]), dcell([2.09]), dcell([2.70]), dcell([3.33]), dcell([14.68]), dcell([16.92]), dcell([19.02]), dcell([21.67]), dcell([23.59]), dcell([27.88]),
  dcell([$10$]), dcell([2.16]), dcell([2.56]), dcell([3.25]), dcell([3.94]), dcell([15.99]), dcell([18.31]), dcell([20.48]), dcell([23.21]), dcell([25.19]), dcell([29.59]),
  dcell([$11$]), dcell([2.60]), dcell([3.05]), dcell([3.82]), dcell([4.57]), dcell([17.28]), dcell([19.68]), dcell([21.92]), dcell([24.72]), dcell([26.76]), dcell([31.26]),
  dcell([$12$]), dcell([3.07]), dcell([3.57]), dcell([4.40]), dcell([5.23]), dcell([18.55]), dcell([21.03]), dcell([23.34]), dcell([26.22]), dcell([28.30]), dcell([32.91]),
  dcell([$13$]), dcell([3.57]), dcell([4.11]), dcell([5.01]), dcell([5.89]), dcell([19.81]), dcell([22.36]), dcell([24.74]), dcell([27.69]), dcell([29.82]), dcell([34.53]),
  dcell([$14$]), dcell([4.07]), dcell([4.66]), dcell([5.63]), dcell([6.57]), dcell([21.06]), dcell([23.68]), dcell([26.12]), dcell([29.14]), dcell([31.32]), dcell([36.12]),
  dcell([$15$]), dcell([4.60]), dcell([5.23]), dcell([6.26]), dcell([7.26]), dcell([22.31]), dcell([25.00]), dcell([27.49]), dcell([30.58]), dcell([32.80]), dcell([37.70]),
  dcell([$16$]), dcell([5.14]), dcell([5.81]), dcell([6.91]), dcell([7.96]), dcell([23.54]), dcell([26.30]), dcell([28.85]), dcell([32.00]), dcell([34.27]), dcell([39.25]),
  dcell([$17$]), dcell([5.70]), dcell([6.41]), dcell([7.56]), dcell([8.67]), dcell([24.77]), dcell([27.59]), dcell([30.19]), dcell([33.41]), dcell([35.72]), dcell([40.79]),
  dcell([$18$]), dcell([6.26]), dcell([7.01]), dcell([8.23]), dcell([9.39]), dcell([25.99]), dcell([28.87]), dcell([31.53]), dcell([34.81]), dcell([37.16]), dcell([42.31]),
  dcell([$19$]), dcell([6.84]), dcell([7.63]), dcell([8.91]), dcell([10.12]), dcell([27.20]), dcell([30.14]), dcell([32.85]), dcell([36.19]), dcell([38.58]), dcell([43.82]),
  dcell([$20$]), dcell([7.43]), dcell([8.26]), dcell([9.59]), dcell([10.85]), dcell([28.41]), dcell([31.41]), dcell([34.17]), dcell([37.57]), dcell([40.00]), dcell([45.31]),
  dcell([$21$]), dcell([8.03]), dcell([8.90]), dcell([10.28]), dcell([11.59]), dcell([29.62]), dcell([32.67]), dcell([35.48]), dcell([38.93]), dcell([41.40]), dcell([46.80]),
  dcell([$22$]), dcell([8.64]), dcell([9.54]), dcell([10.98]), dcell([12.34]), dcell([30.81]), dcell([33.92]), dcell([36.78]), dcell([40.29]), dcell([42.80]), dcell([48.27]),
  dcell([$23$]), dcell([9.26]), dcell([10.20]), dcell([11.69]), dcell([13.09]), dcell([32.01]), dcell([35.17]), dcell([38.08]), dcell([41.64]), dcell([44.18]), dcell([49.73]),
  dcell([$24$]), dcell([9.89]), dcell([10.86]), dcell([12.40]), dcell([13.85]), dcell([33.20]), dcell([36.42]), dcell([39.36]), dcell([42.98]), dcell([45.56]), dcell([51.18]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

