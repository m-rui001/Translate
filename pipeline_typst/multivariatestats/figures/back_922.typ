// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 7:* (continued): Testing the Equality of the Diagonal Elements, Given that $Sigma$ in a $N_p(mu, Sigma)$ \ Population is Diagonal]
#v(0.45cm)
#text(size: 9.2pt)[$p = 7$]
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
  dcell([$7$]), dcell([0.07993]), dcell([0.10433]), dcell([0.11387]), dcell([0.15046]),
  dcell([$8$]), dcell([0.11104]), dcell([0.14004]), dcell([0.15112]), dcell([0.19258]),
  dcell([$9$]), dcell([0.14306]), dcell([0.17567]), dcell([0.18792]), dcell([0.23290]),
  dcell([$10$]), dcell([0.17492]), dcell([0.21029]), dcell([0.22340]), dcell([0.27081]),
  dcell([$11$]), dcell([0.20598]), dcell([0.24341]), dcell([0.25712]), dcell([0.30613]),
  dcell([$12$]), dcell([0.23587]), dcell([0.27478]), dcell([0.28890]), dcell([0.33886]),
  dcell([$13$]), dcell([0.26439]), dcell([0.30431]), dcell([0.31868]), dcell([0.36912]),
  dcell([$14$]), dcell([0.29144]), dcell([0.33202]), dcell([0.34653]), dcell([0.39708]),
  dcell([$15$]), dcell([0.31703]), dcell([0.35797]), dcell([0.37253]), dcell([0.42293]),
  dcell([$16$]), dcell([0.34117]), dcell([0.38226]), dcell([0.39680]), dcell([0.44685]),
  dcell([$17$]), dcell([0.36394]), dcell([0.40499]), dcell([0.41946]), dcell([0.46901]),
  dcell([$18$]), dcell([0.38539]), dcell([0.42628]), dcell([0.44063]), dcell([0.48957]),
  dcell([$19$]), dcell([0.40562]), dcell([0.44623]), dcell([0.46043]), dcell([0.50870]),
  dcell([$20$]), dcell([0.42468]), dcell([0.46495]), dcell([0.47898]), dcell([0.52651]),
  dcell([$21$]), dcell([0.44267]), dcell([0.48252]), dcell([0.49637]), dcell([0.54313]),
  dcell([$22$]), dcell([0.45966]), dcell([0.49905]), dcell([0.51270]), dcell([0.55867]),
  dcell([$23$]), dcell([0.47572]), dcell([0.51461]), dcell([0.52805]), dcell([0.57323]),
  dcell([$24$]), dcell([0.49091]), dcell([0.52928]), dcell([0.54251]), dcell([0.58688]),
  dcell([$25$]), dcell([0.50529]), dcell([0.54312]), dcell([0.55615]), dcell([0.59972]),
  dcell([$26$]), dcell([0.51892]), dcell([0.55621]), dcell([0.56902]), dcell([0.61180]),
  dcell([$27$]), dcell([0.53186]), dcell([0.56860]), dcell([0.58120]), dcell([0.62319]),
  dcell([$28$]), dcell([0.54415]), dcell([0.58033]), dcell([0.59272]), dcell([0.63394]),
  dcell([$29$]), dcell([0.55584]), dcell([0.59147]), dcell([0.60365]), dcell([0.64412]),
  dcell([$30$]), dcell([0.56697]), dcell([0.60204]), dcell([0.61402]), dcell([0.65375]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

