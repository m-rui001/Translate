// =====================================================================
// 图 5.2 —— 左：拟制造的原零件（面片网格）；右：用于优化的简化模型
// 原图：figures/fig5.2.jpg（614×268）
// 结构：两个二维型面：左侧为浅灰底 + 黑色粗线段边界表示的网格面片
//       模型（可见一个圆角槽和一个矩形孔）；右侧为实心灰色轮廓（含
//       顶部圆角和底部矩形孔），并有一条斜向加劲肋示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 614
#let H = 268
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：面片网格模型 =================
  // 浅灰底轮廓（近似 L 形带圆角）
  let leftShape = (
    (24, 14), (150, 14), (170, 30), (176, 74), (196, 96), (196, 160),
    (180, 184), (180, 244), (46, 244), (28, 226), (24, 160), (60, 150),
    (66, 120), (48, 104), (24, 96),
  )
  pl(leftShape, close: true, fill: rgb("#ededed"), stroke: st(rgb("#c0c0c0"), 1.0pt))
  // 网格面片：黑色粗边界线（沿型面轮廓的内部面片边界）
  let bold = 2.6pt + rgb("#2b2b2b")
  // 顶部水平面板边界
  ln((30, 26), (146, 26), stroke: bold)
  ln((150, 30), (168, 62), stroke: bold)
  ln((60, 44), (96, 44), stroke: bold)
  ln((100, 44), (134, 44), stroke: bold)
  ln((140, 44), (162, 44), stroke: bold)
  // 右侧竖直边界（分两段）
  ln((174, 78), (174, 128), stroke: bold)
  ln((174, 134), (174, 174), stroke: bold)
  // 顶部与槽的连接竖线
  ln((82, 26), (82, 44), stroke: bold)
  ln((130, 44), (130, 54), stroke: bold)
  ln((162, 44), (162, 84), stroke: bold)
  // 第一块（上）面板水平底边
  ln((72, 96), (110, 96), stroke: bold)
  ln((118, 96), (162, 96), stroke: bold)
  // 第二块（中）面板：圆角槽（白色带黑边）
  draw.rect(P(118, 96), P(162, 150), fill: rgb("#f8f8f8"), stroke: st(rgb("#2b2b2b"), 2.0pt), radius: 3pt)
  // 槽内白色小圆角孔
  draw.rect(P(126, 106), P(156, 128), fill: white, stroke: st(rgb("#2b2b2b"), 1.8pt), radius: 5pt)
  // 中面板下边界
  ln((24, 152), (66, 152), stroke: bold)
  ln((72, 152), (110, 152), stroke: bold)
  ln((118, 152), (160, 152), stroke: bold)
  // 下面板：斜向面片
  ln((74, 172), (150, 172), stroke: bold)
  ln((74, 172), (70, 200), stroke: bold)
  ln((150, 172), (160, 200), stroke: bold)
  ln((70, 200), (116, 200), stroke: bold)
  ln((126, 200), (160, 200), stroke: bold)
  // 下面板内的白色圆角矩形
  draw.rect(P(92, 190), P(144, 218), fill: rgb("#f8f8f8"), stroke: st(rgb("#2b2b2b"), 1.8pt), radius: 4pt)
  // 底部与左侧斜线
  ln((42, 236), (132, 236), stroke: bold)
  ln((138, 236), (170, 236), stroke: bold)
  ln((24, 176), (58, 236), stroke: bold)
  ln((58, 236), (70, 200), stroke: bold)
  ln((28, 104), (62, 138), stroke: bold)

  // ================= 右：简化模型（实心灰色）=================
  let rightShape = (
    (306, 12), (424, 12), (438, 26), (474, 52), (500, 66), (524, 68),
    (536, 80), (542, 118), (548, 150), (546, 196), (536, 220), (516, 238),
    (330, 238), (310, 220), (306, 200), (306, 120), (368, 112), (376, 96),
    (356, 74), (318, 58), (306, 34),
  )
  pl(rightShape, close: true, fill: rgb("#9a9a9a"), stroke: st(rgb("#7a7a7a"), 0.8pt))
  // 右侧凹陷弧（型面过渡）
  pl(((474, 52), (462, 92), (444, 140), (438, 196), (446, 220)), stroke: st(rgb("#8a8a8a"), 1.2pt))
  // 底部矩形孔（白色圆角）
  draw.rect(P(402, 126), P(468, 150), fill: white, stroke: st(rgb("#c8c8c8"), 0.8pt), radius: 3pt)
  // 顶部圆角（白色）
  draw.rect(P(340, 12), P(390, 20), fill: rgb("#9a9a9a"), stroke: none)
  // 左侧斜向加劲板（浅色半透明）
  pl(((330, 100), (368, 108), (360, 130), (322, 120)), close: true, fill: rgb("#b8b8b8"), stroke: st(rgb("#8a8a8a"), 0.7pt))
  // 左下斜边（浅色）
  pl(((306, 200), (330, 238), (360, 238), (332, 196), (320, 150), (306, 150)), close: true, fill: rgb("#b0b0b0"), stroke: st(rgb("#8a8a8a"), 0.7pt))
})
