// =====================================================================
// 图 3.8 —— 四个部件成本/功率的幂律拟合（双对数坐标）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-08.png（850×695 px）
// 画面：2×2 面板，均为双对数散点+拟合带：
//   (a) I1 vs 船体长度 L (m)，I1 ∝ L^κ1；
//   (b) I2 vs 涡轮机面积 A (m²)，I2 ∝ A^κ2；
//   (c) I5 vs 电解槽功率 P_el (kW)，I5 ∝ P_el^κ5；
//   (d) I6 vs 压缩机功率 P_c (kW)，I6 ∝ P_c^κ6。
// 散点用灰色三角，拟合线与 ±ε 误差带。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 850
#set page(width: 14cm, height: 695 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#888888")

// 单个面板：坐标轴 + 拟合线 + 散点
#let panel(x0, y0, w, h, xlabel, ylabel, expr, slope: 0.7, seed: 1) = {
  draw.line(P(x0, y0), P(x0 + w, y0), stroke: 1.0pt + ink)
  draw.line(P(x0, y0), P(x0, y0 - h), stroke: 1.0pt + ink)
  // 拟合线（斜率固定，双对数）
  let a = (x0 + 0.15 * w, y0 - 0.2 * h)
  let b = (x0 + 0.85 * w, y0 - (0.2 + slope * 0.6) * h)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.2pt + ink)
  // ±ε 带
  draw.line(P(a.at(0), a.at(1) + 12), P(b.at(0), b.at(1) + 12), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(a.at(0), a.at(1) - 12), P(b.at(0), b.at(1) - 12), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  // 散点（沿拟合线抖动）
  for i in range(0, 12) {
    let t = i / 11
    let xx = x0 + (0.17 + 0.66 * t) * w
    let yy = y0 - (0.2 + slope * 0.6 * t) * h + 12 * calc.sin(i * 2.3 + seed) + 6 * calc.cos(i * 1.7)
    let s = 6
    draw.line(P(xx, yy - s), P(xx - s, yy + s), P(xx + s, yy + s), close: true,
              fill: g1, stroke: 0.6pt + ink)
  }
  draw.content(P(x0 + w / 2, y0 + 18), text(size: 8pt)[#xlabel], anchor: "center")
  draw.content(P(x0 - 22, y0 - h / 2), text(size: 8pt, rotate(-90deg, reflow: true)[#ylabel]), anchor: "center")
  draw.content(P(x0 + w / 2, y0 - h - 12), text(size: 9pt)[#expr], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(850, 695), fill: white, stroke: none)

  panel(55, 260, 330, 210, [$L ("m")$], [$I_1$],
        [$I_1 prop L^(kappa_1)$], slope: 0.8, seed: 0)
  panel(475, 260, 330, 210, [$A ("m"^2)$], [$I_2$],
        [$I_2 prop A^(kappa_2)$], slope: 0.7, seed: 2)
  panel(55, 610, 330, 210, [$P_("el") ("kW")$], [$I_5$],
        [$I_5 prop P_("el")^(kappa_5)$], slope: 0.75, seed: 4)
  panel(475, 610, 330, 210, [$P_c ("kW")$], [$I_6$],
        [$I_6 prop P_c^(kappa_6)$], slope: 0.65, seed: 6)

  // ±ε 标注
  draw.content(P(340, 190), text(size: 8pt)[$I_1 plus.minus epsilon_1$], anchor: "center")
  draw.content(P(760, 190), text(size: 8pt)[$I_2 plus.minus epsilon_2$], anchor: "center")
  draw.content(P(340, 545), text(size: 8pt)[$I_5 plus.minus epsilon_5$], anchor: "center")
  draw.content(P(760, 545), text(size: 8pt)[$I_6 plus.minus epsilon_6$], anchor: "center")
})
