// 图 2.28  环形晶格（跑道形）元件布局示意
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.17cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#let W = 213
#let H = 145
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 封闭环形束流线（跑道形）
  draw.rect(P(38, 36), P(146, 106), radius: 0.16, stroke: (paint: black, thickness: 0.9pt), fill: none)
  // 上直节：四极/六极/校正元件（短横线）
  for k in range(8) {
    let x = 58 + k * 10
    draw.line(P(x, 32), P(x, 40), stroke: 0.7pt)
  }
  // 下直节
  for k in range(8) {
    let x = 58 + k * 10
    draw.line(P(x, 102), P(x, 110), stroke: 0.7pt)
  }
  // 左侧水平直线段与标签 CH
  draw.rect(P(8, 62), P(38, 78), stroke: 0.6pt, fill: none)
  draw.content(P(23, 70), anchor: "center", text(6pt)[CH])
  draw.line(P(38, 70), P(38, 70), stroke: 0.5pt)
  // 右侧斜节（偏转磁铁组）
  draw.line(P(146, 48), P(188, 30), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(146, 56), P(188, 38), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(146, 82), P(188, 104), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(146, 90), P(188, 112), stroke: (paint: black, thickness: 0.7pt))
  // 虚线元件框
  draw.line(P(160, 72), P(176, 60), P(184, 76), P(168, 90), P(160, 72),
    stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  // 标签
  draw.content(P(28, 48), anchor: "center", text(5.5pt)[LY])
  draw.content(P(58, 118), anchor: "center", text(5.5pt)[LV])
  draw.content(P(90, 118), anchor: "center", text(5.5pt)[LH])
  draw.content(P(168, 52), anchor: "center", text(5.5pt)[MA])
  draw.content(P(188, 96), anchor: "center", text(5.5pt)[SA])
  draw.content(P(174, 38), anchor: "center", text(5.5pt)[MC])
  // 位置标记菱形
  for p in ((8, 70), (30, 32), (46, 32), (150, 32), (184, 118), (192, 60)) {
    draw.line(P(p.at(0) - 2, p.at(1)), P(p.at(0), p.at(1) - 2), P(p.at(0) + 2, p.at(1)), P(p.at(0), p.at(1) + 2), P(p.at(0) - 2, p.at(1)),
      stroke: 0.5pt, fill: white)
  }
  // 顶部箭头
  draw.line(P(156, 12), P(170, 12), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.content(P(163, 20), anchor: "center", text(5pt)[$S$])
})
