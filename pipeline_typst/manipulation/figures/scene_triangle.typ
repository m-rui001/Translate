// =====================================================================
// scene_triangle —— 世界坐标系中的场景三角形（W p^{s1}, W p^{s2}, W p^{s0}）
// 原图：pipeline_typst/manipulation/figures/scene_triangle.png（322×314 px）
// 网格坐标：x=0 在 px 75，y=0 在 px 254，1 单位 ≈ 20.5 px；蓝色三角形。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 322
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 314 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")

#let OX = 75
#let OY = 254
#let SX = 20.4
#let SY = 21.2
#let M(x, y) = P(OX + SX * x, OY - SY * y)

#context canvas({
  draw.rect(P(0, 0), P(322, 314), fill: white, stroke: none)

  // 绘图区：x∈[-1.3,11.8], y∈[-1,11.6]
  let xl = 48
  let xr = 315
  let yt = 8
  let yb = 275
  for k in range(-1, 12) {
    let px = OX + SX * k
    draw.line(P(px, yt), P(px, yb), stroke: (paint: rgb("#cfcfcf"), thickness: 0.6pt))
  }
  for k in range(0, 12) {
    let py = OY - SY * k
    draw.line(P(xl, py), P(xr, py), stroke: (paint: rgb("#cfcfcf"), thickness: 0.6pt))
  }
  draw.rect(P(xl, yt), P(xr, yb), stroke: 1pt)
  // 零轴虚线
  draw.line(P(OX, yt), P(OX, yb), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(xl, OY), P(xr, OY), stroke: (paint: black, thickness: 1pt, dash: "dashed"))

  // 刻度数字
  for k in range(-1, 12) {
    draw.content(P(OX + SX * k, yb + 13), text(size: 16pt, weight: "bold")[#k], anchor: "center")
  }
  for k in range(-1, 12) {
    draw.content(P(xl - 13, OY - SY * k), text(size: 16pt, weight: "bold")[#k], anchor: "center")
  }
  draw.content(P(188, 302), text(size: 18pt, weight: "bold")[x], anchor: "center")
  draw.content(P(15, 150), text(size: 18pt, weight: "bold")[y], anchor: "center")

  // 蓝色三角形
  let p0 = (1, 5)
  let p1 = (3, 10)
  let p2 = (5, 10)
  let blue = rgb("#1f6fbf")
  draw.line(M(p0.at(0), p0.at(1)), M(p1.at(0), p1.at(1)), stroke: (paint: blue, thickness: 1.2pt))
  draw.line(M(p1.at(0), p1.at(1)), M(p2.at(0), p2.at(1)), stroke: (paint: blue, thickness: 1.2pt))
  draw.line(M(p2.at(0), p2.at(1)), M(p0.at(0), p0.at(1)), stroke: (paint: blue, thickness: 1.2pt))
  for pt in (p0, p1, p2) {
    draw.circle(M(pt.at(0), pt.at(1)), radius: 4.5 * u * 1cm, fill: blue, stroke: none)
  }

  // 顶点标注
  draw.content(M(2.0, 10.55), $attach(p, tl: W, tr: s_1) = (3, 10)$, anchor: "center")
  draw.content(M(6.35, 9.25), $attach(p, tl: W, tr: s_2) = (5, 10)$, anchor: "center")
  draw.content(M(1.55, 4.55), $attach(p, tl: W, tr: s_0) = (1, 5)$, anchor: "center")
})
