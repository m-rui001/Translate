// =====================================================================
// p414_0 —— 维生素 D2 与维生素 D3 的来源、活化及检测/靶器官示意
// 原图：p414_0.jpg（975×548）
// 内容：左列：植物叶片麦角固醇 → 维生素 D2/麦角钙化醇 → 肝脏 25-OHD2 → 肾脏
//       → 与维生素 D3 类似途径；右列：动物皮肤 7-脱氢胆固醇 → 维生素 D3/胆钙化醇
//       → 25-羟基胆钙化醇（25-OHD3）→ 肾脏 → 骨化三醇（1,25-(OH)2D3）或 24,25-(OH)2D3；
//       最右：前激素/血液检测/激素/靶器官（骨与肠）方框与示意小图标。
// 说明：示意图形（叶片/太阳/肝脏/肾脏/绵羊/试管/骨与肠）为矢量近似，文字/位置一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 975
#let H = 548
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

#let c-red = rgb("#c02020")
#let c-yellow = rgb("#f0c020")
#let c-liver = rgb("#9a0a20")
#let c-leaf = rgb("#3a8a2a")
#let c-sun = rgb("#ffd020")
#let c-blue = rgb("#5a8ab8")

// 太阳：圆心 + 12 条短射线
#let sun(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: c-sun, stroke: none)
  for i in range(0, 12) {
    let a = i * 30deg
    let x1 = cx + (r + 3) * calc.cos(a)
    let y1 = cy - (r + 3) * calc.sin(a)
    let x2 = cx + (r + 13) * calc.cos(a)
    let y2 = cy - (r + 13) * calc.sin(a)
    draw.line(P(x1, y1), P(x2, y2), stroke: st(c-yellow, 2pt))
  }
}
#let ell(cx, cy, rx, ry, fill, stroke: none) = {
  let pts = range(0, 24).map(i => {
    let a = i * 15deg
    (cx + rx * calc.cos(a), cy - ry * calc.sin(a))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}
// 肝脏示意（圆角深红块）
#let liver(cx, cy) = {
  draw.line(P(cx - 24, cy - 12), P(cx - 8, cy - 30), P(cx + 18, cy - 26), P(cx + 30, cy - 8), P(cx + 26, cy + 12), P(cx + 4, cy + 20), P(cx - 18, cy + 16), close: true, fill: c-liver, stroke: st(rgb("#600010"), 0.8pt))
}
// 叶片示意
#let leaf(cx, cy, ang: -30deg) = {
  draw.line(P(cx, cy), P(cx + 22 * calc.cos(ang), cy - 22 * calc.sin(ang)), stroke: st(c-leaf, 3pt))
  draw.line(P(cx, cy), P(cx - 14 * calc.cos(ang), cy + 14 * calc.sin(ang)), stroke: st(rgb("#2a6a1a"), 2pt))
}
// 肾脏示意（两个豆形红块）
#let kidney(cx, cy, s: 1) = {
  ell(cx - 12 * s, cy, 10 * s, 12 * s, rgb("#e05060"), stroke: st(rgb("#902030"), 0.6pt))
  ell(cx + 12 * s, cy, 10 * s, 12 * s, rgb("#e05060"), stroke: st(rgb("#902030"), 0.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左列：维生素 D2 途径 ----------------
  leaf(28, 55)
  leaf(28, 130, ang: 20deg)
  txt(60, 58, [植物叶片中的麦角固醇], size: 8.2pt, weight: "bold", anchor: "west")
  draw.line(P(135, 75), P(135, 110), stroke: st(c-yellow, 3pt), mark: (end: "stealth", scale: 0.8, fill: c-yellow))
  sun(175, 92, 20)
  txt(60, 135, [维生素 D#sub[2]（麦角钙化醇）], size: 8.2pt, weight: "bold", anchor: "west")
  draw.line(P(130, 158), P(130, 205), stroke: st(c-red, 3pt), mark: (end: "stealth", scale: 0.8, fill: c-red))
  liver(185, 195)
  txt(100, 245, [25-OHD#sub[2]], size: 8pt, weight: "bold")
  kidney(215, 285, s: 1)
  draw.line(P(120, 262), P(120, 320), stroke: st(c-red, 3pt), mark: (end: "stealth", scale: 0.8, fill: c-red))
  rect(65, 348, 205, 405, fill: white, stroke: st(rgb("#444444"), 1pt))
  txt(135, 368, [类似途径生成], size: 7.4pt)
  txt(135, 388, [维生素 D#sub[3]], size: 7.4pt)

  // ---------------- 右列：维生素 D3 途径 ----------------
  txt(435, 32, [动物皮肤中的 7-脱氢胆固醇], size: 8.2pt, weight: "bold", anchor: "west")
  // 绵羊（身体椭圆 + 头 + 腿）
  ell(715, 38, 22, 13, rgb("#e8e8e8"), stroke: st(rgb("#666666"), 0.8pt))
  draw.circle(P(738, 32), radius: 7 * u, fill: rgb("#e8e8e8"), stroke: st(rgb("#666666"), 0.8pt))
  for dx in (-14, -6, 8, 15) { draw.line(P(715 + dx, 48), P(715 + dx, 62), stroke: st(rgb("#666666"), 1.2pt)) }
  draw.line(P(535, 75), P(535, 110), stroke: st(c-yellow, 3pt), mark: (end: "stealth", scale: 0.8, fill: c-yellow))
  sun(575, 92, 20)
  txt(440, 142, [维生素 D#sub[3]（胆钙化醇）], size: 8.2pt, weight: "bold", anchor: "west")
  ell(650, 150, 20, 11, rgb("#e8e8e8"), stroke: st(rgb("#666666"), 0.8pt))
  draw.circle(P(672, 145), radius: 6 * u, fill: rgb("#e8e8e8"), stroke: st(rgb("#666666"), 0.8pt))
  txt(445, 168, [又称：], size: 6.4pt)
  txt(445, 184, [25-羟基胆钙化醇（25-HCC）], size: 6.4pt)
  draw.line(P(530, 200), P(530, 250), stroke: st(c-red, 3pt), mark: (end: "stealth", scale: 0.8, fill: c-red))
  liver(575, 240)
  txt(445, 286, [25-羟基胆钙化醇], size: 8pt, weight: "bold", anchor: "west")
  txt(445, 304, [又称：], size: 6.4pt)
  txt(445, 320, [25-OHD#sub[3]], size: 6.6pt)
  kidney(600, 340, s: 1)
  // 分支箭头：向下（骨化三醇）与斜向左下（24,25-(OH)2D3）
  draw.line(P(540, 350), P(540, 400), stroke: st(c-red, 3pt), mark: (end: "stealth", scale: 0.8, fill: c-red))
  draw.line(P(505, 350), P(415, 395), stroke: st(c-red, 3pt), mark: (end: "stealth", scale: 0.8, fill: c-red))
  rect(320, 420, 430, 450, fill: white, stroke: st(rgb("#444444"), 1pt))
  txt(375, 435, [24,25-(OH)#sub[2]D#sub[3]], size: 7.6pt)
  rect(320, 455, 430, 485, fill: white, stroke: st(rgb("#444444"), 1pt))
  txt(375, 470, [及其他产物], size: 7.6pt)

  // 骨化三醇说明
  txt(535, 420, [骨化三醇], size: 8pt, weight: "bold", anchor: "west")
  txt(490, 450, [又称：], size: 6.4pt)
  txt(490, 468, [1,25-二羟基胆钙化醇], size: 6.4pt)
  txt(490, 486, [1,25-(OH)#sub[2]D#sub[3]], size: 6.4pt)

  // ---------------- 最右列：前激素/检测/激素/靶器官 ----------------
  rect(810, 235, 930, 262, fill: white, stroke: st(rgb("#444444"), 1pt))
  txt(870, 248, [激素原], size: 7.4pt)
  // 试管示意
  draw.line(P(842, 278), P(862, 320), stroke: st(rgb("#555555"), 3pt))
  draw.line(P(850, 298), P(860, 318), stroke: st(rgb("#c02020"), 3pt))
  draw.line(P(550, 280), P(810, 250), stroke: st(c-blue, 0.8pt), mark: (end: "stealth", scale: 0.6, fill: c-blue))
  rect(800, 328, 940, 368, fill: white, stroke: st(rgb("#444444"), 1pt))
  txt(870, 340, [血液检测测量], size: 7.4pt)
  txt(870, 356, [25-OHD 水平], size: 7.4pt)
  draw.line(P(560, 332), P(795, 342), stroke: st(c-blue, 0.8pt), mark: (end: "stealth", scale: 0.6, fill: c-blue))
  rect(810, 430, 925, 455, fill: white, stroke: st(rgb("#444444"), 1pt))
  txt(868, 442, [激素], size: 7.4pt)
  draw.line(P(600, 440), P(805, 445), stroke: st(c-blue, 0.8pt), mark: (end: "stealth", scale: 0.6, fill: c-blue))
  // 肠与骨示意
  draw.line(P(840, 470), P(842, 492), stroke: st(rgb("#d09030"), 5pt))
  draw.line(P(850, 470), P(852, 492), stroke: st(rgb("#d09030"), 5pt))
  draw.line(P(880, 500), P(910, 470), stroke: st(rgb("#c8c8c8"), 5pt))
  rect(815, 498, 935, 528, fill: white, stroke: st(rgb("#444444"), 1pt))
  txt(875, 510, [靶器官为骨和], size: 7.2pt)
  txt(875, 523, [肠道], size: 7.2pt)
})
