// =====================================================================
// 图 6.8 —— 六维雷达图（复杂性/优化算法/属性预测等）与“支出—妥协”关系（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_8.png（1023×417 px）
//
// 画面构成：
//   * 左侧：六个方向的六边形雷达网格（5 圈，黑色线），中心黄色六边形标注“复杂性”；
//     绿色折线连接六条轴上的黄色圆点（绿边黄心），六个顶点外侧为中文维度标签：
//     剥落 n.腐败、溶剂设计 空格、属性预测、单元操作模型、进程流程图、优化算法；
//   * 右侧：橙色双向箭头（“妥协”），指向表示“支出”的橙色标题框
//     （内容：·计算设备、• 计算时间、执行）。
//
// 绘制约定：全部 CeTZ 手工绘制；坐标沿用原图像素（左上原点），P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// ---------- 画布：按原图比例 1023 : 417，宽 18 cm ----------
#let u = 18 / 1023
#set page(width: 18cm, height: 417 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------- 调色板与线型 ----------
#let c-ink    = rgb("#221F20") // 六边形网格、文字
#let c-yellow = rgb("#FDBD29") // 中心六边形、圆点填充、支出框
#let c-green  = rgb("#89C763") // 绿色折线与圆点描边
#let c-white  = rgb("#FFFFFF")
#let hex-stroke = stroke(paint: c-ink, thickness: 1.5pt, join: "round")
#let green-stroke = stroke(paint: c-green, thickness: 1.5pt, join: "round")
#let dot-stroke = stroke(paint: c-green, thickness: 1.8pt)

// 六边形中心及外接尺寸
#let cx = 301.0
#let cy = 204.0
#let rx = 169.5   // 左右顶点到中心的水平距离
#let tx = 94.0    // 上/下边半长
#let ry = 146.0   // 上/下边到中心的垂直距离

// 按半径比例 f 计算六边形六个顶点（顺时针：左上、右上、右、右下、左下、左）
#let hexagon(f) = (
  (cx - tx * f, cy - ry * f),
  (cx + tx * f, cy - ry * f),
  (cx + rx * f, cy),
  (cx + tx * f, cy + ry * f),
  (cx - tx * f, cy + ry * f),
  (cx - rx * f, cy),
)

// 绿色折线的六个顶点（原图实测：轴上的黄心绿边圆点）
#let green-pts = (
  (237.8, 105.9), // 左上：剥落 n.腐败
  (347.6, 131.8), // 右上：溶剂设计 空格
  (471.0, 204.5), // 右：属性预测
  (364.2, 303.6), // 右下：单元操作模型
  (254.9, 277.5), // 左下：进程流程图
  (159.6, 203.9), // 左：优化算法
)

// 居中文字行
#let cline(x, y, body, size: 8.5pt, weight: "regular") = {
  draw.content(P(x, y), anchor: "center", text(size: size, weight: weight, fill: c-ink, body))
}
// 左对齐文字行
#let lline(x, y, body, size: 8.5pt, weight: "regular") = {
  draw.content(P(x, y), anchor: "west", text(size: size, weight: weight, fill: c-ink, body))
}

// =====================================================================
#canvas({
  // 白色底矩形，固定画布边界
  draw.rect((0pt, 0pt), (18cm, -417 * u * 1cm), fill: c-white, stroke: none)

  // ===================================================================
  // 一、左侧六边形雷达图
  // ===================================================================
  // 1) 黑色同心六边形网格：由外向内 f = 1, 5/6, 4/6, 3/6
  for f in (1.0, 5 / 6, 4 / 6, 3 / 6) {
    let pts = hexagon(f).map(((x, y)) => P(x, y))
    draw.line(..pts, close: true, stroke: hex-stroke, fill: none)
  }

  // 2) 中心黄色六边形（f = 2/6，即最小一圈）
  let inner = hexagon(2 / 6).map(((x, y)) => P(x, y))
  draw.line(..inner, close: true, fill: c-yellow, stroke: hex-stroke)

  // 3) 绿色折线（连接六条轴上的测量点）
  let gp = green-pts.map(((x, y)) => P(x, y))
  draw.line(..gp, close: true, stroke: green-stroke, fill: none)

  // 4) 黄色圆点（绿色描边）
  for (x, y) in green-pts {
    draw.circle(P(x, y), radius: 6 * u, fill: c-yellow, stroke: dot-stroke)
  }

  // 5) 中心文字
  cline(301, 214, "复杂性", size: 10.5pt)

  // 6) 六个维度标签
  cline(112.5, 25, "剥落")
  cline(98, 46, "n.腐败")
  cline(438, 24, "溶剂设计")
  cline(451, 46, "空格")
  cline(34, 190, "优化")
  cline(33, 212, "算法")
  cline(511, 192, "属性")
  cline(511, 214, "预测")
  cline(151, 370, "进程")
  cline(151, 391, "流程图")
  cline(430, 376, "单元操作")
  cline(430, 398, "模型")

  // ===================================================================
  // 二、右侧“妥协”双向箭头与“支出”信息框
  // ===================================================================
  // 1) 橙色双向箭头（y = 180，x 605 → 712，两端开口箭头）
  let arrow-stroke = stroke(paint: c-yellow, thickness: 2.2pt, cap: "round", join: "round")
  draw.line(P(605, 180), P(712, 180), stroke: arrow-stroke)
  // 左端箭头
  draw.line(P(605, 180), P(619, 171), stroke: arrow-stroke)
  draw.line(P(605, 180), P(619, 189), stroke: arrow-stroke)
  // 右端箭头
  draw.line(P(712, 180), P(698, 171), stroke: arrow-stroke)
  draw.line(P(712, 180), P(698, 189), stroke: arrow-stroke)
  // 箭头下方文字
  cline(633.5, 210.5, "妥协")

  // 2) “支出”圆角信息框：外框（橙边白底）+ 橙色标题带
  draw.rect(
    P(752, 126), P(1009, 267),
    radius: 12 * u, fill: c-white,
    stroke: stroke(paint: c-yellow, thickness: 2.2pt),
  )
  // 标题带：上圆角 + 平直下沿
  draw.rect(
    P(752, 126), P(1009, 166),
    radius: 12 * u, fill: c-yellow, stroke: none,
  )
  draw.rect(P(752, 145), P(1009, 166), fill: c-yellow, stroke: none)

  // 3) 框内文字
  cline(841.5, 148.5, "支出", size: 10.5pt, weight: "bold")
  lline(764, 189.5, "·计算设备")
  lline(765, 212.5, "• 计算时间")
  lline(764, 236.5, "执行")
})
