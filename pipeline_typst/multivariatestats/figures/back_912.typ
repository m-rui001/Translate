// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 4:* (continued): F-distribution, right tail 5% points]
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
  dcell([$26$]), dcell([4.23]), dcell([3.37]), dcell([2.98]), dcell([2.74]), dcell([2.59]), dcell([2.47]), dcell([2.39]), dcell([2.32]), dcell([2.22]), dcell([2.15]), dcell([1.95]), dcell([1.69]),
  dcell([$27$]), dcell([4.21]), dcell([3.35]), dcell([2.96]), dcell([2.73]), dcell([2.57]), dcell([2.46]), dcell([2.37]), dcell([2.31]), dcell([2.20]), dcell([2.13]), dcell([1.93]), dcell([1.67]),
  dcell([$28$]), dcell([4.20]), dcell([3.34]), dcell([2.95]), dcell([2.71]), dcell([2.56]), dcell([2.45]), dcell([2.36]), dcell([2.29]), dcell([2.19]), dcell([2.12]), dcell([1.91]), dcell([1.65]),
  dcell([$29$]), dcell([4.18]), dcell([3.33]), dcell([2.93]), dcell([2.70]), dcell([2.55]), dcell([2.43]), dcell([2.35]), dcell([2.28]), dcell([2.18]), dcell([2.10]), dcell([1.90]), dcell([1.64]),
  dcell([$30$]), dcell([4.17]), dcell([3.32]), dcell([2.92]), dcell([2.69]), dcell([2.53]), dcell([2.42]), dcell([2.33]), dcell([2.27]), dcell([2.16]), dcell([2.09]), dcell([1.89]), dcell([1.62]),
  dcell([$32$]), dcell([4.15]), dcell([3.29]), dcell([2.90]), dcell([2.67]), dcell([2.51]), dcell([2.40]), dcell([2.31]), dcell([2.24]), dcell([2.14]), dcell([2.07]), dcell([1.86]), dcell([1.59]),
  dcell([$34$]), dcell([4.13]), dcell([3.28]), dcell([2.88]), dcell([2.65]), dcell([2.49]), dcell([2.38]), dcell([2.29]), dcell([2.23]), dcell([2.12]), dcell([2.05]), dcell([1.84]), dcell([1.57]),
  dcell([$36$]), dcell([4.11]), dcell([3.26]), dcell([2.87]), dcell([2.63]), dcell([2.48]), dcell([2.36]), dcell([2.28]), dcell([2.21]), dcell([2.11]), dcell([2.03]), dcell([1.82]), dcell([1.55]),
  dcell([$38$]), dcell([4.10]), dcell([3.24]), dcell([2.85]), dcell([2.62]), dcell([2.46]), dcell([2.35]), dcell([2.26]), dcell([2.19]), dcell([2.09]), dcell([2.02]), dcell([1.81]), dcell([1.53]),
  dcell([$40$]), dcell([4.08]), dcell([3.23]), dcell([2.84]), dcell([2.61]), dcell([2.45]), dcell([2.34]), dcell([2.25]), dcell([2.18]), dcell([2.08]), dcell([2.00]), dcell([1.79]), dcell([1.51]),
  dcell([$60$]), dcell([4.00]), dcell([3.15]), dcell([2.76]), dcell([2.53]), dcell([2.37]), dcell([2.25]), dcell([2.17]), dcell([2.10]), dcell([1.99]), dcell([1.92]), dcell([1.70]), dcell([1.39]),
  dcell([$120$]), dcell([3.92]), dcell([3.07]), dcell([2.68]), dcell([2.45]), dcell([2.29]), dcell([2.18]), dcell([2.09]), dcell([2.02]), dcell([1.91]), dcell([1.83]), dcell([1.61]), dcell([1.25]),
  table.hline(stroke: 0.6pt),
)
])

