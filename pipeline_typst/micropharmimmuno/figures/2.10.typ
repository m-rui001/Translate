// =====================================================================
// 图 2.10 —— 革兰氏阴性菌脂多糖（LPS）结构：脂质 A、核心多糖、O 抗原
// 原图：2.10.jpg（330×582）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 330
#let H = 582
#let k = kit(W, H, wcm: 8.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 8.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let red = rgb("#b84a50")
#let red-d = rgb("#6e2228")
#let blue = rgb("#4a6a9a")
#let blue-d = rgb("#243a5e")
#let pink = rgb("#e89098")
#let pink-d = rgb("#a84a56")
#let chain-c = rgb("#3a3a3a")

// 多边形（正五边形/六边形/菱形），带描边
#let poly(cx, cy, r, n, rot: 0deg, fill: black, edge: black) = {
  let a0 = if type(rot) == angle { rot / 1rad } else { rot }
  let step = 6.283185307 / n
  let pts = range(n).map(i => {
    let t = a0 + i * step
    (cx + r * calc.cos(t), cy + r * calc.sin(t))
  })
  pl(pts, fill: fill, stroke: st(edge, 1.2pt), close: true)
}
// 红色菱形/蝴蝶结小单元
#let bow(cx, cy, s: 1.0) = {
  let q = ((cx, cy - 7 * s), (cx + 10 * s, cy), (cx, cy + 7 * s), (cx - 10 * s, cy))
  pl(q, fill: red, stroke: st(red-d, 1.1pt), close: true)
}
// 脂肪酸锯齿链
#let acyl(x, y0, y1, phase) = {
  let pts = range(14).map(i => {
    let t = i / 13
    (x + 3.2 * calc.sin(t * 4 * calc.pi + phase), y0 + t * (y1 - y0))
  })
  curve(pts, stroke: st(chain-c, 2.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= O 抗原（红色重复糖链，y 10..340）=================
  let x = 192
  let y = 20
  for i in range(15) {
    // 红色五边形
    poly(x + 4 * calc.sin(i * 1.1), y, 12, 5, rot: 54deg + i * 18deg, fill: red, edge: red-d)
    // 中间蝴蝶结连接
    if i < 14 { bow(x - 2 * calc.sin(i * 1.3), y + 13, s: 0.9) }
    y += 22
  }

  // ================= 核心多糖（蓝色糖单元，y 348..458）=================
  // 蓝三角、菱形、六边形、圆、方块
  poly(x, 362, 11, 3, rot: -90deg, fill: blue, edge: blue-d)
  poly(x + 26, 384, 11, 3, rot: -90deg, fill: blue, edge: blue-d)
  poly(x - 22, 398, 11, 4, rot: 0deg, fill: blue, edge: blue-d)
  circle(x + 20, 412, 11, fill: blue, stroke: st(blue-d, 1.2pt))
  pl(((x - 36, 432), (x - 12, 428), (x - 8, 450), (x - 32, 454)), fill: blue, stroke: st(blue-d, 1.2pt), close: true)
  poly(x + 12, 440, 12, 6, rot: 20deg, fill: blue, edge: blue-d)
  poly(x - 24, 440, 8, 5, rot: 0deg, fill: blue, edge: blue-d)

  // ================= 脂质 A（两个粉色葡糖胺 + 脂肪酸链）=================
  circle(x - 36, 482, 11, fill: pink, stroke: st(pink-d, 1.4pt))
  circle(x + 28, 482, 11, fill: pink, stroke: st(pink-d, 1.4pt))
  // 两个糖之间的连接
  draw.line(P(x - 24, 482), P(x + 16, 482), stroke: st(pink-d, 2pt))
  // 4 条脂肪酸链（锯齿状，左二右二）
  acyl(x - 52, 494, 566, 0.0)
  acyl(x - 34, 494, 566, 1.2)
  acyl(x + 16, 494, 566, 0.6)
  acyl(x + 44, 494, 566, 2.0)
  // 脂肪酸括号（V 形汇聚指向 fatty acid 标签）
  draw.line(P(x - 46, 570), P(x - 2, 556), P(x + 42, 570), stroke: st(ink, 1.3pt))
  draw.line(P(x - 2, 556), P(x + 4, 566), stroke: st(ink, 1.3pt))
  txt(x + 4, 578, [脂肪酸], size: 8.6pt)

  // ================= 括号与区域标注 =================
  // 左侧：外膜 / 革兰氏阴性菌
  draw.line(P(122, 8), P(104, 8), P(104, 520), P(122, 520), stroke: st(ink, 1.4pt))
  draw.line(P(104, 210), P(96, 210), stroke: st(ink, 1.4pt))
  txt(12, 202, [外膜], size: 8.2pt, anchor: "west")
  txt(12, 220, [（革兰阴性], size: 8.2pt, anchor: "west")
  txt(12, 238, [细菌）], size: 8.2pt, anchor: "west")

  // 右侧：O antigen 括号
  draw.line(P(232, 96), P(244, 96), P(244, 244), P(232, 244), stroke: st(ink, 1.4pt))
  draw.line(P(244, 170), P(254, 170), stroke: st(ink, 1.4pt))
  txt(264, 170, [O 抗原], size: 8.6pt)

  // 右侧：core 括号
  draw.line(P(232, 346), P(244, 346), P(244, 462), P(232, 462), stroke: st(ink, 1.4pt))
  draw.line(P(244, 404), P(254, 404), stroke: st(ink, 1.4pt))
  txt(264, 404, [核心], size: 8.6pt)

  // 右侧：lipid A 引线
  txt(274, 486, [脂质 A], size: 8.6pt)
  draw.line(P(266, 482), P(228, 476), stroke: st(ink, 1.2pt))
  draw.line(P(266, 490), P(228, 490), stroke: st(ink, 1.2pt))
})
