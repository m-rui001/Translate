// 图 4.2：马尔可夫链的稳态分布验证（图 + 转移概率行 + 平衡检验）
#set page(width: 16cm, height: 12.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1974.0
#let PH = 1547.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左上角概率与无向图 ----------
  draw.content(P(50, 50), anchor: "west", text(size: 10pt)[$p(a)=1/2, p(b)=1/4, p(c)=1/8, p(d)=1/8$])
  let A = (240, 300)
  let B = (620, 300)
  let D = (240, 640)
  let C = (620, 640)
  for (x, y) in (A, B, C, D) {
    draw.circle(P(x, y), radius: 12 * u, fill: black)
  }
  draw.line(P(..A), P(..B), stroke: 1pt)
  draw.line(P(..B), P(..C), stroke: 1pt)
  draw.line(P(..C), P(..D), stroke: 1pt)
  draw.line(P(..D), P(..A), stroke: 1pt)
  draw.line(P(..A), P(..C), stroke: 1pt)
  draw.content(P(215, 235), anchor: "center", text(size: 13pt)[$a$])
  draw.content(P(645, 235), anchor: "center", text(size: 13pt)[$b$])
  draw.content(P(645, 705), anchor: "center", text(size: 13pt)[$c$])
  draw.content(P(215, 705), anchor: "center", text(size: 13pt)[$d$])
  draw.content(P(180, 185), anchor: "center", text(size: 9pt)[$1/2$])
  draw.content(P(690, 185), anchor: "center", text(size: 9pt)[$1/4$])
  draw.content(P(690, 760), anchor: "center", text(size: 9pt)[$1/8$])
  draw.content(P(180, 760), anchor: "center", text(size: 9pt)[$1/8$])

  // ---------- 右上转移概率计算 ----------
  let trans = (
    ([$a -> b$], [$1/3 dot 1/4 dot 2/1 = 1/6$]),
    ([$a -> c$], [$1/3 dot 1/8 dot 2/1 = 1/12$]),
    ([$a -> d$], [$1/3 dot 1/8 dot 2/1 = 1/12$]),
    ([$a -> a$], [$1 - 1/6 - 1/12 - 1/12 = 2/3$]),
    ([$b -> a$], [$1/3$]),
    ([$b -> c$], [$1/3 dot 1/8 dot 4/1 = 1/6$]),
    ([$b -> b$], [$1 - 1/3 - 1/6 = 1/2$]),
    ([$c -> a$], [$1/3$]),
    ([$c -> b$], [$1/3$]),
    ([$c -> d$], [$1/3$]),
    ([$c -> c$], [$1 - 1/3 - 1/3 - 1/3 = 0$]),
    ([$d -> a$], [$1/3$]),
    ([$d -> c$], [$1/3$]),
    ([$d -> d$], [$1 - 1/3 - 1/3 = 1/3$]),
  )
  for (i, (l, r)) in trans.enumerate() {
    let y = 120 + i * 44
    draw.content(P(780, y), anchor: "west", text(size: 9.5pt, l))
    draw.content(P(920, y), anchor: "west", text(size: 9.5pt, r))
  }

  // ---------- 底部作稳态验证的等式 ----------
  draw.content(P(60, 900), anchor: "west", text(size: 10pt)[平稳概率的另一种验证])
  let eqs = (
    ([$1/2 dot 1/6$], [$=$], [$1/4 dot 1/3$], [$=$], [$1/12$]),
    ([$1/2 dot 1/12$], [$=$], [$1/8 dot 1/3$], [$=$], [$1/24$]),
    ([$1/2 dot 1/12$], [$=$], [$1/8 dot 1/3$], [$=$], [$1/24$]),
    ([$1/4 dot 1/6$], [$=$], [$1/8 dot 1/3$], [$=$], [$1/24$]),
    ([$1/8 dot 1/3$], [$=$], [$1/8 dot 1/3$], [$=$], [$1/24$]),
  )
  for (i, (a, eq1, b, eq2, c)) in eqs.enumerate() {
    let y = 1010 + i * 85
    draw.content(P(60, y), anchor: "west", text(size: 11pt, a))
    draw.content(P(190, y), anchor: "west", text(size: 11pt, eq1))
    draw.content(P(240, y), anchor: "west", text(size: 11pt, b))
    draw.content(P(390, y), anchor: "west", text(size: 11pt, eq2))
    draw.content(P(440, y), anchor: "west", text(size: 11pt, c))
  }
})
