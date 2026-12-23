// =====================================================================
// 图 3.22（原图内题注标为 Figure 3.21）—— 界面相密度分布与 p–x_A 相图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_22.png（908×1168 px）
//
// 画面由三部分组成：
//   ① 上部折线图：n-庚烷 + DMF 界面两侧的模型密度分布 ρ_i(z)
//      黑色：n-庚烷；蓝色：DMF；实线：DMF 富集相（x^F = 0.015）；
//      虚线：n-庚烷富集相（x^F = 0.978）；
//   ② 中部斜体题注（Figure 3.21 的完整英文说明）；
//   ③ 下部 p–x_A 相图：泡点线（左）、露点线（中）、V–L² 连线与 L² 右支；
//      带 L¹、V、L² 三个特征点与 V 点向下的虚线，左右分别标注
//      “x_A/y_A < 1  A accumulates”和“x_A/y_A > 1  B accumulates”。
// 坐标：原图像素（左上原点、y 向下）→ P(x, y)。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 24 / 908
#set page(width: 24cm, height: 1168 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-blue = rgb("#0EAEE5")
#let c-ink  = rgb("#1A1A1A")
#let axis-stroke = stroke(paint: c-ink, thickness: 1.2pt)

// Catmull-Rom 样条：把像素坐标点列连成平滑折线，返回 P() 点数组
#let spline(pts, seg: 14) = {
  let n = pts.len()
  let out = ()
  let at(i) = {
    if i < 0 { (2 * pts.at(0).at(0) - pts.at(1).at(0), 2 * pts.at(0).at(1) - pts.at(1).at(1)) }
    else if i >= n { (2 * pts.at(n - 1).at(0) - pts.at(n - 2).at(0), 2 * pts.at(n - 1).at(1) - pts.at(n - 2).at(1)) }
    else { pts.at(i) }
  }
  for k in range(0, n - 1) {
    let p0 = at(k - 1)
    let p1 = at(k)
    let p2 = at(k + 1)
    let p3 = at(k + 2)
    for j in range(0, seg) {
      let t = j / seg
      let t2 = t * t
      let t3 = t2 * t
      let f(a, b, c, d) = 0.5 * ((2 * b) + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      out.push(P(f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  let last = pts.at(n - 1)
  out.push(P(last.at(0), last.at(1)))
  out
}

// ---------------------------------------------------------------------
// ① 上部密度分布图
//   坐标标定：x=114 → z=0，x=611 → z=4.0（124.25 px / nm）；
//            y=423 → ρ=0，y=23 → ρ=1000（0.4 px / (kg·m⁻³)）
// ---------------------------------------------------------------------
#let tx(z) = 114 + z * 124.25
#let ty(rho) = 423 - rho * 0.4

#let top-plot() = {
  // 坐标轴
  draw.line(P(114, 425), P(614, 425), stroke: axis-stroke)
  draw.line(P(114, 425), P(114, 18), stroke: axis-stroke)
  // x 轴刻度与标签（主刻度 0.5，次刻度 0.25）
  for i in range(0, 17) {
    let x = 114 + i * 31.0625
    let major = calc.even(i)
    draw.line(P(x, 423), P(x, if major { 431 } else { 427 }), stroke: axis-stroke)
    if major {
      let lab = ("0.0", "0.5", "1.0", "1.5", "2.0", "2.5", "3.0", "3.5", "4.0").at(calc.quo(i, 2))
      draw.content(P(x, 450), text(font: "Times New Roman", size: 15pt)[#lab], anchor: "center")
    }
  }
  // y 轴刻度与标签（主刻度 100，次刻度 50）
  for i in range(0, 21) {
    let y = 423 - i * 20
    let major = calc.even(i)
    draw.line(P(114, y), P(if major { 105 } else { 109 }, y), stroke: axis-stroke)
    if major {
      draw.content(P(96, y), text(font: "Times New Roman", size: 15pt)[#{ i * 50 }], anchor: "east")
    }
  }
  // 轴标题
  draw.content(P(24, 222), rotate(-90deg, origin: center, reflow: true)[#text(size: 15pt)[ρ_i / kg m⁻³]], anchor: "center")
  draw.content(P(345, 482), text(font: "Times New Roman", size: 16pt)[z/nm], anchor: "center")

  // --- 蓝色实线：DMF 富集相中的 DMF 密度（沿底部接近 0 的平坦细线） ---
  draw.line(P(tx(0), ty(8)), P(tx(4), ty(8)), stroke: stroke(paint: c-blue, thickness: 1.3pt))

  // --- 黑色实线：DMF 富集相中的 n-庚烷密度 —— S 形上升，平台约 662 kg/m³ ---
  {
    let pts = ()
    // 归一化 S 形：z=1.5 处为 0、z→∞ 时趋于 662（与原图平台一致）
    let s0 = 1 / (1 + calc.exp(-(1.50 - 2.02) / 0.16))
    for i in range(0, 121) {
      let z = i * 0.0333
      let s = 1 / (1 + calc.exp(-(z - 2.02) / 0.16))
      let rho = if z < 1.50 { 0.0 } else { 662 * (s - s0) / (1 - s0) }
      pts.push(P(tx(z), ty(rho)))
    }
    draw.line(..pts, stroke: stroke(paint: c-ink, thickness: 1.5pt))
  }

  // --- 蓝色虚线：n-庚烷富集相中的 DMF 密度（快速上升并在 ~900 处饱和） ---
  {
    let data = (
      (1.05, 0), (1.12, 15), (1.20, 55), (1.30, 120), (1.40, 201), (1.50, 338),
      (1.60, 474), (1.70, 585), (1.80, 690), (1.90, 760), (2.00, 792), (2.10, 828),
      (2.20, 862), (2.35, 885), (2.50, 896), (2.70, 899), (2.90, 900), (3.10, 900), (3.30, 900),
    ).map(((z, r)) => (tx(z), ty(r)))
    draw.line(..spline(data), stroke: stroke(paint: c-blue, thickness: 1.6pt, dash: (5pt, 4pt)))
  }

  // --- 黑色虚线：n-庚烷富集相中的 n-庚烷密度（在 z≈1.5 处出现 ~185 的峰值后缓慢衰减） ---
  {
    let data = (
      (1.00, 0), (1.10, 50), (1.20, 100), (1.30, 145), (1.40, 174), (1.50, 185),
      (1.60, 181), (1.70, 163), (1.80, 136), (1.90, 100), (2.00, 80), (2.10, 63),
      (2.20, 50), (2.40, 28), (2.60, 21), (2.80, 15), (3.00, 12), (3.20, 10), (3.50, 8),
    ).map(((z, r)) => (tx(z), ty(r)))
    draw.line(..spline(data), stroke: stroke(paint: c-ink, thickness: 1.6pt, dash: (5pt, 4pt)))
  }
}

// ---------------------------------------------------------------------
// ② 中部题注（原文逐字重现，含第三行行首的 “>”）
// ---------------------------------------------------------------------
#let caption() = {
  let cap-font = ("Arial", "Noto Sans SC")
  let body(it) = text(font: cap-font, size: 16.5pt, fill: c-ink, it)
  // 题注左边界约 x=14，四行文字的基线中心分别在 y≈548、582、612、646
  draw.content(P(14, 548), body[#text(weight: "bold")[Figure 3.21:] Modeled density profiles across the interface phases for n-heptane + DMF], anchor: "west")
  draw.content(P(14, 585), body[in the DMF-rich region #h(2pt) $x_(n-"heptane")^F = 0.015$ (solid lines) and in the n-heptane-rich region], anchor: "west")
  draw.content(P(14, 621), body[$>x_(n-"heptane")^F = 0.978$ (broken line) at 298.15 K, where the blue lines represent DMF and], anchor: "west")
  draw.content(P(14, 658), body[the black line represents n-heptane [217].], anchor: "west")
}

// ---------------------------------------------------------------------
// ③ 下部 p–x_A 相图
//   坐标标定：x=50 → x_A=0，x=554 → x_A=1.0（504 px / 单位）；
//            纵轴未标数值，刻度位置 y = 761, 838, 915, 992, 1069（等距 77 px）
// ---------------------------------------------------------------------
#let bottom-plot() = {
  // 外框
  draw.rect(P(50, 714), P(554, 1083), stroke: axis-stroke, fill: none)
  // x 轴刻度（上下两侧、向内）：主刻度 0.1，次刻度 0.05
  for i in range(0, 21) {
    let x = 50 + i * 25.2
    let major = calc.even(i)
    let len = if major { 9 } else { 5 }
    draw.line(P(x, 714), P(x, 714 + len), stroke: axis-stroke)
    draw.line(P(x, 1083), P(x, 1083 - len), stroke: axis-stroke)
    if major {
      let lab = ("0.0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6", "0.7", "0.8", "0.9", "1.0").at(calc.quo(i, 2))
      draw.content(P(x, 1112), text(font: "Times New Roman", size: 16pt)[#lab], anchor: "center")
    }
  }
  // y 轴刻度（左右两侧、向内，等距 5 格）
  for i in range(0, 5) {
    let y = 761 + i * 77
    draw.line(P(50, y), P(61, y), stroke: axis-stroke)
    draw.line(P(554, y), P(543, y), stroke: axis-stroke)
  }
  // 轴标题
  draw.content(P(42, 895), rotate(-90deg, origin: center, reflow: true)[#text(size: 16pt)[p]], anchor: "center")
  draw.content(P(322, 1146), text(font: "Times New Roman", size: 17pt)[$x_A$], anchor: "center")

  // --- 泡点线（左支）：自左下角 (50, 1008) 上凸上升至 L¹ (237, 798) ---
  {
    let data = ((50, 1008), (60, 987), (70, 958), (90, 909), (120, 857), (160, 822), (200, 804), (237, 798))
    draw.line(..spline(data), stroke: stroke(paint: c-ink, thickness: 1.5pt))
  }
  // --- 露点线（中支）：自左下角 (50, 1022) 缓慢上升、末端陡升至 V (407, 798) ---
  {
    let data = (
      (50, 1022), (60, 1018), (70, 1016), (90, 1010), (120, 1002), (160, 990),
      (200, 974), (240, 954), (280, 928), (320, 896), (360, 856), (400, 808), (407, 798),
    )
    draw.line(..spline(data), stroke: stroke(paint: c-ink, thickness: 1.5pt))
  }
  // --- L² 右支：自 L² (447, 798) 向右下弯至右边框 (554, 869) ---
  {
    let data = ((447, 798), (470, 801), (490, 806), (505, 813), (520, 823), (538, 841), (550, 862), (554, 869))
    draw.line(..spline(data), stroke: stroke(paint: c-ink, thickness: 1.5pt))
  }
  // --- V → 右边框的直线（V 点的另一条下行线）---
  draw.line(P(407, 798), P(554, 875), stroke: stroke(paint: c-ink, thickness: 1.5pt))

  // --- 三相平衡线（L¹ 到 L² 的水平结线） + 三个空心圆特征点 ---
  draw.line(P(237, 798), P(447, 798), stroke: stroke(paint: c-ink, thickness: 1.5pt))
  for (x, y) in ((237, 798), (407, 798), (447, 798)) {
    draw.circle(P(x, y), radius: 5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  }
  // --- 自 V 点向下的竖直虚线（到图框底边）---
  draw.line(P(407, 804), P(407, 1083), stroke: stroke(paint: c-ink, thickness: 1.4pt, dash: (8pt, 6pt)))

  // --- 特征点标注 ---
  draw.content(P(241, 787), anchor: "south", text(font: "Times New Roman", size: 16.5pt)[L#super[1]])
  draw.content(P(407, 787), anchor: "south", text(font: "Times New Roman", size: 16.5pt)[V])
  draw.content(P(449, 787), anchor: "south", text(font: "Times New Roman", size: 16.5pt)[L#super[2]])

  // --- 相区说明文字（左右两栏）---
  draw.content(P(302, 1002), text(font: "Times New Roman", size: 16.5pt)[$x_A \/ y_A < 1$], anchor: "center")
  draw.content(P(490, 1002), text(font: "Times New Roman", size: 16.5pt)[$x_A \/ y_A > 1$], anchor: "center")
  draw.content(P(302, 1038), text(font: "Times New Roman", size: 16pt)[A accumulates], anchor: "center")
  draw.content(P(490, 1038), text(font: "Times New Roman", size: 16pt)[B accumulates], anchor: "center")
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(908, 1168), fill: white, stroke: none)
  top-plot()
  bottom-plot()
  caption()
})
