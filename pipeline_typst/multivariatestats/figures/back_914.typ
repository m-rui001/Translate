// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 5:* (continued): F-distribution, right tail 1% points]
#v(0.15cm)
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
  dcell([$26$]), dcell([7.72]), dcell([5.53]), dcell([4.64]), dcell([4.14]), dcell([3.82]), dcell([3.59]), dcell([3.42]), dcell([3.29]), dcell([3.09]), dcell([2.96]), dcell([2.58]), dcell([2.13]),
  dcell([$27$]), dcell([7.68]), dcell([5.49]), dcell([4.60]), dcell([4.11]), dcell([3.78]), dcell([3.56]), dcell([3.39]), dcell([3.26]), dcell([3.06]), dcell([2.93]), dcell([2.55]), dcell([2.10]),
  dcell([$28$]), dcell([7.64]), dcell([5.45]), dcell([4.57]), dcell([4.07]), dcell([3.75]), dcell([3.53]), dcell([3.36]), dcell([3.23]), dcell([3.03]), dcell([2.90]), dcell([2.52]), dcell([2.06]),
  dcell([$29$]), dcell([7.60]), dcell([5.42]), dcell([4.54]), dcell([4.04]), dcell([3.73]), dcell([3.50]), dcell([3.33]), dcell([3.20]), dcell([3.00]), dcell([2.87]), dcell([2.49]), dcell([2.03]),
  dcell([$30$]), dcell([7.56]), dcell([5.39]), dcell([4.51]), dcell([4.02]), dcell([3.70]), dcell([3.47]), dcell([3.30]), dcell([3.17]), dcell([2.98]), dcell([2.84]), dcell([2.47]), dcell([2.01]),
  dcell([$32$]), dcell([7.50]), dcell([5.34]), dcell([4.46]), dcell([3.97]), dcell([3.65]), dcell([3.43]), dcell([3.26]), dcell([3.13]), dcell([2.93]), dcell([2.80]), dcell([2.42]), dcell([1.96]),
  dcell([$34$]), dcell([7.44]), dcell([5.29]), dcell([4.42]), dcell([3.93]), dcell([3.61]), dcell([3.39]), dcell([3.22]), dcell([3.09]), dcell([2.89]), dcell([2.76]), dcell([2.38]), dcell([1.91]),
  dcell([$36$]), dcell([7.40]), dcell([5.25]), dcell([4.38]), dcell([3.89]), dcell([3.57]), dcell([3.35]), dcell([3.18]), dcell([3.05]), dcell([2.86]), dcell([2.72]), dcell([2.35]), dcell([1.87]),
  dcell([$38$]), dcell([7.35]), dcell([5.21]), dcell([4.34]), dcell([3.86]), dcell([3.54]), dcell([3.32]), dcell([3.15]), dcell([3.02]), dcell([2.83]), dcell([2.69]), dcell([2.32]), dcell([1.84]),
  dcell([$40$]), dcell([7.31]), dcell([5.18]), dcell([4.31]), dcell([3.83]), dcell([3.51]), dcell([3.29]), dcell([3.12]), dcell([2.99]), dcell([2.80]), dcell([2.66]), dcell([2.29]), dcell([1.80]),
  dcell([$60$]), dcell([7.08]), dcell([4.98]), dcell([4.13]), dcell([3.65]), dcell([3.34]), dcell([3.12]), dcell([2.95]), dcell([2.82]), dcell([2.63]), dcell([2.50]), dcell([2.12]), dcell([1.60]),
  dcell([$120$]), dcell([6.85]), dcell([4.79]), dcell([3.95]), dcell([3.48]), dcell([3.17]), dcell([2.96]), dcell([2.79]), dcell([2.66]), dcell([2.47]), dcell([2.34]), dcell([1.95]), dcell([1.38]),
  table.hline(stroke: 0.6pt),
)
])

