// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 7:* (continued): Testing the Equality of the Diagonal Elements, Given that $Sigma$ in a $N_p(mu, Sigma)$ \ Population is Diagonal]
#v(0.45cm)
#text(size: 9.2pt)[$p = 6$]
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
  dcell([$6$]), dcell([0.06938]), dcell([0.09356]), dcell([0.10318]), dcell([0.14077]),
  dcell([$7$]), dcell([0.10338]), dcell([0.13335]), dcell([0.14494]), dcell([0.18882]),
  dcell([$8$]), dcell([0.13892]), dcell([0.17338]), dcell([0.18643]), dcell([0.23468]),
  dcell([$9$]), dcell([0.17443]), dcell([0.21223]), dcell([0.22631]), dcell([0.27744]),
  dcell([$10$]), dcell([0.20897]), dcell([0.24917]), dcell([0.26394]), dcell([0.31684]),
  dcell([$11$]), dcell([0.24203]), dcell([0.28388]), dcell([0.29909]), dcell([0.35294]),
  dcell([$12$]), dcell([0.27336]), dcell([0.31628]), dcell([0.33174]), dcell([0.38595]),
  dcell([$13$]), dcell([0.30287]), dcell([0.34641]), dcell([0.36198]), dcell([0.41614]),
  dcell([$14$]), dcell([0.33057]), dcell([0.37440]), dcell([0.38997]), dcell([0.44376]),
  dcell([$15$]), dcell([0.35653]), dcell([0.40038]), dcell([0.41587]), dcell([0.46908]),
  dcell([$16$]), dcell([0.38082]), dcell([0.42451]), dcell([0.43987]), dcell([0.49235]),
  dcell([$17$]), dcell([0.40357]), dcell([0.44694]), dcell([0.46213]), dcell([0.51377]),
  dcell([$18$]), dcell([0.42487]), dcell([0.46782]), dcell([0.48280]), dcell([0.53355]),
  dcell([$19$]), dcell([0.44484]), dcell([0.48729]), dcell([0.50204]), dcell([0.55184]),
  dcell([$20$]), dcell([0.46357]), dcell([0.50546]), dcell([0.51997]), dcell([0.56881]),
  dcell([$21$]), dcell([0.48117]), dcell([0.52245]), dcell([0.53672]), dcell([0.58458]),
  dcell([$22$]), dcell([0.49772]), dcell([0.53837]), dcell([0.55238]), dcell([0.59927]),
  dcell([$23$]), dcell([0.51330]), dcell([0.55330]), dcell([0.56706]), dcell([0.61298]),
  dcell([$24$]), dcell([0.52799]), dcell([0.56734]), dcell([0.58084]), dcell([0.62581]),
  dcell([$25$]), dcell([0.54186]), dcell([0.58054]), dcell([0.59379]), dcell([0.63784]),
  dcell([$26$]), dcell([0.55497]), dcell([0.59299]), dcell([0.60599]), dcell([0.64913]),
  dcell([$27$]), dcell([0.56738]), dcell([0.60474]), dcell([0.61750]), dcell([0.65975]),
  dcell([$28$]), dcell([0.57914]), dcell([0.61585]), dcell([0.72837]), dcell([0.66976]),
  dcell([$29$]), dcell([0.59030]), dcell([0.62637]), dcell([0.63865]), dcell([0.67920]),
  dcell([$30$]), dcell([0.60089]), dcell([0.63634]), dcell([0.64899]), dcell([0.68813]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

