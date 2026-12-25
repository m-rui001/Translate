// =====================================================================
// 图 3.39 —— 应激因素诱导的神经酰胺生成、ER/Golgi 应激与线粒体凋亡
// 原图：pipeline_typst/radiobiology/figures/fig_3.39.png（1248×790 px）
// 上部：质膜鞘磷脂酶/神经酰胺酶生成神经酰胺，形成通道；
// 左下：ER 应激（IRE1/PERK/ATF6/NRF2/ATF4）与 Golgi 应激；
// 右下：线粒体（Bcl-2/Bax、ROS/RNS、细胞色素 c）→ Caspase-3 → 凋亡。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 790 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * 0.928 * u)

#let c-purp = rgb(95, 55, 130)
#let c-orange = rgb(210, 150, 50)
#let c-grey = rgb(105, 105, 105)
#let c-mem = rgb(140, 160, 190)
#let c-red = rgb(195, 70, 90)

// 灰色细箭头
#let arrow(x0, y0, x1, y1, col: c-grey, w: 1.4pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + col)
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 10 * calc.cos(a), y1 + 10 * calc.sin(a)), stroke: w + col)
  }
}
// 橙色圆点列表
#let obullets(x, y0, lh, items) = {
  for (i, t) in items.enumerate() {
    draw.circle(P(x, y0 + i * lh - 4), radius: 3 * u, fill: c-orange, stroke: none)
    draw.content(P(x + 12, y0 + i * lh), text(size: 8.5pt, fill: c-orange)[#t], anchor: "mid-west")
  }
}
// 灰紫细框
#let gbox(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1pt + rgb(150, 130, 160))
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 851), fill: white, stroke: none)

  // ================= 顶部：应激因素 =================
  draw.rect(P(285, 8), P(1015, 112), fill: rgb(165, 195, 225), stroke: none, radius: 16pt)
  draw.content(P(650, 34), text(size: 10pt, weight: "bold")[应激因素], anchor: "center")
  draw.content(P(650, 58), text(size: 8.5pt)[（照射、化疗（细胞毒性或靶向）、热、营养], anchor: "center")
  draw.content(P(650, 78), text(size: 8.5pt)[匮乏、过度促有丝分裂刺激）], anchor: "center")

  // ================= 质膜双分子层 =================
  for i in range(60) {
    let x = 14 + i * 21
    // 中央（CerS1-6/SMase 附近）留出缺口
    let skip = (x > 528 and x < 618)
    if not skip {
      draw.circle(P(x, 140), radius: 5 * u, fill: c-mem, stroke: none)
      draw.circle(P(x, 170), radius: 5 * u, fill: c-mem, stroke: none)
      draw.line(P(x, 145), P(x, 155), stroke: 1.2pt + rgb(190, 200, 215))
      draw.line(P(x, 165), P(x, 155), stroke: 1.2pt + rgb(190, 200, 215))
    }
  }
  // 膜缺口处的游离脂质小点
  for i in range(18) {
    let a = i * 40deg
    let r = 6 + 2.6 * calc.sqrt(i)
    draw.circle(P(572 + r * calc.cos(a), 160 + 0.7 * r * calc.sin(a)), radius: 3.2 * u, fill: c-mem, stroke: none)
  }
  // 膜内外标签
  draw.content(P(1085, 124), text(size: 9pt)[细胞外], anchor: "center")
  draw.content(P(1085, 150), text(size: 9pt)[质膜], anchor: "center")
  draw.content(P(1085, 196), text(size: 9pt)[细胞内], anchor: "center")

  // 膜上 Ceramide / 酶标注
  draw.content(P(345, 165), text(size: 10pt)[神经酰胺], anchor: "center")
  draw.line(P(345, 180), P(345, 220), stroke: 1pt + black)
  draw.content(P(565, 128), text(size: 9pt)[CerS1-6], anchor: "center")
  draw.content(P(545, 158), text(size: 9pt)[SMase], anchor: "center")
  draw.content(P(625, 152), text(size: 10pt)[Cer], anchor: "center")
  arrow(635, 140, 660, 130)
  draw.content(P(855, 165), text(size: 10pt)[神经酰胺], anchor: "center")
  // Ceramide channel（虚线竖框）
  draw.rect(P(958, 185), P(978, 305), fill: none, stroke: (paint: rgb(120, 100, 130), thickness: 1pt, dash: "dashed"))
  draw.content(P(968, 245), rotate(-90deg, reflow: true, text(size: 8pt)[神经酰胺通道]), anchor: "center")

  // ================= 左侧：ER 应激 =================
  // 框：Ca2+ 失衡 / 错误折叠蛋白堆积
  gbox(15, 278, 330, 330)
  obullets(25, 296, 22, ([Ca²⁺ 失调], [错误折叠蛋白堆积]))
  // 分泌物箭头
  arrow(290, 240, 345, 265, col: rgb(160, 160, 160), w: 8pt)
  draw.circle(P(285, 240), radius: 22 * u, fill: rgb(210, 215, 230), stroke: rgb(170, 175, 195) + 0.8pt)
  draw.content(P(270, 222), text(size: 8.5pt, weight: "bold")[内质网], anchor: "center")
  draw.content(P(270, 238), text(size: 8.5pt, weight: "bold")[应激], anchor: "center")
  draw.content(P(410, 222), text(size: 9pt)[SERCA], anchor: "center")
  draw.line(P(390, 238), P(390, 260), stroke: 1pt + black)
  draw.line(P(380, 260), P(400, 260), stroke: 1pt + black)

  // ER 结构（灰紫色弯曲囊腔）
  for i in range(5) {
    let pts = ()
    for k in range(21) {
      let t = k / 20
      pts.push(P(120 + t * 210 + 14 * calc.sin(t * 5 * calc.pi * 1deg + i * 30deg), 335 + i * 22 + 10 * calc.cos(t * 4 * calc.pi)))
    }
    draw.line(..pts, stroke: 8pt + rgb(170, 170, 180), line-cap: "round")
  }
  draw.content(P(150, 420), text(size: 9pt)[内质网], anchor: "center")
  // ER 相关分子标注
  draw.content(P(270, 350), text(size: 8.5pt)[ATF6], anchor: "center")
  draw.content(P(130, 460), text(size: 8.5pt)[IRE1], anchor: "center")
  draw.content(P(190, 478), text(size: 8.5pt)[PERK], anchor: "center")
  draw.content(P(270, 440), text(size: 8pt)[NRF2], anchor: "center")
  draw.content(P(305, 415), text(size: 8pt)[ATF4], anchor: "center")
  draw.content(P(355, 430), text(size: 8pt)[H₂O₂], anchor: "center")
  draw.content(P(420, 400), text(size: 9pt)[内质网分子伴侣], anchor: "center")
  draw.content(P(430, 420), text(size: 9pt)[CHOP], anchor: "center")
  arrow(300, 400, 385, 400)
  // IRE1/PERK 下游：Antioxidant response 框
  gbox(300, 535, 455, 612)
  obullets(310, 554, 20, ([抗氧化], [反应], [和/或], [凋亡], [基因]))
  // 虚线：ER → 框
  draw.line(P(270, 455), P(320, 535), stroke: (paint: c-grey, thickness: 1pt, dash: "dashed"))
  // PERK→CHOP 与 CHOP→Caspase-3
  arrow(170, 490, 175, 585)
  draw.line(P(150, 605), P(240, 640), stroke: 1pt + c-grey)
  draw.content(P(115, 585), text(size: 9.5pt)[CHOP], anchor: "center")
  draw.line(P(190, 620), P(205, 660), stroke: 1pt + c-grey)
  draw.content(P(240, 640), text(size: 9.5pt)[Caspase-3], anchor: "mid-west")

  // ================= 中部：Golgi 应激 =================
  draw.circle(P(490, 300), radius: 30 * u, fill: rgb(215, 220, 235), stroke: rgb(170, 175, 195) + 0.8pt)
  draw.content(P(490, 294), text(size: 8.5pt, weight: "bold")[高尔基体], anchor: "center")
  draw.content(P(490, 310), text(size: 8.5pt, weight: "bold")[应激], anchor: "center")
  // 高尔基体（叠层弯曲囊）
  for i in range(4) {
    let pts = ()
    for k in range(11) {
      let t = k / 10
      pts.push(P(530 + t * 100, 305 + i * 18 + 14 * calc.sin(t * 2 * calc.pi)))
    }
    draw.line(..pts, stroke: 7pt + rgb(190, 190, 200), line-cap: "round")
  }
  draw.content(P(495, 355), text(size: 9pt)[ATF6], anchor: "center")
  draw.content(P(545, 398), text(size: 9pt)[位点-1 与位点-2], anchor: "center")
  draw.content(P(550, 414), text(size: 9pt)[蛋白酶], anchor: "center")
  arrow(540, 370, 540, 385)
  draw.content(P(530, 480), text(size: 9pt)[剪接的], anchor: "center")
  draw.content(P(530, 496), text(size: 9pt)[ATF6], anchor: "center")
  arrow(535, 430, 535, 470)
  // Golgi → APOPTOSIS 虚线
  draw.line(P(500, 505), P(490, 575), stroke: (paint: c-grey, thickness: 1pt, dash: "dashed"))
  draw.line(P(490, 575), P(485, 565), stroke: 1pt + c-grey)
  draw.line(P(490, 575), P(495, 565), stroke: 1pt + c-grey)

  // ================= 右侧：线粒体凋亡 =================
  gbox(630, 298, 785, 352)
  obullets(640, 316, 20, ([改变的], [Bcl-2/Bcl-xl], [家族成员]))
  // CAPPs 与线粒体应激
  draw.content(P(760, 270), text(size: 9.5pt)[CAPPs], anchor: "center")
  arrow(850, 185, 790, 258)
  draw.circle(P(925, 262), radius: 32 * u, fill: rgb(215, 220, 235), stroke: rgb(170, 175, 195) + 0.8pt)
  draw.content(P(925, 256), text(size: 8.5pt, weight: "bold")[线粒体], anchor: "center")
  draw.content(P(925, 272), text(size: 8.5pt, weight: "bold")[应激], anchor: "center")
  // 线粒体（灰色椭圆 + 内部嵴）
  draw.circle(P(910, 350), radius: (95 * u, 40 * u), fill: rgb(225, 228, 235), stroke: rgb(150, 150, 160) + 1.5pt)
  let cr = ()
  for i in range(31) {
    let t = i / 30
    cr.push(P(825 + t * 170, 350 + 24 * calc.sin(t * 7 * calc.pi)))
  }
  draw.line(..cr, stroke: 2pt + rgb(160, 160, 170))
  draw.content(P(870, 345), text(size: 9pt)[Cer], anchor: "center")
  draw.content(P(825, 372), text(size: 9pt)[Bcl2], anchor: "center")
  draw.content(P(972, 345), text(size: 9pt)[Bax], anchor: "center")
  // Cer → Bax 双向箭头
  draw.line(P(890, 345), P(955, 345), stroke: 1pt + black)
  draw.line(P(955, 345), P(945, 340), stroke: 1pt + black)
  draw.line(P(955, 345), P(945, 350), stroke: 1pt + black)
  // 线粒体下方框
  gbox(905, 375, 1225, 438)
  obullets(915, 394, 21, ([线粒体动力学改变], [膜去极化], [ATP 耗竭]))
  // 虚线到 ROS/RNS 与 Cytochrome C release
  draw.line(P(860, 392), P(805, 490), stroke: (paint: c-grey, thickness: 1pt, dash: "dashed"))
  draw.line(P(805, 490), P(812, 480), stroke: 1pt + c-grey)
  draw.line(P(805, 490), P(815, 482), stroke: 1pt + c-grey)
  draw.line(P(950, 392), P(945, 490), stroke: (paint: c-grey, thickness: 1pt, dash: "dashed"))
  draw.line(P(945, 490), P(941, 480), stroke: 1pt + c-grey)
  draw.line(P(945, 490), P(950, 480), stroke: 1pt + c-grey)
  // ROS/RNS（橙色小点簇）
  for i in range(14) {
    draw.circle(P(770 + calc.rem(i * 17, 50), 505 + calc.rem(i * 13, 30)), radius: 4 * u, fill: rgb(240, 190, 90), stroke: none)
  }
  draw.content(P(780, 505), text(size: 9.5pt)[ROS/RNS], anchor: "center")
  // 细胞色素 c 释放（粉色点簇）
  for i in range(12) {
    draw.circle(P(905 + calc.rem(i * 19, 50), 500 + calc.rem(i * 11, 34)), radius: 4 * u, fill: rgb(220, 170, 200), stroke: none)
  }
  draw.content(P(912, 508), text(size: 9.5pt)[细胞色素 c 释放], anchor: "center")

  // ================= 底部：Caspase-3 与凋亡 =================
  draw.rect(P(470, 580), P(680, 610), fill: c-purp, stroke: none, radius: 16pt)
  draw.content(P(575, 595), text(size: 11pt, fill: white, weight: "bold")[细胞凋亡], anchor: "center")
  // 汇聚箭头
  arrow(455, 590, 470, 590)
  draw.line(P(900, 525), P(900, 640), P(700, 650), stroke: 1pt + c-grey)
  draw.line(P(700, 650), P(688, 644), stroke: 1pt + c-grey)
  draw.line(P(700, 650), P(688, 654), stroke: 1pt + c-grey)
  draw.content(P(760, 655), text(size: 9.5pt)[Caspase-3], anchor: "center")
  // 凋亡细胞图（灰色圆底 + 深紫凋亡小体）
  draw.circle(P(565, 740), radius: 92 * u, fill: rgb(240, 240, 242), stroke: rgb(160, 160, 170) + 1.5pt)
  for i in range(22) {
    let a = i * 137.5deg
    let r = 10 + 4.2 * calc.sqrt(i)
    let cx = 565 + r * calc.cos(a) * 1.0
    let cy = 740 + r * calc.sin(a) * 0.85
    let col = if i < 6 { rgb(95, 50, 125) } else { rgb(185, 165, 200) }
    draw.circle(P(cx, cy), radius: (11 * u), fill: col, stroke: none)
  }
})
