// 图 3.5 神经元结构示意（矢量近似）
#set page(width: 14cm, height: 5.7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1107
#let Hpx = 450
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cLine = rgb("#7a5a4a")
  let cBody = rgb("#f3d9c8")

  // 左侧树突分支
  let branches = (
    ((13, 145), (55, 170)),
    ((18, 95), (75, 150)),
    ((45, 50), (100, 130)),
    ((105, 20), (130, 105)),
    ((13, 260), (55, 240)),
    ((15, 330), (80, 275)),
    ((60, 390), (110, 305)),
    ((130, 420), (145, 330)),
  )
  for (a, b) in branches {
    seg(a.at(0), a.at(1), b.at(0), b.at(1), color: cLine, thick: 2.2pt)
  }

  // 胞体与细胞核
  oval(200, 220, 115, 110, fill: cBody, stroke-color: cLine, thick: 2.2pt)
  oval(175, 212, 38, 34, fill: rgb("#d9a88a"), stroke-color: cLine, thick: 1.6pt)
  // 树突末梢小球
  for p in ((13, 145), (18, 95), (45, 50), (105, 20), (13, 260), (15, 330), (60, 390), (130, 420)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 7, fill: cBody, stroke: (paint: cLine, thickness: 1.6pt))
  }

  // 轴突与髓鞘
  seg(315, 220, 890, 220, color: cLine, thick: 3.0pt)
  for k in range(0, 5) {
    let cx = 365 + k * 108
    oval(cx, 220, 42, 24, fill: rgb("#bcd6e8"), stroke-color: rgb("#3c6e95"), thick: 1.4pt)
  }
  // 轴突末梢分支与小体
  for (dx, dy) in ((30, -45), (55, 0), (30, 45), (70, 70)) {
    seg(890, 220, 890 + dx, 220 + dy, color: cLine, thick: 1.8pt)
    draw.circle(P(890 + dx, 220 + dy), radius: 6, fill: cBody, stroke: (paint: cLine, thickness: 1.4pt))
  }

  // 标注
  lbl(210, 395, [神经元], size: 15pt)
  lbl(475, 65, [突触], size: 14pt)
  arr(540, 80, 520, 194, color: ink, thick: 0.8pt, scale: 0.25)
  lbl(948, 350, [神经元], size: 15pt)
})
