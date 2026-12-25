// ============================================================
// 图 28-9：不透明遮挡体前球体内部的射线折射/反射路径
//（849×259 像素）。射线由 O 出发，以 d 入射，经 w、t 到达不透明
// 对象；球心 C、半径 r、单位法向与冲击参数 b。
// ============================================================
#set page(width: 849pt, height: 259pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(190, 190, 190)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 259), fill: white, stroke: none)
  // 右侧不透明体
  draw.rect(P(700, 30), P(730, 230), fill: gray, stroke: 1.6pt + black)
  draw.line(P(730, 30), P(742, 46), P(742, 216), P(730, 230), stroke: 1.4pt + black)
  draw.content(P(742, 20), anchor: "center", text(size: 12pt)[Opaque])
  // 球体
  draw.circle(P(560, 128), radius: 108, fill: white, stroke: 1.6pt + black)
  draw.content(P(560, 178), anchor: "center", text(size: 13pt, style: "italic")[$C$])
  // 光线路径
  draw.line(P(300, 128), P(410, 128), stroke: 1.6pt + black)
  draw.line(P(410, 128), P(520, 128), stroke: 1.6pt + black)
  // 内部折线到不透明体
  draw.line(P(520, 128), P(680, 100), stroke: 1.4pt + black)
  draw.line(P(680, 100), P(700, 92), stroke: 1.4pt + black)
  draw.line(P(520, 128), P(640, 150), stroke: 1.4pt + rgb(80, 100, 150))
  // 线段
  draw.line(P(300, 128), P(410, 128), stroke: 2.4pt + rgb(240, 215, 70))
  draw.line(P(300, 128), P(520, 128), stroke: 2pt + black)
  // 冲击参数/垂直标记
  draw.line(P(300, 128), P(300, 156), stroke: 1pt + black)
  draw.content(P(308, 168), anchor: "west", text(size: 12pt, style: "italic")[$l$])
  draw.line(P(520, 128), P(520, 148), stroke: 1pt + black)
  draw.content(P(528, 160), anchor: "west", text(size: 12pt, style: "italic")[$r$])
  // 点与标签
  draw.circle(P(300, 128), radius: 4, fill: black, stroke: none)
  draw.content(P(286, 118), anchor: "east", text(size: 13pt, style: "italic")[$O$])
  draw.content(P(480, 112), anchor: "center", text(size: 13pt, style: "italic")[$hat(d)$])
  draw.content(P(500, 148), anchor: "center", text(size: 12pt, style: "italic")[$w$])
  draw.content(P(600, 112), anchor: "center", text(size: 12pt, style: "italic")[$t$])
  draw.content(P(650, 164), anchor: "center", text(size: 12pt, style: "italic")[$t_i n$])
  // 法向与点
  draw.line(P(640, 100), P(666, 66), stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.content(P(670, 58), anchor: "center", text(size: 12pt, style: "italic")[$n$])
  draw.content(P(648, 104), anchor: "west", text(size: 12pt, style: "italic")[$w$])

  draw.line(P(14, 242), P(836, 242), stroke: 4pt + rgb(0, 71, 49))
})
