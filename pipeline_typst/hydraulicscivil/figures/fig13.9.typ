// =====================================================================
// 图 13.9 —— 不同水深 H 下的 q(y) 曲线及指定流量 q=3 与 q=5 对应的跃变
// 原图：figures/fig13.9.png（1230×437）
// 左：H = 2.0 m；右：H = 2.0489 m。红色/绿色竖线标出给定单宽流量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1230
#let H = 437
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let blue = rgb("#00008b")
#let red = rgb("#e00000")
#let dgreen = rgb("#1a8a1a")
#let gridc = rgb("#9a9a9a")

// 绘制一个面板：x0 为面板左边界，h0 为总水深
#let panel(x0, h0, color, title) = {
  let X(q) = x0 + q * 500 / 6
  let Y(y) = 345 - y * 250 / 2
  // 网格与边框
  for i in range(0, 7) {
    draw.line(P(X(i), Y(0)), P(X(i), Y(2)), stroke: st(gridc, 0.5pt))
  }
  for i in range(0, 11) {
    draw.line(P(X(0), Y(i * 0.2)), P(X(6), Y(i * 0.2)), stroke: st(gridc, 0.5pt))
  }
  draw.rect(P(X(0), Y(2)), P(X(6), Y(0)), stroke: st(ink, 1.0pt))
  // 刻度
  for i in range(0, 7) {
    txt(X(i), 362, if i == 0 { "0.0" } else { str(i) + ".0" }, size: 8.5pt)
  }
  for i in range(0, 11) {
    txt(x0 - 16, Y(i * 0.2), if i == 0 { "0.0" } else { str(i * 0.2) }, size: 8.5pt, anchor: "east")
  }
  txt(x0 + 260, 380, [$q$ [m³/(s·m)]], size: 9.5pt)
  txt(x0 - 42, Y(1.0), [$y$ [m]], size: 10pt)
  txt(x0 + 290, 22, [$H = #title$], size: 11pt)
  // 曲线 q = y√(2g(h0−y))
  let pts = ()
  for i in range(0, 101) {
    let y = h0 * i / 100
    let q = y * calc.sqrt(19.62 * (h0 - y))
    pts.push(P(X(q), Y(y)))
  }
  draw.line(..pts, stroke: st(blue, 1.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左面板 H = 2.0 m ----------------
  panel(85, 2.0, red, [2.0 m])
  // 红色竖线 q=3.0、q=5.0
  draw.line(P(85 + 3.0 * 500 / 6, 345), P(85 + 3.0 * 500 / 6, 95), stroke: st(red, 1.6pt))
  draw.line(P(85 + 5.0 * 500 / 6, 345), P(85 + 5.0 * 500 / 6, 95), stroke: st(red, 1.6pt))
  // 高亮上支（q=3 以右的红色曲线段）
  let hi = ()
  for i in range(0, 101) {
    let y = 2.0 * i / 100
    let q = y * calc.sqrt(19.62 * (2.0 - y))
    if q >= 3.0 {
      hi.push(P(85 + q * 500 / 6, 345 - y * 125))
    }
  }
  draw.line(..hi, stroke: st(red, 1.8pt))
  // 双箭头指示
  arr((505, 120), (470, 175), t: 1.2pt, scale: 0.55)
  arr((525, 120), (490, 175), t: 1.2pt, scale: 0.55)

  // ---------------- 右面板 H = 2.0489 m ----------------
  panel(695, 2.0489, dgreen, [2.0489 m])
  draw.line(P(695 + 3.0 * 500 / 6, 345), P(695 + 3.0 * 500 / 6, 95), stroke: st(dgreen, 1.6pt))
  // 高亮上支（绿色曲线）
  let hi2 = ()
  for i in range(0, 101) {
    let y = 2.0489 * i / 100
    let q = y * calc.sqrt(19.62 * (2.0489 - y))
    if y >= 0.6 {
      hi2.push(P(695 + q * 500 / 6, 345 - y * 125))
    }
  }
  draw.line(..hi2, stroke: st(dgreen, 1.8pt))
})
