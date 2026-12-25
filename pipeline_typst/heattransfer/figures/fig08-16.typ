// 图 8.16 习题 8.4 的剖面（线性温度与三角形速度剖面）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.18cm, height: 4.62cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1362
#let ph = 447
#let u = 14.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.6pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ 左图：T(y) 线性 ============
  let yb = 350.0
  arrow((90, yb), (90, 40), stroke: 3.0pt)
  arrow((90, yb), (600, yb), stroke: 3.0pt)
  L(90, 25, [T], size: 15pt)
  L(615, yb, [y], size: 15pt)
  L(55, 115, $T_w$, size: 15pt)
  L(55, yb + 28, $T_infinity$, size: 15pt)
  L(75, yb + 28, [0], size: 14pt)
  // 线性下降红线：从 (90,110) 到 (515,350)
  draw.line(P(90, 110), P(515, yb), stroke: 2.4pt + rgb("#c0262d"))
  draw.line(P(515, yb), P(515, yb - 28), stroke: 1.8pt)
  L(515, yb + 28, $delta$, size: 15pt)
  draw.line(P(90, 110), P(120, 110), stroke: 2.0pt)
  // ============ 右图：u(y) 三角形 ============
  let x0 = 830.0
  arrow((x0, yb), (x0, 40), stroke: 3.0pt)
  arrow((x0, yb), (1350, yb), stroke: 3.0pt)
  L(x0 - 25, 25, [u], size: 15pt)
  L(1365, yb, [y], size: 15pt)
  L(x0 - 30, yb + 28, [0], size: 14pt)
  L(x0 - 35, 100, $u_"max"$, size: 15pt)
  // 虚线水平 u_max
  draw.line(P(x0, 95), P(968, 95), stroke: 1.8pt, dash: (16pt, 10pt))
  // 三角形红线：0 → (968, 95) → (1260, 350)
  draw.line(P(x0, yb), P(968, 95), P(1260, yb), stroke: 2.4pt + rgb("#c0262d"))
  // 峰值竖虚线到 δ/3
  draw.line(P(968, 95), P(968, yb), stroke: 1.8pt, dash: (16pt, 10pt))
  L(968, yb + 28, [$delta \/ 3$], size: 15pt)
  L(1260, yb + 28, $delta$, size: 15pt)
  draw.line(P(1260, yb), P(1260, yb - 28), stroke: 1.8pt)
})
