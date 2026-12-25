// =====================================================================
// 图 12.6 —— 消极偏见 / 积极偏见：同一面孔的模糊化人物照片对照
// 原图：fig12_6.png（700×560 px）
// 两幅带细边框的肖像（眼睛区域模糊），上方为中文标题，
// 下方为对应的中文情境说明。肖像以矢量近似示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 700
#let PH = 560
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.4pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// 眼睛区域模糊带（半透明灰褐条带叠加）
#let blur-band(x1, x2, y1, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#8f8880").transparentize(12%), stroke: none)
  draw.rect(P(x1, y1 + 4), P(x2, y1 + 26), fill: rgb("#aaa39a").transparentize(35%), stroke: none)
  draw.rect(P(x1, y2 - 24), P(x2, y2 - 4), fill: rgb("#7f786f").transparentize(35%), stroke: none)
  draw.circle(P((x1 + x2) / 2 - 42, (y1 + y2) / 2), radius: (38 * u, 24 * u), fill: rgb("#7a726a").transparentize(55%), stroke: none)
  draw.circle(P((x1 + x2) / 2 + 42, (y1 + y2) / 2), radius: (38 * u, 24 * u), fill: rgb("#7a726a").transparentize(55%), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 标题 ----------
  draw.content(P(185, 28), text(size: 14pt, weight: "bold")[消极偏见], anchor: "center")
  draw.content(P(515, 28), text(size: 14pt, weight: "bold")[积极偏见], anchor: "center")

  // ================= 左侧肖像（年长、灰发、白衬衫、露齿笑） =================
  draw.rect(P(35, 70), P(335, 430), fill: rgb("#d9a85a"), stroke: (paint: rgb("#777777"), thickness: 1pt))
  // 背景虚化色块
  draw.rect(P(35, 286), P(335, 430), fill: rgb("#a8845a"), stroke: none)
  // 肩与白色 T 恤
  draw.line(P(45, 430), P(62, 350), P(120, 320), P(185, 312), P(255, 320), P(310, 352), P(328, 430),
    close: true, fill: rgb("#f1efea"), stroke: none)
  // 颈部
  draw.line(P(152, 310), P(152, 352), P(218, 352), P(220, 306), close: true, fill: rgb("#d49a72"), stroke: none)
  // 头部与脸
  draw.circle(P(185, 208), radius: (76 * u, 96 * u), fill: rgb("#dca77f"), stroke: none)
  draw.line(P(120, 190), P(124, 150), P(150, 112), P(190, 100), P(236, 112), P(258, 150), P(252, 194),
    P(242, 160), P(212, 142), P(170, 142), P(138, 164), close: true, fill: rgb("#a8a29a"), stroke: none)
  // 灰白胡须
  draw.line(P(130, 252), P(145, 300), P(185, 326), P(228, 300), P(240, 252), P(228, 284), P(185, 302),
    P(146, 284), close: true, fill: rgb("#b9b4ad"), stroke: none)
  // 笑口与牙齿
  draw.line(P(152, 280), P(170, 292), P(200, 292), P(220, 280), P(198, 302), P(170, 302), close: true,
    fill: rgb("#7a3a30"), stroke: none)
  draw.line(P(158, 284), P(172, 290), P(200, 290), P(214, 284), stroke: (paint: rgb("#f0ece2"), thickness: 4pt))
  // 鼻
  draw.line(P(184, 230), P(178, 262), P(196, 262), stroke: (paint: rgb("#b97f5a"), thickness: 1.6pt))
  // 模糊眼带
  blur-band(38, 332, 176, 268)

  // ================= 右侧肖像（深发、胡须、深蓝外套、微抿嘴） =================
  draw.rect(P(365, 70), P(665, 430), fill: rgb("#c9c7bd"), stroke: (paint: rgb("#777777"), thickness: 1pt))
  // 肩与深蓝外套
  draw.line(P(372, 430), P(392, 352), P(448, 326), P(515, 318), P(584, 328), P(638, 354), P(658, 430),
    close: true, fill: rgb("#1b2440"), stroke: none)
  // 白衬衫领口
  draw.line(P(486, 330), P(500, 398), P(528, 398), P(544, 330), close: true, fill: rgb("#f4f4f2"), stroke: none)
  // 颈部
  draw.line(P(482, 312), P(482, 356), P(548, 356), P(548, 308), close: true, fill: rgb("#d29c76"), stroke: none)
  // 头部与脸
  draw.circle(P(515, 224), radius: (78 * u, 98 * u), fill: rgb("#ddb08c"), stroke: none)
  // 深色短发
  draw.line(P(438, 188), P(446, 146), P(474, 118), P(516, 108), P(560, 120), P(586, 150), P(592, 190),
    P(576, 156), P(546, 136), P(512, 132), P(478, 140), P(452, 162), close: true, fill: rgb("#4a4a4e"), stroke: none)
  // 络腮胡须
  draw.line(P(450, 252), P(462, 306), P(492, 330), P(515, 334), P(540, 330), P(570, 306), P(582, 252),
    P(568, 296), P(538, 312), P(515, 314), P(492, 312), P(462, 296), close: true, fill: rgb("#4b4a4c"), stroke: none)
  // 嘴（微抿）
  draw.line(P(488, 292), P(515, 299), P(542, 292), stroke: (paint: rgb("#6a3a30"), thickness: 2pt))
  // 鼻
  draw.line(P(514, 246), P(508, 276), P(526, 276), stroke: (paint: rgb("#b98662"), thickness: 1.6pt))
  // 模糊眼带
  blur-band(368, 662, 190, 282)

  // ---------- 中文情境说明 ----------
  draw.content(P(185, 486), text(size: 11.4pt)[他残忍地殴打妻子。], anchor: "center")
  draw.content(P(515, 486), text(size: 11.4pt)[他在一次抢劫中], anchor: "center")
  draw.content(P(515, 520), text(size: 11.4pt)[为保护孩子而死。], anchor: "center")
})
