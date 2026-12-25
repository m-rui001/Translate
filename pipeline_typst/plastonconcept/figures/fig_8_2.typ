// =====================================================================
// 图 8.2 —— 压痕变形区的 TEM 形貌（a, b）及载荷-深度曲线（c）
// 原图：figures/fig_8_2.png（1016×1084）
// (a)(b) 为 TEM 明/暗场像的矢量示意（灰阶几何近似，保留 200 nm 标尺与衍射插图）；
// (c) 为多次加载-卸载的 Load–Depth 曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 1016
#let H = 1105
#let wcm = 14.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// (c) 坐标映射：x 300–770（0–250 nm），y 1005（0）–511（50 µN）
#let px(v) = 300 + v / 250 * 470
#let py(v) = 1005 - v / 50 * 494

// TEM 图像通用示意（灰阶）
#let tem-img(x0, y0, x1, y1, variant: 0) = {
  rect(x0, y0, x1, y1, fill: white, stroke: black + 1.2pt)
  // 深色板条/压痕下方暗区（斜向楔形）
  let w = x1 - x0
  let h = y1 - y0
  // 顶部深色表面层
  ln(((x0 + 2, y0 + 2), (x0 + w * 0.62, y0 + 2), (x0 + w * 0.50, y0 + h * 0.22), (x0 + 2, y0 + h * 0.20)), close: true, fill: rgb("#303030"), stroke: none)
  // 斜向暗带（晶粒/压痕变形区）
  ln(((x0 + w * 0.52, y0 + h * 0.22), (x0 + w * 0.70, y0 + h * 0.16), (x0 + w * 0.98, y0 + h * 0.72), (x0 + w * 0.84, y0 + h * 0.98), (x0 + w * 0.60, y0 + h * 0.62)), close: true, fill: rgb("#9a9a9a"), stroke: none)
  // 浅色变形带
  ln(((x0 + w * 0.40, y0 + h * 0.24), (x0 + w * 0.55, y0 + h * 0.22), (x0 + w * 0.86, y0 + h * 0.90), (x0 + w * 0.72, y0 + h * 0.96), (x0 + w * 0.42, y0 + h * 0.45)), close: true, fill: rgb("#d8d8d8"), stroke: none)
  // 内部细条纹（滑移带/缺陷团簇）
  for i in range(0, 9) {
    let t = i / 8
    draw.line(P(x0 + w * (0.45 + 0.34 * t), y0 + h * (0.27 + 0.50 * t)), P(x0 + w * (0.50 + 0.34 * t), y0 + h * (0.23 + 0.48 * t)), stroke: rgb("#6e6e6e") + 1.4pt)
  }
  if variant == 1 {
    // (b) 左侧缺陷团簇更明显
    for i in range(0, 8) {
      let t = i / 7
      circ(x0 + w * (0.38 + 0.10 * t), y0 + h * (0.42 + 0.30 * t), 4.5, fill: rgb("#b0b0b0"), stroke: rgb("#777777") + 0.8pt)
    }
  }
  // 衍射插图（右上白色小窗 + 黑色弧/线）
  rect(x0 + w * 0.68, y0 + h * 0.07, x0 + w * 0.92, y0 + h * 0.22, fill: white, stroke: none)
  draw.line(P(x0 + w * 0.70, y0 + h * 0.18), P(x0 + w * 0.76, y0 + h * 0.13), P(x0 + w * 0.79, y0 + h * 0.16), stroke: black + 1.0pt)
  draw.line(P(x0 + w * 0.80, y0 + h * 0.175), P(x0 + w * 0.85, y0 + h * 0.175), P(x0 + w * 0.85, y0 + h * 0.09), stroke: black + 1.0pt)
  draw.line(P(x0 + w * 0.87, y0 + h * 0.17), P(x0 + w * 0.88, y0 + h * 0.08), stroke: black + 1.0pt)
  // 顶部微小文件名
  txt(x0 + w * 0.37, y0 + h * 0.045, [TM Fe-9at%-20100908-03 DC.hys], size: 4.6pt, fill: rgb("#dddddd"))
  // 标尺与 200 nm
  draw.line(P(x0 + w * 0.07, y0 + h * 0.82), P(x0 + w * 0.22, y0 + h * 0.82), stroke: black + 3.0pt)
  txt(x0 + w * 0.145, y0 + h * 0.90, [200 nm], size: 15pt)
}

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 13pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a)(b) TEM 示意 =================
  txt(18, 30, [(a)], size: 16pt)
  tem-img(10, 48, 493, 405, variant: 0)
  txt(538, 30, [(b)], size: 16pt)
  tem-img(532, 48, 1006, 405, variant: 1)

  // ================= (c) 载荷-深度曲线 =================
  txt(215, 532, [(c)], size: 16pt)
  rect(300, 511, 770, 1005, stroke: black + 1.6pt)
  for i in range(0, 6) {
    draw.line(P(px(i * 50), 1005), P(px(i * 50), 1005 - 12), stroke: black + 1.4pt)
    txt(px(i * 50), 1030, str(i * 50), size: 15pt)
  }
  for i in range(0, 6) {
    let v = i * 10
    draw.line(P(300, py(v)), P(300 + 12, py(v)), stroke: black + 1.4pt)
    txt(287, py(v), str(v), size: 15pt, anchor: "east")
  }
  txt(218, 756, [载荷（µN）], size: 15pt, rot: -90deg)
  txt(535, 1080, [压入深度（nm）], size: 15pt)

  // 多段加载-卸载曲线（黑色密排点近似）
  let segs = (
    ((0, 0), (4, 5), (8, 10), (13, 14), (18, 17), (24, 19), (28, 17), (31, 15)),
    ((32, 0), (60, 0.3), (80, 0.4), (86, 9), (90, 21), (94, 33), (98, 40), (101, 42), (103, 42), (104, 26), (106, 20), (108, 30), (112, 38), (116, 41), (120, 42), (121, 31), (123, 13), (124, 1), (128, 0.3), (168, 0.3)),
    ((168, 0.3), (174, 2), (178, 12), (181, 22), (184, 27), (187, 28), (189, 26), (190, 19), (192, 23), (196, 28), (200, 30), (205, 29), (208, 27)),
  )
  for seg in segs {
    ln(seg.map(p => (px(p.at(0)), py(p.at(1)))), stroke: black + 3.4pt)
  }
  // 散点（离散数据点）
  for (x, y) in ((78, 0.4), (92, 4), (176, 1), (188, 10), (205, 26), (208, 24), (210, 22), (212, 21)) {
    circ(px(x), py(y), 3.4, fill: black, stroke: none)
  }
  circ(px(208), py(40), 3.4, fill: black, stroke: none)
  // 卸载虚线箭头
  draw.line(P(px(143), py(40)), P(px(144), py(4)), stroke: (paint: black, thickness: 1.3pt, dash: (array: (5pt, 4pt))))
  draw.line(P(px(144), py(3)), P(px(141), py(10)), P(px(147), py(10)), close: true, fill: black, stroke: none)
})
