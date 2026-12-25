// =====================================================================
// 图 2.1 —— 十条 R 原则与循环经济示意图（CeTZ 手工重绘）
// 原图：figures/fig2.1.png（1380×610 px）
// 绿色框为线性物质流（Mining→Processing→Production→Usephase→End-of-life），
// 深灰框为 R 原则（Recycling、Remanufacturing、Reuse、Refuse、Rethink、
// Reduce、Refurbish、Repair、Repurpose、Recover）。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1380
#let H = 610
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, fill: white, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-green = rgb("#139a4f")
#let c-grey = rgb("#3d4d55")
#let c-frame = rgb("#a6bcc4")

// 圆角矩形 + 居中文字
#let box(x0, y0, x1, y1, fill, body, size: 8.4pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: none, radius: 8 * u * 1cm)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, body), anchor: "center")
}

// 直线箭头
#let arrow(x0, y0, x1, y1, color: c-grey, w: 1.6pt, sc: 1.0) = draw.line(
  P(x0, y0), P(x1, y1), stroke: w + color,
  mark: (end: (symbol: ">", fill: color, scale: sc)),
)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 环绕主流程行的圆角边框
  draw.rect(P(4, 152), P(1370, 306), fill: none, stroke: 1.4pt + c-frame, radius: 22 * u * 1cm)

  // ---------------- 连线与箭头 ----------------
  // 绿色主流程箭头
  arrow(241, 223, 305, 223, color: c-green, w: 2pt, sc: 1.5)
  arrow(512, 223, 574, 223, color: c-green, w: 2pt, sc: 1.5)
  arrow(781, 223, 841, 223, color: c-green, w: 2pt, sc: 1.5)
  arrow(1058, 223, 1110, 223, color: c-green, w: 2pt, sc: 1.5)

  // End-of-life 顶部回路线 -> Recycling / Remanufacturing / Reuse
  draw.line(P(1219, 189), P(1219, 8), stroke: 4pt + c-grey)
  draw.line(P(411, 8), P(1219, 8), stroke: 4pt + c-grey)
  arrow(411, 8, 411, 64, color: c-grey, w: 4pt, sc: 1.5)
  arrow(681, 8, 681, 64, color: c-grey, w: 4pt, sc: 1.5)
  arrow(943, 8, 943, 64, color: c-grey, w: 4pt, sc: 1.5)
  // 三个 R 框向下返回主流程
  arrow(411, 138, 411, 185, color: c-grey, w: 4pt, sc: 1.4)
  arrow(681, 138, 681, 185, color: c-grey, w: 4pt, sc: 1.4)
  arrow(943, 138, 943, 185, color: c-grey, w: 4pt, sc: 1.4)

  // Usephase 向下至 Repurpose 及底部 Usephase
  arrow(948, 258, 948, 412, color: c-grey, w: 4pt, sc: 1.4)
  arrow(948, 489, 948, 518, color: c-grey, w: 4pt, sc: 1.4)

  // End-of-life 右侧至 Recover
  draw.line(P(1324, 223), P(1348, 223), stroke: 4pt + c-grey)
  draw.line(P(1348, 223), P(1348, 349), stroke: 4pt + c-grey)
  draw.line(P(1259, 349), P(1348, 349), stroke: 4pt + c-grey)
  arrow(1259, 349, 1259, 411, color: c-grey, w: 4pt, sc: 1.4)

  // 左弯曲箭头：从 Refurbish 上方回流至主流程底部
  draw.arc(P(835, 270), start: 170deg, stop: 350deg, radius: 82 * u * 1cm,
    stroke: 9pt + c-grey, mark: (end: (symbol: ">", fill: c-grey, scale: 1.6)))
  // 右弯曲箭头：从 Repair 上方回流至 Usephase 底部
  draw.arc(P(1035, 270), start: 350deg, stop: 170deg, radius: 82 * u * 1cm,
    stroke: 9pt + c-grey, mark: (end: (symbol: ">", fill: c-grey, scale: 1.6)))

  // ---------------- 方框 ----------------
  // 主流程（绿色）
  box(38, 189, 241, 258, c-green, [采矿])
  box(309, 189, 512, 258, c-green, [加工])
  box(578, 189, 781, 258, c-green, [生产])
  box(845, 189, 1058, 258, c-green, [使用阶段])
  box(1114, 189, 1324, 258, c-green, [寿命终止])

  // 上方三个 R
  box(309, 68, 513, 138, c-grey, [回收])
  box(578, 68, 784, 138, c-grey, [再制造])
  box(846, 68, 1050, 138, c-grey, [再利用])

  // 左下方三个 R
  box(38, 280, 241, 352, c-grey, [拒绝])
  box(252, 280, 462, 352, c-grey, [反思])
  box(469, 280, 662, 352, c-grey, [减量])

  // Refurbish / Repair / Repurpose / Recover
  box(705, 320, 918, 394, c-grey, [翻新])
  box(982, 320, 1193, 394, c-grey, [维修])
  box(842, 416, 1056, 489, c-grey, [再用途])
  box(1150, 415, 1368, 489, c-grey, [能量回收])

  // 底部 Usephase（绿色）
  box(845, 522, 1058, 590, c-green, [使用阶段])

  // ---------------- 小图标（白色线稿） ----------------
  // Production 工厂图标
  draw.line(P(590, 236), P(590, 218), stroke: 1.4pt + white)
  draw.line(P(590, 218), P(606, 218), stroke: 1.4pt + white)
  draw.line(P(606, 218), P(606, 236), stroke: 1.4pt + white)
  draw.line(P(594, 226), P(620, 226), stroke: 1.2pt + white)
  draw.line(P(594, 232), P(620, 232), stroke: 1.2pt + white)

  // Refurbish 立方体图标
  draw.line(P(724, 352), P(738, 344), stroke: 1.2pt + white)
  draw.line(P(738, 344), P(752, 352), stroke: 1.2pt + white)
  draw.line(P(724, 352), P(724, 366), stroke: 1.2pt + white)
  draw.line(P(752, 352), P(752, 366), stroke: 1.2pt + white)
  draw.line(P(724, 366), P(738, 374), stroke: 1.2pt + white)
  draw.line(P(752, 366), P(738, 374), stroke: 1.2pt + white)
  draw.line(P(738, 352), P(738, 360), stroke: 1.2pt + white)

  // Repair 交叉工具图标
  draw.line(P(1004, 346), P(1032, 370), stroke: 1.4pt + white)
  draw.line(P(1032, 346), P(1004, 370), stroke: 1.4pt + white)

  // Repurpose 人头灯泡图标
  draw.circle(P(860, 448), radius: 7 * u * 1cm, stroke: 1.2pt + white, fill: none)
  draw.line(P(857, 461), P(863, 461), stroke: 1.2pt + white)
  draw.line(P(860, 455), P(860, 466), stroke: 1.0pt + white)

  // ---------------- 图例 ----------------
  draw.rect(P(142, 442), P(405, 487), fill: c-green, stroke: none)
  draw.content(P(273, 464), text(size: 8.6pt, weight: "bold")[线性物质流], anchor: "center")
  draw.rect(P(142, 487), P(405, 522), fill: c-grey, stroke: none)
  draw.content(P(273, 504), text(size: 8.6pt, weight: "bold")[R 原则], anchor: "center")
  draw.line(P(142, 538), P(178, 538), stroke: 3pt + c-grey, mark: (end: (symbol: ">", fill: c-grey, scale: 1.3)))
  draw.content(P(196, 538), text(size: 8.6pt, fill: c-grey, weight: "bold")[流动方向], anchor: "west")
})
