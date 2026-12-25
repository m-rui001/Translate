// =====================================================================
//  图 ch12_fig02 —— 人耳解剖结构示意：外耳（耳廓/外耳道）、中耳（鼓膜/听小骨）、
//  内耳（半规管/耳蜗/听神经）及耳蜗不同频率的位置对应（0.5/6/16 kHz）
//  原图：figures/ch12_fig02.png（685×519）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 519, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 519 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let fillc = rgb("#d8c0dc")
#let fill2 = rgb("#e8d0e8")

#context canvas({
  draw.rect(P(0, 0), P(685, 519), fill: white, stroke: none)

  // ---------- 顶部大括号与分区 ----------
  txt(95, 24, [外耳], size: 12pt)
  txt(310, 24, [中耳], size: 12pt)
  txt(560, 24, [内耳], size: 12pt)
  draw.line(P(20, 42), P(178, 42), stroke: st(ink, 0.8pt))
  draw.line(P(20, 42), P(20, 32), stroke: st(ink, 0.8pt))
  draw.line(P(178, 42), P(178, 52), stroke: st(ink, 0.8pt))
  draw.line(P(220, 42), P(405, 42), stroke: st(ink, 0.8pt))
  draw.line(P(220, 42), P(220, 52), stroke: st(ink, 0.8pt))
  draw.line(P(405, 42), P(405, 52), stroke: st(ink, 0.8pt))
  draw.line(P(415, 42), P(650, 42), stroke: st(ink, 0.8pt))
  draw.line(P(415, 42), P(415, 52), stroke: st(ink, 0.8pt))
  draw.line(P(650, 42), P(650, 32), stroke: st(ink, 0.8pt))

  // ---------- 耳廓与外耳道 ----------
  // 耳廓外轮廓
  let pinna = ((78, 110), (40, 150), (30, 220), (45, 300), (70, 350), (80, 300), (72, 250), (90, 210), (120, 200), (160, 210), (200, 230))
  draw.line(..pinna.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.8pt), smooth: true)
  draw.line(P(78, 110), P(105, 130), P(120, 170), P(105, 195), P(85, 180), P(90, 150), P(110, 185), stroke: st(ink, 1.4pt))
  // 外耳道（水平管道）
  draw.line(P(120, 225), P(330, 225), stroke: st(ink, 1.6pt))
  draw.line(P(110, 285), P(330, 285), stroke: st(ink, 1.6pt))
  draw.line(P(120, 225), P(110, 285), stroke: st(ink, 1.4pt))
  // 填充外耳道与耳廓
  let canal-fill = ((100, 228), (100, 282), (330, 282), (330, 228))
  draw.line(..canal-fill.map(p => P(p.at(0), p.at(1))), fill: fill2, stroke: none, close: true)
  // 耳廓内部紫色填充
  draw.line(P(75, 115), P(48, 160), P(42, 230), P(55, 300), P(70, 330), P(80, 280), P(74, 240), P(92, 205), P(130, 208), P(180, 218), P(180, 225), P(120, 225), P(110, 285), P(90, 290), P(75, 250), P(82, 190), P(100, 160), P(78, 140), stroke: st(ink, 1.4pt), fill: fillc, close: true)

  // ---------- 鼓膜（椭圆斜线）----------
  draw.circle(P(338, 255), radius: (11 * u, 36 * u), fill: rgb("#f0e8f4"), stroke: st(ink, 1.6pt))

  // ---------- 听小骨（锤骨、砧骨、镫骨）----------
  // 锤骨
  draw.line(P(360, 240), P(385, 225), P(400, 250), stroke: st(ink, 1.6pt))
  draw.circle(P(362, 242), radius: 6 * u, fill: fillc, stroke: st(ink, 1.2pt))
  // 砧骨
  draw.line(P(400, 250), P(420, 235), P(430, 260), stroke: st(ink, 1.6pt))
  draw.circle(P(425, 250), radius: 5 * u, fill: fillc, stroke: st(ink, 1.2pt))
  // 镫骨
  draw.line(P(430, 260), P(445, 268), stroke: st(ink, 1.6pt))
  draw.circle(P(447, 268), radius: 5 * u, fill: fillc, stroke: st(ink, 1.2pt))
  draw.line(P(450, 264), P(466, 258), stroke: st(ink, 1.2pt))
  draw.line(P(450, 273), P(466, 280), stroke: st(ink, 1.2pt))
  draw.line(P(466, 258), P(466, 280), stroke: st(ink, 1.2pt))

  // ---------- 内耳：半规管、耳蜗、听神经 ----------
  // 半规管（三个环）
  draw.circle(P(500, 170), radius: (38 * u, 34 * u), stroke: st(ink, 1.5pt), fill: none)
  draw.circle(P(545, 180), radius: (30 * u, 26 * u), stroke: st(ink, 1.5pt), fill: none)
  draw.circle(P(520, 130), radius: (24 * u, 22 * u), stroke: st(ink, 1.5pt), fill: none)
  // 耳蜗螺旋
  draw.circle(P(530, 250), radius: 42 * u, fill: fillc, stroke: st(ink, 1.6pt))
  draw.line(P(530, 250), P(555, 225), P(570, 250), P(550, 272), P(528, 260), P(535, 240), P(550, 245), stroke: st(ink, 1.4pt), smooth: true)
  draw.line(P(558, 240), P(575, 235), stroke: st(ink, 1.2pt))
  // 听神经（VIII）
  draw.line(P(555, 300), P(610, 340), stroke: st(ink, 3pt))
  draw.line(P(600, 330), P(640, 355), stroke: st(ink, 1.2pt))

  // ---------- 咽鼓管 ----------
  draw.line(P(345, 300), P(390, 380), P(430, 430), stroke: st(ink, 1.5pt))
  draw.line(P(360, 295), P(400, 370), P(445, 420), stroke: st(ink, 1.5pt))
  draw.line(P(430, 430), P(445, 420), stroke: st(ink, 1.5pt))

  // ---------- 标注与引线 ----------
  txt(52, 452, [耳廓], size: 12pt)
  draw.line(P(68, 438), P(82, 330), stroke: st(ink, 0.7pt))
  txt(190, 330, [外部], size: 12pt, anchor: "west")
  txt(190, 346, [听觉], size: 12pt, anchor: "west")
  txt(190, 362, [管], size: 12pt, anchor: "west")
  draw.line(P(188, 340), P(250, 290), stroke: st(ink, 0.7pt))
  txt(300, 362, [鼓膜], size: 12pt)
  txt(300, 378, [膜], size: 12pt)
  draw.line(P(325, 358), P(338, 282), stroke: st(ink, 0.7pt))

  txt(372, 122, [锤骨], size: 12pt)
  draw.line(P(390, 136), P(366, 232), stroke: st(ink, 0.7pt))
  txt(372, 182, [砧骨], size: 12pt)
  draw.line(P(398, 196), P(418, 240), stroke: st(ink, 0.7pt))
  txt(520, 104, [半规管], size: 12pt)
  txt(520, 120, [半规管], size: 12pt)
  draw.line(P(520, 132), P(520, 140), stroke: st(ink, 0.7pt))
  txt(390, 330, [镫骨], size: 12pt)
  txt(390, 346, [(附着于], size: 11pt)
  txt(390, 362, [卵圆窗）], size: 11pt)
  draw.line(P(424, 326), P(452, 280), stroke: st(ink, 0.7pt))

  txt(490, 330, [耳蜗], size: 12pt)
  txt(490, 346, [神经（VIII）], size: 12pt)
  draw.line(P(520, 326), P(580, 318), stroke: st(ink, 0.7pt))
  txt(572, 382, [耳蜗], size: 12pt)
  draw.line(P(556, 368), P(548, 286), stroke: st(ink, 0.7pt))

  // 频率标签
  txt(596, 192, [0.5 kHz], size: 11pt)
  draw.line(P(582, 190), P(545, 178), stroke: st(ink, 0.7pt))
  txt(560, 172, [6 kHz], size: 11pt)
  draw.line(P(560, 184), P(535, 240), stroke: st(ink, 0.7pt))
  txt(566, 330, [16 kHz], size: 11pt)
  draw.line(P(566, 316), P(562, 278), stroke: st(ink, 0.7pt))
})