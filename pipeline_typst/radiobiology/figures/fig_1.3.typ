// =====================================================================
// 图 1.3（图 1.4 为同一张原图）—— 伦琴发现 X 射线时的史料拼版：
// 左上：伦琴（W. C. Röntgen）肖像；右上：伦琴拍摄的妻子手部 X 光片
// （含手写题记与维尔茨堡物理研究所椭圆印章）；
// 左下：被裁切的正文栏（含蓝色超链接 [5] 与 Fig. 1.4）；
// 右下：伦琴的合作者路德维希·蔡恩德（Ludwig Zehnder）肖像。
// 原图：fig_1.3.png（934×1440 px）
// 纯 CeTZ：照片以灰度矢量色块示意近似（人像/手部 X 光片/仪器），
// 所有可见文字逐行重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 1440
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.3pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
// 通用文字：content 可为字符串或富文本
#let T(x, y, s, size: 9.3pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

// ============ 照片/图形辅助 ============
// 椭圆（用多边形逼近，填充+描边）
#let oval(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(48) {
    let a = i / 48 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
// 自由多边形（首尾闭合、可填充）
#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
// 直线
#let L(x1, y1, x2, y2, fill: rgb("#2a2a2a"), th: 1pt) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th))
// 矩形
#let R(x1, y1, x2, y2, fill: none, stroke: none, th: 1pt) = draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =====================================================
  // 1) 左上：伦琴肖像（灰度照片示意）
  // =====================================================
  R(10, 9, 470, 607, fill: rgb("#3a3a3a"))
  // 背景浅色块（左侧模糊反光）
  oval(60, 250, 45, 150, fill: rgb("#5a5a5a"))
  oval(90, 430, 60, 120, fill: rgb("#4a4a4a"))
  // 肩部/外套
  fpg(P(40, 607), P(60, 500), P(120, 430), P(230, 395), P(360, 380), P(430, 420), P(470, 470), P(470, 607), fill: rgb("#1a1a1a"), stroke: none)
  // 衬衫白边与领结暗部
  fpg(P(205, 395), P(230, 390), P(250, 440), P(235, 470), fill: rgb("#d8d8d8"), stroke: none)
  // 头部：头发轮廓
  oval(305, 150, 100, 105, fill: rgb("#7a7a7a"))
  // 面孔
  oval(300, 255, 78, 105, fill: rgb("#b4b4b4"))
  // 前额/头顶发际（深灰）
  fpg(P(225, 190), P(240, 110), P(300, 70), P(360, 90), P(385, 150), P(360, 130), P(300, 120), P(260, 150), fill: rgb("#6a6a6a"), stroke: none)
  // 两眼与眉
  oval(270, 225, 13, 6, fill: rgb("#3a3a3a"))
  oval(330, 225, 13, 6, fill: rgb("#3a3a3a"))
  L(248, 210, 288, 205, fill: rgb("#4a4a4a"), th: 3pt)
  L(312, 205, 352, 210, fill: rgb("#4a4a4a"), th: 3pt)
  // 鼻
  L(300, 225, 305, 275, fill: rgb("#8a8a8a"), th: 3pt)
  L(290, 278, 315, 278, fill: rgb("#7a7a7a"), th: 2pt)
  // 浓密胡须（覆盖下颌，向下延伸）
  fpg(P(205, 290), P(240, 300), P(290, 305), P(340, 300), P(380, 285), P(405, 320), P(400, 390), P(370, 440), P(320, 465), P(280, 430), P(240, 420), P(215, 360), fill: rgb("#6a6a6a"), stroke: none)
  // 小胡子
  fpg(P(250, 285), P(300, 275), P(350, 285), P(340, 300), P(300, 295), P(260, 300), fill: rgb("#8a8a8a"), stroke: none)
  // 耳
  oval(385, 260, 14, 26, fill: rgb("#a0a0a0"))
  // 衣扣
  oval(232, 500, 8, 8, fill: rgb("#4a4a4a"))
  // 左侧桌沿/手部浅色块
  fpg(P(10, 480), P(55, 465), P(95, 500), P(80, 560), P(10, 580), fill: rgb("#c8c8c8"), stroke: none)

  // =====================================================
  // 2) 右上：手部 X 光片（灰度示意）
  // =====================================================
  R(496, 9, 924, 607, fill: rgb("#dcdcdc"))
  // 底片白框（略倾斜）
  fpg(P(521, 64), P(905, 48), P(915, 575), P(523, 590), fill: rgb("#f4f4f4"), stroke: rgb("#b0b0b0"))
  // 手指（黑灰渐变长条）——从指根向上
  // 拇指（最左，短）
  fpg(P(540, 230), P(575, 160), P(600, 180), P(570, 300), fill: rgb("#4a4a4a"), stroke: none)
  // 食指
  fpg(P(585, 420), P(590, 170), P(620, 110), P(640, 130), P(628, 290), P(635, 430), fill: rgb("#2e2e2e"), stroke: none)
  // 无名指/中指
  fpg(P(648, 430), P(650, 140), P(680, 85), P(700, 110), P(690, 300), P(695, 440), fill: rgb("#2e2e2e"), stroke: none)
  // 小指
  fpg(P(708, 430), P(705, 190), P(730, 170), P(752, 300), P(750, 430), fill: rgb("#3a3a3a"), stroke: none)
  // 掌骨暗影（下部黑色大块）
  fpg(P(540, 430), P(580, 340), P(640, 300), P(700, 300), P(780, 360), P(860, 430), P(870, 580), P(540, 585), fill: rgb("#1e1e1e"), stroke: none)
  // 手指关节淡影
  oval(680, 410, 16, 10, fill: rgb("#555555"))
  oval(730, 410, 14, 9, fill: rgb("#555555"))
  // 戒指：黑色椭圆环（食指/中指根部）
  oval(632, 255, 34, 26, fill: rgb("#141414"))
  oval(632, 255, 16, 11, fill: rgb("#3a3a3a"))
  // 手写题记（顶部花体）
  T(700, 30, [#text(style: "italic", font: ("Segoe Script", "Times New Roman"))[Hand mit Ringen 8. 2. 96]], size: 12.5pt, fill: rgb("#2a2a2a"))
  // 左下题记（两行花体，左缘被裁）
  T(505, 579, [#text(style: "italic")[aufgenommen von Prof. Zehnder]], size: 9.5pt, anchor: "west", fill: rgb("#2a2a2a"))
  T(560, 602, [#text(style: "italic")[Freiburg i/B]], size: 9.5pt, anchor: "west", fill: rgb("#2a2a2a"))
  // 椭圆印章：PHYSIK. INSTITUT / DER UNIVERSITÄT / WÜRZBURG
  oval(760, 590, 56, 25, stroke: rgb("#6a5a8a"), th: 1.2pt)
  T(760, 578, [PHYSIK. INSTITUT], size: 5.6pt, fill: rgb("#6a5a8a"), weight: "bold")
  T(760, 589, [DER UNIVERSITÄT], size: 5.2pt, fill: rgb("#6a5a8a"))
  T(760, 600, [WÜRZBURG], size: 5.6pt, fill: rgb("#6a5a8a"))

  // =====================================================
  // 3) 右下：蔡恩德（Ludwig Zehnder）肖像（灰度照片示意）
  // =====================================================
  R(322, 669, 924, 1432, fill: rgb("#e2e2e2"))
  // 背景渐淡（右侧浅灰块）
  R(700, 700, 924, 1100, fill: rgb("#efefef"))
  // 外套（深灰大块）
  fpg(P(330, 1432), P(340, 1200), P(420, 1090), P(520, 1010), P(640, 980), P(760, 1000), P(860, 1080), P(924, 1200), P(924, 1432), fill: rgb("#2a2a2a"), stroke: none)
  // 白衬衫领
  fpg(P(540, 1015), P(620, 1000), P(700, 1010), P(680, 1100), P(600, 1180), P(540, 1100), fill: rgb("#f0f0f0"), stroke: none)
  // 领结（黑）
  fpg(P(545, 1060), P(600, 1085), P(545, 1120), fill: rgb("#1a1a1a"), stroke: none)
  fpg(P(690, 1055), P(640, 1085), P(690, 1120), fill: rgb("#1a1a1a"), stroke: none)
  oval(642, 1088, 12, 14, fill: rgb("#1a1a1a"))
  // 衬衫下摆暗线
  fpg(P(560, 1140), P(640, 1200), P(650, 1290), P(600, 1240), P(555, 1170), fill: rgb("#d0d0d0"), stroke: none)
  // 头部：深色头发
  oval(570, 800, 150, 115, fill: rgb("#2a2a2a"))
  // 面部
  oval(560, 880, 118, 138, fill: rgb("#c4c4c4"))
  // 前额（露出，比发色亮）
  fpg(P(470, 790), P(500, 735), P(600, 720), P(670, 760), P(650, 790), P(560, 770), P(500, 800), fill: rgb("#c4c4c4"), stroke: none)
  // 发际阴影
  fpg(P(460, 800), P(480, 740), P(540, 700), P(630, 690), P(700, 740), P(720, 820), P(690, 780), P(610, 740), P(520, 770), fill: rgb("#3a3a3a"), stroke: none)
  // 眉毛与眼睛
  L(475, 856, 535, 846, fill: rgb("#3a3a3a"), th: 4pt)
  L(565, 846, 630, 858, fill: rgb("#3a3a3a"), th: 4pt)
  oval(505, 868, 15, 7, fill: rgb("#3a3a3a"))
  oval(595, 868, 15, 7, fill: rgb("#3a3a3a"))
  // 鼻
  L(550, 860, 540, 950, fill: rgb("#9a9a9a"), th: 3pt)
  L(520, 958, 565, 962, fill: rgb("#8a8a8a"), th: 2pt)
  // 络腮胡
  fpg(P(450, 960), P(490, 990), P(560, 1000), P(640, 980), P(680, 950), P(675, 1030), P(630, 1090), P(560, 1120), P(490, 1080), P(455, 1020), fill: rgb("#4a4a4a"), stroke: none)
  // 小胡子
  fpg(P(495, 985), P(560, 975), P(610, 985), P(590, 1005), P(560, 1000), P(515, 1005), fill: rgb("#6a6a6a"), stroke: none)
  // 耳
  oval(690, 900, 22, 40, fill: rgb("#b8b8b8"))
  oval(692, 900, 10, 22, fill: rgb("#9a9a9a"))

  // =====================================================
  // 4) 左下：被裁切的正文栏（24 行，右对齐于 x=295，左侧被页边裁去）
  // =====================================================
  let lines = (
    (677, [发现他能够分辨出]),
    (708, [荧光屏以及屏上的骨骼，]),
    (739, [且骨骼比周围软组织更清晰。]),
    (770, [在接下来的数周里，随着]),
    (802, [实验推进，他证实这些射线]),
    (833, [能穿透多种物质。在他的]),
    (864, [手稿《论一种新的射线》中，]),
    (895, [他于 1895 年 12 月 28 日]),
    (927, [向维尔茨堡物理-医学学会]),
    (960, [#"提交了报告 " #text(fill: rgb("#1a4ab0"))[[5]] #"。"],),
    (992, [由于他几乎不写自传，]),
    (1020, [所有关于他生平的资料]),
    (1051, [都来自传记作者。对他的]),
    (1086, [工作产生重要影响的人物]),
    (1114, [包括物理学家奥古斯特·孔特、]),
    (1148, [数学家鲁道夫·克劳修斯，]),
    (1178, [以及物理学家兼医生]),
    (1211, [赫尔曼·冯·亥姆霍兹]),
    (1239, [（1821–1894）。]),
    (1270, [值得一提的是，他终生]),
    (1336, [与路德维希·蔡恩德保持]),
    (1367, [密切关系，后者曾任]),
    (1400, [维尔茨堡物理研究所的]),
    (1431, [#"实验物理学家（" #text(fill: rgb("#1a4ab0"))[图 1.4] #"）。"],),
  )
  for (y, s) in lines {
    T(296, y, s, size: 9.3pt, anchor: "east")
  }
})
