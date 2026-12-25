// =====================================================================
// 图 3.43 —— 高压可视化反应装置（a 实体照片、b 供气/装载流程、c 实体照片）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_43.png（1057×649 px）
//
// 说明：原图 a、c 及 c 右下角插图为实物照片，此处按原图轮廓以矢量色块
// 重新描绘（圆柱不锈钢筒体、法兰、阀门、蓝色夹套、红色顶盖、视窗内饰等），
// 不引用原始位图；b 为蓝框内的装载/锁定、真空泵、气源与球罐流程示意。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1057 : 649，宽 22 cm
#let u = 22 / 1057
#set page(width: 22cm, height: 649 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "SimSun"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-ink   = rgb("#1A1A1A")
#let c-blue  = rgb("#1BA1E2") // 分图 b 蓝框
#let c-metal = rgb("#BFC3C7") // 不锈钢亮面
#let c-metal2 = rgb("#8D9296") // 不锈钢暗面
#let c-dark  = rgb("#2B2D2F") // 黑色阀件 / 手柄
#let c-navy  = rgb("#1D4E89") // 夹套蓝
#let c-red   = rgb("#D22B2B") // 顶盖红
#let c-gold  = rgb("#A99A76") // 下部铜色接头
#let c-brown = rgb("#6B4A36") // 视窗内壁（棕）
#let c-yel   = rgb("#E3D64B") // a 图黄色小标签

// 线型
#let ln = stroke(paint: c-ink, thickness: 1.2pt, join: "round")
#let thin = stroke(paint: c-ink, thickness: 0.9pt, join: "round")

// 文字
#let T(x, y, body, sz: 10pt, bold: false) = {
  draw.content(P(x, y), text(size: sz, weight: if bold { "bold" } else { "regular" }, fill: c-ink, body), anchor: "center")
}

// 矩形（像素坐标）
#let box(x0, y0, x1, y1, fill: none, st: ln, rad: 0) = {
  if rad == 0 { draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st) }
  else { draw.rect(P(x0, y0), P(x1, y1), radius: rad * u, fill: fill, stroke: st) }
}

// 圆柱体（竖直）：主体矩形 + 上下椭圆端面
#let cyl(x0, x1, y0, y1, fill: c-metal, st: ln, ry: 5) = {
  draw.rect(P(x0, y0 + ry), P(x1, y1 - ry), fill: fill, stroke: st)
  draw.circle(P((x0 + x1) / 2, y0 + ry), radius: ((x1 - x0) / 2 * u, ry * u), fill: fill, stroke: st)
  draw.circle(P((x0 + x1) / 2, y1 - ry), radius: ((x1 - x0) / 2 * u, ry * u), fill: fill, stroke: st)
}

// 水平圆柱/接头（短粗）
#let hbar(x0, x1, y0, y1, fill: c-metal, st: ln) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 2 * u, fill: fill, stroke: st)
}

// 阀门（竖放）：两个对顶三角 + 手轮
#let valve-v(cx, cy, col: white) = {
  draw.line(P(cx - 11, cy - 15), P(cx + 11, cy - 15), P(cx, cy), close: true, fill: col, stroke: thin)
  draw.line(P(cx - 11, cy + 15), P(cx + 11, cy + 15), P(cx, cy), close: true, fill: col, stroke: thin)
}

// 阀门（横放）
#let valve-h(cx, cy, col: white) = {
  draw.line(P(cx - 16, cy - 11), P(cx - 16, cy + 11), P(cx, cy), close: true, fill: col, stroke: thin)
  draw.line(P(cx + 16, cy - 11), P(cx + 16, cy + 11), P(cx, cy), close: true, fill: col, stroke: thin)
}

// 分图编号
#let panel-tag(x, y, body) = {
  draw.circle(P(x, y), radius: 19 * u, stroke: stroke(paint: c-ink, thickness: 1.8pt), fill: white)
  draw.content(P(x, y), text(size: 14pt, style: "italic", weight: "bold", fill: c-ink, body), anchor: "center")
}

#canvas({
  // 白色底板固定整页边界（避免 CeTZ 按内容 bbox 平移画布）
  draw.rect(P(0, 0), P(1057, 649), fill: white, stroke: none)

  // ===================================================================
  // 分图 (a)：实体装置（矢量重绘，按原图坐标）
  // ===================================================================
  panel-tag(31, 30, [a])
  // 顶部两根细线
  draw.line(P(140, 36), P(160, 68), stroke: thin)
  draw.line(P(176, 36), P(170, 62), stroke: thin)

  // 左侧带链条立柱
  cyl(105, 125, 60, 115, fill: c-metal, ry: 5)
  for i in range(0, 6) {
    draw.circle(P(113, 124 + i * 14), radius: (6 * u, 7 * u), stroke: stroke(paint: c-metal2, thickness: 0.8pt))
  }
  // 右侧立柱（与链条）
  cyl(197, 218, 110, 228, fill: c-metal, ry: 5)
  for i in range(0, 4) {
    draw.circle(P(207, 160 + i * 14), radius: (6 * u, 7 * u), stroke: stroke(paint: c-metal2, thickness: 0.8pt))
  }
  // 左上手柄（黑）与绿色小件
  box(78, 132, 102, 158, fill: c-dark, st: thin, rad: 4)
  box(108, 138, 122, 150, fill: rgb("#2E9E5B"), st: none)
  // 中部与下部黑色横手柄
  box(155, 113, 200, 132, fill: c-dark, st: thin, rad: 6)
  box(155, 180, 216, 200, fill: c-dark, st: thin, rad: 6)
  // 中部链条
  for i in range(0, 3) {
    draw.circle(P(143, 152 + i * 14), radius: (6 * u, 7 * u), stroke: stroke(paint: c-metal2, thickness: 0.8pt))
  }
  // 歧管法兰
  draw.circle(P(155, 210), radius: (50 * u, 13 * u), fill: c-metal2, stroke: ln)
  draw.circle(P(155, 205), radius: (44 * u, 9 * u), fill: c-metal, stroke: thin)

  // 上部主筒体、黄色标签
  cyl(142, 172, 225, 292, fill: c-metal, ry: 5)
  box(163, 276, 177, 293, fill: c-yel, st: thin)
  // 黑色阀体
  box(155, 290, 185, 350, fill: c-dark, st: thin, rad: 5)
  // 中部细管与接头
  box(157, 350, 177, 472, fill: c-metal, st: thin)
  box(150, 388, 183, 408, fill: c-metal2, st: thin, rad: 3)
  box(148, 430, 184, 448, fill: c-metal2, st: thin, rad: 3)

  // 左侧斜置黑色阀件
  box(92, 316, 132, 342, fill: c-dark, st: thin, rad: 6)
  box(122, 342, 150, 372, fill: c-metal2, st: thin, rad: 4)
  draw.line(P(128, 368), P(150, 424), stroke: stroke(paint: c-metal2, thickness: 8pt))
  draw.line(P(128, 368), P(150, 424), stroke: stroke(paint: c-metal, thickness: 4pt))

  // 右侧斜向细管与粉紫色阀件、黑色旋钮
  draw.line(P(172, 410), P(245, 300), stroke: thin)
  box(222, 318, 246, 344, fill: rgb("#C78FB5"), st: thin, rad: 3)
  box(232, 300, 250, 318, fill: c-metal2, st: thin, rad: 3)
  draw.circle(P(256, 346), radius: 8 * u, fill: c-dark, stroke: thin)

  // 下部接头、黄铜筒体与底部钢筒
  box(140, 445, 180, 478, fill: c-metal2, st: thin, rad: 3)
  cyl(135, 190, 490, 545, fill: c-gold, ry: 7)
  draw.circle(P(165, 515), radius: 4 * u, fill: c-dark, stroke: none)
  cyl(145, 180, 545, 605, fill: c-metal, ry: 5)

  // ===================================================================
  // 分图 (b)：装载/锁定与供气流程（按原图坐标）
  // ===================================================================
  panel-tag(295, 33, [b])
  // 蓝色圆角框
  draw.rect(P(318, 92), P(652, 427), radius: 10 * u, fill: none, stroke: stroke(paint: c-blue, thickness: 2.2pt))
  T(542, 124, sz: 12pt)[装载/锁定]
  T(542, 152, sz: 12pt)[系统]

  // 真空泵：圆 + 倒三角 + 左上排气箭头
  draw.circle(P(383, 172), radius: 29 * u, fill: white, stroke: ln)
  draw.line(P(363, 148), P(403, 148), P(383, 196), close: true, fill: white, stroke: thin)
  T(422, 134, sz: 12pt)[真空]
  T(424, 158, sz: 12pt)[泵]
  draw.line(P(383, 143), P(383, 119), P(340, 119), stroke: thin)
  draw.line(P(346, 111), P(334, 119), P(346, 127), stroke: thin)

  // V1 三通阀：中心小圆 + 上/下/右三个三角 + 下方上指箭头
  draw.line(P(383, 201), P(383, 227), stroke: thin)
  draw.line(P(373, 228), P(393, 228), P(383, 240), close: true, fill: white, stroke: thin)
  draw.line(P(373, 258), P(393, 258), P(383, 247), close: true, fill: white, stroke: thin)
  draw.line(P(400, 233), P(400, 252), P(388, 243), close: true, fill: white, stroke: thin)
  draw.circle(P(383, 243), radius: 8 * u, fill: white, stroke: thin)
  T(356, 242, sz: 12pt)[V1]
  // 下方：惰性气体由下向上进入（箭头尖指向阀底）
  draw.line(P(375, 271), P(383, 260), P(391, 271), stroke: thin)
  draw.line(P(383, 271), P(383, 296), P(329, 296), stroke: thin)
  T(365, 316, sz: 12pt)[惰性气体]
  T(346, 339, sz: 12pt)[供应]

  // 气体回路：V2 / V3 并联管段与反应气体入口
  draw.line(P(400, 241), P(415, 241), stroke: thin)
  draw.line(P(415, 207), P(415, 277), stroke: thin)
  draw.line(P(519, 207), P(519, 277), stroke: thin)
  draw.line(P(415, 207), P(452, 207), stroke: thin)
  valve-h(468, 207)
  draw.line(P(484, 207), P(519, 207), stroke: thin)
  draw.line(P(415, 277), P(452, 277), stroke: thin)
  // V3 三通阀（横向双三角 + 中心小圆 + 下三角 + 接球罐竖管）
  draw.line(P(452, 265), P(452, 287), P(462, 276), close: true, fill: white, stroke: thin)
  draw.line(P(484, 265), P(484, 287), P(474, 276), close: true, fill: white, stroke: thin)
  draw.circle(P(468, 276), radius: 7 * u, fill: white, stroke: thin)
  draw.line(P(459, 294), P(478, 294), P(468, 283), close: true, fill: white, stroke: thin)
  draw.line(P(468, 294), P(470, 324), stroke: thin)
  draw.line(P(484, 277), P(519, 277), stroke: thin)
  // 反应气体入口（箭头在管线上指向左）
  draw.line(P(519, 243), P(604, 243), stroke: thin)
  draw.line(P(574, 234), P(565, 243), P(574, 252), stroke: thin)
  T(565, 200, sz: 12pt)[反应气体]
  T(565, 228, sz: 12pt)[供应]
  T(465, 186, sz: 12pt)[V2]
  T(465, 255, sz: 12pt)[V3]

  // bomb 球罐
    box(453, 324, 488, 410, fill: white, st: ln, rad: 9)
  draw.content(P(470, 368), rotate(-90deg, reflow: true, text(size: 10pt, fill: c-ink)[反应弹]), anchor: "center")

  // V4 与基体材料瓶（管线自球罐顶部右侧引出）
  draw.line(P(487, 328), P(507, 328), stroke: thin)
  valve-h(523, 328)
  draw.line(P(539, 328), P(575, 328), P(575, 330), P(584, 330), stroke: thin)
  draw.rect(P(584, 328), P(590, 341), fill: white, stroke: ln)
  draw.rect(P(579, 341), P(591, 371), radius: 4 * u, fill: white, stroke: ln)
  T(525, 310, sz: 12pt)[V4]
  T(548, 389, sz: 10pt)[基体材料]

  // V5
  draw.line(P(470, 410), P(470, 435), stroke: thin)
  valve-v(470, 450)
  draw.line(P(470, 465), P(470, 493), stroke: thin)
  T(495, 448, sz: 12pt)[V5]

  // 反应器：主筒体（拱顶 + 圆弧底）、外夹套、内杯、搅拌轴、浸入管
  draw.line(P(426, 515), P(426, 590), stroke: ln)
  draw.line(P(521, 515), P(521, 590), stroke: ln)
  draw.arc(P(521, 515), start: 0deg, stop: 180deg, radius: (47.5 * u, 22 * u), stroke: ln)
  draw.arc(P(426, 590), start: 180deg, stop: 360deg, radius: (47.5 * u, 18 * u), stroke: ln)
  // 外夹套 U 形
  draw.line(P(418, 563), P(418, 596), stroke: ln)
  draw.line(P(529, 563), P(529, 596), stroke: ln)
  draw.arc(P(418, 596), start: 180deg, stop: 360deg, radius: (55.5 * u, 29 * u), stroke: ln)
  // 内杯
  draw.line(P(454, 540), P(454, 572), stroke: thin)
  draw.line(P(492, 540), P(492, 572), stroke: thin)
  draw.arc(P(454, 572), start: 180deg, stop: 360deg, radius: (19 * u, 9 * u), stroke: thin)
  // 搅拌轴与桨叶
  draw.line(P(473, 470), P(473, 582), stroke: thin)
  draw.line(P(456, 565), P(490, 565), stroke: thin)
  draw.line(P(456, 574), P(490, 574), stroke: thin)
  // 浸入管（V6 伸入罐内）
  draw.line(P(508, 488), P(508, 586), stroke: thin)
  // PIR / TIRC 测试点
  draw.circle(P(363, 500), radius: 25 * u, fill: white, stroke: ln)
  T(363, 500, sz: 8pt)[PIR]
  draw.line(P(388, 500), P(443, 500), stroke: thin)
  draw.circle(P(363, 554), radius: 24 * u, fill: white, stroke: ln)
  T(363, 554, sz: 8pt)[TIRC]
  draw.line(P(387, 554), P(443, 554), stroke: thin)

  // V6 与右侧小瓶
  draw.line(P(508, 488), P(553, 488), stroke: thin)
  valve-h(569, 488)
  draw.line(P(585, 488), P(605, 488), P(605, 523), stroke: thin)
  draw.rect(P(601, 523), P(608, 533), fill: white, stroke: ln)
  draw.rect(P(596, 533), P(613, 564), radius: 4 * u, fill: white, stroke: ln)
  T(562, 512, sz: 12pt)[V6]
  T(605, 587, sz: 10pt)[息]

  // ===================================================================
  // 分图 (c)：实体装置与视窗插图（按原图坐标的矢量重绘）
  // ===================================================================
  panel-tag(689, 26, [c])

  // 红色顶盖
  draw.rect(P(746, 62), P(800, 97), radius: 5 * u, fill: c-red, stroke: ln)
  draw.circle(P(773, 62), radius: (27 * u, 8 * u), fill: c-red, stroke: ln)
  // 银色颈部
  cyl(757, 791, 95, 120, fill: c-metal, ry: 4)
  // 蓝色夹套筒体
  draw.rect(P(756, 120), P(798, 250), fill: c-navy, stroke: ln)
  draw.circle(P(777, 250), radius: (21 * u, 7 * u), fill: c-navy, stroke: ln)
  // 夹套上的红白标识带与白色字样
  draw.rect(P(757, 125), P(797, 139), fill: c-red, stroke: none)
  draw.rect(P(757, 146), P(797, 164), fill: c-red, stroke: none)
  T(777, 155, sz: 6.5pt)[#text(fill: white)[15-5 PH]]
  draw.circle(P(777, 231), radius: 8 * u, fill: white, stroke: stroke(paint: c-metal2, thickness: 0.8pt))
  draw.circle(P(777, 231), radius: 4 * u, fill: c-navy, stroke: none)
  // 中部竖直钢筒
  cyl(768, 786, 254, 445, fill: c-metal, ry: 4)
  // 左侧阀门与手轮
  for (vy) in (270, 412, 478) {
    hbar(725, 768, vy - 8, vy + 8, fill: c-metal2)
    draw.circle(P(712, vy), radius: 10 * u, fill: c-dark, stroke: thin)
    draw.line(P(722, vy), P(738, vy), stroke: stroke(paint: c-dark, thickness: 4pt))
  }
  // 右侧弯曲支管与黑色阀件
  draw.line(P(786, 255), P(820, 290), P(840, 340), P(838, 390), P(812, 425), P(786, 442), stroke: stroke(paint: c-metal2, thickness: 7pt))
  draw.line(P(786, 255), P(820, 290), P(840, 340), P(838, 390), P(812, 425), P(786, 442), stroke: stroke(paint: c-metal, thickness: 4pt))
  box(816, 284, 838, 308, fill: c-dark, st: thin, rad: 4)
  box(830, 372, 850, 396, fill: c-dark, st: thin, rad: 4)
  // 下部铜接头与底部筒体
  cyl(760, 802, 445, 525, fill: c-gold, ry: 7)
  cyl(766, 796, 525, 612, fill: c-metal, ry: 5)

  // 右下角视窗插图：圆角黑框 + 棕褐色内壁同心圆 + 中央金属圆盘
  draw.rect(P(866, 444), P(1038, 600), radius: 12 * u, fill: rgb("#3A3532"), stroke: stroke(paint: c-ink, thickness: 2.6pt))
  draw.circle(P(952, 520), radius: 72 * u, fill: c-brown, stroke: stroke(paint: rgb("#3A2A20"), thickness: 1.2pt))
  draw.circle(P(952, 525), radius: 48 * u, fill: rgb("#7A5A44"), stroke: stroke(paint: rgb("#4A3728"), thickness: 1pt))
  draw.circle(P(952, 545), radius: 26 * u, fill: rgb("#B9B4AE"), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.circle(P(952, 521), radius: 14 * u, fill: rgb("#2B2D2F"), stroke: stroke(paint: c-ink, thickness: 1pt))
})
