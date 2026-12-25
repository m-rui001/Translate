// =====================================================================
// 图 13.32 —— 底坡突变三段明渠（① 缓坡—②陡坡—③缓坡）
// 原图：figures/fig13.32.png（1208×1037，仅底部渠道示意，裁去 y<655）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1208
#let Y0 = 655
#let H = 382
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let Q(x, y) = P(x, y - Y0)

#let circ(cx, cy, n) = {
  draw.circle(Q(cx, cy), radius: 17 * u, stroke: st(ink, 1.3pt), fill: white)
  txt(cx, cy - Y0, str(n), size: 14pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 床面折线：① 水平 → ② 陡坡 → ③ 水平
  draw.line(Q(85, 700), Q(495, 700), stroke: st(ink, 1.8pt))
  draw.line(Q(495, 700), Q(900, 915), stroke: st(ink, 1.8pt))
  draw.line(Q(900, 915), Q(1175, 915), stroke: st(ink, 1.8pt))

  // 斜线填充
  for x in range(100, 490, step: 24) {
    draw.line(Q(x, 700), Q(x + 14, 728), stroke: st(ink, 1.3pt))
    draw.line(Q(x + 8, 728), Q(x + 22, 700), stroke: st(ink, 1.2pt))
  }
  for i in range(0, 16) {
    let x = 505 + i * 25
    let yb = 700 + (x - 495) * 215 / 405
    draw.line(Q(x, yb), Q(x + 12, yb + 28), stroke: st(ink, 1.3pt))
    draw.line(Q(x + 6, yb + 28), Q(x + 20, yb), stroke: st(ink, 1.2pt))
  }
  for x in range(910, 1170, step: 24) {
    draw.line(Q(x, 915), Q(x + 14, 943), stroke: st(ink, 1.3pt))
    draw.line(Q(x + 8, 943), Q(x + 22, 915), stroke: st(ink, 1.2pt))
  }

  // 圈号 ①②③
  circ(315, 678, 1)
  circ(778, 822, 2)
  circ(1080, 950, 3)
})
