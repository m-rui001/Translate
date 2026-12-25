// ============================================================
// 图 50-9：太阳/光源与阴影带采样（849×349 像素）
// 上方黄色太阳、灰色水平遮挡带、黑色箭头与曲线指示。
// ============================================================
#set page(width: 849pt, height: 349pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 349), fill: white, stroke: none)
  // 太阳
  let sx = 430
  let sy = 88
  draw.circle(P(sx, sy), radius: 52, fill: rgb(250, 200, 60), stroke: none)
  for i in range(12) {
    let a = 2 * calc.pi * i / 12
    draw.line(P(sx + 60 * calc.cos(a), sy + 60 * calc.sin(a)), P(sx + 82 * calc.cos(a), sy + 82 * calc.sin(a)),
      stroke: 4pt + rgb(250, 200, 60))
  }
  // 灰色水平带
  draw.rect(P(16, 212), P(836, 270), fill: rgb(190, 190, 190), stroke: none)
  // 黑色曲线/箭头
  draw.line(P(40, 150), P(200, 190), stroke: 2.4pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  draw.line(P(520, 140), P(360, 185), stroke: 2.4pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  draw.line(P(630, 150), P(760, 195), stroke: 2.4pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  // 底部绿色分隔线
  draw.line(P(14, 326), P(836, 326), stroke: 5pt + rgb(0, 71, 49))
})
