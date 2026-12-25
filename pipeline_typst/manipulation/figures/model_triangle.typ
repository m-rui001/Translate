// =====================================================================
// model_triangle —— 物体模型坐标系中的三角形顶点（o p^{m1}, o p^{m2}, o p^{m0}）
// 原图：pipeline_typst/manipulation/figures/model_triangle.png（322×314 px）
// 网格坐标：原点 (192,107) px，1 单位 = 21.4 px；红色三角形 + 坐标轴刻度。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 322
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 314 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "en")

// 数学坐标 → 像素坐标
#let OX = 192
#let OY = 107
#let S = 21.4
#let M(x, y) = P(OX + S * x, OY - S * y)

#context canvas({
  draw.rect(P(0, 0), P(322, 314), fill: white, stroke: none)

  // 网格与边框（绘图区 x∈[-6.5,5.5], y∈[-7,4.2]）
  let xl = OX - S * 6.5
  let xr = OX + S * 5.5
  let yt = OY - S * 4.2
  let yb = OY + S * 7.0
  for k in range(-6, 6) {
    let px = OX + S * k
    draw.line(P(px, yt), P(px, yb), stroke: (paint: rgb("#cfcfcf"), thickness: 0.7pt))
  }
  for k in range(-6, 5) {
    let py = OY - S * k
    draw.line(P(xl, py), P(xr, py), stroke: (paint: rgb("#cfcfcf"), thickness: 0.7pt))
  }
  draw.rect(P(xl, yt), P(xr, yb), stroke: 1pt)
  // 零轴虚线
  draw.line(P(OX, yt), P(OX, yb), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(xl, OY), P(xr, OY), stroke: (paint: black, thickness: 1pt, dash: "dashed"))

  // 刻度数字
  for k in range(-6, 6) {
    draw.content(P(OX + S * k, yb + 12), text(size: 16pt, weight: "bold")[#k], anchor: "center")
  }
  for k in range(-7, 5) {
    draw.content(P(xl - 12, OY - S * k), text(size: 16pt, weight: "bold")[#k], anchor: "center")
  }
  draw.content(P(188, 300), text(size: 18pt, weight: "bold")[x], anchor: "center")
  draw.content(P(15, 150), rotate(-90deg, reflow: true, text(size: 18pt, weight: "bold")[y]), anchor: "center")

  // 红色三角形（顶点按原图量取）
  let p0 = (0, 0)
  let p1 = (2, 0)
  let p2 = (-2, -5)
  draw.line(M(p0.at(0), p0.at(1)), M(p1.at(0), p1.at(1)), stroke: (paint: rgb("#e03030"), thickness: 1.2pt))
  draw.line(M(p1.at(0), p1.at(1)), M(p2.at(0), p2.at(1)), stroke: (paint: rgb("#e03030"), thickness: 1.2pt))
  draw.line(M(p2.at(0), p2.at(1)), M(p0.at(0), p0.at(1)), stroke: (paint: rgb("#e03030"), thickness: 1.2pt))
  for pt in (p0, p1, p2) {
    draw.circle(M(pt.at(0), pt.at(1)), radius: 4.5 * u * 1cm, fill: rgb("#e03030"), stroke: none)
  }

  // 顶点标注
  draw.content(M(-3.55, 0.55), $attach(p, tl: O, tr: m_1) = (0, 0)$, anchor: "center")
  draw.content(M(1.05, 0.55), $attach(p, tl: O, tr: m_2) = (2, 0)$, anchor: "center")
  draw.content(M(-3.55, -5.55), $attach(p, tl: O, tr: m_0) = (-2, -5)$, anchor: "center")
})
