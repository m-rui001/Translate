// ============================================================
//  图：痒觉转导（FoN_OER_27-12_Itch-Transduction，1281x593）
//  肥大细胞释放组胺作用于 H1 受体，或非组胺致痒原作用于 Mrgpr；
//  经 TRPV1 / TRPA1 及电压门控钠通道使 C 纤维去极化。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 593 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 593), fill: white, stroke: none)

  // ---------- 肥大细胞（左上，青绿色不规则形） ----------
  draw.circle(P(260, 125), radius: 0.55, fill: rgb("#8ac8c0"), stroke: 1.8pt + black)
  draw.circle(P(245, 115), radius: 0.20, fill: rgb("#5a9a92"), stroke: 1pt + black)
  T(P(260, 205), [肥大细胞], size: 11pt)
  // 组胺箭头
  ARR(P(310, 120), P(430, 130), stroke: 1.6pt + black, scale: 0.5)
  T(P(380, 100), [组胺], size: 11pt)

  // ---------- C 纤维终末轮廓（下方囊袋） ----------
  // 上部膜（水平），下部变细为轴突
  draw.line(P(340, 190), P(600, 190), stroke: 2pt + black)
  draw.line(P(600, 190), P(620, 260), stroke: 2pt + black)
  draw.line(P(620, 260), P(610, 390), stroke: 2pt + black)
  draw.line(P(610, 390), P(560, 450), stroke: 2pt + black)
  draw.line(P(560, 450), P(440, 450), stroke: 2pt + black)
  draw.line(P(440, 450), P(390, 390), stroke: 2pt + black)
  draw.line(P(390, 390), P(380, 260), stroke: 2pt + black)
  draw.line(P(380, 260), P(340, 190), stroke: 2pt + black)
  // 轴突（底部 C fiber）
  draw.line(P(500, 450), P(500, 530), stroke: 2pt + black)
  ARR(P(500, 530), P(500, 570), stroke: 1.6pt + black, scale: 0.5)
  T(P(525, 545), [C 纤维], size: 11pt, anchor: "start")

  // ---------- 膜上受体/通道 ----------
  // H1 受体（粉色小椭圆）
  draw.circle(P(430, 195), radius: (26 * u, 12 * u), fill: rgb("#f0a0c0"), stroke: 1.4pt + black)
  T(P(430, 165), [H1], size: 10pt)
  // Mrgpr（橙色）
  draw.circle(P(545, 195), radius: (24 * u, 12 * u), fill: rgb("#f0b050"), stroke: 1.4pt + black)
  T(P(545, 165), [Mrgpr], size: 10pt)
  T(P(500, 95), [非组胺], size: 11pt)
  T(P(500, 125), [致痒原], size: 11pt)
  ARR(P(540, 140), P(545, 178), stroke: 1.4pt + black, scale: 0.4)
  // TRPV1（左侧通道）
  draw.rect(P(365, 280), P(400, 330), fill: rgb("#8a8ad0"), stroke: 1.4pt + black, radius: 0.06)
  T(P(270, 305), [TRPV1], size: 11pt, anchor: "end")
  // TRPA1（右侧通道）
  draw.rect(P(600, 280), P(635, 330), fill: rgb("#8a8ad0"), stroke: 1.4pt + black, radius: 0.06)
  T(P(660, 305), [TRPA1], size: 11pt, anchor: "start")
  // 电压门控钠通道（左下方，两侧小通道）
  for s in (-1, 1) {
    draw.rect(P(500 + s * 85 - 16, 355), P(500 + s * 85 + 16, 385), fill: rgb("#8a8ad0"), stroke: 1.4pt + black, radius: 0.05)
  }
  T(P(330, 390), [电压门控], size: 11pt, anchor: "end")
  T(P(330, 420), [钠通道], size: 11pt, anchor: "end")

  // 胞内离子（Na+ 蓝色、Ca2+ 紫色）
  for (x, y) in ((460, 240), (520, 245), (480, 280), (545, 290), (440, 330), (560, 350), (470, 390), (530, 400), (500, 360)) {
    draw.circle(P(x, y), radius: 0.075, fill: rgb("#3f6fc8"), stroke: 0.8pt + DBLUE)
  }
  T(P(480, 235), [Na#super[+]], size: 10pt)
  T(P(500, 300), [Ca#super[2+]], size: 10pt)
  T(P(500, 420), [Na], size: 10pt)
  // 下行箭头（进入细胞）
  ARR(P(430, 210), P(460, 240), stroke: 1.4pt + black, scale: 0.4)
  ARR(P(560, 210), P(545, 240), stroke: 1.4pt + black, scale: 0.4)
})
