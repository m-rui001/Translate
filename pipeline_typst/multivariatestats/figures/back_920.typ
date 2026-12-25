// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 7:* (continued): Testing the Equality of the Diagonal Elements, Given that $Sigma$ in a $N_p(mu, Sigma)$ \ Population is Diagonal]
#v(0.45cm)
#text(size: 9.2pt)[$p = 5$]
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
  dcell([$5$]), dcell([0.05774]), dcell([0.08138]), dcell([0.09103]), dcell([0.12970]),
  dcell([$6$]), dcell([0.09523]), dcell([0.12645]), dcell([0.13871]), dcell([0.18581]),
  dcell([$7$]), dcell([0.13538]), dcell([0.17235]), dcell([0.18648]), dcell([0.23915]),
  dcell([$8$]), dcell([0.17568]), dcell([0.21677]), dcell([0.23215]), dcell([0.28827]),
  dcell([$9$]), dcell([0.21473]), dcell([0.25863]), dcell([0.27481]), dcell([0.33284]),
  dcell([$10$]), dcell([0.25181]), dcell([0.29753]), dcell([0.31416]), dcell([0.37304]),
  dcell([$11$]), dcell([0.28661]), dcell([0.33340]), dcell([0.35026]), dcell([0.40926]),
  dcell([$12$]), dcell([0.31908]), dcell([0.36639]), dcell([0.38328]), dcell([0.44191]),
  dcell([$13$]), dcell([0.34925]), dcell([0.39668]), dcell([0.41350]), dcell([0.47142]),
  dcell([$14$]), dcell([0.37725]), dcell([0.42451]), dcell([0.44117]), dcell([0.49816]),
  dcell([$15$]), dcell([0.40323]), dcell([0.45010]), dcell([0.46654]), dcell([0.52246]),
  dcell([$16$]), dcell([0.42735]), dcell([0.47369]), dcell([0.48986]), dcell([0.54462]),
  dcell([$17$]), dcell([0.44976]), dcell([0.49546]), dcell([0.51134]), dcell([0.56489]),
  dcell([$18$]), dcell([0.47061]), dcell([0.51560]), dcell([0.53117]), dcell([0.58350]),
  dcell([$19$]), dcell([0.49004]), dcell([0.53426]), dcell([0.54952]), dcell([0.60062]),
  dcell([$20$]), dcell([0.50818]), dcell([0.55160]), dcell([0.56655]), dcell([0.61643]),
  dcell([$21$]), dcell([0.52513]), dcell([0.56774]), dcell([0.58237]), dcell([0.63107]),
  dcell([$22$]), dcell([0.54101]), dcell([0.58280]), dcell([0.59712]), dcell([0.64465]),
  dcell([$23$]), dcell([0.55590]), dcell([0.59688]), dcell([0.61089]), dcell([0.65728]),
  dcell([$24$]), dcell([0.56989]), dcell([0.61006]), dcell([0.62377]), dcell([0.66907]),
  dcell([$25$]), dcell([0.58305]), dcell([0.62243]), dcell([0.63584]), dcell([0.68008]),
  dcell([$26$]), dcell([0.59546]), dcell([0.63406]), dcell([0.64718]), dcell([0.69039]),
  dcell([$27$]), dcell([0.60717]), dcell([0.64501]), dcell([0.65784]), dcell([0.70007]),
  dcell([$28$]), dcell([0.61824]), dcell([0.65533]), dcell([0.66790]), dcell([0.70917]),
  dcell([$29$]), dcell([0.62872]), dcell([0.66508]), dcell([0.67738]), dcell([0.71773]),
  dcell([$30$]), dcell([0.63864]), dcell([0.67430]), dcell([0.68635]), dcell([0.72582]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

