// =====================================================================
// 图 3.21 —— 界面附近组分密度分布 ρ_i(z)（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_21.png（641×508 px）
//
// 内容：
//   * 横轴 z/nm（0~4.0），纵轴 ρ_i/kg m^-3（0~1000）；
//   * 蓝色虚线：陡峭上升的 S 形曲线，平台约 900；
//   * 黑色实线：另一组分的 S 形曲线，平台约 660；
//   * 黑色虚线：界面处的单峰分布（峰值约 184，位于 z≈1.5）；
//   * 坐标沿用原图像素（左上原点，y 向下），P(x,y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：641 px → 12 cm
#let u = 12 / 641
#set page(width: 12cm, height: 508 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-blue = rgb("#0EAEE5")
#let c-ink  = rgb("#1A1A1A")
#let axis-stroke = stroke(paint: c-ink, thickness: 0.8pt)
#let solid-stroke = stroke(paint: c-ink, thickness: 1.3pt)
#let blue-stroke  = stroke(paint: c-blue, thickness: 1.3pt, dash: (5pt, 2.5pt))
#let black-dash   = stroke(paint: c-ink, thickness: 1.2pt, dash: (4pt, 2.5pt))

// ---------------------------------------------------------------------
// 坐标系（原图像素）
// ---------------------------------------------------------------------
#let x0 = 114    // z = 0
#let y0 = 422.5  // ρ = 0
#let sx = 125    // 每单位 z 的像素数（4.0 → x=614）
#let sy = 0.4    // 每单位 ρ 的像素数（1000 → y=22.5）

// 光滑曲线（Catmull-Rom → 三次贝塞尔）
#let smooth(pts, st) = {
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = pts.at(calc.max(0, i - 1))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(n - 1, i + 2))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    draw.bezier(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)),
      P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), stroke: st)
  }
}

// 虚线曲线：密集采样后作为一条连续折线绘制，由 stroke 的 dash 统一控制虚线样式
#let dashed-curve(pts, st, sub: 8) = {
  let dense = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = pts.at(calc.max(0, i - 1))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(n - 1, i + 2))
    for k in range(sub) {
      let t = k / sub
      // Catmull-Rom 插值
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      dense.push((x, y))
    }
  }
  dense.push(pts.at(n - 1))
  draw.line(..dense.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// =====================================================================
// 数据曲线（像素点列）
// =====================================================================
// 蓝色虚线：z≈0~1.1 贴底，随后陡升至 900 平台，止于 z≈3.23
#let blue-pts = ((114, 420), (250, 420), (258, 418), (265, 410), (275, 392), (290, 339), (305, 269.5), (320, 212.5), (335, 162.5), (350, 132), (365, 108), (380, 89), (395, 79), (410, 72), (425, 69), (440, 67), (460, 66), (480, 65), (500, 65), (518, 65))
// 黑色实线：z≈1.8 起上升，平台约 660，延伸到右边界
#let solid-pts = ((315, 422), (320, 420), (325, 417), (330, 413), (335, 407), (340, 401), (345, 394), (350, 385), (360, 363), (370, 339), (380, 315), (390, 291), (400, 267), (410, 243), (420, 222), (430, 205.5), (440, 193), (450, 182.5), (460, 175), (470, 169), (480, 165), (490, 163), (500, 161.5), (510, 161), (530, 160), (550, 159), (580, 158), (614, 157.5))
// 黑色虚线：界面处的峰形曲线（峰 (300,349)）
#let bump-pts = ((236, 422), (246, 412), (252, 402), (260, 393), (270, 373), (280, 359), (290, 353), (300, 349), (310, 350), (320, 353), (330, 362), (340, 369), (350, 383), (360, 388), (370, 396), (380, 401), (400, 409), (420, 415), (450, 419), (500, 421), (560, 422))

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图全幅 641×508
  draw.rect(P(0, 0), P(641, 508), fill: white, stroke: none)

  // --- 坐标轴 ---
  draw.line(P(x0, 22), P(x0, y0), stroke: axis-stroke)
  draw.line(P(x0, y0), P(614, y0), stroke: axis-stroke)
  // x 轴：主刻度 0.5，次刻度 0.25
  for k in range(0, 9) {
    let z = k * 0.5
    let x = x0 + z * sx
    draw.line(P(x, y0), P(x, y0 + 7), stroke: axis-stroke)
    draw.content(P(x, y0 + 14), text(size: 8.5pt, fill: c-ink)[#calc.quo(k * 5, 10).#calc.rem(k * 5, 10)], anchor: "north")
    if k < 8 {
      let xm = x + 0.25 * sx
      draw.line(P(xm, y0), P(xm, y0 + 4), stroke: axis-stroke)
    }
  }
  draw.content(P((x0 + 614) / 2, 486), text(size: 10pt, fill: c-ink)[z/nm], anchor: "center")
  // y 轴：主刻度 100，次刻度 50
  for k in range(0, 11) {
    let rho = k * 100
    let y = y0 - rho * sy
    draw.line(P(x0, y), P(x0 - 7, y), stroke: axis-stroke)
    draw.content(P(x0 - 12, y), text(size: 8.5pt, fill: c-ink)[#rho], anchor: "east")
    if k < 10 {
      let ym = y - 50 * sy
      draw.line(P(x0, ym), P(x0 - 4, ym), stroke: axis-stroke)
    }
  }
  draw.content(P(18, 222), rotate(-90deg, origin: center, reflow: true,
    text(size: 10pt, fill: c-ink)[$rho_i$ / kg m#super[−3]]), anchor: "center")

  // --- 三条分布曲线 ---
  dashed-curve(blue-pts, blue-stroke)
  smooth(solid-pts, solid-stroke)
  dashed-curve(bump-pts, black-dash)
})
