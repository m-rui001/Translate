// =====================================================================
// 图 14.1 —— 梯形断面明渠中的波涌（surge）与特征宽度 b_WS-surge
// 原图：figures/fig14.1.png（1190×522）
// 橙色为波涌层，蓝色为静水层；m 为边坡系数。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1190
#let H = 522
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let orange = rgb("#f07f13")
#let lblue = rgb("#b6d9ea")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 梯形断面：左岸 (120,90)-(240,315)，右岸 (1070,90)-(935,315)，渠底 (240,315)-(935,315)
  // 蓝色水体（下层）
  pl(((120, 140), (1070, 140), (935, 315), (240, 315)),
    fill: lblue, stroke: none, close: true)
  // 橙色波涌层
  pl(((120, 105), (1070, 105), (1070, 155), (120, 155)),
    fill: orange, stroke: none, close: true)

  // 断面边界
  draw.line(P(120, 90), P(240, 315), stroke: st(ink, 2.4pt))
  draw.line(P(240, 315), P(935, 315), stroke: st(ink, 2.4pt))
  draw.line(P(935, 315), P(1070, 90), stroke: st(ink, 2.4pt))
  // 水面（蓝）
  draw.line(P(112, 140), P(1078, 140), stroke: st(wblue, 1.6pt))

  // 两侧竖向闸墙/边壁
  draw.line(P(390, 95), P(390, 430), stroke: st(ink, 4.0pt))
  draw.line(P(950, 95), P(950, 430), stroke: st(ink, 4.0pt))
  // 边壁外侧斜线填充
  for i in range(0, 12) {
    let yy = 105 + i * 26
    draw.line(P(390, yy), P(360, yy + 22), stroke: st(ink, 1.4pt))
    draw.line(P(360, yy + 12), P(390, yy + 28), stroke: st(ink, 1.3pt))
    draw.line(P(950, yy), P(980, yy + 22), stroke: st(ink, 1.4pt))
    draw.line(P(980, yy + 12), P(950, yy + 28), stroke: st(ink, 1.3pt))
  }

  // 渠底填充
  for x in range(230, 945, step: 30) {
    draw.line(P(x, 315), P(x + 16, 358), stroke: st(ink, 1.5pt))
    draw.line(P(x + 10, 358), P(x + 26, 315), stroke: st(ink, 1.4pt))
    draw.line(P(x + 20, 315), P(x + 34, 352), stroke: st(ink, 1.3pt))
  }
  // 岸坡外侧填充
  for i in range(0, 8) {
    let yy = 110 + i * 26
    let xl = 105 - (yy - 90) * 120 / 225
    draw.line(P(xl, yy), P(xl - 24, yy + 16), stroke: st(ink, 1.4pt))
    let xr = 1085 + (yy - 90) * 135 / 225
    draw.line(P(xr, yy), P(xr + 24, yy + 16), stroke: st(ink, 1.4pt))
  }

  // 水位符号（t+dt 与 t）
  draw.line(P(320, 92), P(345, 118), stroke: st(wblue, 1.4pt))
  draw.line(P(370, 92), P(345, 118), stroke: st(wblue, 1.4pt))
  draw.line(P(320, 92), P(370, 92), stroke: st(wblue, 1.4pt))
  draw.line(P(325, 126), P(365, 126), stroke: st(wblue, 1.4pt))
  draw.line(P(333, 133), P(357, 133), stroke: st(wblue, 1.4pt))
  txt(390, 108, [$t + d t$], size: 16pt, anchor: "west")
  draw.line(P(320, 165), P(345, 191), stroke: st(wblue, 1.4pt))
  draw.line(P(370, 165), P(345, 191), stroke: st(wblue, 1.4pt))
  draw.line(P(320, 165), P(370, 165), stroke: st(wblue, 1.4pt))
  draw.line(P(325, 198), P(365, 198), stroke: st(wblue, 1.4pt))
  draw.line(P(333, 205), P(357, 205), stroke: st(wblue, 1.4pt))
  txt(390, 175, [$t$], size: 16pt, anchor: "west")

  // 边坡系数 m 与 1
  txt(980, 152, [$m$], size: 17pt)
  txt(868, 182, [$1$], size: 15pt)
  draw.line(P(965, 160), P(1010, 200), stroke: st(ink, 1.5pt))
  draw.line(P(930, 160), P(930, 200), stroke: st(ink, 1.5pt))
  draw.line(P(930, 200), P(965, 200), stroke: st(ink, 1.5pt))

  // 顶部 b_WS-surge 尺寸线
  txt(500, 58, [$b_"WS-surge"$], size: 17pt)
  draw.line(P(120, 80), P(1070, 80), stroke: st(ink, 1.5pt))
  draw.line(P(120, 80), P(132, 68), stroke: st(ink, 1.5pt))
  draw.line(P(120, 80), P(132, 92), stroke: st(ink, 1.5pt))
  draw.line(P(1070, 80), P(1058, 68), stroke: st(ink, 1.5pt))
  draw.line(P(1070, 80), P(1058, 92), stroke: st(ink, 1.5pt))
  // 底部 b 尺寸线
  txt(490, 472, [$b$], size: 18pt)
  draw.line(P(210, 440), P(900, 440), stroke: st(ink, 1.5pt))
  draw.line(P(210, 440), P(224, 428), stroke: st(ink, 1.5pt))
  draw.line(P(210, 440), P(226, 452), stroke: st(ink, 1.5pt))
  draw.line(P(900, 440), P(886, 428), stroke: st(ink, 1.5pt))
  draw.line(P(900, 440), P(884, 452), stroke: st(ink, 1.5pt))
})
