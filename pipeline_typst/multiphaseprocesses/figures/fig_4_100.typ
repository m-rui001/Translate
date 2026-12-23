// =====================================================================
// 图 4.100 —— 搅拌转速切换下液滴粒径随时间的演化（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_100.png（1062×557 px）
//
// 两个子图（a，b），横轴均为时间 t / s（0–2400），顶部以双箭头标出
// 前段 900 min⁻¹、后段 700 min⁻¹ 的搅拌转速：
//   (a) Sauter 平均直径 d_32 / μm（0–500），三组质量分数：
//       w = 0.05 wt%（灰三角）、w = 0.25 wt%（灰圆）、w = 1.00 wt%（深灰菱形）；
//   (b) 数量基准平均直径 d_n,x / μm（0–500），w=0.25 wt%，四组统计直径：
//       dn90（灰圆）、dn50（深灰圆）、dn10（浅灰圆）、dn95（空心圆）。
// 散点数值为按原图逐点读出的近似数据（每 80 s 一点），趋势与平台与原图一致。
// 坐标沿用原图像素值（左上原点，y 向下），经 P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：按原图 1062:557 比例，宽 22 cm
#let u = 22 / 1062
#set page(width: 22cm, height: 557 * u * 1cm, margin: 0pt, background: rect(width: 100%, height: 100%, fill: white))
#set text(font: ("Noto Sans SC", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图，灰度图）
#let c-ink    = rgb("#1A1A1A") // 坐标轴、轮廓与文字
#let c-grid   = rgb("#D5D5D5") // 网格线（浅灰）
#let c-tri    = rgb("#BDBDBF") // (a) 0.05 wt% 浅灰三角填充
#let c-graym  = rgb("#959596") // (a) 0.25 wt% 灰圆 / (b) dn10
#let c-dark   = rgb("#6E6E70") // (a) 1.00 wt% 深灰菱形
#let c-light  = rgb("#BDBDBF") // (b) dn90 浅灰圆
#let c-black  = rgb("#202022") // (b) dn50 黑圆

// 绘图区公共纵向范围：0 → 500 μm 对应 y 469 → 101
#let ybot = 469
#let ytop = 101

// 通用映射：给定面板左边界 x0、x 轴宽度 xw、时间 t（s）、直径 d（μm）
#let pt(x0, xw, t, d) = P(x0 + (t / 2400) * xw, ybot - (d / 500) * (ybot - ytop))

// 数据点标记
#let tri(pos) = {
  let (x, y) = pos
  let s = 6.2 * u
  // 画布 y 向上（P 取负），apex 取 y + s（页面更上方）→ 正三角形 △
  draw.line((x, y + s), (x - s * 0.95, y - s * 0.8), (x + s * 0.95, y - s * 0.8), close: true, fill: c-tri, stroke: stroke(paint: c-ink, thickness: 1pt))
}
#let circ(pos, col) = {
  let (x, y) = pos
  draw.circle((x, y), radius: 6.0 * u, fill: col, stroke: stroke(paint: c-ink, thickness: 1pt))
}
#let diam(pos) = {
  let (x, y) = pos
  let s = 5.2 * u
  draw.line((x, y - s), (x + s, y), (x, y + s), (x - s, y), close: true, fill: c-dark, stroke: stroke(paint: c-ink, thickness: 1pt))
}

// 顶部转速标注：双箭头 + “xxx min⁻¹”
#let speed-arrow(xa, xb, body) = {
  let ya = 78  // 箭头线 y
  draw.line(P(xa, ya), P(xb, ya), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  // 左端箭头（向左）
  draw.line(P(xa, ya), P(xa + 10, ya - 6), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(xa, ya), P(xa + 10, ya + 6), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  // 右端箭头（向右）
  draw.line(P(xb, ya), P(xb - 10, ya - 6), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(xb, ya), P(xb - 10, ya + 6), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P((xa + xb) / 2, 62), box(inset: 0pt, text(weight: "bold", size: 13pt, fill: c-ink, body)))
}

// 带圈斜体面板编号
#let panel-label(ch, x, y) = {
  draw.circle(P(x, y), radius: 17 * u, stroke: stroke(paint: c-ink, thickness: 1.1pt), fill: none)
  draw.content(P(x, y), box(inset: 0pt, text(style: "italic", weight: "bold", size: 15pt, fill: c-ink, ch)))
}

// 图框、网格、刻度与轴标题
#let axes(x0, xw, ylabel-body) = {
  // 横向网格线（100 μm 间隔）
  for k in range(1, 5) {
    let y = ybot - (k * 100 / 500) * (ybot - ytop)
    draw.line(P(x0, y), P(x0 + xw, y), stroke: stroke(paint: c-grid, thickness: 0.7pt))
  }
  // 纵向网格线（每 300 s）
  for k in range(1, 8) {
    let x = x0 + (k * 300 / 2400) * xw
    draw.line(P(x, ytop), P(x, ybot), stroke: stroke(paint: c-grid, thickness: 0.7pt))
  }
  // 图框
  draw.rect(P(x0, ytop), P(x0 + xw, ybot), stroke: stroke(paint: c-ink, thickness: 1.3pt), fill: none)
  // 纵轴主刻度（每 100 μm）与标签
  for k in range(0, 6) {
    let y = ybot - (k * 100 / 500) * (ybot - ytop)
    draw.line(P(x0, y), P(x0 + 7, y), stroke: stroke(paint: c-ink, thickness: 1.2pt))
    draw.content(P(x0 - 10, y), box(inset: 0pt, text(size: 11pt, fill: c-ink, str(k * 100))), anchor: "east")
  }
  // 横轴主刻度（每 600 s）与标签
  for k in range(0, 5) {
    let x = x0 + (k * 600 / 2400) * xw
    draw.line(P(x, ybot), P(x, ybot - 7), stroke: stroke(paint: c-ink, thickness: 1.2pt))
    draw.content(P(x, ybot + 22), box(inset: 0pt, text(size: 11pt, fill: c-ink, str(k * 600))))
  }
  // 纵轴标题（旋转 −90°）
  draw.content(
    P(x0 - 85, (ybot + ytop) / 2),
    box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 12.5pt, fill: c-ink, ylabel-body))),
  )
  // 横轴标题 Time t [s]
  draw.content(P(x0 + xw / 2, 530), box(inset: 0pt, text(size: 13pt, fill: c-ink, [Time t [s]])))
}

// ---------------------------------------------------------------------
// 面板 (a) 数据（t / s，d32 / μm）：每 80 s 一点
// ---------------------------------------------------------------------
#let a-tri = ((0, 402.4), (80, 360.7), (160, 367.2), (240, 381.8), (320, 368.9), (400, 385.2), (480, 377.7), (560, 380.0), (640, 370.2), (720, 338.3), (800, 350.3), (880, 345.1), (960, 345.8), (1040, 356.7), (1120, 343.1), (1200, 344.4), (1280, 341.0), (1360, 387.2), (1440, 382.7), (1520, 381.8), (1600, 393.6), (1680, 400.4), (1760, 387.9), (1840, 390.9), (1920, 391.3), (2000, 394.8), (2080, 391.9), (2160, 390.9), (2240, 383.2), (2320, 381.8), (2400, 385.9))
#let a-cir = ((0, 268.4), (80, 252.3), (160, 256.2), (240, 270.7), (320, 250.2), (400, 248.8), (480, 246.6), (560, 264.5), (640, 244.7), (720, 239.9), (800, 250.8), (880, 236.1), (960, 246.9), (1040, 240.0), (1120, 253.7), (1200, 238.9), (1280, 266.4), (1360, 267.0), (1440, 278.5), (1520, 277.2), (1600, 274.6), (1680, 275.2), (1760, 280.7), (1840, 276.0), (1920, 273.5), (2000, 274.4), (2080, 278.3), (2160, 275.5), (2240, 285.3), (2320, 272.8), (2400, 266.6))
#let a-dia = ((0, 174.1), (80, 167.1), (160, 174.5), (240, 162.4), (320, 176.4), (400, 159.6), (480, 158.3), (560, 156.2), (640, 156.2), (720, 167.8), (800, 159.0), (880, 160.3), (960, 158.3), (1040, 154.2), (1120, 169.0), (1200, 152.2), (1280, 159.6), (1360, 152.9), (1440, 163.9), (1520, 152.2), (1600, 161.7), (1680, 153.8), (1760, 150.8), (1840, 156.2), (1920, 157.6), (2000, 164.4), (2080, 161.7), (2160, 164.4), (2240, 158.3), (2320, 157.6), (2400, 162.4))

// ---------------------------------------------------------------------
// 面板 (b) 数据（t / s，dn,x / μm）：dn10 < dn50 < dn90 < dn95
// ---------------------------------------------------------------------
#let b-95 = ((0, 353.3), (80, 338.3), (160, 331.5), (240, 334.2), (320, 322.0), (400, 326.1), (480, 328.8), (560, 332.9), (640, 335.6), (720, 322.0), (800, 331.5), (880, 313.9), (960, 319.3), (1040, 322.0), (1120, 319.3), (1200, 332.9), (1280, 360.1), (1360, 354.6), (1440, 357.3), (1520, 364.1), (1600, 354.6), (1680, 360.1), (1760, 360.1), (1840, 346.5), (1920, 353.3), (2000, 357.3), (2080, 354.6), (2160, 354.6), (2240, 353.3), (2320, 346.5), (2400, 342.4))
#let b-90 = ((0, 311.9), (80, 301.0), (160, 291.8), (240, 293.8), (320, 277.2), (400, 286.1), (480, 282.4), (560, 290.2), (640, 279.2), (720, 283.7), (800, 294.8), (880, 274.6), (960, 271.9), (1040, 282.0), (1120, 271.7), (1200, 279.6), (1280, 305.4), (1360, 317.5), (1440, 327.8), (1520, 330.2), (1600, 327.4), (1680, 331.2), (1760, 336.5), (1840, 324.3), (1920, 324.0), (2000, 322.0), (2080, 323.4), (2160, 327.1), (2240, 314.5), (2320, 320.4), (2400, 311.1))
#let b-50 = ((0, 178.3), (80, 172.6), (160, 173.6), (240, 171.2), (320, 170.5), (400, 167.1), (480, 168.5), (560, 169.2), (640, 163.7), (720, 172.6), (800, 169.8), (880, 167.1), (960, 168.5), (1040, 171.2), (1120, 161.0), (1200, 169.0), (1280, 174.6), (1360, 180.7), (1440, 180.4), (1520, 188.9), (1600, 190.2), (1680, 192.3), (1760, 196.3), (1840, 184.5), (1920, 192.3), (2000, 190.2), (2080, 190.8), (2160, 195.7), (2240, 194.3), (2320, 192.3), (2400, 190.2))
#let b-10 = ((0, 100.5), (80, 97.1), (160, 101.9), (240, 95.7), (320, 98.5), (400, 100.0), (480, 100.1), (560, 98.5), (640, 100.5), (720, 99.2), (800, 101.2), (880, 97.1), (960, 99.2), (1040, 101.2), (1120, 92.4), (1200, 100.3), (1280, 100.5), (1360, 97.1), (1440, 98.2), (1520, 112.1), (1600, 106.0), (1680, 105.4), (1760, 102.6), (1840, 103.3), (1920, 104.7), (2000, 93.1), (2080, 101.2), (2160, 100.5), (2240, 108.0), (2320, 102.1), (2400, 95.1))

#canvas({
  // 铺满整页的白色矩形，固定画布边界
  draw.rect(P(0, 0), P(1062, 557), fill: white, stroke: none)

  // ===================================================================
  // (a) 面板：x0 = 114，宽度 373 px
  // ===================================================================
  let xa = 114
  let wa = 373
  axes(xa, wa, [Sauter mean diameter d#sub[3,2] [μm]])
  panel-label([a], 21, 18)
  // 顶部转速标注：0–1280 s 为 900 min⁻¹，1350–2400 s 为 700 min⁻¹
  speed-arrow(xa, xa + wa * 0.52, [900 min#super[−1]])
  speed-arrow(xa + wa * 0.55, xa + wa, [700 min#super[−1]])
  // 数据点（先画灰圆，再画三角与菱形）
  for p in a-cir { circ(pt(xa, wa, p.at(0), p.at(1)), c-graym) }
  for p in a-tri { tri(pt(xa, wa, p.at(0), p.at(1))) }
  for p in a-dia { diam(pt(xa, wa, p.at(0), p.at(1))) }

  // 图例框（a，左下）
  draw.rect(P(180, 372), P(360, 456), radius: 8 * u, stroke: stroke(paint: c-ink, thickness: 1.6pt), fill: none)
  // 图例项 1：灰三角 — w = 0.05 wt%
  let (mx, my1) = P(204, 389)
  let s = 6.2 * u
  draw.line((mx, my1 + s), (mx - s * 0.95, my1 - s * 0.8), (mx + s * 0.95, my1 - s * 0.8), close: true, fill: c-tri, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(222, 389), box(inset: 0pt, text(size: 13pt, fill: c-ink, [w = 0.05 wt%])), anchor: "west")
  // 图例项 2：灰圆 — w = 0.25 wt%
  let (_, my2) = P(204, 413)
  draw.circle((mx, my2), radius: 6.0 * u, fill: c-graym, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(222, 413), box(inset: 0pt, text(size: 13pt, fill: c-ink, [w = 0.25 wt%])), anchor: "west")
  // 图例项 3：深灰菱形 — w = 1.00 wt%
  let (_, my3) = P(204, 437)
  let sd = 5.2 * u
  draw.line((mx, my3 - sd), (mx + sd, my3), (mx, my3 + sd), (mx - sd, my3), close: true, fill: c-dark, stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.content(P(222, 437), box(inset: 0pt, text(size: 13pt, fill: c-ink, [w = 1.00 wt%])), anchor: "west")

  // ===================================================================
  // (b) 面板：x0 = 647，宽度 379 px
  // ===================================================================
  let xb = 647
  let wb = 379
  axes(xb, wb, [Number based mean diameter d#sub[n,x] [μm]])
  panel-label([b], 565, 18)
  speed-arrow(xb, xb + wb * 0.50, [900 min#super[−1]])
  speed-arrow(xb + wb * 0.54, xb + wb, [700 min#super[−1]])
  // 数据点
  for p in b-10 { circ(pt(xb, wb, p.at(0), p.at(1)), c-graym) }
  for p in b-50 { circ(pt(xb, wb, p.at(0), p.at(1)), c-black) }
  for p in b-90 { circ(pt(xb, wb, p.at(0), p.at(1)), c-light) }
  for p in b-95 { circ(pt(xb, wb, p.at(0), p.at(1)), white) }

  // 标注框：w=0.25 wt%（b 面板左上方）
  draw.rect(P(705, 108), P(834, 147), radius: 7 * u, stroke: stroke(paint: c-ink, thickness: 1.6pt), fill: none)
  draw.content(P(769, 127), box(inset: 0pt, text(size: 11pt, fill: c-ink, [w=0.25 wt%])))

  // 图例框（b 面板右上方）：2 列 × 2 行
  draw.rect(P(845, 106), P(1015, 164), radius: 8 * u, stroke: stroke(paint: c-ink, thickness: 1.6pt), fill: none)
  // dn90 / dn50（第一行）
  circ(P(858, 122), c-light)
  draw.content(P(871, 122), box(inset: 0pt, text(size: 11pt, fill: c-ink, [d#sub[n]90])), anchor: "west")
  circ(P(955, 122), c-black)
  draw.content(P(968, 122), box(inset: 0pt, text(size: 11pt, fill: c-ink, [d#sub[n]50])), anchor: "west")
  // dn10 / dn95（第二行）
  circ(P(858, 146), c-graym)
  draw.content(P(871, 146), box(inset: 0pt, text(size: 11pt, fill: c-ink, [d#sub[n]10])), anchor: "west")
  circ(P(955, 146), white)
  draw.content(P(968, 146), box(inset: 0pt, text(size: 11pt, fill: c-ink, [d#sub[n]95])), anchor: "west")
})
