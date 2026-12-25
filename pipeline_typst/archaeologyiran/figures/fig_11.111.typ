// =====================================================================
// 图 11.111 —— 帕萨尔加德：宫殿与正式花园区域平面图（Curtis 2005c 图 8）
// 原图：figures/fig_11.111.jpg（347×382）
// 说明：深色细密点纹区块为正式花园的种植区/绿篱；白色带为园路；
//       标注 Palace P（顶部）、Pavilion B（中部）、Palace S（左下）、
//       Pavilion A（右下）；底部 0–25–50 m 比例尺与指北针。
//       点纹用规则小圆点阵示意，建筑柱网用小圆点表示。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 347
#let H = 382
#let u = 10.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#171717")
#let dotc = rgb("#4a4a4a")

// 点阵填充矩形（细密点纹，表示种植区）
#let dotted(x0, y0, x1, y1, step: 2.4, r: 0.55) = {
  let ny = int((y1 - y0) / step)
  let nx = int((x1 - x0) / step)
  for j in range(ny + 1) {
    for i in range(nx + 1) {
      let xx = x0 + i * step + (if calc.rem(j, 2) == 1 { step / 2 } else { 0 })
      if xx <= x1 {
        draw.circle(P(xx, y0 + j * step), radius: r * L, fill: dotc, stroke: none)
      }
    }
  }
}

// 矩形轮廓
#let box(x0, y0, x1, y1, th: 0.6pt, fill: none) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: th), fill: fill)
}

// 柱网（在矩形内画规则小圆点）
#let cols(x0, y0, x1, y1, nx: 3, ny: 3, r: 0.9) = {
  for j in range(ny) {
    for i in range(nx) {
      let cx = x0 + (x1 - x0) * (i + 0.5) / nx
      let cy = y0 + (y1 - y0) * (j + 0.5) / ny
      draw.circle(P(cx, cy), radius: r * L, fill: ink, stroke: none)
    }
  }
}

// 文字
#let t(x, y, s, sz: 6.4pt, anchor: "center", bg: 0) = {
  if bg > 0 { draw.rect(P(x - bg, y - 4.2), P(x + bg, y + 4.2), fill: white, stroke: none) }
  draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 花园种植区（点纹块） ============
  // 左侧两条纵向种植带
  dotted(5, 5, 60, 200)
  dotted(100, 5, 150, 200)
  // 顶部右侧种植带
  dotted(290, 3, 345, 98)
  // 右侧纵向种植带
  dotted(322, 10, 345, 360)
  // 底部横向种植带
  dotted(102, 255, 320, 330)
  // 中央四块对称种植区（十字园）
  dotted(195, 95, 255, 195)
  dotted(262, 95, 320, 195)
  dotted(195, 205, 255, 250)
  dotted(262, 205, 320, 250)
  // 左侧小种植块
  dotted(5, 355, 45, 380)
  dotted(95, 340, 140, 375)
  dotted(140, 330, 185, 375)

  // 种植区外轮廓
  box(2, 2, 62, 202, th: 0.6pt)
  box(98, 2, 152, 202, th: 0.6pt)
  box(288, 2, 346, 100, th: 0.6pt)
  box(320, 10, 346, 362, th: 0.6pt)
  box(100, 253, 322, 332, th: 0.6pt)
  box(193, 93, 257, 197, th: 0.6pt)
  box(260, 93, 322, 197, th: 0.6pt)
  box(193, 203, 257, 252, th: 0.6pt)
  box(260, 203, 322, 252, th: 0.6pt)

  // ============ 园路 / 白色通道（双线边界） ============
  // 中央南北向主路（两道线）
  draw.line(P(62, 0), P(62, 202), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(98, 0), P(98, 202), stroke: (paint: ink, thickness: 0.5pt))
  // 中央东西向横路
  draw.line(P(160, 90), P(322, 90), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(160, 90), P(160, 255), stroke: (paint: ink, thickness: 0.5pt))
  // 园圃中间十字小径
  draw.line(P(258, 93), P(258, 252), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(193, 199), P(322, 199), stroke: (paint: ink, thickness: 0.5pt))

  // ============ Palace P（顶部，大柱厅） ============
  // 台基外轮廓
  draw.line(P(200, 46), P(296, 46), stroke: (paint: ink, thickness: 1.2pt))
  // 柱厅：两翼 + 中央列柱
  box(204, 14, 232, 34, th: 0.8pt)
  box(258, 14, 286, 34, th: 0.8pt)
  box(232, 14, 258, 30, th: 0.8pt)
  cols(206, 16, 230, 32, nx: 3, ny: 2)
  cols(260, 16, 284, 32, nx: 3, ny: 2)
  cols(234, 16, 256, 30, nx: 2, ny: 2)
  // 门廊列柱
  for i in range(4) {
    draw.line(P(206 + i * 26, 34), P(206 + i * 26, 46), stroke: (paint: ink, thickness: 0.8pt))
  }
  // 台基前沿柱列
  for i in range(7) {
    draw.line(P(202 + i * 15, 40), P(202 + i * 15, 46), stroke: (paint: ink, thickness: 0.6pt))
  }
  t(246, 62, "宫殿 P", sz: 6.2pt, bg: 24)

  // ============ Pavilion B（中部偏左，四柱小亭） ============
  box(118, 212, 145, 240, th: 0.9pt)
  for (cx, cy) in ((124, 218), (139, 218), (124, 234), (139, 234)) {
    draw.rect(P(cx - 2.2, cy - 2.2), P(cx + 2.2, cy + 2.2), stroke: (paint: ink, thickness: 0.8pt))
  }
  // 台基边缘
  draw.line(P(114, 208), P(149, 208), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(114, 244), P(149, 244), stroke: (paint: ink, thickness: 0.6pt))
  t(168, 222, "亭阁 B", sz: 6.0pt, bg: 26)

  // ============ Palace S（左下，柱厅） ============
  box(16, 296, 84, 356, th: 1.0pt)
  // 内部四组柱列（每组 2×3 点）
  for (x0, y0) in ((24, 302), (56, 302), (24, 334), (56, 334)) {
    cols(x0, y0, x0 + 16, y0 + 16, nx: 2, ny: 2)
  }
  // 中央门厅
  draw.rect(P(44, 316), P(60, 338), stroke: (paint: ink, thickness: 0.7pt))
  // 台阶/入口突出
  draw.line(P(84, 310), P(92, 310), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(84, 342), P(92, 342), stroke: (paint: ink, thickness: 0.8pt))
  t(96, 308, "宫殿 S", sz: 6.0pt, bg: 24)

  // ============ Pavilion A（右下，四柱小亭） ============
  box(304, 286, 332, 314, th: 0.9pt)
  for (cx, cy) in ((310, 292), (326, 292), (310, 308), (326, 308)) {
    draw.rect(P(cx - 2.2, cy - 2.2), P(cx + 2.2, cy + 2.2), stroke: (paint: ink, thickness: 0.8pt))
  }
  draw.line(P(300, 282), P(336, 282), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(300, 318), P(336, 318), stroke: (paint: ink, thickness: 0.6pt))
  t(318, 330, "亭阁 A", sz: 5.8pt, bg: 26)

  // ============ 指北针（左下） ============
  draw.line(P(58, 362), P(80, 340), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(80, 340), P(71, 344), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(80, 340), P(77, 350), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(84, 334), text(size: 6pt)[N], anchor: "center")

  // ============ 比例尺 0–25–50 m ============
  let sx = 168
  draw.line(P(sx, 372), P(sx + 80, 372), stroke: (paint: ink, thickness: 0.8pt))
  for dx in (0, 40, 80) {
    draw.line(P(sx + dx, 368), P(sx + dx, 376), stroke: (paint: ink, thickness: 0.7pt))
  }
  t(sx, 366, "0", sz: 5pt)
  t(sx + 40, 366, "25", sz: 5pt)
  t(sx + 80, 366, "50m", sz: 5pt)
})
