// =====================================================================
// 图 4.55 —— 不同转速下 Sauter 平均粒径随混合时间的变化，
//            右侧附乳液显微照片（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_55.png（1062×541 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点，y 向下），由 P(x, y) 换算到画布；
//   * 左侧为散点图：x 轴 0~3.0 s（xpx = 125.5 + 162·t），
//     y 轴 0~120 µm（ypx = 455.5 − 3.625·D）；两条竖直虚线标出特征时刻
//     （t ≈ 0.91 s 与 t ≈ 1.80 s）；
//   * 右侧显微照片用确定性伪随机颗粒纹理重绘（灰阶斑点 + 右下角标尺 +
//     左下角蓝色插图）；插图内为橙色液滴圆。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1062 : 541，宽 20 cm
#let u = 20 / 1062
#set page(width: 20cm, height: 541 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#221F20")
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, fill: c-ink, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-orange = rgb("#FDBA2B") // 185 rpm（橙色菱形）
#let c-blue = rgb("#0EAEE5") // 200 rpm（蓝色三角形）
#let c-green = rgb("#8CC63F") // 250 rpm（绿色圆点）
#let c-grid = rgb("#DCDCDC") // 水平网格线
#let c-photo = rgb("#9A9E9C") // 显微照片底色
#let c-inset = rgb("#2A7FBE") // 插图蓝底
#let c-drop = rgb("#FBBE3B") // 插图液滴橙色
#let c-drop-edge = rgb("#D99A16") // 插图液滴描边

// 坐标框几何常量（原图像素）
#let x-l = 125.5
#let x-r = 611.5
#let y-t = 20.5
#let y-b = 455.5

// 数据坐标 → 原图像素坐标
#let X(t) = x-l + (x-r - x-l) / 3 * t
#let Y(d) = y-b - (y-b - y-t) / 120 * d

// 描边样式
#let frame-stroke = stroke(paint: c-ink, thickness: 1.1pt, join: "round", cap: "round")

// ---------------------------------------------------------------------
// 数据点符号
// ---------------------------------------------------------------------
// 橙色菱形（半对角线 6.5 px）
#let diamond(x, y, r: 6.5) = draw.line(
  P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y),
  close: true, fill: c-orange, stroke: none,
)
// 蓝色正三角形（高 13 px，半宽 6.5 px）
#let tri(x, y, w: 6.5, h: 13) = draw.line(
  P(x, y - h * 0.62), P(x + w, y + h * 0.38), P(x - w, y + h * 0.38),
  close: true, fill: c-blue, stroke: none,
)
// 绿色圆点（半径 6.5 px）
#let dot(x, y, r: 6.5) = draw.circle(P(x, y), radius: r * u, fill: c-green, stroke: none)

// 确定性伪随机数：归一化到 [0, 1)，用于照片纹理的颗粒分布
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas({
  // 白色底板：固定整幅图的画布边界
  draw.rect(P(0, 0), P(1062, 541), fill: white, stroke: none)

  // ===================================================================
  // 1) 水平网格线（20, 40, 60, 80, 100 µm）
  // ===================================================================
  for d in (20, 40, 60, 80, 100) {
    draw.line(P(x-l, Y(d)), P(x-r, Y(d)), stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }

  // ===================================================================
  // 2) 坐标框与刻度
  // ===================================================================
  draw.rect(P(x-l, y-t), P(x-r, y-b), stroke: frame-stroke)
  // x 轴：每 0.1 s 一个次刻度，每 0.5 s 一个主刻度（仅底边）
  for k in range(0, 31) {
    let xx = X(k * 0.1)
    let len = if calc.rem(k, 5) == 0 { 10 } else { 5 }
    draw.line(P(xx, y-b), P(xx, y-b - len), stroke: frame-stroke)
  }
  // y 轴：每 4 µm 一个次刻度，每 20 µm 一个主刻度（仅左边）
  for k in range(0, 31) {
    let yy = Y(k * 4)
    let len = if calc.rem(k, 5) == 0 { 10 } else { 5 }
    draw.line(P(x-l, yy), P(x-l + len, yy), stroke: frame-stroke)
  }

  // 两条竖直虚线（特征时刻）
  let vdash = stroke(paint: c-ink, thickness: 1.15pt, dash: (7pt, 5pt))
  draw.line(P(272.5, y-t), P(272.5, y-b), stroke: vdash)
  draw.line(P(417.5, y-t), P(417.5, y-b), stroke: vdash)

  // ===================================================================
  // 3) 数据点
  // ===================================================================
  // 185 rpm：橙色菱形
  for (x, y) in (
    (136.2, 96.8), (140, 310.5), (145.2, 301.2), (150.5, 278),
    (155.8, 336.8), (165, 309.5), (174.2, 292.2), (223, 297.4), (272.5, 329.5),
  ) { diamond(x, y) }
  // 200 rpm：蓝色三角形
  for (x, y) in (
    (272.5, 322.5), (276, 311.5), (281.5, 290.5), (287, 323), (290, 318),
    (301, 331.5), (310, 345.5), (321, 352.5), (369, 326.5), (418, 341.5),
  ) { tri(x, y) }
  // 250 rpm：绿色圆点
  for (x, y) in (
    (418, 389), (426.5, 400.5), (431, 399), (436, 401), (445, 393),
    (465, 395), (513, 397), (562, 391),
  ) { dot(x, y) }

  // ===================================================================
  // 4) 刻度数字与坐标轴标题
  // ===================================================================
  // x 轴数字（保留原图写法：0、500、1.000 …）
  let xlabels = ("0", "500", "1.000", "1.500", "2.000", "2.500", "3.000")
  for (i, lab) in xlabels.enumerate() {
    draw.content(P(X(i * 0.5), 473), [#text(size: 11pt, lab)])
  }
  draw.content(P(371, 514), [#text(size: 13pt)[Time t [s]]])

  // y 轴数字（右对齐）
  for k in range(0, 7) {
    let d = k * 20
    draw.content(P(104, Y(d)), anchor: "east", [#text(size: 11pt, str(d))])
  }
  // y 轴标题：Sauter mean diameter d3,2 [µm]（逆时针旋转 90°）
  draw.content(
    P(28, 240),
    rotate(-90deg, reflow: true)[
      #text(size: 13pt)[Sauter mean diameter#emph[d]#sub[3,2] [µm]]
    ],
  )

  // ===================================================================
  // 5) 图例（圆角矩形）
  // ===================================================================
  draw.rect(P(430, 32), P(599, 128), radius: 10 * u, fill: white, stroke: frame-stroke)
  diamond(458.5, 53)
  draw.content(P(480, 53), anchor: "west", [#text(size: 11.5pt)[185 rpm]])
  tri(458.8, 82.3)
  draw.content(P(480, 82), anchor: "west", [#text(size: 11.5pt)[200 rpm]])
  dot(458.6, 107.7)
  draw.content(P(480, 108), anchor: "west", [#text(size: 11.5pt)[250 rpm]])

  // ===================================================================
  // 6) 显微照片（右侧）：底色 + 颗粒纹理
  // ===================================================================
  let px0 = 632
  let px1 = 1049
  let py0 = 89
  let py1 = 403
  draw.rect(P(px0, py0), P(px1, py1), fill: c-photo, stroke: none)

  // 6a) 暗色颗粒：右侧、顶部更密
  for i in range(0, 1600) {
    let rx = rnd(i, 1)
    let ry = rnd(i, 2)
    let rc = rnd(i, 3)
    let rr = rnd(i, 4)
    // 抽样位置限制在照片内部
    let x = px0 + 2 + rx * (px1 - px0 - 4)
    let y = py0 + 2 + ry * (py1 - py0 - 4)
    // 暗度：右侧与上方偏暗，中下部偏亮；由位置与随机量共同决定
    let nx = (x - px0) / (px1 - px0)
    let ny = (y - py0) / (py1 - py0)
    let lum = 30 + 80 * rr + 55 * (1 - nx) * (1 - ny * 0.4)
    let rad = 0.7 + rc * 1.9
    draw.circle(P(x, y), radius: rad * u, fill: rgb(int(lum), int(lum), int(lum + 2)), stroke: none)
  }
  // 6b) 亮色颗粒：左下方更密（对应原图中间偏左的亮斑）
  for i in range(1600, 2600) {
    let rx = rnd(i, 5)
    let ry = rnd(i, 6)
    let rc = rnd(i, 7)
    let rr = rnd(i, 8)
    let x = px0 + 2 + rx * (px1 - px0 - 4)
    let y = py0 + 2 + ry * (py1 - py0 - 4)
    let nx = (x - px0) / (px1 - px0)
    let ny = (y - py0) / (py1 - py0)
    // 亮斑权重：左侧中下部最大
    let w = (1 - nx) * (0.35 + 0.65 * calc.sin(180deg * ny))
    if rr < 0.25 + 0.6 * w {
      let lum = 175 + 60 * rc
      let rad = 0.9 + rnd(i, 9) * 2.0
      draw.circle(P(x, y), radius: rad * u, fill: rgb(int(lum), int(lum), int(lum - 3)), stroke: none)
    }
  }

  // 6c) 左下角蓝色插图（含 5 个橙色液滴）与左侧青色窄边
  draw.rect(P(629.5, 322), P(631.8, 392), fill: rgb("#2BB7E0"), stroke: none)
  draw.rect(P(632, 317), P(718, 398), fill: c-inset, stroke: stroke(paint: rgb("#1D5C93"), thickness: 0.9pt))
  for (cx, cy, cr) in (
    (647, 326.5, 7),
    (686, 334, 15.5),
    (660.5, 358, 8.5),
    (694, 374, 15.5),
    (651, 385, 7.5),
  ) {
    draw.circle(P(cx, cy), radius: cr * u, fill: c-drop, stroke: stroke(paint: c-drop-edge, thickness: 0.8pt))
  }

  // 6d) 右下角标尺框与比例尺
  draw.rect(P(960, 378), P(1045, 398), fill: white, stroke: stroke(paint: rgb("#888888"), thickness: 0.4pt))
  draw.content(P(1002, 386), [#text(size: 9pt, fill: rgb("#333333"))[50 µm]])
  draw.line(P(963, 394.5), P(1042, 394.5), stroke: stroke(paint: rgb("#333333"), thickness: 1pt))
})
