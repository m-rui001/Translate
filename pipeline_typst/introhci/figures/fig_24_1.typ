// ============================================================
// 图 24.1 —— 能量输入的四种局限：
//   (左上) Low resolution（低分辨率）  (右上) Narrow operating range（窄工作范围）
//   (左下) Low Sensitivity（低灵敏度） (右下) High Noise（高噪声）
// 原图：figures/fig_24_1.png（1488×1128 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1488
#let H = 1128
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")
#let teal = rgb("#4fae96")
#let orange = rgb("#e8834a")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 11pt)

// 坐标轴：从原点画带箭头的横/纵轴
#let axes(ox, oy, x2, y2) = {
  draw.line(P(ox, oy), P(x2, oy), stroke: (paint: ink, thickness: 2.2pt),
    mark: (end: "stealth", size: 5.5pt))
  draw.line(P(ox, oy), P(ox, y2), stroke: (paint: ink, thickness: 2.2pt),
    mark: (end: "stealth", size: 5.5pt))
}

// 双箭头（工作范围）
#let darrow(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: ink, thickness: 1.8pt),
    mark: (start: "stealth", end: "stealth", size: 4.5pt))
}

// 旋转文字
#let rtxt(x, y, s, ang: -90deg, size: 12.5pt) = {
  draw.content(P(x, y), anchor: "center", text(size: size, rotate(ang, reflow: true)[#s]))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：Low resolution =================
  draw.content(P(392, 34), anchor: "center", text(size: 13pt)[低分辨率])
  axes(85, 495, 665, 495) // 横轴（y 在 495）
  // 重新画纵轴顶部到 90
  draw.line(P(85, 495), P(85, 92), stroke: (paint: ink, thickness: 2.2pt),
    mark: (end: "stealth", size: 5.5pt))
  rtxt(38, 292, [输出能量])
  draw.content(P(556, 542), anchor: "center", text(size: 13pt)[输入能量])
  // 量化灰度带（上浅下深，6 级）
  let grays = (rgb("#ebebeb"), rgb("#d4d4d4"), rgb("#b0b0b0"), rgb("#868686"),
    rgb("#555555"), rgb("#262626"))
  for (i, c) in grays.enumerate() {
    draw.rect(P(138, 235 + i * 22), P(470, 235 + (i + 1) * 22), fill: c, stroke: none)
  }
  // 绿色响应直线（虚线两端 + 实线工作段）
  let dash = (paint: teal, thickness: 2.4pt, dash: "dashed")
  draw.line(P(104, 458), P(248, 368), stroke: dash)
  draw.line(P(248, 368), P(468, 212), stroke: (paint: teal, thickness: 2.4pt))
  draw.line(P(468, 212), P(616, 122), stroke: dash)
  // 两条工作范围竖线
  draw.line(P(248, 160), P(248, 484), stroke: (paint: teal, thickness: 2.6pt))
  draw.line(P(468, 160), P(468, 484), stroke: (paint: teal, thickness: 2.6pt))
  draw.content(P(362, 388), anchor: "center", text(size: 12.5pt)[工作])
  draw.content(P(362, 418), anchor: "center", text(size: 12.5pt)[范围])
  darrow(268, 458, 448)

  // ================= 右上：Narrow operating range =================
  draw.content(P(1122, 34), anchor: "center", text(size: 13pt)[窄工作范围])
  axes(800, 495, 1412, 495)
  draw.line(P(800, 495), P(800, 92), stroke: (paint: ink, thickness: 2.2pt),
    mark: (end: "stealth", size: 5.5pt))
  rtxt(752, 292, [输出能量])
  draw.content(P(1320, 542), anchor: "center", text(size: 13pt)[输入能量])
  draw.line(P(868, 462), P(1000, 382), stroke: dash)
  draw.line(P(1000, 382), P(1225, 212), stroke: (paint: teal, thickness: 2.4pt))
  draw.line(P(1225, 212), P(1368, 122), stroke: dash)
  draw.line(P(1000, 322), P(1000, 484), stroke: (paint: teal, thickness: 2.6pt))
  draw.line(P(1225, 172), P(1225, 484), stroke: (paint: teal, thickness: 2.6pt))
  draw.content(P(1122, 378), anchor: "center", text(size: 12.5pt)[工作])
  draw.content(P(1122, 410), anchor: "center", text(size: 12.5pt)[范围])
  darrow(1036, 1210, 440)
  rtxt(898, 402, [饱和], ang: -38deg)
  rtxt(1288, 162, [饱和], ang: -38deg)

  // ================= 左下：Low Sensitivity =================
  draw.content(P(242, 640), anchor: "center", text(size: 13pt)[低灵敏度])
  axes(80, 1092, 490, 1092)
  draw.line(P(80, 1092), P(80, 706), stroke: (paint: ink, thickness: 2.2pt),
    mark: (end: "stealth", size: 5.5pt))
  rtxt(38, 900, [输出能量])
  draw.content(P(322, 1114), anchor: "center", text(size: 13pt)[输入能量])
  draw.line(P(130, 958), P(432, 822), stroke: (paint: teal, thickness: 2.4pt))

  // ================= 右下：High Noise =================
  draw.content(P(1040, 640), anchor: "center", text(size: 13pt)[高噪声])
  let px0 = 578
  let px1 = 1482
  let py0 = 1048 // 0 值
  let py1 = 724 // 140 值
  // 网格与 y 轴刻度
  for k in range(8) {
    let val = k * 20
    let yy = py0 - (py0 - py1) * val / 140
    draw.line(P(px0, yy), P(px1, yy), stroke: (paint: rgb("#dcdcdc"), thickness: 0.9pt))
    draw.content(P(px0 - 22, yy), anchor: "east", text(size: 11.5pt)[#val])
  }
  draw.line(P(px0, py1), P(px0, py0), stroke: (paint: rgb("#666666"), thickness: 1.2pt))
  draw.line(P(px0, py0), P(px1 + 6, py0), stroke: (paint: rgb("#666666"), thickness: 1.2pt))
  // x 轴刻度标签（1,4,7,...,119）
  let xpos(i) = px0 + 14 + (i - 1) * (px1 - px0 - 28) / 118
  for (j, i) in range(1, 120, step: 3).enumerate() {
    let xx = xpos(i)
    draw.line(P(xx, py0), P(xx, py0 - 6), stroke: (paint: rgb("#666666"), thickness: 1pt))
    draw.content(P(xx, py0 + 34), anchor: "center",
      text(size: 9.5pt, rotate(-90deg, reflow: true)[#i]))
  }
  // 曲线数据（约每 1 个单位一个采样；第 22~24 步上升、112 步后下降）
  let ys = (
    3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3,
    3, 6, 62, 112, 113, 115, 114, 118, 125, 123, 120, 121, 117, 116, 118, 122,
    125, 128, 126, 128, 124, 122, 118, 116, 118, 119, 121, 124, 126, 124,
    125, 120, 116, 118, 122, 125, 124, 122, 126, 124, 120, 117, 119, 121,
    125, 126, 123, 122, 126, 125, 122, 119, 120, 124, 125, 128, 122, 120,
    124, 129, 126, 121, 119, 123, 125, 121, 118, 120, 123, 125, 122, 119,
    118, 122, 123, 120, 117, 119, 123, 124, 120, 114, 108, 106, 104, 100,
    98, 92, 91, 84, 78, 72, 46, 44, 14, 9, 8, 8, 7, 6,
  )
  let pts = ()
  for (i, v) in ys.enumerate() {
    pts.push((xpos(i + 1), py0 - (py0 - py1) * v / 140))
  }
  draw.line(..pts.map(((x, y)) => P(x, y)),
    stroke: (paint: orange, thickness: 2.2pt, join: "round"))
}, length: 1cm)
