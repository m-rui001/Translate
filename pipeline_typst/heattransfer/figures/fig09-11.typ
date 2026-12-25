// =====================================================================
// 图 9.11 —— 大平板加热器上的汽柱射流构型与射流壁面的不稳定性
// 原图：figures/fig09-11.png（1819×930）
// 说明：左侧为典型射流构型（加热器、汽柱、周围液体），
//       右侧虚线框内为射流壁面不稳定的细节。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1819
#let H = 930
#let wcm = 15.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 加热器底板 =================
  rect(95, 615, 1200, 700, fill: white, stroke: st(ink, 1.3pt))
  for i in range(0, 32) {
    let xx = 110 + i * 34
    pl(((xx, 695), (xx + 55, 620)), stroke: st(ink, 0.7pt))
  }
  txt(600, 665, [加热器], size: 6.4pt)
  txt(600, 760, [典型射流构型], size: 6.4pt)

  // ================= 液体区与汽柱 =================
  // 大液面（顶边为不规则波浪，内部散点）
  pl(((60, 500), (120, 500), (180, 520), (250, 500), (360, 505), (520, 500), (700, 520),
    (900, 505), (1080, 510), (1220, 500)), stroke: st(ink, 0.8pt))
  // 汽柱（左）：不规则边界
  let jet1 = ((330, 540), (310, 430), (275, 330), (300, 200), (330, 110), (400, 105),
    (440, 190), (450, 320), (470, 420), (440, 520), (400, 555))
  pl(jet1, fill: white, stroke: st(ink, 1.4pt), close: true)
  txt(380, 470, [蒸气], size: 6pt)
  txt(380, 510, [射流], size: 6pt)
  // 汽柱（右，虚线框标出）
  let jet2 = ((870, 530), (855, 420), (890, 330), (870, 240), (890, 150), (950, 120),
    (1010, 165), (1030, 280), (1045, 390), (1020, 480), (990, 530))
  pl(jet2, fill: white, stroke: st(ink, 1.4pt), close: true)
  txt(960, 430, [蒸气], size: 6pt)
  txt(960, 470, [射流], size: 6pt)
  // 周围液体（中间两条汽柱之间）
  txt(700, 360, [周围], size: 6pt)
  txt(700, 400, [液体], size: 6pt)
  // 左侧 Surrounding liquid
  txt(100, 445, [周围], size: 6pt)
  txt(100, 485, [液体], size: 6pt)
  // 液体区内部水平短纹
  for (xx, yy, ll) in ((130, 200, 90), (120, 340, 95), (140, 560, 80), (520, 200, 70),
    (560, 300, 65), (600, 470, 80), (700, 540, 60), (1100, 200, 70), (1120, 330, 70),
    (1160, 420, 75), (800, 210, 50), (820, 560, 50)) {
    pl(((xx, yy), (xx + ll, yy + 2), (xx + ll * 0.55, yy + 10)), stroke: st(ink, 0.55pt))
  }
  // 周围液体散点
  for i in range(0, 45) {
    let xx = 470 + 17 * calc.rem(i, 25)
    let yy = 180 + 14 * calc.quo(i, 25) + 6 * calc.sin(i * 1.7)
    draw.circle(P(xx, yy), radius: 0.6pt, fill: ink, stroke: none)
  }
  // 虚线框（右侧汽柱，对应右图）
  pl(((830, 140), (1080, 140), (1080, 560), (830, 560)), stroke: st(ink, 0.9pt, dash: (8pt, 5pt)), close: true)

  // λ_d1/4 标注
  pl(((150, 270), (430, 270)), stroke: st(ink, 0.9pt))
  arr((430, 310), (150, 310), t: 0.9pt)
  txt(150, 235, [$lambda_(d 1)$], size: 7pt)
  pl(((150, 245), (195, 245)), stroke: st(ink, 0.9pt))
  txt(148, 300, [$\/ 4$], size: 7pt)
  txt(150, 360, [$approx$], size: 6.5pt)

  // 从虚线框指向右侧细节图的粗箭头
  arr((1090, 300), (1330, 325), t: 2.2pt, scale: 0.8)

  // ================= 右侧细节图（虚线框） =================
  pl(((1350, 50), (1750, 50), (1750, 800), (1350, 800)), stroke: st(ink, 1.1pt, dash: (12pt, 7pt)), close: true)
  // 射流壁面（两条波动的竖曲线）
  let wall = ()
  for i in range(0, 40) {
    let yy = 130 + i * 15
    let xx = 1610 + 38 * calc.sin(yy * 0.018 - 0.5)
    wall.push((xx, yy))
  }
  pl(wall, stroke: st(ink, 1.4pt))
  // 壁面内侧细纹
  for i in range(0, 9) {
    let yy = 160 + i * 50
    let xx = 1610 + 38 * calc.sin(yy * 0.018 - 0.5)
    pl(((xx - 45, yy), (xx - 15, yy + 12)), stroke: st(ink, 0.5pt))
  }
  // σ 箭头（上下各一）
  arr((1610, 120), (1610, 60), t: 0.9pt)
  txt(1610, 45, [$sigma$], size: 7pt)
  arr((1610, 690), (1610, 640), t: 0.9pt)
  txt(1610, 720, [$sigma$], size: 7pt)
  // λ_H 竖直尺寸线
  pl(((1710, 115), (1680, 115)), stroke: st(ink, 0.8pt))
  pl(((1710, 610), (1680, 610)), stroke: st(ink, 0.8pt))
  arr((1710, 115), (1710, 610), t: 0.9pt, both: true)
  txt(1750, 360, [$lambda_H$], size: 7pt)
  // u_g 上升箭头
  arr((1540, 520), (1540, 230), t: 0.9pt)
  txt(1520, 560, [$u_g$], size: 7pt)
  // ρ_g 与 ρ_f
  txt(1430, 230, [$rho_g$], size: 7pt)
  txt(1650, 440, [$rho_f$], size: 7pt)
  // 散点
  for i in range(0, 30) {
    let xx = 1380 + 14 * calc.rem(i, 22)
    let yy = 90 + 9 * calc.quo(i, 22) + 5 * calc.sin(i * 2.3)
    draw.circle(P(xx, yy), radius: 0.6pt, fill: ink, stroke: none)
  }
  // 图注
  txt(1550, 880, [射流壁], size: 6.4pt)
  txt(1550, 915, [不稳定性细节], size: 6.4pt)

  // 图中标注文字（Surrounding liquid 右侧）
  txt(670, 240, [周围], size: 6pt)
})
