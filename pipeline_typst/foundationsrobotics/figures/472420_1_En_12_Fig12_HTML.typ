// 图 12.12  HINGE_ARM_BENT 零件图（主视图、侧视图、轴测图与标题栏）
// 原图 1358×947
#import "_kit.typ": *
#fig(1358, 947, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 3pt)
  let thin = st(blk, 1.2pt)
  let fnt = "Consolas"
  // 外边框
  rect(32, 22, 1330, 888, fill: white, stroke: st(blk, 2pt))
  // ============ 主视图 ============
  // 轮廓：上方圆头板 + 下方圆环
  let cx = 350
  // 顶部圆头
  circle(cx, 172, 74, fill: white, stroke: lw)
  // 中间直板
  pl(((cx - 74, 172), (cx - 74, 415), (cx + 74, 415), (cx + 74, 172)), stroke: lw)
  // 底部大圆环
  circle(cx, 505, 96, fill: white, stroke: lw)
  circle(cx, 505, 48, fill: white, stroke: lw)
  // 消除直板与圆环交叠处：重新以白色覆盖顶部圆内与环内部（已由白填充处理）
  // 两个小孔
  circle(cx, 282, 18, fill: white, stroke: lw)
  circle(cx, 350, 18, fill: white, stroke: lw)
  // 中心线（点划线）
  let cl(a, b) = {
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let n = int(len / 34)
    for i in range(0, n) {
      let t0 = i / n
      let t1 = (i + 0.6) / n
      ln((a.at(0) + dx * t0, a.at(1) + dy * t0), (a.at(0) + dx * t1, a.at(1) + dy * t1), stroke: st(blk, 1pt))
    }
  }
  cl((cx, 60), (cx, 640))
  cl((cx - 160, 505), (cx + 160, 505))
  cl((cx - 100, 505), (cx + 100, 505))
  cl((cx - 110, 282), (cx + 110, 282))
  cl((cx - 110, 350), (cx + 110, 350))
  // 主视图尺寸
  // 15 与 60
  arr((218, 282), (218, 350), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((200, 282), (232, 282), stroke: thin)
  ln((200, 350), (232, 350), stroke: thin)
  txt(196, 316, "15", size: 17pt, anchor: "east", font: fnt)
  arr((218, 505), (218, 172), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((196, 505), (232, 505), stroke: thin)
  ln((196, 172), (232, 172), stroke: thin)
  txt(200, 338, "60", size: 17pt, anchor: "east", font: fnt)
  ln((196, 200), (232, 200), stroke: thin)
  // Ø25 与 Ø8
  let leader(a, b) = {
    ln(a, b, stroke: thin)
    arr(b, (b.at(0) + 30, b.at(1) + 22), col: blk, t: 1.2pt, scale: 0.4)
  }
  ln((414, 130), (490, 130), stroke: thin)
  txt(495, 128, "Ø 25 +0.1 / -0.1", size: 17pt, anchor: "west", font: fnt)
  arr((490, 130), (410, 128), col: blk, t: 1.2pt, scale: 0.4)
  ln((cx + 18, 286), (490, 286), stroke: thin)
  txt(495, 284, "Ø 8 +0.1 / -0.1", size: 17pt, anchor: "west", font: fnt)
  txt(495, 312, "2 处典型", size: 17pt, anchor: "west", font: fnt)
  // R4 标注
  txt(258, 426, "R4", size: 17pt, anchor: "east", font: fnt)
  arr((264, 426), (300, 446), col: blk, t: 1.2pt, scale: 0.4)
  txt(466, 426, "R4", size: 17pt, anchor: "west", font: fnt)
  arr((462, 426), (430, 446), col: blk, t: 1.2pt, scale: 0.4)
  // 底部孔径标注
  ln((306, 505), (200, 600), stroke: thin)
  arr((260, 566), (306, 505), col: blk, t: 1.2pt, scale: 0.4)
  txt(196, 592, "Ø 20.04 +0.01 / 0", size: 17pt, anchor: "east", font: fnt)
  ln((430, 558), (466, 596), stroke: thin)
  arr((456, 582), (424, 546), col: blk, t: 1.2pt, scale: 0.4)
  txt(470, 596, "Ø 40", size: 17pt, anchor: "west", font: fnt)
  // ============ 侧视图 ============
  // 顶部厚度 15 与板厚 5
  arr((636, 206), (676, 206), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((620, 206), (700, 206), stroke: thin)
  txt(658, 196, "15", size: 17pt, anchor: "south", font: fnt)
  // 侧视轮廓：上直段、弯折段、下直段
  let side-outline = (
    ((644, 246), (662, 246), (662, 372), (668, 392), (668, 574), (650, 574), (650, 392), (644, 372)),
  )
  pl(((644, 246), (662, 246), (662, 372), (668, 392), (668, 574), (650, 574), (650, 392), (644, 372)), stroke: lw, close: true)
  // 侧视图板厚 5 尺寸
  ln((662, 260), (740, 260), stroke: thin)
  ln((668, 268), (740, 268), stroke: thin)
  arr((720, 248), (720, 276), col: blk, t: 1.1pt, scale: 0.35, both: true)
  txt(742, 264, "5", size: 17pt, anchor: "west", font: fnt)
  // 侧视图高度尺寸 34.58 与 26.54
  arr((612, 392), (612, 574), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((592, 392), (632, 392), stroke: thin)
  ln((592, 574), (632, 574), stroke: thin)
  txt(606, 484, "34.58", size: 17pt, anchor: "east", font: fnt)
  arr((792, 392), (792, 574), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((676, 392), (806, 392), stroke: thin)
  ln((676, 574), (806, 574), stroke: thin)
  txt(806, 484, "26.54", size: 17pt, anchor: "west", font: fnt)
  // R4、R4、R1、R1
  txt(600, 356, "R4", size: 17pt, anchor: "east", font: fnt)
  arr((604, 356), (640, 384), col: blk, t: 1.2pt, scale: 0.35)
  txt(690, 418, "R4", size: 17pt, anchor: "west", font: fnt)
  arr((688, 410), (672, 398), col: blk, t: 1.2pt, scale: 0.35)
  txt(608, 600, "R1", size: 17pt, anchor: "east", font: fnt)
  arr((612, 594), (646, 572), col: blk, t: 1.2pt, scale: 0.35)
  txt(700, 600, "R1", size: 17pt, anchor: "west", font: fnt)
  arr((696, 594), (668, 572), col: blk, t: 1.2pt, scale: 0.35)
  // ============ 轴测图（灰度着色示意） ============
  let c1 = rgb("#6f6f6f")
  let c2 = rgb("#4a4a4a")
  let c3 = rgb("#8a8a8a")
  // 圆环（椭圆）
  ellipse(1070, 320, 66, 92, fill: c2, stroke: none)
  ellipse(1064, 314, 66, 86, fill: c3, stroke: none)
  ellipse(1062, 308, 38, 54, fill: white, stroke: none)
  ellipse(1068, 310, 38, 54, fill: c3, stroke: none)
  // 竖板（带弯折）
  pl(((1022, 250), (1108, 150), (1136, 164), (1142, 360), (1060, 372), (1040, 332)), fill: c1, stroke: none, close: true)
  pl(((1022, 250), (1022, 160), (1052, 128), (1108, 150)), fill: c3, stroke: none, close: true)
  // 两个小孔
  ellipse(1062, 190, 14, 18, fill: c2, stroke: none)
  ellipse(1048, 240, 14, 18, fill: c2, stroke: none)
  txt(1104, 424, "透视图", size: 20pt, anchor: "center", font: fnt)
  // ============ 注释 ============
  txt(84, 742, "注：", size: 15pt, anchor: "west", font: fnt)
  txt(84, 780, "1. 材料：304 不锈钢板", size: 15pt, anchor: "west", font: fnt)
  txt(84, 812, "2. 数量：2", size: 15pt, anchor: "west", font: fnt)
  // ============ 标题栏 ============
  let tx0 = 512
  let tx1 = 1330
  let ty0 = 742
  let ty1 = 888
  rect(tx0, ty0, tx1, ty1, fill: white, stroke: st(blk, 2pt))
  ln((tx0, ty0 + 58), (tx1, ty0 + 58), stroke: st(blk, 1.4pt))
  ln((tx0, ty0 + 112), (tx1, ty0 + 112), stroke: st(blk, 1.4pt))
  ln((790, ty0), (790, ty1), stroke: st(blk, 1.4pt))
  ln((tx0 + 300, ty0 + 58), (tx0 + 300, ty1), stroke: st(blk, 1.4pt))
  ln((tx0 + 460, ty0 + 112), (tx0 + 460, ty1), stroke: st(blk, 1.4pt))
  ln((tx0 + 600, ty0 + 112), (tx0 + 600, ty1), stroke: st(blk, 1.4pt))
  ln((tx0 + 700, ty0 + 112), (tx0 + 700, ty1), stroke: st(blk, 1.4pt))
  // 投影符号（左侧小格）
  circle(tx0 + 110, ty0 + 28, 20, fill: white, stroke: st(blk, 1.6pt))
  circle(tx0 + 110, ty0 + 28, 9, fill: white, stroke: st(blk, 1.6pt))
  pl(((tx0 + 160, ty0 + 8), (tx0 + 220, ty0 + 16), (tx0 + 220, ty0 + 40), (tx0 + 160, ty0 + 48)), stroke: st(blk, 1.6pt), close: true)
  txt(tx0 + 16, ty0 + 28, "不按比例", size: 15pt, anchor: "west", font: fnt)
  let notes2 = ("UNLESS OTHERWISE STATED:", "- GENERAL TOLERANCES TO BE ± 0.2", "- ALL DIMENSIONS IN MILLIMETERS", "- DRAWN TO AS1100")
  for (i, s) in notes2.enumerate() {
    txt(tx0 + 14, ty0 + 76 + i * 22, s, size: 12.5pt, anchor: "west", font: fnt)
  }
  txt(802, ty0 + 12, "名称", size: 10pt, anchor: "west", font: fnt)
  txt(1140, ty0 + 36, "堪培拉大学", size: 21pt, anchor: "center", font: fnt)
  txt(802, ty0 + 68, "标题", size: 10pt, anchor: "west", font: fnt)
  txt(1120, ty0 + 88, "HINGE_ARM_BENT", size: 20pt, anchor: "center", font: fnt)
  txt(tx0 + 18, ty0 + 124, "比例", size: 10pt, anchor: "west", font: fnt)
  txt(tx0 + 80, ty0 + 136, "1:1", size: 14pt, anchor: "center", font: fnt)
  txt(tx0 + 312, ty0 + 124, "日期", size: 10pt, anchor: "west", font: fnt)
  txt(tx0 + 380, ty0 + 136, "25-8-2021", size: 14pt, anchor: "center", font: fnt)
  txt(tx0 + 474, ty0 + 124, "图号", size: 10pt, anchor: "west", font: fnt)
  txt(tx0 + 530, ty0 + 136, "3-7", size: 14pt, anchor: "center", font: fnt)
  txt(tx0 + 660, ty0 + 136, "A3", size: 20pt, anchor: "center", font: fnt)
})
