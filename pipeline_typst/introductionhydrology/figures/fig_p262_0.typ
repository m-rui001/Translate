// =====================================================================
// 图 p262_0 —— 定积分的面积意义：矩形面积与三角形面积
// 原图：figures/fig_p262_0.png（556 × 257 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let H = 257 / 556 * W
#let u = W / 556
#let P(x, y) = (x * u, -y * u)

#let axes(cx, cy, s) = {
  draw.line(P(cx - 2.8 * s, cy), P(cx + 2.9 * s, cy), stroke: 0.65pt,
    mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(cx, cy + 2.7 * s), P(cx, cy - 2.9 * s), stroke: 0.65pt,
    mark: (end: "stealth", fill: black, scale: 0.55))
  for k in (-2, -1, 1, 2) {
    draw.line(P(cx + k * s, cy - 3), P(cx + k * s, cy + 3), stroke: 0.5pt)
    draw.content(P(cx + k * s, cy + 10), text(size: 5.8pt)[#k], anchor: "center")
    draw.line(P(cx - 3, cy - k * s), P(cx + 3, cy - k * s), stroke: 0.5pt)
    draw.content(P(cx - 8, cy - k * s), text(size: 5.8pt)[#k], anchor: "center")
  }
  draw.content(P(cx - 7, cy + 9), text(size: 5.8pt)[0], anchor: "center")
}

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(556, 257), fill: white, stroke: none)
  let s = 31
  let shade = rgb("#e6e6e6")

  // ---- 左图：y = 1.5，区间 [1, 2] 的矩形 ----
  let cx = 135
  let cy = 142
  axes(cx, cy, s)
  // 直线 y = 1.5
  draw.line(P(cx - 2.7 * s, cy - 1.5 * s), P(cx + 2.75 * s, cy - 1.5 * s), stroke: 0.75pt)
  // 阴影矩形 x∈[1,2]，y∈[0,1.5]
  draw.rect(P(cx + 1 * s, cy), P(cx + 2 * s, cy - 1.5 * s), fill: shade, stroke: 0.65pt)
  draw.content(P(cx + 0.35 * s, cy - 1.68 * s), text(size: 7pt)[#emph[y] = 1,5], anchor: "center")
  draw.content(P(cx + 1.5 * s, cy + 0.62 * s), text(size: 7pt)[#emph[A] = #emph[a]#emph[h]], anchor: "center")
  draw.content(P(cx + 1.5 * s, cy + 1.15 * s), text(size: 7pt)[= 1 · 1,5], anchor: "center")
  draw.content(P(cx + 1.5 * s, cy + 1.68 * s), text(size: 7pt)[= 1,5], anchor: "center")

  // ---- 右图：y = 2x − 1，区间 [0, 1] 的三角形 ----
  let cx2 = 392
  axes(cx2, cy, s)
  // 直线 y = 2x − 1
  draw.line(P(cx2 - 1.55 * s, cy - (2 * -1.55 - 1) * s), P(cx2 + 1.95 * s, cy - (2 * 1.95 - 1) * s), stroke: 0.75pt)
  // 阴影三角形：顶点 (0,0),(1,0),(1,1)
  draw.line(P(cx2, cy), P(cx2 + 1 * s, cy), P(cx2 + 1 * s, cy - 1 * s), close: true, fill: shade, stroke: 0.65pt)
  draw.content(P(cx2 + 0.05 * s, cy - 1.65 * s), text(size: 7pt)[#emph[y] = 2#emph[x] − 1], anchor: "center")
  draw.content(P(cx2 + 1.75 * s, cy + 0.35 * s), [$A = frac(a h, 2)$], anchor: "center")
  draw.content(P(cx2 + 1.75 * s, cy + 0.95 * s), [$= frac((0,5 dot 1), 2)$], anchor: "center")
  draw.content(P(cx2 + 1.75 * s, cy + 1.55 * s), [$= 0,25$], anchor: "center")
})
