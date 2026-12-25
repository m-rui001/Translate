// ============================================================
// 图 11-3：半透明物体（蓝色棱镜）与绿色球体的光传输示意
// 相机、太阳、地面、棱镜、球体以及光线（灰实线/虚线箭头）。
// 坐标沿用原图 849×277 像素。
// ============================================================
#set page(width: 849pt, height: 277pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(80, 140, 210)
#let green = rgb(150, 195, 30)
#let orange = rgb(240, 150, 30)

// 太阳
#let sun(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r, fill: orange, stroke: 2pt + orange)
  for k in range(8) {
    let a = k * 45 * calc.pi / 180
    draw.line(P(cx + (r + 4) * calc.cos(a), cy + (r + 4) * calc.sin(a)), P(cx + (r + 13) * calc.cos(a), cy + (r + 13) * calc.sin(a)), stroke: 4pt + orange)
  }
}
// 相机图标
#let cam(cx, cy) = {
  draw.line(..(P(cx - 44, cy - 8), P(cx + 10, cy - 14), P(cx + 10, cy + 14), P(cx - 44, cy + 8)), close: true, fill: rgb(90, 90, 90), stroke: 1pt + rgb(50, 50, 50))
  draw.line(..(P(cx + 14, cy - 8), P(cx + 40, cy + 10), P(cx + 26, cy + 24)), close: true, fill: rgb(60, 60, 60), stroke: 1pt + rgb(40, 40, 40))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 277), fill: white, stroke: none)

  // 地面与斜线阴影
  draw.line(P(132, 240), P(728, 240), stroke: 2pt + black)
  for k in range(24) {
    let x = 140 + k * 25
    draw.line(P(x, 240), P(x - 10, 248), stroke: 1pt + black)
  }

  // 相机、太阳
  cam(170, 78)
  sun(486, 46, 19)

  // 蓝色棱镜（三角形）
  draw.line(..(P(330, 238), P(438, 238), P(386, 78)), close: true, fill: blue.transparentize(15%), stroke: 1.2pt + rgb(70, 110, 170))
  // 绿色球体
  draw.circle(P(614, 160), radius: 78, fill: green, stroke: 1.2pt + rgb(100, 130, 20))

  let g = rgb(120, 120, 120)
  // 相机 → 棱镜
  draw.line(P(195, 66), P(350, 150), stroke: 1.6pt + g, mark: (end: "stealth", scale: 0.6, fill: g))
  // 棱镜内部与出射 → 球体
  draw.line(P(350, 150), P(418, 158), stroke: 1.4pt + g)
  draw.line(P(418, 158), P(558, 142), stroke: 1.6pt + g, mark: (end: "stealth", scale: 0.6, fill: g))
  // 棱镜 → 太阳（虚线）
  draw.line(P(390, 128), P(474, 56), stroke: (paint: g, thickness: 1.3pt, dash: "dashed"), mark: (end: "stealth", scale: 0.55, fill: g))
  draw.line(P(418, 158), P(478, 60), stroke: (paint: g, thickness: 1.3pt, dash: "dashed"), mark: (end: "stealth", scale: 0.55, fill: g))
  // 球体 → 太阳（虚线）
  draw.line(P(568, 112), P(484, 62), stroke: (paint: g, thickness: 1.3pt, dash: "dashed"), mark: (end: "stealth", scale: 0.55, fill: g))

  draw.line(P(14, 258), P(836, 258), stroke: 4pt + rgb(0, 71, 49))
})
