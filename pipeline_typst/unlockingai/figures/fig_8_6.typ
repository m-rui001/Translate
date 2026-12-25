// =====================================================================
// 图 8.6 —— 模糊灰度图像上的标注示意：两条倾斜深色柱状结构（腿/杆），
// 一条橙色矩形框选区域；框内与下方有若干红色小框、点与竖线标记。
// 原图：figures/fig_8_6.png（617×319 px）
// 说明：原图为低分辨率模糊照片/热像，以平滑灰阶色带与几何标记示意近似；
// 橙色框（218–374, 66–178）与红色标记布局按原图像素测量还原。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 319
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 模糊灰度背景 ----------
  draw.rect(P(8, 12), P(609, 308), fill: rgb("#f3f3f3"), stroke: none)
  // 左侧深色柱（从右上斜向左下）
  draw.line(P(92, 10), P(196, 10), P(150, 300), P(46, 300), close: true, fill: rgb("#6a6a6a"), stroke: none)
  draw.line(P(112, 10), P(176, 10), P(130, 300), P(66, 300), close: true, fill: rgb("#3f3f3f"), stroke: none)
  draw.line(P(176, 10), P(196, 10), P(150, 290), P(128, 290), close: true, fill: rgb("#9a9a9a"), stroke: none)
  // 中间深色柱（较粗，从右上斜向左下）
  draw.line(P(266, 10), P(375, 10), P(315, 300), P(206, 300), close: true, fill: rgb("#5a5a5a"), stroke: none)
  draw.line(P(290, 10), P(352, 10), P(292, 300), P(230, 300), close: true, fill: rgb("#2e2e2e"), stroke: none)
  draw.line(P(356, 10), P(375, 10), P(305, 290), P(282, 290), close: true, fill: rgb("#9a9a9a"), stroke: none)
  // 底部深色区域（左下至中部）+ 右下角暗块
  draw.line(P(8, 246), P(120, 242), P(240, 264), P(318, 294), P(320, 310), P(8, 310), close: true, fill: rgb("#4a4a4a"), stroke: none)
  draw.line(P(8, 268), P(130, 262), P(250, 282), P(320, 300), P(320, 310), P(8, 310), close: true, fill: rgb("#262626"), stroke: none)
  draw.line(P(455, 310), P(480, 270), P(540, 258), P(608, 268), P(608, 310), close: true, fill: rgb("#4a4a4a"), stroke: none)
  draw.line(P(490, 310), P(520, 282), P(608, 280), P(608, 310), close: true, fill: rgb("#262626"), stroke: none)

  // ---------- 橙色矩形框 ----------
  draw.rect(P(218, 66), P(374, 178), stroke: 2pt + rgb("#e8a020"))

  // ---------- 红色标记 ----------
  let R = rgb("#d81e1e")
  // 框内：竖线 + 上下点 + 中部小方框套点
  draw.line(P(282, 98), P(282, 156), stroke: 1.0pt + R)
  draw.circle(P(282, 96), radius: 2.2 * u, fill: R, stroke: none)
  draw.circle(P(282, 158), radius: 2.0 * u, fill: R, stroke: none)
  draw.rect(P(272, 120), P(291, 134), stroke: 1.2pt + R)
  draw.circle(P(282, 127), radius: 1.5 * u, fill: R, stroke: none)
  // 下方红色小框与点（沿底部从左到右）
  draw.rect(P(122, 246), P(134, 264), stroke: 1.2pt + R)
  draw.rect(P(146, 262), P(156, 272), stroke: 1.2pt + R)
  draw.circle(P(220, 264), radius: 1.8 * u, fill: R, stroke: none)
  draw.rect(P(232, 266), P(248, 276), stroke: 1.2pt + R)
  draw.line(P(236, 271), P(244, 271), stroke: 1.0pt + R)
  draw.circle(P(264, 268), radius: 1.8 * u, fill: R, stroke: none)
  draw.rect(P(258, 268), P(268, 278), stroke: 1.0pt + R)
  draw.rect(P(286, 276), P(294, 286), stroke: 1.2pt + R)
})
