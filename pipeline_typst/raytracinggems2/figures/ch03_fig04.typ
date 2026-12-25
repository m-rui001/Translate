// ============================================================
// 图 3-4：Panini 投影几何示意
// 圆内：绿色斜边 M、橙色斜边、黄色竖边 1；标注 fov/2、Pfov/2、
// Panini Distance 及 Panini 投影角。坐标沿用原图 885×473 像素。
// ============================================================
#set page(width: 885pt, height: 473pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let yellow = rgb(230, 190, 30)
#let green = rgb(120, 175, 40)
#let orange = rgb(240, 150, 40)

// 采样圆弧（用于角度弧线）
#let arc-pts(cx, cy, r, t0, t1, steps: 24) = {
  let pts = ()
  for i in range(steps + 1) {
    let t = (t0 + (t1 - t0) * i / steps) * calc.pi / 180
    pts += (P(cx + r * calc.cos(t), cy + r * calc.sin(t)),)
  }
  pts
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(885, 473), fill: white, stroke: none)
  // 顶部英文残句
  draw.content(P(20, 34), anchor: "west", text(size: 22pt)[a wide field of view.])

  // 主圆
  let cx = 460
  let cy = 258
  let r = 161
  draw.circle(P(cx, cy), radius: r, stroke: 2.4pt + black, fill: none)

  // 三个关键点：顶部 T、左上 L、底部 B
  let T = (461, 97)
  let L = (340, 140)
  let B = (461, 379)
  // 黄色竖边（顶部到底部）
  draw.line(P(T.at(0), T.at(1)), P(B.at(0), B.at(1)), stroke: 2pt + yellow)
  // 绿色斜边（L 到圆心）
  draw.line(P(L.at(0), L.at(1)), P(cx, cy), stroke: 2pt + green)
  // 橙色斜边（L 到底部 B）
  draw.line(P(L.at(0), L.at(1)), P(B.at(0), B.at(1)), stroke: 2pt + orange)

  // 角度弧（绿色：绿线与竖边之间；橙色：橙线与竖边之间）
  draw.line(..arc-pts(cx, cy, 68, 252, 292), stroke: 1.2pt + green)
  draw.line(..arc-pts(cx, cy, 110, 265, 292), stroke: 1.2pt + orange)

  // 标注文字
  draw.content(P(480, 150), anchor: "west", text(size: 14pt)[1])
  draw.content(P(428, 205), anchor: "center", text(size: 14pt)[fov / 2])
  draw.content(P(376, 218), anchor: "center", text(size: 14pt)[M])
  draw.content(P(404, 312), anchor: "center", text(size: 14pt)[Pfov / 2])

  // 右侧花括号（Panini Distance）
  draw.line(
    ..(P(474, 255), P(481, 255), P(481, 317), P(486, 317), P(481, 317), P(481, 379), P(474, 379)),
    stroke: 1.4pt + black,
  )
  draw.content(P(494, 318), anchor: "west", text(size: 13pt)[Panini 距离])

  // 底部绿色分隔线
  draw.line(P(14, 456), P(856, 456), stroke: 4pt + rgb(0, 71, 49))
})
