// =====================================================================
// 图 17.4 —— 外周化学感受器（CeTZ 手绘矢量重绘）
// 原图：figures/fig17.4.png（1500×1371 px）
// 示意图：延髓（medulla）发出舌咽神经与迷走神经，分别支配颈动脉体的
// 颈动脉窦区与主动脉体的主动脉弓区；外周化学感受器感受 PO2↓、PCO2↑、pH↓，
// 传入冲动经舌咽神经（颈动脉体）和迷走神经（主动脉体）到达延髓呼吸中枢。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1371
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#111111")
#let MAR = rgb("#7a3a3a")
#let MARD = rgb("#5c2424")
#let BRN = rgb("#b08a55")
#let BRN2 = rgb("#c9a877")
#let NERVE = rgb("#b9b9b9")

#let t(x, y, body, size: 11pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
// Catmull-Rom 开放样条采样
#let cr(pts, n: 12) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.at(pts.len() - 1))
  out
}
// 血管：黑色描边 + 栗色管腔
#let vessel(ctrl, w: 12pt) = {
  let pts = cr(ctrl, n: 14).map(p => P(p.at(0), p.at(1)))
  draw.line(..pts, stroke: (paint: INK, thickness: w + 3.2pt, cap: "round", join: "round"))
  draw.line(..pts, stroke: (paint: MAR, thickness: w, cap: "round", join: "round"))
}
// 神经：灰色粗线
#let nerve(ctrl, w: 4.6pt) = {
  let pts = cr(ctrl, n: 14).map(p => P(p.at(0), p.at(1)))
  draw.line(..pts, stroke: (paint: NERVE, thickness: w, cap: "round", join: "round"))
}
// 倾斜椭圆（血管断端 / 化学感受器小体）
#let ell(cx, cy, a, b, deg, fill, stroke) = {
  let th = deg * calc.pi / 180
  let out = ()
  for i in range(37) {
    let s = 2 * calc.pi * i / 36
    let ex = a * calc.cos(s)
    let ey = b * calc.sin(s)
    out.push(P(cx + ex * calc.cos(th) - ey * calc.sin(th), cy + ex * calc.sin(th) + ey * calc.cos(th)))
  }
  draw.line(..out, fill: fill, stroke: stroke, close: true)
}
// 引线
#let leader(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: INK, thickness: 1.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 血管（先画血管，神经与感受器叠在其上）----------
  // 左侧：左颈总动脉 + 颈外动脉 + 左锁骨下动脉分支
  vessel(((335, 655), (350, 740), (372, 850), (392, 950), (410, 1020)))
  vessel(((338, 690), (270, 700), (190, 700), (152, 712)))
  vessel(((160, 945), (230, 975), (310, 1005), (380, 1030)))
  // 右侧：右颈总动脉 + 颈外动脉 + 右锁骨下动脉
  vessel(((608, 632), (585, 710), (535, 810), (475, 920), (440, 1000), (425, 1030)))
  vessel(((618, 660), (680, 675), (742, 690)))
  vessel(((610, 1035), (650, 1022), (688, 1038)))
  // 主动脉弓（左、右两支）
  vessel(((405, 1005), (335, 1040), (245, 1070), (155, 1100), (85, 1160), (55, 1240), (80, 1320), (112, 1360)))
  vessel(((430, 1020), (500, 1060), (568, 1118), (615, 1195), (622, 1275), (610, 1305)))
  // 主动脉弓下方的弧形血管（弓内缘）
  vessel(((600, 1118), (520, 1170), (430, 1185), (340, 1160)), w: 11pt)

  // ---------- 血管断端（浅色椭圆）----------
  for (x, y, a, b, d) in ((335, 650, 34, 20, -10), (150, 712, 24, 18, 0), (608, 628, 34, 20, 15), (746, 688, 24, 18, 5), (156, 942, 26, 19, -10), (692, 1036, 24, 18, 0), (112, 1362, 30, 20, -20), (608, 1308, 30, 20, 10)) {
    ell(x, y, a, b, d, rgb("#d6a9a9"), 2pt + INK)
  }

  // ---------- 延髓（棕色，圆顶分叶，下方球状膨大）----------
  draw.rect(P(322, 150), P(482, 420), fill: BRN, stroke: (paint: INK, thickness: 2.4pt), radius: 2pt)
  draw.circle(P(402, 410), radius: 60 * u, fill: BRN, stroke: 2.4pt + INK)
  // 延髓表面的浅色纵纹（分叶感）
  for x in (350, 402, 452) {
    draw.line(P(x, 158), P(x, 405), stroke: (paint: BRN2, thickness: 5pt, cap: "round"))
  }
  draw.line(P(330, 330), P(475, 330), stroke: (paint: BRN2, thickness: 3pt, cap: "round"))

  // ---------- 神经（灰色，自延髓发出并沿血管下行）----------
  // 舌咽神经（左）：至颈动脉体
  nerve(((462, 160), (350, 175), (200, 205), (60, 270), (22, 330), (42, 398), (130, 428), (225, 458), (228, 520), (266, 588), (318, 672)))
  // 迷走神经（左）：沿左颈总动脉下行至主动脉弓
  nerve(((458, 215), (330, 245), (252, 315), (210, 415), (210, 498), (258, 568), (298, 640), (292, 705), (322, 782), (360, 900), (332, 1080), (305, 1170)))
  // 迷走神经（右）：沿右颈总动脉下行至主动脉体
  nerve(((478, 200), (620, 248), (730, 300), (790, 380), (780, 468), (738, 528), (688, 600), (632, 660), (560, 720), (492, 800), (452, 900), (422, 1020), (402, 1160), (350, 1205)))
  // 舌咽神经（右）：至颈动脉体
  nerve(((485, 160), (650, 180), (780, 220), (860, 270), (832, 320), (760, 340), (660, 360), (600, 420), (560, 480), (570, 540), (620, 600), (672, 648)))
  // 延髓顶部的小神经根
  nerve(((432, 148), (300, 128), (200, 132), (78, 160)), w: 3.2pt)
  nerve(((452, 148), (600, 138), (700, 148), (806, 180)), w: 3.2pt)

  // ---------- 化学感受器小体（黑色小椭圆）----------
  // 颈动脉体（左、右）
  ell(325, 680, 44, 16, -18, INK, none)
  ell(694, 652, 44, 16, 18, INK, none)
  // 主动脉体（主动脉弓处）
  ell(262, 1205, 34, 15, -25, INK, none)
  ell(330, 1168, 34, 15, -15, INK, none)
  ell(506, 1238, 34, 15, 12, INK, none)

  // ---------- 引线与文字标注 ----------
  // Medulla
  t(618, 30, [延髓], size: 14pt)
  leader(600, 34, 432, 162)
  // Glossopharyngeal nerve
  t(975, 295, [舌咽神经], size: 11pt, anchor: "west")
  leader(945, 302, 790, 302)
  // Vagus nerve
  t(975, 410, [迷走神经], size: 11pt, anchor: "west")
  leader(945, 418, 600, 428)
  // Carotid body
  t(975, 612, [颈动脉体], size: 11pt, anchor: "west")
  leader(945, 620, 712, 652)
  // Aortic body
  t(975, 1245, [主动脉体], size: 11pt, anchor: "west")
  leader(945, 1250, 520, 1238)
})
