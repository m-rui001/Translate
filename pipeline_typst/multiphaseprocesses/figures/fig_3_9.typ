// =====================================================================
// 图 3.9 —— C12E8 / 1-十二烯 / 水 体系的 Winsor 相图 (a) 与三元组成图 (b)
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_9.png（1061×493 px）
//
// (a) T / K 对 γ_{C12E8} 的相边界：两条折线（方形数据点）划分 Winsor I~IV 区，
//     标注 α = 0.5；
// (b) 三元相图（顶点 C12E8，左下 1-dodecene，右下 H2O）：0.25 实线、0.125 虚线网格，
//     蓝色双节线（蓝色方块为最佳组成）与一条黑色系线（黑色三角为端点）。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1061
#let H = 493
#let u = 18 / W // 18 cm 宽
#set page(width: 18cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色
// ---------------------------------------------------------------------
#let c-ink  = rgb("#1A1A1A")
#let c-grid = rgb("#A0A2A5") // 三元图网格灰
#let c-blue = rgb("#00A6E2") // 双节线与最佳点（蓝）
#let c-dark = rgb("#333333") // 系线端点三角

// 线型
#let ax-stroke = stroke(paint: c-ink, thickness: 1.1pt)
#let tick-stroke = stroke(paint: c-ink, thickness: 0.9pt)

// ---------------------------------------------------------------------
// 曲线平滑（Catmull-Rom）
// ---------------------------------------------------------------------
#let smooth(pts, n: 12) = {
  let m = pts.len()
  let out = ()
  for i in range(m - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, m - 1))
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.last())
  out
}

// 面板编号圆圈（a / b）
#let panel-tag(cx, cy, lab) = {
  draw.circle(P(cx, cy), radius: 18 * u, stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.content(P(cx, cy), text(size: 15pt, font: "Times New Roman", style: "italic", weight: "bold")[#lab], anchor: "center")
}

// 三元图几何：顶点 C12E8（top）、左下 1-dodecene、右下 H2O
#let tx_ = 822.0
#let ty_ = 88.0
#let lx_ = 637.0
#let ly_ = 406.0
#let rx_ = 1003.0
// 重心坐标：t = 顶点组分（C12E8），r = 右角组分（H2O）
#let tri(t, r) = (lx_ + t * (tx_ - lx_) + r * (rx_ - lx_), ly_ + t * (ty_ - ly_))

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 面板编号
  panel-tag(31, 31, "a")
  panel-tag(600, 31, "b")

  // ======================= 面板 (a) =======================
  // 坐标系：x 0.00~0.25 → px 90~527（1748 px/单位）；T 330~360 K → px 406~79（10.9 px/K）
  let ax0 = 90
  let ax1 = 527
  let ay0 = 406
  let ay1 = 79
  let px(g) = ax0 + g * (ax1 - ax0) / 0.25
  let py(T) = ay0 - (T - 330) * (ay0 - ay1) / 30

  // 坐标轴（L 形）
  draw.line(P(ax0, ay0), P(ax1 + 10, ay0), stroke: ax-stroke)
  draw.line(P(ax0, ay0), P(ax0, ay1 - 10), stroke: ax-stroke)

  // x 轴刻度：每 0.025 一个，奇数位（0.05 倍数）标数字
  for k in range(0, 11) {
    let g = k * 0.025
    let x = px(g)
    draw.line(P(x, ay0), P(x, ay0 + 7), stroke: tick-stroke)
  }
  // 手工写刻度数字（避免浮点尾数）
  let gvals = ("0.00", "0.05", "0.10", "0.15", "0.20", "0.25")
  for k in range(0, 6) {
    draw.content(P(px(k * 0.05), ay0 + 25), text(size: 9pt)[#gvals.at(k)], anchor: "center")
  }
  // y 轴刻度：每 2.5 K 一个（无数字），每 5 K 标数字
  for k in range(0, 13) {
    let T = 330 + k * 2.5
    let y = py(T)
    draw.line(P(ax0, y), P(ax0 - 7, y), stroke: tick-stroke)
    if calc.rem(k, 2) == 0 {
      draw.content(P(ax0 - 14, y), text(size: 9pt)[#str(330 + int(k / 2) * 5)], anchor: "east")
    }
  }
  // 轴标签
  draw.content(P(27, 256), rotate(-90deg, text(size: 13pt)[T / K]), anchor: "center")
  draw.content(P(308, 462), text(size: 13pt)[γ#sub[C#sub[12]E#sub[8]]], anchor: "center")

  // 两条折线及其方形数据点（自原图逐点量取坐标）
  // 上支（Winsor II/III 边界）
  let up-pts = (
    (118.5, 203), (152.5, 166), (183.0, 128.5), (225.5, 119.0),
    (267.0, 147.5), (308.5, 159.6), (355.5, 197.0), (394.0, 226.5),
    (418.5, 235.0),
  )
  // 下支（Winsor I/III/IV 边界）
  let low-pts = (
    (119.5, 283.0), (126.0, 269.5), (143.4, 280.5), (162.4, 287.5), (182.6, 298.5),
    (203.0, 268.5), (221.4, 269.5), (246.6, 263.6), (262.5, 276.0),
    (279.5, 265.0), (298.5, 263.6), (320.0, 257.0), (341.6, 256.6),
    (363.0, 250.5), (392.5, 249.0), (418.0, 245.5),
  )
  // 右支（两相边界汇合后向右上）
  let right-pts = ((418.5, 235.0), (444.5, 233.5), (469.6, 230.5), (483.0, 225.0))
  // 陡降支（Winsor I/IV 边界，自下支末端向下）
  let down-pts = ((418.0, 245.5), (452.0, 349.5), (466.5, 358.0), (481.0, 367.0))

  let sq-stroke = stroke(paint: c-ink, thickness: 1.0pt)
  for chain in (up-pts, low-pts, right-pts, down-pts) {
    // 连线
    draw.line(..chain.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    // 方形数据点（半边长 5.0 px）
    for p in chain {
      draw.rect(
        P(p.at(0) - 5.0, p.at(1) - 5.0), P(p.at(0) + 5.0, p.at(1) + 5.0),
        fill: c-ink, stroke: none,
      )
    }
  }

  // 区域与条件标签
  draw.content(P(355, 107), text(size: 8.5pt)[Winsor II], anchor: "center")
  draw.content(P(205, 200), text(size: 8.5pt)[Winsor III], anchor: "center")
  draw.content(P(474, 268), text(size: 8.5pt)[Winsor IV], anchor: "center")
  draw.content(P(335, 327), text(size: 8.5pt)[Winsor I], anchor: "center")
  draw.content(P(142, 380), text(size: 9.5pt)[α=0.5], anchor: "center")

  // ======================= 面板 (b) =======================
  // 网格：实线 0.25 / 0.50 / 0.75，虚线 0.125 / 0.375 / 0.625 / 0.875
  let gst = stroke(paint: c-grid, thickness: 0.8pt)
  for k in range(1, 8) {
    let f = k / 8
    // 平行于左、右两边的网格线均为实线（每 0.125 一条）
    draw.line(P(..tri(0, f)), P(..tri(1 - f, f)), stroke: gst)
    draw.line(P(..tri(0, 1 - f)), P(..tri(1 - f, 0)), stroke: gst)
    // 平行于底边的网格线（全部实线，与原图一致）
    draw.line(P(..tri(f, 0)), P(..tri(f, 1 - f)), stroke: gst)
  }

  // 三角形黑色边框
  draw.line(P(lx_, ly_), P(rx_, ly_), P(tx_, ty_), close: true, stroke: stroke(paint: c-ink, thickness: 1.3pt))

  // 边上刻度短线（每 0.25）
  for k in range(1, 4) {
    let f = k / 4
    let p = tri(0, f)
    draw.line(P(p.at(0), ly_ - 5), P(p.at(0), ly_ + 5), stroke: tick-stroke)
    let q = tri(1 - f, 0)
    draw.line(P(q.at(0) - 4.3, q.at(1) - 2.5), P(q.at(0) + 4.3, q.at(1) + 2.5), stroke: tick-stroke)
    let s = tri(1 - f, f)
    draw.line(P(s.at(0) - 4.3, s.at(1) + 2.5), P(s.at(0) + 4.3, s.at(1) - 2.5), stroke: tick-stroke)
  }

  // 刻度数字
  let tvals = ("0.00", "0.25", "0.50", "0.75", "1.00")
  let rvals = ("1.0", "0.75", "0.50", "0.25", "0.00")
  for k in range(0, 5) {
    let f = k / 4
    // 左边：1-dodecene 分数（0.00 在顶点 → 1.00 在左下角）
    let pl = tri(1 - f, 0)
    draw.content(P(pl.at(0) - 34, pl.at(1) - 14), text(size: 9.5pt)[#tvals.at(k)], anchor: "center")
    // 右边：C12E8 分数（1.0 在顶点 → 0.00 在右下角）
    let pr = tri(1 - f, f)
    draw.content(P(pr.at(0) + 18, pr.at(1)), text(size: 9.5pt)[#rvals.at(k)], anchor: "west")
    // 底边：H2O 分数（0.00 在左下 → 1.00 在右下）
    let pb = tri(0, f)
    draw.content(P(pb.at(0), ly_ + 17), text(size: 9.5pt)[#tvals.at(k)], anchor: "center")
  }

  // 轴标题
  draw.content(P(651, 215), rotate(-60deg, text(size: 12pt)[w#sub[1-dodecene]]), anchor: "center")
  draw.content(P(995, 224), rotate(60deg, text(size: 12pt)[w#sub[C#sub[12]E#sub[8]]]), anchor: "center")
  draw.content(P(820, 454), text(size: 12pt)[w#sub[H#sub[2]O]], anchor: "center")

  // 黑色系线：从左下角附近指向黑三角
  draw.line(P(644, 402), P(927, 357), stroke: stroke(paint: c-ink, thickness: 1.5pt))
  // 黑色三角形（富 C12E8 相端点）
  draw.line(
    P(926, 351), P(934, 363), P(918, 363),
    close: true, fill: c-dark, stroke: none,
  )

  // 蓝色双节线：左段缓升至最佳点 (889,342)，右段下降至右下角
  let bleft = (
    (642, 403), (660, 398.5), (700, 388.5), (740, 378.5), (780, 368.5),
    (820, 359.5), (840, 354.5), (860, 349.5), (880, 344.5), (889, 342),
  )
  let bright = (
    (889, 342), (900, 347), (920, 359.5), (940, 371), (960, 383),
    (980, 395), (999, 404),
  )
  draw.line(..smooth(bleft).map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-blue, thickness: 1.8pt))
  draw.line(..smooth(bright).map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-blue, thickness: 1.8pt))
  // 蓝色方块（最佳组成点）
  draw.rect(P(882, 333), P(896, 347), fill: c-blue, stroke: none)
  // 左下角蓝色小三角（两相端点）
  draw.line(
    P(644, 398), P(649, 405.5), P(639, 405.5),
    close: true, fill: c-blue, stroke: none,
  )
})
