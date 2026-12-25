// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 7:* Testing the equality of the diagonal elements, given that $Sigma$ in a $N_p(mu, Sigma)$ population \ is diagonal. Let $v = lambda^(2\/n)$ where $lambda$ is the likelihood ratio test statistic and $n$ is the sample size. \ Letting $f(v)$ denote the density of $v$, the table entries $w$ are the critical values of $v$ such that \ $F(w) = integral_0^w f(v) dif v = 0.01, 0.02, 0.025, 0.05$, for various values of $p$ and $m = n - 1$]
#v(0.25cm)
#text(size: 9.2pt)[$p = 2$]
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
  dcell([$2$]), dcell([0.01990]), dcell([0.03960]), dcell([0.04937]), dcell([0.09750]),
  dcell([$3$]), dcell([0.08083]), dcell([0.12702]), dcell([0.14675]), dcell([0.22852]),
  dcell([$4$]), dcell([0.15874]), dcell([0.22173]), dcell([0.24664]), dcell([0.34163]),
  dcell([$5$]), dcell([0.23520]), dcell([0.30632]), dcell([0.33318]), dcell([0.43074]),
  dcell([$6$]), dcell([0.30387]), dcell([0.37792]), dcell([0.40505]), dcell([0.50053]),
  dcell([$7$]), dcell([0.36370]), dcell([0.43784]), dcell([0.46442]), dcell([0.55593]),
  dcell([$8$]), dcell([0.41540]), dcell([0.48812]), dcell([0.51378]), dcell([0.60071]),
  dcell([$9$]), dcell([0.46009]), dcell([0.53064]), dcell([0.55524]), dcell([0.63751]),
  dcell([$10$]), dcell([0.49889]), dcell([0.56694]), dcell([0.59043]), dcell([0.66824]),
  dcell([$11$]), dcell([0.53279]), dcell([0.59822]), dcell([0.62062]), dcell([0.69425]),
  dcell([$12$]), dcell([0.56258]), dcell([0.62540]), dcell([0.64677]), dcell([0.71654]),
  dcell([$13$]), dcell([0.58893]), dcell([0.64921]), dcell([0.66961]), dcell([0.73583]),
  dcell([$14$]), dcell([0.61238]), dcell([0.67024]), dcell([0.68972]), dcell([0.75268]),
  dcell([$15$]), dcell([0.63336]), dcell([0.68893]), dcell([0.70756]), dcell([0.76753]),
  dcell([$16$]), dcell([0.65224]), dcell([0.70564]), dcell([0.72349]), dcell([0.78072]),
  dcell([$17$]), dcell([0.66930]), dcell([0.72067]), dcell([0.73778]), dcell([0.79249]),
  dcell([$18$]), dcell([0.68479]), dcell([0.73425]), dcell([0.75069]), dcell([0.80307]),
  dcell([$19$]), dcell([0.69891]), dcell([0.74659]), dcell([0.76239]), dcell([0.81263]),
  dcell([$20$]), dcell([0.71185]), dcell([0.75784]), dcell([0.77305]), dcell([0.82131]),
  dcell([$21$]), dcell([0.72372]), dcell([0.76815]), dcell([0.78280]), dcell([0.82923]),
  dcell([$22$]), dcell([0.73467]), dcell([0.77761]), dcell([0.79176]), dcell([0.83647]),
  dcell([$23$]), dcell([0.74479]), dcell([0.78634]), dcell([0.80000]), dcell([0.84313]),
  dcell([$24$]), dcell([0.75417]), dcell([0.79442]), dcell([0.80763]), dcell([0.84927]),
  dcell([$25$]), dcell([0.76290]), dcell([0.80190]), dcell([0.81469]), dcell([0.85494]),
  dcell([$26$]), dcell([0.77103]), dcell([0.80887]), dcell([0.82126]), dcell([0.86021]),
  dcell([$27$]), dcell([0.77862]), dcell([0.81536]), dcell([0.82738]), dcell([0.86511]),
  dcell([$28$]), dcell([0.78753]), dcell([0.82143]), dcell([0.83310]), dcell([0.86967]),
  dcell([$29$]), dcell([0.79240]), dcell([0.82712]), dcell([0.83845]), dcell([0.87394]),
  dcell([$30$]), dcell([0.79867]), dcell([0.83245]), dcell([0.84347]), dcell([0.87794]),
  table.hline(stroke: 0.6pt),
)
#align(right)[#text(size: 8.4pt)[(continued)]]
])

