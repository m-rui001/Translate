// ─────────────────────────────────────────────────────────────────────────────
// 图 21.1  具环境污染物宿主—大型寄生虫模型概念图
//   黑色方框＝宿主（Host）；蓝色方框＝寄生虫（Parasite）；红色方框＝污染物（Pollutant）。
//   蓝色折线箭头：环境污染物被宿主摄入并进入寄生虫的可利用路径；
//   红色虚线（带红色实心三角箭头）：污染物在宿主体内与消化道/胆汁中寄生虫之间的吸收与分配关系。
//   全部几何（方框、折线、虚线、箭头、文字位置）按原图像素坐标 1:1 测绘。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 7.53cm, margin: 0pt)
#set text(font: "Arial", size: 16pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 810
#let H = 469
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

#let cBlue = rgb("#3e46a6")   // 环境/寄生虫路径（蓝）
#let cRed = rgb("#e4504c")    // 污染物（红）

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -7.53cm), fill: white, stroke: none)

  // ── 蓝色折线：自寄生虫方框右缘（601,114）→ 右缘外 → 顶部 → 左侧 → 进入宿主指向寄生虫 ──
  draw.line(
    P(601, 114), P(804, 114), P(804, 5), P(5, 5), P(5, 183), P(243, 183),
    stroke: (paint: cBlue, thickness: 1.9pt, join: "round", cap: "butt"),
  )
  // 蓝色空心三角箭头（指向寄生虫：尖端 275,183；底边 x=243）
  draw.line(P(275, 183), P(243, 166), P(243, 200), close: true, fill: white, stroke: (paint: cBlue, thickness: 1.9pt, join: "round"))

  // ── 三个方框（白底粗边）──
  draw.rect(P(96, 45), P(717, 315), fill: white, stroke: (paint: black, thickness: 2.0pt))        // Host
  draw.rect(P(288, 66), P(601, 184), fill: white, stroke: (paint: cBlue, thickness: 2.0pt))      // Parasite
  draw.rect(P(231, 373), P(576, 464), fill: white, stroke: (paint: cRed, thickness: 2.0pt))      // Pollutant

  // 进入宿主方框内的蓝线段与箭头（覆盖在宿主白底之上，与原图一致）
  draw.line(P(96, 183), P(243, 183), stroke: (paint: cBlue, thickness: 1.9pt, cap: "butt"))
  draw.line(P(275, 183), P(243, 166), P(243, 200), close: true, fill: white, stroke: (paint: cBlue, thickness: 1.9pt, join: "round"))

  // ── 红色虚线：寄生虫—污染物 与 宿主—污染物 的吸收/分配关系 ──
  let dash = (array: (6pt, 4.6pt), phase: 0pt)
  // 槽内：从寄生虫方框左缘（288,160）斜向右上到右缘（601,97.5）
  draw.line(P(288, 160), P(601, 97.5), stroke: (paint: cRed, thickness: 1.9pt, dash: dash))
  // 宿主内：从宿主右缘（717,190）斜向左下到左缘（96,284）
  draw.line(P(717, 190), P(96, 284), stroke: (paint: cRed, thickness: 1.9pt, dash: dash))
  draw.line(P(96, 284), P(74, 273), stroke: (paint: cRed, thickness: 1.9pt))

  // ── 红色实心三角箭头 ──
  // 1) 寄生虫上方斜线处，指向上方（尖端 355,147；底边 y=172）
  draw.line(P(355, 147), P(344, 172), P(366, 172), close: true, fill: cRed, stroke: none)
  // 2) 宿主左侧，指向右方（尖端 76,273；底边 x=58）
  draw.line(P(76, 273), P(58, 262), P(58, 284), close: true, fill: cRed, stroke: none)

  // ── 文字 ──
  draw.content(P(189, 138), text(size: 15.5pt, weight: "bold", fill: black, [宿主]), anchor: "center")
  draw.content(P(394, 88), text(size: 15.5pt, weight: "bold", fill: black, [寄生虫]), anchor: "center")
  draw.content(P(404, 419), text(size: 15.5pt, weight: "bold", fill: cRed, [污染物]), anchor: "center")
})
