// =====================================================================
// 插图 ycb_clutter —— 货架/箱内 YCB 物体堆叠场景的简化矢量示意
// 原图：figures/ycb_clutter.png（432×288 px）
// 语义：浅灰外框 + 黑色箱壁 + 白色背板 + 灰色底面；箱内堆叠多种
//   常见包装物（红色 CHEEZ-IT 饼干盒、黄色芥末瓶、蓝色 SPAM 罐、
//   布丁盒、汤罐、黄色 SUGAR 盒等），保留包装主色与可见文字布局。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 432
#let H = 288
#let u = 10.0 / W
#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let poly(pts, fill: none, s: (paint: rgb("#333333"), thickness: 1pt)) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)
#let txt(x, y, body, size: 6.5pt, fill: white, angle: 0deg, weight: "bold", anchor: "center") = {
  let c = text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外层浅灰框
  draw.rect(P(75, 35), P(360, 235), fill: rgb("#e8e8e8"), stroke: (paint: rgb("#cfcfcf"), thickness: 1pt))
  // 黑色箱壁（左右与上沿）
  poly(((102, 55), (332, 55), (332, 215), (102, 215)), fill: rgb("#1c1c1c"), s: (paint: rgb("#111"), thickness: 1pt))
  // 白色背板
  poly(((122, 66), (315, 66), (315, 196), (122, 196)), fill: rgb("#f4f4f4"), s: none)
  // 灰底面
  poly(((102, 178), (332, 178), (332, 215), (102, 215)), fill: rgb("#8a8a8a"), s: none)

  // ---------- 堆叠物体 ----------
  // 左上：灰白盒子（倾斜）
  poly(((108, 90), (148, 88), (158, 138), (120, 142)), fill: rgb("#d8d8d8"), s: (paint: rgb("#666"), thickness: 0.8pt))
  draw.line(P(114, 96), P(152, 94), stroke: (paint: rgb("#999"), thickness: 2pt))
  // 左上后：褐色布丁盒
  poly(((148, 62), (188, 58), (200, 104), (162, 110)), fill: rgb("#b07a3a"), s: (paint: rgb("#6a4518"), thickness: 0.8pt))
  txt(172, 84, [布丁], size: 5.5pt, fill: rgb("#3a2410"), angle: -8deg)
  // 蓝色 SPAM 罐（横放）
  poly(((168, 84), (207, 80), (212, 105), (173, 110)), fill: rgb("#2f6cb0"), s: (paint: rgb("#1a3c66"), thickness: 0.8pt))
  txt(188, 96, [SPAM], size: 7pt, fill: rgb("#f2c230"), angle: -8deg)
  // 黄色芥末瓶
  poly(((162, 96), (190, 92), (202, 142), (172, 148)), fill: rgb("#e8c94a"), s: (paint: rgb("#b0922a"), thickness: 0.8pt))
  draw.line(P(172, 112), P(192, 108), stroke: (paint: rgb("#b0922a"), thickness: 1.2pt))
  draw.line(P(174, 128), P(196, 124), stroke: (paint: rgb("#b0922a"), thickness: 1.2pt))
  // 左前：白底蓝标小盒（倾斜竖放）
  poly(((158, 120), (188, 112), (205, 168), (176, 178)), fill: rgb("#f0f0f0"), s: (paint: rgb("#999"), thickness: 0.8pt))
  poly(((163, 128), (185, 122), (190, 140), (168, 146)), fill: rgb("#3a7ac0"), s: none)
  // 红色小盒（下左）
  poly(((162, 140), (198, 132), (210, 180), (176, 186)), fill: rgb("#c43a2a"), s: (paint: rgb("#7a1e12"), thickness: 0.8pt))
  // 红色 CHEEZ-IT 饼干盒（右上大盒）
  poly(((232, 68), (310, 64), (322, 152), (244, 160)), fill: rgb("#c8281e"), s: (paint: rgb("#7a140e"), thickness: 1pt))
  // 盒面饼干图案（黄色方块）
  for (bx, by) in ((250, 92), (272, 90), (294, 88), (258, 112), (282, 110), (302, 106), (248, 132), (270, 130), (292, 126)) {
    poly(((bx - 7, by - 6), (bx + 6, by - 7), (bx + 7, by + 6), (bx - 6, by + 7)), fill: rgb("#f2b52a"), s: none)
  }
  txt(278, 78, [CHEEZ-IT], size: 6pt, fill: white, angle: -4deg)
  // 下方暗红色汤罐（横放，带白环）
  poly(((208, 148), (242, 144), (246, 176), (212, 182)), fill: rgb("#a8221c"), s: (paint: rgb("#5e100c"), thickness: 0.8pt))
  draw.line(P(212, 158), P(243, 154), stroke: (paint: rgb("#f0e6d0"), thickness: 4pt))
  // 白/蓝罐头（下方居中）
  poly(((246, 152), (272, 148), (274, 182), (248, 186)), fill: rgb("#e6e6e6"), s: (paint: rgb("#888"), thickness: 0.8pt))
  poly(((255, 154), (268, 152), (269, 180), (256, 182)), fill: rgb("#3a6ab0"), s: none)
  // 右前黄色 SUGAR 盒（倾斜）
  poly(((250, 168), (300, 172), (294, 208), (244, 204)), fill: rgb("#e6cc48"), s: (paint: rgb("#8a7a20"), thickness: 0.8pt))
  txt(272, 190, [SUGAR], size: 7pt, fill: rgb("#2a2a2a"), angle: 4deg)
  // 右侧红色易拉罐
  draw.circle(P(285, 160), radius: 0, fill: none, stroke: none)
  poly(((282, 146), (312, 150), (308, 188), (278, 184)), fill: rgb("#c8c8c8"), s: (paint: rgb("#777"), thickness: 0.8pt))
  draw.line(P(284, 154), P(309, 157), stroke: (paint: rgb("#c8281e"), thickness: 4pt))
  draw.line(P(282, 172), P(308, 175), stroke: (paint: rgb("#c8281e"), thickness: 4pt))
  // 深色小罐（中下）
  poly(((198, 168), (226, 170), (224, 194), (196, 192)), fill: rgb("#4a4a56"), s: (paint: rgb("#222"), thickness: 0.8pt))

  // 箱体底部/边框重新描边（压在物体边缘上，示意前后遮挡）
  draw.line(P(102, 55), P(332, 55), stroke: (paint: rgb("#111"), thickness: 2pt))
  draw.line(P(102, 55), P(102, 215), stroke: (paint: rgb("#111"), thickness: 2pt))
  draw.line(P(332, 55), P(332, 215), stroke: (paint: rgb("#111"), thickness: 2pt))
  draw.line(P(102, 215), P(332, 215), stroke: (paint: rgb("#111"), thickness: 2pt))
})
