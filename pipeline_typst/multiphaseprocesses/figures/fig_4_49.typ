// =====================================================================
// 图 4.49 —— 不同 TX-100 浓度下液滴/固体颗粒的沉降速度随时间变化
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_49.png（706×536 px）
//
// 画面构成：
//   * 二维坐标图：横轴 时间 t / s（0~8），纵轴 沉降速度 v_P / mm·s⁻¹（55~80）；
//   * 四条实验曲线：c_TX100 = 0、0.01、0.1、1 mmol·L⁻¹（含噪声的灰色/黑色带）；
//   * 红色细线为“solid particle”的平滑曲线；
//   * 右上两个示意图形：流体颗粒（液滴，内部环流）与固体颗粒（表面尖刺）；
//   * 右下图例框：1-octanol/water，TX-100(CMC 0.2 mmol L⁻¹)，d_p = 2.0 mm，
//     fluid particle（黑线）/ solid particle（红线）。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 统一换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 15cm
#let u = W / 706
#set page(width: W, height: 536 * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let ink   = rgb("#221F20") // 文字、坐标轴
#let gridc = rgb("#CFCFCF") // 网格线
#let red   = rgb("#D83C4A") // 固体颗粒曲线
#let g1    = rgb("#A9ABAE") // 0.01 mmol/L 曲线（浅灰）
#let g2    = rgb("#77767A") // 0.1  mmol/L 曲线（中灰）
#let g3    = rgb("#333132") // 1    mmol/L 曲线（深色）
#let pane  = rgb("#EAEAEA") // 图例框/示意图的浅灰底

// ---------------------------------------------------------------------
// 坐标换算：t（s）→ 像素 x；v（mm/s）→ 像素 y
//   绘图区：x 100..684 对应 t 0..8；y 452..20 对应 v 55..80
// ---------------------------------------------------------------------
#let X(t) = 100 + 73 * t
#let Y(v) = 452 - 17.2 * (v - 55)

// 画直线段
#let seg(x0, y0, x1, y1, st: stroke(paint: ink, thickness: 1.1pt)) = draw.line(P(x0, y0), P(x1, y1), stroke: st)

// 确定性伪随机数（0~1），用于生成与原图一致的噪声带
#let rnd(i, seed) = {
  let v = calc.sin(i * 12.9898 + seed * 78.233) * 43758.5453
  v - calc.floor(v)
}

// 分段线性插值：pts 为 (x, y) 列表
#let interp(pts, x) = {
  if x <= pts.at(0).at(0) { return pts.at(0).at(1) }
  for i in range(pts.len() - 1) {
    let (x0, y0) = pts.at(i)
    let (x1, y1) = pts.at(i + 1)
    if x >= x0 and x <= x1 {
      return y0 + (y1 - y0) * (x - x0) / (x1 - x0)
    }
  }
  return pts.at(pts.len() - 1).at(1)
}

// 上升项：t=0 附近从底部 (y≈452) 迅速升至平台
#let rise(x, x0, y0, tau) = y0 + (452 - y0) * calc.exp(-(x - x0) / tau)

// 噪声曲线带：以中心线 plateau 为基础，上下边界加确定性随机抖动
#let band(x0, x1, plateau, amp, seed, color) = {
  let upper = ()
  let lower = ()
  let k = 0
  let x = x0
  while x <= x1 {
    let cy = rise(x, x0, interp(plateau, x), 4.6)
    let r1 = rnd(k, seed)
    let r2 = rnd(k, seed + 17.3)
    // 偶发的大尖峰（原图中可见的竖向毛刺）
    let sp1 = if r1 > 0.86 { 1.9 } else { 1.0 }
    let sp2 = if r2 > 0.86 { 1.9 } else { 1.0 }
    upper.push((x, cy - amp * (0.35 + 0.55 * r1) * sp1))
    lower.push((x, cy + amp * (0.35 + 0.55 * r2) * sp2))
    x += 1.6
    k += 1
  }
  draw.line(
    ..upper.map(p => P(p.at(0), p.at(1))),
    ..lower.rev().map(p => P(p.at(0), p.at(1))),
    close: true, fill: color, stroke: none,
  )
}

// 平滑曲线（指数上升至平台）
#let smooth(x0, x1, plateau, tau, color, w) = {
  let pts = ()
  let x = x0
  while x <= x1 {
    pts.push(P(x, rise(x, x0, plateau, tau)))
    x += 2
  }
  draw.line(..pts, stroke: stroke(paint: color, thickness: w))
}

// 曲线带所在坐标（原图像素，由 v 值经 Y 换算得到 y 像素）
#let y-v(v) = Y(v)

#canvas({
  // 铺满整页的白色底板，固定画布边界
  draw.rect((0cm, 0cm), (W, -536 * u), fill: white, stroke: none)

  // =================================================================
  // 1. 绘图区：网格、边框、曲线
  // =================================================================
  // 网格线（浅灰虚线）：竖线 t = 2,4,6；横线 v = 60,65,70,75
  let gst = stroke(paint: gridc, thickness: 0.8pt, dash: (2.2pt, 1.8pt))
  for t in (2, 4, 6) {
    seg(X(t), 20, X(t), 452, st: gst)
  }
  for v in (60, 65, 70, 75) {
    seg(100, Y(v), 684, Y(v), st: gst)
  }

  // ---- 四条含噪声的曲线带（按浓度由浅到深叠放）----
  // 0.01 mmol/L（浅灰）：平台 75→73 mm/s
  band(114, 560, ((114, 104), (140, 104), (200, 98), (246, 111), (319, 129), (392, 151), (465, 163), (538, 185), (560, 192)), 34, 1.0, g1)
  // 0.1 mmol/L（中灰）
  band(113, 575, ((113, 190), (140, 180), (220, 176), (300, 180), (380, 188), (460, 196), (520, 203), (575, 210)), 30, 2.5, g2)
  // 1 mmol/L（深色）
  band(113, 604, ((113, 214), (140, 205), (250, 205), (380, 208), (500, 212), (604, 215)), 22, 4.1, g3)

  // ---- 红色：solid particle 平滑曲线（指数上升至 69.4）----
  smooth(109, 588, y-v(69.4), 4.2, red, 2.0pt)

  // ---- 黑色：0 mmol/L（fluid particle）平滑曲线，平台 75.3 ----
  smooth(110, 597, 102, 5.2, ink, 1.5pt)

  // 绘图区外框
  draw.rect(P(100, 20), P(684, 452), fill: none, stroke: stroke(paint: ink, thickness: 0.9pt))

  // =================================================================
  // 2. 坐标轴刻度与标签
  // =================================================================
  for t in range(0, 9, step: 2) {
    draw.content(P(X(t), 466), text(size: 11.5pt, fill: ink)[#t], anchor: "center")
  }
  for v in range(55, 81, step: 5) {
    draw.content(P(90, Y(v)), text(size: 11.5pt, fill: ink)[#v], anchor: "east")
  }
  draw.content(P(375, 486), text(size: 13pt, fill: ink)[Time t [s]], anchor: "center")
  // 纵轴标题（逆时针旋转 90°）
  draw.content(
    P(28, 235),
    text(size: 13pt, fill: ink)[Sedimentation velocity v#sub[P] [mm s#super[−1]]],
    anchor: "center", angle: 90deg,
  )

  // =================================================================
  // 3. 曲线标注与引线
  // =================================================================
  // c_TX100 = 0 mmol L⁻¹（位于顶部平台线上方）
  draw.content(
    P(354, 69),
    text(size: 12.5pt, fill: ink)[#emph[c]#sub[TX100]= 0 mmol L#super[−1]],
    anchor: "west",
  )
  // 0.01 mmol L⁻¹ 与 0.1 mmol L⁻¹ 标注（直接放在对应曲线带旁）
  draw.content(P(448, 122), text(size: 12pt, fill: ink)[0.01 mmol L#super[−1]], anchor: "west")
  draw.content(P(482, 174), text(size: 12pt, fill: ink)[0.1 mmol L#super[−1]], anchor: "west")
  // 1 mmol L 标注及引线
  seg(183, 212, 247, 288, st: stroke(paint: ink, thickness: 1.1pt))
  draw.content(P(170, 303), text(size: 12pt, fill: ink)[1 mmol L], anchor: "west")

  // =================================================================
  // 4. 右上角示意图：流体颗粒与固体颗粒
  // =================================================================
  // ---- 流体颗粒（液滴，内部双涡环流）中心 (634,101)，半径 39 ----
  draw.circle(P(634, 101), radius: 41 * u, fill: white, stroke: stroke(paint: ink, thickness: 1.8pt))
  // 左半“C”形环流（开口向右）与右半“Ɔ”形环流（开口向左），各带一个小椭圆
  let half(c0, c1) = {
    let pts = range(0, 31).map(i => {
      let a = (c0 + (c1 - c0) * i / 30) * 1deg
      P(634 + 30 * calc.cos(a), 101 - 37 * calc.sin(a))
    })
    draw.line(..pts, stroke: stroke(paint: ink, thickness: 1.5pt))
  }
  half(90, 270)
  half(270, 450)
  let oval(cx, cy, rx, ry, st) = {
    let pts = range(0, 25).map(i => {
      let a = 2 * calc.pi * i / 24
      P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
    })
    draw.line(..pts, close: true, stroke: st)
  }
  oval(614, 101, 5, 14, stroke(paint: ink, thickness: 1.2pt))
  oval(654, 101, 5, 14, stroke(paint: ink, thickness: 1.2pt))

  // ---- 固体颗粒（表面带尖刺的圆）中心 (635,202) ----
  draw.circle(P(635, 202), radius: 36 * u, fill: white, stroke: stroke(paint: ink, thickness: 1.6pt))
  // 20 个沿圆周均布的小三角刺（底边贴圆，尖端朝外）
  let nsp = 20
  for i in range(nsp) {
    let a = 2 * calc.pi * i / nsp
    let da = 0.075
    let r0 = 36
    let r1 = 47
    let b1 = (635 + r0 * calc.cos(a - da), 202 + r0 * calc.sin(a - da))
    let b2 = (635 + r0 * calc.cos(a + da), 202 + r0 * calc.sin(a + da))
    let tip = (635 + r1 * calc.cos(a + 0.03), 202 + r1 * calc.sin(a + 0.03))
    draw.line(P(b1.at(0), b1.at(1)), P(tip.at(0), tip.at(1)), P(b2.at(0), b2.at(1)), close: true, fill: ink, stroke: none)
  }

  // =================================================================
  // 5. 右下图例框
  // =================================================================
  draw.rect(
    P(342, 260), P(676, 442),
    fill: white, stroke: stroke(paint: ink, thickness: 1.1pt),
    radius: 10 * u,
  )
  draw.content(P(383, 283), text(size: 12pt, fill: ink)[1-octanol/water], anchor: "west")
  draw.content(P(382, 313), text(size: 12pt, fill: ink)[TX-100(CMC 0.2 mmol L#super[−1])], anchor: "west")
  draw.content(
    P(383, 344),
    text(size: 12pt, fill: ink)[#emph[d]#sub[p] = 2.0 mm],
    anchor: "west",
  )
  // 图例线型示例
  seg(362, 382, 398, 382, st: stroke(paint: ink, thickness: 2.2pt))
  draw.content(P(414, 382), text(size: 12pt, fill: ink)[fluid particle], anchor: "west")
  seg(362, 421, 398, 421, st: stroke(paint: red, thickness: 2.2pt))
  draw.content(P(415, 421), text(size: 12pt, fill: ink)[solid particle], anchor: "west")
})
