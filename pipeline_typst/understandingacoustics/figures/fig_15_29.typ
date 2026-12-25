// 图 15.29：四个竖直管中悬浮小球偏离平衡位置时的附加力 F_excess 方向
#set page(width: 14cm, height: 5.99cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 479
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 管与下方锥斗、底座
#let tube(x0, x1) = {
  draw.rect(P(x0, 5), P(x1, 400), stroke: 1.8pt + ink)
  draw.line(P(x0, 400), P(x0 + 22, 450), stroke: 1.8pt + ink)
  draw.line(P(x1, 400), P(x1 - 22, 450), stroke: 1.8pt + ink)
  draw.line(P(x0 + 22, 450), P(x1 - 22, 450), stroke: 1.8pt + ink)
  draw.rect(P(x0 + 12, 455), P(x1 - 12, 475), stroke: 1.8pt + ink)
}
// 实心球与虚线平衡位置
#let balls(cx, cy-solid, cy-dash) = {
  draw.circle(P(cx, cy-dash), radius: 18 * u, stroke: (paint: ink, thickness: 1.6pt, dash: (6pt, 4pt)))
  draw.circle(P(cx, cy-solid), radius: 18 * u, fill: white, stroke: 3pt + ink)
}
#let excess(x, y, up: true) = {
  let y0 = y + (if up { 30 } else { -30 })
  let y1 = y + (if up { -15 } else { 45 })
  draw.line(P(x, y0), P(x, y1), stroke: 2.2pt + ink)
  let turn = if up { 1 } else { -1 }
  draw.line(P(x, y1), P(x - 7, y1 + turn * 14), stroke: 2.2pt + ink)
  draw.line(P(x, y1), P(x + 7, y1 + turn * 14), stroke: 2.2pt + ink)
  draw.content(P(x + 16, y + 4), anchor: "west", text(size: 15pt, fill: ink)[F$sub["excess"]$])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 四根管
  tube(8, 118)
  tube(300, 412)
  tube(595, 700)
  tube(895, 1005)
  // 小球：第 1、3 管实心球偏下；第 2、4 管实心球偏上
  balls(63, 288, 235)
  balls(356, 198, 245)
  balls(648, 288, 235)
  balls(950, 198, 245)
  // 附加力箭头与标注
  excess(138, 272, up: true)
  draw.content(P(170, 228), anchor: "center", text(size: 15pt, fill: ink)[Equilibrium])
  draw.line(P(118, 244), P(240, 244), stroke: (paint: ink, thickness: 1.2pt, dash: (6pt, 4pt)))
  excess(462, 240, up: false)
  excess(735, 320, up: false)
  excess(1025, 225, up: true)
})
