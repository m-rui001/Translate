// =====================================================================
// 图 3.74 —— 体积传质系数 k_L a 随油相体积分数 φ_d 的变化（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_74.png（1025×687 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 统一换算到画布；
//   * 坐标系换算：x 轴 0~100 vol% 对应像素 x=141~750.5，
//     y 轴 0~0.5 s⁻¹ 对应像素 y=570.5~52.5；
//   * 四类数据点：水（青色菱形）、o/w 乳状液（绿色菱形）、
//     w/o 乳状液（红色圆点）、1-十二烯（橙黄色圆点）；
//   * 顶部两枚圆角小图标表示相态结构，右侧为实验条件框与图例框。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1025×687，宽 16 cm（宽高比保持不变）
#let u = 16 / 1025
#set page(width: 16cm, height: 687 * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 9pt, fill: black, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-cyan   = rgb("#0EAEE5") // 水相 / 蓝色图标
#let c-orange = rgb("#FDBD29") // 1-十二烯 / 橙色图标
#let c-green  = rgb("#8DBF4E") // 绿色菱形（o/w）
#let c-red    = rgb("#ED1C24") // 红色圆点（w/o）
#let c-grid   = rgb("#B3B3B3") // 主网格线
#let c-ink    = rgb("#000000") // 文字、边框与坐标轴

// ---------------------------------------------------------------------
// 坐标映射常量（由原图量得）
// ---------------------------------------------------------------------
#let x0 = 141      // φ_d = 0 的像素横坐标
#let x1 = 750.5    // φ_d = 100 的像素横坐标
#let y0 = 570.5    // k_L a = 0 的像素纵坐标
#let y1 = 52.5     // k_L a = 0.5 的像素纵坐标

// 数据坐标 → 像素坐标
#let DX(phi) = x0 + (x1 - x0) * phi / 100
#let DY(k)   = y0 + (y1 - y0) * k / 0.5

// 线宽：原图边框约 2 px → 0.9 pt
#let frame-stroke = stroke(paint: c-ink, thickness: 0.9pt)
#let grid-stroke  = stroke(paint: c-grid, thickness: 0.5pt)
#let tick-stroke  = stroke(paint: c-ink, thickness: 0.8pt)

// 右对齐的纵轴刻度数字
#let ytick-label(y, txt) = draw.content(
  P(x0 - 14, y), text(size: 9.5pt, txt), anchor: "east",
)
// 居中的横轴刻度数字
#let xtick-label(x, txt) = draw.content(
  P(x, 608), text(size: 9.5pt, txt), anchor: "center",
)

// 数据点形状 -----------------------------------------------------------
// 菱形点（水、o/w）
#let diamond(px, py, col, r: 7.5) = draw.line(
  P(px, py - r), P(px + r, py), P(px, py + r), P(px - r, py),
  fill: col,
  stroke: stroke(paint: rgb("#333333"), thickness: 0.8pt),
  close: true,
)
// 圆点（w/o、1-十二烯）
#let dot(px, py, col, r: 7.5) = draw.circle(
  P(px, py), radius: r * u, fill: col,
  stroke: stroke(paint: rgb("#333333"), thickness: 0.8pt),
)

// 圆角矩形工具（CeTZ 的 rect 支持 radius 参数）
#let rrect(xa, ya, xb, yb, rad, fill: white, stroke: frame-stroke) = draw.rect(
  P(xa, ya), P(xb, yb), radius: rad * u, fill: fill, stroke: stroke,
)

#canvas({
  // 白色画布底板：固定边界，避免坐标漂移
  draw.rect(P(0, 0), P(1025, 687), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 网格线（主刻度 0.1 与 20 vol%，位于数据点之下）
  // -------------------------------------------------------------------
  for k in (0.1, 0.2, 0.3, 0.4) {
    draw.line(P(x0, DY(k)), P(x1, DY(k)), stroke: grid-stroke)
  }
  for phi in (20, 40, 60, 80) {
    draw.line(P(DX(phi), y1), P(DX(phi), y0), stroke: grid-stroke)
  }

  // -------------------------------------------------------------------
  // 2. 坐标框与刻度（刻度线均朝内，与原图一致）
  // -------------------------------------------------------------------
  draw.rect(P(x0, y1), P(x1, y0), stroke: frame-stroke)

  // 横轴：主刻度每 20，次刻度每 5
  for phi in range(0, 21).map(i => i * 5) {
    let px = DX(phi)
    let len = if calc.rem(phi, 20) == 0 { 11 } else { 6 }
    draw.line(P(px, y0), P(px, y0 - len), stroke: tick-stroke)
  }
  for phi in (0, 20, 40, 60, 80, 100) {
    xtick-label(DX(phi), str(phi))
  }
  // 纵轴：主刻度每 0.1，次刻度每 0.02
  for i in range(0, 26) {
    let k = i * 0.02
    let py = DY(k)
    let len = if calc.rem(i, 5) == 0 { 11 } else { 6 }
    draw.line(P(x0, py), P(x0 + len, py), stroke: tick-stroke)
  }
  for (i, txt) in ("0.0", "0.1", "0.2", "0.3", "0.4", "0.5").enumerate() {
    ytick-label(DY(i * 0.1), txt)
  }

  // -------------------------------------------------------------------
  // 3. 坐标轴标题
  // -------------------------------------------------------------------
  draw.content(
    P((x0 + x1) / 2, 654),
    text(size: 14pt, weight: "bold")[Volume fraction oil φ#sub[d] [vol%]],
    anchor: "center",
  )
  draw.content(
    P(33, (y0 + y1) / 2),
    text(size: 14pt, weight: "bold")[Vol. mass transfer coefficient k#sub[L]a [s#super[−1]]],
    anchor: "center",
    angle: 90deg,
  )

  // -------------------------------------------------------------------
  // 4. 相转化分界线（φ_d ≈ 64.4 vol% 处的竖直虚线）及其标注
  // -------------------------------------------------------------------
  draw.line(
    P(533.5, y1 + 6), P(533.5, y0),
    stroke: stroke(paint: c-ink, thickness: 1.2pt, dash: "dashed"),
  )
  draw.content(
    P(516, 240),
    text(size: 14pt, weight: "bold")[phase inversion],
    anchor: "center",
    angle: 90deg,
  )

  // -------------------------------------------------------------------
  // 5. 数据点
  // -------------------------------------------------------------------
  // 水（纯水，φ_d = 0）：青色菱形
  diamond(DX(0), DY(0.16), c-cyan)
  // o/w 乳状液：绿色菱形（10、30、50、60 vol%）
  for (phi, k) in ((10, 0.0905), (30, 0.0915), (50, 0.079), (60, 0.044)) {
    diamond(DX(phi), DY(k), c-green)
  }
  // w/o 乳状液：红色圆点（70、80、90 vol%）
  for (phi, k) in ((70, 0.098), (80, 0.144), (90, 0.186)) {
    dot(DX(phi), DY(k), c-red)
  }
  // 1-十二烯（φ_d = 100）：橙黄色圆点
  dot(DX(100), DY(0.198), c-orange)

  // -------------------------------------------------------------------
  // 6. 顶部两枚相态小图标（圆角方块 + 白色大液滴 + 异色小液滴）
  //    左：蓝色连续相（o/w），右：橙色连续相（w/o）
  // -------------------------------------------------------------------
  // 左侧蓝色图标（约 x 396~474，y 14~92）
  rrect(396, 14, 474, 92, 9, fill: c-cyan, stroke: none)
  draw.circle(P(421, 41), radius: 16 * u, fill: white, stroke: none)
  draw.circle(P(446, 77), radius: 16 * u, fill: white, stroke: none)
  draw.circle(P(462, 31), radius: 7 * u, fill: c-orange, stroke: none)
  draw.circle(P(418, 80), radius: 7 * u, fill: c-orange, stroke: none)
  // 右侧橙色图标（约 x 587~665，y 14~92）
  rrect(587, 14, 665, 92, 9, fill: c-orange, stroke: none)
  draw.circle(P(613, 39), radius: 16 * u, fill: white, stroke: none)
  draw.circle(P(641, 78), radius: 16 * u, fill: white, stroke: none)
  draw.circle(P(648, 29), radius: 7 * u, fill: c-cyan, stroke: none)
  draw.circle(P(604, 79), radius: 7 * u, fill: c-cyan, stroke: none)

  // -------------------------------------------------------------------
  // 7. 右侧实验条件框
  // -------------------------------------------------------------------
  rrect(770, 53, 1012, 270, 9)
  let cond-left = 806
  for (i, line) in (
    "1-dodecene",
    "water",
    "hydrogen",
    "n = 1000 rpm",
    "p = 40 bar",
    "T = 90 ° C",
  ).enumerate() {
    draw.content(
      P(cond-left, 84 + i * 35.5),
      text(size: 12.5pt, line),
      anchor: "west",
    )
  }

  // -------------------------------------------------------------------
  // 8. 右下图例框
  // -------------------------------------------------------------------
  rrect(770, 405, 1012, 571, 9)
  let lx = 793
  let tx = 820
  let rows = (435, 471, 506, 541)
  // 水
  diamond(lx, rows.at(0), c-cyan, r: 8)
  draw.content(P(tx, rows.at(0)), text(size: 12.5pt)[water], anchor: "west")
  // o/w 乳状液
  diamond(lx, rows.at(1), c-green, r: 8)
  draw.content(P(tx, rows.at(1)), text(size: 12.5pt)[o/w emulsion], anchor: "west")
  // w/o 乳状液
  dot(lx, rows.at(2), c-red, r: 8)
  draw.content(P(tx, rows.at(2)), text(size: 12.5pt)[w/o emulsion], anchor: "west")
  // 1-十二烯
  dot(lx, rows.at(3), c-orange, r: 8)
  draw.content(P(tx, rows.at(3)), text(size: 12.5pt)[1-dodecene], anchor: "west")
})
