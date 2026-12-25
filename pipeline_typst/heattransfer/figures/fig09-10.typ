// =====================================================================
// 图 9.10 —— 热射流（flag）不稳定性示意：侧视图与俯视图
// 原图：figures/fig09-10.png（1445×1522）
// 说明：上半为来流 u 作用下的射流侧视图（λ_H/2、高压与低压区）；
//       下半为薄片状射流的俯视图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1445
#let H = 1522
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上半：侧视图 =================
  // 来流 u 的箭头（5 支）
  for yy in (195, 250, 305, 360, 415) {
    arr((40, yy), (232, yy), t: 0.9pt)
  }
  txt(72, 185, [$u$], size: 8pt)

  // 垂直点划中心线
  pl(((270, 235), (270, 640)), stroke: st(ink, 0.8pt, dash: (12pt, 4pt, 2pt, 4pt)))
  // 射流根部圆截面（同心圆）
  draw.circle(P(270, 300), radius: 34 * u, stroke: st(ink, 1.3pt))
  draw.circle(P(270, 300), radius: 16 * u, stroke: st(ink, 1.0pt))
  pl(((255, 300), (285, 300)), stroke: st(ink, 1.0pt))
  pl(((270, 285), (270, 315)), stroke: st(ink, 1.0pt))

  // 波动中心线（粗线）
  curve(((240, 300), (360, 300), (480, 268), (620, 275), (780, 315), (940, 360), (1080, 375),
    (1200, 350), (1280, 310)), stroke: st(ink, 1.8pt))
  // 上下边界（薄线，随中心线波动）
  let wave(yoff) = ((235, 300 + yoff), (360, 300 + yoff), (480, 270 + yoff), (620, 285 + yoff),
    (780, 330 + yoff), (940, 385 + yoff), (1080, 405 + yoff), (1200, 375 + yoff), (1270, 335 + yoff))
  curve(wave(-45), stroke: st(ink, 0.8pt))
  curve(wave(45), stroke: st(ink, 0.8pt))
  curve(wave(-82), stroke: st(ink, 0.7pt))
  curve(wave(82), stroke: st(ink, 0.7pt))
  // 边界上的流向箭头
  for (xx, yy, dx) in ((760, 250, 55), (880, 325, 55), (700, 390, 50), (900, 425, 50), (1150, 300, 50)) {
    arr((xx, yy), (xx + dx, yy - 6), t: 0.7pt, scale: 0.4)
  }

  // λ_H/2 标注（顶部）
  pl(((620, 20), (620, 120)), stroke: st(ink, 0.8pt))
  pl(((1080, 20), (1080, 120)), stroke: st(ink, 0.8pt))
  arr((620, 55), (1080, 55), t: 0.9pt, both: true)
  txt(850, 42, [$lambda_H \/ 2$], size: 8pt)
  // Flag motion 上下双箭头
  arr((620, 130), (620, 405), t: 0.9pt, both: true)
  txt(560, 105, [旗状摆动], size: 7pt)
  // 高压区标注
  draw.circle(P(620, 270), radius: 4 * u, fill: ink, stroke: none)
  pl(((620, 270), (510, 460)), stroke: st(ink, 0.8pt))
  txt(520, 480, [高压], size: 7pt, anchor: "west")
  // 低压区标注
  draw.circle(P(1075, 360), radius: 4 * u, fill: ink, stroke: none)
  pl(((1075, 360), (1050, 465)), stroke: st(ink, 0.8pt))
  txt(1030, 520, [低压], size: 7pt, anchor: "west")

  // ================= 下半：俯视图 =================
  // 左侧圆柱杆
  draw.circle(P(272, 565), radius: 26 * u, fill: white, stroke: st(ink, 1.2pt))
  rect(262, 590, 312, 1440, fill: white, stroke: st(ink, 1.0pt))
  pl(((250, 620), (320, 620)), stroke: st(ink, 1.0pt))
  pl(((250, 1260), (320, 1260)), stroke: st(ink, 1.0pt))
  // 薄片上下边界（波动）
  let top = ((320, 625), (430, 590), (560, 580), (680, 595), (840, 635), (980, 650),
    (1120, 640), (1230, 660), (1290, 670))
  let bot = ((320, 1250), (440, 1275), (580, 1265), (730, 1240), (880, 1260), (1030, 1285),
    (1190, 1295), (1290, 1280))
  curve(top, stroke: st(ink, 1.4pt))
  curve(bot, stroke: st(ink, 1.4pt))
  // 右边缘
  pl(((1290, 670), (1285, 1280)), stroke: st(ink, 1.4pt))
  // 薄片内部散点与细流线
  for i in range(0, 70) {
    let xx = 450 + 13 * calc.rem(i, 55)
    let yy = 680 + 9 * calc.quo(i, 55) + 25 * calc.sin(xx * 0.01)
    pl(((xx, yy), (xx + 5, yy - 8)), stroke: st(ink, 0.45pt))
  }
  // 内部短曲线
  for (xx, yy, ll) in ((560, 800, 130), (650, 900, 150), (780, 730, 160), (900, 800, 150),
    (1020, 850, 140), (1130, 1010, 100), (1180, 760, 90), (820, 1050, 160)) {
    pl(((xx, yy), (xx + ll * 0.5, yy + 8), (xx + ll, yy - 4)), stroke: st(ink, 0.5pt))
  }
  // 指向薄片的箭头（左上）
  arr((670, 585), (610, 640), t: 0.9pt)
  arr((1220, 645), (1140, 700), t: 0.9pt)

  // 底部 λ_H/2 标注
  pl(((695, 1330), (695, 1470)), stroke: st(ink, 0.8pt))
  pl(((1145, 1330), (1145, 1470)), stroke: st(ink, 0.8pt))
  arr((695, 1440), (1145, 1440), t: 0.9pt, both: true)
  txt(910, 1425, [$lambda_H \/ 2$], size: 8pt)
})
