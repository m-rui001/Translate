// =====================================================================
// 图 5.21 —— Pareto 前沿中三个典型个体的多目标评估指标对比
//            （CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_21.png（1018×806 px）
// 内容：三列（Pareto 前沿首个个体 / 全局最优个体 / Pareto 前沿末尾个体）
//       六行指标：
//   1) Optimal coiled configuration —— 三维盘管构型；
//   2) Streamlines —— 截面流线（彩色径向云图）；
//   3) Vorticity contours —— 涡量等值线（叠加等值线）；
//   4) Vorticity ξ_z (1/s) —— 最小/最大涡量（青/红文字）；
//   5) Mass fraction (Out) —— 出口质量分数云图；
//   6) Mixing coefficient M_c（含 1.0→0.0 色标）与
//      Pressure drop per unit length ΔP/L (Pa/m) 数值。
// 坐标：沿用原图像素坐标（左上原点，y 向下），P(x, y) 换算到画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 18 / 1018
#set page(width: 18cm, height: 806 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板（PIL 取色 / jet 色表近似） -------------------------
#let c-bg    = rgb("#FFFFFF")
#let c-ink   = rgb("#111111")
#let c-cyan  = rgb("#19A9E5")    // Min= 文本
#let c-red   = rgb("#E8252C")    // Max= 文本
// jet 色表：由低（蓝）到高（红）
#let jet = (
  rgb("#3B4CC0"), rgb("#2E6FD0"), rgb("#2A9ADF"), rgb("#31C4E4"),
  rgb("#67D9B4"), rgb("#8FD86A"), rgb("#CFE04A"), rgb("#F7E44A"),
  rgb("#F9B63C"), rgb("#EF7A3A"), rgb("#E24A3B"), rgb("#C42A2A"),
)
// 三维盘管的青绿色
#let c-coil-dk = rgb("#3F7F83")
#let c-coil    = rgb("#69ADAF")
#let c-coil-hi = rgb("#9FD2D0")

// ------------------------- 辅助函数 -------------------------
// 由 ratio t∈[0,1] 取 jet 色（线性内插色表项）
#let jet-at(t) = {
  let x = calc.clamp(t, 0, 1) * (jet.len() - 1)
  let i = int(calc.floor(x))
  let j = calc.min(i + 1, jet.len() - 1)
  let f = x - i
  // 手工混合两个 RGB 颜色（逐通道线性插值）
  let a = jet.at(i).components()
  let b = jet.at(j).components()
  rgb(
    a.at(0) + (b.at(0) - a.at(0)) * f,
    a.at(1) + (b.at(1) - a.at(1)) * f,
    a.at(2) + (b.at(2) - a.at(2)) * f,
  )
}

// jet 径向圆盘：外圈蓝 → 内部红，t=0 为外缘、t=1 为中心红
// n 为同心层数（越多越平滑）；scale 为各层半径比例。
#let jet-disc(cx, cy, r, n: 14, hot: 1.0, shift-x: 0, shift-y: 0) = {
  // 由外向内叠加同心圆，半径逐渐缩小、颜色按 jet 递增
  for i in range(0, n) {
    let t = 1 - i / (n - 1)          // 外圈 t=1 → 蓝；内圈 t=0 → 红
    // 颜色映射：外缘稍暗蓝，内部过渡到红
    let rr = r * (1 - i / n)
    let col = jet-at(calc.clamp(0.02 + (1 - t) * hot, 0, 1))
    draw.circle(
      P(cx + shift-x * (i / n), cy + shift-y * (i / n)),
      radius: rr * u, fill: col, stroke: none,
    )
  }
  // 最外层蓝色细边
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: rgb("#2E6FD0"), thickness: 1.2pt))
}

// 等值线叠加：在圆盘内绘制若干偏心的闭合等值线（模拟涡量云图上的黑线）
// 采用略偏移的同心圆环，半径不超过 r*0.9，保证全部落在圆盘内部。
#let contours(cx, cy, r, n: 8, dx: 9, dy: -5, rx: 0.7, ry: 0.42, col: rgb("#2A2A2A"), thick: 0.6pt) = {
  for i in range(1, n + 1) {
    let f = i / (n + 1)
    let ex = cx + dx * (1 - f)
    let ey = cy + dy * (1 - f) + (f - 0.5) * 5
    let er = r * 0.86 * (0.25 + 0.75 * f)
    draw.circle(P(ex, ey), radius: er * u,
      stroke: (paint: col.transparentize(25%), thickness: thick), fill: none)
  }
}

// 流线纹理：在圆盘上叠加若干浅色细螺旋弧（示意流线）
#let streamlines(cx, cy, r) = {
  for k in range(0, 7) {
    let ang = k * 360deg / 7
    let rr = r * (0.35 + 0.09 * k)
    draw.arc(P(cx, cy), start: ang, stop: ang + 130deg,
      radius: (rr * u, rr * 0.86 * u),
      stroke: (paint: rgb("#FFFFFF").transparentize(72%), thickness: 0.45pt))
  }
}

// 三维盘管：若干水平椭圆线圈叠加（外深色描边 + 内浅色 + 高光）
#let coil-loop(cx, cy, rx, ry, tube) = {
  // 外层深色管壁
  draw.arc(P(cx, cy), start: 0deg, stop: 180deg, radius: (rx * u, ry * u),
    stroke: (paint: c-coil-dk, thickness: tube * u, cap: "round"))
  draw.arc(P(cx, cy), start: 180deg, stop: 360deg, radius: (rx * u, ry * u),
    stroke: (paint: c-coil-dk, thickness: tube * u, cap: "round"))
  // 内层管体
  draw.arc(P(cx, cy), start: 10deg, stop: 170deg, radius: ((rx - tube * 0.35) * u, (ry - tube * 0.35) * u),
    stroke: (paint: c-coil, thickness: tube * 0.72 * u, cap: "round"))
  // 上缘高光
  draw.arc(P(cx, cy), start: 55deg, stop: 125deg, radius: ((rx - tube * 0.4) * u, (ry - tube * 0.4) * u),
    stroke: (paint: c-coil-hi.transparentize(35%), thickness: tube * 0.28 * u, cap: "round"))
}

// 三维盘管整体：n 圈，自下而上（或自上而下）等距排列，并可带有端部圆管口
#let coil(cx, y-top, n, dy, rx, ry, tube, lean: 0) = {
  // 自下而上绘制，使上方线圈遮住下方线圈
  for i in range(0, n) {
    let k = n - 1 - i
    let cy = y-top - k * dy
    coil-loop(cx + lean * k, cy, rx, ry, tube)
  }
}

// 居中文字快捷函数
#let ctext(x, y, body, size: 11pt, weight: "bold", fill: c-ink) = {
  draw.content(P(x, y), anchor: "center", text(size: size, weight: weight, fill: fill, body))
}

#canvas({
  // 固定画布边界
  draw.rect(P(0, 0), P(1018, 806), fill: c-bg, stroke: none)

  // ===================================================================
  // 左侧行标题
  // ===================================================================
  ctext(150, 155, [Optimal coiled \ configuration], size: 11pt)
  ctext(150, 293, [Streamlines], size: 11pt)
  ctext(150, 404, [Vorticity contours], size: 11pt)
  ctext(150, 497, [Vorticity ζ#sub[z] (1/s)], size: 11pt)
  ctext(150, 550, [Mass fraction (Out)], size: 11pt)
  ctext(150, 767, [Pressure drop per unit \ length ΔP/L (Pa/m)], size: 11pt)

  // ===================================================================
  // 列标题
  // ===================================================================
  ctext(421, 34, [First individual \ in Pareto front], size: 10pt)
  ctext(672, 36, [Selected global \ optimum], size: 10pt)
  ctext(936, 36, [Last individual \ in Pareto front], size: 10pt)

  // ===================================================================
  // 第 1 行：三维盘管构型
  // ===================================================================
  // --- 列 1：较粗、较疏的斜盘管（4 圈大线圈） ---
  // 入口直管与端面
  draw.line(P(360, 150), P(420, 175), stroke: (paint: c-coil-dk, thickness: 18 * u, cap: "round"))
  coil(430, 198, 4, 26, 46, 14, 17)
  // 右下端管口（椭圆端面）
  draw.circle(P(474, 196), radius: 10 * u, fill: c-coil, stroke: (paint: c-coil-dk, thickness: 1.2pt))
  draw.circle(P(474, 196), radius: 5 * u, fill: c-coil-dk.transparentize(20%), stroke: none)
  // 顶部弯管连接
  draw.arc(P(382, 106), start: 180deg, stop: 360deg, radius: (40 * u, 14 * u),
    stroke: (paint: c-coil-dk, thickness: 17 * u, cap: "round"))
  draw.arc(P(382, 106), start: 190deg, stop: 350deg, radius: (38 * u, 12 * u),
    stroke: (paint: c-coil, thickness: 11 * u, cap: "round"))

  // --- 列 2：细长竖直盘管（约 11 圈小线圈） ---
  coil(689, 204, 11, 11.5, 22, 7, 9)
  draw.line(P(677, 76), P(702, 80), stroke: (paint: c-coil-dk, thickness: 9 * u, cap: "round"))

  // --- 列 3：末端极密的短盘管 ---
  for i in range(0, 8) {
    let cy = 137 + i * 3.0
    draw.line(P(911, cy), P(952, cy - 1), stroke: (paint: c-coil-dk, thickness: 2.6 * u, cap: "round"))
    draw.line(P(913, cy - 0.6), P(950, cy - 1.6), stroke: (paint: c-coil, thickness: 1.3 * u, cap: "round"))
  }
  draw.line(P(910, 134), P(911, 160), stroke: (paint: c-coil-dk, thickness: 2.2 * u))
  draw.line(P(953, 134), P(952, 160), stroke: (paint: c-coil-dk, thickness: 2.2 * u))

  // ===================================================================
  // 第 2 行：流线（径向彩色云图 + 浅色流线）
  // ===================================================================
  jet-disc(421, 288, 50, hot: 0.92, shift-x: -3, shift-y: 1)
  streamlines(421, 288, 49)
  jet-disc(672, 288, 50, hot: 0.96, shift-x: 1, shift-y: 0)
  streamlines(672, 288, 49)
  jet-disc(936, 288, 50, hot: 0.96, shift-x: 1, shift-y: 0)
  streamlines(936, 288, 49)

  // ===================================================================
  // 第 3 行：涡量等值线（彩色云图 + 黑色等值线）
  // ===================================================================
  // 列 1：左下红、右上蓝的涡对结构
  jet-disc(421, 406, 50, hot: 0.9, shift-x: -8, shift-y: 4)
  contours(421, 406, 50, n: 8, dx: 9, dy: -5, rx: 0.7, ry: 0.42)
  // 列 2：红/蓝双涡核（左侧橙红、右侧蓝青）
  jet-disc(672, 406, 50, hot: 0.85, shift-x: -10, shift-y: 5)
  contours(672, 406, 50, n: 7, dx: 8, dy: -4, rx: 0.68, ry: 0.4)
  // 列 3：与列 2 类似的涡对
  jet-disc(936, 406, 50, hot: 0.85, shift-x: -10, shift-y: 5)
  contours(936, 406, 50, n: 7, dx: 8, dy: -4, rx: 0.68, ry: 0.4)

  // ===================================================================
  // 第 4 行：涡量最小/最大值文字
  // ===================================================================
  ctext(421, 507, [Min= -0.021], size: 11pt, fill: c-cyan)
  ctext(421, 533, [Max= 0.021], size: 11pt, fill: c-red)
  ctext(672, 507, [Min= -0.08], size: 11pt, fill: c-cyan)
  ctext(672, 533, [Max= 0.08], size: 11pt, fill: c-red)
  ctext(936, 507, [Min= -0.55], size: 11pt, fill: c-cyan)
  ctext(936, 533, [Max= 0.54], size: 11pt, fill: c-red)

  // ===================================================================
  // 第 5 行：出口质量分数云图（绿色圆盘上的黄/蓝涡旋）
  // ===================================================================
  // --- 列 1：绿色底上两个明显的黄/蓝螺旋涡（S 形） ---
  draw.circle(P(421, 607), radius: 50 * u, fill: rgb("#8CCB52"), stroke: none)
  // 上部蓝色涡臂
  draw.arc(P(412, 596), start: 30deg, stop: 300deg, radius: (20 * u, 10 * u),
    stroke: (paint: rgb("#39A8D8"), thickness: 6 * u, cap: "round"))
  draw.arc(P(412, 596), start: 40deg, stop: 210deg, radius: (11 * u, 6 * u),
    stroke: (paint: rgb("#8CD0E8"), thickness: 4 * u, cap: "round"))
  // 下部黄色涡臂
  draw.arc(P(430, 620), start: 20deg, stop: 290deg, radius: (20 * u, 10 * u),
    stroke: (paint: rgb("#F2D94A"), thickness: 6 * u, cap: "round"))
  draw.arc(P(430, 620), start: 60deg, stop: 230deg, radius: (11 * u, 6 * u),
    stroke: (paint: rgb("#F7EA7A"), thickness: 4 * u, cap: "round"))

  // --- 列 2：几乎均匀的绿色，仅残留微弱涡纹 ---
  draw.circle(P(672, 607), radius: 49 * u, fill: rgb("#8CCB52"), stroke: none)
  draw.arc(P(663, 596), start: 30deg, stop: 260deg, radius: (20 * u, 9 * u),
    stroke: (paint: rgb("#6EC5A8"), thickness: 5 * u, cap: "round"))
  draw.arc(P(680, 620), start: 40deg, stop: 250deg, radius: (17 * u, 8 * u),
    stroke: (paint: rgb("#CDE066"), thickness: 5 * u, cap: "round"))

  // --- 列 3：完全均匀的绿色（高度混合） ---
  draw.circle(P(936, 607), radius: 49 * u, fill: rgb("#8CCB52"), stroke: none)

  // ===================================================================
  // 第 6 行：Mixing coefficient 与 Pressure drop 数值
  // ===================================================================
  ctext(421, 682, [0.71], size: 11pt)
  ctext(672, 682, [0.95], size: 11pt)
  ctext(936, 682, [0.997], size: 11pt)

  ctext(421, 751, [0.0055], size: 11pt)
  ctext(672, 751, [0.037], size: 11pt)
  ctext(936, 751, [6.19], size: 11pt)

  // ===================================================================
  // 左下方：Mixing coefficient 色标（1.0 → 0.0，自左向右）
  // ===================================================================
  let cb-x0 = 20
  let cb-x1 = 246
  let cb-y0 = 644
  let cb-y1 = 658
  let nseg = 32
  for i in range(0, nseg) {
    let xa = cb-x0 + (cb-x1 - cb-x0) * i / nseg
    let xb = cb-x0 + (cb-x1 - cb-x0) * (i + 1) / nseg
    // 左端红色（1.0，高混合）→ 右端蓝色（0.0，低混合）
    draw.rect(P(xa, cb-y0), P(xb + 0.4, cb-y1), fill: jet-at(1 - (i + 0.5) / nseg), stroke: none)
  }
  // 刻度线与旋转 90° 的数值标签（1.0, 0.8, 0.6, 0.4, 0.2, 0.0）
  for i in range(0, 6) {
    let x = cb-x0 + (cb-x1 - cb-x0) * i / 5
    draw.line(P(x, cb-y0), P(x, cb-y0 - 8), stroke: (paint: c-ink, thickness: 1.1pt))
    let lab = str(calc.round(1 - i * 0.2, digits: 1))
    if i == 5 { lab = "0.0" }
    // 数值竖排（旋转 -90°，自下向上阅读）
    draw.content(P(x, cb-y0 - 20), anchor: "center", {
      set text(size: 8pt, fill: c-ink, weight: "bold")
      rotate(-90deg, reflow: true, lab)
    })
  }
  // 色标标题
  ctext(150, 684, [Mixing coefficient #emph[M]#sub[#emph[c]]], size: 10.5pt)
})
