// =====================================================================
// 图 4.114 —— 不同表面活性剂体系的时空收率与比活性（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_114.png（1143×540 px）
//
// 两个并排柱状图：
//   (a) Space Time Yield [kg·m^-3·h^-1]：三种体系（50C18n- / 50C18n+ / 100C18n+）
//       的时空收率（斜线填充柱：蓝、橙、绿）；
//   (b) Conversion Rate per Active Area [nm^-2·h^-1]：同样三种体系的比活性。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1143
#let H = 540
#let u = 20 / W // 画布宽 20 cm
#set page(width: 20cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板（取自原图） -------------------------
#let c-ink    = rgb("#221F20") // 坐标框、文字
#let c-blue   = rgb("#0EAEE5") // 第一根柱（蓝）
#let c-orange = rgb("#F5A623") // 第二根柱（橙黄）
#let c-green  = rgb("#89C763") // 第三根柱（绿）

// ------------------------- 坐标框几何 -------------------------
// 两幅图共用同一上下边界：y 107（顶）~ 401.5（底）
#let ytop = 107
#let ybot = 401.5
// (a) 左图：x 96.5..462；y 0→401，每 0.5 一档、66 px（即 132 px/单位）
#let ax0 = 96.5
#let ax1 = 462
#let ay(v) = 401 - v * 132
// (b) 右图：x 631..995.5；y 0→401，每 10 一档、53.2 px（即 5.32 px/单位）
#let bx0 = 631
#let bx1 = 995.5
#let by(v) = 401 - v * 5.32

#let st-frame = stroke(paint: c-ink, thickness: 1.3pt, join: "miter")
#let st-tick  = stroke(paint: c-ink, thickness: 1.2pt)

// ------------------------- 斜线填充柱 -------------------------
// 在矩形 (x0,y0)-(x1,y1) 内画 45° 斜线（左下→右上），间距 step px
#let hatched-bar(x0, x1, ybar, col) = {
  let hgt = ybot - ybar
  let step = 7
  // 斜线起点沿底边从 x0-hgt 扫到 x1
  let bx = x0 - hgt
  while bx <= x1 {
    // 斜线方程：x = bx + (ybot - y)，裁剪到矩形内
    let ya = calc.max(ybar, ybot - (x1 - bx))
    let yb = calc.min(ybot, ybot - (x0 - bx))
    if yb > ya + 0.5 {
      draw.line(
        P(bx + (ybot - ya), ya), P(bx + (ybot - yb), yb),
        stroke: stroke(paint: col, thickness: 0.9pt),
      )
    }
    bx += step
  }
  // 柱的外框（同色，较粗）
  draw.rect(P(x0, ybar), P(x1, ybot),
    stroke: stroke(paint: col, thickness: 1.4pt))
}

// 轴刻度（向内的短线）
#let ticks(x0, x1, y, len) = {
  draw.line(P(x0, y), P(x0, y - len), stroke: st-tick)
  draw.line(P(x1, y), P(x1, y - len), stroke: st-tick)
}

// =====================================================================
#canvas({
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================================================================
  // (a) 左图：时空收率
  // ================================================================
  // 三根柱：蓝（50C18n-，0.5 wt%）、橙（50C18n+，0.5 wt%）、绿（100C18n+，1.0 wt%）
  // 柱宽 47 px，柱顶 y 分别 365 / 165 / 181
  hatched-bar(145, 192, 365, c-blue)
  hatched-bar(267, 314, 165, c-orange)
  hatched-bar(389, 436, 181, c-green)

  // 左上角圆框面板编号 (a)
  draw.circle(P(36, 31), radius: 18 * u, stroke: stroke(paint: c-ink, thickness: 2pt))
  draw.content(P(36, 31), text(size: 16pt, weight: "bold", style: "italic", fill: c-ink)[a],
    anchor: "center")

  // 坐标框
  draw.rect(P(ax0, ytop), P(ax1, ybot), stroke: st-frame)
  // y 轴刻度（0.0 ~ 2.0，每 0.5 一档，左右两侧向内）
  for v in (0.0, 0.5, 1.0, 1.5, 2.0) {
    let py = ay(v)
    ticks(ax0, ax1, py, 12)
  }
  // y 轴刻度数字
  let alabs = ("0.0", "0.5", "1.0", "1.5", "2.0")
  for (i, lab) in alabs.enumerate() {
    draw.content(P(91, ay(i * 0.5)), text(size: 12pt, fill: c-ink)[#lab], anchor: "east")
  }
  // y 轴标题（逆时针旋转 90°）
  draw.content(P(35, 252), angle: 90deg,
    text(size: 12pt, fill: c-ink)[
      Space Time Yield [kg·m#super[−3]·h#super[−1]]
    ])

  // 图内右上角注释：N:iso = 99:1
  draw.content(P(389, 123), text(size: 14pt, fill: c-ink)[N:iso = 99:1], anchor: "center")

  // 倾斜的柱标签（-45°，两行：表面活性剂 / 质量分数）
  draw.content(P(168, 462), angle: -45deg,
    text(size: 11pt, fill: c-ink)[50C18n- \ 0.5 wt%], anchor: "center")
  draw.content(P(290, 462), angle: -45deg,
    text(size: 11pt, fill: c-ink)[50C18n+ \ 0.5 wt%], anchor: "center")
  draw.content(P(412, 462), angle: -45deg,
    text(size: 11pt, fill: c-ink)[100C18n+ \ 1.0 wt%], anchor: "center")

  // ================================================================
  // (b) 右图：单位活性面积的转化速率
  // ================================================================
  hatched-bar(680, 727, 154, c-blue)
  hatched-bar(802, 849, 157, c-orange)
  hatched-bar(923, 970, 171, c-green)

  // 左上角圆框面板编号 (b)
  draw.circle(P(543, 31), radius: 18 * u, stroke: stroke(paint: c-ink, thickness: 2pt))
  draw.content(P(543, 31), text(size: 16pt, weight: "bold", style: "italic", fill: c-ink)[b],
    anchor: "center")

  // 坐标框
  draw.rect(P(bx0, ytop), P(bx1, ybot), stroke: st-frame)
  // y 轴刻度（0 ~ 50，每 10 一档，左右两侧向内）
  for v in range(0, 51, step: 10) {
    let py = by(v)
    ticks(bx0, bx1, py, 12)
  }
  // y 轴刻度数字
  for v in range(0, 51, step: 10) {
    draw.content(P(623, by(v)), text(size: 12pt, fill: c-ink)[#v], anchor: "east")
  }
  // y 轴标题（逆时针旋转 90°）
  draw.content(P(568, 252), angle: 90deg,
    text(size: 12pt, fill: c-ink)[
      Conversion Rate per Active Area \
      [nm#super[−2]·h#super[−1]]
    ])

  // 倾斜的柱标签
  draw.content(P(703, 462), angle: -45deg,
    text(size: 11pt, fill: c-ink)[50C18n- \ 0.5 wt%], anchor: "center")
  draw.content(P(825, 462), angle: -45deg,
    text(size: 11pt, fill: c-ink)[50C18n+ \ 0.5 wt%], anchor: "center")
  draw.content(P(946, 462), angle: -45deg,
    text(size: 11pt, fill: c-ink)[100C18n+ \ 1.0 wt%], anchor: "center")
})
