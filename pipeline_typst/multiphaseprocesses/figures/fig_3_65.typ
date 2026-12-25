// =====================================================================
// 图 3.65 —— 带在线监测与循环泵的实验装置示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_65.png（477×590 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布；
//   * 主体为立式柱体 1（双壁），内部上方为锥形分布器 9（顶部黄色带）；
//   * 顶部管路经三通/泵 4b 接至产品罐 3b（橙色液体、液位符号）；
//   * 柱底出口经阀门 6（内装弹簧）向下排出，右侧循环泵 2；
//   * 左侧：工业相机 7 俯视 PC，PC 经虚线连接至阀门/柱底；
//   * 左下方为原料罐 3a（橙色液体，底部被原图裁切）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 477×590，宽 12 cm
#let u = 12 / 477
#set page(width: 12cm, height: 590 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "SimSun"), size: 5.96pt, fill: black, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-orange = rgb("#FDBD29") // 罐内橙色液体
#let c-yellow = rgb("#FDBD29") // 分布器顶部液带 / 柱内示踪点
#let c-ink    = rgb("#111111") // 轮廓与文字

#let lw1 = stroke(paint: c-ink, thickness: 1.4pt) // 主要轮廓
#let lw2 = stroke(paint: c-ink, thickness: 1.8pt) // 管路
#let dash = stroke(paint: c-ink, thickness: 1.3pt, dash: (5pt, 4pt))

// 粗体编号工具
#let num(x, y, body, size: 8.67pt) = draw.content(
  P(x, y), text(size: size, weight: "bold", fill: c-ink, body), anchor: "center",
)

// 液位符号：倒三角 + 三条递减横线（中心 x，三角形底边位于 ytop）
#let level-mark(cx, ytop) = {
  draw.line(P(cx - 5, ytop), P(cx + 5, ytop), P(cx, ytop + 7), close: true,
    fill: white, stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(cx - 5, ytop + 12), P(cx + 5, ytop + 12), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(cx - 4, ytop + 15), P(cx + 4, ytop + 15), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(cx - 3, ytop + 18), P(cx + 3, ytop + 18), stroke: stroke(paint: c-ink, thickness: 0.9pt))
}

#canvas({
  // 白色画布底板：固定边界
  draw.rect(P(0, 0), P(477, 590), fill: white, stroke: none)

  // ===================================================================
  // 1. 立式柱体 1（双壁）
  // ===================================================================
  // 外壁与内壁：外轮廓 (199,104)-(360,507)，内壁线 x=220、x=341
  draw.rect(P(199, 104), P(360, 507), fill: white, stroke: lw1)
  draw.line(P(220, 104), P(220, 507), stroke: lw1)
  draw.line(P(341, 104), P(341, 507), stroke: lw1)
  num(211, 131, [1])

  // 锥形分布器 9：白色三角 + 顶部黄色带
  // 三角形顶点 (281,140)，底边 (238,182)-(326,182)
  draw.line(P(281, 140), P(238, 182), P(326, 182), close: true, fill: white, stroke: lw1)
  // 黄色带：被三角形两侧斜边截出的上段（y 142~154）
  draw.line(P(279, 142), P(283, 142), P(295.3, 154), P(266.7, 154),
    close: true, fill: c-yellow, stroke: none)
  // 重描三角形两条斜边，使黄色带边缘整齐
  draw.line(P(281, 140), P(238, 182), stroke: lw1)
  draw.line(P(281, 140), P(326, 182), stroke: lw1)
  num(281, 170, [9])
  // 顶部进料管：x=281 自三通一路向下至锥顶
  draw.line(P(281, 58), P(281, 140), stroke: lw2)

  // 柱内黄色示踪点（靠近底部，位于内壁之间）
  draw.circle(P(279.5, 410.5), radius: 5.5 * u, fill: c-yellow, stroke: none)

  // ===================================================================
  // 2. 顶部三通/泵 4b 与产品罐 3b
  // ===================================================================
  // 水平管路：柱顶 → 泵 → 罐顶
  draw.line(P(281, 58), P(329, 58), stroke: lw2)
  draw.line(P(366, 58), P(436, 58), stroke: lw2)
  draw.line(P(436, 58), P(436, 108), stroke: lw2)

  // 泵 4b：圆心 (347.5,58)，半径 18.5
  draw.circle(P(347.5, 58), radius: 18.5 * u, fill: white, stroke: lw1)
  // 内部符号：右侧 “>” 形 + 左侧 “⊢” 形
  draw.line(P(348, 42), P(365, 58), P(348, 75), stroke: lw1)
  draw.line(P(342, 50), P(342, 66), stroke: lw1)
  draw.line(P(342, 58), P(357, 58), stroke: lw1)
  num(347, 22, [4b])

  // 产品罐 3b：圆角顶 + 半圆底的“瓶形”，橙色液体
  // 外轮廓 x 410~463，顶 y=108，底 y=189（底半径 26.5，顶圆角 12）
  draw.rect(P(410, 108), P(463, 189), radius: (north-west: 12 * u, north-east: 12 * u,
    south-west: 26.5 * u, south-east: 26.5 * u), fill: white, stroke: lw1)
  // 橙色液体：从液面 y=131.5 到罐底（底部随圆角）
  draw.rect(P(410.5, 131.5), P(462.5, 189), radius: (north-west: 0, north-east: 0,
    south-west: 26 * u, south-east: 26 * u), fill: c-orange, stroke: none)
  // 重描轮廓与液面
  draw.rect(P(410, 108), P(463, 189), radius: (north-west: 12 * u, north-east: 12 * u,
    south-west: 26.5 * u, south-east: 26.5 * u), fill: none, stroke: lw1)
  draw.line(P(410, 131.5), P(463, 131.5), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  // 液位符号与编号
  level-mark(425, 122)
  num(436, 159, [3b], size: 9.21pt)

  // ===================================================================
  // 3. 柱底出口、阀门 6、循环泵 2
  // ===================================================================
  // 柱底中心出口管 x=282：柱内段 y 476~507，穿过阀门继续向下
  draw.line(P(282, 476), P(282, 528), stroke: lw1)
  draw.line(P(282, 578.5), P(282, 590), stroke: lw1)
  num(295, 486, [5])

  // 阀门 6：左侧带缺口的矩形阀体（x 264~296，y 528~578.5；缺口 y 548~559.5）
  draw.line(
    P(264, 528), P(296, 528), P(296, 578.5), P(264, 578.5),
    P(264, 559.5), P(277, 559.5), P(277, 548), P(264, 548),
    close: true, fill: white, stroke: lw1,
  )
  // 阀内弹簧：沿竖直方向的螺旋线圈（用平滑曲线近似）
  draw.catmull(
    P(287, 532), P(284, 535), P(290, 539), P(284, 543), P(290, 547),
    P(284, 551), P(290, 555), P(284, 559), P(290, 563), P(284, 567),
    P(290, 571), P(287, 574),
    stroke: stroke(paint: c-ink, thickness: 1.1pt),
  )
  num(306, 552, [6], size: 9.76pt)

  // 循环泵 2：圆 (382,487) 半径 16，内有 “<” 形阀芯与上下接管
  draw.line(P(360, 478), P(387, 478), stroke: lw1)
  draw.line(P(360, 496), P(388, 496), stroke: lw1)
  draw.line(P(388, 478), P(374, 487), P(388, 496), stroke: lw1)
  draw.circle(P(382, 487), radius: 16 * u, fill: none, stroke: lw1)
  num(384, 455, [2])

  // ===================================================================
  // 4. 工业相机 7 与 PC（含塔式机箱、显示器、底座）
  // ===================================================================
  // 相机：机身 (71,288)-(120,321)，镜头 (120,293)-(137,316)
  draw.rect(P(71, 288), P(120, 321), fill: white, stroke: lw1)
  draw.rect(P(120, 293), P(137, 316), fill: white, stroke: lw1)
  num(95, 304, [7], size: 8.13pt)
  // 相机到 PC 的竖直虚线
  draw.line(P(95, 321), P(95, 426), stroke: dash)

  // 塔式机箱（位于显示器左侧）：(12,426)-(46,492)
  draw.rect(P(12, 426), P(46, 492), fill: white, stroke: lw1)
  // 电源符号：圆 + 顶部竖线
  draw.circle(P(29, 466), radius: 7 * u, fill: none, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.line(P(29, 454), P(29, 462), stroke: stroke(paint: c-ink, thickness: 1.6pt))

  // 显示器：外框 (50,426)-(140,488)，内屏 (59,431)-(133,483)
  draw.rect(P(50, 426), P(140, 488), fill: white, stroke: lw1)
  draw.rect(P(59, 431), P(133, 483), fill: white, stroke: lw1)
  draw.content(P(96, 462), text(size: 8.13pt, weight: "bold")[PC], anchor: "center")
  // 支架与底座
  draw.line(P(92, 488), P(92, 501), stroke: lw1)
  draw.line(P(104, 488), P(104, 501), stroke: lw1)
  draw.rect(P(73, 500), P(119, 505), fill: white, stroke: lw1)

  // PC 到阀门 6 的虚线：右出 → 下折 → 水平至阀体左侧
  draw.line(P(140, 466), P(169, 466), P(169, 530), P(264, 530), stroke: dash)

  // ===================================================================
  // 5. 原料罐 3a（左下方，底部被图幅裁切）
  // ===================================================================
  // 罐体：x 85~139，顶 y=527（顶圆角 20），直壁延伸至图底 590
  draw.rect(P(85, 527), P(139, 600), radius: (north-west: 20 * u, north-east: 20 * u,
    south-west: 0, south-east: 0), fill: white, stroke: lw1)
  // 橙色液体：液面 y=554 至底部
  draw.rect(P(85.5, 554), P(138.5, 600), fill: c-orange, stroke: none)
  // 重描轮廓与液面
  draw.rect(P(85, 527), P(139, 600), radius: (north-west: 20 * u, north-east: 20 * u,
    south-west: 0, south-east: 0), fill: none, stroke: lw1)
  draw.line(P(85, 554), P(139, 554), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  // 液位符号与编号
  level-mark(97, 541)
  num(112, 581, [3a], size: 9.21pt)

  // ===================================================================
  // 6. 右侧编号 8 与圆圈内叉号符号（位于产品罐下方、柱体右侧）
  // ===================================================================
  num(435, 274, [8], size: 8.67pt)
  draw.circle(P(434, 305), radius: 15 * u, fill: none, stroke: lw1)
  draw.line(P(423.4, 294.4), P(444.6, 315.6), stroke: lw1)
  draw.line(P(423.4, 315.6), P(444.6, 294.4), stroke: lw1)

  // 图底被原图裁切的“4a”标注（仅露出上部）
  num(217, 595, [4a], size: 8.67pt)
})
