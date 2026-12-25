// =====================================================================
// 图 10.24 —— 加工后的酵母 tRNA 三叶草结构（CeTZ 手工重绘）
// 原图：fig_10.24.png（825×1021 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 825
#let H = 1021
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A1AE8")
#let red = rgb("#E01515")
#let green = rgb("#0E8A1A")
#let brown = rgb("#B05A10")
// 碱基单字母
#let base(x, y, s, c: ink) = draw.content(P(x, y), text(size: 13pt, weight: "bold", fill: c, s), anchor: "center")
// 蓝框修饰碱基
#let boxbase(x, y, s, w: 44) = {
  draw.rect(P(x - w / 2, y - 18), P(x + w / 2, y + 18), fill: white, stroke: stroke(paint: blue, thickness: 1.8pt))
  draw.content(P(x, y), text(size: 12.5pt, weight: "bold", fill: ink, s), anchor: "center")
}
// 碱基配对短横线（竖排配对）
#let pairv(x, y) = draw.line(P(x, y), P(x, y + 0), stroke: 0.1pt)
// 横排碱基配对短竖线
#let pairh(x, y) = draw.line(P(x, y - 10), P(x, y + 10), stroke: 1.6pt)
// 氨基酸臂：左右两列碱基 + 中间配对短横线
#let stem-col(x, ys, letters, c: ink) = {
  for i in range(letters.len()) {
    base(x, ys.at(i), letters.at(i), c: if i == 0 { green } else { ink })
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(412, 42), text(size: 20pt, weight: "bold", fill: ink)[加工的酵母tRNA], anchor: "center")
  // ============ 氨基酸接纳臂（竖向，x≈400 左列、x≈455 右列） ============
  let ly = (300, 335, 370, 405, 440, 475, 510, 545)
  let ll = ("pG", "C", "G", "G", "A", "U", "U", "U")
  let ry = (275, 310, 345, 380, 415, 450, 485, 520, 555)
  let rl = ("A", "A", "C", "G", "C", "U", "A", "A", "A")
  for i in range(ll.len()) {
    base(402, ly.at(i), ll.at(i))
    draw.line(P(418, ly.at(i)), P(438, ly.at(i)), stroke: 1.8pt)
    base(456, ry.at(i + 1), rl.at(i + 1))
  }
  base(456, ry.at(0), "A")
  // 3' 端额外添加的 AOH, C, C
  base(456, 245, "C", c: brown)
  base(456, 212, "C", c: brown)
  base(456, 180, "A-OH", c: brown)
  draw.content(P(430, 148), text(size: 13pt, weight: "bold", fill: green)[3’], anchor: "center")
  draw.content(P(368, 278), text(size: 13pt, weight: "bold", fill: green)[5’], anchor: "center")
  // 5' 端 pG 前的小标注
  draw.content(P(372, 300), text(size: 11pt, fill: ink)[p], anchor: "east")
  // 左侧花括号（酶促添加区）
  draw.line(P(382, 165), P(362, 165), P(356, 205), P(362, 246), P(382, 246), stroke: stroke(paint: ink, thickness: 1.6pt))
  draw.content(P(55, 185), text(size: 14pt, weight: "bold", fill: ink)[已添加], anchor: "west")
  draw.content(P(55, 245), text(size: 14pt, weight: "bold", fill: ink)[酶促后], anchor: "west")
  draw.content(P(55, 305), text(size: 14pt, weight: "bold", fill: ink)[转录], anchor: "west")
  draw.content(P(338, 190), text(size: 13pt, weight: "bold", fill: ink)[3’], anchor: "center")
  // 氨基酸连接位点（箭头指向 3' A）
  draw.bezier(P(490, 180), P(560, 160), P(610, 170), P(645, 195), stroke: 2pt)
  draw.line(P(632, 180), P(647, 196), P(627, 198), stroke: 2pt)
  draw.content(P(640, 245), text(size: 14pt, weight: "bold", fill: ink)[氨基酸], anchor: "center")
  draw.content(P(640, 295), text(size: 14pt, weight: "bold", fill: ink)[结合位点], anchor: "center")
  // 修饰碱基说明
  draw.content(P(48, 370), text(size: 14pt, weight: "bold", fill: ink)[修饰碱基], anchor: "west")
  draw.content(P(48, 430), text(size: 14pt, weight: "bold", fill: ink)[（以#text(fill: blue)[蓝色]框出）], anchor: "west")
  // acceptor stem 标签
  draw.content(P(600, 380), text(size: 14pt, weight: "bold", fill: ink)[受体茎], anchor: "west")
  draw.line(P(595, 385), P(490, 415), stroke: 2pt)
  draw.line(P(500, 406), P(487, 416), P(502, 423), stroke: 2pt)
  // ============ D 环（左侧） ============
  draw.content(P(75, 475), text(size: 14pt, weight: "bold", fill: ink)[D-环], anchor: "west")
  draw.line(P(150, 495), P(128, 545), stroke: 2pt)
  draw.line(P(130, 532), P(126, 548), P(142, 543), stroke: 2pt)
  boxbase(128, 578, "D", w: 44)
  boxbase(100, 628, "D", w: 44)
  base(165, 600, "G"); base(200, 628, "A"); base(240, 648, "G"); base(280, 632, "A")
  base(272, 598, "C"); base(296, 646, "U"); base(310, 610, "C")
  // D 环茎：C U C 与 G A G 配对
  base(292, 660, "G"); base(330, 690, "A"); base(370, 690, "G")
  draw.line(P(272, 628), P(296, 660), stroke: 1.8pt)
  draw.line(P(300, 628), P(330, 666), stroke: 1.8pt)
  boxbase(355, 648, "m²G", w: 62)
  draw.line(P(355, 640), P(355, 620), stroke: 1.4pt)
  // ============ 可变环与下方区域 ============
  // 下方茎（反密码子臂上方）与 G-C 配对
  base(455, 600, "U")
  // 可变环：m2G 框、m5C 框、m7G 框等
  boxbase(370, 720, "m²G", w: 62)
  base(400, 770, "C"); base(438, 770, "G")
  base(400, 812, "C"); base(438, 812, "G")
  base(400, 852, "A"); base(438, 852, "U")
  base(400, 892, "G")
  draw.line(P(410, 770), P(426, 770), stroke: 1.8pt)
  draw.line(P(410, 812), P(426, 812), stroke: 1.8pt)
  draw.line(P(410, 852), P(426, 852), stroke: 1.8pt)
  // 右侧 TΨC 环
  draw.content(P(630, 405), text(size: 14pt, weight: "bold", fill: ink)[TΨC环], anchor: "center")
  draw.line(P(690, 430), P(712, 475), stroke: 2pt)
  draw.line(P(702, 464), P(714, 478), P(698, 480), stroke: 2pt)
  base(510, 530, "G"); base(548, 580, "A"); base(590, 570, "C"); base(632, 580, "A"); base(676, 570, "C")
  pairh(548, 612); pairh(590, 616); pairh(632, 618); pairh(676, 614)
  base(548, 652, "U"); base(590, 656, "G"); base(632, 660, "U"); base(676, 656, "G")
  base(722, 580, "C"); base(750, 545, "U")
  boxbase(712, 590, "m¹A", w: 62)
  base(712, 645, "G"); base(735, 675, "C")
  draw.content(P(690, 690), text(size: 13pt, weight: "bold", fill: ink)[T], anchor: "center")
  boxbase(750, 680, "Ψ", w: 42)
  // 可变环：m5C 框 + m7G 框 + 指向箭头
  boxbase(470, 655, "m⁵C", w: 62)
  base(470, 705, "C")
  boxbase(580, 700, "m⁷G", w: 62)
  base(540, 725, "A"); base(510, 710, "G")
  draw.content(P(650, 795), text(size: 14pt, weight: "bold", fill: ink)[可变环], anchor: "center")
  draw.line(P(590, 785), P(600, 740), stroke: 2pt)
  draw.line(P(594, 750), P(602, 738), P(608, 750), stroke: 2pt)
  // ============ 反密码子臂 ============
  base(400, 932, "A"); base(438, 932, "U")
  boxbase(435, 962, "m⁵C", w: 68)
  boxbase(355, 955, "Cm", w: 46)
  base(440, 995, "A")
  base(300, 990, "U"); base(490, 980, "Y")
  // 反密码子椭圆圈（内含 Gm A A）
  draw.rect(P(375, 965), P(535, 1008), radius: 20 * u, fill: white, stroke: 1.4pt)
  draw.content(P(456, 987), text(size: 12pt, weight: "bold", fill: red)[Gm A A], anchor: "center")
  draw.content(P(645, 990), text(size: 20pt, weight: "bold", fill: red)[反密码子], anchor: "center")
  draw.content(P(60, 915), text(size: 13pt, weight: "bold", fill: ink)[反密码子], anchor: "west")
  draw.content(P(60, 955), text(size: 13pt, weight: "bold", fill: ink)[环路], anchor: "west")
  draw.line(P(170, 945), P(238, 978), stroke: 2pt)
  draw.line(P(224, 972), P(240, 980), P(228, 986), stroke: 2pt)
})
