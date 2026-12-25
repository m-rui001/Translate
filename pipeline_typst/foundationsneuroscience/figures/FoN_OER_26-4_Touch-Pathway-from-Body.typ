// ============================================================
//  图：来自躯体的触觉通路（FoN_OER_26-4_Touch-Pathway-from-Body，1281x~750）
//  左侧人体示感觉神经元与背根神经节；右侧依次为腰髓（A）、颈髓（B）、
//  延髓尾端内侧丘系交叉（C）、丘脑腹后外侧核与躯体感觉皮层（D）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 750 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 简化人体（正面）
#let body-simple(cx) = {
  let oc = 1.6pt + black
  draw.circle(P(cx, 95), radius: 38 * u, fill: white, stroke: oc)
  draw.line(P(cx - 15, 130), P(cx - 18, 160), stroke: oc)
  draw.line(P(cx + 15, 130), P(cx + 18, 160), stroke: oc)
  draw.line(..(P(cx - 18, 160), P(cx - 62, 185), P(cx - 66, 300), P(cx - 58, 430), P(cx - 30, 460), P(cx + 30, 460), P(cx + 58, 430), P(cx + 66, 300), P(cx + 62, 185), P(cx + 18, 160)), close: true, fill: white, stroke: oc)
  draw.line(..(P(cx - 62, 185), P(cx - 95, 250), P(cx - 105, 360), P(cx - 90, 410), P(cx - 75, 400), P(cx - 82, 300), P(cx - 66, 230)), close: true, fill: white, stroke: oc)
  draw.line(..(P(cx + 62, 185), P(cx + 95, 250), P(cx + 105, 360), P(cx + 90, 410), P(cx + 75, 400), P(cx + 82, 300), P(cx + 66, 230)), close: true, fill: white, stroke: oc)
  draw.line(..(P(cx - 30, 460), P(cx - 42, 560), P(cx - 36, 690), P(cx - 14, 692), P(cx - 10, 560), P(cx - 2, 470)), close: true, fill: white, stroke: oc)
  draw.line(..(P(cx + 30, 460), P(cx + 42, 560), P(cx + 36, 690), P(cx + 14, 692), P(cx + 10, 560), P(cx + 2, 470)), close: true, fill: white, stroke: oc)
}
// 脊髓横断面（小）
#let cord-small(cx, cy, r: 85) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#b9b9b9"), stroke: 1.8pt + black)
  // 灰质蝴蝶（蓝色）
  let w = r * 0.32
  let h = r * 0.45
  draw.line(..(P(cx - w, cy - h), P(cx - w * 0.2, cy - h * 0.4), P(cx, cy - h * 0.2), P(cx + w * 0.2, cy - h * 0.4), P(cx + w, cy - h), P(cx + w * 1.2, cy + h * 0.3), P(cx + w * 0.6, cy + h * 0.6), P(cx, cy + h * 0.2), P(cx - w * 0.6, cy + h * 0.6), P(cx - w * 1.2, cy + h * 0.3)), close: true, fill: rgb("#5a7a9a"), stroke: 1.4pt + black)
}
#let rcol = rgb("#c02a2a")
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 750), fill: white, stroke: none)

  // 左侧人体
  body-simple(110)
  // 感觉神经元标记（A 腰、B 颈、C 脑干、D 皮层）
  T(P(20, 440), [感觉], size: 10pt)
  T(P(20, 468), [神经元], size: 10pt)
  ARR(P(95, 430), P(120, 400), stroke: 0.9pt + black, scale: 0.4)
  T(P(115, 30), [D], size: 11pt, weight: "bold")
  T(P(60, 100), [C], size: 11pt, weight: "bold")
  T(P(130, 175), [B], size: 11pt, weight: "bold")
  T(P(115, 340), [A], size: 11pt, weight: "bold")
  // 脊髓中线
  draw.line(P(110, 140), P(110, 460), stroke: 4pt + rgb("#d8d8d8"))
  // 背根神经节（红色小圆，位于脊髓旁）
  draw.circle(P(300, 560), radius: 0.14, fill: rcol, stroke: 1pt + black)
  T(P(220, 520), [背根], size: 10pt, anchor: "end")
  T(P(220, 548), [神经节], size: 10pt, anchor: "end")
  ARR(P(230, 530), P(292, 555), stroke: 0.9pt + black, scale: 0.4)

  // ---------- A：腰髓（下方） ----------
  cord-small(320, 640, r: 75)
  T(P(320, 740), [A], size: 11pt, weight: "bold")
  T(P(345, 730), [腰段脊髓], size: 10.5pt, anchor: "start")
  T(P(345, 745), [(保持同侧)], size: 10.5pt, anchor: "start")

  // ---------- B：颈髓（中部） ----------
  cord-small(430, 465, r: 85)
  T(P(520, 555), [B], size: 11pt, weight: "bold")
  T(P(545, 545), [颈段脊髓], size: 10.5pt, anchor: "start")
  T(P(545, 560), [(保持同侧)], size: 10.5pt, anchor: "start")
  // 背柱（蓝色，上行）
  draw.line(P(430, 430), P(430, 300), stroke: 6pt + rgb("#3f6fa8"))

  // ---------- C：延髓尾端交叉（中上） ----------
  draw.circle(P(560, 330), radius: (100 * u, 70 * u), fill: rgb("#b9b9b9"), stroke: 1.8pt + black)
  // 薄束核/楔束核（两个红色小圆）
  draw.circle(P(610, 285), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.circle(P(635, 305), radius: 0.13, fill: rcol, stroke: 1pt + black)
  // 内侧丘系交叉（蓝色线条交叉）
  draw.bezier(P(610, 285), P(560, 380), P(590, 330), P(575, 360), stroke: 3pt + rgb("#3f6fa8"))
  draw.bezier(P(635, 305), P(650, 390), P(645, 350), P(650, 380), stroke: 3pt + rgb("#3f6fa8"))
  draw.line(P(560, 380), P(660, 370), stroke: 1pt + black)
  T(P(460, 285), [背索核], size: 10pt, anchor: "end")
  T(P(460, 315), [薄束核], size: 10pt, anchor: "end")
  T(P(460, 340), [楔束核], size: 10pt, anchor: "end")
  ARR(P(465, 295), P(600, 285), stroke: 0.9pt + black, scale: 0.4)
  T(P(680, 385), [C], size: 11pt, weight: "bold")
  T(P(700, 375), [尾侧延髓], size: 10.5pt, anchor: "start")
  T(P(700, 400), [(交叉)], size: 10.5pt, anchor: "start")
  // 内侧丘系标签
  T(P(930, 395), [内侧丘系], size: 10.5pt, anchor: "start")
  draw.line(P(880, 400), P(680, 360), stroke: 1.6pt + black)
  // 背柱标签
  T(P(930, 500), [背索], size: 10.5pt, anchor: "start")
  draw.line(P(880, 505), P(445, 470), stroke: 1.6pt + black)

  // ---------- D：丘脑与躯体感觉皮层（右上） ----------
  // 大脑冠状/水平剖面（米色）
  draw.circle(P(770, 160), radius: (150 * u, 130 * u), fill: rgb("#e6d2b8"), stroke: 2pt + black)
  // 脑沟
  for i in range(9) {
    let a = i * 40deg
    let x0 = 770 + calc.cos(a) * 130
    let y0 = 160 + calc.sin(a) * 110
    let x1 = 770 + calc.cos(a + 0.3rad) * 95
    let y1 = 160 + calc.sin(a + 0.3rad) * 80
    draw.bezier(P(x0, y0), P((x0 + x1) / 2 + 10, (y0 + y1) / 2 - 8), P((x0 + x1) / 2 - 10, (y0 + y1) / 2 + 8), P(x1, y1), stroke: 1.2pt + black)
  }
  // 丘脑腹后外侧核（红色圆，位于中央）与皮层（右上红点）
  draw.circle(P(790, 165), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.circle(P(870, 115), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.line(P(790, 165), P(870, 115), stroke: 2pt + black)
  T(P(940, 160), [D], size: 11pt, weight: "bold")
  T(P(960, 150), [躯体感觉皮层], size: 10.5pt, anchor: "start")
  T(P(940, 210), [腹后外侧], size: 10.5pt, anchor: "start")
  T(P(940, 235), [丘脑核团], size: 10.5pt, anchor: "start")
  ARR(P(935, 220), P(805, 170), stroke: 0.9pt + black, scale: 0.4)
  ARR(P(935, 155), P(882, 122), stroke: 0.9pt + black, scale: 0.4)
})
