// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 7:* (continued): Testing the Equality of the Diagonal Elements, Given that $Sigma$ in a $N_p(mu, Sigma)$ \ Population is Diagonal]
#v(0.45cm)
#text(size: 9.2pt)[$p = 4$]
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
  dcell([$4$]), dcell([0.04504]), dcell([0.06768]), dcell([0.07726]), dcell([0.11713]),
  dcell([$5$]), dcell([0.08692]), dcell([0.11996]), dcell([0.13319]), dcell([0.18503]),
  dcell([$6$]), dcell([0.13350]), dcell([0.17421]), dcell([0.18994]), dcell([0.24915]),
  dcell([$7$]), dcell([0.18050]), dcell([0.22641]), dcell([0.24369]), dcell([0.30699]),
  dcell([$8$]), dcell([0.22568]), dcell([0.27488]), dcell([0.29305]), dcell([0.35825]),
  dcell([$9$]), dcell([0.26804]), dcell([0.31915]), dcell([0.33776]), dcell([0.40346]),
  dcell([$10$]), dcell([0.30724]), dcell([0.35929]), dcell([0.37801]), dcell([0.44332]),
  dcell([$11$]), dcell([0.34328]), dcell([0.39559]), dcell([0.41423]), dcell([0.47858]),
  dcell([$12$]), dcell([0.37632]), dcell([0.42843]), dcell([0.44684]), dcell([0.50991]),
  dcell([$13$]), dcell([0.40659]), dcell([0.45818]), dcell([0.47628]), dcell([0.53786]),
  dcell([$14$]), dcell([0.43435]), dcell([0.48519]), dcell([0.50294]), dcell([0.56292]),
  dcell([$15$]), dcell([0.45983]), dcell([0.50980]), dcell([0.52715]), dcell([0.58549]),
  dcell([$16$]), dcell([0.48328]), dcell([0.53227]), dcell([0.54921]), dcell([0.60591]),
  dcell([$17$]), dcell([0.50490]), dcell([0.55286]), dcell([0.56938]), dcell([0.62447]),
  dcell([$18$]), dcell([0.52487]), dcell([0.57178]), dcell([0.58768]), dcell([0.64139]),
  dcell([$19$]), dcell([0.54336]), dcell([0.58921]), dcell([0.60490]), dcell([0.65688]),
  dcell([$20$]), dcell([0.56052]), dcell([0.60532]), dcell([0.62061]), dcell([0.67111]),
  dcell([$21$]), dcell([0.57649]), dcell([0.62025]), dcell([0.63514]), dcell([0.68423]),
  dcell([$22$]), dcell([0.59137]), dcell([0.63411]), dcell([0.64863]), dcell([0.69635]),
  dcell([$23$]), dcell([0.60527]), dcell([0.64702]), dcell([0.66117]), dcell([0.70759]),
  dcell([$24$]), dcell([0.61828]), dcell([0.65906]), dcell([0.67286]), dcell([0.71804]),
  dcell([$25$]), dcell([0.63048]), dcell([0.67032]), dcell([0.68378]), dcell([0.72777]),
  dcell([$26$]), dcell([0.64194]), dcell([0.68088]), dcell([0.69401]), dcell([0.73686]),
  dcell([$27$]), dcell([0.65273]), dcell([0.69079]), dcell([0.70360]), dcell([0.74537]),
  dcell([$28$]), dcell([0.66289]), dcell([0.70011]), dcell([0.71262]), dcell([0.75334]),
  dcell([$29$]), dcell([0.67249]), dcell([0.70889]), dcell([0.72111]), dcell([0.76084]),
  dcell([$30$]), dcell([0.68156]), dcell([0.71715]), dcell([0.72912]), dcell([0.76790]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

