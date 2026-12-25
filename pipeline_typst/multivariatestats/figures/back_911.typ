// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 4:* F-distribution, right tail 5% \ points. Table entry: $b = F_(nu_1,nu_2,0.05)$ where \ $integral_b^infinity f(F_(nu_1,nu_2)) dif F_(nu_1,nu_2) = 0.05$ with $f(F_(nu_1,nu_2))$ being the density of an F-variable having $nu_1$ and $nu_2$ \ degrees of freedom]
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
  dcell([$1$]), dcell([161.4]), dcell([199.5]), dcell([215.7]), dcell([224.6]), dcell([230.2]), dcell([234.0]), dcell([236.8]), dcell([238.9]), dcell([241.9]), dcell([243.9]), dcell([249.1]), dcell([254.3]),
  dcell([$2$]), dcell([18.5]), dcell([19.0]), dcell([19.2]), dcell([19.2]), dcell([19.3]), dcell([19.3]), dcell([19.4]), dcell([19.4]), dcell([19.4]), dcell([19.4]), dcell([19.5]), dcell([19.5]),
  dcell([$3$]), dcell([10.13]), dcell([9.55]), dcell([9.28]), dcell([9.12]), dcell([9.01]), dcell([8.94]), dcell([8.89]), dcell([8.85]), dcell([8.79]), dcell([8.74]), dcell([8.64]), dcell([8.53]),
  dcell([$4$]), dcell([7.71]), dcell([6.94]), dcell([6.59]), dcell([6.39]), dcell([6.26]), dcell([6.16]), dcell([6.09]), dcell([6.04]), dcell([5.96]), dcell([5.91]), dcell([5.77]), dcell([5.63]),
  dcell([$5$]), dcell([6.61]), dcell([5.79]), dcell([5.41]), dcell([5.19]), dcell([5.05]), dcell([4.95]), dcell([4.88]), dcell([4.82]), dcell([4.74]), dcell([4.68]), dcell([4.53]), dcell([4.36]),
  dcell([$6$]), dcell([5.99]), dcell([5.14]), dcell([4.76]), dcell([4.53]), dcell([4.39]), dcell([4.28]), dcell([4.21]), dcell([4.15]), dcell([4.06]), dcell([4.00]), dcell([3.84]), dcell([3.67]),
  dcell([$7$]), dcell([5.59]), dcell([4.74]), dcell([4.35]), dcell([4.12]), dcell([3.97]), dcell([3.87]), dcell([3.79]), dcell([3.73]), dcell([3.64]), dcell([3.57]), dcell([3.41]), dcell([3.23]),
  dcell([$8$]), dcell([5.32]), dcell([4.46]), dcell([4.07]), dcell([3.84]), dcell([3.69]), dcell([3.58]), dcell([3.50]), dcell([3.44]), dcell([3.35]), dcell([3.28]), dcell([3.12]), dcell([2.93]),
  dcell([$9$]), dcell([5.12]), dcell([4.26]), dcell([3.86]), dcell([3.63]), dcell([3.48]), dcell([3.37]), dcell([3.29]), dcell([3.23]), dcell([3.14]), dcell([3.07]), dcell([2.90]), dcell([2.71]),
  dcell([$10$]), dcell([4.96]), dcell([4.10]), dcell([3.71]), dcell([3.48]), dcell([3.33]), dcell([3.22]), dcell([3.14]), dcell([3.07]), dcell([2.98]), dcell([2.91]), dcell([2.74]), dcell([2.54]),
  dcell([$11$]), dcell([4.84]), dcell([3.98]), dcell([3.59]), dcell([3.36]), dcell([3.20]), dcell([3.09]), dcell([3.01]), dcell([2.95]), dcell([2.85]), dcell([2.79]), dcell([2.61]), dcell([2.40]),
  dcell([$12$]), dcell([4.75]), dcell([3.89]), dcell([3.49]), dcell([3.26]), dcell([3.11]), dcell([3.00]), dcell([2.91]), dcell([2.85]), dcell([2.75]), dcell([2.69]), dcell([2.51]), dcell([2.30]),
  dcell([$13$]), dcell([4.67]), dcell([3.81]), dcell([3.41]), dcell([3.18]), dcell([3.03]), dcell([2.92]), dcell([2.83]), dcell([2.77]), dcell([2.67]), dcell([2.60]), dcell([2.42]), dcell([2.21]),
  dcell([$14$]), dcell([4.60]), dcell([3.74]), dcell([3.34]), dcell([3.11]), dcell([2.96]), dcell([2.85]), dcell([2.76]), dcell([2.70]), dcell([2.60]), dcell([2.53]), dcell([2.35]), dcell([2.13]),
  dcell([$15$]), dcell([4.54]), dcell([3.68]), dcell([3.29]), dcell([3.06]), dcell([2.90]), dcell([2.79]), dcell([2.71]), dcell([2.64]), dcell([2.54]), dcell([2.48]), dcell([2.29]), dcell([2.07]),
  dcell([$16$]), dcell([4.49]), dcell([3.63]), dcell([3.24]), dcell([3.01]), dcell([2.85]), dcell([2.74]), dcell([2.66]), dcell([2.59]), dcell([2.49]), dcell([2.42]), dcell([2.24]), dcell([2.01]),
  dcell([$17$]), dcell([4.45]), dcell([3.59]), dcell([3.20]), dcell([2.96]), dcell([2.81]), dcell([2.70]), dcell([2.61]), dcell([2.55]), dcell([2.45]), dcell([2.38]), dcell([2.19]), dcell([1.96]),
  dcell([$18$]), dcell([4.41]), dcell([3.55]), dcell([3.16]), dcell([2.93]), dcell([2.77]), dcell([2.66]), dcell([2.58]), dcell([2.51]), dcell([2.41]), dcell([2.34]), dcell([2.15]), dcell([1.92]),
  dcell([$19$]), dcell([4.38]), dcell([3.52]), dcell([3.13]), dcell([2.90]), dcell([2.74]), dcell([2.63]), dcell([2.54]), dcell([2.48]), dcell([2.38]), dcell([2.31]), dcell([2.11]), dcell([1.88]),
  dcell([$20$]), dcell([4.35]), dcell([3.49]), dcell([3.10]), dcell([2.87]), dcell([2.71]), dcell([2.60]), dcell([2.51]), dcell([2.45]), dcell([2.35]), dcell([2.28]), dcell([2.08]), dcell([1.84]),
  dcell([$21$]), dcell([4.32]), dcell([3.47]), dcell([3.07]), dcell([2.84]), dcell([2.68]), dcell([2.57]), dcell([2.49]), dcell([2.42]), dcell([2.32]), dcell([2.25]), dcell([2.05]), dcell([1.81]),
  dcell([$22$]), dcell([4.30]), dcell([3.44]), dcell([3.05]), dcell([2.82]), dcell([2.66]), dcell([2.55]), dcell([2.46]), dcell([2.40]), dcell([2.30]), dcell([2.23]), dcell([2.03]), dcell([1.78]),
  dcell([$23$]), dcell([4.28]), dcell([3.42]), dcell([3.03]), dcell([2.80]), dcell([2.64]), dcell([2.53]), dcell([2.44]), dcell([2.37]), dcell([2.27]), dcell([2.20]), dcell([2.01]), dcell([1.76]),
  dcell([$24$]), dcell([4.26]), dcell([3.40]), dcell([3.01]), dcell([2.78]), dcell([2.62]), dcell([2.51]), dcell([2.42]), dcell([2.36]), dcell([2.25]), dcell([2.18]), dcell([1.98]), dcell([1.73]),
  dcell([$25$]), dcell([4.24]), dcell([3.39]), dcell([2.99]), dcell([2.76]), dcell([2.60]), dcell([2.49]), dcell([2.40]), dcell([2.34]), dcell([2.24]), dcell([2.16]), dcell([1.96]), dcell([1.71]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

