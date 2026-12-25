// 图 6.4：矩阵乘积 A·B 的采样近似（按列采样 A、按行采样 B 后缩放）
#set page(width: 16cm, height: 4.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1962.0
#let PH = 564.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

// 方括号矩阵（用粗折线画 [ 和 ]）
#let bracket(x0, x1, y0, y1) = {
  draw.line(P(x0 + 14, y0), P(x0, y0), P(x0, y1), P(x0 + 14, y1), stroke: 2.2pt)
  draw.line(P(x1 - 14, y0), P(x1, y0), P(x1, y1), P(x1 - 14, y1), stroke: 2.2pt)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // A: m × n
  bracket(20, 510, 45, 520)
  draw.content(P(265, 270), anchor: "center", text(size: 18pt)[$A$])
  draw.content(P(270, 505), anchor: "center", text(size: 11pt)[$m times n$])

  // B: n × p
  bracket(550, 880, 45, 520)
  draw.content(P(715, 270), anchor: "center", text(size: 18pt)[$B$])
  draw.content(P(715, 505), anchor: "center", text(size: 11pt)[$n times p$])

  // ≈
  draw.content(P(965, 285), anchor: "center", text(size: 28pt)[$approx$])

  // Sampled scaled columns of A: m × s
  bracket(1020, 1210, 45, 520)
  draw.content(P(1115, 285), anchor: "center", text(size: 10.5pt)[
    Sampled \
    Scaled \
    columns \
    of \
    $A$
  ])
  draw.content(P(1115, 505), anchor: "center", text(size: 11pt)[$m times s$])

  // Corresponding scaled rows of B: s × p
  bracket(1260, 1610, 90, 440)
  draw.content(P(1435, 250), anchor: "center", text(size: 10.5pt)[
    Corresponding \
    scaled rows of $B$ \
    $s times p$
  ])
})
