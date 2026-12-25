// =====================================================================
// 图 5.29 —— 管件内高压/渐进成形工艺阶段 II–IV 示意
// 原图：figures/fig05-29.png（658×427）
// 说明：浅灰长条为管；深灰块为芯棒/进给块；白色带箭头框为刀具；
//       虚线为模具/夹具轮廓；上下四阶段用空心箭头连接。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 658
#let H = 427
#let wcm = 12.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7pt, anchor: "center", fill: black, rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let arr(a, b, t: 1.2pt, paint: black) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint),
  mark: (end: "stealth", fill: paint, scale: 0.42),
)
#let hollow(a, b) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(0.6pt, black),
  mark: (end: "triangle", fill: white, scale: 1.3),
)
// 左端断开符号（Z 字折线）
#let wavleft(x, y0, y1) = {
  ln((x, y0), (x + 4, y0 + 5), t: 0.6pt)
  ln((x + 4, y0 + 5), (x, y0 + 10), t: 0.6pt)
  ln((x, y1 - 10), (x + 4, y1 - 5), t: 0.6pt)
  ln((x + 4, y1 - 5), (x, y1), t: 0.6pt)
}
// 刀具框（带内部双箭头与右向粗箭头）
#let toolbox(x0, y0, x1, y1, with-down: false) = {
  draw.line(P(x0, y0), P(x1, y0), P(x1 + 10, y1), P(x0 - 6, y1), close: true,
    fill: white, stroke: st(0.8pt, black))
  txt((x0 + x1) / 2, (y0 + y1) / 2 + 1, [刀具], size: 9pt)
  if with-down {
    draw.line(P(x1 + 30, y0 + 4), P(x1 + 30, y0 + 18), stroke: st(2.4pt, black),
      mark: (start: "stealth", end: "stealth", fill: black, scale: 0.4))
    draw.line(P(x1 + 30, y0 + 11), P(x1 + 30, y1 - 4), stroke: st(2.4pt, black),
      mark: (end: "stealth", fill: black, scale: 0.4))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左侧工艺阶段轴 ============
  arr((52, 24), (52, 420), t: 1.1pt)
  txt(20, 228, [工艺阶段], size: 10pt, rot: 270deg)
  // 阶段编号框
  for (yy, label) in ((34, [I]), (148, [II]), (248, [III]), (358, [IV])) {
    draw.rect(P(62, yy), P(96, yy + 34), fill: none, stroke: st(0.7pt, black))
    txt(79, yy + 18, label, size: 10pt)
  }

  // ============ 阶段 I ============
  // 管（浅灰带）
  draw.rect(P(112, 36), P(592, 52), fill: rgb("#b4b4b4"), stroke: none)
  wavleft(112, 36, 52)
  // 两段芯棒
  draw.rect(P(154, 62), P(378, 96), fill: rgb("#7a7a7a"), stroke: none)
  draw.rect(P(390, 62), P(580, 96), fill: rgb("#7a7a7a"), stroke: none)
  // 芯棒右端倒角
  draw.line(P(580, 62), P(588, 79), P(580, 96), close: true, fill: rgb("#7a7a7a"), stroke: none)
  txt(236, 80, [芯棒], size: 9pt, fill: white)
  txt(474, 80, [芯棒], size: 9pt, fill: white)
  // 芯棒下方虚线
  draw.line(P(150, 106), P(580, 106), stroke: (paint: black, thickness: 0.5pt, dash: (4pt, 3pt)))
  // 刀具
  toolbox(150, 22, 240, 52)
  draw.line(P(172, 12), P(172, 30), stroke: st(2.6pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.4))
  arr((212, 28), (250, 28), t: 4.2pt)
  txt(536, 36, [管], size: 9pt)
  // 管右端断开斜线
  ln((590, 30), (586, 44), t: 0.6pt)
  ln((594, 38), (590, 52), t: 0.6pt)

  hollow((320, 112), (320, 138))

  // ============ 阶段 II ============
  draw.rect(P(112, 152), P(592, 168), fill: rgb("#b4b4b4"), stroke: none)
  wavleft(112, 152, 168)
  draw.line(P(118, 152), P(160, 158), P(160, 168), close: true, fill: rgb("#c8c8c8"), stroke: none)
  // 管上小的凸起（成形特征）
  draw.line(P(258, 152), P(266, 164), P(276, 164), P(284, 152), close: true, fill: rgb("#8a8a8a"), stroke: none)
  // 芯棒（中间一段）
  draw.rect(P(240, 182), P(492, 216), fill: rgb("#9a9a9a"), stroke: none)
  txt(300, 200, [芯棒], size: 9pt, fill: white)
  draw.circle(P(474, 199), radius: 3.5 * u, fill: white, stroke: none)
  // 两个深黑夹紧块
  draw.rect(P(300, 182), P(330, 218), fill: rgb("#111111"), stroke: none)
  draw.rect(P(446, 182), P(476, 218), fill: rgb("#111111"), stroke: none)
  // 夹具（左侧小块）
  draw.rect(P(110, 176), P(122, 200), fill: rgb("#b8b8b8"), stroke: st(0.5pt, rgb("#666666")))
  ln((126, 194), (240, 198), t: 0.7pt)
  // 箭头与标记
  arr((264, 198), (230, 198), t: 1.4pt)
  txt(166, 196, [夹紧夹具], size: 9pt)
  txt(602, 190, [功能], size: 9pt, anchor: "west")
  txt(602, 214, [材料], size: 9pt, anchor: "west")
  // 虚线
  draw.line(P(110, 224), P(580, 224), stroke: (paint: black, thickness: 0.5pt, dash: (4pt, 3pt)))

  hollow((320, 232), (320, 256))

  // ============ 阶段 III ============
  draw.rect(P(112, 266), P(592, 282), fill: rgb("#b4b4b4"), stroke: none)
  wavleft(112, 266, 282)
  draw.line(P(118, 266), P(170, 272), P(170, 282), close: true, fill: rgb("#c8c8c8"), stroke: none)
  // 芯棒（右侧）
  draw.rect(P(360, 292), P(580, 318), fill: rgb("#9a9a9a"), stroke: none)
  draw.line(P(580, 292), P(588, 305), P(580, 318), close: true, fill: rgb("#9a9a9a"), stroke: none)
  txt(466, 309, [芯棒], size: 9pt, fill: white)
  // 黑块
  draw.rect(P(258, 284), P(288, 322), fill: rgb("#111111"), stroke: none)
  draw.rect(P(360, 292), P(388, 324), fill: rgb("#111111"), stroke: none)
  // 刀具
  toolbox(456, 268, 560, 296, with-down: true)
  arr((555, 278), (592, 278), t: 4pt)
  arr((350, 306), (310, 306), t: 1.4pt)
  // 虚线
  draw.line(P(112, 330), P(600, 330), stroke: (paint: black, thickness: 0.5pt, dash: (4pt, 3pt)))

  hollow((320, 340), (320, 360))

  // ============ 阶段 IV ============
  draw.rect(P(112, 368), P(600, 382), fill: rgb("#b4b4b4"), stroke: none)
  wavleft(112, 368, 382)
  draw.line(P(118, 368), P(180, 376), P(180, 382), close: true, fill: rgb("#c8c8c8"), stroke: none)
  // 芯棒
  draw.rect(P(384, 392), P(560, 416), fill: rgb("#9a9a9a"), stroke: none)
  txt(466, 409, [芯棒], size: 9pt, fill: white)
  // 黑块
  draw.rect(P(248, 390), P(276, 420), fill: rgb("#111111"), stroke: none)
  draw.rect(P(344, 390), P(372, 420), fill: rgb("#111111"), stroke: none)
  // F_pre 预紧力双箭头
  draw.line(P(286, 405), P(334, 405), stroke: st(1pt, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.4))
  txt(310, 392, [$F_"pre"$], size: 9pt)
  // 刀具
  toolbox(516, 366, 620, 394, with-down: true)
  arr((615, 376), (650, 376), t: 4pt)
  // 虚线
  draw.line(P(112, 424), P(560, 424), stroke: (paint: black, thickness: 0.5pt, dash: (4pt, 3pt)))
  arr((602, 420), (636, 420), t: 1.2pt)
})
