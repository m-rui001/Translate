// =====================================================================
// 图 2.4 —— 矢量加法：c = a + b（平行四边形法则）
// 原图：figures/fig2.4.png（506×313）
// c 为竖直红色箭头，a、b 张成灰色平行四边形，虚线为辅助边。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 506
#let H = 313
#let k = kit(W, H, wcm: 9.5)
#let (P, arr, txt, ln, u) = (k.P, k.arr, k.txt, k.ln, k.u)

#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let grayfill = rgb("#e6e6e6")
#let dot = (1.5pt, 3.5pt)

// 屏幕坐标弧线（逆时针为正，度）
#let arc(cx, cy, r, a0, a1) = {
  let pts = ()
  let n = 24
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * calc.pi / 180
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts, stroke: st(ink, 0.9pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 灰色平行四边形 a、b 张成
  draw.line(P(47, 258), P(294, 258), P(482, 77), P(225, 77), close: true,
    fill: grayfill, stroke: none)
  // 虚线辅助边（上边与右边）
  draw.line(P(229, 77), P(483, 77), stroke: st(ink, 0.9pt, dash: dot))
  draw.line(P(294, 258), P(482, 77), stroke: st(ink, 0.9pt, dash: dot))

  // 矢量 c（竖直向上，红色）
  draw.line(P(47, 258), P(47, 38), stroke: st(red, 1.5pt),
    mark: (end: "stealth", scale: 0.8, fill: red))
  // 矢量 b
  draw.line(P(47, 258), P(225, 77), stroke: st(ink, 1.3pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))
  // 矢量 a（水平向右）
  draw.line(P(47, 258), P(294, 258), stroke: st(ink, 1.3pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))

  // 角度弧：φ（a 与 b 之间）及左侧两个带点的角弧
  arc(47, 258, 116, 0, 45.4)
  arc(47, 258, 45, 45.4, 90)
  arc(47, 258, 22, 45.4, 90)
  draw.circle(P(47 + 36 * calc.cos(67.7deg), 258 - 36 * calc.sin(67.7deg)), radius: 1.8 * u, fill: ink)
  draw.circle(P(47 + 18 * calc.cos(67.7deg), 258 - 18 * calc.sin(67.7deg)), radius: 1.8 * u, fill: ink)

  // 标注
  txt(25, 148, [c], size: 15pt, fill: red)
  draw.line(P(8, 142), P(40, 142), stroke: st(red, 0.9pt),
    mark: (end: "triangle", scale: 0.3, fill: red))
  txt(206, 46, [b], size: 15pt)
  draw.line(P(188, 40), P(224, 40), stroke: st(ink, 0.9pt),
    mark: (end: "triangle", scale: 0.3, fill: ink))
  txt(162, 278, [a], size: 15pt)
  draw.line(P(142, 270), P(182, 270), stroke: st(ink, 0.9pt),
    mark: (end: "triangle", scale: 0.3, fill: ink))
  txt(102, 218, [φ], size: 17pt)
})
