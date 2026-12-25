// 图 6.5：矩阵 A 的列采样近似（采样列 × 乘子 × 采样行）
#set page(width: 16cm, height: 5.66cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1504.0
#let PH = 532.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#let bracket(x0, x1, y0, y1, stroke: 2.2pt) = {
  draw.line(P(x0 + 14, y0), P(x0, y0), P(x0, y1), P(x0 + 14, y1), stroke: stroke)
  draw.line(P(x1 - 14, y0), P(x1, y0), P(x1, y1), P(x1 - 14, y1), stroke: stroke)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // A: n × m
  bracket(20, 520, 40, 510)
  draw.content(P(270, 270), anchor: "center", text(size: 18pt)[$A$])
  draw.content(P(270, 495), anchor: "center", text(size: 11pt)[$n times m$])

  // ≈
  draw.content(P(560, 280), anchor: "center", text(size: 28pt)[$approx$])

  // Sample columns: n × s
  bracket(620, 830, 40, 510)
  draw.content(P(725, 230), anchor: "center", text(size: 11pt)[
    Sample \
    columns
  ])
  draw.content(P(725, 495), anchor: "center", text(size: 11pt)[$n times s$])

  // Multiplier: s × r
  bracket(910, 1070, 40, 230, stroke: 1.8pt)
  draw.content(P(990, 135), anchor: "center", text(size: 10.5pt)[
    Multi \
    plier
  ])
  draw.content(P(990, 280), anchor: "center", text(size: 11pt)[$s times r$])

  // Sample rows: r × m
  bracket(1120, 1490, 40, 230, stroke: 1.8pt)
  draw.content(P(1305, 135), anchor: "center", text(size: 10.5pt)[
    Sample rows \
    $r times m$
  ])
})
