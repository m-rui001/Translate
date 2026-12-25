// =====================================================================
//  图 ch11_fig09 —— 器件在电铸/生长过程中的电流–时间曲线及电极阵列显微图
//  (a)-(c) 显微照片以青色基底与白色胶点的矢量示意近似；
//  绿色电流曲线在约 13 s 起迅速上升，约 45 s 达 1.1×10^-4 A
//  原图：figures/ch11_fig09.png（685×509）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 509, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 509 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let green = rgb("#2f8f74")
#let teal = rgb("#0e8a8a")

// 显微阵列示意：青色背景 + 规则排列的深色孔洞 + 白色亮斑
#let array(x0, y0, w, h, spot: none) = {
  rect(x0, y0, x0 + w, y0 + h, fill: rgb("#1b9a94"), stroke: st(rgb("#0b6b66"), 0.5pt))
  let cols = 5
  let rows = 4
  for r in range(rows) {
    for c in range(cols) {
      let x = x0 + (c + 0.5) * w / cols
      let y = y0 + (r + 0.5) * h / rows
      draw.circle(P(x, y), radius: w * 0.045 * u, fill: rgb("#134f4f"), stroke: st(rgb("#0a3b3b"), 0.4pt))
      draw.circle(P(x - 1, y - 1), radius: w * 0.018 * u, fill: rgb("#b8e6e2"), stroke: none)
    }
  }
  if spot != none {
    let (sc, sr) = spot
    let x = x0 + (sc + 0.5) * w / cols
    let y = y0 + (sr + 0.5) * h / rows
    draw.circle(P(x, y), radius: w * 0.055 * u, fill: rgb("#f4f4f4"), stroke: st(ink, 0.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(685, 509), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  let x0 = 103
  let y0 = 85
  let x1 = 512
  let y1 = 365
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  // x 轴刻度 0,10,20,30,40,50
  for i in range(6) {
    let x = x0 + i * (x1 - x0) / 5
    draw.line(P(x, y1), P(x, y1 + 6), stroke: st(ink, 0.7pt))
    txt(x, y1 + 22, [#(i * 10)], size: 9.5pt)
  }
  // y 轴刻度 0, 5e-5, 1e-4
  for (t, val) in ((0, [0.0E+00]), (0.5, [5.0E-05]), (1.0, [1.0E-04])) {
    let y = y1 - t * (y1 - 108)
    draw.line(P(x0 - 6, y), P(x0, y), stroke: st(ink, 0.7pt))
    txt(x0 - 10, y, val, size: 9.5pt, anchor: "east")
  }
  txt(50, 235, [电流（A）], size: 12pt, angle: 90deg)
  txt(305, y1 + 60, [时间（s）], size: 12pt)

  // ---------- 电流曲线（点按原图趋势量取） ----------
  let data = ((0, 0.10), (2, 0.075), (4, 0.065), (6, 0.07), (8, 0.072), (10, 0.075), (12, 0.09),
    (13, 0.13), (14, 0.20), (16, 0.21), (18, 0.25), (20, 0.30), (22, 0.38), (24, 0.45), (26, 0.48),
    (28, 0.52), (30, 0.60), (32, 0.62), (34, 0.64), (36, 0.67), (38, 0.70), (40, 0.70), (42, 0.76),
    (44, 0.78), (46, 0.84), (48, 0.86), (50, 0.93))
  let pts = data.map(p => (x0 + p.at(0) / 50 * (x1 - x0), y1 - p.at(1) * (y1 - 108)))
  pl(pts, stroke: st(green, 1.4pt))

  // ---------- 四个显微嵌图 ----------
  // 左上嵌图（带 V+ / GND 标注）
  array(145, 46, 116, 94, spot: (2, 1))
  circle(196, 92, 7, fill: rgb("#e07050"), stroke: st(rgb("#a03020"), 0.5pt))
  txt(182, 36, [V+], size: 11pt, fill: rgb("#c02020"), weight: "bold")
  txt(160, 152, [GND], size: 11pt, fill: rgb("#1f5fb0"), weight: "bold")
  // 右上嵌图 (c)
  array(542, 8, 140, 142, spot: (2, 2))
  txt(562, 164, [(c)], size: 14pt)
  arr((432, 92), (542, 92), col: ink, t: 0.9pt, scale: 0.5)
  draw.line(P(432, 92), P(542, 92), stroke: st(ink, 0.8pt))
  // 左下嵌图 (a)
  array(33, 365, 155, 144, spot: (2, 2))
  txt(6, 360, [(a)], size: 14pt)
  // 比例尺 500 μm
  draw.line(P(58, 496), P(115, 496), stroke: st(rgb("#e0e0e0"), 2pt))
  txt(86, 482, [500 μm], size: 8pt)
  arr((93, 358), (123, 250), col: ink, t: 1.0pt, scale: 0.5)
  // 右下嵌图 (b)
  array(394, 365, 155, 144, spot: (2, 2))
  txt(576, 470, [(b)], size: 14pt)
  arr((476, 360), (305, 278), col: ink, t: 1.0pt, scale: 0.5)
})