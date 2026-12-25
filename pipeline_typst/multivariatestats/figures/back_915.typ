// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 6:* Testing independence. Let $H_0 : Sigma$ is diagonal in a $N_p(mu, Sigma)$ population and $u = lambda^(2\/n)$ \ where $n$ is the sample size and $lambda$ refers to the $lambda$-criterion. The table entries are the 5th and 1st upper \ percentage points of $w = -[m + (2p+5)\/6] ln u$ where $m = n - 1$. $H_0$ is rejected for large values \ of $w$. The last line wherein $m = infinity$ displays the asymptotic chisquare values as $w -> chi^2_(p(p-1)\/2)$]
#v(0.35cm)
#text(size: 9.2pt)[5% points]
#v(0.10cm)
#let hcell(c) = table.cell(stroke: (right: 0.35pt), inset: (x: 2pt, y: 3.4pt), c)
#let dcell(c) = table.cell(inset: (x: 2pt, y: 3.2pt), c)
#table(columns: (0.9cm, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (center, right, right, right, right, right, right, right, right), stroke: none,
  table.hline(stroke: 0.6pt),
  table.header(
    hcell([$m$]),
    hcell([$p = 3$]),
    hcell([$p = 4$]),
    hcell([$p = 5$]),
    hcell([$p = 6$]),
    hcell([$p = 7$]),
    hcell([$p = 8$]),
    hcell([$p = 9$]),
    hcell([$p = 10$]),
  ),
  table.hline(stroke: 0.5pt),
  dcell([$3$]), dcell([8.020]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]),
  dcell([$4$]), dcell([7.834]), dcell([15.22]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]),
  dcell([$5$]), dcell([7.814]), dcell([13.47]), dcell([24.01]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]),
  dcell([$6$]), dcell([7.811]), dcell([13.03]), dcell([20.44]), dcell([34.30]), dcell([]), dcell([]), dcell([]), dcell([]),
  dcell([$7$]), dcell([7.811]), dcell([12.85]), dcell([19.45]), dcell([28.75]), dcell([46.05]), dcell([]), dcell([]), dcell([]),
  dcell([$8$]), dcell([7.811]), dcell([12.76]), dcell([19.02]), dcell([27.11]), dcell([38.41]), dcell([59.25]), dcell([]), dcell([]),
  dcell([$9$]), dcell([7.812]), dcell([12.71]), dcell([18.80]), dcell([26.37]), dcell([36.03]), dcell([49.42]), dcell([73.79]), dcell([]),
  dcell([$10$]), dcell([7.812]), dcell([12.68]), dcell([18.67]), dcell([25.96]), dcell([34.91]), dcell([46.22]), dcell([61.76]), dcell([89.92]),
  dcell([$11$]), dcell([7.813]), dcell([12.66]), dcell([18.58]), dcell([25.71]), dcell([34.28]), dcell([44.67]), dcell([57.68]), dcell([75.45]),
  dcell([$12$]), dcell([7.813]), dcell([12.65]), dcell([18.52]), dcell([25.55]), dcell([33.89]), dcell([43.78]), dcell([55.65]), dcell([70.43]),
  dcell([$13$]), dcell([7.813]), dcell([12.64]), dcell([18.48]), dcell([25.44]), dcell([33.63]), dcell([43.21]), dcell([54.46]), dcell([67.87]),
  dcell([$14$]), dcell([7.813]), dcell([12.63]), dcell([18.45]), dcell([25.36]), dcell([33.44]), dcell([42.82]), dcell([53.69]), dcell([66.34]),
  dcell([$15$]), dcell([7.814]), dcell([12.62]), dcell([18.43]), dcell([25.30]), dcell([33.31]), dcell([42.55]), dcell([53.15]), dcell([65.33]),
  dcell([$16$]), dcell([7.814]), dcell([12.62]), dcell([18.41]), dcell([25.25]), dcell([33.20]), dcell([42.34]), dcell([52.77]), dcell([64.63]),
  dcell([$17$]), dcell([7.814]), dcell([12.62]), dcell([18.40]), dcell([25.21]), dcell([33.12]), dcell([42.19]), dcell([52.48]), dcell([64.12]),
  dcell([$18$]), dcell([7.814]), dcell([12.61]), dcell([18.38]), dcell([25.19]), dcell([33.06]), dcell([42.06]), dcell([52.26]), dcell([63.73]),
  dcell([$19$]), dcell([7.814]), dcell([12.61]), dcell([18.37]), dcell([25.16]), dcell([33.01]), dcell([41.97]), dcell([52.08]), dcell([63.43]),
  dcell([$20$]), dcell([7.814]), dcell([12.61]), dcell([18.37]), dcell([25.14]), dcell([32.97]), dcell([41.89]), dcell([51.94]), dcell([63.19]),
  dcell([$infinity$]), dcell([7.815]), dcell([12.59]), dcell([18.31]), dcell([25.00]), dcell([32.67]), dcell([41.34]), dcell([51.00]), dcell([61.66]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

