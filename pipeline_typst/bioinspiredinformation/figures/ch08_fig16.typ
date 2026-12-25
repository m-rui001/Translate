// =====================================================================
//  图 ch08_fig16 —— 网络在环境中的分区示意：建筑/结构（灰云）与水体（蓝）
//  分别对应子网络 N_1（底部水体）与 N_2、N_3、N_4（上部结构各位置）
//  原图：figures/ch08_fig16.png（591×547），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 591
#let kit = kit(591, 547, wcm: 12.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 12.0cm, height: 547 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let cloudc = rgb("#a6a6a6")
#let waterc = rgb("#1f90c8")

// 标签圆圈
#let nlab(x, y, s, tx, ty) = {
  // 引线（先画）
  ln((tx, ty), (x, y), stroke: st(ink, 1.6pt))
  circle(tx, ty, 8, fill: ink, stroke: none)
  circle(x, y, 26, fill: white, stroke: st(ink, 1.8pt))
  txt(x, y, s, size: 22pt, style: "italic")
}

#context canvas({
  draw.rect(P(0, 0), P(W, 547), fill: white, stroke: none)

  // ================= 灰色云团（环境/天空） =================
  draw.catmull(
    P(20, 150), P(10, 110), P(40, 75), P(85, 70), P(95, 40), P(130, 25), P(170, 40),
    P(210, 15), P(270, 8), P(320, 28), P(350, 30), P(380, 15), P(420, 28), P(450, 45),
    P(490, 40), P(525, 62), P(535, 95), P(565, 110), P(575, 140), P(560, 165), P(540, 180),
    P(510, 195), P(480, 185), P(450, 195), P(400, 190), P(300, 195), P(200, 195), P(120, 195), P(60, 190), P(35, 175),
    close: true, fill: cloudc, stroke: st(rgb("#666666"), 1.4pt),
  )

  // ================= 蓝色水体 =================
  draw.catmull(
    P(38, 320), P(70, 330), P(100, 345), P(130, 365), P(160, 350), P(190, 345), P(215, 350),
    P(235, 360), P(260, 350), P(290, 352), P(320, 362), P(355, 345), P(390, 340), P(430, 345),
    P(450, 350), P(480, 345), P(500, 340), P(525, 335), P(540, 330), P(535, 355), P(520, 385),
    P(495, 420), P(465, 450), P(430, 475), P(390, 495), P(350, 510), P(310, 518), P(270, 520),
    P(230, 512), P(195, 498), P(160, 478), P(128, 452), P(100, 420), P(78, 388), P(58, 360), P(42, 340),
    close: true, fill: waterc, stroke: st(rgb("#166a9a"), 1.4pt),
  )

  // ================= 白色三维结构（建筑/桥） =================
  let wst = st(ink, 1.4pt)
  // 顶面
  pl(((106, 70), (160, 94), (452, 94), (398, 70)), fill: white, stroke: wst, close: true)
  // 右面
  pl(((398, 70), (452, 94), (452, 356), (398, 380)), fill: white, stroke: wst, close: true)
  // 正面
  rect(106, 70, 398, 380, fill: white, stroke: wst)
  // 内部凹入矩形（中间开口）
  rect(182, 142, 326, 380, fill: white, stroke: wst)
  // 内部顶（小顶面）
  pl(((182, 142), (200, 150), (340, 150), (326, 142)), fill: white, stroke: wst, close: true)
  draw.line(P(326, 142), P(326, 380), stroke: wst)
  draw.line(P(340, 150), P(340, 380), stroke: wst)
  draw.line(P(200, 150), P(200, 380), stroke: wst)
  // 中间横梁（灰色）
  draw.rect(P(252, 166), P(320, 180), fill: cloudc, stroke: st(ink, 1.0pt))

  // ================= 四个定位点与标签 =================
  // N_1：水体底部
  nlab(72, 512, [$script(N)_1$], 258, 488)
  // N_2：建筑中部结构
  nlab(72, 258, [$script(N)_2$], 286, 348)
  // N_3：横梁上
  nlab(548, 120, [$script(N)_3$], 286, 178)
  // N_4：右侧结构外
  nlab(558, 250, [$script(N)_4$], 500, 182)
})
