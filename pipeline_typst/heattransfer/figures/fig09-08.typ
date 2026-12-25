// =====================================================================
// 图 9.8 —— Taylor 不稳定性：倒置蜂蜜罐与冷水管下表面的冷凝液膜
// 原图：figures/fig09-08.png（1356×1535）
// 说明：a 为倒置蜂蜜罐中蜂蜜自由表面的 Taylor 不稳定性；
//       b 为冷水管下表面凝结水膜的 Taylor 不稳定性（λ_d 为最危险波长）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1356
#let H = 1535
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

#let honey = rgb("#f2e27a")
#let water = rgb("#dceaf5")
#let lid = rgb("#b9b9b9")
#let dark = rgb("#1f1f1f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a. 倒置蜂蜜罐 =================
  // 左侧正立罐
  rect(215, 120, 500, 535, fill: white, stroke: st(ink, 1.2pt), radius: 18pt)
  rect(230, 355, 485, 520, fill: honey, stroke: none)
  // 蜂蜜中散点
  for i in range(0, 30) {
    draw.circle(P(245 + 12 * calc.rem(i, 10), 370 + 22 * calc.quo(i, 10)), radius: 0.7pt, fill: dark, stroke: none)
  }
  // 左侧玻璃高光
  pl(((240, 160), (240, 330)), stroke: st(ink, 0.6pt, dash: (4pt, 3pt)))
  // 黑色罐盖（带螺纹）
  rect(205, 70, 510, 135, fill: lid, stroke: st(ink, 1.2pt), radius: 6pt)
  for y in (82, 96, 110, 124) {
    pl(((210, y), (505, y)), stroke: st(ink, 0.7pt))
  }
  // 罐颈
  pl(((235, 135), (235, 165)), stroke: st(ink, 1.0pt))
  pl(((480, 135), (480, 165)), stroke: st(ink, 1.0pt))
  txt(352, 255, [蜂蜜], size: 11pt, weight: "bold")

  // 重力加速度箭头
  arr((665, 115), (665, 430), t: 1.0pt)
  txt(688, 250, [$g$], size: 7pt)

  // 右侧倒置罐（瓶口朝下）
  rect(805, 60, 1135, 470, fill: white, stroke: st(ink, 1.2pt), radius: 18pt)
  // 罐内黄色蜂蜜（占据上部，自由表面倾斜弯曲）
  let surf = ((820, 80), (1120, 80), (1120, 150), (1070, 195), (1000, 190), (930, 130),
    (875, 115), (830, 130))
  pl(surf, fill: honey, stroke: st(ink, 0.9pt), close: true)
  // 表面附近黑色阴影（示意界面波动）
  let shadow = ((820, 80), (900, 80), (950, 150), (900, 240), (860, 300), (825, 315), (820, 315))
  pl(shadow, fill: rgb("#2a2a2a"), stroke: none, close: true)
  for i in range(0, 40) {
    draw.circle(P(830 + 7 * calc.rem(i, 20), 90 + 9 * calc.quo(i, 20)), radius: 0.8pt, fill: white, stroke: none)
  }
  // 倒置的 HONEY（旋转 180°）
  txt(985, 300, rotate(180deg, reflow: true)[蜂蜜], size: 10pt, weight: "bold")
  // 倒置罐盖（底部）
  rect(835, 470, 1105, 575, fill: lid, stroke: st(ink, 1.2pt), radius: 6pt)
  for y in (485, 500, 515, 530, 545, 560) {
    pl(((840, y), (1100, y)), stroke: st(ink, 0.7pt))
  }
  pl(((860, 440), (860, 470)), stroke: st(ink, 1.0pt))
  pl(((1080, 440), (1080, 470)), stroke: st(ink, 1.0pt))

  // 图注 a
  txt(190, 625, [a. 倒置蜂蜜罐中蜂蜜表面的 Taylor 不稳定性], size: 7.2pt, anchor: "west")
  txt(190, 665, [], size: 7.2pt, anchor: "west")

  // ================= b. 冷水管下表面的凝结水膜 =================
  // 管体（横向长条，浅蓝色水）
  let pipe = ((155, 845), (1300, 845), (1300, 935), (1290, 1000), (1210, 1020), (1120, 1000),
    (1040, 1040), (960, 1010), (900, 1035), (840, 1000), (780, 1035), (700, 1005),
    (640, 1030), (560, 995), (480, 1035), (420, 1080), (380, 1090), (340, 1060),
    (300, 1000), (230, 980), (175, 960), (155, 920))
  pl(pipe, fill: water, stroke: st(ink, 1.2pt), close: true)
  // 左端法兰
  rect(140, 835, 175, 935, fill: white, stroke: st(ink, 1.1pt), radius: 4pt)
  // 右端法兰
  rect(1275, 835, 1310, 935, fill: white, stroke: st(ink, 1.1pt), radius: 4pt)
  // 内部虚线（水平中心线）
  pl(((200, 890), (1260, 890)), stroke: st(ink, 0.6pt, dash: (6pt, 4pt)))

  // 冷水流入口箭头
  arr((60, 890), (140, 890), t: 1.0pt)
  txt(78, 870, [冷], size: 6.5pt)
  txt(82, 910, [水], size: 6.5pt)

  // 水滴（左）
  let drop1 = ((385, 1085), (360, 1150), (365, 1215), (395, 1265), (425, 1260), (450, 1200),
    (445, 1140), (425, 1090))
  pl(drop1, fill: water, stroke: st(ink, 1.1pt), close: true)
  for i in range(0, 8) {
    draw.circle(P(380 + 8 * calc.rem(i, 4), 1140 + 15 * calc.quo(i, 4)), radius: 0.7pt, fill: ink, stroke: none)
  }
  // 液滴（中）
  circle(810, 1240, 78, fill: water, stroke: st(ink, 1.1pt))
  for i in range(0, 10) {
    draw.circle(P(780 + 10 * calc.rem(i, 5), 1215 + 12 * calc.quo(i, 5)), radius: 0.7pt, fill: ink, stroke: none)
  }
  pl(((808, 1030), (808, 1160)), stroke: st(ink, 0.8pt, dash: (5pt, 3pt)))
  // 液滴（右，从管底挂下）
  let drop3 = ((1195, 1010), (1200, 1080), (1220, 1135), (1250, 1150), (1275, 1130), (1280, 1060),
    (1265, 1015))
  pl(drop3, fill: water, stroke: st(ink, 1.1pt), close: true)

  txt(515, 1105, [（湿空气）], size: 6.5pt)

  // 波长尺寸标注
  for (x0, x1, lab) in ((385, 810, [$lambda_d$]), (810, 1235, [$lambda_d$])) {
    pl(((x0, 1040), (x0, 1300)), stroke: st(ink, 0.7pt, dash: (4pt, 3pt)))
    pl(((x1, 1040), (x1, 1300)), stroke: st(ink, 0.7pt, dash: (4pt, 3pt)))
    arr((x0, 1265), (x1, 1265), t: 0.9pt, both: true)
    txt((x0 + x1) / 2, 1250, lab, size: 7.5pt)
  }

  // 图注 b
  txt(20, 1380, [b. 小冷水管下表面凝结水界面的 Taylor 不稳定性], size: 7.2pt, anchor: "west")
  txt(20, 1425, [], size: 7.2pt, anchor: "west")
})
