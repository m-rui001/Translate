// =====================================================================
// 图 5.60 —— 某溶剂-反应-分离-精馏工艺的流程图（CeTZ 手绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_60.png（1061×653 px）
//
// 物流走向（自左向右、自上而下）：
//   C10 与顶部回流线经分配器进入“可选反应器级联”的 R1；
//   R3 出口一路向上回流到分配器、一路向下与反应器底部汇合；
//   订阅物流与 DMF + P1 循环（经梯形混合器）汇入立式合并器，
//   合并后一路进反应器，一路进反应器级联；
//   反应器出料经 HX 换热后进入倾析器；倾析器顶部物流进入“栏”（塔），
//   塔顶经倒三角混合器外送 P2，塔底外送 NC13；
//   倾析器底部与 DMF/P1 管线经三角混合器汇合外送 P1。
// 所有坐标均沿用原图像素值（左上原点、y 向下），经 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1061 : 653，宽 24 cm
#let u = 24 / 1061
#set page(width: 24cm, height: 653 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#221F20") // 全部线条与文字
#let c-gray = rgb("#BBBDC0") // 反应器级联的灰色底

// 线型：流程线 / 设备轮廓
#let line-st = stroke(paint: c-ink, thickness: 1.9pt, join: "round")
#let box-st  = stroke(paint: c-ink, thickness: 1.9pt)
#let gray-st = stroke(paint: c-ink, thickness: 1.8pt, dash: (5pt, 3pt))
#let axis-dots = stroke(paint: c-ink, thickness: 1.9pt, cap: "round", dash: (0.2pt, 4.2pt))

// 文字样式
#let txt(body, size: 14pt) = text(size: size, fill: c-ink, body)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 折线（物流管线）
#let path(xs, ys, st: line-st) = {
  draw.line(..xs.enumerate().map(((i, x)) => P(x, ys.at(i))), stroke: st)
}

// 开放式箭头（V 形，尖端位于 tip，方向 dir）
#let head(tip-x, tip-y, dir-x, dir-y, len: 15, half: 8) = {
  let nx = -dir-y
  let ny = dir-x
  let bx = tip-x - dir-x * len
  let by = tip-y - dir-y * len
  draw.line(
    P(bx + nx * half, by + ny * half),
    P(tip-x, tip-y),
    P(bx - nx * half, by - ny * half),
    stroke: line-st,
  )
}

// 带箭头的直线段（终点带箭头）
#let arrow(x0, y0, x1, y1) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  draw.line(P(x0, y0), P(x1 - dx / L * 6, y1 - dy / L * 6), stroke: line-st)
  head(x1, y1, dx / L, dy / L)
}

// 右侧标签（箭头形五边形，尖端指向右）：x0 左边、x1 右角、yt/yb 上下、tip 尖端
#let tag-right(x0, x1, yt, yb, body) = {
  let cy = (yt + yb) / 2
  draw.line(
    P(x0, yt), P(x1, yt), P(x1 + 18, cy), P(x1, yb), P(x0, yb),
    close: true,
    fill: white,
    stroke: box-st,
  )
  draw.content(P((x0 + x1) / 2, cy), txt(body, size: 15pt), anchor: "center")
}

// 左侧标签（带左侧凹口的箭头形，尖端指向右）
#let tag-left(x0, x1, yt, yb, body) = {
  let cy = (yt + yb) / 2
  draw.line(
    P(x0, yt), P(x1, yt), P(x1 + 7, cy), P(x1, yb), P(x0, yb), P(x0 + 12, cy),
    close: true,
    fill: white,
    stroke: box-st,
  )
  draw.content(P((x0 + x1) / 2 + 2, cy), txt(body, size: 15pt), anchor: "center")
}

// 圆角设备框（白底黑边）
#let rbox(x0, y0, x1, y1, radius: 8) = draw.rect(
  P(x0, y0),
  P(x1, y1),
  radius: radius * u,
  fill: white,
  stroke: box-st,
)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图范围 (0,0)~(1061,653)
  draw.rect(P(0, 0), P(1061, 653), fill: white, stroke: none)

  // ---------------- 设备轮廓 ----------------
  // 反应器级联（灰色底、虚线圆角框）+ 三个反应器 R1~R3
  draw.rect(P(309, 49), P(576, 198), radius: 12 * u, fill: c-gray, stroke: gray-st)
  rbox(328, 98, 368, 177, radius: 6)
  rbox(421, 98, 462, 177, radius: 6)
  rbox(515, 98, 556, 177, radius: 6)
  // R1/R2/R3 编号
  draw.content(P(348, 139), txt(size: 14pt)[R1], anchor: "center")
  draw.content(P(441, 139), txt(size: 14pt)[R2], anchor: "center")
  draw.content(P(535, 139), txt(size: 14pt)[R3], anchor: "center")
  // 反应器、HX、倾析器
  rbox(387, 239, 497, 401, radius: 8)
  rbox(510, 469, 617, 529, radius: 8)
  draw.rect(P(679, 451), P(787, 549), fill: white, stroke: box-st)
  // 精馏塔“栏”
  rbox(833, 190, 913, 428, radius: 8)

  // ---------------- 特殊设备符号 ----------------
  // 分配器：上宽下窄的梯形（(131,129)~(210,129)~(191,167)~(150,167)）
  draw.line(
    P(131, 129), P(210, 129), P(191, 167), P(150, 167),
    close: true, fill: white, stroke: box-st,
  )
  // 立式合并器：左侧略斜、右侧带尖的窄五边形
  draw.line(
    P(207, 240), P(242, 240), P(245, 320), P(242, 400), P(204, 400),
    close: true, fill: white, stroke: box-st,
  )
  // 梯形混合器（DMF 与 P1 循环汇合）：上窄下宽
  draw.line(
    P(152, 488), P(191, 488), P(211, 529), P(130, 529),
    close: true, fill: white, stroke: box-st,
  )
  // 顶部倒三角混合器（左来流 + 塔顶来流 → P2）
  draw.line(
    P(852, 94), P(892, 94), P(872, 141),
    close: true, fill: white, stroke: box-st,
  )
  // 底部正三角混合器（倾析器底流 + P1 干线 → P1）
  draw.line(
    P(733, 596), P(752, 638), P(714, 638),
    close: true, fill: white, stroke: box-st,
  )

  // ---------------- 物流管线 ----------------
  // C10 进分配器（水平至 x=141 后向下折入分配器顶部）
  path((80, 141), (67, 67))
  draw.line(P(141, 67), P(141, 123), stroke: line-st)
  head(141, 129, 0, 1)
  // 顶部回流线 → 分配器
  path((204, 690), (33, 33))
  draw.line(P(204, 33), P(204, 123), stroke: line-st)
  head(204, 129, 0, 1)
  // 分配器出口 → 合并器顶部入口
  path((171, 171), (167, 260))
  arrow(171, 260, 204, 260)
  // 订阅 → 合并器中部入口
  arrow(80, 320, 207, 320)
  // 梯形混合器出口 → 合并器下部入口
  path((171, 171), (488, 367))
  arrow(171, 367, 204, 367)
  // DMF → 梯形混合器左入口
  path((80, 138), (620, 620))
  draw.line(P(138, 620), P(138, 534), stroke: line-st)
  head(138, 529, 0, -1)
  // P1 干线 → 梯形混合器右入口
  draw.line(P(200, 620), P(200, 534), stroke: line-st)
  head(200, 529, 0, -1)
  // 合并器出口 → 反应器
  arrow(245, 320, 387, 320)
  // 合并器出口支路 → 级联 R1
  path((272, 272), (320, 140))
  arrow(272, 140, 328, 140)
  // 级联内部 R1→R2、R2→R3
  arrow(368, 140, 421, 140)
  arrow(462, 140, 515, 140)
  // R3 出口 → 右侧立管（x=620，上至回流线、下至反应器底部汇合线）
  path((556, 620), (140, 140))
  draw.line(P(620, 140), P(620, 33), stroke: line-st)
  draw.line(P(620, 140), P(620, 432), stroke: line-st)
  // 顶部回流线右段 → 倒三角混合器 → P2
  path((690, 690), (33, 114))
  arrow(690, 114, 852, 114)
  arrow(892, 114, 980, 114)
  // 塔顶物流向上进入倒三角混合器
  draw.line(P(872, 190), P(872, 147), stroke: line-st)
  head(872, 141, 0, -1)
  // 反应器底部 → 与 R3 出口汇合
  path((441, 441), (401, 432))
  path((441, 620), (432, 432))
  // 反应器底部 → HX
  draw.line(P(441, 432), P(441, 497), stroke: line-st)
  arrow(441, 497, 510, 497)
  // HX → 倾析器
  arrow(617, 497, 679, 497)
  // 倾析器顶部 → 塔（下进料口）
  path((733, 733), (451, 424))
  arrow(733, 424, 833, 424)
  // 塔左侧旁路：上进料口 ↔ 下进料口
  path((795, 795), (201, 390))
  arrow(795, 201, 833, 201)
  arrow(795, 390, 833, 390)
  // 塔底 → NC13
  path((872, 872), (428, 485))
  arrow(872, 485, 975, 485)
  // 倾析器底部 → 正三角混合器（向下箭头）
  draw.line(P(733, 549), P(733, 589), stroke: line-st)
  head(733, 596, 0, 1)
  // DMF/P1 干线 → P1（穿过三角混合器底部）
  arrow(200, 620, 978, 620)

  // 重绘上/下两个混合三角（白底遮住穿过其内部的管线，保持原图“管线在设备背后”的层次）
  draw.line(P(852, 94), P(892, 94), P(872, 141), close: true, fill: white, stroke: box-st)
  draw.line(P(733, 596), P(752, 638), P(714, 638), close: true, fill: white, stroke: box-st)

  // ---------------- 塔内点线 ----------------
  draw.line(P(814, 240), P(814, 347), stroke: axis-dots)

  // ---------------- 标签 ----------------
  tag-left(12, 73, 13, 48, [C10])
  tag-left(12, 73, 299, 342, [订阅])
  tag-left(12, 73, 599, 642, [DMF])
  tag-right(980, 1041, 94, 135, [P2])
  tag-right(980, 1041, 465, 505, [NC13])
  tag-right(980, 1041, 600, 640, [P1])

  // 设备名称与尺寸标注
  draw.content(P(313, 70), txt([可选反应器级联], size: 17pt), anchor: "west")
  draw.content(P(441, 322), txt[反应器], anchor: "center")
  draw.content(P(563, 498), txt[HX], anchor: "center")
  draw.content(P(563, 549), txt[[10-50] m#super[2]], anchor: "center")
  draw.content(P(733, 498), txt[倾析器], anchor: "center")
  draw.content(P(440, 226), txt[[10-50] m#super[3]], anchor: "center")
  draw.content(P(872, 211), txt(size: 15pt)[25], anchor: "center")
  draw.content(P(845, 313), txt(size: 15pt)[栏], anchor: "center")
  draw.content(P(872, 415), txt(size: 15pt)[1], anchor: "center")
})
