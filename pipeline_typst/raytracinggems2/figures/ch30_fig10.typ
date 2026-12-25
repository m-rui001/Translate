// ============================================================
// 图 30-10：面积光源与不透明物体之间的光线足迹映射（849×309 像素）
// 左侧粉边平面为 Area Light（dp/du、dp/dv、Δp），中间两枚蓝色透镜，
// 右侧为 Opaque Object 平面（dp′/du、dp′/dv、Δp′）。
// ============================================================
#set page(width: 849pt, height: 309pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt, fill: rgb(200, 120, 20))
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let pink = rgb(240, 170, 170)
#let yellow = rgb(245, 215, 60)
#let lblue = rgb(170, 185, 225)
#let dblue = rgb(70, 90, 170)
#let orange = rgb(200, 120, 20)

// 竖直椭圆（透镜）
#let ellipse(pos, radius: (1, 1), fill: none, stroke: none) = {
  let (cx, cy) = pos; let (rx, ry) = radius
  let pts = ()
  for i in range(36) { let a = i * 10deg; pts.push((cx + calc.cos(a) * rx, cy + calc.sin(a) * ry)) }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 309), fill: white, stroke: none)

  // 左平面：Area Light（倾斜橙色边框）
  let a = (P(28, 78), P(150, 30), P(230, 100), P(160, 150))
  draw.line(..a, close: true, fill: rgb(250, 230, 210), stroke: 1.6pt + pink)
  draw.content(P(130, 154), anchor: "center", text(size: 13pt, fill: orange)[面光源])
  // 面内矢量箭头
  draw.line(P(96, 96), P(76, 66), stroke: 1.6pt + rgb(200, 50, 50), mark: (end: "stealth", scale: 0.5, fill: rgb(200, 50, 50)))
  draw.line(P(96, 96), P(150, 82), stroke: 1.6pt + rgb(200, 50, 50), mark: (end: "stealth", scale: 0.5, fill: rgb(200, 50, 50)))
  draw.content(P(66, 56), anchor: "east", text(size: 12pt, fill: orange, style: "italic")[$d p \/ d u$])
  draw.content(P(152, 74), anchor: "west", text(size: 12pt, fill: orange, style: "italic")[$d p \/ d v$])
  draw.content(P(58, 108), anchor: "east", text(size: 12pt, fill: orange, style: "italic")[$Δ p$])
  // 黄色射线：从光平面到物体
  for (sy, ey) in ((88, 94), (100, 112), (110, 134)) {
    draw.line(P(176, sy), P(700, ey), stroke: 2pt + yellow)
  }
  // 两枚蓝色透镜
  ellipse(P(388, 118), radius: (30, 88), fill: lblue.transparentize(20%), stroke: 1.4pt + dblue)
  ellipse(P(524, 118), radius: (30, 88), fill: lblue.transparentize(20%), stroke: 1.4pt + dblue)
  draw.content(P(524, 202), anchor: "center", text(size: 12pt, fill: orange)[光子足迹])
  // 右平面：Opaque Object
  let b = (P(650, 40), P(760, 40), P(760, 200), P(650, 200))
  draw.line(..b, close: true, fill: rgb(245, 240, 230), stroke: 1.4pt + orange)
  draw.content(P(706, 222), anchor: "center", text(size: 13pt, fill: orange)[不透明物体])
  // 右侧绿色光斑与矢量
  draw.circle(P(680, 108), radius: 16, fill: rgb(180, 210, 90).transparentize(30%), stroke: 1pt + rgb(120, 150, 40))
  draw.line(P(680, 108), P(710, 88), stroke: 1.5pt + rgb(200, 50, 50), mark: (end: "stealth", scale: 0.5, fill: rgb(200, 50, 50)))
  draw.line(P(680, 108), P(680, 160), stroke: 1.5pt + rgb(200, 50, 50), mark: (end: "stealth", scale: 0.5, fill: rgb(200, 50, 50)))
  draw.content(P(716, 78), anchor: "west", text(size: 12pt, fill: orange, style: "italic")[$d p' \/ d u$])
  draw.content(P(690, 170), anchor: "west", text(size: 12pt, fill: orange, style: "italic")[$d p' \/ d v$])
  draw.content(P(650, 128), anchor: "east", text(size: 12pt, fill: orange, style: "italic")[$Δ p'$])

  draw.line(P(14, 290), P(836, 290), stroke: 4pt + rgb(0, 71, 49))
})
