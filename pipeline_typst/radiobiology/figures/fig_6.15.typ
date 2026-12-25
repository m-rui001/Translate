// =====================================================================
// 图 6.15 —— 质子/氦/碳/氖束的束宽（FWHM）与深度关系、Bragg 峰宽度、
// 均匀照射与微束（pencil/planar minibeam）在皮肤-健康组织-肿瘤的剂量分布
// 原图：fig_6.15.png（934×1399 px）
// 纯 CeTZ 手绘：(a) 四条束宽-深度折线图；(b) Helium/Proton 灰度 Bragg
// 峰轨迹示意；(c) Homogeneous 与 Minibeam 的彩色剂量带与色标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 1399
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// (a) 折线图坐标：x=深度 0–20 cm，y=fwhm 0–1.0 cm
#let gx(x) = 100 + x / 20 * 490
#let gy(v) = 435 - v * 405

#let lineplot(pts, color, kind: "square") = {
  for i in range(pts.len() - 1) {
    let (x1, y1) = pts.at(i)
    let (x2, y2) = pts.at(i + 1)
    draw.line(P(gx(x1), gy(y1)), P(gx(x2), gy(y2)), stroke: (paint: color, thickness: 1.6pt))
  }
  for (x, v) in pts {
    let (px, py) = P(gx(x), gy(v))
    if kind == "circle" {
      draw.circle((px, py), radius: 4 * u, fill: color, stroke: none)
    } else if kind == "triangle" {
      draw.line((px, py - 5 * u), (px + 5 * u, py + 4 * u), (px - 5 * u, py + 4 * u), close: true, fill: color, stroke: none)
    } else {
      draw.rect((px - 4 * u, py + 4 * u), (px + 4 * u, py - 4 * u), fill: color, stroke: none)
    }
  }
}

#let curve-data = (
  (rgb("#111111"), "square", ((0,0),(2,0.04),(4,0.07),(6,0.13),(8,0.22),(10,0.35),(12,0.49),(14,0.65),(16,0.86))),
  (rgb("#d9792a"), "circle", ((0,0),(2,0.01),(4,0.04),(6,0.09),(8,0.13),(10,0.20),(12,0.27),(14,0.37),(16,0.50))),
  (rgb("#3a4a9a"), "triangle", ((0,0),(2,0.01),(4,0.02),(6,0.05),(8,0.10),(10,0.13),(12,0.20),(14,0.26),(16,0.36))),
  (rgb("#3a8a4a"), "triangle", ((0,0),(2,0.01),(4,0.04),(6,0.07),(8,0.10),(10,0.15),(12,0.18),(14,0.22),(16,0.30))),
)

// 灰度 Bragg 峰轨迹示意
#let bragg-band(x1, x2, ymid, label) = {
  draw.rect(P(x1, ymid - 62), P(x2, ymid + 62), fill: rgb("#050505"), stroke: rgb("#444444"))
  // 由细到粗的灰度锥
  for k in range(0, 40) {
    let t = k / 39
    let xx = x1 + t * (x2 - x1 - 60)
    let half = 3 + t * 40
    let alpha = 8 + int(48 * t)
    draw.line(P(xx, ymid - half), P(xx, ymid + half), stroke: (paint: rgb("#c8c8c8").transparentize(80%), thickness: 5pt))
  }
  // 亮点
  for k in range(5) {
    draw.circle(P(x2 - 38, ymid), radius: (16 - k * 3) * u, fill: rgb("#ffffff").transparentize(k * 18%), stroke: none)
  }
  T(x1 + 8, ymid - 48, [label], size: 8.5pt, fill: white, anchor: "west")
  T(x1 + 6, ymid - 84, [宽度（cm）], size: 7pt, fill: rgb("#333333"), anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 折线图 =================
  T(14, 18, [*a*], size: 10pt)
  // 坐标轴与刻度
  draw.line(P(100, 435), P(100, 30), stroke: 1pt)
  draw.line(P(100, 435), P(598, 435), stroke: 1pt)
  for k in range(0, 6) {
    let v = k * 0.2
    draw.line(P(100, gy(v)), P(108, gy(v)), stroke: 1pt)
    T(90, gy(v), if k == 0 { "0.0" } else { "0." + str(k * 2) }, size: 8pt, anchor: "east")
  }
  for k in range(0, 5) {
    let x = k * 5
    draw.line(P(gx(x), 435), P(gx(x), 442), stroke: 1pt)
    T(gx(x), 456, str(x), size: 8pt)
  }
  T(350, 480, [水中深度（cm）], size: 10pt)
  draw.content(P(30, 232), text(size: 10pt, rotate(-90deg, reflow: true)[FWHM（cm）]), anchor: "center")
  // 图例
  draw.rect(P(104, 20), P(252, 126), fill: white, stroke: rgb("#999999"))
  let names = ("质子", "氦", "碳", "氖")
  for i in range(4) {
    let (col, kind, pts) = curve-data.at(i)
    let yy = 40 + i * 24
    draw.line(P(116, yy), P(152, yy), stroke: (paint: col, thickness: 1.6pt))
    draw.circle(P(134, yy), radius: 3.6 * u, fill: col, stroke: none)
    T(162, yy, names.at(i), size: 9pt, anchor: "west")
  }
  for (col, kind, pts) in curve-data {
    lineplot(pts, col, kind: kind)
  }

  // ================= (b) Helium / Proton 灰度带 =================
  T(14, 508, [*b*], size: 10pt)
  // 顶部与底部距离刻度
  let ticks = (("0", 172), ("2.5", 314), ("5", 424), ("7.5", 530), ("10", 642), ("12.5", 746), ("15", 856), ("17.5", 900))
  for (lab, x) in (("0", 102), ("2.5", 204), ("5", 310), ("7.5", 414), ("10", 522), ("12.5", 630), ("15", 738), ("17.5", 850)) {
    draw.line(P(x, 546), P(x, 552), stroke: (paint: white, thickness: 1pt))
    T(x, 540, lab, size: 6.5pt, fill: rgb("#333333"))
  }
  bragg-band(102, 902, 618, "氦")
  T(8, 606, [宽度（cm）], size: 7pt, anchor: "west")
  T(40, 618, [2.5], size: 7pt, anchor: "east")
  T(40, 674, [5], size: 7pt, anchor: "east")
  bragg-band(102, 902, 792, "质子")
  T(8, 780, [宽度（cm）], size: 7pt, anchor: "west")
  T(40, 792, [2.5], size: 7pt, anchor: "east")
  T(40, 848, [5], size: 7pt, anchor: "east")
  for (lab, x) in (("0", 102), ("2.5", 214), ("5", 322), ("7.5", 430), ("10", 540), ("2.5", 646), ("5", 754), ("7.5", 856)) {
    draw.line(P(x, 872), P(x, 878), stroke: 1pt)
    T(x, 890, lab, size: 7pt)
  }
  T(470, 912, [距离（cm）], size: 9pt)

  // ================= (c) 剂量分布 =================
  T(14, 984, [*c*], size: 10pt)
  // 均匀剂量带（上）
  let bx0 = 188
  let bx1 = 900
  let by0 = 1000
  let bh = 108
  // 分段颜色：皮肤(黄) → 健康组织(黄橙) → 肿瘤(红) → 末端(蓝/绿)
  draw.rect(P(bx0, by0), P(bx1, by0 + bh), fill: rgb("#f5e62a"), stroke: none)
  draw.rect(P(220, by0), P(584, by0 + bh), fill: rgb("#f5b22a"), stroke: none)
  for k in range(18) {
    let t = k / 17
    let xx = 220 + t * 364
    draw.rect(P(xx, by0), P(xx + 22, by0 + bh), fill: rgb("#f08a2a"), stroke: none)
  }
  draw.rect(P(584, by0), P(820, by0 + bh), fill: rgb("#f03a2a"), stroke: none)
  // 边缘瀑布（蓝绿黄）
  draw.rect(P(820, by0), P(838, by0 + bh), fill: rgb("#f2d92a"), stroke: none)
  draw.rect(P(838, by0), P(852, by0 + bh), fill: rgb("#7ad0d0"), stroke: none)
  draw.rect(P(852, by0), P(900, by0 + bh), fill: rgb("#2a7ad0"), stroke: none)

  // 左侧 Homogeneous 图标
  T(48, 970, [均匀照射], size: 11pt, weight: "bold")
  draw.rect(P(70, 1000), P(164, 1064), fill: rgb("#f5e62a"), stroke: none)
  // 虚线连接到剂量带
  for k in range(8) {
    draw.line(P(164 + k * 4, 1034), P(168 + k * 4, 1034), stroke: (paint: rgb("#555555"), thickness: 1pt))
  }
  T(148, 1114, [皮肤], size: 8.5pt, fill: rgb("#777777"))
  T(330, 1114, [健康组织], size: 8.5pt, fill: rgb("#777777"))
  T(700, 1114, [肿瘤], size: 8.5pt, fill: rgb("#777777"))

  // Minibeam 剂量带（下）
  T(48, 1176, [微束照射], size: 11pt, weight: "bold")
  // 两个小图标
  draw.rect(P(84, 1186), P(152, 1252), fill: rgb("#1a5aa8"), stroke: rgb("#0a3a78"))
  for (dx, dy) in ((14, 14), (40, 12), (20, 34), (44, 38), (16, 52), (42, 56)) {
    draw.circle(P(84 + dx, 1186 + dy), radius: 5 * u, fill: rgb("#f04a1a"), stroke: rgb("#f2c84a"))
  }
  T(118, 1176, [笔形束], size: 8pt, fill: rgb("#555555"))
  draw.rect(P(80, 1262), P(154, 1290), fill: rgb("#1a5aa8"), stroke: rgb("#0a3a78"))
  for k in range(3) {
    draw.rect(P(84, 1266 + k * 7), P(150, 1270 + k * 7), fill: rgb("#f04a1a"), stroke: none)
  }
  T(118, 1306, [平面束], size: 8pt)
  // 虚线连接
  for k in range(8) {
    draw.line(P(155 + k * 4, 1190), P(159 + k * 4, 1190), stroke: (paint: rgb("#555555"), thickness: 1pt))
    draw.line(P(155 + k * 4, 1276), P(159 + k * 4, 1276), stroke: (paint: rgb("#555555"), thickness: 1pt))
  }
  // 主剂量带（上：平面微束横条纹；下：铅笔微束点阵条纹）
  let my0 = 1192
  let mby0 = 1274
  draw.rect(P(bx0, my0), P(bx1, my0 + bh), fill: rgb("#f5e62a"), stroke: none)
  draw.rect(P(bx0, my0), P(584, my0 + bh), fill: rgb("#1a5aa8"), stroke: none)
  draw.rect(P(584, my0), P(820, my0 + bh), fill: rgb("#f03a2a"), stroke: none)
  draw.rect(P(820, my0), P(838, my0 + bh), fill: rgb("#f2d92a"), stroke: none)
  draw.rect(P(838, my0), P(852, my0 + bh), fill: rgb("#7ad0d0"), stroke: none)
  draw.rect(P(852, my0), P(900, my0 + bh), fill: rgb("#2a7ad0"), stroke: none)
  // 头皮短条纹（蓝色中夹橙黄）
  for k in range(0, 13) {
    let yy = my0 + k * 8 + 2
    draw.line(P(bx0, yy), P(584, yy), stroke: (paint: rgb("#f08a2a"), thickness: 2.6pt))
    draw.line(P(bx0, yy + 1.6), P(584, yy + 1.6), stroke: (paint: rgb("#f2d92a"), thickness: 1.2pt))
  }
  // 下方平面微束：分叉式横条（健康组织内蓝/橙交替，肿瘤区纯红）
  draw.rect(P(bx0, mby0), P(bx1, mby0 + bh), fill: rgb("#f5e62a"), stroke: none)
  draw.rect(P(bx0, mby0), P(584, mby0 + bh), fill: rgb("#1a5aa8"), stroke: none)
  draw.rect(P(584, mby0), P(820, mby0 + bh), fill: rgb("#f03a2a"), stroke: none)
  draw.rect(P(820, mby0), P(838, mby0 + bh), fill: rgb("#f2d92a"), stroke: none)
  draw.rect(P(838, mby0), P(852, mby0 + bh), fill: rgb("#7ad0d0"), stroke: none)
  draw.rect(P(852, mby0), P(900, mby0 + bh), fill: rgb("#2a7ad0"), stroke: none)
  // 蓝色底上橙色条带（在健康组织内逐渐变宽）
  for k in range(0, 8) {
    let yy = mby0 + 4 + k * 13
    for j in range(0, 14) {
      let xx = bx0 + j * 28
      let half = 2 + j * 0.7
      draw.line(P(xx, yy), P(xx + 28, yy), stroke: (paint: rgb("#f08a2a"), thickness: half * 2pt))
      draw.line(P(xx, yy), P(xx + 28, yy), stroke: (paint: rgb("#f2d92a"), thickness: 1pt))
    }
  }
  // 分界线（skin/healthy/tumor）
  draw.line(P(220, 1000), P(220, 1108), stroke: (paint: black, thickness: 1pt, dash: (3pt, 3pt)))
  draw.line(P(584, 1000), P(584, 1108), stroke: (paint: black, thickness: 1pt))
  draw.line(P(584, 1192), P(584, 1382), stroke: (paint: black, thickness: 1pt))

  // 色标
  for k in range(40) {
    let t = k / 39
    let yy = 1000 + t * 210
    let c = if t < 0.2 { rgb("#2a7ad0") } else if t < 0.4 { rgb("#7ad0d0") } else if t < 0.6 { rgb("#f2d92a") } else if t < 0.8 { rgb("#f08a2a") } else { rgb("#c92a2a") }
    draw.rect(P(918, yy), P(932, yy + 6), fill: c, stroke: none)
  }
  let labels = ((">120% Dtumor", 1004), ("100%", 1050), ("80%", 1098), ("60%", 1146), ("40%", 1194), ("20%", 1242), ("0%", 1290))
  for (lab, yy) in labels {
    T(940, yy, lab, size: 7.5pt, anchor: "west")
  }
})
