// =====================================================================
// 图 2.3 —— 矢量投影：b_a 与 a_b
// 原图：figures/fig2.3.png（771×298）
// 左：b 在 a 方向上的投影 b_a；右：a 在 b 方向上的投影 a_b。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 771
#let H = 298
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, ln, u) = (k.P, k.arr, k.txt, k.ln, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let dot = (1pt, 3pt)

// 弧线辅助：屏幕坐标（y 向下），角度以度计（逆时针为正）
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

  // ---------- 左图：b 投影到 a ----------
  let o1 = (22, 232)
  arr(o1, (332, 232), t: 1.6pt, scale: 1.0)          // a 轴方向
  arr(o1, (232, 25), t: 1.6pt, scale: 1.0)           // b
  draw.line(P(232, 25), P(232, 232), stroke: st(ink, 0.9pt, dash: dot))
  // 红色投影 b_a（沿 a 方向，虚线叠于轴线上）
  draw.line(P(o1.at(0), o1.at(1)), P(232, 232), stroke: st(red, 1.6pt, dash: (4pt, 3pt)))
  draw.line(P(232, 232), P(232, 232), stroke: st(red, 1.6pt))
  draw.line(P(208, 232), P(232, 232), stroke: st(red, 1.6pt),
    mark: (end: "stealth", scale: 0.85, fill: red))
  arc(22, 232, 115, 0, 47)                            // φ

  txt(92, 96, [b], size: 15pt)
  draw.line(P(72, 92), P(112, 92), stroke: st(ink, 0.9pt),
    mark: (end: "triangle", scale: 0.3, fill: ink))
  txt(88, 206, [φ], size: 16pt)
  txt(120, 258, [b], size: 15pt, fill: red)
  txt(128, 267, [a], size: 10pt, fill: red)
  draw.line(P(98, 252), P(140, 252), stroke: st(red, 0.9pt),
    mark: (end: "triangle", scale: 0.3, fill: red))
  txt(300, 258, [a], size: 15pt)
  draw.line(P(280, 254), P(320, 254), stroke: st(ink, 0.9pt),
    mark: (end: "triangle", scale: 0.3, fill: ink))

  // ---------- 右图：a 投影到 b ----------
  let o2 = (428, 234)
  arr(o2, (745, 234), t: 1.6pt, scale: 1.0)          // a
  arr(o2, (637, 25), t: 1.6pt, scale: 1.0)           // b
  draw.line(P(544, 118), P(544, 234), stroke: st(ink, 0.9pt, dash: dot))
  // 红色投影 a_b（沿 b 方向）
  draw.line(P(o2.at(0), o2.at(1)), P(544, 118), stroke: st(red, 1.6pt))
  draw.line(P(521, 141), P(544, 118), stroke: st(red, 1.6pt),
    mark: (end: "stealth", scale: 0.85, fill: red))
  arc(428, 234, 115, 0, 45)

  txt(578, 60, [b], size: 15pt)
  draw.line(P(558, 56), P(598, 56), stroke: st(ink, 0.9pt),
    mark: (end: "triangle", scale: 0.3, fill: ink))
  txt(482, 160, [a], size: 15pt, fill: red)
  txt(490, 169, [b], size: 10pt, fill: red)
  draw.line(P(460, 154), P(502, 154), stroke: st(red, 0.9pt),
    mark: (end: "triangle", scale: 0.3, fill: red))
  txt(500, 208, [φ], size: 16pt)
  txt(710, 258, [a], size: 15pt)
  draw.line(P(690, 254), P(730, 254), stroke: st(ink, 0.9pt),
    mark: (end: "triangle", scale: 0.3, fill: ink))
})
