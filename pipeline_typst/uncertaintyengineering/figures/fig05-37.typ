// =====================================================================
// 图 5.37 —— 过程集成校准与标准校准的参考力—集成换能器信号对比
// 原图：figures/fig05-37.png（1000×629）
// 说明：黑实线+方块 = 标准校准；灰圆点 = 过程集成校准；
//       右下方表格给出两种校准值与偏差（38.05 / 37.81 kN/(mV/V)，0.63 %）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 629
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 坐标：信号 x 0~0.33 mV/V；参考力 y 0~12 kN
#let X(v) = 90 + v / 0.33 * 610
#let Y(f) = 515 - f / 12 * 493

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(90, 515), P(706, 515), stroke: st(1pt, black))
  draw.line(P(90, 515), P(90, 18), stroke: st(1pt, black))
  for (v, label) in ((0, "0"), (0.05, "0.05"), (0.1, "0.1"), (0.16, "0.16"), (0.22, "0.22"), (0.27, "0.27"), (0.33, "0.33")) {
    let px = X(v)
    draw.line(P(px, 515), P(px, 523), stroke: st(0.8pt, black))
    txt(px, 544, label, size: 11pt)
  }
  for i in range(7) {
    let f = i * 2
    let py = Y(f)
    draw.line(P(90, py), P(82, py), stroke: st(0.8pt, black))
    txt(66, py, str(f), size: 11pt)
  }
  txt(395, 608, [集成力传感器（mV/V）], size: 12.5pt, style: "italic")
  txt(26, 266, [参考力（kN）], size: 12.5pt, rot: 270deg, style: "italic")

  // ---------- 图例 ----------
  draw.line(P(100, 26), P(150, 26), stroke: st(1pt, rgb("#c0c0c0")))
  for k in range(5) {
    draw.circle(P(108 + k * 9, 26), radius: 3.2 * u, fill: rgb("#b8b8b8"), stroke: none)
  }
  txt(160, 26, [过程集成校准], size: 12pt, anchor: "west", style: "italic")
  draw.line(P(100, 56), P(150, 56), stroke: st(1.2pt, black))
  draw.rect(P(119, 50), P(131, 62), fill: black, stroke: none)
  txt(160, 56, [按标准校准], size: 12pt, anchor: "west", style: "italic")

  // ---------- 数据点 ----------
  // 标准校准（黑方块，位于直线 y≈36.67x 上）
  let std = ((0.002, 0.15), (0.055, 2.05), (0.082, 3.0), (0.11, 4.05), (0.138, 5.1),
    (0.165, 6.1), (0.22, 8.1), (0.275, 9.9), (0.327, 12.0))
  // 过程集成校准（灰圆点，带轻微离散）
  let proc = (
    (0.008, 0.2), (0.02, 0.8), (0.03, 1.15), (0.04, 1.5), (0.05, 1.9), (0.056, 1.65),
    (0.062, 2.25), (0.072, 2.65), (0.082, 3.0), (0.09, 3.3), (0.098, 3.65), (0.105, 3.8),
    (0.112, 4.35), (0.125, 4.75), (0.135, 5.0), (0.142, 5.25), (0.155, 5.7),
    (0.17, 6.2), (0.185, 6.8), (0.2, 7.4), (0.215, 7.95), (0.228, 8.35), (0.245, 8.85),
    (0.26, 9.4), (0.275, 9.8), (0.29, 10.45), (0.305, 10.9), (0.318, 11.2),
  )
  for (xv, yv) in proc {
    draw.circle(P(X(xv), Y(yv)), radius: 3.4 * u, fill: rgb("#b8b8b8"), stroke: none)
  }
  // 标准校准直线
  let a = std.at(0)
  let b = std.at(std.len() - 1)
  draw.line(P(X(a.at(0)), Y(a.at(1))), P(X(b.at(0)), Y(b.at(1))), stroke: st(1.2pt, black))
  for (xv, yv) in std {
    draw.rect(P(X(xv) - 5, Y(yv) - 6), P(X(xv) + 5, Y(yv) + 6), fill: black, stroke: none)
  }

  // ---------- 右下表格 ----------
  let tx0 = 400
  let tx1 = 972
  let ty0 = 272
  let ty1 = 458
  let rh1 = 112
  let cw = (tx1 - tx0) / 3
  draw.rect(P(tx0, ty0), P(tx1, ty1), fill: rgb("#f2f2f2"), stroke: st(0.9pt, black))
  draw.rect(P(tx0, ty0), P(tx1, ty0 + rh1), fill: white, stroke: st(0.9pt, black))
  for i in range(1, 3) {
    draw.line(P(tx0 + i * cw, ty0), P(tx0 + i * cw, ty1), stroke: st(0.9pt, black))
  }
  draw.line(P(tx0, ty0 + rh1), P(tx1, ty0 + rh1), stroke: st(0.9pt, black))
  // 表头
  txt(tx0 + cw * 0.5, ty0 + 28, [校准值], size: 12pt, style: "italic")
  txt(tx0 + cw * 0.5, ty0 + 56, [（过程], size: 12pt, style: "italic")
  txt(tx0 + cw * 0.5, ty0 + 82, [集成）], size: 12pt, style: "italic")
  txt(tx0 + cw * 1.5, ty0 + 28, [校准值], size: 12pt, style: "italic")
  txt(tx0 + cw * 1.5, ty0 + 56, [（标准化）], size: 12pt, style: "italic")
  txt(tx0 + cw * 2.5, ty0 + 28, [偏差（过程], size: 12pt, style: "italic")
  txt(tx0 + cw * 2.5, ty0 + 56, [集成/], size: 12pt, style: "italic")
  txt(tx0 + cw * 2.5, ty0 + 82, [标准化）], size: 12pt, style: "italic")
  // 数值
  txt(tx0 + cw * 0.5 - 18, ty0 + rh1 + 42, [38.05], size: 13pt)
  txt(tx0 + cw * 0.5 + 52, ty0 + rh1 + 30, [kN], size: 11pt)
  txt(tx0 + cw * 0.5 + 52, ty0 + rh1 + 58, [mV/V], size: 11pt)
  draw.line(P(tx0 + cw * 0.5 - 8, ty0 + rh1 + 44), P(tx0 + cw * 0.5 + 44, ty0 + rh1 + 44), stroke: st(0.8pt, black))
  txt(tx0 + cw * 1.5 - 18, ty0 + rh1 + 42, [37.81], size: 13pt)
  txt(tx0 + cw * 1.5 + 52, ty0 + rh1 + 30, [kN], size: 11pt)
  txt(tx0 + cw * 1.5 + 52, ty0 + rh1 + 58, [mV/V], size: 11pt)
  draw.line(P(tx0 + cw * 1.5 - 8, ty0 + rh1 + 44), P(tx0 + cw * 1.5 + 44, ty0 + rh1 + 44), stroke: st(0.8pt, black))
  txt(tx0 + cw * 2.5, ty0 + rh1 + 42, [0.63  %], size: 14pt)
})
