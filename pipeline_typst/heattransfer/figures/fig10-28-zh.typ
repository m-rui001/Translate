// =====================================================================
// 图 10.28 —— 平板型太阳能集热器截面（玻璃盖板、吸收板、冷却水管、绝热层）
// 原图：figures/fig10-28-zh.png（1551×1025）
// 说明：太阳直接辐射与漫射辐射穿过玻璃盖板到达吸收板，部分被反射，
//       吸收板下敷设冷却水管，四周为绝热层。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1551
#let H = 1025
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 外壳与绝热层 =================
  rect(45, 400, 875, 810, fill: rgb("#eeeeee"), stroke: st(ink, 2.4pt))
  // 绝热层颗粒
  for i in range(0, 180) {
    let xx = 60 + calc.rem(i * 97, 800)
    let yy = 420 + calc.rem(i * 53, 370)
    if not (xx > 145 and xx < 760 and yy < 665) {
      draw.circle(P(xx, yy), radius: 1.5 * u, fill: ink, stroke: none)
    }
  }
  // 内部空腔
  rect(150, 405, 755, 660, fill: white, stroke: st(ink, 2.2pt))
  rect(150, 405, 755, 505, fill: rgb("#f6f6f6"), stroke: none)
  draw.line(P(150, 405), P(755, 405), stroke: st(ink, 2.2pt))

  // ================= 玻璃盖板（两层） =================
  rect(150, 405, 760, 430, fill: white, stroke: st(ink, 2.0pt))
  rect(150, 490, 760, 515, fill: white, stroke: st(ink, 2.0pt))

  // ================= 吸收板 =================
  draw.line(P(160, 650), P(740, 650), stroke: st(ink, 3.2pt))
  draw.line(P(160, 660), P(740, 660), stroke: st(ink, 1.2pt))

  // ================= 冷却水管（六个圆管） =================
  for i in range(0, 6) {
    let cx = 230 + i * 88
    rect(cx - 32, 660, cx + 32, 700, fill: white, stroke: st(ink, 1.6pt))
    draw.circle(P(cx, 680), radius: 26 * u, fill: white, stroke: st(ink, 2.2pt))
    draw.circle(P(cx, 680), radius: 15 * u, stroke: st(ink, 0.9pt))
  }

  // ================= 入射太阳辐射 =================
  txt(270, 100, [太阳漫射辐射], size: 10pt)
  arr((185, 165), (245, 245), t: 1.6pt, scale: 0.6)
  arr((300, 180), (300, 275), t: 1.6pt, scale: 0.6)
  arr((485, 135), (435, 215), t: 1.6pt, scale: 0.6)
  txt(745, 75, [太阳直接辐射], size: 10pt)
  // 粗大的直接辐射箭头（斜向下）
  arr((870, 155), (540, 645), t: 6.0pt, scale: 1.0)

  // 反射光线（从吸收板向上方的折线箭头）
  arr((540, 640), (760, 140), t: 2.6pt, scale: 0.8)
  arr((540, 640), (620, 250), t: 2.2pt, scale: 0.7)
  arr((540, 640), (700, 320), t: 2.0pt, scale: 0.65)
  // 腔内小反射箭头
  arr((440, 455), (500, 540), t: 1.2pt, scale: 0.5)
  arr((465, 555), (530, 650), t: 1.2pt, scale: 0.5)
  arr((520, 470), (595, 430), t: 1.2pt, scale: 0.5)

  // ================= 引线标注 =================
  // 玻璃盖板
  curve(((760, 418), (815, 405), (900, 400)), stroke: st(ink, 1.2pt))
  curve(((760, 503), (815, 480), (900, 435)), stroke: st(ink, 1.2pt))
  txt(905, 405, [玻璃盖板], size: 11pt, anchor: "west")
  // 吸收板
  curve(((745, 650), (815, 635), (900, 560)), stroke: st(ink, 1.2pt))
  txt(905, 555, [吸收板], size: 11pt, anchor: "west")
  // 绝热层
  txt(600, 785, [绝热层], size: 10pt)
  // 冷却水管
  txt(520, 975, [冷却水管], size: 10pt)
  curve(((320, 945), (255, 870), (230, 705)), stroke: st(ink, 1.2pt))
  curve(((400, 945), (380, 850), (400, 705)), stroke: st(ink, 1.2pt))
  draw.line(P(180, 945), P(430, 945), stroke: st(ink, 1.4pt))
})
