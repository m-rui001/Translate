// =====================================================================
// 图 3.69 —— 降膜接触器膜分离实验装置：(a) 工艺流程示意图；(b) 装置照片（矢量重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_69.png（1061×736 px）
//
// 说明：
//   * (a) 左侧为 P&ID 式流程示意图：外框 (12,72)-(447,689)，
//     右侧竖线 x≈446 同时是降膜毛细管柱的轴线；
//     柱体由上部细管（y<320）与下部套管（x=434..459, y=320..566）组成，
//     两段黑色填充带位于 y=411..431 与 y=532..566（观察窗/膜段）；
//     左上为 TI/PI 仪表管线，下方为天然气瓶经 PIC 压力控制（1-36 bar）
//     进入柱底，底部为注射器泵、B1、温度浴室与 TI 测温；
//   * (b) 右侧照片以灰度色块与几何形体矢量重绘（双层立式柱、法兰、保温层、
//     阀门与底部大法兰釜体），红色虚线椭圆标出降膜接触器位置，并用两条引线
//     分别指向“查看窗口”和“降膜接触器”。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布宽 18 cm，按原图比例 1061:736
#let u = 18 / 1061
#set page(width: 18cm, height: 736 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 线宽换算：1 px ≈ 0.481 pt
#let lw(px) = px * u * 28.346 * 1pt

// ---------------------------------------------------------------------
// 调色板
// ---------------------------------------------------------------------
#let ink  = rgb("#111111") // 流程线、文字
#let red  = rgb("#ED1C24") // 照片上的红色虚线椭圆与引线
#let g1 = rgb("#E8E8E8")
#let g2 = rgb("#CFCFCF")
#let g3 = rgb("#A8A8A8")
#let g4 = rgb("#7A7A7A")
#let g5 = rgb("#3C3C3C")

// 基本线
#let ln(x1, y1, x2, y2, w: 1.6) = draw.line(P(x1, y1), P(x2, y2),
  stroke: stroke(paint: ink, thickness: lw(w)))
#let poly(pts, w: 1.6, fill: none, col: ink, close: false) = draw.line(
  ..pts.map(((x, y)) => P(x, y)), close: close,
  fill: fill, stroke: stroke(paint: col, thickness: lw(w)),
)
#let txt(x, y, body, size: 11pt, anchor: "center", weight: "regular", fill: ink) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, body), anchor: anchor,
)
// 小矩形（法兰/接头）
#let boxr(x0, y0, x1, y1, w: 1.5) = draw.rect(P(x0, y0), P(x1, y1),
  fill: white, stroke: stroke(paint: ink, thickness: lw(w)))
// 仪表圆圈（带水平管线穿过圆心，文字位于上半圆）
#let bubble(cx, cy, label, r: 20) = {
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: stroke(paint: ink, thickness: lw(1.7)))
  draw.content(P(cx, cy - 9), text(size: 9.5pt, fill: ink, label), anchor: "center")
}
// 水平双三角阀门符号
#let valve-h(cx, cy, w: 11, h: 7, lw0: 1.5) = {
  draw.line(
    P(cx - w, cy - h), P(cx - w, cy + h), P(cx + w, cy + h), P(cx + w, cy - h),
    close: true, stroke: stroke(paint: ink, thickness: lw(lw0)),
  )
  draw.line(P(cx - w, cy), P(cx + w, cy), stroke: stroke(paint: ink, thickness: lw(lw0)))
  // 中间竖线（蝶阀）
  draw.line(P(cx, cy - h), P(cx, cy + h), stroke: stroke(paint: ink, thickness: lw(lw0)))
}
// 圆形泵（内含向左的三角形）
#let pump(cx, cy, r: 16.5) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: stroke(paint: ink, thickness: lw(1.7)))
  draw.line(P(cx + r * 0.55, cy - r * 0.62), P(cx - r * 0.65, cy), P(cx + r * 0.55, cy + r * 0.62),
    stroke: stroke(paint: ink, thickness: lw(1.7)))
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(1061, 736), fill: white, stroke: none)

  // ===================================================================
  // (a) 流程示意图
  // ===================================================================
  // 面板标记
  draw.circle(P(225, 32), radius: 17 * u, fill: none, stroke: stroke(paint: ink, thickness: lw(1.6)))
  draw.content(P(225, 33), text(size: 14pt, style: "italic", weight: "bold")[a], anchor: "center")

  // --- 外框：上、左、下三边（右边与柱轴线重合） ---
  draw.line(P(12, 72), P(447, 72), P(447, 689), P(12, 689), close: true,
    stroke: stroke(paint: ink, thickness: lw(1.8)))
  // 右边框上/下的开口箭头（V 形标记）
  draw.line(P(437, 79), P(447, 93), P(457, 79), stroke: stroke(paint: ink, thickness: lw(1.6)))
  draw.line(P(437, 682), P(447, 668), P(457, 682), stroke: stroke(paint: ink, thickness: lw(1.6)))

  // --- 左上放大回路管线：x=68 竖线 + y=95 横线 ---
  ln(68, 593, 68, 95)
  ln(68, 95, 388, 95)
  ln(388, 95, 388, 112)
  // 向下箭头
  draw.line(P(381, 106), P(388, 116), P(395, 106), stroke: stroke(paint: ink, thickness: lw(1.6)))
  // 顶部小方块与十字三通
  boxr(381, 118, 396, 133)
  ln(388, 133, 388, 141)
  draw.rect(P(380, 141), P(396, 165), radius: 3 * u, fill: white,
    stroke: stroke(paint: ink, thickness: lw(1.6)))
  ln(388, 165, 388, 170)
  boxr(381, 170, 396, 179)

  // --- 第一条仪表水平线 y=152.5 ---
  ln(292, 152.5, 447, 152.5)
  bubble(315, 152.5, "TI")
  boxr(365, 146, 379, 159)
  boxr(397, 146, 411, 159)
  // 十字三通外框（水平·竖直相交）
  draw.rect(P(372, 143), P(405, 162), radius: 4 * u, fill: white,
    stroke: stroke(paint: ink, thickness: lw(1.6)))

  // --- 竖直支路 x=388 接 PI ---
  ln(388, 179, 388, 210)
  ln(355, 193.5, 388, 193.5)
  bubble(355, 193.5, "PI")
  bubble(388, 229.5, "PI")
  // PI1 下方支路
  ln(355, 213.5, 355, 246)
  boxr(348, 246, 362, 262)
  ln(355, 262, 355, 294)
  // PI2 下方支路
  ln(388, 249.5, 388, 252)
  boxr(381, 252, 396, 266)
  ln(388, 266, 388, 294)

  // --- 第二条仪表水平线 y=293.5 ---
  ln(237, 293.5, 447, 293.5)
  bubble(255, 293.5, "TI")
  for (x0, x1) in ((289, 310), (324, 344), (372, 392), (405, 432)) {
    boxr(x0, 284, x1, 303)
  }
  // 十字三通（x≈358, y≈325）
  draw.rect(P(352, 303), P(365, 326), radius: 3 * u, fill: white,
    stroke: stroke(paint: ink, thickness: lw(1.6)))
  // TI → PIC 支路
  ln(255, 313.5, 255, 350)
  bubble(255, 370, "PIC")

  // --- 柱体：上部细管（x=446.5）与下部套管 ---
  ln(446.5, 72, 446.5, 320, w: 2.2)
  // 上部接头/法兰块
  for (y0, y1) in ((148, 166), (181, 198), (214, 231), (254, 272), (300, 314)) {
    boxr(438, y0, 455, y1)
  }
  // 上部右侧支管与阀
  ln(447, 190, 462, 190)
  valve-h(466, 190, w: 8, h: 6, lw0: 1.2)
  // 下部套管（宽柱）
  draw.rect(P(434, 320), P(459, 566), fill: white, stroke: stroke(paint: ink, thickness: lw(2)))
  // 中心毛细管线
  ln(446.5, 320, 446.5, 566, w: 1.2)
  // 黑色填充带（膜/观察窗段）
  draw.rect(P(434, 411), P(459, 431), fill: ink, stroke: none)
  draw.rect(P(434, 532), P(469, 566), fill: ink, stroke: none)
  // 顶部/底部法兰
  boxr(430, 320, 463, 332)
  boxr(430, 566, 463, 580)
  // 底部黑带右侧支管 + 阀门
  ln(469, 540, 478, 540)
  valve-h(488, 540, w: 10, h: 7, lw0: 1.4)
  ln(498, 540, 508, 540)
  // 柱底中心线至底部横管
  ln(446.5, 580, 446.5, 689, w: 2.0)
  draw.rect(P(442, 622), P(451, 642), fill: ink, stroke: none)
  draw.rect(P(442, 648), P(451, 668), fill: ink, stroke: none)

  // --- 右侧贴壁标注：液膜毛细管外 / 观察窗 ---
  ln(450, 332, 474, 332, w: 1.4)
  draw.line(P(468, 326), P(476, 332), P(468, 338), stroke: stroke(paint: ink, thickness: lw(1.4)))
  txt(486, 328, [液膜], size: 11pt, anchor: "west")
  txt(486, 350, [毛细管外], size: 11pt, anchor: "west")
  ln(450, 382, 474, 382, w: 1.4)
  draw.line(P(468, 376), P(476, 382), P(468, 388), stroke: stroke(paint: ink, thickness: lw(1.4)))
  txt(486, 381, [观察窗], size: 11pt, anchor: "west")

  // --- 天然气瓶与供气管线 ---
  // 气瓶：圆顶 + 瓶身 + 瓶颈
  draw.line(
    P(166, 540), P(166, 432), P(170, 420), P(177, 415), P(195, 415),
    P(202, 420), P(206, 432), P(206, 540),
    close: true, fill: white, stroke: stroke(paint: ink, thickness: lw(1.7)),
  )
  draw.rect(P(181, 392), P(191, 416), fill: white, stroke: stroke(paint: ink, thickness: lw(1.7)))
  // 供气管：气瓶 → 阀门 → PIC → 阀门 → 上升管
  ln(186, 392, 186, 396)
  ln(186, 396, 358, 396)
  // 阀门 1 与小方框
  valve-h(211, 396, w: 11, h: 7)
  boxr(206, 379, 218, 391)
  // PIC 引压管
  ln(212, 379, 212, 362)
  ln(212, 362, 244, 362)
  ln(262, 381, 262, 396)
  // 阀门 2
  valve-h(301, 396, w: 11, h: 7)
  // 止回/弹簧阀支路（x≈334）
  ln(334, 396, 334, 371)
  draw.line(P(327, 371), P(334, 357), P(341, 371), close: true,
    stroke: stroke(paint: ink, thickness: lw(1.5)))
  draw.line(P(328, 357), P(340, 357), P(334, 350), close: true,
    stroke: stroke(paint: ink, thickness: lw(1.5)))
  // 弹簧（折线）
  {
    let pts = ()
    for k in range(0, 8) {
      pts.push(P(329 + (if calc.even(k) { 0 } else { 10 }), 349 - k * 1.7))
    }
    draw.line(..pts, stroke: stroke(paint: ink, thickness: lw(1.4)))
  }
  // 上升管与箭头进入柱底
  ln(358, 396, 358, 350)
  draw.line(P(351, 356), P(358, 346), P(365, 356), stroke: stroke(paint: ink, thickness: lw(1.6)))
  boxr(350, 333, 366, 346)

  // 文字标注
  txt(246, 419, [1-36 bar], size: 12pt)
  txt(198, 483, [天然气], size: 11pt, anchor: "west")

  // --- 注射器泵管路 y=593 ---
  ln(68, 593, 291, 593)
  pump(307.5, 593)
  ln(324, 593, 355, 593)
  // B1 胶囊形单元
  draw.rect(P(355, 572), P(400, 610), radius: 18 * u, fill: white,
    stroke: stroke(paint: ink, thickness: lw(1.7)))
  draw.content(P(377.5, 582), text(size: 10.5pt)[B1], anchor: "center")
  valve-h(377.5, 599, w: 10, h: 5, lw0: 1.2)
  ln(400, 593, 412, 593)
  boxr(412, 583, 426, 603)
  // 法兰接头（与柱底相连）
  boxr(426, 580, 438, 606)
  ln(438, 593, 446, 593)
  // 右侧 TI
  ln(446, 593, 544, 593)
  bubble(515, 593, "TI")

  // --- 底部管路 y=689：阀门 → 泵 → 温度浴室 → 柱底 ---
  ln(12, 689, 59, 689)
  valve-h(72, 689, w: 11, h: 7)
  ln(85, 689, 138, 689)
  pump(154, 689)
  ln(170, 689, 447, 689)
  // 温度浴室（恒温箱）
  draw.rect(P(273, 657), P(309, 722), fill: white, stroke: stroke(paint: ink, thickness: lw(1.6)))
  ln(291, 657, 291, 722)
  // TI（下）
  ln(380, 689, 380, 668)
  bubble(380, 648, "TI")

  // 中文标注
  txt(252, 566, [注射器], size: 13pt)
  txt(252, 590, [泵], size: 13pt)
  txt(228, 654, [温度], size: 13pt)
  txt(228, 678, [浴室], size: 13pt)

  // ===================================================================
  // (b) 装置照片（灰度矢量重绘）
  // ===================================================================
  // 照片背景（浅灰渐变块，用几个灰度条带模拟）
  draw.rect(P(748, 70), P(1045, 688), fill: rgb("#B9B9B9"), stroke: none)
  draw.rect(P(748, 70), P(1045, 300), fill: rgb("#CFCFCF"), stroke: none)
  draw.rect(P(748, 70), P(820, 688), fill: rgb("#D8D8D8"), stroke: none)
  draw.rect(P(960, 300), P(1045, 688), fill: rgb("#C6C6C6"), stroke: none)

  // 左侧立柱/支架
  draw.rect(P(756, 70), P(770, 688), fill: g4, stroke: none)
  draw.rect(P(786, 70), P(800, 688), fill: g3, stroke: none)
  draw.rect(P(806, 150), P(816, 480), fill: g5, stroke: none)
  // 顶部横向支架
  draw.rect(P(748, 70), P(1045, 92), fill: g4, stroke: none)
  draw.rect(P(820, 92), P(920, 132), fill: g5, stroke: none)
  draw.circle(P(870, 112), radius: (36 * u, 14 * u), fill: g4, stroke: none)

  // 右侧管路与阀件（灰黑块面）
  draw.rect(P(935, 160), P(1045, 210), fill: g4, stroke: none)
  draw.rect(P(950, 210), P(1045, 250), fill: g3, stroke: none)
  draw.rect(P(960, 250), P(1045, 300), fill: g5, stroke: none)
  draw.circle(P(985, 278), radius: (28 * u, 28 * u), fill: g3, stroke: none)
  draw.rect(P(930, 330), P(1045, 400), fill: g3, stroke: none)
  draw.rect(P(940, 300), P(1045, 345), fill: g2, stroke: none)
  draw.circle(P(950, 395), radius: (18 * u, 18 * u), fill: g5, stroke: none)

  // 中央立式柱体（上部黑色保温段 + 中部银色段）
  // 保温段（深灰/黑）
  draw.rect(P(866, 96), P(934, 200), fill: g5, stroke: none)
  draw.rect(P(866, 200), P(934, 290), fill: rgb("#262626"), stroke: none)
  // 银色管段与接头
  draw.rect(P(872, 290), P(928, 440), fill: g2, stroke: none)
  draw.rect(P(880, 290), P(892, 400), fill: g1, stroke: none)
  draw.rect(P(908, 300), P(920, 420), fill: g3, stroke: none)
  // 法兰环
  for yy in (160, 236, 288, 330, 430) {
    draw.rect(P(858, yy - 9), P(942, yy + 9), fill: g3, stroke: none)
    draw.line(P(858, yy - 9), P(942, yy - 9), stroke: stroke(paint: rgb("#555555"), thickness: lw(1.2)))
    draw.line(P(858, yy + 9), P(942, yy + 9), stroke: stroke(paint: rgb("#555555"), thickness: lw(1.2)))
  }
  // 中部白色漏斗状部件与阀
  draw.line(P(858, 300), P(845, 360), P(888, 390), P(880, 430),
    stroke: stroke(paint: g1, thickness: lw(6)))
  draw.rect(P(845, 290), P(872, 312), fill: g1, stroke: none)
  draw.rect(P(942, 388), P(1045, 420), fill: g4, stroke: none)
  draw.rect(P(952, 388), P(982, 436), fill: g2, stroke: none)

  // 中部支撑平台（水平梁）
  draw.rect(P(800, 440), P(1045, 452), fill: g3, stroke: none)
  draw.rect(P(860, 452), P(940, 474), fill: g4, stroke: none)

  // 底部大法兰与釜体
  draw.circle(P(900, 482), radius: (150 * u, 26 * u), fill: g2, stroke: none)
  draw.circle(P(900, 476), radius: (140 * u, 20 * u), fill: g1, stroke: none)
  draw.circle(P(900, 490), radius: (118 * u, 16 * u), fill: g4, stroke: none)
  // 釜体圆柱（带明暗）
  draw.rect(P(792, 490), P(1010, 660), fill: g3, stroke: none)
  draw.rect(P(792, 490), P(850, 660), fill: g2, stroke: none)
  draw.rect(P(900, 490), P(950, 660), fill: g1, stroke: none)
  draw.rect(P(970, 490), P(1010, 660), fill: g4, stroke: none)
  // 釜体底部椭圆收口
  draw.circle(P(900, 660), radius: (110 * u, 24 * u), fill: g4, stroke: none)
  draw.rect(P(790, 660), P(1010, 688), fill: g5, stroke: none)
  // 底脚
  draw.rect(P(820, 640), P(840, 688), fill: g5, stroke: none)
  draw.rect(P(950, 640), P(970, 688), fill: g5, stroke: none)

  // 正面大圆形视镜/法兰口
  draw.circle(P(845, 600), radius: 42 * u, fill: g2, stroke: stroke(paint: g5, thickness: lw(2)))
  draw.circle(P(845, 600), radius: 32 * u, fill: g3, stroke: stroke(paint: g4, thickness: lw(2)))
  draw.circle(P(845, 600), radius: 22 * u, fill: g5, stroke: none)
  // 法兰螺栓（8 个）
  for k in range(0, 8) {
    let a = k * 45deg
    draw.circle(P(845 + 37 * calc.cos(a), 600 + 37 * calc.sin(a)), radius: 4.2 * u, fill: g4, stroke: none)
  }
  // 右侧铭牌
  draw.rect(P(930, 585), P(990, 628), fill: g2, stroke: stroke(paint: g4, thickness: lw(1.2)))
  for k in range(0, 4) {
    draw.line(P(936, 594 + k * 8), P(984, 594 + k * 8), stroke: stroke(paint: g4, thickness: lw(1.0)))
  }
  // 浅色高光条（金属反光）
  draw.line(P(880, 500), P(880, 640), stroke: stroke(paint: rgb("#E6E6E6"), thickness: lw(8)))
  draw.line(P(870, 210), P(870, 290), stroke: stroke(paint: rgb("#DDDDDD"), thickness: lw(4)))

  // 红色虚线椭圆（标出降膜接触器）
  draw.circle(P(900, 240), radius: (55 * u, 172 * u), fill: none,
    stroke: stroke(paint: red, thickness: lw(2.6), dash: (lw(9), lw(7))))

  // 面板标记 (b)
  draw.circle(P(915, 30), radius: 16 * u, fill: white, stroke: stroke(paint: ink, thickness: lw(1.6)))
  draw.content(P(915, 31), text(size: 14pt, style: "italic", weight: "bold")[b], anchor: "center")

  // 红色引线与标注：查看窗口 / 降膜接触器
  draw.line(P(790, 128), P(700, 104), stroke: stroke(paint: red, thickness: lw(1.8)))
  draw.line(P(700, 104), P(712, 108), stroke: stroke(paint: red, thickness: lw(1.8)))
  draw.line(P(700, 104), P(710, 116), stroke: stroke(paint: red, thickness: lw(1.8)))
  txt(648, 114, [查看], size: 12pt)
  txt(648, 136, [窗口], size: 12pt)
  draw.line(P(790, 254), P(700, 254), stroke: stroke(paint: red, thickness: lw(1.8)))
  draw.line(P(700, 254), P(712, 249), stroke: stroke(paint: red, thickness: lw(1.8)))
  draw.line(P(700, 254), P(712, 259), stroke: stroke(paint: red, thickness: lw(1.8)))
  txt(605, 250, [降膜], size: 12pt, anchor: "west")
  txt(605, 274, [接触器], size: 12pt, anchor: "west")
})
