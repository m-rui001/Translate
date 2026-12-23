// =====================================================================
// 图 6.1 —— 操作窗口确定 → 混溶性研究 → 分离考虑 → 经济评估 四步流程图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_1.png（1062×118 px）
//
// 结构：四个橙色圆角矩形自左向右排列，框间及两端用开口“>”箭头连接；
// 坐标严格按原图像素（左上原点、y 向下）经 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1062×118，宽 16 cm，保持原图宽高比
#let W = 16
#let u = W / 1062 // 1 原图像素 = u cm
#set page(width: W * 1cm, height: 118 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 样式常量
#let c-orange = rgb("#FDBD29") // 方框填充色（实测 rgb(253,189,41)）
#let c-ink = rgb("#221F20") // 文字与箭头颜色（实测 rgb(34,31,32)）
#let arrow-stroke = stroke(paint: c-ink, thickness: 1.05pt)

// 四个方框的水平范围 x0..x1（实测像素），纵向统一 y = 13..104
#let boxes = (
  (64, 272, ("Operation window", "determination")),
  (311, 519, ("Miscibility", "investigations")),
  (558, 766, ("Separation", "considerations")),
  (806, 1014, ("Economic", "assessment")),
)
#let box-y0 = 13
#let box-y1 = 104
#let arrow-y = 59 // 箭头水平中线 y

// 开口“>”形箭头：自 x0 到 x1，箭头尖端位于 (x1, arrow-y)
#let arrow-h(x0, x1) = {
  draw.line(P(x0, arrow-y), P(x1 - 1, arrow-y), stroke: arrow-stroke)
  // 两翼向后张开（尖端在右，翼向左上/左下）
  draw.line(P(x1, arrow-y), P(x1 - 12, arrow-y - 9), stroke: arrow-stroke)
  draw.line(P(x1, arrow-y), P(x1 - 12, arrow-y + 9), stroke: arrow-stroke)
}

#context canvas({
  // 白色满幅底板，固定画布范围
  draw.rect(P(0, 0), P(1062, 118), fill: white, stroke: none)

  // 入口箭头（左侧外缘 → 第 1 框）
  arrow-h(12, 63)

  // 四个橙色圆角方框及其两行居中文字
  for (x0, x1, lines) in boxes {
    draw.rect(
      P(x0, box-y0),
      P(x1, box-y1),
      radius: 11 * u,
      fill: c-orange,
      stroke: none,
    )
    let cx = (x0 + x1) / 2
    // 两行文字中心分别位于 y = 46 与 y = 70（实测行距约 24 px）
    draw.content(P(cx, 46), anchor: "center", text(fill: c-ink, weight: "bold")[#lines.at(0)])
    draw.content(P(cx, 70), anchor: "center", text(fill: c-ink, weight: "bold")[#lines.at(1)])
  }

  // 框间箭头（第 i 框右缘 → 第 i+1 框左缘）
  arrow-h(272, 310)
  arrow-h(519, 557)
  arrow-h(766, 805)

  // 出口箭头（第 4 框右缘 → 右侧外缘）
  arrow-h(1014, 1050)
})
