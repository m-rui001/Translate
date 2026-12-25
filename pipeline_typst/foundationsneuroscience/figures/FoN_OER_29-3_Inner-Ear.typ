// ============================================================
//  图：内耳与耳蜗剖面（FoN_OER_29-3_Inner-Ear，1281x~650）
//  左：耳部小图（耳蜗为蓝色）；右放大框：耳蜗管三阶剖面——
//  前庭阶、中阶（蜗管）、鼓阶与柯蒂器、内/外毛细胞。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // ---------- 左：耳部小图 ----------
  // 耳廓（灰色）
  draw.bezier(P(200, 560), P(120, 590), P(160, 595), P(135, 590), stroke: 2pt + black)
  draw.bezier(P(120, 590), P(90, 420), P(100, 510), P(90, 465), stroke: 2pt + black)
  draw.bezier(P(90, 420), P(140, 250), P(100, 340), P(115, 295), stroke: 2pt + black)
  draw.bezier(P(140, 250), P(210, 160), P(165, 200), P(190, 175), stroke: 2pt + black)
  draw.bezier(P(210, 160), P(280, 180), P(245, 165), P(265, 170), stroke: 2pt + black)
  draw.bezier(P(280, 180), P(300, 280), P(295, 220), P(302, 250), stroke: 2pt + black)
  draw.bezier(P(300, 280), P(260, 380), P(285, 330), P(272, 360), stroke: 2pt + black)
  draw.bezier(P(260, 380), P(300, 460), P(270, 420), P(288, 445), stroke: 2pt + black)
  draw.bezier(P(300, 460), P(330, 530), P(310, 500), P(320, 515), stroke: 2pt + black)
  draw.bezier(P(330, 530), P(260, 560), P(300, 545), P(280, 555), stroke: 2pt + black)
  draw.bezier(P(260, 560), P(200, 560), P(230, 563), P(215, 562), stroke: 2pt + black)
  // 外耳道（灰色）
  draw.line(..(P(240, 280), P(390, 310), P(440, 320), P(440, 400), P(390, 390), P(240, 410)), close: true, fill: rgb("#c9c9c9"), stroke: 2pt + black)
  // 半规管
  for (cx, cy, r) in ((420, 220, 34), (470, 215, 32), (500, 260, 28)) {
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: 6pt + rgb("#b0b0b0"))
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: 1.2pt + black)
  }
  // 耳蜗（蓝色高亮，位于右侧）
  draw.circle(P(490, 330), radius: 44 * u, fill: rgb("#5a9fd0"), stroke: 1.8pt + black)
  for i in range(3) {
    draw.arc(P(490, 330), start: 0deg, stop: 300deg, radius: (36 - i * 11) * u, stroke: 2.2pt + black)
  }
  // 放大引线
  draw.line(P(520, 300), P(600, 120), stroke: 1.6pt + black)
  draw.line(P(520, 370), P(600, 580), stroke: 1.6pt + black)

  // ---------- 右：耳蜗剖面（放大框） ----------
  draw.rect(P(600, 100), P(1180, 560), fill: white, stroke: 2pt + black)
  // 三阶（近似三个嵌套囊腔）
  // 外轮廓（前庭阶+鼓阶，粉色）
  draw.circle(P(880, 330), radius: (220 * u, 185 * u), fill: rgb("#f0c8b8"), stroke: 2pt + black)
  // 中阶（白色腔，位于中间）
  draw.circle(P(880, 330), radius: (130 * u, 105 * u), fill: rgb("#f4f4f4"), stroke: 1.8pt + black)
  // 前庭膜与基底膜（分隔线）
  draw.bezier(P(780, 250), P(880, 230), P(830, 235), P(860, 228), stroke: 2pt + black)
  draw.bezier(P(880, 230), P(1000, 270), P(950, 235), P(985, 255), stroke: 2pt + black)
  // 基底膜（下方斜线）
  draw.bezier(P(780, 420), P(900, 445), P(840, 440), P(880, 445), stroke: 2pt + black)
  draw.bezier(P(900, 445), P(1000, 400), P(960, 430), P(990, 415), stroke: 2pt + black)
  // 柯蒂器（中阶底部橙黄色隆丘）
  draw.bezier(P(820, 420), P(860, 360), P(835, 395), P(850, 375), stroke: 2pt + black)
  draw.bezier(P(860, 360), P(920, 380), P(890, 365), P(905, 370), stroke: 2pt + black)
  draw.bezier(P(920, 380), P(960, 410), P(945, 390), P(955, 400), stroke: 2pt + black)
  draw.line(P(960, 410), P(1000, 400), stroke: 2pt + black)
  // 盖膜（蓝色舌状）
  draw.bezier(P(860, 330), P(960, 320), P(900, 320), P(940, 318), stroke: 2.4pt + rgb("#3f9fd0"))
  draw.bezier(P(960, 320), P(980, 350), P(975, 330), P(980, 340), stroke: 2.4pt + rgb("#3f9fd0"))
  // 毛细胞（紫色小椭圆）
  draw.circle(P(885, 355), radius: (9 * u, 18 * u), fill: rgb("#8a4aa0"), stroke: 1pt + black)
  draw.circle(P(915, 365), radius: (9 * u, 16 * u), fill: rgb("#8a4aa0"), stroke: 1pt + black)
  draw.circle(P(940, 385), radius: (8 * u, 14 * u), fill: rgb("#8a4aa0"), stroke: 1pt + black)
  // 血管纹（中阶外侧壁深色）
  draw.line(P(1010, 290), P(1010, 380), stroke: 6pt + rgb("#8a3a4a"))

  // ---------- 标签 ----------
  T(P(210, 625), [耳蜗], size: 11pt)
  ARR(P(360, 612), P(475, 375), stroke: 0.9pt + black, scale: 0.42)
  T(P(680, 70), [阶], size: 10pt)
  T(P(680, 96), [中阶], size: 10pt)
  ARR(P(745, 85), P(825, 250), stroke: 0.9pt + black, scale: 0.42)
  T(P(855, 70), [阶], size: 10pt)
  T(P(855, 96), [前庭阶], size: 10pt)
  ARR(P(880, 105), P(884, 170), stroke: 0.9pt + black, scale: 0.42)
  T(P(1010, 70), [盖膜], size: 10pt)
  T(P(1010, 96), [膜], size: 10pt)
  ARR(P(1030, 108), P(950, 315), stroke: 0.9pt + black, scale: 0.42)
  T(P(1160, 210), [内毛], size: 10pt, anchor: "end")
  T(P(1160, 236), [细胞], size: 10pt, anchor: "end")
  ARR(P(1160, 222), P(950, 350), stroke: 0.9pt + black, scale: 0.42)
  T(P(1160, 390), [基底], size: 10pt, anchor: "end")
  T(P(1160, 416), [膜], size: 10pt, anchor: "end")
  ARR(P(1160, 400), P(980, 420), stroke: 0.9pt + black, scale: 0.42)
  T(P(1160, 500), [阶], size: 10pt, anchor: "end")
  T(P(1160, 526), [鼓阶], size: 10pt, anchor: "end")
  ARR(P(1160, 512), P(1050, 470), stroke: 0.9pt + black, scale: 0.42)
  T(P(660, 590), [纹], size: 10pt)
  T(P(660, 616), [血管], size: 10pt)
  ARR(P(740, 580), P(1005, 360), stroke: 0.9pt + black, scale: 0.42)
  T(P(880, 590), [器], size: 10pt)
  T(P(880, 616), [柯蒂氏器], size: 10pt)
  ARR(P(880, 575), P(890, 395), stroke: 0.9pt + black, scale: 0.42)
  T(P(1080, 590), [外], size: 10pt)
  T(P(1080, 616), [毛细胞], size: 10pt)
  ARR(P(1080, 575), P(940, 400), stroke: 0.9pt + black, scale: 0.42)
})
