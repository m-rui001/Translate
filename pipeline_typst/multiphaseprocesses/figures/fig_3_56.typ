// =====================================================================
// 图 3.56 —— 原位/operando 红外光谱时间演化与 TOF–底物浓度关系（a–c）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_56.png（1060×604 px）
//
// (a) 1900–1500 cm⁻¹ 区间 IR 等高热图（y = 时间 3.3–6.1 h，向上增大）：
//     1735 cm⁻¹ 处的正构醛 C=O 伸缩振动带随反应进行迅速增强（棕/黄/绿亮带）；
// (b) 1100–800 cm⁻¹ 区间 IR 等高热图：1-烯烃 C–H 面外弯曲带（~1000 与
//     ~905 cm⁻¹）随反应进行减弱（绿/黄/棕强带）；
// (c) 转换频率 TOF / h⁻¹ 对归一化底物浓度作图（空心圆散点 + 黑色线性拟合），
//     标注 R² = 0.992。
// 热图以蓝→青→绿→黄→棕的矢量色带做定性「示意近似」；橙色/白色细横纹
// 模拟原图等高线纹理。坐标以原图像素为单位（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 1060×604，宽 16 cm
#let W = 16
#let u = W / 1060
#set page(width: W * 1cm, height: 604 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 分子绘制 helper（与原图键长比例匹配）
#let mol(smi, x, y, s, rot: 0deg, mirror: none, fs: 7pt, bw: 1.4pt) = draw.group({
  draw.scale(s, origin: P(x, y))
  smiles-cetz(smi, origin: P(x, y), color: false, rotation: rot, mirror: mirror, font-size: fs, bond-stroke: bw)
})

// ---------------------------------------------------------------------
// 调色板与几何常量
// ---------------------------------------------------------------------
#let c-ink = rgb("#1B1B1B")
#let c-blue = rgb("#2B8FC4")
#let c-blue-d = rgb("#1E6FA8")
#let c-cyan = rgb("#66C2E8")
#let c-lblue = rgb("#9FD8EE")
#let c-green = rgb("#7CC45B")
#let c-ygreen = rgb("#C5DE4B")
#let c-yellow = rgb("#F1D24C")
#let c-brown = rgb("#8C5A2B")
#let c-brown-l = rgb("#B07A3C")

#let lw-axis = stroke(paint: c-ink, thickness: 0.95pt)
#let lw-tick = stroke(paint: c-ink, thickness: 0.8pt)
#let lw-dash = stroke(paint: c-ink, thickness: 0.8pt, dash: (3pt, 2.5pt))

// 三个面板的 x 范围与公共 y 范围（热图/散点框）
#let AX0 = 22.0
#let AX1 = 284.0
#let BX0 = 422.0
#let BX1 = 690.0
#let CX0 = 780.0
#let CX1 = 1042.0
#let YT = 132.0
#let YB = 468.0

// 热图实际有数据区域（顶部留白）
#let HY0 = 207.0
#let HY1 = 468.0

// =====================================================================
// 热图绘制 helper
// =====================================================================
// 竖直羽化色带：用一系列半透明矩形在水平方向叠加，模拟等高线亮带
//   xc：中心像素 x；half：半宽；y0..y1：纵向范围
//   layers：((相对半宽比例, 颜色, 不透明度), ...) 由外向内
#let vband(xc, half, y0, y1, layers) = {
  for (fr, col, op) in layers {
    let w = half * fr
    draw.rect(P(xc - w, y0), P(xc + w, y1), fill: col.transparentize(100% - op), stroke: none)
  }
}

// 渐细羽化带：在 y0（底）到 y1（顶）之间逐段收窄
#let taper-band(xc, wbase, wtop, ybase, ytop, col, op, steps: 14) = {
  for k in range(steps) {
    let f0 = k / steps
    let f1 = (k + 1) / steps
    let y0 = ybase + (ytop - ybase) * f0
    let y1 = ybase + (ytop - ybase) * f1
    let w = wbase + (wtop - wbase) * (f0 + f1) / 2
    draw.rect(P(xc - w, y0), P(xc + w, y1), fill: col.transparentize(100% - op), stroke: none)
  }
}

// 面板 (a) 热图：1900→1500 cm⁻¹
#let wav-a(w) = AX0 + (1900 - w) / 400 * (AX1 - AX0)
// 面板 (b) 热图：1100→800 cm⁻¹
#let wav-b(w) = 430 + (1100 - w) / 300 * (690 - 430)

#let heat-a() = {
  // 底色：青蓝渐变（左侧偏亮青，右中偏深蓝）
  draw.rect(P(AX0, HY0), P(AX1, HY1), fill: rgb("#2E9BD0"), stroke: none)
  // 分区明暗：水平方向色块
  draw.rect(P(AX0, HY0), P(AX0 + 26, HY1), fill: rgb("#3AA9D8").transparentize(10%), stroke: none)
  draw.rect(P(AX0 + 55, HY0), P(AX0 + 115, HY1), fill: rgb("#1E78B2").transparentize(35%), stroke: none)
  draw.rect(P(AX0 + 185, HY0), P(AX1, HY1), fill: rgb("#1C6CA8").transparentize(20%), stroke: none)
  // 水平柔和明暗条纹（模拟等高线分层）
  for k in range(26) {
    let yy = HY0 + 8 + k * 10
    draw.rect(P(AX0, yy), P(AX1, yy + 2.2), fill: rgb("#BFE6F5").transparentize(88%), stroke: none)
  }
  // 若干弱竖向带（基线起伏）
  for (w, hw, op) in ((1830, 6, 12%), (1770, 5, 14%), (1680, 7, 16%), (1630, 6, 14%), (1585, 5, 12%), (1540, 6, 10%)) {
    let xc = wav-a(w)
    draw.rect(P(xc - hw, HY0), P(xc + hw, HY1), fill: rgb("#8FD3EC").transparentize(100% - op), stroke: none)
  }
  // --- 1735 cm⁻¹ 主特征带：棕芯 → 黄 → 绿 → 青 多层羽化，向上延伸到顶部留白 ---
  let xm = wav-a(1735)
  // 白区中的尖端（y 142..HY0）
  taper-band(xm, 1.2, 7, 142, HY0, rgb("#8FBF6A"), 55%, steps: 10)
  taper-band(xm, 2.5, 14, 142, HY0, rgb("#C9C96A"), 35%, steps: 10)
  // 彩色区（y HY0..HY1）
  vband(xm, 24, HY0, HY1, ((1.0, rgb("#7FC7E4"), 45%), (0.72, rgb("#8CC46A"), 60%), (0.5, rgb("#D6D65A"), 60%), (0.3, rgb("#F0C63C"), 55%)))
  // 棕色强芯（中下部最强，向上渐窄）
  taper-band(xm, 6.5, 3.0, HY1, HY0, rgb("#8A5426"), 85%, steps: 16)
  // 主带旁小肩峰（~1705）
  let xs = wav-a(1702)
  taper-band(xs, 4, 1.2, HY1, 250, rgb("#B8C77A"), 45%, steps: 10)
  // 底部绿色隆起（~1795）
  let xg = wav-a(1795)
  taper-band(xg, 9, 1.5, HY1, 395, rgb("#7EC46B"), 55%, steps: 10)
  taper-band(xg, 4, 0.8, HY1, 420, rgb("#D5D452"), 55%, steps: 8)
  // 底部浅色弱带（~1660、1610）
  taper-band(wav-a(1660), 7, 1.5, HY1, 392, rgb("#BEE8F5"), 50%, steps: 8)
  taper-band(wav-a(1610), 6, 1.5, HY1, 405, rgb("#BEE8F5"), 45%, steps: 8)
  taper-band(wav-a(1650), 10, 2, HY1, 435, rgb("#D8F0F8"), 35%, steps: 6)
  // 底部白色高光边（原图彩色区底边略呈白色波浪）
  for k in range(9) {
    let xx = AX0 + k * 29.5
    draw.circle(P(xx + 14, HY1 - 3), radius: 9 * u, fill: white.transparentize(78%), stroke: none)
  }
}

#let heat-b() = {
  // 底色：浅青蓝（右侧略白）
  draw.rect(P(430, HY0), P(BX1, HY1), fill: rgb("#6AC4EA"), stroke: none)
  draw.rect(P(560, HY0), P(BX1, HY1), fill: rgb("#A9DBF2").transparentize(35%), stroke: none)
  draw.rect(P(430, HY0), P(520, HY1), fill: rgb("#55B8E4").transparentize(25%), stroke: none)
  // 水平细条纹（等高线纹理）
  for k in range(30) {
    let yy = HY0 + 6 + k * 8.8
    draw.rect(P(430, yy), P(BX1, yy + 1.8), fill: rgb("#D9F1FA").transparentize(78%), stroke: none)
  }
  // 弱竖向带
  for (w, hw, op) in ((1065, 8, 18%), (1040, 5, 16%), (970, 6, 14%), (870, 7, 16%), (830, 6, 12%)) {
    let xc = wav-b(w)
    draw.rect(P(xc - hw, HY0), P(xc + hw, HY1), fill: rgb("#D5EFFA").transparentize(100% - op), stroke: none)
  }
  // 1000 cm⁻¹ 特征带（绿→青）
  let x1 = wav-b(1000)
  vband(x1, 24, HY0 + 60, HY1, ((1.0, rgb("#B9E3E8"), 45%), (0.65, rgb("#8CCB6A"), 55%), (0.35, rgb("#C8D95A"), 45%)))
  taper-band(x1, 5, 1.5, HY1, 280, rgb("#7FC46A"), 55%, steps: 10)
  taper-band(x1, 2.5, 0.8, HY1, 360, rgb("#D8D65C"), 45%, steps: 8)
  // 905 cm⁻¹ 强特征带（棕芯 + 黄 + 绿）
  let x2 = wav-b(905)
  vband(x2, 30, HY0 + 70, HY1, ((1.0, rgb("#D5E9C8"), 50%), (0.7, rgb("#8CC96A"), 62%), (0.45, rgb("#E2CE55"), 62%)))
  taper-band(x2, 7, 2.0, HY1, 290, rgb("#8A5426"), 88%, steps: 14)
  taper-band(x2, 14, 4, HY1, 330, rgb("#E6C84C"), 55%, steps: 12)
  // 底部白色高光
  for k in range(10) {
    let xx = 430 + k * 26
    draw.circle(P(xx + 13, HY1 - 3), radius: 9 * u, fill: white.transparentize(75%), stroke: none)
  }
}

// =====================================================================
// 面板 (c) TOF 数据与线性拟合
// =====================================================================
// TOF 散点（归一化底物浓度, TOF / h⁻¹）
#let tof-data = (
  (0.25, 155), (0.27, 215), (0.29, 205), (0.31, 208), (0.32, 240), (0.34, 240),
  (0.36, 255), (0.37, 285), (0.39, 280), (0.41, 315), (0.43, 300), (0.44, 360),
  (0.46, 365), (0.48, 400), (0.50, 400), (0.52, 440), (0.55, 480), (0.58, 460),
  (0.60, 500), (0.63, 510), (0.66, 545), (0.70, 580), (0.73, 570), (0.77, 620),
  (0.81, 655), (0.86, 690), (0.92, 745), (0.97, 775),
)
#let C(x, v) = P(CX0 + (x - 0.14) / 0.88 * (CX1 - CX0), YB - v / 900 * (YB - YT))

#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(1060, 604), fill: white, stroke: none)

  // ================= 面板 (a) =================
  draw.rect(P(AX0, YT), P(AX1, YB), fill: white, stroke: none)
  heat-a()
  draw.rect(P(AX0, YT), P(AX1, YB), fill: none, stroke: lw-axis)
  // 上下 x 轴刻度标签（旋转 90°）
  for w in range(1500, 1901, step: 50) {
    let px = wav-a(w)
    draw.line(P(px, YT), P(px, YT + 4), stroke: lw-tick)
    draw.line(P(px, YB), P(px, YB - 4), stroke: lw-tick)
    draw.content(P(px - 2, YT - 6), anchor: "south", text(fill: c-ink, size: 7pt, rotate(90deg, reflow: true, str(w))))
    draw.content(P(px - 2, YB + 8), anchor: "north", text(fill: c-ink, size: 7pt, rotate(90deg, reflow: true, str(w))))
  }
  draw.content(P((AX0 + AX1) / 2, 576), anchor: "center", text(fill: c-ink, size: 10.5pt)[Wavenumber / cm#super[-1]])
  // 面板字母 a
  draw.circle(P(31, 36), radius: 14 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(31, 37), anchor: "center", text(fill: c-ink, size: 11pt, style: "italic", weight: "bold", "a"))
  // 图例框：正构醛 n-aldehyde
  draw.rect(P(165, 138), P(292, 205), radius: 7 * u, fill: white, stroke: stroke(paint: rgb("#82B95A"), thickness: 1.3pt))
  mol("[H]C(=O)CC{R}", 230, 157, 0.27, fs: 6pt, bw: 1.3pt)
  draw.content(P(172, 196), anchor: "west", text(fill: c-ink, size: 8.2pt)[n-aldehyde])
  // 时间坐标标注、向上箭头与 1-alkene 双箭头
  draw.line(P(290, 214), P(290, 152), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(290, 152), P(284, 165), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(290, 152), P(296, 165), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(300, 205), anchor: "west", text(fill: c-ink, size: 9pt, weight: "bold")[5.5])
  draw.content(P(300, 381), anchor: "west", text(fill: c-ink, size: 9pt, weight: "bold")[4.0])
  draw.content(P(348, 160), anchor: "center", text(fill: c-ink, size: 9.5pt)[Time / h])
  // 水平双箭头（4.0 h 处）+ 1-alkene
  draw.line(P(330, 386), P(420, 386), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.line(P(330, 386), P(343, 380), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.line(P(330, 386), P(343, 392), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.line(P(420, 386), P(407, 380), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.line(P(420, 386), P(407, 392), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.content(P(375, 366), anchor: "center", text(fill: c-ink, size: 8.6pt)[1-alkene])

  // ================= 面板 (b) =================
  draw.rect(P(BX0, YT), P(BX1, YB), fill: white, stroke: none)
  heat-b()
  draw.rect(P(BX0, YT), P(BX1, YB), fill: none, stroke: lw-axis)
  // 上下 x 轴刻度标签
  for w in range(800, 1101, step: 50) {
    let px = wav-b(w)
    draw.line(P(px, YT), P(px, YT + 4), stroke: lw-tick)
    draw.line(P(px, YB), P(px, YB - 4), stroke: lw-tick)
    draw.content(P(px - 2, YT - 6), anchor: "south", text(fill: c-ink, size: 7pt, rotate(90deg, reflow: true, str(w))))
    draw.content(P(px - 2, YB + 8), anchor: "north", text(fill: c-ink, size: 7pt, rotate(90deg, reflow: true, str(w))))
  }
  draw.content(P((430 + BX1) / 2, 576), anchor: "center", text(fill: c-ink, size: 10.5pt)[Wavenumber / cm#super[-1]])
  // 面板字母 b
  draw.circle(P(431, 36), radius: 14 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(431, 37), anchor: "center", text(fill: c-ink, size: 11pt, style: "italic", weight: "bold", "b"))
  // 图例框：1-alkene
  draw.rect(P(568, 138), P(690, 205), radius: 7 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  mol("C=C{R}", 630, 157, 0.29, fs: 6pt, bw: 1.3pt)
  draw.content(P(575, 196), anchor: "west", text(fill: c-ink, size: 8.2pt)[1-alkene])
  // 时间标注：向上箭头 + 5.5 / 4.0
  draw.line(P(424, 214), P(424, 152), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(424, 152), P(418, 165), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(424, 152), P(430, 165), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(434, 205), anchor: "west", text(fill: c-ink, size: 9pt, weight: "bold")[5.5])
  draw.content(P(434, 381), anchor: "west", text(fill: c-ink, size: 9pt, weight: "bold")[4.0])

  // ================= 面板 (c) =================
  draw.rect(P(CX0, YT), P(CX1, YB), fill: white, stroke: lw-axis)
  // x 轴：0.2–1.0（0.1 小刻度，0.2 标注）；y 轴：0–800（100 小刻度，200 标注）
  for i in range(0, 9) {
    let xv = 0.2 + 0.1 * i
    let px = CX0 + (xv - 0.14) / 0.88 * (CX1 - CX0)
    draw.line(P(px, YB), P(px, YB - 4), stroke: lw-tick)
    draw.line(P(px, YT), P(px, YT + 4), stroke: lw-tick)
    if calc.rem(i, 2) == 0 {
      let lab = ("0.2", "0.4", "0.6", "0.8", "1.0").at(int(i / 2))
      draw.content(P(px, YB + 14), anchor: "center", text(fill: c-ink, size: 7.6pt, lab))
    }
  }
  for i in range(0, 10) {
    let v = 100 * i
    let py = YB - v / 900 * (YB - YT)
    draw.line(P(CX0, py), P(CX0 + 4, py), stroke: lw-tick)
    draw.line(P(CX1, py), P(CX1 - 4, py), stroke: lw-tick)
    if calc.rem(i, 2) == 0 {
      draw.content(P(CX0 - 8, py + 1), anchor: "east", text(fill: c-ink, size: 7.6pt, str(v)))
    }
  }
  // 线性拟合直线
  draw.line(C(0.25, 868 * 0.25 - 62), C(0.98, 868 * 0.98 - 62), stroke: stroke(paint: c-ink, thickness: 1.4pt))
  // 数据点（空心圆）
  for (xv, yv) in tof-data {
    draw.circle(C(xv, yv), radius: 4.2 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  }
  // 图例框
  draw.rect(P(797, 135), P(902, 182), radius: 5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 0.95pt))
  draw.circle(P(812, 151), radius: 4.2 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.content(P(824, 152), anchor: "west", text(fill: c-ink, size: 8.2pt)[TOF])
  draw.line(P(801, 170), P(826, 170), stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.content(P(830, 171), anchor: "west", text(fill: c-ink, size: 8.2pt)[Linear fit])
  // R² 标注
  draw.content(P(912, 408), anchor: "center", text(fill: c-ink, size: 10pt)[R² = 0.992])
  // 面板字母 c
  draw.circle(P(748, 32), radius: 14 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(748, 33), anchor: "center", text(fill: c-ink, size: 11pt, style: "italic", weight: "bold", "c"))
  // 坐标轴标题
  draw.content(P((CX0 + CX1) / 2, 565), anchor: "center", text(fill: c-ink, size: 10pt)[Norm. substrate])
  draw.content(P((CX0 + CX1) / 2, 590), anchor: "center", text(fill: c-ink, size: 10pt)[concentration / -])
  draw.content(P(716, 300), anchor: "center",
    text(fill: c-ink, size: 10pt, rotate(-90deg, reflow: true)[Turnover frequency / h#super[-1]]))
})
