// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 2:* Student-t, right tail. Table entry: $t_(nu,alpha)$ where $integral_(t_(nu,alpha))^infinity f(t_nu) dif t = alpha$ and $f(t_nu)$ is the density of \ a Student-t distribution having $nu$ degrees of freedom]
#v(0.15cm)
#let hcell(c) = table.cell(stroke: (right: 0.35pt), inset: (x: 2pt, y: 3.4pt), c)
#let dcell(c) = table.cell(inset: (x: 2pt, y: 3.2pt), c)
#table(columns: (1.0cm, 1fr, 1fr, 1fr, 1fr, 1fr), align: (center, right, right, right, right, right), stroke: none,
  table.hline(stroke: 0.6pt),
  table.header(
    hcell([$nu$]),
    hcell([$alpha = 0.10$]),
    hcell([$alpha = 0.05$]),
    hcell([$alpha = 0.025$]),
    hcell([$alpha = 0.01$]),
    hcell([$alpha = 0.005$]),
  ),
  table.hline(stroke: 0.5pt),
  dcell([$1$]), dcell([3.078]), dcell([6.314]), dcell([12.706]), dcell([31.821]), dcell([63.657]),
  dcell([$2$]), dcell([1.886]), dcell([2.920]), dcell([4.303]), dcell([6.965]), dcell([9.925]),
  dcell([$3$]), dcell([1.638]), dcell([2.353]), dcell([3.182]), dcell([4.541]), dcell([5.841]),
  dcell([$4$]), dcell([1.533]), dcell([2.132]), dcell([2.776]), dcell([3.747]), dcell([4.604]),
  dcell([$5$]), dcell([1.476]), dcell([2.015]), dcell([2.571]), dcell([3.365]), dcell([4.032]),
  dcell([$6$]), dcell([1.440]), dcell([1.943]), dcell([2.447]), dcell([3.143]), dcell([3.707]),
  dcell([$7$]), dcell([1.415]), dcell([1.895]), dcell([2.365]), dcell([2.998]), dcell([3.499]),
  dcell([$8$]), dcell([1.397]), dcell([1.860]), dcell([2.306]), dcell([2.896]), dcell([3.355]),
  dcell([$9$]), dcell([1.383]), dcell([1.833]), dcell([2.262]), dcell([2.821]), dcell([3.250]),
  dcell([$10$]), dcell([1.372]), dcell([1.812]), dcell([2.228]), dcell([2.764]), dcell([3.169]),
  dcell([$11$]), dcell([1.363]), dcell([1.796]), dcell([2.201]), dcell([2.718]), dcell([3.106]),
  dcell([$12$]), dcell([1.356]), dcell([1.782]), dcell([2.179]), dcell([2.681]), dcell([3.055]),
  dcell([$13$]), dcell([1.350]), dcell([1.771]), dcell([2.160]), dcell([2.650]), dcell([3.012]),
  dcell([$14$]), dcell([1.345]), dcell([1.761]), dcell([2.145]), dcell([2.624]), dcell([2.977]),
  dcell([$15$]), dcell([1.341]), dcell([1.753]), dcell([2.131]), dcell([2.602]), dcell([2.947]),
  dcell([$16$]), dcell([1.337]), dcell([1.746]), dcell([2.120]), dcell([2.583]), dcell([2.921]),
  dcell([$17$]), dcell([1.333]), dcell([1.740]), dcell([2.110]), dcell([2.567]), dcell([2.898]),
  dcell([$18$]), dcell([1.330]), dcell([1.734]), dcell([2.101]), dcell([2.552]), dcell([2.878]),
  dcell([$19$]), dcell([1.328]), dcell([1.729]), dcell([2.093]), dcell([2.539]), dcell([2.861]),
  dcell([$20$]), dcell([1.325]), dcell([1.725]), dcell([2.086]), dcell([2.528]), dcell([2.845]),
  dcell([$21$]), dcell([1.323]), dcell([1.721]), dcell([2.080]), dcell([2.518]), dcell([2.831]),
  dcell([$22$]), dcell([1.321]), dcell([1.717]), dcell([2.074]), dcell([2.508]), dcell([2.819]),
  dcell([$23$]), dcell([1.319]), dcell([1.714]), dcell([2.069]), dcell([2.500]), dcell([2.807]),
  dcell([$24$]), dcell([1.318]), dcell([1.711]), dcell([2.064]), dcell([2.492]), dcell([2.797]),
  dcell([$25$]), dcell([1.316]), dcell([1.708]), dcell([2.060]), dcell([2.485]), dcell([2.787]),
  dcell([$26$]), dcell([1.315]), dcell([1.706]), dcell([2.056]), dcell([2.479]), dcell([2.779]),
  dcell([$27$]), dcell([1.314]), dcell([1.703]), dcell([2.052]), dcell([2.473]), dcell([2.771]),
  dcell([$28$]), dcell([1.313]), dcell([1.701]), dcell([2.048]), dcell([2.467]), dcell([2.763]),
  dcell([$29$]), dcell([1.311]), dcell([1.699]), dcell([2.045]), dcell([2.462]), dcell([2.756]),
  dcell([$infinity$]), dcell([1.282]), dcell([1.645]), dcell([1.960]), dcell([2.326]), dcell([2.576]),
  table.hline(stroke: 0.6pt),
)
])

