// ============================================================
//  图：双耳时间差（FoN_OER_30-2_Interaural-Time-Difference-1，1281x~600）
//  左：脑干横切面，蓝色所示为上橄榄核；右：双耳（耳廓与耳蜗）
//  经听神经投射到内侧上橄榄核（中央蓝色核团）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 脑干横切面（灰），半宽 w，高 h
#let brainstem(cx, cy, w, h) = {
  draw.bezier(P(cx - w, cy - h / 2), P(cx, cy - h * 0.52), P(cx - w / 2, cy - h * 0.56), P(cx - w / 4, cy - h * 0.52), stroke: 2pt + black)
  draw.bezier(P(cx, cy - h * 0.52), P(cx + w, cy - h / 2), P(cx + w / 4, cy - h * 0.52), P(cx + w / 2, cy - h * 0.56), stroke: 2pt + black)
  draw.bezier(P(cx + w, cy - h / 2), P(cx + w, cy + h / 2), P(cx + w * 1.05, cy), P(cx + w, cy + h / 4), stroke: 2pt + black)
  draw.bezier(P(cx + w, cy + h / 2), P(cx, cy + h * 0.52), P(cx + w / 2, cy + h * 0.56), P(cx + w / 4, cy + h * 0.52), stroke: 2pt + black)
  draw.bezier(P(cx, cy + h * 0.52), P(cx - w, cy + h / 2), P(cx - w / 4, cy + h * 0.52), P(cx - w / 2, cy + h * 0.56), stroke: 2pt + black)
  draw.bezier(P(cx - w, cy + h / 2), P(cx - w, cy - h / 2), P(cx - w * 1.05, cy + h / 4), P(cx - w * 1.05, cy), stroke: 2pt + black)
}
// 上橄榄核（具皱褶的蓝色椭圆）
#let olive(cx, cy, w, h, fold: true) = {
  draw.circle(P(cx, cy), radius: (w * u, h * u), fill: rgb("#7fb0dc"), stroke: 2pt + black)
  if fold {
    draw.bezier(P(cx - w * 0.5, cy), P(cx, cy - h * 0.5), P(cx - w * 0.3, cy - h * 0.4), P(cx - w * 0.1, cy - h * 0.45), stroke: 1.6pt + black)
    draw.bezier(P(cx, cy - h * 0.5), P(cx + w * 0.5, cy), P(cx + w * 0.2, cy - h * 0.4), P(cx + w * 0.4, cy - h * 0.15), stroke: 1.6pt + black)
    draw.bezier(P(cx + w * 0.5, cy), P(cx, cy + h * 0.5), P(cx + w * 0.3, cy + h * 0.4), P(cx + w * 0.1, cy + h * 0.45), stroke: 1.6pt + black)
    draw.bezier(P(cx, cy + h * 0.5), P(cx - w * 0.5, cy), P(cx - w * 0.2, cy + h * 0.4), P(cx - w * 0.4, cy + h * 0.15), stroke: 1.6pt + black)
  }
}
// 耳（粉色耳廓 + 耳蜗螺旋）
#let ear(cx, cy, side: -1) = {
  // 耳廓
  draw.bezier(P(cx, cy - 40), P(cx + side * 40, cy - 60), P(cx + side * 20, cy - 55), P(cx + side * 35, cy - 50), stroke: 2pt + black)
  draw.bezier(P(cx + side * 40, cy - 60), P(cx + side * 55, cy), P(cx + side * 50, cy - 30), P(cx + side * 55, cy - 10), stroke: 2pt + black)
  draw.bezier(P(cx + side * 55, cy), P(cx + side * 40, cy + 60), P(cx + side * 50, cy + 30), P(cx + side * 45, cy + 45), stroke: 2pt + black)
  draw.bezier(P(cx + side * 40, cy + 60), P(cx, cy + 40), P(cx + side * 20, cy + 55), P(cx + side * 5, cy + 45), stroke: 2pt + black)
  draw.bezier(P(cx, cy + 40), P(cx, cy - 40), P(cx - side * 8, cy + 10), P(cx - side * 8, cy - 10), stroke: 2pt + black)
  draw.circle(P(cx + side * 25, cy), radius: (14 * u, 22 * u), fill: rgb("#f4d0c8"), stroke: 1.6pt + black)
  // 耳蜗螺旋（黑线）
  for i in range(3) {
    draw.arc(P(cx, cy + 70), start: 0deg, stop: 330deg, radius: (26 - i * 7) * u, stroke: 2pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  // ---------- 左：脑干横切面 ----------
  brainstem(220, 160, 190, 150)
  // 蓝色上橄榄核（外侧与内侧）
  olive(120, 200, 38, 16)
  olive(160, 225, 30, 14)
  olive(300, 215, 55, 30)
  T(P(220, 330), [上橄榄核], size: 14pt)
  draw.line(P(220, 315), P(220, 255), stroke: 1.6pt + black)

  // ---------- 右：双耳与内侧上橄榄核 ----------
  brainstem(700, 160, 210, 160)
  ear(540, 100, side: -1)
  ear(940, 100, side: 1)
  // 投影线（耳 -> 内侧上橄榄）
  draw.line(P(560, 150), P(640, 230), stroke: 2.6pt + black)
  draw.line(P(660, 255), P(720, 265), stroke: 2.6pt + black)
  draw.line(P(880, 150), P(800, 230), stroke: 2.6pt + black)
  draw.line(P(790, 255), P(730, 268), stroke: 2.6pt + black)
  // 内侧上橄榄核（中央一对蓝色）
  olive(690, 265, 34, 16)
  olive(745, 265, 30, 14)
  // 其他小核团（浅蓝）
  draw.circle(P(630, 236), radius: (18 * u, 10 * u), fill: rgb("#b8d0e8"), stroke: 1.6pt + black)
  draw.circle(P(800, 236), radius: (18 * u, 10 * u), fill: rgb("#b8d0e8"), stroke: 1.6pt + black)
  draw.circle(P(700, 140), radius: (16 * u, 10 * u), fill: rgb("#b8d0e8"), stroke: 1.6pt + black)
  draw.circle(P(750, 140), radius: (16 * u, 10 * u), fill: rgb("#b8d0e8"), stroke: 1.6pt + black)
  T(P(720, 360), [内侧], size: 14pt)
  T(P(720, 388), [上橄榄核], size: 14pt)
  draw.line(P(720, 345), P(720, 288), stroke: 1.6pt + black)
})
