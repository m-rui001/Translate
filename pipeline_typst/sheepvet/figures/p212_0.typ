// =====================================================================
// p212_0 —— 出生体重与羔羊存活率关系（单羔/双羔/三羔）
// 原图：p212_0.jpg（793×567）
// 内容：横轴 Birthweight (kg) 0–8，纵轴 Lamb survival (%) 0–100；
//       三条曲线：单羔（蓝三角）、双羔（红圆点）、三羔（灰方块）。
// 说明：数据点按原图标记得像素坐标绘出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 793
#let H = 567
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let c-blue = rgb("#3f8fd0")
#let c-red = rgb("#d02020")
#let c-gray = rgb("#999999")

// 像素换算：x 轴 0 → 110，每 1kg 70px；y 轴 0 → 398，每 1% 3.55px
#let X(v) = 110 + v * 70
#let Y(v) = 398 - v * 3.55

// 各系列数据（出生体重 kg, 存活率 %）
#let single = ((2.1, 9), (2.4, 27.6), (2.6, 40), (2.9, 56), (3.1, 65), (3.6, 79), (4.5, 91), (5.1, 93), (6.0, 89), (6.4, 84), (7.4, 69), (7.9, 57))
#let twin = ((1.6, 0.5), (1.8, 11.5), (1.95, 25), (2.1, 39), (2.3, 48), (2.6, 60), (2.8, 65), (3.1, 73.5), (3.5, 81), (4.1, 87), (4.6, 89), (5.0, 89), (5.8, 85), (6.4, 80.5), (6.8, 78))
#let triplet = ((1.4, 0), (2.5, 36), (2.9, 47), (3.9, 54), (4.5, 59), (5.0, 61), (5.6, 63), (6.4, 61), (7.0, 57))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(110, 398), P(700, 398), stroke: st(rgb("#999999"), 0.8pt))
  draw.line(P(110, 398), P(110, 35), stroke: st(rgb("#999999"), 0.8pt))
  for i in range(0, 5) {
    let v = i * 2
    let x = X(v)
    draw.line(P(x, 398), P(x, 406), stroke: st(rgb("#999999"), 0.8pt))
    txt(x, 424, str(v), size: 8pt)
  }
  for i in range(0, 6) {
    let v = i * 20
    let y = Y(v)
    draw.line(P(103, y), P(110, y), stroke: st(rgb("#999999"), 0.8pt))
    txt(97, y, str(v), size: 8pt, anchor: "east")
  }
  txt(410, 452, [初生重（kg）], size: 9pt, weight: "bold")
  txt(40, 220, [羔羊存活率（%）], size: 9pt, weight: "bold", angle: -90deg)

  // ---------------- 三条曲线 ----------------
  pl(triplet.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-gray, 2pt))
  for p in triplet { draw.rect(P(X(p.at(0)) - 4, Y(p.at(1)) - 4), P(X(p.at(0)) + 4, Y(p.at(1)) + 4), fill: c-gray, stroke: st(c-gray, 0.6pt)) }
  pl(twin.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-red, 2pt))
  for p in twin { circle(X(p.at(0)), Y(p.at(1)), 4.2, fill: c-red, stroke: st(c-red, 0.6pt)) }
  pl(single.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-blue, 2pt))
  for p in single {
    let x = X(p.at(0)); let y = Y(p.at(1))
    draw.line(P(x, y - 5), P(x + 5, y + 4), P(x - 5, y + 4), close: true, fill: c-blue, stroke: st(c-blue, 0.6pt))
  }

  // ---------------- 图例 ----------------
  draw.line(P(250, 530), P(285, 530), stroke: st(c-blue, 2pt))
  draw.line(P(267, 525), P(273, 534), P(261, 534), close: true, fill: c-blue, stroke: none)
  txt(293, 530, [单羔], size: 8pt, anchor: "west")
  draw.line(P(375, 530), P(410, 530), stroke: st(c-red, 2pt))
  circle(392, 530, 4.2, fill: c-red, stroke: st(c-red, 0.6pt))
  txt(418, 530, [双羔], size: 8pt, anchor: "west")
  draw.line(P(490, 530), P(525, 530), stroke: st(c-gray, 2pt))
  draw.rect(P(503, 526), P(511, 534), fill: c-gray, stroke: st(c-gray, 0.6pt))
  txt(533, 530, [三羔], size: 8pt, anchor: "west")
})
