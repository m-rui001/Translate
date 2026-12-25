// =====================================================================
// 图 16.9 —— 组织处碳酸氢盐的形成（CeTZ 手绘矢量重绘）
// 原图：figures/fig16.9.png（1500×806 px）
// 红细胞内：Haldane 效应（去氧 Hb 是更好的质子受体，利于在组织处装载 CO2）
// 与氯离子转移（HCO3⁻ 被泵出细胞，与 Cl⁻ 交换进入）。
// 反应链：CO2 + H2O ⇌ H2CO3 ⇌ H+ + HCO3⁻。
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

  // ---------- 血红蛋白四聚体（去氧：右下亚基为空位白圈）----------
  for (x, y) in ((892, 168), (942, 168), (892, 222)) {
    draw.circle(P(x, y), radius: 28 * u, fill: MAR, stroke: none)
  }
  draw.circle(P(942, 222), radius: 28 * u, fill: MAR, stroke: none)
  for (x, y) in ((892, 168), (942, 168), (942, 222)) {
    draw.circle(P(x, y), radius: 13 * u, fill: TAN, stroke: none)
  }
  draw.circle(P(892, 222), radius: 13 * u, fill: white, stroke: none)

  // ---------- 白色指示箭头（由 H+ 指向 Hb）----------
  draw.line(P(1012, 382), P(946, 288), stroke: (paint: white, thickness: 2.2pt), mark: (end: (symbol: ">", fill: white)))

  // ---------- 胞外 CO2 圆圈 ----------
  draw.circle(P(578, 122), radius: 47 * u, fill: white, stroke: 1.8pt + INK)
  t(578, 124, [CO#sub[2]], size: 10.5pt, fill: INK, weight: "bold")

  // ---------- 反应链（白色粗体）----------
  t(624, 405, [+], size: 8.5pt, fill: white, weight: "bold")
  t(688, 403, [H#sub[2]O], size: 8.5pt, fill: white, weight: "bold")
  // ↔ H2O 与 H2CO3
  draw.line(P(738, 397), P(798, 397), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  draw.line(P(798, 409), P(738, 409), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  t(875, 403, [H#sub[2]CO#sub[3]], size: 8.5pt, fill: white, weight: "bold")
  // ↔ H2CO3 与 H+
  draw.line(P(932, 397), P(990, 397), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  draw.line(P(990, 409), P(932, 409), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  t(1012, 403, [H#super[+]], size: 8.5pt, fill: white, weight: "bold")
  // ↔ H+ 与 HCO3-
  draw.line(P(1034, 397), P(1090, 397), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  draw.line(P(1090, 409), P(1034, 409), stroke: (paint: white, thickness: 2pt), mark: (end: (symbol: ">", fill: white)))
  t(1148, 403, [HCO#sub[3]#super[−]], size: 8.5pt, fill: white, weight: "bold")

  // ---------- 跨膜交换（右上）----------
  // Cl- 在胞外（右上圆圈）
  draw.circle(P(1408, 60), radius: 44 * u, fill: white, stroke: 1.8pt + INK)
  t(1408, 62, [Cl#super[−]], size: 10pt, fill: INK, weight: "bold")
  // 灰色小圆（代表被泵出的 HCO3-）
  draw.circle(P(1295, 170), radius: 28 * u, fill: rgb("#9a9a9a"), stroke: none)
  // 双向箭头（粗黑）：上箭头向内，下箭头向外
  draw.line(P(1320, 120), P(1238, 158), stroke: (paint: INK, thickness: 2.6pt), mark: (end: (symbol: ">", fill: INK)))
  draw.line(P(1262, 228), P(1348, 184), stroke: (paint: INK, thickness: 2.6pt), mark: (end: (symbol: ">", fill: INK)))

  // ---------- 左侧文字说明 ----------
  t(10, 140, [霍尔丹效应], size: 8.5pt, anchor: "west", weight: "bold")
  t(110, 182, [•   脱氧血红蛋白更易质子], size: 7.5pt, anchor: "west")
  t(110, 214, [比氧合血红蛋白更易接受质子], size: 7.5pt, anchor: "west")
  t(110, 258, [•   Helps load CO#sub[2] at tissue, and], size: 7.5pt, anchor: "west")
  t(110, 290, [dump CO#sub[2] in the lungs], size: 7.5pt, anchor: "west")
  t(10, 418, [氯离子转移], size: 8.5pt, anchor: "west", weight: "bold")
  t(110, 460, [•   碳酸氢盐泵出出], size: 7.5pt, anchor: "west")
  t(110, 492, [与氯离子交换], size: 7.5pt, anchor: "west")
})
