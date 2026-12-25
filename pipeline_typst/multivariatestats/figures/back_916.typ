// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 6:* Testing Independence]
#v(0.35cm)
#text(size: 9.2pt)[1% points]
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
  dcell([$3$]), dcell([11.79]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]),
  dcell([$4$]), dcell([11.41]), dcell([21.18]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]),
  dcell([$5$]), dcell([11.36]), dcell([18.27]), dcell([32.16]), dcell([]), dcell([]), dcell([]), dcell([]), dcell([]),
  dcell([$6$]), dcell([11.34]), dcell([17.54]), dcell([26.50]), dcell([44.65]), dcell([]), dcell([]), dcell([]), dcell([]),
  dcell([$7$]), dcell([11.34]), dcell([17.24]), dcell([24.95]), dcell([36.09]), dcell([58.61]), dcell([]), dcell([]), dcell([]),
  dcell([$8$]), dcell([11.34]), dcell([17.10]), dcell([24.29]), dcell([33.63]), dcell([47.05]), dcell([74.01]), dcell([]), dcell([]),
  dcell([$9$]), dcell([11.34]), dcell([17.01]), dcell([23.95]), dcell([32.54]), dcell([43.59]), dcell([59.36]), dcell([90.87]), dcell([]),
  dcell([$10$]), dcell([11.34]), dcell([16.96]), dcell([23.75]), dcell([31.95]), dcell([42.00]), dcell([54.83]), dcell([73.03]), dcell([109.53]),
  dcell([$11$]), dcell([11.34]), dcell([16.93]), dcell([23.62]), dcell([31.60]), dcell([41.13]), dcell([52.70]), dcell([67.37]), dcell([88.05]),
  dcell([$12$]), dcell([11.34]), dcell([16.90]), dcell([23.53]), dcell([31.36]), dcell([40.59]), dcell([51.49]), dcell([64.64]), dcell([81.20]),
  dcell([$13$]), dcell([11.34]), dcell([16.89]), dcell([23.47]), dcell([31.20]), dcell([40.23]), dcell([50.73]), dcell([63.06]), dcell([77.83]),
  dcell([$14$]), dcell([11.34]), dcell([16.87]), dcell([23.42]), dcell([31.09]), dcell([39.97]), dcell([50.22]), dcell([62.05]), dcell([75.84]),
  dcell([$15$]), dcell([11.34]), dcell([16.86]), dcell([23.39]), dcell([31.00]), dcell([39.79]), dcell([49.85]), dcell([61.36]), dcell([74.56]),
  dcell([$16$]), dcell([11.34]), dcell([16.86]), dcell([23.36]), dcell([30.94]), dcell([39.65]), dcell([49.59]), dcell([60.86]), dcell([73.66]),
  dcell([$17$]), dcell([11.34]), dcell([16.85]), dcell([23.34]), dcell([30.88]), dcell([39.54]), dcell([49.38]), dcell([60.49]), dcell([73.01]),
  dcell([$18$]), dcell([11.34]), dcell([16.85]), dcell([23.32]), dcell([30.84]), dcell([39.46]), dcell([49.22]), dcell([60.21]), dcell([72.52]),
  dcell([$19$]), dcell([11.34]), dcell([16.84]), dcell([23.31]), dcell([30.81]), dcell([39.39]), dcell([49.09]), dcell([59.99]), dcell([72.15]),
  dcell([$20$]), dcell([11.34]), dcell([16.84]), dcell([23.30]), dcell([30.78]), dcell([39.33]), dcell([48.99]), dcell([59.81]), dcell([71.85]),
  dcell([$infinity$]), dcell([11.34]), dcell([16.81]), dcell([23.21]), dcell([30.58]), dcell([38.93]), dcell([48.28]), dcell([58.57]), dcell([69.92]),
  table.hline(stroke: 0.6pt),
)
#v(0.25cm)
#set par(leading: 0.40em, justify: false, first-line-indent: 0pt)
#text(size: 8.4pt)[*Note:* For $p = 2$, $w = 1 - r^2$ where $r$ is the sample correlation coefficient. Moreover, \ $m r^2 tilde F_(1,m)$ where $m = n - 1$ and $n$ is the sample size; also refer to Sect. 5.6 and \ Eq. (6.6.1). Thus, the case $p = 2$ is omitted from the tables as one can then readily obtain \ the requisite critical values from F or Student-t tables in light of these properties.]

])

