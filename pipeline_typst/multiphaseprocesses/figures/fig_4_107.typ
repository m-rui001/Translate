// =====================================================================
// 图 4.107 —— 归一化通量随压力的变化 (a) 与膜表面/截面 SEM 形貌 (b)(c)
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_107.png（1061×557 px）
//
// (a) 折线图：J/J_wash 对 p [bar]，三组体系（–1-dodecene 黑圆虚线、H2O 灰圆实线、
//     H2OOO 绿菱形实线），带误差棒；
// (b)(c) 扫描电镜照片（以纯矢量灰度纹理模拟）：新鲜膜 / 使用后膜表面、膜截面，
//     含比例尺（1 µm / 200 nm）与仪器信息条。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1061
#let H = 557
#let u = 19 / W // 19 cm 宽
#set page(width: 19cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色
// ---------------------------------------------------------------------
#let c-ink   = rgb("#1F1F1F")
#let c-gray  = rgb("#939597") // H2O 灰圆
#let c-green = rgb("#89C763") // H2OOO 绿菱形
#let c-grid  = rgb("#BFBFBF") // 网格
#let c-sembar = rgb("#2A2A2A") // SEM 信息条底色

// ---------------------------------------------------------------------
// 伪随机纹理 helper（确定性，无外部依赖）
// ---------------------------------------------------------------------
#let pr(i, seed) = {
  let v = calc.sin(i * 12.9898 + seed * 78.233) * 43758.5453
  let f = v - calc.floor(v)
  if f < 0 { f + 1 } else { f }
}

// 生成灰度颜色：v ∈ [0,1]，0 黑 1 白
#let gray(v) = {
  let n = int(calc.round(255 * v))
  rgb(n, n, n)
}

// 膜表面纹理（多孔颗粒感）：在矩形 (x0,y0)-(x1,y1) 内确定性撒布灰色圆斑
#let texture-pores(x0, y0, x1, y1, seed, n: 500, pores: 36) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#7E7E7E"), stroke: none)
  let w = x1 - x0
  let h = y1 - y0
  // 细颗粒噪点（营造 SEM 表面粗糙感）
  for i in range(n) {
    let a = pr(i * 2 + 1, seed)
    let b = pr(i * 2 + 2, seed)
    let k = pr(i * 2 + 3, seed + 3)
    let x = x0 + 2 + a * (w - 4)
    let y = y0 + 2 + b * (h - 4)
    let r = 0.7 + k * 2.4
    let gv = 0.36 + pr(i + 7, seed + 5) * 0.5
    draw.circle(P(x, y), radius: r * u, fill: gray(gv), stroke: none)
  }
  // 深色孔洞
  for i in range(pores) {
    let a = pr(i * 3 + 11, seed + 9)
    let b = pr(i * 3 + 12, seed + 4)
    let k = pr(i * 3 + 13, seed + 8)
    let x = x0 + 8 + a * (w - 16)
    let y = y0 + 8 + b * (h - 16)
    let r = 2.0 + k * 2.6
    draw.circle(P(x, y), radius: r * u, fill: gray(0.16 + k * 0.12), stroke: none)
  }
}

// 膜表面纹理（纤维网状）：灰色底上交错亮/暗短纤维
#let texture-fibers(x0, y0, x1, y1, seed, n: 320) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#5E5E5E"), stroke: none)
  let w = x1 - x0
  let h = y1 - y0
  // 先铺一些灰色团块形成明暗起伏
  for i in range(160) {
    let a = pr(i * 2 + 1, seed)
    let b = pr(i * 2 + 2, seed + 2)
    let k = pr(i * 2 + 3, seed + 4)
    let x = x0 + a * w
    let y = y0 + b * h
    let r = 3 + k * 7
    draw.circle(P(x, y), radius: r * u, fill: gray(0.3 + pr(i + 9, seed) * 0.45), stroke: none)
  }
  // 亮色弯曲短纤维
  for i in range(n) {
    let a = pr(i * 4 + 21, seed + 6)
    let b = pr(i * 4 + 22, seed + 11)
    let t = pr(i * 4 + 23, seed + 1)
    let k = pr(i * 4 + 24, seed + 5)
    let x = x0 + 4 + a * (w - 8)
    let y = y0 + 4 + b * (h - 8)
    let ang = t * 360deg
    let len = 3 + k * 8
    let x2 = x + len * calc.cos(ang)
    let y2 = y + len * calc.sin(ang)
    let mx = (x + x2) / 2 + 3 * calc.sin(ang + 90deg)
    let my = (y + y2) / 2 - 3 * calc.cos(ang + 90deg)
    draw.line(P(x, y), P(mx, my), P(x2, y2), stroke: stroke(paint: gray(0.68 + k * 0.3), thickness: 1.2pt))
  }
}

// 膜截面纹理（竖直孔道 + 表层致密层）
#let texture-section(x0, y0, x1, y1, seed, top-band: 22, channels: 36) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#6B6B6B"), stroke: none)
  let w = x1 - x0
  let h = y1 - y0
  // 全断面随机灰斑（明暗起伏）
  for i in range(420) {
    let a = pr(i * 2 + 1, seed)
    let b = pr(i * 2 + 2, seed + 2)
    let k = pr(i * 2 + 3, seed + 4)
    let x = x0 + a * w
    let y = y0 + 4 + b * (h - 8)
    let r = 1.8 + k * 6.5
    draw.circle(P(x, y), radius: r * u, fill: gray(0.26 + pr(i, seed + 7) * 0.52), stroke: none)
  }
  // 水平层状明暗条带（截面中部的横向纹理）
  for i in range(9) {
    let yy = y0 + top-band + 12 + i * (h - top-band - 20) / 9 + 6 * calc.sin(i * 1.7 + seed)
    draw.line(
      P(x0 + 4, yy), P(x1 - 4, yy + 4 * calc.cos(i * 2.1)),
      stroke: stroke(paint: gray(0.32 + 0.02 * calc.rem(i, 3)), thickness: (2.0 + 1.5 * pr(i, seed + 13)) * 1pt),
    )
  }
  // 竖直暗孔道（略带弯曲的指状孔）
  for i in range(channels) {
    let a = pr(i * 3 + 31, seed + 3)
    let b = pr(i * 3 + 32, seed + 9)
    let k = pr(i * 3 + 33, seed + 12)
    let x = x0 + 2 + a * (w - 4)
    let y0c = y0 + top-band + 2 + b * 16
    let y1c = y0 + top-band + 0.28 * h + k * 0.62 * h
    let wob = (a - 0.5) * 9
    draw.line(
      P(x, y0c), P(x + wob, (y0c + y1c) / 2), P(x + wob * 0.4, y1c),
      stroke: stroke(paint: gray(0.13 + k * 0.14), thickness: (1.4 + k * 2.4) * 1pt),
    )
  }
  // 顶部致密皮层（较亮的细带）
  draw.rect(P(x0, y0), P(x1, y0 + top-band), fill: rgb("#8E8E8E"), stroke: none)
  for i in range(110) {
    let a = pr(i * 2 + 51, seed)
    let b = pr(i * 2 + 52, seed + 1)
    let k = pr(i * 2 + 53, seed + 2)
    draw.circle(
      P(x0 + a * w, y0 + 1 + b * (top-band - 2)),
      radius: (0.8 + k * 2.6) * u,
      fill: gray(0.4 + k * 0.42),
      stroke: none,
    )
  }
  // 皮层下方一排浅色小孔
  for i in range(26) {
    let a = pr(i * 2 + 71, seed + 4)
    let k = pr(i * 2 + 72, seed + 5)
    draw.circle(
      P(x0 + 6 + a * (w - 12), y0 + top-band + 3 + k * 9),
      radius: (1.8 + k * 2.2) * u,
      fill: gray(0.82),
      stroke: none,
    )
  }
}

// SEM 信息条（深灰底 + 极小白色仪器文字）
#let info-bar(x0, y0, x1, y1, lines) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: c-sembar, stroke: none)
  let n = lines.len()
  let dy = (y1 - y0) / n
  for (i, lab) in lines.enumerate() {
    draw.content(
      P(x0 + 4, y0 + dy * (i + 0.5)),
      text(size: 3.6pt, fill: white)[#lab],
      anchor: "west",
    )
  }
}

// 比例尺（水平线段 + 两端竖线）
#let scale-bar(cx, y, half: 34) = {
  draw.line(P(cx - half, y), P(cx + half, y), stroke: stroke(paint: c-ink, thickness: 2.0pt))
  draw.line(P(cx - half, y - 6), P(cx - half, y + 6), stroke: stroke(paint: c-ink, thickness: 2.0pt))
  draw.line(P(cx + half, y - 6), P(cx + half, y + 6), stroke: stroke(paint: c-ink, thickness: 2.0pt))
}

// 面板编号圆圈
#let panel-tag(cx, cy, lab) = {
  draw.circle(P(cx, cy), radius: 17 * u, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(cx, cy), text(size: 14pt, style: "italic", weight: "bold")[#lab], anchor: "center")
}

// 数据标记
#let mk-circle(x, y, col) = {
  draw.circle(P(x, y), radius: 6.2 * u, fill: col, stroke: stroke(paint: c-ink, thickness: 1.0pt))
}
#let mk-diamond(x, y, col) = {
  draw.line(
    P(x, y - 7.5), P(x + 7.5, y), P(x, y + 7.5), P(x - 7.5, y),
    close: true, fill: col, stroke: stroke(paint: c-ink, thickness: 1.0pt),
  )
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======================= 面板 (a) =======================
  // 坐标范围：p 0~5 bar → px 73~439；J/J_wash 0~3.5 → px 438~120
  let ax0 = 73
  let ax1 = 439
  let ay0 = 438
  let ay1 = 120
  let px(p) = ax0 + p * (ax1 - ax0) / 5
  let py(v) = ay0 - v * (ay0 - ay1) / 3.5

  panel-tag(32, 29, "a")

  // 网格（竖直每 1 bar，水平每 0.5）
  for k in range(1, 5) {
    draw.line(P(px(k), ay0), P(px(k), ay1), stroke: stroke(paint: c-grid, thickness: 0.9pt))
  }
  for k in range(1, 7) {
    draw.line(P(ax0, py(k * 0.5)), P(ax1, py(k * 0.5)), stroke: stroke(paint: c-grid, thickness: 0.9pt))
  }
  // 坐标框
  draw.rect(P(ax0, ay1), P(ax1, ay0), fill: none, stroke: stroke(paint: c-ink, thickness: 1.3pt))

  // 刻度数字
  for k in range(0, 6) {
    draw.content(P(px(k), ay0 + 22), text(size: 11pt)[#str(k)], anchor: "center")
  }
  let ylabs = ("0", "0.5", "1", "1.5", "2", "2.5", "3", "3.5")
  for k in range(0, 8) {
    draw.content(P(ax0 - 10, py(k * 0.5)), text(size: 11pt)[#ylabs.at(k)], anchor: "east")
  }
  // 轴标签
  draw.content(P(252, 485), text(size: 12pt)[Pressure p [bar]], anchor: "center")
  draw.content(
    P(25, 278),
    rotate(-90deg, text(size: 12pt)[Normalized flux J/J#sub[wash] [-]]),
    anchor: "center",
  )

  // 数据（由原图逐点量取；x=0 时三组均为 0）
  let black-pts = ((0, 0), (1, 0.257), (2, 0.499), (3, 0.756), (4, 1.100))
  let gray-pts  = ((0, 0), (1, 0.177), (2, 0.571), (3, 1.217), (4, 2.043))
  let green-pts = ((0, 0), (1, 0.044), (2, 0.099), (3, 0.187), (4, 0.286))

  // 误差棒（竖直，带上下短横）
  let errbar(x, y, e) = {
    draw.line(P(x, y - e), P(x, y + e), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    draw.line(P(x - 4, y - e), P(x + 4, y - e), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    draw.line(P(x - 4, y + e), P(x + 4, y + e), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  }
  // 误差幅度（像素；来自原图）
  errbar(px(1), py(0.257), 6)
  errbar(px(1), py(0.177), 5)
  errbar(px(2), py(0.499), 7)
  errbar(px(2), py(0.571), 8)
  errbar(px(3), py(0.756), 9)
  errbar(px(3), py(1.217), 19)
  errbar(px(4), py(1.100), 12)
  errbar(px(4), py(2.043), 36)

  // 折线：黑圆虚线、灰圆实线、绿菱形实线
  let dashed-chain(pts, col) = {
    for i in range(pts.len() - 1) {
      let a = pts.at(i)
      let b = pts.at(i + 1)
      let x0 = px(a.at(0))
      let y0 = py(a.at(1))
      let x1 = px(b.at(0))
      let y1 = py(b.at(1))
      let len = calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0))
      // 长虚线：dash 22 px、gap 13 px（与原图一致）
      let step = 35
      let n = int(len / step) + 1
      for j in range(n) {
        let d0 = j * step
        let d1 = calc.min(d0 + 22, len)
        if d0 < len {
          let t0 = d0 / len
          let t1 = d1 / len
          draw.line(
            P(x0 + (x1 - x0) * t0, y0 + (y1 - y0) * t0),
            P(x0 + (x1 - x0) * t1, y0 + (y1 - y0) * t1),
            stroke: stroke(paint: col, thickness: 1.6pt),
          )
        }
      }
    }
  }
  dashed-chain(black-pts, c-ink)
  draw.line(..gray-pts.map(p => P(px(p.at(0)), py(p.at(1)))), stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.line(..green-pts.map(p => P(px(p.at(0)), py(p.at(1)))), stroke: stroke(paint: c-ink, thickness: 1.4pt))

  // 数据点符号
  for p in black-pts { mk-circle(px(p.at(0)), py(p.at(1)), c-ink) }
  for p in gray-pts { mk-circle(px(p.at(0)), py(p.at(1)), c-gray) }
  for p in green-pts { mk-diamond(px(p.at(0)), py(p.at(1)), c-green) }

  // 图例框（圆角矩形）
  draw.rect(
    P(88, 128), P(290, 203),
    fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt), radius: 7 * u,
  )
  // 图例内容：短线段 + 标记 + 文字
  let legend-row(y, label, col, shape) = {
    draw.line(P(96, y), P(128, y), stroke: stroke(paint: c-ink, thickness: 1.4pt))
    if shape == "circle" { mk-circle(110, y, col) } else { mk-diamond(110, y, col) }
    draw.content(P(134, y), text(size: 11pt)[#label], anchor: "west")
  }
  legend-row(142, [–1-dodecene], c-ink, "circle")
  legend-row(162, [H2O], c-gray, "circle")
  legend-row(182, [H2OOO], c-green, "diamond")

  // ======================= 面板 (b)：膜表面 SEM =======================
  panel-tag(478, 31, "b")

  // --- 上：fresh membrane ---
  // 图像块（宽部 465..706 × 68..247 + 左下延伸 465..551 × 247..305）
  texture-pores(465, 68, 706, 247, 3.7, n: 300, pores: 30)
  texture-pores(465, 247, 551, 305, 3.7, n: 80, pores: 10)
  // 仪器信息条（位于左下延伸块底部）
  info-bar(465, 287, 551, 303, ("S-4800 5.0kV 8.6mm x10.0k SE(M)",))
  // 文字说明与比例尺（右侧白底区域）
  draw.rect(P(551, 247), P(706, 305), fill: white, stroke: none)
  draw.content(P(632, 262), text(size: 11.5pt)[fresh membrane], anchor: "center")
  draw.content(P(632, 281), text(size: 11.5pt)[1 µm], anchor: "center")
  scale-bar(632, 294, half: 32)

  // --- 下：used membrane ---
  texture-fibers(465, 306, 703, 497, 8.1, n: 150)
  texture-fibers(465, 497, 547, 544, 8.1, n: 40)
  info-bar(465, 526, 547, 542, ("S-4800 5.0kV 8.6mm x10.0k SE(M)",))
  draw.rect(P(547, 497), P(703, 544), fill: white, stroke: none)
  draw.content(P(630, 512), text(size: 11.5pt)[used membrane], anchor: "center")
  draw.content(P(630, 530), text(size: 11.5pt)[1 µm], anchor: "center")
  scale-bar(630, 540, half: 32)

  // ======================= 面板 (c)：膜截面 SEM =======================
  panel-tag(740, 31, "c")

  // --- 上：截面（1 µm） ---
  texture-section(727, 68, 1048, 281, 5.3, top-band: 26, channels: 44)
  // 左下白色块 + 比例尺
  draw.rect(P(727, 281), P(776, 300), fill: white, stroke: none)
  draw.content(P(751, 286), text(size: 10pt)[1 µm], anchor: "center")
  scale-bar(750, 295, half: 16)
  // 仪器信息条（两行）
  info-bar(776, 283, 1048, 300, (
    "HV 5.00 kV | WD 6.6 mm | VP850S | Zentrum für Elektronenmikroskopie TU Berlin",
    "Mag 10.00 KX | 30.0 nm | 5.0 um | 1.0 um",
  ))

  // --- 下：截面（200 nm） ---
  texture-section(727, 307, 1048, 524, 9.9, top-band: 30, channels: 50)
  draw.rect(P(727, 500), P(764, 544), fill: white, stroke: none)
  draw.content(P(746, 512), text(size: 10.5pt)[200 nm], anchor: "center")
  scale-bar(748, 530, half: 17)
  info-bar(766, 526, 1048, 544, (
    "HV 5.00 kV | WD 6.6 mm | VP850S | Zentrum für Elektronenmikroskopie TU Berlin",
    "Mag 100.00 KX | 30.0 nm | 500 nm | 200 nm",
  ))
})
