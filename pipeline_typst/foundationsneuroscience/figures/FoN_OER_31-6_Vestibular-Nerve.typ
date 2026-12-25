// ============================================================
//  图：前庭神经与斯卡尔帕神经节（FoN_OER_31-6_Vestibular-Nerve，1281x~450）
//  内耳的平衡器官经前庭神经、斯卡尔帕（Scarpa）神经节投射到
//  脑干前庭核。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  // ---------- 左：内耳 ----------
  let fill = rgb("#f4d0c8")
  let oc = 2.4pt + black
  // 耳蜗（右下方螺旋）
  draw.circle(P(240, 300), radius: 55 * u, fill: fill, stroke: oc)
  for i in range(3) {
    draw.arc(P(240, 300), start: 0deg, stop: 340deg, radius: (42 - i * 12) * u, stroke: 1.8pt + black)
  }
  // 半规管（左上方）
  draw.bezier(P(150, 250), P(110, 170), P(140, 220), P(118, 190), stroke: oc)
  draw.bezier(P(110, 170), P(180, 150), P(135, 155), P(160, 148), stroke: oc)
  draw.bezier(P(180, 150), P(200, 240), P(200, 190), P(203, 215), stroke: oc)
  draw.bezier(P(140, 280), P(120, 360), P(130, 320), P(118, 345), stroke: oc)
  draw.bezier(P(120, 360), P(200, 350), P(150, 365), P(180, 358), stroke: oc)
  draw.bezier(P(200, 350), P(210, 260), P(210, 310), P(212, 285), stroke: oc)
  // 前庭神经纤维（粉/紫细线汇聚到神经节）
  for i in range(7) {
    let a = (-140 + i * 14) * 1deg
    draw.line(P(160 + calc.cos(a) * 62, 200 + calc.sin(a) * 90), P(300, 230), stroke: 1.4pt + rgb("#c080a0"))
  }
  // 斯卡尔帕神经节（灰色椭圆）
  draw.circle(P(305, 225), radius: (18 * u, 12 * u), fill: rgb("#9a8aa8"), stroke: 1.8pt + black)
  // 前庭神经（紫色线，向右到脑干）
  draw.bezier(P(320, 225), P(450, 250), P(360, 240), P(410, 250), stroke: 3pt + rgb("#7a5ab0"))
  draw.bezier(P(450, 250), P(560, 280), P(500, 255), P(535, 270), stroke: 3pt + rgb("#7a5ab0"))

  // ---------- 右：脑干背面观 ----------
  let oc2 = 2.2pt + black
  // 小脑（上部两叶）
  draw.bezier(P(640, 140), P(700, 40), P(650, 100), P(675, 65), stroke: oc2)
  draw.bezier(P(700, 40), P(760, 70), P(725, 50), P(745, 60), stroke: oc2)
  draw.bezier(P(760, 70), P(820, 40), P(785, 60), P(805, 50), stroke: oc2)
  draw.bezier(P(820, 40), P(880, 140), P(850, 70), P(870, 105), stroke: oc2)
  draw.bezier(P(880, 140), P(760, 180), P(830, 170), P(800, 180), stroke: oc2)
  draw.bezier(P(760, 180), P(640, 140), P(700, 180), P(665, 165), stroke: oc2)
  // 小脑纹
  for i in range(5) {
    draw.bezier(P(690 + i * 15, 80 + i * 8), P(720 + i * 15, 120 + i * 8), P(700 + i * 15, 100 + i * 8), P(712 + i * 15, 112 + i * 8), stroke: 1.2pt + rgb("#666666"))
  }
  // 脑干（延髓-脑桥，纵长）
  draw.bezier(P(710, 180), P(740, 200), P(720, 185), P(730, 195), stroke: oc2)
  draw.bezier(P(740, 200), P(800, 190), P(770, 195), P(790, 190), stroke: oc2)
  draw.bezier(P(800, 190), P(810, 250), P(808, 220), P(812, 235), stroke: oc2)
  draw.bezier(P(810, 250), P(790, 310), P(805, 280), P(798, 300), stroke: oc2)
  draw.bezier(P(790, 310), P(760, 410), P(780, 360), P(770, 390), stroke: oc2)
  draw.bezier(P(760, 410), P(740, 410), P(750, 418), P(744, 418), stroke: oc2)
  draw.bezier(P(740, 410), P(710, 310), P(720, 360), P(712, 335), stroke: oc2)
  draw.bezier(P(710, 310), P(700, 250), P(705, 280), P(700, 265), stroke: oc2)
  draw.bezier(P(700, 250), P(710, 180), P(695, 220), P(700, 200), stroke: oc2)
  // 脑桥横纹
  for i in range(6) {
    draw.bezier(P(715, 225 + i * 10), P(795, 220 + i * 10), P(750, 228 + i * 10), P(780, 225 + i * 10), stroke: 1.4pt + rgb("#666666"))
  }
  // 前庭核（小灰点）
  for (x, y) in ((735, 255), (745, 270), (765, 262), (780, 285)) {
    draw.circle(P(x, y), radius: 0.05, fill: rgb("#7a7a9a"), stroke: 1pt + black)
  }

  // ---------- 标签 ----------
  T(P(310, 60), [斯卡帕], size: 13pt)
  T(P(310, 88), [神经节], size: 13pt)
  draw.line(P(310, 105), P(310, 200), stroke: 1.8pt + black)
  T(P(480, 330), [前庭], size: 13pt)
  T(P(480, 358), [神经], size: 13pt)
  draw.line(P(480, 320), P(500, 260), stroke: 1.8pt + black)
})
