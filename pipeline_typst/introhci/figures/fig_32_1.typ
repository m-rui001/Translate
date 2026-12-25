// ============================================================
// 图 32.1 —— 设计实践的嵌套圈层：Designer（内含 Reflect / Create /
// Experiment）、Design Teams、Organization、Communities of Practice
// 四个大圆在左侧相切，逐层嵌套
// 原图：figures/fig_32_1.png（1111×1123 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1111
#let H = 1123
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 14pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let ring(r, cy: 562) = {
    draw.circle(P(27 + r, cy), radius: r * u, fill: none, stroke: (paint: ink, thickness: 2pt))
  }
  // 四个相切于左侧 (27, 562) 的嵌套大圆
  ring(538)
  ring(421)
  ring(319)
  ring(232)

  // 内部三个小圆（Reflect / Create / Experiment）
  let inner(cx, cy, r, body) = {
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: ink, thickness: 2pt))
    draw.content(P(cx, cy), anchor: "center", text(size: 14pt)[#body])
  }
  inner(300, 440, 100, [创造])
  inner(128, 578, 100, [反思])
  inner(300, 680, 100, [实验])

  // 圈层标签
  let lab2(x, y, l1, l2) = {
    draw.content(P(x, y), anchor: "center", text(size: 14pt)[#l1])
    draw.content(P(x, y + 36), anchor: "center", text(size: 14pt)[#l2])
  }
  draw.content(P(408, 562), anchor: "center", text(size: 14pt)[设计者])
  lab2(590, 555, [设计], [团队])
  draw.content(P(782, 562), anchor: "center", text(size: 14pt)[组织])
  lab2(980, 555, [社群], [实践])
}, length: 1cm)
