// ============================================================
// 图 28-1：(a) 世界空间中的单位方形、斑块与射线参数化；
// (b) 局部空间 C_p = 0 的余弦曲线 w(ξ)。849×366 像素。
// ============================================================
#set page(width: 849pt, height: 366pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(180, 215, 130)
#let yellow = rgb(245, 225, 140)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 366), fill: white, stroke: none)

  // ---------- (a) World space ----------
  // 绿色方形边界
  draw.line(..(P(214, 36), P(344, 70), P(360, 254), P(280, 300)), close: true, fill: rgb(250, 250, 230), stroke: 2pt + green)
  // 黄色斑块
  draw.line(..(P(248, 108), P(330, 108), P(346, 254), P(282, 286)), close: true, fill: yellow.transparentize(15%), stroke: 1pt + rgb(190, 160, 60))
  // 坐标轴
  draw.line(P(190, 250), P(280, 76), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.line(P(190, 250), P(330, 60), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.line(P(190, 250), P(120, 140), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  // 射线与基
  draw.line(P(88, 322), P(260, 188), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.line(P(260, 188), P(290, 90), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.line(P(260, 188), P(330, 150), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.line(P(260, 188), P(230, 200), stroke: 1.4pt + black)
  // 标签
  draw.content(P(78, 336), anchor: "center", text(size: 13pt, style: "italic")[$O$])
  draw.content(P(176, 236), anchor: "center", text(size: 13pt, style: "italic")[$arrow(d)$])
  draw.content(P(272, 180), anchor: "west", text(size: 13pt, style: "italic")[$p$])
  draw.content(P(300, 80), anchor: "center", text(size: 13pt, style: "italic")[$b$])
  draw.content(P(342, 140), anchor: "west", text(size: 13pt, style: "italic")[$w$])
  draw.content(P(220, 206), anchor: "east", text(size: 13pt, style: "italic")[$hat(n)$])
  draw.content(P(216, 28), anchor: "center", text(size: 11pt)[(0, 0)])
  draw.content(P(350, 62), anchor: "west", text(size: 11pt)[(1, 0)])
  draw.content(P(274, 210), anchor: "west", text(size: 11pt)[(0, 1)])
  draw.content(P(356, 262), anchor: "west", text(size: 11pt)[(1, 1)])
  draw.content(P(195, 352), anchor: "center", text(size: 13pt)[（a）世界空间])

  // 竖分隔线
  draw.line(P(420, 20), P(420, 330), stroke: 0.8pt + rgb(190, 190, 190))

  // ---------- (b) Local space ----------
  // 余弦曲线 w(ξ) = sin(ξ) 形状（从 0..pi）
  let pts = ()
  for k in range(41) {
    let t = k / 40
    let xi = 480 + t * 140
    let w = 220 - 120 * calc.sin(t * 3.14)
    pts.push((xi, -w))
  }
  draw.line(..pts, stroke: 2pt + rgb(80, 120, 170))
  // 坐标轴参照
  draw.line(P(480, 220), P(640, 220), stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.line(P(480, 220), P(480, 80), stroke: 1.2pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  // 向量
  draw.line(P(480, 220), P(540, 150), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.line(P(540, 220), P(480, 250), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  draw.line(P(540, 220), P(600, 150), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  // 标签
  draw.content(P(480, 60), anchor: "center", text(size: 13pt, style: "italic")[$w$])
  draw.content(P(644, 234), anchor: "west", text(size: 13pt, style: "italic")[$ξ$])
  draw.content(P(468, 250), anchor: "east", text(size: 13pt, style: "italic")[$b$])
  draw.content(P(548, 140), anchor: "west", text(size: 13pt, style: "italic")[$p$])
  draw.content(P(608, 142), anchor: "west", text(size: 13pt, style: "italic")[$w$])
  draw.content(P(472, 236), anchor: "east", text(size: 12pt)[(0, 1)])
  draw.content(P(646, 214), anchor: "west", text(size: 12pt)[(1, 1)])
  draw.content(P(486, 62), anchor: "east", text(size: 12pt)[(0, 0)])
  draw.content(P(486, 238), anchor: "east", text(size: 12pt)[(1, 0)])
  draw.content(P(560, 352), anchor: "center", text(size: 13pt)[（b）局部空间 $C_p = 0$])

  draw.line(P(14, 344), P(836, 344), stroke: 4pt + rgb(0, 71, 49))
})
