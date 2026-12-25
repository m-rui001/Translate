// ============================================================
// 图 30-13：光线束（Δx、Δd）经透镜传播到像平面（Δx′、Δd′）
// 与散景（bokeh）圆盘的形成（849×234 像素）。黄/绿光束示意。
// ============================================================
#set page(width: 849pt, height: 234pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let yellow = rgb(245, 215, 60)
#let lblue = rgb(170, 185, 225)
#let dblue = rgb(70, 90, 170)
#let dgreen = rgb(140, 190, 80)

#let ellipse(pos, radius: (1, 1), fill: none, stroke: none) = {
  let (cx, cy) = pos; let (rx, ry) = radius
  let pts = ()
  for i in range(36) { let a = i * 10deg; pts.push((cx + calc.cos(a) * rx, cy + calc.sin(a) * ry)) }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 234), fill: white, stroke: none)

  // 左侧光束入口（橙色线框与彩色标记）
  draw.line(..(P(44, 78), P(110, 56), P(134, 150), P(70, 166)), close: true, fill: rgb(250, 235, 215), stroke: 1.4pt + rgb(230, 150, 80))
  draw.line(P(52, 86), P(120, 64), stroke: 2pt + rgb(80, 170, 60))
  draw.line(P(90, 154), P(150, 150), stroke: 2pt + yellow)
  draw.content(P(36, 76), anchor: "east", text(size: 13pt, style: "italic")[$Δ x$])
  draw.content(P(56, 174), anchor: "center", text(size: 13pt, fill: dgreen, style: "italic")[$Δ d$])

  // 两条绿色/黄色光线锥
  draw.line(P(64, 70), P(216, 78), stroke: 1.8pt + rgb(80, 170, 60), mark: (end: "stealth", scale: 0.5, fill: rgb(80, 170, 60)))
  draw.line(P(118, 150), P(216, 122), stroke: 1.8pt + yellow, mark: (end: "stealth", scale: 0.5, fill: yellow))
  draw.line(P(64, 78), P(650, 118), stroke: 1.6pt + rgb(80, 170, 60))
  draw.line(P(112, 138), P(650, 136), stroke: 1.6pt + yellow)

  // 两枚蓝色透镜
  ellipse(P(242, 100), radius: (24, 78), fill: lblue.transparentize(20%), stroke: 1.4pt + dblue)
  ellipse(P(432, 100), radius: (24, 78), fill: lblue.transparentize(20%), stroke: 1.4pt + dblue)

  // 右侧像平面：椭圆光斑
  ellipse(P(628, 112), radius: (26, 48), fill: rgb(245, 240, 200).transparentize(20%), stroke: 1.6pt + yellow)
  draw.line(P(604, 96), P(656, 126), stroke: 1.4pt + rgb(80, 170, 60))
  draw.line(P(608, 134), P(650, 88), stroke: 1.4pt + rgb(80, 170, 60))
  draw.content(P(640, 56), anchor: "east", text(size: 13pt, style: "italic")[$Δ x'$])
  draw.content(P(640, 176), anchor: "east", text(size: 13pt, fill: dgreen, style: "italic")[$Δ d'$])

  // 黑色箭头指向散景圆盘
  draw.line(P(670, 112), P(728, 112), stroke: 2pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  // 散景圆盘
  draw.circle(P(778, 108), radius: 50, fill: rgb(250, 245, 215).transparentize(30%), stroke: 1.6pt + yellow)
  draw.circle(P(778, 108), radius: 38, fill: none, stroke: (paint: rgb(80, 170, 60), thickness: 1.4pt, dash: "dashed"))
  draw.circle(P(778, 108), radius: 26, fill: none, stroke: (paint: rgb(80, 170, 60), thickness: 1.4pt, dash: "dashed"))

  draw.line(P(14, 216), P(836, 216), stroke: 4pt + rgb(0, 71, 49))
})
