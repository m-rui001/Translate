// =====================================================================
// 图 16.10 —— 肺内 CO2 的重新形成（CeTZ 手绘矢量重绘）
// 原图：figures/fig16.10.png（1500×806 px）
// 红细胞内：Haldane 效应（Hb 与 O2 结合后释放 H+）与氯离子转移（Cl⁻ 交换 HCO3⁻）。
// 反应链：CO2 + H2O ⇌ H2CO3 ⇌ H+ + HCO3⁻；HCO3⁻ 经阴离子交换体与 Cl⁻ 反向转运出胞，
// 在肺毛细血管中被置换为 CO2 呼出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 806
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#111111")
#let MAR = rgb("#5c2420")
#let TAN = rgb("#9a7a58")

#let t(x, y, body, size: 12pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}

// 生成旋转椭圆点列（中心 cx,cy，半轴 a,b，倾角 deg）
#let ellipse(cx, cy, a, b, deg, n: 90) = {
  let th = deg * calc.pi / 180
  let out = ()
  for i in range(n + 1) {
    let s = 2 * calc.pi * i / n
    let ex = a * calc.cos(s)
    let ey = b * calc.sin(s)
    out.push((cx + ex * calc.cos(th) - ey * calc.sin(th), cy + ex * calc.sin(th) + ey * calc.cos(th)))
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 红细胞（斜椭圆，径向渐变着色）----------
  let rbc = ellipse(865, 400, 445, 360, -27)
  draw.line(
    ..rbc.map(p => P(p.at(0), p.at(1))),
    fill: gradient.radial(rgb("#f2a3a3"), rgb("#c44747"), rgb("#7a2323"), center: (55%, 35%), radius: 70%),
    stroke: 1pt + rgb("#a85a5a"),
  )

  // ---------- 溶解的 CO2（小棕点）----------
  for (x, y) in ((610, 150), (710, 95)) {
    draw.circle(P(x, y), radius: 12 * u, fill: TAN, stroke: none)
  }

  // ---------- 血红蛋白四聚体（四个亚基 + 两个血红素棕点）----------
  for (x, y) in ((848, 172), (892, 172), (848, 218), (892, 218)) {
    draw.circle(P(x, y), radius: 25 * u, fill: MAR, stroke: none)
  }
  for (x, y) in ((878, 172), (878, 218)) {
    draw.circle(P(x, y), radius: 11 * u, fill: TAN, stroke: none)
  }

  // ---------- 白色指示箭头（由 Hb 指向 H+）----------
  draw.line(P(932, 255), P(1018, 352), stroke: (paint: white, thickness: 2.2pt), mark: (end: (symbol: ">", fill: white)))

  // ---------- CO2 圆圈（左入口）----------
  draw.circle(P(548, 374), radius: 47 * u, fill: white, stroke: 1.8pt + INK)
  t(548, 376, [CO#sub[2]], size: 10.5pt, fill: INK, weight: "bold")

  // ---------- 反应链（白色粗体）----------
  t(616, 378, [+], size: 8.5pt, fill: white, weight: "bold")
  t(688, 376, [H#sub[2]O], size: 8.5pt, fill: white, weight: "bold")
  // ↔ H2O 与 H2CO3
  draw.line(P(738, 370), P(798, 370), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  draw.line(P(798, 382), P(738, 382), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  t(875, 376, [H#sub[2]CO#sub[3]], size: 8.5pt, fill: white, weight: "bold")
  // ↔ H2CO3 与 H+
  draw.line(P(932, 370), P(990, 370), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  draw.line(P(990, 382), P(932, 382), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  t(1025, 376, [H#super[+]], size: 8.5pt, fill: white, weight: "bold")
  // ↔ H+ 与 HCO3-
  draw.line(P(1034, 370), P(1090, 370), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  draw.line(P(1090, 382), P(1034, 382), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  t(1148, 376, [HCO#sub[3]#super[−]], size: 8.5pt, fill: white, weight: "bold")

  // ---------- 跨膜交换（右上）----------
  // Cl- 入胞（白色圆）
  draw.circle(P(1140, 215), radius: 42 * u, fill: white, stroke: 1.8pt + INK)
  t(1140, 217, [Cl#super[−]], size: 10.5pt, fill: INK, weight: "bold")
  // 灰色小圆（代表转运中的 HCO3-）
  draw.circle(P(1300, 150), radius: 28 * u, fill: rgb("#9a9a9a"), stroke: none)
  // 双向箭头（粗黑）
  draw.line(P(1222, 150), P(1300, 98), stroke: (paint: INK, thickness: 2.6pt), mark: (end: (symbol: ">", fill: INK)))
  draw.line(P(1258, 226), P(1338, 182), stroke: (paint: INK, thickness: 2.6pt), mark: (end: (symbol: ">", fill: INK)))
  // 胞外 HCO3- 圆圈
  draw.circle(P(1440, 120), radius: 44 * u, fill: white, stroke: 1.8pt + INK)
  t(1440, 122, [HCO#sub[3]#super[−]], size: 8.5pt, fill: INK, weight: "bold")

  // ---------- 左侧文字说明 ----------
  t(10, 160, [霍尔丹效应], size: 8.5pt, anchor: "west", weight: "bold")
  t(40, 214, [•   血红蛋白结合氧后无], size: 7.5pt, anchor: "west")
  t(40, 244, [更易结合质子], size: 7.5pt, anchor: "west")
  t(10, 330, [氯离子转移], size: 8.5pt, anchor: "west", weight: "bold")
  t(40, 384, [•   反向和碳酸氢盐], size: 7.5pt, anchor: "west")
  t(40, 414, [重新进入细胞], size: 7.5pt, anchor: "west")
})
