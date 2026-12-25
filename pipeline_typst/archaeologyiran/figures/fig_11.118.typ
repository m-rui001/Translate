// =====================================================================
// 图 11.118 —— Borazjan：浮雕残片，阳伞下遮护着王室人物（Zehbari 2020 图 31–32）
// 原图：figures/fig_11.118.jpg（349×382）
// 说明：左幅为残片线图（浅灰为残片石面，白色为缺失区；内绘阳伞、流苏、
//       人物与长杖，下附 10 cm 比例尺）；右幅为红色线描复原（阳伞流苏、
//       两名持杖人物）叠加在深灰残片照片之上，下附 0–50 cm 比例尺。
//       照片与人物细部为简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 349
#let H = 382
#let u = 10.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let stone = rgb("#8d8d8d")
#let stonel = rgb("#b9b9b9")
#let red = rgb("#c0392b")
#let dark = rgb("#3c3c3c")

// 折线
#let pl(pts, th: 1pt, col: ink, close: false) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if close { draw.line(close: true, ..arr, stroke: (paint: col, thickness: th)) }
  else { draw.line(..arr, stroke: (paint: col, thickness: th, join: "round")) }
}
// 填充多边形
#let poly(pts, fill: stone, col: none, th: 0.8pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if col == none { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
// 小圆
#let dot(x, y, r: 1.2, col: ink) = { draw.circle(P(x, y), radius: r * L, fill: col, stroke: none) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左幅：残片线图 ====================
  // 残片外形（不规则石面，灰色）
  poly(((22, 86), (40, 60), (70, 40), (105, 34), (130, 45), (160, 70), (165, 120), (160, 180), (150, 230), (140, 280), (125, 320), (105, 355), (75, 368), (45, 362), (30, 340), (22, 300), (26, 260), (30, 220), (22, 180), (18, 130)), fill: stonel, col: ink, th: 0.9pt)
  // 右侧与顶部深灰残留区
  poly(((120, 40), (150, 58), (165, 95), (162, 165), (150, 225), (142, 280), (128, 320), (112, 340), (108, 300), (124, 255), (136, 205), (140, 150), (132, 95)), fill: stone, col: none)
  poly(((22, 86), (40, 62), (70, 42), (105, 34), (128, 44), (120, 54), (95, 52), (65, 60), (38, 82), (28, 100)), fill: stone, col: none)
  // 左缘与下缘残留区
  poly(((30, 340), (45, 360), (75, 368), (105, 355), (112, 340), (95, 345), (72, 352), (45, 348), (32, 335)), fill: stone, col: none)
  poly(((22, 290), (27, 318), (28, 295), (26, 265)), fill: stone, col: none)

  // 阳伞顶（三角形伞面与伞杆）
  pl(((30, 128), (78, 112), (128, 126)), th: 0.9pt)
  pl(((30, 128), (32, 140)), th: 0.9pt)
  pl(((128, 126), (126, 138)), th: 0.9pt)
  // 伞顶小饰件（葫芦形）
  draw.circle(P(76, 96), radius: 3 * L, stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(76, 102), radius: 4.5 * L, stroke: (paint: ink, thickness: 0.8pt))
  // 伞面中轴横带
  pl(((40, 122), (78, 114), (118, 122)), th: 0.6pt)
  // 流苏（伞沿下垂的弧线与穗）
  for i in range(11) {
    let x0 = 36 + i * 8
    let y0 = 134 + (if i < 6 { (i * 2) } else { (10 - i) * 2 })
    // 下垂弧线
    draw.line(P(x0, y0), P(x0 + 2, y0 + 10), stroke: (paint: ink, thickness: 0.5pt))
    draw.line(P(x0 + 2, y0 + 10), P(x0 + 4, y0 + 1), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 伞杆（斜向长杖）
  pl(((80, 130), (92, 200), (100, 270), (108, 350)), th: 1.2pt)
  // 人物：坐者头部与肩（简化）
  pl(((58, 160), (80, 150), (102, 160)), th: 0.8pt)
  draw.circle(P(80, 172), radius: 9 * L, stroke: (paint: ink, thickness: 0.8pt))
  pl(((66, 186), (62, 215), (70, 240), (100, 240), (108, 212), (104, 188)), th: 0.8pt)
  // 手臂（伸向伞杆）
  pl(((100, 205), (88, 200), (86, 190)), th: 0.8pt)
  // 衣褶线
  pl(((72, 240), (76, 300), (82, 340)), th: 0.6pt)
  pl(((90, 240), (96, 300), (100, 336)), th: 0.6pt)
  // 左下方：残余的手持物/衣纹
  pl(((30, 200), (44, 210), (40, 250), (34, 280)), th: 0.7pt)
  pl(((44, 244), (58, 238), (64, 250), (52, 268), (40, 260)), th: 0.7pt)
  for i in range(4) {
    draw.circle(P(46 + i * 5, 250 - i * 2), radius: 1.6 * L, stroke: (paint: ink, thickness: 0.5pt))
  }
  // 10 cm 比例尺（五个小段）
  for i in range(5) {
    draw.line(P(80 + i * 5, 362), P(80 + i * 5, 368), stroke: (paint: ink, thickness: 0.9pt))
  }
  draw.line(P(80, 365), P(100, 365), stroke: (paint: ink, thickness: 0.9pt))
  draw.content(P(122, 366), text(size: 6pt)[10 cm], anchor: "center")

  // ==================== 右幅：红色复原线图 ====================
  // 红色外框
  draw.rect(P(186, 4), P(340, 352), stroke: (paint: red, thickness: 0.9pt))
  // 残片照片（深灰不规则形）
  poly(((222, 50), (238, 28), (265, 20), (290, 26), (305, 50), (308, 95), (302, 140), (290, 180), (270, 188), (250, 180), (240, 150), (232, 110), (228, 80)), fill: dark, col: none)
  // 残片上的浅色纹理（横向细线）
  for i in range(5) {
    pl(((232 + i * 2, 60 + i * 22), (298 - i * 2, 58 + i * 22)), th: 0.4pt, col: rgb("#6e6e6e"))
  }
  // 阳伞（红色线描：伞面与流苏）
  pl(((212, 112), (262, 72), (312, 108)), th: 0.9pt, col: red)
  pl(((212, 112), (222, 128)), th: 0.8pt, col: red)
  pl(((312, 108), (302, 124)), th: 0.8pt, col: red)
  pl(((222, 112), (308, 106)), th: 0.6pt, col: red)
  for i in range(13) {
    let x0 = 216 + i * 7.2
    let y0 = 112 + (if i < 7 { i * 1.6 } else { (13 - i) * 1.6 })
    draw.line(P(x0, y0 + 4), P(x0 - 1, y0 + 14), stroke: (paint: red, thickness: 0.5pt))
    draw.line(P(x0 - 1, y0 + 14), P(x0 + 2, y0 + 6), stroke: (paint: red, thickness: 0.5pt))
  }
  // 伞顶弧形饰
  pl(((236, 64), (262, 52), (290, 64)), th: 0.8pt, col: red)

  // 左侧人物（朝右，持长杖）
  // 头部与头巾
  draw.circle(P(240, 140), radius: 10 * L, stroke: (paint: red, thickness: 0.8pt))
  pl(((232, 128), (240, 120), (250, 128)), th: 0.8pt, col: red)
  // 长袍
  pl(((226, 158), (218, 220), (212, 290), (214, 345)), th: 0.9pt, col: red)
  pl(((252, 156), (262, 220), (270, 290), (274, 345)), th: 0.9pt, col: red)
  pl(((214, 345), (236, 348), (250, 344)), th: 0.8pt, col: red)
  pl(((250, 344), (262, 348), (274, 345)), th: 0.8pt, col: red)
  // 衣褶
  for i in range(3) {
    pl(((232 + i * 6, 190 + i * 8), (228 + i * 6, 250), (230 + i * 6, 320)), th: 0.5pt, col: red)
  }
  // 长杖与手
  pl(((224, 250), (222, 180), (228, 146)), th: 0.8pt, col: red)
  draw.circle(P(228, 146), radius: 3 * L, stroke: (paint: red, thickness: 0.7pt))
  pl(((228, 210), (240, 204), (252, 210)), th: 0.8pt, col: red)

  // 右侧人物（朝左，持长杖，戴帽）
  draw.circle(P(302, 180), radius: 9 * L, stroke: (paint: red, thickness: 0.8pt))
  pl(((292, 170), (300, 160), (312, 166), (316, 176)), th: 0.8pt, col: red)
  // 帽檐
  pl(((290, 172), (316, 170)), th: 0.8pt, col: red)
  // 长袍
  pl(((286, 196), (276, 250), (272, 300), (270, 346)), th: 0.9pt, col: red)
  pl(((314, 198), (324, 250), (330, 300), (332, 346)), th: 0.9pt, col: red)
  pl(((270, 346), (295, 349), (332, 346)), th: 0.8pt, col: red)
  // 衣褶
  for i in range(3) {
    pl(((292 + i * 6, 220 + i * 6), (290 + i * 6, 280), (292 + i * 6, 335)), th: 0.5pt, col: red)
  }
  // 长杖与手
  pl(((284, 260), (282, 200), (280, 176)), th: 0.8pt, col: red)
  draw.circle(P(280, 175), radius: 3 * L, stroke: (paint: red, thickness: 0.7pt))
  pl(((300, 222), (286, 216), (280, 208)), th: 0.8pt, col: red)

  // 0–50 cm 比例尺
  draw.line(P(230, 366), P(310, 366), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(230, 362), P(230, 370), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(310, 362), P(310, 370), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(230, 376), text(size: 6pt)[0], anchor: "center")
  draw.content(P(310, 376), text(size: 6pt)[50cm], anchor: "center")
})
