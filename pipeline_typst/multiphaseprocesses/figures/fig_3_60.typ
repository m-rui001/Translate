// =====================================================================
// 图 3.60 —— 六组分模型预测浓度与实验浓度的一致性（parity plots，a–f）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_60.png（1058×750 px）
//
// 版式：2 行 × 3 列共 6 个面板：
//  (a) 1-decene  (b) 2-decene  (c) 3-decene
//  (d) 4-decene  (e) undecanal (f) decane
// 每个面板：横轴 = 模型浓度 Concentration mod / mol L⁻¹，
// 纵轴 = 实验浓度 Concentration exp / mol L⁻¹；
// 三条虚线分别为 y = x（对角）、y = 1.2x、y = 0.8x（±20% 误差带）；
// 图例位于左上角圆角框内（空心标记 + 组分名）。
// 坐标以原图像素为单位（左上原点、y 向下），经 P() 换算至画布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1058×750，宽 16 cm
#let W = 16
#let u = W / 1058
#set page(width: W * 1cm, height: 750 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色、线宽
// ---------------------------------------------------------------------
#let c-ink   = rgb("#1B1B1B")
#let c-gray  = rgb("#6E6F72") // 1-decene
#let c-red   = rgb("#E63B3B") // 2-decene
#let c-cyan  = rgb("#17B5E8") // 3-decene
#let c-lgray = rgb("#9A9A9A") // 4-decene
#let c-green = rgb("#7DBE5A") // undecanal
#let c-yellow = rgb("#F5BE2E") // decane

#let lw-axis = stroke(paint: c-ink, thickness: 0.9pt)
#let lw-tick = stroke(paint: c-ink, thickness: 0.75pt)
#let lw-dash = stroke(paint: c-ink, thickness: 0.75pt, dash: (3pt, 2.5pt))

// ---------------------------------------------------------------------
// 六个面板定义：(x0, y0, x1, y1, 最大值, 字母, 组分名, 颜色, 标记类型, 点数量, 噪声幅度, 偏置)
// ---------------------------------------------------------------------
#let panels = (
  (69.0, 68.0, 316.0, 311.0, 1.0, "a", "1-decene", c-gray, "circle", 58, 0.040, 0.010),
  (421.0, 68.0, 673.0, 311.0, 1.0, "b", "2-decene", c-red, "utri", 50, 0.030, 0.008),
  (784.0, 68.0, 1030.0, 311.0, 0.30, "c", "3-decene", c-cyan, "dtri", 50, 0.012, 0.004),
  (64.0, 438.0, 316.0, 681.0, 0.5, "d", "4-decene", c-lgray, "ltri", 48, 0.020, -0.06),
  (422.0, 438.0, 673.0, 681.0, 1.0, "e", "undecanal", c-green, "square", 46, 0.035, -0.10),
  (779.0, 438.0, 1029.0, 681.0, 1.0, "f", "decane", c-yellow, "hex", 46, 0.030, -0.10),
)

// 面板数据坐标 (x, y) → 画布坐标
#let D(pi, x, y) = {
  let (x0, y0, x1, y1, vmax) = panels.at(pi).slice(0, 5)
  P(x0 + x / vmax * (x1 - x0), y1 - y / vmax * (y1 - y0))
}

// 空心标记（白底 + 同色描边）
#let marker(kind, col, cxy, r: 4.6) = {
  let st = stroke(paint: col, thickness: 0.95pt)
  let (cx, cy) = cxy
  if kind == "circle" {
    draw.circle((cx, cy), radius: r * u * 1cm, fill: white, stroke: st)
  } else if kind == "square" {
    let h = r * 0.86
    draw.rect((cx - h * u, cy + h * u), (cx + h * u, cy - h * u), fill: white, stroke: st)
  } else {
    let offs = if kind == "utri" {
      ((0, -r), (r * 0.95, r * 0.85), (-r * 0.95, r * 0.85))
    } else if kind == "dtri" {
      ((0, r), (r * 0.95, -r * 0.85), (-r * 0.95, -r * 0.85))
    } else if kind == "ltri" {
      ((-r, 0), (r * 0.85, r * 0.95), (r * 0.85, -r * 0.95))
    } else { // hex
      ((0, -r), (r * 0.866, -r * 0.5), (r * 0.866, r * 0.5), (0, r), (-r * 0.866, r * 0.5), (-r * 0.866, -r * 0.5))
    }
    let ps = offs.map(o => (cx + o.at(0) * u, cy - o.at(1) * u))
    draw.line(..ps, ps.at(0), fill: white, stroke: st)
  }
}

// 刻度标签：按量程取固定标签表（保留原图小数位）
#let tick-labels(vmax) = if vmax >= 0.99 {
  ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
} else if vmax > 0.4 {
  ("0.0", "0.1", "0.2", "0.3", "0.4", "0.5")
} else {
  ("0.00", "0.05", "0.10", "0.15", "0.20", "0.25", "0.30")
}

// 绘制单个面板
#let panel(pi) = {
  let (x0, y0, x1, y1, vmax, letter, name, col, kind, n, noise, bias) = panels.at(pi)
  // 面板边框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: lw-axis)
  // 三条虚线：±20% 误差带与对角 y = x
  for k in (0.8, 1.0, 1.2) {
    let vx = calc.min(vmax, vmax / k)
    draw.line(D(pi, 0, 0), D(pi, vx, k * vx), stroke: lw-dash)
  }
  // 刻度与刻度标签
  let ntick = if vmax < 0.4 { 6 } else { 10 }
  let labs = tick-labels(vmax)
  for i in range(0, ntick + 1) {
    let v = vmax * i / ntick
    let pxp = x0 + v / vmax * (x1 - x0)
    let pyp = y1 - v / vmax * (y1 - y0)
    // 上下边框向内小刻度
    draw.line(P(pxp, y1), P(pxp, y1 - 3.2), stroke: lw-tick)
    draw.line(P(pxp, y0), P(pxp, y0 + 3.2), stroke: lw-tick)
    draw.line(P(x0, pyp), P(x0 + 3.2, pyp), stroke: lw-tick)
    draw.line(P(x1, pyp), P(x1 - 3.2, pyp), stroke: lw-tick)
    // 标注：0.30 量程每格均标注，其余每两格标注一次
    if vmax < 0.4 or calc.rem(i, 2) == 0 {
      let li = if vmax < 0.4 { i } else { int(i / 2) }
      let lab = labs.at(li)
      draw.content(P(pxp, y1 + 13), anchor: "center", text(fill: c-ink, size: 7.2pt, lab))
      draw.content(P(x0 - 8, pyp + 1), anchor: "east", text(fill: c-ink, size: 7.2pt, lab))
    }
  }
  // 带圈面板字母（位于面板左上角外侧）
  let lx = if pi == 0 { 29 } else if pi == 1 { 397 } else if pi == 2 { 745 } else if pi == 3 { 29 } else if pi == 4 { 395 } else { 745 }
  let ly = if pi < 3 { 32 } else { 405 }
  draw.circle(P(lx, ly), radius: 14.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(lx, ly + 1), anchor: "center", text(fill: c-ink, size: 11pt, style: "italic", weight: "bold", letter))
  // 坐标轴标题
  let (x0b, y0b, x1b, y1b) = panels.at(pi).slice(0, 4)
  draw.content(P((x0b + x1b) / 2, y1b + 42), anchor: "center",
    text(fill: c-ink, size: 9pt)[Concentration mod / mol L#super[-1]])
  // 左上角图例（圆角框）
  let bw = 150
  draw.rect(P(x0 + 12, y0 + 11), P(x0 + 12 + bw, y0 + 33), radius: 5 * u, fill: white,
    stroke: stroke(paint: c-ink, thickness: 0.9pt))
  marker(kind, col, P(x0 + 26, y0 + 22), r: 4.6)
  draw.content(P(x0 + 38, y0 + 23), anchor: "west", text(fill: c-ink, size: 8.2pt, name))

  // 散点：沿对角线分布，带确定性伪随机偏差（等价于原图实验–模型对照散点）
  let nsub = 1
  for i in range(n) {
    // 横坐标非均匀铺满 0..vmax（低浓度段更密）
    let f = (i + 0.5) / n
    let xv = vmax * (0.03 + 0.95 * calc.pow(f, 1.06))
    // 确定性伪随机数 ∈ [-0.5, 0.5)
    let rnd = calc.fract(calc.sin((i + 1) * 12.9898 + pi * 7.233) * 43758.5453) - 0.5
    let rnd2 = calc.fract(calc.sin((i + 1) * 4.1414 + pi * 3.77) * 15731.743) - 0.5
    // 实验值 ≈ (1+偏置)·x + 噪声，且低浓度截断在 0 以上
    let env = 0.55 + 0.45 * calc.sin(calc.pi * f)
    let yv = calc.max(0.002, xv * (1 + bias) + noise * env * 2 * rnd + 0.25 * noise * rnd2)
    let q = D(pi, xv, calc.min(yv, vmax * 0.99))
    marker(kind, col, (q.at(0), q.at(1)), r: 4.4)
  }
}

#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(1058, 750), fill: white, stroke: none)

  // 六个面板
  for pi in range(6) { panel(pi) }

  // 纵轴标题（两行面板各一个，旋转 90°）
  draw.content(P(18, 190), anchor: "center",
    text(fill: c-ink, size: 9pt, rotate(-90deg, reflow: true)[Concentration exp / mol L#super[-1]]))
  draw.content(P(18, 560), anchor: "center",
    text(fill: c-ink, size: 9pt, rotate(-90deg, reflow: true)[Concentration exp / mol L#super[-1]]))
})
