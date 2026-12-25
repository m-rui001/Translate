// 图 10.19 号筒微分控制体：变截面 A(x)、A(x+dx) 与质点速度 u(x)、u(x+dx)
#set page(width: 12.2cm, height: 7.70cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 342
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 空心块箭头（向右）
#let blockarrow(x0, x1, y, hh) = {
  let h2 = hh / 2
  let xb = x1 - 22
  draw.line(..(P(x0, y - h2), P(xb, y - h2), P(xb, y - hh), P(x1, y), P(xb, y + hh), P(xb, y + h2), P(x0, y + h2)), close: true, fill: white, stroke: 1.4pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 上下喇叭形壁面（平滑曲线）
  let top = ((8, 92), (120, 86), (250, 72), (380, 52), (536, 20))
  let bot = ((8, 232), (120, 238), (250, 252), (380, 272), (536, 318))
  draw.line(..top.map(((x, y)) => P(x, y)), stroke: 1.6pt + ink, smooth: true)
  draw.line(..bot.map(((x, y)) => P(x, y)), stroke: 1.6pt + ink, smooth: true)
  // 两个截面的竖直虚线
  draw.line(P(150, 86), P(150, 290), stroke: 1.1pt + ink, dash: "dashed")
  draw.line(P(305, 75), P(305, 285), stroke: 1.1pt + ink, dash: "dashed")
  // A(x) 与 A(x+dx) 指示箭头
  draw.line(P(150, 5), P(150, 80), stroke: 1.1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.line(P(305, 5), P(305, 70), stroke: 1.1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.content(P(135, 22), anchor: "center", text(size: 11pt, style: "italic")[$A(x)$])
  draw.content(P(340, 22), anchor: "center", text(size: 11pt, style: "italic")[$A(x + d x)$])
  // 块状速度箭头
  blockarrow(90, 198, 168, 36)
  blockarrow(242, 352, 168, 36)
  draw.content(P(72, 170), anchor: "east", text(size: 11pt, style: "italic")[$u(x)$])
  draw.content(P(362, 170), anchor: "west", text(size: 11pt, style: "italic")[$u(x + d x)$])
  // 下方坐标位置标注
  draw.content(P(150, 328), anchor: "center", text(size: 11pt, style: "italic")[x])
  draw.content(P(310, 328), anchor: "center", text(size: 11pt, style: "italic")[$x + d x$])
})
