// =====================================================================
// 图 10.25 —— 核糖体合成、组装与出核（CeTZ 手工重绘）
// 原图：fig_10.25.png（1239×1179 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1239
#let H = 1179
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#E01A1A")
#let green = rgb("#0E8A1A")
#let brown = rgb("#A97432")
#let yellow = rgb("#F2C21A")
#let gold = rgb("#C98A0A")
// 不规则颜色团块（近似）
#let blob(pts, fillc, sc: 1pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fillc, stroke: stroke(paint: rgb("#7A5A10"), thickness: sc))
// 核糖体蛋白棕色小椭圆点
#let prot(x, y, r: 9) = draw.circle(P(x, y), radius: r * u, fill: brown, stroke: none)
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(620, 60), text(size: 12.41pt, weight: "bold", fill: ink)[核糖体合成，], anchor: "center")
  draw.content(P(620, 128), text(size: 12.41pt, weight: "bold", fill: ink)[组装和输出], anchor: "center")
  // 核膜（双层虚线圆角矩形）
  draw.rect(P(22, 160), P(1215, 1150), radius: 80 * u, stroke: (paint: ink, thickness: 4pt, dash: (90pt, 16pt)))
  draw.rect(P(44, 180), P(1193, 1130), radius: 70 * u, stroke: (paint: ink, thickness: 3pt, dash: (90pt, 16pt)))
  // 5S rRNA 基因
  draw.content(P(270, 258), text(size: 8.69pt, weight: "bold", fill: ink)[5S rRNA基因], anchor: "center")
  draw.bezier(P(120, 290), P(180, 275), P(240, 305), P(300, 290), stroke: 0.9pt)
  draw.bezier(P(300, 290), P(360, 275), P(400, 300), P(440, 290), stroke: 0.9pt)
  draw.rect(P(225, 278), P(300, 304), stroke: 0.9pt)
  // 45S rRNA 基因
  draw.content(P(755, 258), text(size: 8.69pt, weight: "bold", fill: ink)[45S rRNA基因], anchor: "center")
  draw.line(P(620, 290), P(880, 290), stroke: 0.9pt)
  draw.line(P(620, 306), P(880, 306), stroke: 0.9pt)
  draw.rect(P(635, 286), P(825, 310), fill: rgb("#C8C8F0"), stroke: 0.9pt)
  draw.rect(P(850, 284), P(880, 312), fill: rgb("#C8C8F0"), stroke: 0.9pt)
  draw.rect(P(790, 284), P(800, 312), fill: white, stroke: 0.9pt)
  // 转录/加工标签
  draw.content(P(455, 342), text(size: 9.31pt, weight: "bold", fill: ink)[转录], anchor: "center")
  draw.content(P(455, 400), text(size: 9.31pt, weight: "bold", fill: ink)[加工], anchor: "center")
  // 5S rRNA 红色短链
  for seg in (
    ((225, 320), (250, 355), (285, 365), (315, 390)),
    ((180, 405), (230, 400), (260, 420), (290, 415)),
    ((310, 430), (325, 460), (315, 495), (330, 520)),
    ((190, 445), (215, 470), (220, 505), (240, 530)),
  ) {
    draw.bezier(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), P(seg.at(2).at(0), seg.at(2).at(1)), P(seg.at(3).at(0), seg.at(3).at(1)), stroke: stroke(paint: red, thickness: 4pt))
  }
  draw.content(P(235, 510), text(size: 10.55pt, weight: "bold", fill: red)[5S rRNA], anchor: "center")
  // 45S rRNA 绿色长链
  draw.bezier(P(705, 335), P(720, 355), P(690, 375), P(660, 385), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(660, 385), P(620, 395), P(590, 385), P(565, 382), stroke: stroke(paint: green, thickness: 4pt))
  draw.content(P(725, 368), text(size: 9.93pt, weight: "bold", fill: green)[45S rRNA], anchor: "center")
  // 三条加工分支
  draw.line(P(725, 385), P(730, 430), stroke: 1.6pt)
  draw.line(P(650, 405), P(570, 440), stroke: 1.6pt)
  draw.line(P(740, 405), P(850, 450), stroke: 1.6pt)
  // 18S rRNA
  draw.content(P(565, 505), text(size: 8.69pt, weight: "bold", fill: green)[18S rRNA], anchor: "center")
  draw.bezier(P(480, 480), P(510, 470), P(540, 490), P(570, 480), stroke: stroke(paint: green, thickness: 4pt))
  // 28S rRNA
  draw.content(P(800, 520), text(size: 8.69pt, weight: "bold", fill: green)[28S rRNA], anchor: "center")
  draw.bezier(P(630, 480), P(680, 500), P(730, 470), P(780, 490), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(780, 490), P(830, 500), P(870, 480), P(910, 495), stroke: stroke(paint: green, thickness: 4pt))
  // 5.8S rRNA
  draw.content(P(900, 440), text(size: 8.69pt, weight: "bold", fill: green)[5.8S], anchor: "center")
  draw.content(P(900, 480), text(size: 8.69pt, weight: "bold", fill: green)[rRNA], anchor: "center")
  draw.bezier(P(830, 420), P(850, 425), P(865, 440), P(880, 432), stroke: stroke(paint: green, thickness: 4pt))
  // 绿色括号
  draw.line(P(450, 520), P(450, 540), P(880, 540), P(880, 520), stroke: stroke(paint: green, thickness: 2.4pt))
  prot(525, 455, r: 7); prot(680, 490, r: 7); prot(860, 420, r: 7)
  // 两条指向组装体的绿色箭头
  draw.line(P(665, 540), P(570, 700), stroke: 2.4pt)
  draw.line(P(560, 718), P(568, 698), P(582, 710), stroke: 2.4pt)
  draw.line(P(690, 540), P(710, 690), stroke: 2.4pt)
  draw.line(P(704, 676), P(712, 692), P(722, 676), stroke: 2.4pt)
  // 从 5S 到组装体的红色箭头
  draw.line(P(300, 530), P(490, 720), stroke: 2.4pt)
  draw.line(P(478, 730), P(490, 720), P(490, 736), stroke: 2.4pt)
  // 核糖体组装
  draw.content(P(130, 610), text(size: 11.79pt, weight: "bold", fill: ink)[核糖体], anchor: "center")
  draw.content(P(130, 680), text(size: 11.79pt, weight: "bold", fill: ink)[组装], anchor: "center")
  // 组装中的大/小亚基（黄色块 + 内部绿/红链）
  blob(((432, 704), (455, 690), (560, 690), (560, 760), (545, 790), (440, 790), (425, 760)), yellow, sc: 2pt)
  blob(((562, 700), (590, 690), (625, 720), (640, 760), (625, 800), (562, 800)), gold, sc: 2pt)
  draw.bezier(P(465, 720), P(490, 760), P(470, 790), P(485, 810), stroke: stroke(paint: green, thickness: 3pt))
  draw.bezier(P(600, 720), P(630, 750), P(600, 780), P(615, 800), stroke: stroke(paint: green, thickness: 3pt))
  draw.bezier(P(580, 730), P(620, 760), P(585, 790), P(600, 815), stroke: stroke(paint: red, thickness: 3pt))
  // 棕色蛋白点群（核内与胞质）
  for p in ((390,625),(425,740),(330,800),(270,820),(440,840),(750,780),(790,810),(730,850),(800,665),(690,745),(820,770),(870,700),(440,1030),(640,1035),(700,940),(800,890),(1050,720),(1080,800),(1120,770),(1100,840),(1060,880),(1110,900)) {
    prot(p.at(0), p.at(1), r: 9)
  }
  draw.content(P(1120, 535), text(size: 11.17pt, weight: "bold", fill: brown)[核糖体的], anchor: "center")
  draw.content(P(1120, 592), text(size: 11.17pt, weight: "bold", fill: brown)[蛋白质], anchor: "center")
  // 胞质蛋白进入的箭头
  draw.line(P(1005, 745), P(665, 850), stroke: 2.4pt)
  draw.line(P(678, 840), P(662, 851), P(680, 856), stroke: 2.4pt)
  draw.line(P(1035, 855), P(725, 880), stroke: 2.4pt)
  draw.line(P(740, 872), P(722, 881), P(740, 888), stroke: 2.4pt)
  // 亚基分离与出核
  draw.content(P(445, 882), text(size: 10.55pt, weight: "bold", fill: ink)[亚基], anchor: "center")
  draw.content(P(445, 942), text(size: 10.55pt, weight: "bold", fill: ink)[分离], anchor: "center")
  draw.line(P(455, 800), P(360, 970), stroke: 2.4pt)
  draw.line(P(348, 956), P(358, 972), P(372, 962), stroke: 2.4pt)
  draw.line(P(575, 805), P(620, 975), stroke: 2.4pt)
  draw.line(P(612, 964), P(620, 978), P(632, 964), stroke: 2.4pt)
  // 两个小亚基（黄色小方块）
  blob(((330, 985), (360, 980), (375, 1000), (370, 1030), (338, 1028)), yellow, sc: 1.5pt)
  draw.bezier(P(348, 992), P(358, 1005), P(348, 1018), P(358, 1024), stroke: stroke(paint: green, thickness: 2.4pt))
  blob(((610, 985), (640, 980), (658, 1000), (655, 1030), (620, 1028)), yellow, sc: 1.5pt)
  draw.bezier(P(628, 992), P(638, 1005), P(628, 1018), P(638, 1024), stroke: stroke(paint: green, thickness: 2.4pt))
  // 出核箭头（穿过核孔）
  draw.line(P(350, 1035), P(350, 1165), stroke: 3pt)
  draw.line(P(340, 1150), P(350, 1168), P(360, 1150), stroke: 3pt)
  draw.line(P(625, 1035), P(625, 1165), stroke: 3pt)
  draw.line(P(615, 1150), P(625, 1168), P(635, 1150), stroke: 3pt)
  draw.content(P(420, 1080), text(size: 10.55pt, weight: "bold", fill: ink)[输出], anchor: "center")
  draw.content(P(990, 1015), text(size: 10.55pt, weight: "bold", fill: ink)[核孔], anchor: "center")
})
