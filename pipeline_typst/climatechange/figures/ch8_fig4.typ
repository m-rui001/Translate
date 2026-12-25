// =====================================================================
// 图 8-4 —— 导致海洋与大气 δ¹³C 升高/降低的三种机制
// 原图：figures/ch8_fig4.png（1200×481）
// 左：δ¹³C 升高（更多有机碳埋藏、沉积有机碳风化减弱、火山活动减弱）；
// 右：δ¹³C 降低（上述过程相反）。图标与圆圈/箭头逐项对应原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 481
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, ellipse, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.circle)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let c-gold = rgb("#a8842c")
#let c-green = rgb("#3f8a4f")

// 图标：叶、地层、火山
#let leaf(x, y, col) = {
  pl(((x - 10, y + 22), (x - 18, y + 8), (x - 14, y - 10), (x, y - 24), (x + 14, y - 14), (x + 18, y + 2), (x + 8, y + 16)), fill: col, stroke: none, close: true)
  draw.line(P(x - 24, y + 38), P(x + 6, y - 2), stroke: st(col, 2.6pt))
}
#let strata(x, y, col) = {
  for i in range(5) {
    rect(x - 28, y - 26 + i * 9, x + 22, y - 20 + i * 9, fill: col, stroke: none)
  }
  pl(((x - 28, y - 26), (x - 8, y - 40), (x + 22, y - 32), (x + 22, y - 26)), fill: col, stroke: none, close: true)
}
#let volcano(x, y, col) = {
  pl(((x - 34, y + 34), (x - 10, y - 4), (x - 2, y - 22), (x + 4, y - 2), (x + 20, y + 34)), fill: col, stroke: none, close: true)
  for (dx, dy, r) in ((0, -34, 9), (-8, -46, 8), (9, -44, 7)) {
    draw.circle(P(x + dx, y + dy), radius: r * u, fill: col, stroke: none)
  }
  ln((x - 34, y + 34), (x + 24, y + 34), stroke: st(col, 2.2pt))
}

// 一个条件圆及指向大圆的箭头
#let cond(cx, cy, r, col, rows) = {
  circle(cx, cy, r, fill: col, stroke: none)
  let n = rows.len()
  for i in range(n) {
    txt(cx, cy - 8 + (i - (n - 1) / 2) * 11, rows.at(i), size: 6.4pt, fill: white)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框（两幅面板）
  rect(4, 18, 598, 466, stroke: st(ink, 0.8pt))
  rect(600, 18, 1196, 466, stroke: st(ink, 0.8pt))

  // ============== 左面板：δ13C 升高 ==============
  txt(390, 50, [δ¹³C 升高], size: 11pt)
  // 条件圆
  cond(190, 96, 52, c-gold, ("如果有：", "有机碳更多", "碳", "埋藏"))
  cond(190, 232, 52, c-gold, ("如果有：", "更少", "风化", "沉积", "有机碳"))
  cond(190, 382, 52, c-gold, ("如果有：", "更少", "火山作用"))
  // 图标
  leaf(46, 92, ink)
  strata(40, 228, ink)
  volcano(46, 386, ink)
  // 箭头
  ln((240, 126), (300, 172), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  ln((244, 232), (288, 232), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  ln((238, 360), (302, 304), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  // 结果大圆
  circle(395, 222, 110, fill: white, stroke: st(c-gold, 3pt))
  txt(395, 156, [然后：], size: 11pt)
  txt(395, 184, [碳同位素值], size: 10pt)
  txt(395, 208, [（δ¹³C）在海洋中], size: 10pt)
  txt(395, 232, [与大气], size: 10pt)
  txt(395, 258, [增加（即变得更], size: 10pt)
  txt(395, 282, [负值更小，], size: 10pt)
  txt(395, 304, [正值更大）], size: 10pt)

  // ============== 右面板：δ13C 降低 ==============
  txt(990, 50, [δ¹³C 降低], size: 11pt)
  cond(790, 96, 52, c-green, ("如果有：", "有机碳更少", "碳", "埋藏"))
  cond(790, 232, 52, c-green, ("如果有：", "更多", "风化", "沉积", "有机碳"))
  cond(790, 382, 52, c-green, ("如果有：", "更多", "火山作用"))
  leaf(46 + 600, 92, ink)
  strata(40 + 600, 228, ink)
  volcano(46 + 600, 386, ink)
  ln((240 + 600, 126), (300 + 600, 172), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  ln((244 + 600, 232), (288 + 600, 232), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  ln((238 + 600, 360), (302 + 600, 304), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  circle(395 + 600, 222, 110, fill: white, stroke: st(c-green, 3pt))
  txt(395 + 600, 156, [然后：], size: 11pt)
  txt(395 + 600, 184, [碳同位素值], size: 10pt)
  txt(395 + 600, 208, [（δ¹³C）在海洋中], size: 10pt)
  txt(395 + 600, 232, [与大气], size: 10pt)
  txt(395 + 600, 258, [减少（即变得更], size: 10pt)
  txt(395 + 600, 282, [负值更大）], size: 10pt)
})
