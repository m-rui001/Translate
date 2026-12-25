// =====================================================================
// 图 5.12 —— 机床（冲压设备）结构层次与关注程度/可测性分析
// 原图：figures/fig05-12.png（1000×547）
// 说明：左侧照片用灰度矢量轮廓示意近似；右侧为同心结构层环与指标框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 547
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.4pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 5.4pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let arr(a, b, t: 1.1pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.45),
)

#let dk = rgb("#3a3a3a")
#let md = rgb("#7d7d7d")
#let lt = rgb("#c9c9c9")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左侧：机床照片（灰度轮廓示意近似）----------
  draw.line(
    P(12, 540), P(20, 490), P(60, 470), P(90, 440), P(95, 300), P(118, 240),
    P(150, 190), P(150, 120), P(170, 60), P(210, 30), P(230, 20), P(250, 26),
    P(260, 12), P(310, 12), P(320, 30), P(360, 50), P(372, 120), P(378, 230),
    P(390, 260), P(388, 430), P(350, 470), P(300, 480), P(275, 530), P(280, 540),
    close: true, fill: rgb("#b6b6b6"), stroke: st(0.6pt, rgb("#6a6a6a")),
  )
  // 机身内部阴影与细节
  draw.rect(P(160, 120), P(250, 300), fill: rgb("#9c9c9c"), stroke: st(0.5pt, rgb("#555555")))
  draw.rect(P(170, 150), P(205, 240), fill: rgb("#6e6e6e"), stroke: st(0.4pt, rgb("#444444")))
  draw.rect(P(215, 140), P(245, 250), fill: rgb("#8f8f8f"), stroke: st(0.4pt, rgb("#444444")))
  draw.circle(P(160, 140), radius: 22 * u, fill: rgb("#d8d8d8"), stroke: st(0.6pt, rgb("#555555")))
  draw.circle(P(160, 140), radius: 10 * u, fill: rgb("#7a7a7a"), stroke: st(0.4pt, rgb("#333333")))
  draw.rect(P(130, 250), P(260, 330), fill: rgb("#c4c4c4"), stroke: st(0.6pt, rgb("#555555")))
  draw.rect(P(125, 300), P(390, 340), fill: rgb("#d2d2d2"), stroke: st(0.6pt, rgb("#555555")))
  draw.rect(P(180, 350), P(360, 460), fill: rgb("#999999"), stroke: st(0.5pt, rgb("#555555")))
  draw.rect(P(200, 370), P(330, 410), fill: rgb("#666666"), stroke: none)
  draw.rect(P(270, 420), P(310, 520), fill: rgb("#c0c0c0"), stroke: st(0.5pt, rgb("#555555")))
  // 人物
  draw.circle(P(258, 390), radius: 6 * u, fill: rgb("#8a8a8a"), stroke: none)
  draw.line(P(258, 396), P(258, 450), stroke: st(2pt, rgb("#8a8a8a")))
  draw.line(P(258, 450), P(252, 500), stroke: st(1.5pt, rgb("#8a8a8a")))
  draw.line(P(258, 450), P(264, 500), stroke: st(1.5pt, rgb("#8a8a8a")))

  // 虚线标注框与引线
  draw.rect(P(6, 238), P(385, 540), fill: none, stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  arr((126, 240), (305, 76))
  arr((196, 345), (462, 345))
  arr((290, 368), (640, 440))
  draw.line(P(150, 120), P(418, 120), stroke: st(0.9pt, black))
  draw.line(P(250, 250), P(430, 250), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(430, 250), P(490, 278), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  draw.circle(P(126, 240), radius: 3.5 * u, fill: black, stroke: none)
  draw.circle(P(196, 345), radius: 3.5 * u, fill: black, stroke: none)
  draw.circle(P(290, 368), radius: 3.5 * u, fill: black, stroke: none)
  draw.circle(P(248, 120), radius: 3.5 * u, fill: black, stroke: none)

  // ---------- 中部：同心结构层 ----------
  draw.circle(P(545, 255), radius: 152 * u, fill: dk, stroke: none)
  draw.circle(P(545, 255), radius: 112 * u, fill: rgb("#9a9a9a"), stroke: none)
  draw.circle(P(545, 255), radius: 74 * u, fill: rgb("#5a5a5a"), stroke: none)
  draw.rect(P(471, 225), P(619, 285), fill: rgb("#b8b8b8"), stroke: none)
  draw.circle(P(545, 258), radius: 74 * u, fill: rgb("#5a5a5a"), stroke: none)
  // 中心圆渐变近似（上深下浅）
  draw.circle(P(545, 255), radius: 72 * u, fill: rgb("#6e6e6e"), stroke: none)
  draw.rect(P(473, 255), P(617, 327), fill: rgb("#6e6e6e"), stroke: none)
  // 文字（环上白字/黑字）
  txt(545, 78, [机架], size: 6.5pt, fill: white)
  txt(545, 118, [驱动装置], size: 6.5pt, fill: white)
  txt(505, 147, [夹具/], size: 6pt, fill: white)
  txt(505, 164, [导向], size: 6pt, fill: white)
  txt(520, 190, [刀具], size: 6pt)
  txt(520, 213, [工件], size: 6pt)
  txt(520, 238, [夹紧], size: 6pt)
  txt(545, 292, [驱动装置], size: 6.5pt, fill: white)
  txt(545, 360, [机架], size: 6.5pt, fill: white)

  // 引线（环上小圆点 → 右侧指标框）
  for (px, py, bx, by) in ((535, 82, 722, 62), (545, 122, 722, 112), (515, 155, 722, 170),
      (530, 190, 722, 232), (530, 212, 722, 298), (530, 238, 722, 425), (530, 290, 722, 520)) {
    draw.circle(P(px, py), radius: 3.2 * u, fill: rgb("#2a2a2a"), stroke: st(0.6pt, white))
    draw.line(P(px, py), P(bx, by), stroke: st(0.8pt, black))
  }

  // ---------- 右侧指标框 ----------
  let box(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#d9d9d9"), stroke: st(0.8pt, black))
  // 1 机架膨胀
  box(722, 40, 980, 84)
  txt(740, 62, [•  机架膨胀], size: 6pt, anchor: "west")
  draw.rect(P(928, 44), P(978, 80), fill: white, stroke: st(0.6pt, black))
  draw.line(P(953, 40), P(953, 84), stroke: st(0.6pt, black))
  txt(940, 62, [--], size: 6pt)
  txt(965, 62, [++], size: 6pt)
  // 2 驱动力/驱动力矩
  box(722, 90, 988, 140)
  txt(740, 108, [•  驱动力], size: 6pt, anchor: "west")
  txt(733, 127, [•  驱动力矩], size: 6pt, anchor: "west")
  draw.rect(P(936, 100), P(978, 130), fill: white, stroke: st(0.6pt, black))
  draw.line(P(957, 96), P(957, 134), stroke: st(0.6pt, black))
  txt(946, 114, [--], size: 6pt)
  txt(968, 114, [++], size: 6pt)
  // 3 输出运动
  box(732, 150, 988, 196)
  txt(747, 164, [•  输出运动], size: 6pt, anchor: "west")
  txt(740, 185, [•  预载/夹持力], size: 6pt, anchor: "west")
  draw.rect(P(936, 158), P(978, 188), fill: white, stroke: st(0.6pt, black))
  draw.line(P(957, 154), P(957, 192), stroke: st(0.6pt, black))
  txt(946, 172, [-], size: 6pt)
  txt(968, 172, [+], size: 6pt)
  // 4 反力/反力矩
  box(732, 220, 988, 266)
  txt(748, 234, [•  反力], size: 6pt, anchor: "west")
  txt(740, 256, [•  反力矩], size: 6pt, anchor: "west")
  draw.rect(P(936, 228), P(978, 258), fill: white, stroke: st(0.6pt, black))
  draw.line(P(957, 224), P(957, 262), stroke: st(0.6pt, black))
  txt(946, 242, [+], size: 6pt)
  txt(968, 242, [-], size: 6pt)
  // 5 几何/残余应力/硬度等
  box(732, 274, 990, 390)
  txt(750, 290, [•  几何（尺寸/角度）], size: 6pt, anchor: "west")
  txt(750, 310, [•  残余应力], size: 6pt, anchor: "west")
  txt(743, 330, [•  硬度/局部], size: 6pt, anchor: "west")
  txt(758, 348, [强度], size: 6pt, anchor: "west")
  txt(743, 368, [•  表面质量], size: 6pt, anchor: "west")
  draw.rect(P(942, 330), P(982, 358), fill: white, stroke: st(0.6pt, black))
  draw.line(P(962, 326), P(962, 362), stroke: st(0.6pt, black))
  txt(952, 344, [++], size: 6pt)
  txt(972, 344, [--], size: 6pt)
  // 6 反力/反力矩（下）
  box(732, 404, 982, 444)
  txt(748, 418, [•  反力], size: 6pt, anchor: "west")
  txt(740, 437, [•  反力矩], size: 6pt, anchor: "west")
  draw.rect(P(934, 408), P(980, 440), fill: white, stroke: st(0.6pt, black))
  draw.line(P(957, 406), P(957, 442), stroke: st(0.6pt, black))
  txt(945, 424, [+], size: 6pt)
  txt(968, 424, [-], size: 6pt)
  // 7 图例
  txt(780, 478, [--], size: 5.5pt)
  draw.rect(P(660, 462), P(690, 498), fill: rgb("#d9d9d9"), stroke: st(0.8pt, black))
  draw.rect(P(690, 462), P(720, 498), fill: rgb("#d9d9d9"), stroke: st(0.8pt, black))
  draw.rect(P(720, 462), P(750, 498), fill: rgb("#d9d9d9"), stroke: st(0.8pt, black))
  draw.rect(P(750, 462), P(780, 498), fill: rgb("#d9d9d9"), stroke: st(0.8pt, black))
  txt(690, 480, [--], size: 5.5pt)
  txt(720, 480, [-], size: 5.5pt)
  txt(750, 480, [+], size: 5.5pt)
  txt(780, 480, [++], size: 5.5pt)
  txt(660, 512, [低], size: 6pt)
  txt(762, 512, [高], size: 6pt)
  txt(855, 508, [关注程度], size: 6.5pt)
  txt(905, 486, [可测性], size: 6.5pt)
  arr((905, 512), (920, 512), t: 0.9pt)
})
