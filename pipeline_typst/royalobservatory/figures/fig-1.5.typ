// ============================================================
// 图 1.5 人物肖像（照片矢量示意近似）
// 原图：figures/fig-1.5.jpg（1230×1533 px）
// 浅灰暗角背景 + 深色西装、白衬衫、领结与蓄须男子头像，全部由矢量形状构成。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1230
#let PH = 1533
#let W = 11.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 背景柔光暗角 ----
  draw.circle(P(615, 790), radius: (590 * u, 750 * u), fill: rgb("#e9e9e9"), stroke: none)
  draw.circle(P(615, 790), radius: (480 * u, 620 * u), fill: rgb("#dedede"), stroke: none)
  draw.circle(P(615, 790), radius: (370 * u, 490 * u), fill: rgb("#d2d2d2"), stroke: none)

  // ---- 西装外套与双肩 ----
  let jacket = ((118, 1533), (130, 1330), (165, 1130), (235, 990), (370, 910), (500, 875),
    (630, 900), (760, 880), (890, 900), (1030, 970), (1110, 1090), (1145, 1260), (1158, 1533))
  draw.catmull(..jacket.map(p => P(p.at(0), p.at(1))), fill: rgb("#242424"), stroke: none, close: true)

  // 西装翻领（略亮的灰黑）
  draw.line(P(520, 890), P(585, 930), P(625, 1120), P(566, 1260), P(478, 1180), P(492, 990),
    fill: rgb("#323232"), stroke: none, close: true)
  draw.line(P(742, 890), P(838, 950), P(880, 1130), P(800, 1280), P(712, 1150), P(700, 960),
    fill: rgb("#323232"), stroke: none, close: true)
  // 翻领缝线
  draw.line(P(585, 935), P(625, 1120), P(566, 1258), stroke: (paint: rgb("#161616"), thickness: 1.2pt))
  draw.line(P(790, 935), P(820, 1120), P(760, 1260), stroke: (paint: rgb("#161616"), thickness: 1.2pt))

  // ---- 衬衫前襟与衣领 ----
  draw.line(P(545, 905), P(720, 895), P(700, 1150), P(640, 1330), P(565, 1150),
    fill: rgb("#ededed"), stroke: none, close: true)
  // 衣领两翼
  draw.line(P(505, 880), P(625, 835), P(608, 958), P(525, 995), fill: rgb("#f4f4f4"), stroke: none, close: true)
  draw.line(P(700, 835), P(832, 865), P(768, 995), P(672, 945), fill: rgb("#e4e4e4"), stroke: none, close: true)
  // 领结
  draw.line(P(575, 1005), P(640, 1035), P(578, 1072), fill: rgb("#1b1b1b"), stroke: none, close: true)
  draw.line(P(705, 1005), P(640, 1035), P(702, 1072), fill: rgb("#1b1b1b"), stroke: none, close: true)
  draw.circle(P(640, 1037), radius: 15 * u, fill: rgb("#101010"), stroke: none)

  // ---- 颈部 ----
  draw.line(P(555, 760), P(725, 760), P(745, 900), P(640, 955), P(540, 905),
    fill: rgb("#adadad"), stroke: none, close: true)
  // 下颌投影
  draw.line(P(555, 790), P(640, 870), P(735, 790), P(730, 850), P(640, 915), P(548, 845),
    fill: rgb("#989898"), stroke: none, close: true)

  // ---- 头部（面部轮廓）----
  let face = ((452, 430), (470, 340), (545, 280), (645, 262), (745, 272), (815, 322),
    (842, 420), (852, 540), (822, 665), (792, 762), (742, 832), (672, 872),
    (592, 862), (512, 822), (470, 742), (430, 650), (418, 540))
  draw.catmull(..face.map(p => P(p.at(0), p.at(1))), fill: rgb("#c9c9c9"), stroke: none, close: true)
  // 左侧面部阴影
  draw.line(P(460, 440), P(430, 560), P(436, 660), P(475, 760), P(520, 825), P(510, 760),
    P(478, 655), P(484, 540), fill: rgb("#b9b9b9"), stroke: none, close: true)
  // 右颊高光
  draw.circle(P(735, 610), radius: (55 * u, 70 * u), fill: rgb("#d2d2d2"), stroke: none)

  // ---- 头发 ----
  let hair = ((438, 440), (442, 335), (488, 258), (568, 215), (660, 203), (752, 224),
    (818, 280), (850, 360), (858, 478), (828, 440), (792, 372), (722, 342),
    (632, 346), (552, 362), (502, 412))
  draw.catmull(..hair.map(p => P(p.at(0), p.at(1))), fill: rgb("#2c2c2c"), stroke: none, close: true)
  // 鬓角
  draw.line(P(792, 380), P(842, 490), P(808, 532), P(770, 452), fill: rgb("#2c2c2c"), stroke: none, close: true)

  // ---- 耳朵 ----
  draw.circle(P(802, 545), radius: (38 * u, 58 * u), fill: rgb("#bdbdbd"), stroke: none)
  draw.line(P(790, 520), P(808, 545), P(798, 575), stroke: (paint: rgb("#9a9a9a"), thickness: 2pt))

  // ---- 眉毛与眼睛 ----
  draw.line(P(462, 472), P(500, 456), P(536, 464), stroke: (paint: rgb("#383838"), thickness: 7pt))
  draw.line(P(638, 462), P(680, 450), P(722, 460), stroke: (paint: rgb("#383838"), thickness: 7pt))
  // 左眼
  draw.line(P(472, 506), P(502, 498), P(530, 506), stroke: (paint: rgb("#3a3a3a"), thickness: 3pt))
  draw.circle(P(500, 504), radius: 10 * u, fill: rgb("#2c2c2c"), stroke: none)
  // 右眼
  draw.line(P(655, 500), P(684, 492), P(714, 500), stroke: (paint: rgb("#3a3a3a"), thickness: 3pt))
  draw.circle(P(684, 496), radius: 10 * u, fill: rgb("#2c2c2c"), stroke: none)

  // ---- 鼻与鼻翼阴影 ----
  draw.line(P(565, 490), P(520, 570), P(462, 632), stroke: (paint: rgb("#b0b0b0"), thickness: 3pt))
  draw.line(P(440, 640), P(456, 664), P(482, 668), stroke: (paint: rgb("#9c9c9c"), thickness: 4pt))
  draw.circle(P(448, 650), radius: 10 * u, fill: rgb("#8c8c8c"), stroke: none)

  // ---- 八字胡（浓密，向左侧下垂）----
  draw.line(P(392, 682), P(448, 664), P(530, 676), P(600, 706), P(588, 736), P(516, 742),
    P(438, 726), P(372, 712), fill: rgb("#2a2a2a"), stroke: none, close: true)
  draw.line(P(560, 742), P(620, 756), P(640, 780), P(580, 774), fill: rgb("#2a2a2a"), stroke: none, close: true)
  // 下唇与下巴阴影
  draw.line(P(500, 782), P(560, 790), P(610, 780), stroke: (paint: rgb("#b2b2b2"), thickness: 3pt))
  draw.line(P(560, 835), P(640, 852), P(710, 830), stroke: (paint: rgb("#b4b4b4"), thickness: 4pt))
})
