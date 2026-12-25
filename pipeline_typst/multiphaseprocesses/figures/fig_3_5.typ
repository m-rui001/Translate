// =====================================================================
// 图 3.5 —— 溶解度 x 随温度 T 的变化（半对数坐标，CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_5.png（490×403 px）
//
// 内容：
//   * 横轴 T / °C（线性，-10 ~ 150），纵轴 x（对数，10^-12 ~ 10^-1）；
//   * 顶部橙色三角系列（高溶解度）与 4 条蓝色菱形系列 C6、C8、C10、C12；
//   * 最下方 C12 曲线仅为一条平滑曲线，仅含一个菱形数据点；
//   * 坐标沿用原图像素（左上原点，y 向下），P(x,y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：490 px → 12 cm
#let u = 12 / 490
#set page(width: 12cm, height: 403 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.72pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与样式
// ---------------------------------------------------------------------
#let c-orange = rgb("#FDBD29") // 橙色三角标记
#let c-blue   = rgb("#0EAEE5") // 蓝色菱形标记
#let c-ink    = rgb("#1A1A1A") // 坐标轴、曲线与文字
#let axis-stroke = stroke(paint: c-ink, thickness: 0.9pt)
#let curve-stroke = stroke(paint: c-ink, thickness: 1.5pt)
#let marker-stroke = stroke(paint: c-ink, thickness: 0.7pt)

// ---------------------------------------------------------------------
// 坐标系几何常量（原图像素）
// ---------------------------------------------------------------------
#let x-left  = 87    // 边框左边界
#let x-right = 476   // 边框右边界
#let y-top   = 13.5  // 边框上边界
#let y-bot   = 307.5 // 边框下边界

// 横轴：T=0 °C 位于 x=112，每 40 °C 对应 97.7 px（即 2.4425 px/°C）
#let x-at(T) = 112 + T * 97.7 / 40
// 纵轴：y=40 对应 10^-1，每升高一个数量级向下移动 26.75 px
#let log10-v(y) = -1 - (y - 40) / 26.75

// 标记点集合（由原图逐点测量）
#let xs = (128, 170, 211.5, 253.5, 294.5, 336.5, 378, 419.5)
#let y-orange = (107.6, 98.6, 91.2, 84.3, 77.4, 71.3, 65.5, 60.2)
#let y-c6  = (161.5, 163.5, 163, 162, 159, 155.5, 151, 146)
#let y-c8  = (197.5, 200.3, 200, 198, 194.5, 190, 183.5, 176.7)
#let y-c10 = (236.5, 240.4, 240, 237.5, 233, 227, 219, 209.8)
// C12 平滑曲线（无连线数据点，仅一点 (172, 280.5)）
#let c12-curve = ((140, 273), (160, 276), (180, 277), (200, 277), (220, 276.5), (240, 275), (260, 273.5), (280, 270.5), (300, 267.5), (320, 264.5), (340, 260.5), (360, 255.5), (380, 251), (400, 246), (420, 240.5), (428, 238.5))

// ---------------------------------------------------------------------
// 基础图元
// ---------------------------------------------------------------------
// 折线/平滑折线：把点列连成黑色实线
#let polyline(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: curve-stroke)

// 蓝色菱形标记：半对角线 9.5 × 9 px（与原图 19×18 px 一致）
#let diamond(cx, cy) = draw.line(
  P(cx, cy - 9), P(cx + 9.5, cy), P(cx, cy + 9), P(cx - 9.5, cy),
  close: true, fill: c-blue, stroke: marker-stroke,
)

// 橙色三角标记：底宽 16 px、高约 14 px，顶点向上（形心与数据点对齐）
#let triangle(cx, cy) = draw.line(
  P(cx, cy - 9), P(cx + 8, cy + 4.5), P(cx - 8, cy + 4.5),
  close: true, fill: c-orange, stroke: marker-stroke,
)

// 刻度：从边界向内（水平或竖直）伸入 len px
#let tick-x(x, y, len) = draw.line(P(x, y), P(x, y - len), stroke: axis-stroke)
#let tick-y(x, y, len) = draw.line(P(x, y), P(x + len, y), stroke: axis-stroke)

// 纵轴刻度（左右两侧都画，标签只写左侧）
#let y-ticks() = {
  for k in range(0, 11) {
    // 偶数级（10^-1, 10^-3 …）为主刻度；奇数级为次刻度
    let y = 40 + k * 26.75
    let major = calc.even(k)
    let len = if major { 8 } else { 4.5 }
    tick-y(x-left, y, len)
    tick-y(x-right, y, -len)
    if major {
      // 10 的幂次标签：用上标排版
      let ex = -1 - k
      draw.content(P(x-left - 16, y),
        text(size: 6.26pt, fill: c-ink)[$10^(#ex)$], anchor: "east")
    }
  }
}

// 横轴刻度（上下两侧都画）
#let x-ticks() = {
  for T in range(0, 141, step: 20) {
    let x = x-at(T)
    if x > x-right - 2 { continue }
    let major = calc.rem(T, 40) == 0
    let len = if major { 8 } else { 4.5 }
    tick-x(x, y-bot, len)
    tick-x(x, y-top, -len)
    if major {
      draw.content(P(x, y-bot + 22), text(size: 6.26pt, fill: c-ink)[#T], anchor: "center")
    }
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图全幅 490×403
  draw.rect(P(0, 0), P(490, 403), fill: white, stroke: none)

  // --- 边框与刻度 ---
  draw.rect(P(x-left, y-top), P(x-right, y-bot), stroke: axis-stroke)
  x-ticks()
  y-ticks()

  // --- 四条蓝色菱形曲线 ---
  polyline(xs.zip(y-c6).map(p => (p.at(0), p.at(1))))
  polyline(xs.zip(y-c8).map(p => (p.at(0), p.at(1))))
  polyline(xs.zip(y-c10).map(p => (p.at(0), p.at(1))))
  polyline(c12-curve)
  // 橙色三角曲线
  polyline(xs.zip(y-orange).map(p => (p.at(0), p.at(1))))

  // --- 标记：橙色三角形 ---
  for (x, y) in xs.zip(y-orange) { triangle(x, y) }
  // --- 标记：蓝色菱形（前 3 条曲线各 8 个点，C12 仅 1 个点）---
  for (x, y) in xs.zip(y-c6) { diamond(x, y) }
  for (x, y) in xs.zip(y-c8) { diamond(x, y) }
  for (x, y) in xs.zip(y-c10) { diamond(x, y) }
  diamond(172, 280.5)

  // --- 曲线右侧的烷烃链长标注 ---
  draw.content(P(433, 138.5), text(size: 7.05pt, fill: c-ink)[C#sub[6]], anchor: "west")
  draw.content(P(433, 174.5), text(size: 7.05pt, fill: c-ink)[C#sub[8]], anchor: "west")
  draw.content(P(433, 209), text(size: 7.05pt, fill: c-ink)[C#sub[10]], anchor: "west")
  draw.content(P(433, 241.5), text(size: 7.05pt, fill: c-ink)[C#sub[12]], anchor: "west")

  // --- 坐标轴标题 ---
  draw.content(P(18.5, 66.5), text(size: 7.44pt, weight: "bold", fill: c-ink)[x], anchor: "center")
  draw.content(P(277, 378.5), text(size: 6.65pt, weight: "bold", fill: c-ink)[T / °C], anchor: "center")
})
