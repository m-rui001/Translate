// ============================================================
// 图 11-4：半透明通道（translucent pass）与不透明通道（opaque pass）
// (a) 左：光线穿过绿色球体与蓝色半透明立方体；
// (b) 右：仅 JPEG 不透明几何（小蓝棱锥）。
// 坐标沿用原图 849×238 像素。
// ============================================================
#set page(width: 849pt, height: 238pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(70, 130, 205)
#let green = rgb(155, 200, 40)
#let orange = rgb(240, 160, 40)
#let g = rgb(110, 110, 110)

#let sun(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r, fill: orange, stroke: 1.5pt + orange)
  for k in range(8) {
    let a = k * 45 * calc.pi / 180
    draw.line(P(cx + (r + 3) * calc.cos(a), cy + (r + 3) * calc.sin(a)), P(cx + (r + 10) * calc.cos(a), cy + (r + 10) * calc.sin(a)), stroke: 3pt + orange)
  }
}
#let cam(cx, cy) = {
  draw.line(..(P(cx - 24, cy), P(cx + 4, cy - 4), P(cx + 4, cy + 4)), close: true, fill: rgb(80, 80, 80), stroke: 1pt + black)
  draw.line(..(P(cx + 8, cy - 2), P(cx + 22, cy + 8), P(cx + 14, cy + 14)), close: true, fill: rgb(60, 60, 60), stroke: 1pt + black)
}
#let ground(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 2pt + black)
  for k in range(int((x1 - x0) / 16)) {
    let x = x0 + 8 + k * 16
    draw.line(P(x, y), P(x - 8, y + 7), stroke: 1pt + black)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 238), fill: white, stroke: none)

  // ---------------- (a) translucent pass ----------------
  ground(18, 402, 138)
  cam(50, 55)
  sun(360, 28, 13)
  // 绿色半透明球
  draw.circle(P(168, 90), radius: 60, fill: green.transparentize(38%), stroke: 1.2pt + rgb(110, 140, 30))
  // 小蓝棱锥
  draw.line(..(P(232, 138), P(272, 138), P(252, 108)), close: true, fill: blue, stroke: 1pt + rgb(50, 90, 150))
  // 蓝色半透明立方体
  draw.rect(P(296, 88), P(352, 138), fill: blue.transparentize(35%), stroke: 1pt + rgb(50, 90, 150))
  // 光线：相机 → 球 → 棱锥 → 立方体 → 右侧
  draw.line(P(72, 62), P(122, 78), stroke: 1.5pt + g, mark: (end: "stealth", scale: 0.55, fill: g))
  draw.line(P(215, 100), P(404, 134), stroke: 1.4pt + g, mark: (end: "stealth", scale: 0.55, fill: g))
  draw.line(P(360, 80), P(404, 105), stroke: 1.4pt + g)
  // 太阳到球体的细虚线
  draw.line(P(350, 42), P(222, 68), stroke: (paint: g, thickness: 1pt, dash: "dashed"))
  draw.content(P(22, 190), anchor: "west", text(size: 14pt, style: "italic")[（a）半透明通道中的光传输])

  // ---------------- (b) opaque pass ----------------
  ground(438, 822, 138)
  cam(468, 55)
  sun(790, 28, 13)
  draw.line(..(P(578, 138), P(622, 138), P(600, 106)), close: true, fill: blue, stroke: 1pt + rgb(50, 90, 150))
  draw.line(P(490, 62), P(548, 108), stroke: 1.5pt + g, mark: (end: "stealth", scale: 0.55, fill: g))
  draw.line(P(626, 134), P(760, 132), stroke: 1.4pt + g)
  draw.content(P(438, 190), anchor: "west", text(size: 14pt, style: "italic")[（b）不透明通道中的光传输])

  draw.line(P(14, 224), P(836, 224), stroke: 4pt + rgb(0, 71, 49))
})
