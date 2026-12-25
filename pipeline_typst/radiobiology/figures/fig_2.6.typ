// =====================================================================
// 图 2.6 —— 质子/碳离子能量损失、 Bragg 峰、阻止本领与剂量沉积
// 原图：fig_2.6.png（1248×984 px）
// 四联图 a–d：纯 CeTZ 手绘曲线、对数/线性坐标轴、图例与标注。
// 数据曲线按原图趋势定性绘制（示意近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 984
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let dk = rgb("#2b2b7a")
#let lb = rgb("#8fc6ef")
#let gy = rgb("#888888")

// 画一条折线曲线
#let curve(xs, ys, color, th: 1.3pt, dash: none) = {
  for i in range(xs.len() - 1) {
    draw.line(P(xs.at(i), ys.at(i)), P(xs.at(i + 1), ys.at(i + 1)), stroke: (paint: color, thickness: th, dash: dash))
  }
}
// 坐标轴
#let axes(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: 1pt)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 面板 a =====================
  // 区域：x 0..570, y 0..470
  T(22, 24, [a], size: 12pt, weight: "bold", anchor: "west")
  axes(90, 400, 560, 100)
  // 横轴对数刻度 1E-4 .. ~200
  let xa = 90
  let ya = 400
  // 对数映射：x 像素 = 90 + (log10(E)-(-4))/5.3 * 470
  let pxA(E) = 90 + ((calc.log(E, base: 10) + 4) / 5.3) * 470
  let pyA(y) = 400 - ((calc.log(calc.max(y, 1e-4), base: 10) + 1) / 4) * 300
  for (E, lab) in ((1e-4, "1E-4"), (1e-3, "0.001"), (1e-2, "0.01"), (1e-1, "0.1"), (1, "1"), (10, "10"), (100, "100")) {
    draw.line(P(pxA(E), 400), P(pxA(E), 405), stroke: 1pt)
    T(pxA(E), 420, lab, size: 8pt)
  }
  for (y, lab) in ((0.1, "0.1"), (1, "1"), (10, "10"), (100, "100"), (1000, "1000")) {
    draw.line(P(85, pyA(y)), P(90, pyA(y)), stroke: 1pt)
    T(65, pyA(y), lab, size: 8pt)
  }
  T(325, 440, [E/A [MeV/u]], size: 9pt)
  draw.content(P(20, 250), text(size: 9pt, rotate(-90deg, reflow: true)[能量损失 [keV/μm]]), anchor: "center")

  // 曲线取样点（对数能量）
  let es = (1e-4, 2e-4, 5e-4, 1e-3, 2e-3, 5e-3, 1e-2, 2e-2, 5e-2, 0.1, 0.2, 0.5, 1, 2, 5, 10, 20, 50, 100, 200)
  // 质子 total（深紫）: ~10 缓慢升到 80（0.1），后下降
  let pa-tot = (11, 13, 17, 22, 28, 40, 52, 65, 78, 82, 78, 62, 45, 32, 16, 8, 3.8, 1.2, 0.45, 0.28)
  // 质子 electronic（深紫虚线）
  let pa-el = (5.5, 7, 10, 14, 19, 29, 42, 55, 71, 78, 74, 59, 43, 31, 15.5, 7.8, 3.7, 1.2, 0.44, 0.27)
  // 质子 nuclear（深紫点线）
  let pa-nu = (5.5, 6.2, 6, 5.5, 4.8, 3.8, 2.8, 2, 1.4, 1.0, 0.6, 0.25, 0.09, 0.03, 0.006, 0.002, 0.001, 0, 0, 0)
  // 碳 total（浅蓝）
  let ca-tot = (130, 135, 140, 150, 170, 230, 320, 520, 760, 900, 700, 420, 230, 120, 50, 25, 13, 4, 1.2, 0.2)
  // 碳 electronic（浅蓝虚线）
  let ca-el = (8, 13, 25, 50, 100, 200, 300, 480, 720, 850, 650, 390, 210, 110, 46, 23, 12, 3.8, 1.1, 0.19)
  // 碳 nuclear（浅蓝点线，低能端较高）
  let ca-nu = (120, 120, 115, 100, 72, 42, 20, 8, 2, 0.6, 0.15, 0.02, 0, 0, 0, 0, 0, 0, 0, 0)

  let xsa = es.map(e => pxA(e))
  curve(xsa, pa-tot.map(v => pyA(v)), dk)
  curve(xsa, pa-el.map(v => pyA(v)), dk, dash: "dashed")
  curve(xsa, pa-nu.map(v => pyA(v)), dk, dash: "dotted", th: 1pt)
  curve(xsa, ca-tot.map(v => pyA(v)), lb)
  curve(xsa, ca-el.map(v => pyA(v)), lb, dash: "dashed")
  curve(xsa, ca-nu.map(v => pyA(v)), lb, dash: "dotted", th: 1pt)

  // 图例 a（顶部框）
  draw.rect(P(190, 8), P(560, 82), fill: white, stroke: (paint: rgb("#999999"), thickness: 0.6pt))
  // 第一行
  T(202, 30, [质子：], size: 8pt, anchor: "west")
  draw.line(P(278, 30), P(308, 30), stroke: (paint: dk, thickness: 1.3pt))
  T(316, 30, [总], size: 8pt, anchor: "west")
  draw.line(P(352, 30), P(382, 30), stroke: (paint: dk, thickness: 1.3pt, dash: "dashed"))
  T(390, 30, [电子], size: 8pt, anchor: "west")
  draw.line(P(446, 30), P(476, 30), stroke: (paint: dk, thickness: 1pt, dash: "dotted"))
  T(484, 30, [核], size: 8pt, anchor: "west")
  // 第二行
  T(202, 60, [碳：], size: 8pt, anchor: "west")
  draw.line(P(278, 60), P(308, 60), stroke: (paint: lb, thickness: 1.3pt))
  T(316, 60, [总], size: 8pt, anchor: "west")
  draw.line(P(352, 60), P(382, 60), stroke: (paint: lb, thickness: 1.3pt, dash: "dashed"))
  T(390, 60, [电子], size: 8pt, anchor: "west")
  draw.line(P(446, 60), P(476, 60), stroke: (paint: lb, thickness: 1pt, dash: "dotted"))
  T(484, 60, [核], size: 8pt, anchor: "west")

  // ===================== 面板 b =====================
  T(600, 24, [b], size: 12pt, weight: "bold", anchor: "west")
  axes(650, 430, 1090, 80)
  T(870, 470, [路径长度 [mm]], size: 9pt)
  draw.content(P(606, 220), text(size: 9pt, rotate(-90deg, reflow: true)[能量损失 [keV/μm]]), anchor: "center")
  // 纵轴 0.1..1000 对数；横轴 0..300 线性
  let pxB(x) = 650 + x / 300 * 440
  let pyB(y) = 430 - ((calc.log(calc.max(y, 1e-4), base: 10) + 1) / 4.1) * 350
  for x in range(0, 301, step: 50) {
    draw.line(P(pxB(x), 430), P(pxB(x), 435), stroke: 1pt)
    T(pxB(x), 448, str(x), size: 8pt)
  }
  for (y, lab) in ((1, "1"), (10, "10"), (100, "100"), (1000, "1000")) {
    draw.line(P(645, pyB(y)), P(650, pyB(y)), stroke: 1pt)
    T(630, pyB(y), lab, size: 8pt)
  }
  // 质子曲线：先缓升，在 252 mm 处尖峰
  let xsB = (0, 30, 60, 90, 120, 150, 180, 210, 230, 240, 246, 250, 252, 253, 254, 256, 270, 300)
  let prB = (0.42, 0.45, 0.49, 0.53, 0.58, 0.64, 0.72, 0.85, 1.0, 1.2, 1.5, 2.0, 6, 85, 20, 3, 0.2, 0.1)
  let cbB = (11, 11.4, 11.8, 12.3, 12.9, 13.7, 14.8, 16.5, 19, 22, 28, 45, 900, 120, 25, 7, 2.5, 1.5)
  curve(xsB.map(x => pxB(x)), prB.map(y => pyB(y)), dk)
  curve(xsB.map(x => pxB(x)), cbB.map(y => pyB(y)), lb)
  // 图例 b
  draw.rect(P(658, 10), P(1010, 72), fill: white, stroke: (paint: rgb("#999999"), thickness: 0.6pt))
  draw.line(P(670, 30), P(712, 30), stroke: (paint: dk, thickness: 1.3pt))
  T(722, 30, [质子 ($E_"in" = 200$ MeV)], size: 8pt, anchor: "west")
  draw.line(P(670, 58), P(712, 58), stroke: (paint: lb, thickness: 1.3pt))
  T(722, 58, [碳 ($E_"in" = 375$ MeV/u)], size: 8pt, anchor: "west")

  // ===================== 面板 c =====================
  T(22, 505, [c], size: 12pt, weight: "bold", anchor: "west")
  axes(90, 930, 560, 520)
  T(325, 970, [能量 [MeV]], size: 9pt)
  draw.content(P(22, 770), text(size: 9pt, rotate(-90deg, reflow: true)[阻止本领 [keV/μm]]), anchor: "center")
  // 双对数：x 0.01..1000, y 1E-4..~3
  let pxC(E) = 90 + ((calc.log(E, base: 10) + 2) / 5) * 470
  let pyC(y) = 930 - ((calc.log(calc.max(y, 1e-4), base: 10) + 4) / 4.5) * 369
  for (E, lab) in ((0.01, "0.01"), (0.1, "0.1"), (1, "1"), (10, "10"), (100, "100"), (1000, "1000")) {
    draw.line(P(pxC(E), 930), P(pxC(E), 935), stroke: 1pt)
    T(pxC(E), 950, lab, size: 8pt)
  }
  for (y, lab) in ((0.0001, "1E-4"), (0.001, "0.001"), (0.01, "0.01"), (0.1, "0.1"), (1, "1"), (10, "10")) {
    draw.line(P(85, pyC(y)), P(90, pyC(y)), stroke: 1pt)
    T(65, pyC(y), lab, size: 8pt)
  }
  let esC = (0.01, 0.02, 0.05, 0.1, 0.2, 0.5, 1, 2, 5, 10, 20, 50, 100, 200, 500, 1000)
  // 总阻止本领（深紫实线）U 形
  let totC = (1.8, 1.1, 0.6, 0.38, 0.27, 0.19, 0.171, 0.17, 0.176, 0.19, 0.215, 0.29, 0.42, 0.64, 1.3, 2.6)
  // 碰撞阻止本领（虚线）平台
  let colC = (0.02, 0.025, 0.04, 0.07, 0.12, 0.18, 0.19, 0.195, 0.198, 0.2, 0.202, 0.205, 0.21, 0.212, 0.215, 0.218)
  // 辐射阻止本领（点线）
  let radC = (0.0004, 0.0004, 0.00045, 0.0005, 0.0006, 0.0008, 0.0011, 0.0015, 0.0025, 0.004, 0.007, 0.017, 0.04, 0.1, 0.45, 1.5)
  curve(esC.map(e => pxC(e)), totC.map(v => pyC(v)), dk)
  curve(esC.map(e => pxC(e)), colC.map(v => pyC(v)), dk, dash: "dashed")
  curve(esC.map(e => pxC(e)), radC.map(v => pyC(v)), dk, dash: "dotted")

  // 图例 c（右下框）
  draw.rect(P(318, 830), P(552, 915), fill: white, stroke: (paint: rgb("#888888"), thickness: 0.6pt))
  draw.line(P(330, 850), P(366, 850), stroke: (paint: dk, thickness: 1.3pt, dash: "dashed"))
  T(374, 850, [碰撞阻止本领 $S_"col"$], size: 8pt, anchor: "west")
  draw.line(P(330, 876), P(366, 876), stroke: (paint: dk, thickness: 1pt, dash: "dotted"))
  T(374, 876, [辐射阻止本领 $S_"rad"$], size: 8pt, anchor: "west")
  draw.line(P(330, 902), P(366, 902), stroke: (paint: dk, thickness: 1.3pt))
  T(374, 902, [总阻止本领 $S_"tot"$], size: 8pt, anchor: "west")

  // ===================== 面板 d =====================
  T(600, 505, [d], size: 12pt, weight: "bold", anchor: "west")
  axes(650, 920, 1090, 520)
  T(870, 964, [深度 [cm]], size: 9pt)
  draw.content(P(606, 740), text(size: 9pt, rotate(-90deg, reflow: true)[脂肪组织中的剂量沉积 [MeV/cm]]), anchor: "center")
  let pxD(x) = 650 + x / 80 * 440
  let pyD(y) = 920 - y / 2.6 * 390
  for x in range(0, 81, step: 10) {
    draw.line(P(pxD(x), 920), P(pxD(x), 925), stroke: 1pt)
    T(pxD(x), 940, str(x), size: 8pt)
  }
  for y in range(0, 3) {
    draw.line(P(645, pyD(y)), P(650, pyD(y)), stroke: 1pt)
    T(630, pyD(y), str(y), size: 8pt)
  }
  // 150 MeV 电子（实线）
  let xsD = (0, 2, 4, 6, 8, 10, 13, 16, 20, 25, 30, 36, 42, 48, 55, 62, 70, 80)
  let e150 = (1.65, 1.85, 2.0, 2.12, 2.2, 2.28, 2.36, 2.42, 2.45, 2.42, 2.28, 1.95, 1.55, 1.15, 0.75, 0.45, 0.25, 0.17)
  let e20 = (1.75, 1.95, 2.08, 2.12, 2.05, 1.85, 1.6, 1.25, 0.85, 0.45, 0.22, 0.08, 0.02, 0, 0, 0, 0, 0)
  curve(xsD.map(x => pxD(x)), e150.map(y => pyD(y)), black, th: 1.5pt)
  curve(xsD.map(x => pxD(x)), e20.map(y => pyD(y)), black, th: 1.5pt, dash: "dashed")
  // 图例 d
  draw.line(P(850, 540), P(900, 540), stroke: (paint: black, thickness: 1.5pt))
  T(910, 540, [150 MeV 电子], size: 8pt, anchor: "west")
  draw.line(P(850, 562), P(900, 562), stroke: (paint: black, thickness: 1.5pt, dash: "dashed"))
  T(910, 562, [20 MeV 电子], size: 8pt, anchor: "west")
})
