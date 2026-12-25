// =====================================================================
// 图 10.20 —— 介质中沿 x 方向厚度为 dx 的微元层的辐射能量平衡
// 原图：figures/fig10-20-zh.png（713×606）
// 说明：入射单色辐射 i_λ 穿过厚度 dx 的吸收散射介质后变为 i_λ − di_λ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 713
#let H = 606
#let wcm = 8.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 三维介质微元（长方体薄片） =================
  // 正面矩形
  let f = ((155, 48), (435, 120), (435, 435), (155, 430))
  pl(f, fill: white, stroke: st(ink, 1.8pt), close: true)
  // 顶部与左侧面（形成立体感）
  let top = ((155, 48), (285, 25), (565, 105), (435, 120))
  pl(top, fill: white, stroke: st(ink, 1.8pt), close: true)
  let left = ((155, 430), (200, 375), (200, 45), (155, 48))
  pl(left, fill: white, stroke: st(ink, 1.4pt), close: true)
  // 内部隐藏边虚线
  pl(((200, 375), (430, 395)), stroke: st(ink, 1.0pt, dash: (8pt, 5pt)))
  pl(((285, 60), (285, 350)), stroke: st(ink, 1.0pt, dash: (8pt, 5pt)))
  pl(((285, 350), (430, 395)), stroke: st(ink, 1.0pt, dash: (8pt, 5pt)))
  // 侧面散点（表示介质）
  for i in range(0, 30) {
    let xx = 160 + calc.rem(i * 17, 40)
    let yy = 70 + calc.quo(i, 5) * 55 + calc.rem(i * 7, 15)
    draw.circle(P(xx, yy), radius: 1.4 * u, fill: ink, stroke: none)
  }
  for i in range(0, 30) {
    let xx = 380 + calc.rem(i * 19, 50)
    let yy = 130 + calc.quo(i, 6) * 48 + calc.rem(i * 11, 15)
    draw.circle(P(xx, yy), radius: 1.4 * u, fill: ink, stroke: none)
  }

  // ================= 入射光线与出射光线 =================
  // 入射 i_λ（从左下斜射入）
  draw.line(P(75, 320), P(265, 260), stroke: st(ink, 4.0pt))
  draw.line(P(265, 260), P(400, 225), stroke: st(ink, 4.0pt, dash: (18pt, 10pt)))
  txt(0, 275, [$i_lambda$], size: 11pt)
  // 出射 i_λ − di_λ（向右上）
  draw.line(P(320, 215), P(600, 85), stroke: st(ink, 4.0pt))
  arr((565, 100), (610, 80), t: 4.0pt, scale: 0.9)
  txt(570, 55, [$i_lambda - d i_lambda$], size: 11pt)

  // ================= x 方向箭头 =================
  arr((410, 430), (640, 355), t: 1.4pt, scale: 0.7)
  txt(655, 350, [$x$], size: 10pt)

  // ================= 厚度 dx 标注 =================
  pl(((435, 435), (460, 470)), stroke: st(ink, 1.0pt))
  pl(((285, 350), (350, 500)), stroke: st(ink, 1.0pt))
  arr((320, 515), (425, 470), t: 1.2pt, scale: 0.6)
  arr((470, 495), (505, 445), t: 1.2pt, scale: 0.6)
  txt(420, 512, [$d x$], size: 10pt)
})
