// =====================================================================
// 图 6.46 —— 彩绘高杯（beaker）组合与纹样展开图（2439、2445、2453、2454、
//             2451、2455、2446）
// 原图：figures/fig_6.46.jpg（1013×692）
// 说明：每件含实物照片（黑底米黄杯，灰阶/彩度矢量示意）、线图剖面
//       （一侧器壁涂黑）、编号与 0–5 cm 比例尺；右侧附纹样展开图：
//       黑色人字带、竖划纹（多行短竖线）、横向粗黑带与曲线分隔带。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1013
#let H = 692
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.7pt)
#let ln2 = (paint: ink, thickness: 0.45pt)
#let cream = rgb("#e8dcc0")
#let creamd = rgb("#d2c29c")

// 黑底照片面板 + 米黄高杯（杯身有黑带与竖划）
#let photo_beaker(x0, y0, x1, y1, bands: 2) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#141414"), stroke: none)
  let cx = (x0 + x1) / 2
  let top = y0 + 8
  let bot = y1 - 6
  let hw = (x1 - x0) * 0.36
  // 杯体：上宽下收、圆底
  draw.line(P(cx - hw, top), P(cx + hw, top), P(cx + hw * 0.86, top + (bot - top) * 0.42),
    P(cx + hw * 0.52, top + (bot - top) * 0.78), P(cx + hw * 0.14, bot),
    P(cx - hw * 0.14, bot), P(cx - hw * 0.52, top + (bot - top) * 0.78),
    P(cx - hw * 0.86, top + (bot - top) * 0.42), close: true, fill: cream, stroke: rgb("#9a8a68"))
  // 口沿暗边
  draw.line(P(cx - hw, top + 2), P(cx + hw, top + 2), stroke: (paint: rgb("#5a4c36"), thickness: 2pt))
  // 黑色纹带与竖划
  for k in range(bands) {
    let ty = top + (bot - top) * (0.18 + k * 0.28)
    draw.line(P(cx - hw * 0.88, ty), P(cx + hw * 0.88, ty), stroke: (paint: rgb("#2a241c"), thickness: 2.4pt))
    for j in range(4) {
      let xx = cx - hw * 0.5 + j * hw * 0.34
      draw.line(P(xx, ty + 8), P(xx + 2, ty + (bot - top) * 0.14), stroke: (paint: rgb("#2a241c"), thickness: 2pt))
    }
  }
  // 底部点带
  draw.circle(P(cx, bot - 5), radius: 3 * u, fill: rgb("#7a6a4c"), stroke: none)
  // 白色短划比例（面板下方）
  for k in range(5) { draw.rect(P(cx - 24 + k * 10, y1 + 4), P(cx - 19 + k * 10, y1 + 6), fill: white, stroke: none) }
}

// 剖面线图：右壁涂黑，左壁细线；标注编号与 0–5 cm 比例尺
#let profile(x0, y0, w, h, num) = {
  let cx = x0 + w / 2
  // 左壁
  draw.line(P(cx - w * 0.5, y0), P(cx - w * 0.48, y0 + h * 0.35), P(cx - w * 0.40, y0 + h * 0.72),
    P(cx - w * 0.14, y0 + h), stroke: ln)
  // 右壁（黑粗带）
  draw.line(P(cx + w * 0.5, y0), P(cx + w * 0.48, y0 + h * 0.35), P(cx + w * 0.40, y0 + h * 0.72),
    P(cx + w * 0.14, y0 + h), stroke: (paint: ink, thickness: 4pt))
  // 口沿横线与中轴
  draw.line(P(cx - w * 0.5, y0), P(cx + w * 0.5, y0), stroke: ln)
  draw.line(P(cx, y0), P(cx, y0 + h), stroke: (paint: ink, thickness: 0.35pt, dash: (3pt, 3pt)))
  // 编号
  draw.content(P(cx, y0 + h + 14), text(size: 7pt)[#num], anchor: "center")
  // 0–5 cm 比例尺
  let sy = y0 + h + 24
  draw.line(P(cx - 20, sy), P(cx + 20, sy), stroke: (paint: ink, thickness: 1pt))
  for k in range(3) { draw.line(P(cx - 20 + k * 20, sy - 3), P(cx - 20 + k * 20, sy + 3), stroke: (paint: ink, thickness: 0.6pt)) }
  draw.content(P(cx - 20, sy + 9), text(size: 4.8pt)[0], anchor: "center")
  draw.content(P(cx + 24, sy + 9), text(size: 4.8pt)[5cm], anchor: "center")
}

// 一行短竖划（n 根）
#let strokes(x0, x1, ytop, ybot, n: 5) = {
  for k in range(n) {
    let x = x0 + (x1 - x0) * k / calc.max(1, n - 1)
    draw.line(P(x, ytop), P(x + 2, ybot), stroke: (paint: ink, thickness: 2.4pt))
  }
}

// 纹样展开框（白底黑纹），style 区分六种构图
#let frieze(x0, y0, x1, y1, style: 1) = {
  let w = x1 - x0
  let h = y1 - y0
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: rgb("#8a8a8a"), thickness: 0.5pt))
  if style == 1 {
    // 上部：竖划 + 人字带；中部粗黑带；下部：竖划 + 人字带；底部黑带
    draw.rect(P(x0, y0 + h * 0.44), P(x1, y0 + h * 0.52), fill: ink, stroke: none)
    strokes(x0 + 0.28 * w, x0 + 0.40 * w, y0 + 12, y0 + h * 0.40, n: 4)
    strokes(x0 + 0.68 * w, x0 + 0.80 * w, y0 + 12, y0 + h * 0.40, n: 4)
    strokes(x0 + 0.28 * w, x0 + 0.40 * w, y0 + h * 0.58, y0 + h * 0.86, n: 4)
    strokes(x0 + 0.68 * w, x0 + 0.80 * w, y0 + h * 0.58, y0 + h * 0.86, n: 4)
    // 人字黑带（左、右各一）
    for (ax, sgn) in ((x0 + 0.02 * w, 1), (x0 + 0.50 * w, 1)) {
      for k in range(2) {
        let xx = ax + k * 12
        draw.line(P(xx + 20, y0 + 4), P(xx, y0 + h * 0.42), P(xx + 20, y0 + h * 0.40), P(xx + 20, y0 + h * 0.86),
          P(xx, y0 + h * 0.86), P(xx, y0 + 4), close: true, fill: ink, stroke: none)
        draw.line(P(xx + 20, y0 + 4), P(xx + 8, y0 + h * 0.42), P(xx + 20, y0 + h * 0.40),
          P(xx + 20, y0 + h * 0.86), P(xx + 8, y0 + h * 0.86), P(xx + 8, y0 + 4), close: true,
          fill: white, stroke: none)
      }
    }
    draw.rect(P(x0, y0 + h * 0.88), P(x1, y1), fill: ink, stroke: none)
  } else if style == 2 {
    // 多行竖划 + 曲线分隔的人字带
    for r in range(2) {
      strokes(x0 + 0.30 * w, x0 + 0.46 * w, y0 + 0.14 * h + r * 0.6 * h, y0 + 0.30 * h + r * 0.6 * h, n: 5)
      strokes(x0 + 0.68 * w, x0 + 0.84 * w, y0 + 0.14 * h + r * 0.6 * h, y0 + 0.30 * h + r * 0.6 * h, n: 5)
    }
    draw.line(P(x0 + 0.02 * w, y0 + 0.12 * h), P(x0 + 0.22 * w, y0 + 0.12 * h), P(x0 + 0.10 * w, y0 + 0.48 * h),
      P(x0 + 0.26 * w, y0 + 0.48 * h), stroke: (paint: ink, thickness: 3pt))
    draw.line(P(x0 + 0.56 * w, y0 + 0.12 * h), P(x0 + 0.48 * w, y0 + 0.48 * h), P(x0 + 0.64 * w, y0 + 0.48 * h),
      P(x0 + 0.56 * w, y0 + 0.12 * h), stroke: (paint: ink, thickness: 3pt))
    draw.rect(P(x0, y0 + h * 0.80), P(x1, y1), fill: ink, stroke: none)
  } else if style == 3 {
    // 两行竖划 + 弧线分隔 + 粗黑带
    for r in range(2) {
      strokes(x0 + 0.06 * w, x0 + 0.38 * w, y0 + 0.14 * h + r * 0.52 * h, y0 + 0.30 * h + r * 0.52 * h, n: 6)
      strokes(x0 + 0.62 * w, x0 + 0.94 * w, y0 + 0.14 * h + r * 0.52 * h, y0 + 0.30 * h + r * 0.52 * h, n: 6)
    }
    // 曲线带（自左上向下弯）
    draw.line(P(x0 + 0.44 * w, y0 + 2), P(x0 + 0.38 * w, y0 + 0.5 * h), P(x0 + 0.46 * w, y0 + 0.78 * h),
      stroke: (paint: ink, thickness: 2.2pt))
    draw.line(P(x0 + 0.50 * w, y0 + 2), P(x0 + 0.44 * w, y0 + 0.5 * h), P(x0 + 0.52 * w, y0 + 0.78 * h),
      stroke: (paint: ink, thickness: 2.2pt))
    draw.rect(P(x0, y0 + h * 0.84), P(x1, y1), fill: ink, stroke: none)
  } else if style == 4 {
    // 人字黑带 + 两行竖划 + 粗黑底带
    draw.rect(P(x0, y0 + h * 0.46), P(x1, y0 + h * 0.54), fill: ink, stroke: none)
    for r in range(2) {
      strokes(x0 + 0.28 * w, x0 + 0.42 * w, y0 + 0.06 * h + r * 0.5 * h, y0 + 0.24 * h + r * 0.5 * h, n: 5)
      strokes(x0 + 0.68 * w, x0 + 0.82 * w, y0 + 0.06 * h + r * 0.5 * h, y0 + 0.24 * h + r * 0.5 * h, n: 5)
    }
    // 梯形/人字黑带
    for (ax, dir) in ((x0 + 0.02 * w, 1), (x0 + 0.50 * w, -1)) {
      draw.line(P(ax, y0 + 4), P(ax + 0.2 * w, y0 + 4), P(ax + (if dir == 1 { 0.16 } else { 0.04 }) * w, y0 + 0.46 * h),
        P(ax + (if dir == 1 { 0.12 } else { 0.08 }) * w, y0 + 0.46 * h), P(ax + (if dir == 1 { 0.08 } else { 0.12 }) * w, y0 + 0.54 * h),
        P(ax + (if dir == 1 { 0.16 } else { 0.04 }) * w, y0 + 0.54 * h), P(ax, y0 + h * 0.94), P(ax + 0.2 * w, y0 + h * 0.94),
        P(ax + 0.2 * w, y0 + 4), close: true, fill: ink, stroke: none)
    }
    draw.rect(P(x0, y0 + h * 0.90), P(x1, y1), fill: ink, stroke: none)
  } else if style == 5 {
    // 上两行竖划 + 人字带，下黑带
    for r in range(2) {
      strokes(x0 + 0.08 * w, x0 + 0.26 * w, y0 + 0.08 * h + r * 0.46 * h, y0 + 0.26 * h + r * 0.46 * h, n: 4)
      strokes(x0 + 0.38 * w, x0 + 0.60 * w, y0 + 0.08 * h + r * 0.46 * h, y0 + 0.26 * h + r * 0.46 * h, n: 6)
      strokes(x0 + 0.72 * w, x0 + 0.94 * w, y0 + 0.08 * h + r * 0.46 * h, y0 + 0.26 * h + r * 0.46 * h, n: 5)
    }
    draw.line(P(x0, y0 + 4), P(x0 + 0.06 * w, y0 + 0.5 * h), P(x0, y0 + h * 0.9), stroke: (paint: ink, thickness: 3pt))
    draw.line(P(x0 + 0.30 * w, y0 + 4), P(x0 + 0.34 * w, y0 + 0.5 * h), P(x0 + 0.30 * w, y0 + h * 0.9), stroke: (paint: ink, thickness: 3pt))
    draw.line(P(x0 + 0.64 * w, y0 + 4), P(x0 + 0.70 * w, y0 + 0.5 * h), P(x0 + 0.64 * w, y0 + h * 0.9), stroke: (paint: ink, thickness: 3pt))
    draw.rect(P(x0, y0 + h * 0.88), P(x1, y1), fill: ink, stroke: none)
  } else {
    // style 6：大折角人字带 + 两行竖划带 + 底黑带
    for r in range(2) {
      strokes(x0 + 0.24 * w, x0 + 0.42 * w, y0 + 0.08 * h + r * 0.42 * h, y0 + 0.26 * h + r * 0.42 * h, n: 5)
      strokes(x0 + 0.64 * w, x0 + 0.84 * w, y0 + 0.08 * h + r * 0.42 * h, y0 + 0.26 * h + r * 0.42 * h, n: 5)
    }
    // 左侧大黑折带
    draw.line(P(x0 + 0.05 * w, y0 + 4), P(x0 + 0.18 * w, y0 + 4), P(x0 + 0.26 * w, y0 + 0.44 * h),
      P(x0 + 0.20 * w, y0 + 0.44 * h), P(x0 + 0.26 * w, y0 + h * 0.86), P(x0 + 0.12 * w, y0 + h * 0.86),
      P(x0 + 0.06 * w, y0 + 0.44 * h), P(x0 + 0.12 * w, y0 + 0.44 * h), close: true, fill: ink, stroke: none)
    // 右侧折带
    draw.line(P(x0 + 0.50 * w, y0 + 4), P(x0 + 0.62 * w, y0 + 4), P(x0 + 0.56 * w, y0 + 0.44 * h),
      P(x0 + 0.62 * w, y0 + 0.44 * h), P(x0 + 0.52 * w, y0 + h * 0.86), P(x0 + 0.44 * w, y0 + h * 0.86),
      P(x0 + 0.50 * w, y0 + 0.44 * h), P(x0 + 0.44 * w, y0 + 0.44 * h), close: true, fill: ink, stroke: none)
    draw.rect(P(x0, y0 + h * 0.88), P(x1, y1), fill: ink, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左列 1：2439 =================
  photo_beaker(8, 8, 102, 216, bands: 2)
  profile(112, 12, 96, 196, "2439")
  frieze(216, 32, 458, 164, style: 1)

  // ================= 左列 2：2445 =================
  photo_beaker(8, 228, 102, 436, bands: 2)
  profile(112, 232, 96, 198, "2445")
  frieze(216, 250, 460, 384, style: 2)

  // ================= 左列 3：2453 + 2454 =================
  photo_beaker(8, 448, 102, 690, bands: 0)
  profile(112, 452, 96, 202, "2453")
  photo_beaker(268, 448, 382, 660, bands: 0)
  profile(392, 452, 68, 196, "2454")
  // 2454 比例尺为 0–5 cm，位于下方
  draw.line(P(408, 668), P(444, 668), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(408, 664), P(408, 672), stroke: ink); draw.line(P(444, 664), P(444, 672), stroke: ink)
  draw.content(P(406, 680), text(size: 4.8pt)[0], anchor: "center")
  draw.content(P(456, 680), text(size: 4.8pt)[5cm], anchor: "center")
  // 2453 与 2454 之间空白区（原图第三行无纹样展开）

  // ================= 右列 1：2451 =================
  photo_beaker(530, 8, 640, 216, bands: 2)
  profile(654, 12, 90, 196, "2451")
  frieze(762, 30, 1008, 160, style: 3)

  // ================= 右列 2：2455 =================
  photo_beaker(530, 228, 640, 436, bands: 2)
  profile(654, 232, 92, 198, "2455")
  frieze(762, 250, 1008, 388, style: 4)

  // ================= 右列 3：2446 =================
  photo_beaker(530, 448, 640, 688, bands: 3)
  profile(654, 452, 96, 202, "2446")
  frieze(762, 448, 1008, 670, style: 6)

  // 面板下方白色比例尺标示（对应原图 0–5cm 白线）
  for (cx, cy) in ((55, 222), (55, 442), (55, 694), (585, 222), (585, 442), (585, 694)) {
    draw.content(P(cx, cy), text(size: 4.6pt, fill: rgb("#333333"))[0   5cm], anchor: "center")
  }
})
