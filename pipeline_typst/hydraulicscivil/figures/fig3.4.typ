// =====================================================================
// 图 3.4 —— 14 个笑脸图标（4 行：3 / 4 / 3 / 4 排列，表示分子/微元排列）
// 原图：figures/fig3.4.png（408×378）
// 每个图标：黑色圆脸、蓝色实心眼睛、下方微笑弧线。相邻行交错半个直径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 408
#let H = 378
#let k = kit(W, H, wcm: 8.0)
#let (P, u) = (k.P, k.u)

#set page(width: 8.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let blue = rgb("#1f9ed8")

// 单个笑脸：中心 (cx, cy)，半径 r
#let face(cx, cy, r: 45) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: st(ink, 3.0pt))
  // 眼睛（蓝色实心）
  for dx in (-16, 16) {
    draw.circle(P(cx + dx, cy - 14), radius: 6 * u, fill: blue, stroke: st(ink, 1.0pt))
  }
  // 微笑弧：屏幕坐标 y 向下，θ∈[22°,158°]
  let pts = ()
  for i in range(25) {
    let a = (22 + 136 * i / 24) * calc.pi / 180
    pts.push(P(cx + 27 * calc.cos(a), cy + 4 + 24 * calc.sin(a)))
  }
  draw.line(..pts, stroke: st(ink, 3.0pt))
}

// 四行圆心坐标（按原图量取）
#let rows = (
  (56,  (109, 201, 292)),
  (148, (62, 155, 247, 340)),
  (240, (109, 201, 292)),
  (332, (62, 155, 247, 340)),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (cy, xs) in rows {
    for cx in xs { face(cx, cy) }
  }
})
