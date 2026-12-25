// =====================================================================
// 图 7.3 —— 浮力：水面以上物块（F_above）与水下物块（F_under）的压强合力
// 原图：figures/fig7.3.png（839×372）
// 左：空气中物块受重力 F_above；中：空水箱；右：浸没物块四周静水压强分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 839
#let H = 372
#let k = kit(W, H, wcm: 13.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let blockc = rgb("#a8a8a8")

#let wtri(x, y) = {
  draw.line(P(x - 11, y - 10), P(x + 11, y - 10), P(x, y + 3), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
  draw.line(P(x - 8, y + 6), P(x + 8, y + 6), stroke: st(blue, 1.0pt))
  draw.line(P(x - 5, y + 10), P(x + 5, y + 10), stroke: st(blue, 1.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：空气中物块 =================
  draw.rect(P(25, 125), P(135, 247), fill: blockc, stroke: st(ink, 1.2pt))
  draw.line(P(90, 118), P(90, 20), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(128, 42, [$F#sub[above]$], size: 14pt)

  // ================= 中：空水箱 =================
  draw.line(P(205, 95), P(205, 332), P(455, 332), P(455, 95), stroke: st(ink, 2.0pt))
  draw.line(P(205, 150), P(455, 150), stroke: st(blue, 1.8pt))
  wtri(240, 150)

  // ================= 右：水下物块受力 =================
  draw.line(P(515, 95), P(515, 332), P(775, 332), P(775, 95), stroke: st(ink, 2.0pt))
  draw.line(P(515, 100), P(775, 100), stroke: st(blue, 1.8pt))
  wtri(550, 100)
  // 物块
  draw.rect(P(570, 112), P(690, 222), fill: blockc, stroke: st(ink, 1.2pt))
  // 围压梯形
  draw.line(P(578, 104), P(682, 104), P(740, 236), P(530, 236), close: true,
    stroke: st(ink, 1.3pt))
  // 顶面压力（向下）
  for xx in (592, 618, 645, 672) {
    draw.line(P(xx, 104), P(xx, 108), stroke: st(ink, 0))
    draw.line(P(xx, 104), P(xx, 110), stroke: st(ink, 1.8pt),
      mark: (end: "triangle", scale: 0.9, fill: ink))
  }
  // 左侧压力（向右）
  for yy in (122, 142, 162, 182, 202) {
    draw.line(P(528, yy), P(566, yy), stroke: st(ink, 1.8pt),
      mark: (end: "triangle", scale: 0.9, fill: ink))
  }
  // 右侧压力（向左）
  for yy in (122, 142, 162, 182, 202) {
    draw.line(P(734, yy), P(694, yy), stroke: st(ink, 1.8pt),
      mark: (end: "triangle", scale: 0.9, fill: ink))
  }
  // 底面压力（向上）
  for xx in (592, 618, 645, 672) {
    draw.line(P(xx, 262), P(xx, 226), stroke: st(ink, 1.8pt),
      mark: (end: "triangle", scale: 0.9, fill: ink))
  }
  // 底部平台
  draw.line(P(585, 268), P(675, 268), stroke: st(ink, 1.8pt))
  for xx in (592, 612, 632, 652, 672) {
    draw.line(P(xx, 268), P(xx + 8, 278), stroke: st(ink, 1.2pt))
  }
  // 浮力箭头
  draw.line(P(630, 92), P(630, 18), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(672, 32, [$F#sub[under]$], size: 14pt)
  // 压强标注
  txt(602, 78, [$rho g h#sub[1]$], size: 16pt)
  txt(560, 296, [$rho g h#sub[2]$], size: 16pt)

  // 右侧尺寸 h1、h2
  draw.line(P(792, 100), P(792, 236), stroke: st(ink, 1.5pt))
  draw.line(P(781, 108), P(803, 92), stroke: st(ink, 1.8pt))
  draw.line(P(781, 244), P(803, 228), stroke: st(ink, 1.8pt))
  txt(800, 122, [$h#sub[1]$], size: 14pt)
  draw.line(P(840, 236), P(840, 332), stroke: st(ink, 1.5pt))
  draw.line(P(829, 244), P(851, 228), stroke: st(ink, 1.8pt))
  draw.line(P(829, 340), P(851, 324), stroke: st(ink, 1.8pt))
  txt(826, 232, [$h#sub[2]$], size: 14pt)
})
