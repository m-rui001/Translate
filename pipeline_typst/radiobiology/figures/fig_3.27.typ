// =====================================================================
// 图 3.27 —— Nrf2-ARE 通路、抗氧化系统与抗炎效应网络
// 原图：pipeline_typst/radiobiology/figures/fig_3.27.png（1091×1158 px）
// 上部：GSH/Trx/Prx/Catalase/SOD 清除 ROS 的氧化还原循环；
// 中部：NRF2 结合 ARE 诱导细胞保护基因表达，降低 ROS；
// 下部：抗炎效应（促炎因子下降、抗炎细胞因子上升）与 HO-1 分解血红素。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1091
#set page(width: W * 1cm, height: 1158 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(200, 40, 55)
#let c-purp = rgb(130, 75, 150)
#let c-green = rgb(120, 185, 110)
#let c-grey = rgb(110, 110, 110)
#let c-pink = rgb(225, 205, 232)
#let c-dark = rgb(100, 45, 110)
#let c-maroon = rgb(125, 40, 70)

// 灰色粗箭头
#let garrow(x0, y0, x1, y1, col: c-grey, w: 4pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + col, line-cap: "round")
  let ang = calc.atan2(y1 - y0, x1 - x0)
  let hl = 12
  let a1 = ang + 150deg
  let a2 = ang - 150deg
  draw.line(P(x1, y1), P(x1 + hl * calc.cos(a1), y1 + hl * calc.sin(a1)), stroke: w * 0.8 + col, line-cap: "round")
  draw.line(P(x1, y1), P(x1 + hl * calc.cos(a2), y1 + hl * calc.sin(a2)), stroke: w * 0.8 + col, line-cap: "round")
}
// 星形小爆发（自由基/过氧化物标记）
#let star(cx, cy, r, txt, col: c-red) = {
  let pts = ()
  for i in range(16) {
    let a = i * 22.5deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.78 }
    pts.push(P(cx + rr * calc.sin(a), cy - rr * calc.cos(a)))
  }
  draw.line(..pts, fill: white, stroke: 1.4pt + col, close: true)
  draw.content(P(cx, cy), text(size: 8pt, fill: col)[#txt], anchor: "center")
}
// 紫色粗体文本框
#let purbox(x0, y0, x1, y1, txt, size: 10pt, fill: c-pink) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: none)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: c-dark, weight: "bold")[#txt], anchor: "center")
}
// DNA 双螺旋（水平）
#let dna(x0, x1, cy, amp, col: rgb(120, 60, 150)) = {
  for ph in (0deg, 180deg) {
    let pts = ()
    for i in range(61) {
      let t = i / 60
      let x = x0 + (x1 - x0) * t
      let y = cy + amp * calc.sin(360deg * t * 3.2 + ph)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: 1.8pt + col)
  }
  for i in range(12) {
    let t = (i + 0.5) / 12
    let x = x0 + (x1 - x0) * t
    let dy = amp * calc.sin(360deg * t * 3.2)
    draw.line(P(x, cy + dy), P(x, cy - dy), stroke: 0.8pt + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1091, 1158), fill: white, stroke: none)

  // ================= 上部：ROS 清除的氧化还原循环 =================
  star(405, 40, 24, [OH•])
  star(540, 48, 24, [O₂•⁻])
  // O2•- → H2O2（SOD）
  star(470, 200, 24, [H₂O₂])
  garrow(528, 72, 478, 140)
  garrow(405, 68, 452, 170)
  draw.content(P(470, 125), text(size: 8pt, fill: c-maroon, weight: "bold")[SOD1（胞质）], anchor: "center")
  draw.content(P(492, 143), text(size: 8pt, fill: c-maroon, weight: "bold")[SOD2（线粒体）], anchor: "center")

  // 左侧 GSH 循环
  draw.content(P(320, 112), text(size: 8pt, fill: c-maroon, weight: "bold")[GSH 还原酶], anchor: "center")
  // GSH ↔ GSSG 弧形箭头
  draw.line(P(338, 175), P(360, 190), P(385, 175), stroke: 4pt + c-grey)
  draw.line(P(385, 175), P(376, 170), stroke: 4pt + c-grey)
  draw.line(P(376, 175), P(366, 195), P(342, 180), stroke: 4pt + c-grey)
  draw.content(P(322, 165), text(size: 8pt, weight: "bold")[GSH], anchor: "center")
  draw.content(P(402, 165), text(size: 8pt, weight: "bold")[GSSG], anchor: "center")
  draw.content(P(345, 278), text(size: 8pt, fill: c-maroon, weight: "bold")[GSH 过氧化物酶], anchor: "center")
  // ROOH（左）→ ROH + H2O
  star(240, 225, 22, [ROOH])
  garrow(258, 240, 268, 300)
  draw.content(P(240, 320), text(size: 8pt, weight: "bold")[ROH + H₂O], anchor: "center")
  // H2O2 → H2O（Catalase）
  garrow(470, 232, 470, 300)
  draw.content(P(470, 282), text(size: 8pt, fill: c-maroon, weight: "bold")[过氧化氢酶], anchor: "center")
  draw.content(P(470, 325), text(size: 8pt, weight: "bold")[H₂O], anchor: "center")
  // GSH 循环弧线回到 H2O2
  draw.line(P(330, 240), P(400, 210), P(440, 215), stroke: 4pt + c-grey)
  draw.line(P(360, 295), P(430, 255), stroke: 4pt + c-grey)

  // 右侧 Prx / Trx 循环
  star(645, 145, 22, [ROOH])
  garrow(660, 170, 690, 205)
  draw.content(P(795, 170), text(size: 8pt, weight: "bold")[ROH + H₂O], anchor: "center")
  draw.line(P(700, 175), P(760, 172), stroke: 2pt + c-grey)
  draw.content(P(700, 232), text(size: 8pt, fill: c-maroon, weight: "bold")[Prx 还原型], anchor: "center")
  draw.content(P(655, 308), text(size: 8pt, weight: "bold")[Prx 氧化型], anchor: "center")
  draw.line(P(680, 245), P(660, 290), stroke: 4pt + c-grey)
  draw.line(P(720, 240), P(700, 290), stroke: 4pt + c-grey)
  draw.line(P(720, 190), P(660, 240), stroke: 4pt + c-grey)
  // Prx ox ↔ Trx ox / Trx red
  draw.content(P(895, 232), text(size: 8pt, fill: c-maroon, weight: "bold")[Trx 还原型], anchor: "center")
  draw.content(P(855, 308), text(size: 8pt, weight: "bold")[Trx 氧化型], anchor: "center")
  draw.line(P(735, 270), P(780, 250), stroke: 4pt + c-grey)
  draw.line(P(780, 250), P(770, 244), stroke: 4pt + c-grey)
  draw.line(P(735, 315), P(810, 320), stroke: 4pt + c-grey)
  draw.line(P(810, 320), P(800, 326), stroke: 4pt + c-grey)
  draw.line(P(880, 250), P(850, 290), stroke: 4pt + c-grey)
  draw.line(P(905, 250), P(875, 290), stroke: 4pt + c-grey)
  draw.content(P(1005, 232), text(size: 6.5pt, fill: c-maroon, weight: "bold")[Trx R1（胞质）], anchor: "center")
  draw.content(P(1005, 258), text(size: 6.5pt, fill: c-maroon, weight: "bold")[Trx R2（线粒体）], anchor: "center")

  // ================= 中部：NRF2-ARE 诱导细胞保护基因 =================
  // DNA 与 ARE/NRF2 复合物
  dna(20, 230, 480, 20)
  draw.circle(P(70, 415), radius: (13 * u, 18 * u), fill: rgb(190, 215, 190), stroke: none)
  draw.content(P(70, 415), text(size: 7pt)[ARE], anchor: "center")
  draw.circle(P(105, 420), radius: (22 * u, 30 * u), fill: rgb(140, 85, 155), stroke: none)
  draw.content(P(105, 420), text(size: 8pt, fill: white, weight: "bold")[NRF2], anchor: "center")
  // 绿色诱导箭头
  draw.line(P(140, 445), P(215, 445), stroke: 2pt + c-green)
  draw.line(P(215, 445), P(203, 438), stroke: 2pt + c-green)
  draw.line(P(215, 445), P(203, 452), stroke: 2pt + c-green)
  draw.content(P(255, 435), text(size: 10pt)[诱导细胞保护基因表达], anchor: "mid-west")
  draw.circle(P(268, 462), radius: 4 * u, fill: black, stroke: none)
  draw.content(P(282, 462), text(size: 9pt)[SOD, CAT, GPx, GST], anchor: "mid-west")
  draw.circle(P(268, 488), radius: 4 * u, fill: black, stroke: none)
  draw.content(P(282, 488), text(size: 9pt)[GS, GR], anchor: "mid-west")
  // 底部托线
  draw.line(P(15, 512), P(900, 512), P(900, 500), stroke: 1pt + c-dark)

  // 向下箭头 → Reduction of ROS levels
  garrow(420, 520, 420, 562, col: rgb(105, 105, 105), w: 4pt)
  draw.content(P(420, 578), text(size: 11pt, fill: c-purp, weight: "bold")[降低 ROS 水平], anchor: "center")
  // 左：Decrease NFKβ
  draw.line(P(270, 582), P(150, 590), stroke: 2pt + c-grey)
  draw.line(P(150, 590), P(162, 583), stroke: 2pt + c-grey)
  draw.line(P(150, 590), P(162, 597), stroke: 2pt + c-grey)
  draw.content(P(100, 600), text(size: 11pt, fill: c-purp, weight: "bold")[降低], anchor: "center")
  draw.content(P(100, 622), text(size: 11pt, fill: c-purp, weight: "bold")[NF-κB], anchor: "center")
  // 右：OXIDATIVE STRESS PROTECTION
  draw.line(P(588, 578), P(630, 578), stroke: 2pt + c-grey)
  draw.line(P(630, 578), P(618, 571), stroke: 2pt + c-grey)
  draw.line(P(630, 578), P(618, 585), stroke: 2pt + c-grey)
  purbox(635, 562, 930, 596, [氧化应激保护], size: 11pt)
  // 向下箭头 → 抗炎效应
  garrow(420, 596, 420, 632, col: rgb(105, 105, 105), w: 4pt)
  purbox(190, 636, 650, 670, [抗炎效应], size: 12pt)

  // ================= 下部：促炎 / 抗炎因子 =================
  // 左侧弧形箭头：Decrease NFKβ → 促炎因子减少
  draw.line(P(85, 650), P(55, 700), P(60, 760), P(90, 790), stroke: 2.5pt + rgb(180, 180, 180))
  draw.line(P(90, 790), P(80, 782), stroke: 2.5pt + rgb(180, 180, 180))
  draw.line(P(90, 790), P(100, 785), stroke: 2.5pt + rgb(180, 180, 180))
  draw.content(P(45, 780), text(size: 10pt, fill: c-purp, weight: "bold")[促炎因子], anchor: "mid-west")
  draw.content(P(45, 802), text(size: 10pt, fill: c-purp, weight: "bold")[生成减少], anchor: "mid-west")
  draw.rect(P(60, 820), P(410, 870), fill: white, stroke: 1pt + rgb(150, 100, 140), radius: 12pt)
  draw.content(P(75, 834), text(size: 9pt)[↓ IL-6、TNFα 与 IL-1β], anchor: "mid-west")
  draw.content(P(75, 852), text(size: 9pt)[↓ COX-2 与 iNOS], anchor: "mid-west")

  // 右侧：抗炎细胞因子增加
  draw.content(P(700, 780), text(size: 10pt, fill: c-purp, weight: "bold")[抗炎细胞因子], anchor: "mid-west")
  draw.content(P(700, 802), text(size: 10pt, fill: c-purp, weight: "bold")[生成增加], anchor: "mid-west")
  draw.rect(P(700, 822), P(800, 858), fill: white, stroke: 1pt + rgb(150, 100, 140), radius: 12pt)
  draw.content(P(750, 840), text(size: 9pt)[↑ IL10], anchor: "center")

  // 指向抗炎效应的两个斜箭头
  garrow(230, 805, 300, 678, col: rgb(105, 105, 105), w: 4pt)
  garrow(640, 805, 560, 678, col: rgb(105, 105, 105), w: 4pt)

  // ================= 底部：HO-1 / 血红素代谢 =================
  draw.rect(P(375, 935), P(440, 968), fill: white, stroke: 1pt + c-dark, radius: 5pt)
  draw.content(P(407, 951), text(size: 10pt, fill: c-dark, weight: "bold")[HO-1], anchor: "center")
  // HO-1 向上分叉箭头
  garrow(390, 930, 330, 885, col: rgb(105, 105, 105), w: 4pt)
  garrow(430, 930, 500, 885, col: rgb(105, 105, 105), w: 4pt)
  // 血红素 → CO + Fe2+ + Biliverdin
  draw.content(P(510, 1020), text(size: 10pt)[血红素], anchor: "mid-west")
  draw.line(P(500, 1020), P(330, 1020), stroke: 1.5pt + black)
  draw.line(P(330, 1020), P(342, 1013), stroke: 1.5pt + black)
  draw.line(P(330, 1020), P(342, 1027), stroke: 1.5pt + black)
  draw.content(P(280, 1020), text(size: 10pt)[CO + Fe²⁺ + 胆绿素], anchor: "mid-east")
  // HO-1 ↓ 指向血红素
  draw.line(P(407, 970), P(480, 1012), stroke: 1.5pt + black)
  draw.line(P(480, 1012), P(467, 1008), stroke: 1.5pt + black)
  draw.line(P(480, 1012), P(470, 1020), stroke: 1.5pt + black)
  // 左下 Decrease NFKβ（由 CO/Fe2+ 引出）
  draw.line(P(150, 1020), P(90, 1020), stroke: 1.5pt + black)
  draw.content(P(40, 1010), text(size: 9pt, fill: c-purp, weight: "bold")[降低], anchor: "mid-west")
  draw.content(P(40, 1030), text(size: 9pt, fill: c-purp, weight: "bold")[NF-κB], anchor: "mid-west")
  draw.line(P(60, 990), P(35, 940), P(60, 900), P(80, 880), stroke: 2.5pt + rgb(180, 180, 180))
  draw.line(P(80, 880), P(70, 888), stroke: 2.5pt + rgb(180, 180, 180))
  draw.line(P(80, 880), P(90, 886), stroke: 2.5pt + rgb(180, 180, 180))

  // 右下：DNA-ARE-NRF2 与 ↑ HO-1 expression
  draw.line(P(470, 920), P(660, 920), P(660, 930), stroke: 1pt + black)
  draw.line(P(660, 920), P(890, 920), P(890, 940), stroke: 1pt + black)
  draw.line(P(890, 920), P(940, 920), stroke: 1pt + black)
  // 绿色框：↑ HO-1 expression（浅绿色圆角底）
  draw.rect(P(480, 950), P(650, 1010), fill: rgb(238, 245, 230), stroke: none, radius: 6pt)
  draw.content(P(565, 972), text(size: 10pt)[↑ HO-1], anchor: "center")
  draw.content(P(565, 994), text(size: 10pt)[表达], anchor: "center")
  draw.line(P(475, 975), P(425, 955), stroke: 1.5pt + black)
  draw.line(P(425, 955), P(438, 954), stroke: 1.5pt + black)
  draw.line(P(425, 955), P(433, 966), stroke: 1.5pt + black)
  // DNA 与 ARE / NRF2
  dna(715, 930, 1015, 22)
  draw.circle(P(775, 975), radius: (16 * u, 20 * u), fill: rgb(190, 215, 190), stroke: none)
  draw.content(P(775, 975), text(size: 8pt)[ARE], anchor: "center")
  draw.circle(P(830, 972), radius: (26 * u, 34 * u), fill: rgb(140, 85, 155), stroke: none)
  draw.content(P(830, 972), text(size: 9pt, fill: white, weight: "bold")[NRF2], anchor: "center")
})
