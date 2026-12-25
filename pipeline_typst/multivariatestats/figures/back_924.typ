// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 7:* (continued): Testing the Equality of the Diagonal Elements, Given that $Sigma$ in a $N_p(mu, Sigma)$ \ Population is Diagonal]
#v(0.25cm)
#text(size: 9.2pt)[$p = 10$]
#v(0.05cm)
#let hcell(c) = table.cell(stroke: (right: 0.35pt), inset: (x: 2pt, y: 3.4pt), c)
#let dcell(c) = table.cell(inset: (x: 2pt, y: 3.2pt), c)
#table(columns: (0.8cm, 1fr, 1fr, 1fr, 1fr), align: (center, right, right, right, right), stroke: none,
  table.hline(stroke: 0.6pt),
  table.header(
    hcell([$m$]),
    hcell([$F(w) = 0.01$]),
    hcell([$F(w) = 0.02$]),
    hcell([$F(w) = 0.025$]),
    hcell([$F(w) = 0.05$]),
  ),
  table.hline(stroke: 0.5pt),
  dcell([$10$]), dcell([0.10602]), dcell([0.13021]), dcell([0.13936]), dcell([0.17326]),
  dcell([$11$]), dcell([0.13083]), dcell([0.15762]), dcell([0.16763]), dcell([0.20420]),
  dcell([$12$]), dcell([0.15574]), dcell([0.18467]), dcell([0.19536]), dcell([0.23399]),
  dcell([$13$]), dcell([0.18036]), dcell([0.21101]), dcell([0.22224]), dcell([0.26243]),
  dcell([$14$]), dcell([0.20445]), dcell([0.23646]), dcell([0.24810]), dcell([0.28943]),
  dcell([$15$]), dcell([0.22782]), dcell([0.26090]), dcell([0.27285]), dcell([0.31498]),
  dcell([$16$]), dcell([0.25039]), dcell([0.28428]), dcell([0.29645]), dcell([0.33910]),
  dcell([$17$]), dcell([0.27209]), dcell([0.30658]), dcell([0.31890]), dcell([0.36184]),
  dcell([$18$]), dcell([0.29291]), dcell([0.32781]), dcell([0.34022]), dcell([0.38329]),
  dcell([$19$]), dcell([0.31284]), dcell([0.34800]), dcell([0.36047]), dcell([0.40351]),
  dcell([$20$]), dcell([0.33189]), dcell([0.36721]), dcell([0.37968]), dcell([0.42259]),
  table.hline(stroke: 0.6pt),
)
#v(0.30cm)
#set par(leading: 0.40em, justify: false, first-line-indent: 0pt)
#text(size: 8.4pt)[*Note:* For large sample size $n$, we may utilize the approximation $-2 ln lambda tilde chi^2_(p-1)$ for the \ null distribution of $lambda$, where $lambda = u^(n\/2)$ is the lambda criterion, $n$ is the sample size and \ $chi^2_(p-1)$ denotes a central chisquare random variable having $p - 1$ degrees of freedom. The \ null hypothesis will be rejected for large values of $-2 ln lambda$ since it is rejected for small \ values of the test statistics $lambda$ or $u$.]

])

