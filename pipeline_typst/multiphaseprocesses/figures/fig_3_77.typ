// =====================================================================
// 图 3.77 —— 两种工况下反应组分浓度与饱和度随时间的变化（a、b）及
//             CO / H2 饱和度变化（c、d），右上角附原位视窗照片
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_77.png（1061×1058 px）
//
// 版式：2×2 四幅图；
//   a：1-十二烯（灰圆）、异十二烯（红三角）、正构醛（绿方块）浓度 / 时间；
//   b：另一工况下的同样三条曲线；
//   c、d：CO（灰菱形）与 H2（橙菱形）的饱和反应混合物分数 / 时间；
//   a、b 右上角各有一张原位视窗照片（矢量示意重绘，不引用位图）。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1061 : 1058，宽 20 cm
#let u = 20 / 1061
#set page(width: 20cm, height: 1058 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-ink   = rgb("#1A1A1A")
#let c-gray  = rgb("#808080") // 1-dodecene / CO
#let c-red   = rgb("#ED1C24") // iso-dodecenes
#let c-green = rgb("#82C341") // n-aldehyde
#let c-orange = rgb("#F7B32B") // H2

#let thin = stroke(paint: c-ink, thickness: 1.1pt)
#let curve-st = stroke(paint: c-ink, thickness: 1.3pt, join: "round")

// 文字
#let T(x, y, body, sz: 11pt, anchor: "center", style: "normal", bold: false) = {
  draw.content(P(x, y), text(size: sz, weight: if bold { "bold" } else { "regular" }, style: style, fill: c-ink, body), anchor: anchor)
}

// 数据点像素坐标（时间 t 从 0 到 90 min）
#let times = (0, 2, 5, 10, 15, 20, 30, 45, 60, 90)

// 绘图函数：折线 + 标记
//   x0：t=0 的像素 x；y0：v=0 的像素 y；sx：每 min 像素数；sy：每单位像素数
//   kind：circle / triangle / square / diamond；col：线色与标记色
#let series(x0, y0, sx, sy, xs, vs, kind, col, sz: 6) = {
  let pts = ()
  for i in range(0, xs.len()) {
    pts.push((x0 + xs.at(i) * sx, y0 - vs.at(i) * sy))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: col, thickness: 1.4pt, join: "round"))
  for p in pts {
    let (x, y) = p
    if kind == "circle" {
      draw.circle(P(x, y), radius: sz * u, fill: white, stroke: stroke(paint: col, thickness: 1.6pt))
    } else if kind == "triangle" {
      draw.line(P(x - sz, y + sz * 0.85), P(x + sz, y + sz * 0.85), P(x, y - sz), close: true, fill: white, stroke: stroke(paint: col, thickness: 1.6pt))
    } else if kind == "square" {
      draw.rect(P(x - sz * 0.85, y - sz * 0.85), P(x + sz * 0.85, y + sz * 0.85), fill: white, stroke: stroke(paint: col, thickness: 1.6pt))
    } else {
      draw.line(P(x, y - sz), P(x + sz, y), P(x, y + sz), P(x - sz, y), close: true, fill: white, stroke: stroke(paint: col, thickness: 1.6pt))
    }
  }
}

// 坐标框：四条边 + 内向刻度 + 坐标标签
//   xpos：t=0 与 t=90 的像素 x；ymaj：((数值, 像素 y), …) 列表
#let frame(x0, y0, x1, y1, ymaj: ()) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  // x 主/次刻度（每 7.5 min 一格，主刻度 15 min）
  let sx = (473 - 93) / 90
  for i in range(0, 13) {
    let px = 93 + i * 7.5 * sx
    let ln = if calc.even(i) { 10 } else { 5 }
    draw.line(P(px, y1), P(px, y1 - ln), stroke: thin)
    draw.line(P(px, y0), P(px, y0 + ln), stroke: thin)
    if calc.even(i) {
      T(px, y1 + 18, str(calc.round(i * 7.5)), sz: 11pt)
    }
  }
  // y 刻度：按 0.1 间隔补次刻度，主刻度处加标签
  for (val, py) in ymaj {
    if py == none { continue }
    for side in (x0, x1) {
      draw.line(P(side, py), P(side + (if side == x0 { 10 } else { -10 }), py), stroke: thin)
    }
    let lab = if val == 0 { "0.0" } else if val == 1 { "1.0" } else { str(val) }
    T(x0 - 16, py, lab, sz: 11pt)
  }
}

// 图例框（圆角矩形 + 三个条目）
#let legend(x0, y0, x1, y1, entries) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 8 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  for (i, (kind, col, label)) in entries.enumerate() {
    let cy = y0 + 22 + i * 27
    let cx = x0 + 26
    let cx2 = x0 + 56
    draw.line(P(cx - 14, cy), P(cx2, cy), stroke: stroke(paint: col, thickness: 1.4pt))
    let s = 7
    if kind == "circle" {
      draw.circle(P((cx + cx2) / 2, cy), radius: s * u, fill: white, stroke: stroke(paint: col, thickness: 1.7pt))
    } else if kind == "triangle" {
      draw.line(P((cx + cx2) / 2 - s, cy + s * 0.85), P((cx + cx2) / 2 + s, cy + s * 0.85), P((cx + cx2) / 2, cy - s), close: true, fill: white, stroke: stroke(paint: col, thickness: 1.7pt))
    } else if kind == "square" {
      draw.rect(P((cx + cx2) / 2 - s, cy - s), P((cx + cx2) / 2 + s, cy + s), fill: white, stroke: stroke(paint: col, thickness: 1.7pt))
    } else {
      draw.line(P((cx + cx2) / 2, cy - s * 1.2), P((cx + cx2) / 2 + s * 1.2, cy), P((cx + cx2) / 2, cy + s * 1.2), P((cx + cx2) / 2 - s * 1.2, cy), close: true, fill: white, stroke: stroke(paint: col, thickness: 1.7pt))
    }
    T(cx2 + 8, cy + 1, label, sz: 10pt, anchor: "west")
  }
}

// 分图编号
#let panel-tag(x, y, body) = {
  draw.circle(P(x, y), radius: 19 * u, stroke: stroke(paint: c-ink, thickness: 1.8pt), fill: white)
  draw.content(P(x, y), text(size: 15pt, style: "italic", weight: "bold", fill: c-ink, body), anchor: "center")
}

// 数据（由原图逐点量取）
#let a-gray  = (0.90, 0.73, 0.55, 0.34, 0.245, 0.166, 0.087, 0.051, 0.041, 0.044)
#let a-red   = (0.085, 0.10, 0.25, 0.365, 0.43, 0.472, 0.506, 0.518, 0.509, 0.495)
#let a-green = (0.042, 0.07, 0.112, 0.189, 0.243, 0.285, 0.322, 0.345, 0.364, 0.373)
#let b-gray  = (0.90, 0.73, 0.55, 0.39, 0.24, 0.168, 0.063, 0.049, 0.035, 0.03)
#let b-red   = (0.085, 0.11, 0.24, 0.32, 0.36, 0.39, 0.425, 0.43, 0.425, 0.415)
#let b-green = (0.056, 0.084, 0.173, 0.266, 0.345, 0.378, 0.436, 0.453, 0.467, 0.49)
#let c-co    = (1.0, 0.394, 0.615, 0.709, 0.794, 0.886, 0.933, 0.984, 0.995, 1.01)
#let c-h2    = (1.0, 0.052, 0.259, 0.434, 0.593, 0.759, 0.850, 0.944, 0.985, 1.01)
#let d-co    = (1.0, 0.84, 0.90, 0.945, 0.965, 0.978, 0.992, 1.005, 1.015, 1.02)
#let d-h2    = (1.0, 0.74, 0.80, 0.86, 0.895, 0.925, 0.965, 0.98, 0.992, 1.0)

#canvas({
  // ===================================================================
  // 分图 a：浓度曲线（左列上方）
  // ===================================================================
  panel-tag(27, 30, [a])
  // 坐标框：x 0..90 → 93..473，y 0..0.9（0.0 在 480，0.2 在 394.3 … 0.8 在 137.4）
  frame(85, 83, 482, 480, ymaj: ((0.0, 480), (0.2, 394), (0.4, 309), (0.6, 223), (0.8, 137)))
  series(93, 480, 4.222, 428.6, times, a-gray, "circle", c-gray, sz: 7)
  series(93, 480, 4.222, 428.6, times, a-red, "triangle", c-red, sz: 7.5)
  series(93, 480, 4.222, 428.6, times, a-green, "square", c-green, sz: 6.5)
  T(283, 524, sz: 15pt)[Time / min]
  draw.content(P(30, 300), rotate(-90deg, reflow: true, text(size: 15pt, fill: c-ink)[Concentration / mol L#super[−1]]), anchor: "center")
  legend(322, 355, 504, 439, (("circle", c-gray, [1-dodecene]), ("triangle", c-red, [iso-dodecenes]), ("square", c-green, [n-aldehyde])))

  // 视窗照片（矢量重绘）：金属圆筒内腔
  draw.rect(P(320, 30), P(487, 196), fill: rgb("#3D3F42"), stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.circle(P(405, 112), radius: (72 * u, 68 * u), fill: rgb("#8C8E90"), stroke: stroke(paint: rgb("#4E5052"), thickness: 1.2pt))
  draw.circle(P(405, 112), radius: (60 * u, 57 * u), fill: rgb("#B9BBBD"), stroke: stroke(paint: rgb("#6E7072"), thickness: 1pt))
  draw.circle(P(405, 112), radius: (46 * u, 44 * u), fill: rgb("#5C5E60"), stroke: stroke(paint: rgb("#3A3C3E"), thickness: 1pt))
  draw.circle(P(405, 112), radius: (26 * u, 26 * u), fill: rgb("#7E8082"), stroke: stroke(paint: rgb("#2E3032"), thickness: 1pt))
  draw.arc(P(405, 112), start: 30deg, stop: 120deg, radius: (64 * u, 61 * u), stroke: stroke(paint: rgb("#F2F2F2"), thickness: 3pt))
  draw.arc(P(405, 112), start: 200deg, stop: 250deg, radius: (52 * u, 50 * u), stroke: stroke(paint: rgb("#E0E0E0"), thickness: 2.4pt))

  // ===================================================================
  // 分图 b：浓度曲线（右列上方）
  // ===================================================================
  panel-tag(575, 30, [b])
  frame(617, 83, 1013, 480, ymaj: ((0.0, 480), (0.2, 394), (0.4, 309), (0.6, 223), (0.8, 137)))
  series(625, 480, 4.222, 428.6, times, b-gray, "circle", c-gray, sz: 7)
  series(625, 480, 4.222, 428.6, times, b-red, "triangle", c-red, sz: 7.5)
  series(625, 480, 4.222, 428.6, times, b-green, "square", c-green, sz: 6.5)
  T(815, 524, sz: 15pt)[Time / min]
  draw.content(P(565, 300), rotate(-90deg, reflow: true, text(size: 15pt, fill: c-ink)[Concentration / mol L#super[−1]]), anchor: "center")
  legend(852, 355, 1028, 439, (("circle", c-gray, [1-dodecene]), ("triangle", c-red, [iso-dodecenes]), ("square", c-green, [n-aldehyde])))

  // 视窗照片（矢量重绘）：搅拌桨与液面
  draw.rect(P(854, 30), P(1021, 196), fill: rgb("#D9D2C2"), stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.rect(P(855, 118), P(1020, 195), fill: rgb("#AEBECD"), stroke: none)
  // 搅拌轴与两片桨叶
  draw.rect(P(902, 30), P(916, 118), fill: rgb("#4E5052"), stroke: thin)
  draw.line(P(862, 132), P(908, 118), stroke: stroke(paint: rgb("#2E3032"), thickness: 12pt))
  draw.line(P(870, 130), P(906, 119), stroke: stroke(paint: rgb("#B9BBBD"), thickness: 4pt))
  draw.line(P(918, 112), P(990, 138), stroke: stroke(paint: rgb("#2E3032"), thickness: 13pt))
  draw.line(P(922, 115), P(986, 137), stroke: stroke(paint: rgb("#C9CBCD"), thickness: 5pt))

  // ===================================================================
  // 分图 c：CO / H2 饱和度（左列下方）
  // ===================================================================
  panel-tag(27, 548, [c])
  // 坐标框：y 0.0 在 977，1.0 在 598（378 px / 单位）；刻度每 0.2 → 75.6 px
  frame(85, 580, 482, 977, ymaj: ((0.0, 977), (0.2, 901), (0.4, 826), (0.6, 750), (0.8, 675), (1.0, 599)))
  // 添加 0.1 间隔的次刻度（对应 37.8 px）
  for i in range(0, 11) {
    let py = 977 - i * 37.8
    draw.line(P(85, py), P(92, py), stroke: thin)
    draw.line(P(482, py), P(475, py), stroke: thin)
  }
  series(93, 977, 4.222, 378, times, c-co, "diamond", c-gray, sz: 7)
  series(93, 977, 4.222, 378, times, c-h2, "diamond", c-orange, sz: 7)
  T(283, 1021, sz: 15pt)[Time / min]
  draw.content(P(30, 778), rotate(-90deg, reflow: true, text(size: 15pt, fill: c-ink)[Saturation reaction mixture / –]), anchor: "center")
  legend(552, 706, 668, 793, (("diamond", c-gray, [CO]), ("diamond", c-orange, [H#sub[2]])))

  // ===================================================================
  // 分图 d：CO / H2 饱和度（右列下方）
  // ===================================================================
  panel-tag(575, 548, [d])
  frame(617, 580, 1013, 977, ymaj: ((0.0, 977), (0.2, 901), (0.4, 826), (0.6, 750), (0.8, 675), (1.0, 599)))
  for i in range(0, 11) {
    let py = 977 - i * 37.8
    draw.line(P(617, py), P(624, py), stroke: thin)
    draw.line(P(1013, py), P(1006, py), stroke: thin)
  }
  series(625, 977, 4.222, 378, times, d-co, "diamond", c-gray, sz: 7)
  series(625, 977, 4.222, 378, times, d-h2, "diamond", c-orange, sz: 7)
  T(815, 1021, sz: 15pt)[Time / min]
  draw.content(P(565, 778), rotate(-90deg, reflow: true, text(size: 15pt, fill: c-ink)[Saturation reaction mixture / –]), anchor: "center")
  legend(868, 706, 984, 793, (("diamond", c-gray, [CO]), ("diamond", c-orange, [H#sub[2]])))
})
