// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 7:* (continued): Testing the Equality of the Diagonal Elements, Given that $Sigma$ in a $N_p(mu, Sigma)$ \ Population is Diagonal]
#v(0.45cm)
#text(size: 9.2pt)[$p = 3$]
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
  dcell([$3$]), dcell([0.03171]), dcell([0.05272]), dcell([0.06214]), dcell([0.10378]),
  dcell([$4$]), dcell([0.07974]), dcell([0.11611]), dcell([0.13109]), dcell([0.19128]),
  dcell([$5$]), dcell([0.13649]), dcell([0.18373]), dcell([0.20222]), dcell([0.27252]),
  dcell([$6$]), dcell([0.19382]), dcell([0.24775]), dcell([0.26816]), dcell([0.34301]),
  dcell([$7$]), dcell([0.24796]), dcell([0.30559]), dcell([0.32688]), dcell([0.40302]),
  dcell([$8$]), dcell([0.29756]), dcell([0.35690]), dcell([0.37844]), dcell([0.45403]),
  dcell([$9$]), dcell([0.34240]), dcell([0.40217]), dcell([0.42357]), dcell([0.49760]),
  dcell([$10$]), dcell([0.38272]), dcell([0.44212]), dcell([0.46314]), dcell([0.53509]),
  dcell([$11$]), dcell([0.41895]), dcell([0.47745]), dcell([0.49798]), dcell([0.56759]),
  dcell([$12$]), dcell([0.45153]), dcell([0.50885]), dcell([0.52881]), dcell([0.59599]),
  dcell([$13$]), dcell([0.48092]), dcell([0.53687]), dcell([0.55624]), dcell([0.62098]),
  dcell([$14$]), dcell([0.50571]), dcell([0.56199]), dcell([0.58075]), dcell([0.64314]),
  dcell([$15$]), dcell([0.53164]), dcell([0.58462]), dcell([0.60278]), dcell([0.66289]),
  dcell([$16$]), dcell([0.55361]), dcell([0.60510]), dcell([0.62267]), dcell([0.68061]),
  dcell([$17$]), dcell([0.57369]), dcell([0.62370]), dcell([0.64071]), dcell([0.69658]),
  dcell([$18$]), dcell([0.59210]), dcell([0.64066]), dcell([0.65713]), dcell([0.71105]),
  dcell([$19$]), dcell([0.60903]), dcell([0.65619]), dcell([0.67214]), dcell([0.72422]),
  dcell([$20$]), dcell([0.62464]), dcell([0.67046]), dcell([0.68592]), dcell([0.73625]),
  dcell([$21$]), dcell([0.63908]), dcell([0.68361]), dcell([0.69860]), dcell([0.74729]),
  dcell([$22$]), dcell([0.65247]), dcell([0.69577]), dcell([0.71031]), dcell([0.75744]),
  dcell([$23$]), dcell([0.66492]), dcell([0.70703]), dcell([0.72115]), dcell([0.76682]),
  dcell([$24$]), dcell([0.67653]), dcell([0.71750]), dcell([0.73121]), dcell([0.77550]),
  dcell([$25$]), dcell([0.68737]), dcell([0.72726]), dcell([0.74059]), dcell([0.78357]),
  dcell([$26$]), dcell([0.69752]), dcell([0.73637]), dcell([0.74933]), dcell([0.79108]),
  dcell([$27$]), dcell([0.70704]), dcell([0.74490]), dcell([0.75751]), dcell([0.79808]),
  dcell([$28$]), dcell([0.71598]), dcell([0.75290]), dcell([0.76518]), dcell([0.80464]),
  dcell([$29$]), dcell([0.72440]), dcell([0.76041]), dcell([0.77238]), dcell([0.81078]),
  dcell([$30$]), dcell([0.73234]), dcell([0.76749]), dcell([0.77916]), dcell([0.81655]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

