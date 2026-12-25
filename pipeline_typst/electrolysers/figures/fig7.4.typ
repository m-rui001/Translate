// 图 7.4：带平行流道的集流体（3D）及单流道—扩散层—催化层局部放大
// 上图：集流体（current collector）内平行浅蓝流道，j 为电流、i 为通道电流、u 为流速；
// 中图：流道内浓度分布 c_w(z)；下图：扩散层 c(x) 与催化层/多孔电极。原图 959 × 979 px
#set page(width: 12.5cm, height: 12.5 * 979 / 959 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 959
#let H = 979
#let CW = 12.5
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-blue = rgb("#bcd6ed")

#let _arrow(a, b, thickness: 2.6pt, scale: 1.4) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：坐标三向轴 =================
  _arrow(P(40, 205), P(40, 145), thickness: 2.4pt, scale: 1.2)
  _arrow(P(40, 205), P(98, 176), thickness: 2.4pt, scale: 1.2)
  _arrow(P(40, 205), P(88, 215), thickness: 2.4pt, scale: 1.2)
  draw.content(P(35, 135), text(size: 18pt, style: "italic")[x], anchor: "center")
  draw.content(P(112, 172), text(size: 18pt, style: "italic")[y], anchor: "center")

  // ================= 上部：3D 集流体 =================
  // 顶面
  draw.line(P(135, 100), P(892, 76), P(905, 98), P(150, 122), close: true,
    fill: white, stroke: 2.0pt + c-ink)
  // 正面
  draw.rect(P(148, 122), P(905, 198), fill: white, stroke: 2.0pt + c-ink)
  // 右侧面
  draw.line(P(905, 98), P(905, 172), P(892, 178), P(892, 104), close: true,
    fill: white, stroke: 2.0pt + c-ink)
  draw.line(P(892, 178), P(148, 198), stroke: 2.0pt + c-ink)
  draw.line(P(148, 198), P(905, 172), stroke: 2.0pt + c-ink)

  // 6 条平行流道（浅蓝方块，带 3D 顶面/侧面）
  for k in range(0, 6) {
    let x0 = 170 + k * 112
    draw.line(P(x0, 128), P(x0 + 58, 128), P(x0 + 58, 190), P(x0, 190), close: true,
      fill: c-blue, stroke: 1.4pt + rgb("#6ea6ce"))
    draw.line(P(x0, 128), P(x0 + 10, 120), P(x0 + 68, 120), P(x0 + 58, 128), close: true,
      fill: rgb("#d6e5f4"), stroke: 1.2pt + rgb("#6ea6ce"))
    draw.line(P(x0 + 58, 128), P(x0 + 68, 120), P(x0 + 68, 182), P(x0 + 58, 190), close: true,
      fill: rgb("#a8c6e0"), stroke: 1.2pt + rgb("#6ea6ce"))
  }

  // j 与 i 箭头
  _arrow(P(585, 100), P(585, 55), thickness: 2.8pt, scale: 1.4)
  draw.content(P(558, 38), text(size: 19pt, style: "italic")[j], anchor: "center")
  _arrow(P(495, 195), P(495, 235), thickness: 2.6pt, scale: 1.4)
  draw.content(P(480, 250), text(size: 19pt, style: "italic")[i], anchor: "center")
  draw.content(P(742, 46), text(size: 19pt)[集流体], anchor: "center")

  // u 斜箭头（沿流道方向）
  _arrow(P(570, 268), P(700, 172), thickness: 2.8pt, scale: 1.4)
  draw.content(P(558, 250), text(size: 19pt, style: "italic")[u], anchor: "center")

  // 放大虚线
  let dash = (paint: c-ink, thickness: 2.2pt, dash: (10pt, 8pt))
  draw.line(P(748, 158), P(285, 400), stroke: dash)
  draw.line(P(848, 160), P(865, 400), stroke: dash)

  // ================= 中部：流道放大 =================
  // 流道浅蓝区域与底部薄层
  draw.rect(P(285, 400), P(865, 528), fill: c-blue, stroke: none)
  draw.rect(P(285, 528), P(865, 552), fill: white, stroke: 2.0pt + c-ink)
  draw.line(P(285, 400), P(865, 400), stroke: 2.0pt + c-ink)
  draw.line(P(285, 528), P(865, 528), stroke: 2.0pt + c-ink)
  draw.line(P(285, 400), P(285, 552), stroke: 2.0pt + c-ink)
  draw.line(P(865, 400), P(865, 552), stroke: 2.0pt + c-ink)
  // 浓度分布 c_w(z)（自左上向右下衰减）
  draw.bezier(P(295, 405), P(842, 518), P(480, 420), P(680, 475), stroke: 3.0pt + c-ink)
  draw.content(P(742, 440), text(size: 19pt)[流道], anchor: "center")
  draw.content(P(445, 498), text(size: 17pt)[$c_"w"(z)$], anchor: "center")
  // u 箭头
  _arrow(P(296, 468), P(345, 468), thickness: 2.8pt, scale: 1.4)
  draw.content(P(378, 462), text(size: 17pt, style: "italic")[u], anchor: "center")
  // 小坐标轴 x / z
  _arrow(P(288, 592), P(288, 540), thickness: 2.4pt, scale: 1.2)
  _arrow(P(288, 592), P(338, 592), thickness: 2.4pt, scale: 1.2)
  draw.content(P(268, 528), text(size: 18pt, style: "italic")[x], anchor: "center")
  draw.content(P(352, 600), text(size: 18pt, style: "italic")[z], anchor: "center")
  // 局部小虚线框与向下箭头
  draw.line(..(P(472, 518), P(498, 518), P(498, 558), P(472, 558)), close: true,
    stroke: (paint: c-ink, thickness: 2.0pt, dash: (6pt, 4pt)))
  _arrow(P(485, 562), P(485, 612), thickness: 2.8pt, scale: 1.4)

  // ================= 下部：扩散层 + 催化层 =================
  // 顶部薄蓝条（流道底面）
  draw.rect(P(390, 605), P(500, 616), fill: c-blue, stroke: none)
  // 扩散层柱体
  draw.rect(P(400, 616), P(492, 925), fill: white, stroke: 2.2pt + c-ink)
  // c(x) 分布曲线：上端高、向下衰减并在催化层处折转
  draw.bezier(P(475, 622), P(405, 912), P(468, 720), P(452, 835), stroke: 3.0pt + c-ink)
  draw.bezier(P(452, 835), P(428, 838), P(445, 855), P(438, 880), stroke: 3.0pt + c-ink)
  draw.bezier(P(438, 880), P(410, 900), P(425, 895), P(412, 912), stroke: 3.0pt + c-ink)
  // 催化层分界虚线
  draw.line(P(400, 795), P(452, 795),
    stroke: (paint: c-ink, thickness: 2.0pt, dash: (8pt, 6pt)))
  draw.content(P(438, 660), text(size: 17pt)[$c(x)$], anchor: "center")
  // 左侧 x 轴箭头
  _arrow(P(345, 895), P(345, 820), thickness: 2.6pt, scale: 1.3)
  draw.content(P(328, 880), text(size: 18pt, style: "italic")[x], anchor: "center")
  // 说明文字
  draw.content(P(705, 690), text(size: 19pt)[扩散层], anchor: "center")
  draw.content(P(690, 842), text(size: 19pt)[催化剂层], anchor: "center")
  draw.content(P(690, 882), text(size: 19pt)[多孔电极], anchor: "center")
})
