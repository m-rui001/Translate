// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 7:* (continued): Testing the Equality of the Diagonal Elements, Given that $Sigma$ in a $N_p(mu, Sigma)$ \ Population is Diagonal]
#v(0.25cm)
#text(size: 9.2pt)[$p = 8$]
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
  dcell([$8$]), dcell([0.08947]), dcell([0.11391]), dcell([0.12334]), dcell([0.15897]),
  dcell([$9$]), dcell([0.11816]), dcell([0.14632]), dcell([0.15699]), dcell([0.19653]),
  dcell([$10$]), dcell([0.14735]), dcell([0.17850]), dcell([0.19012]), dcell([0.23256]),
  dcell([$11$]), dcell([0.17632]), dcell([0.20980]), dcell([0.22215]), dcell([0.26665]),
  dcell([$12$]), dcell([0.20460]), dcell([0.23985]), dcell([0.25274]), dcell([0.29867]),
  dcell([$13$]), dcell([0.23192]), dcell([0.26849]), dcell([0.28175]), dcell([0.32859]),
  dcell([$14$]), dcell([0.25810]), dcell([0.29563]), dcell([0.30913]), dcell([0.35650]),
  dcell([$15$]), dcell([0.28309]), dcell([0.32126]), dcell([0.33492]), dcell([0.38250]),
  dcell([$16$]), dcell([0.30686]), dcell([0.34544]), dcell([0.35916]), dcell([0.40672]),
  dcell([$17$]), dcell([0.32942]), dcell([0.36820]), dcell([0.38194]), dcell([0.42931]),
  dcell([$18$]), dcell([0.35081]), dcell([0.38965]), dcell([0.40335]), dcell([0.45038]),
  dcell([$19$]), dcell([0.37108]), dcell([0.40985]), dcell([0.42348]), dcell([0.47006]),
  dcell([$20$]), dcell([0.39028]), dcell([0.42878]), dcell([0.44241]), dcell([0.48848]),
  table.hline(stroke: 0.6pt),
)
#v(0.25cm)
#text(size: 9.2pt)[$p = 9$]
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
  dcell([$9$]), dcell([0.09813]), dcell([0.12249]), dcell([0.13178]), dcell([0.16652]),
  dcell([$10$]), dcell([0.12474]), dcell([0.15218]), dcell([0.16250]), dcell([0.20044]),
  dcell([$11$]), dcell([0.15160]), dcell([0.18155]), dcell([0.19267]), dcell([0.23304]),
  dcell([$12$]), dcell([0.17821]), dcell([0.21015]), dcell([0.22189]), dcell([0.26404]),
  dcell([$13$]), dcell([0.20421]), dcell([0.23770]), dcell([0.24990]), dcell([0.29332]),
  dcell([$14$]), dcell([0.22939]), dcell([0.26406]), dcell([0.27660]), dcell([0.32088]),
  dcell([$15$]), dcell([0.25362]), dcell([0.28917]), dcell([0.30195]), dcell([0.34676]),
  dcell([$16$]), dcell([0.27685]), dcell([0.31302]), dcell([0.32596]), dcell([0.37104]),
  dcell([$17$]), dcell([0.29904]), dcell([0.33563]), dcell([0.34865]), dcell([0.39380]),
  dcell([$18$]), dcell([0.32020]), dcell([0.35704]), dcell([0.37010]), dcell([0.41515]),
  dcell([$19$]), dcell([0.34036]), dcell([0.37731]), dcell([0.39036]), dcell([0.43619]),
  dcell([$20$]), dcell([0.35955]), dcell([0.39650]), dcell([0.40950]), dcell([0.45401]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

