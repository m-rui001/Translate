// =====================================================================
// 图 7.19 —— 建筑层位平面图（Building Level 2、3A、4A、5）
// 原图：figures/fig_7.19.jpg（1041×682）
// 说明：四幅平面：Level 2（左，含大型储粮罐列、侵入坑、灶）；Level 3A
//       （中，标注 Room 211/373/63/304/271）；Level 4A（右上窄条，Pit 236、
//       Area 307）；Level 5（右下）。灰带 = 泥砖墙（Mud brick wall），
//       淺灰 = 夯土墙，白框 = 灶，黑点 = 坑，虚线圈 = 侵入坑，灰椭圆 = 储粮罐。
//       坐标网格标 C1/C、B1/B、A1/A；下方为图例、指北针与 0–5 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 682
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let mudb = rgb("#9c9c9c")
#let packed = rgb("#c8c8c8")
#let ln = (paint: ink, thickness: 0.6pt)
#let thin = (paint: ink, thickness: 0.4pt)
#let dash = (paint: ink, thickness: 0.6pt, dash: (4pt, 3pt))

// 泥砖墙：沿折线的粗灰带（带细描边）
#let mb(pts, w: 6) = {
  for k in range(pts.len() - 1) {
    let a = pts.at(k)
    let b = pts.at(k + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#5a5a5a"), thickness: w * 1pt + 1pt))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: mudb, thickness: w * 1pt))
  }
}
// 夯土墙：浅灰带
#let pw(pts, w: 5) = {
  for k in range(pts.len() - 1) {
    let a = pts.at(k)
    let b = pts.at(k + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#8a8a8a"), thickness: w * 1pt + 0.8pt))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: packed, thickness: w * 1pt))
  }
}
// 灶（白框）
#let hearth(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: ln)
// 坑（黑点/黑椭圆）
#let pit(cx, cy, rx, ry) = {
  let pts = ()
  for k in range(96) { let a = k * 360deg / 96; pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))) }
  draw.line(..pts, close: true, fill: ink, stroke: ink)
}
// 侵入坑（虚线圈）
#let ipit(cx, cy, rx, ry) = {
  let pts = ()
  for k in range(96) { let a = k * 360deg / 96; pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))) }
  draw.line(..pts, close: true, stroke: dash)
}
// 大型储粮罐（灰椭圆）
#let jar(cx, cy, rx, ry) = {
  let pts = ()
  for k in range(96) { let a = k * 360deg / 96; pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))) }
  draw.line(..pts, close: true, fill: rgb("#9a9a9a"), stroke: ln)
  draw.line(P(cx - rx * 0.5, cy - ry * 0.2), P(cx - rx * 0.1, cy - ry * 0.6), P(cx + rx * 0.4, cy - ry * 0.3),
    stroke: (paint: rgb("#c8c8c8"), thickness: 0.8pt))
}
// 网格标注
#let gl(x, y, s) = draw.content(P(x, y), text(size: 7pt)[#s], anchor: "center")
// 平面外框
#let frame(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: ln)
// 房间名
#let rooml(x, y, s) = {
  draw.content(P(x, y - 6), text(size: 5pt)[#s], anchor: "center")
  draw.content(P(x, y + 6), text(size: 7pt)[#(s.split(" ").at(1))], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= Building Level 2（左上大平面） =================
  frame(22, 18, 306, 464)
  // 网格标签
  gl(86, 10, "C1"); gl(240, 10, "C"); gl(10, 96, "C1"); gl(10, 230, "B1"); gl(10, 378, "A1")
  gl(318, 92, "C"); gl(318, 234, "B"); gl(318, 386, "A"); gl(86, 476, "A1"); gl(240, 476, "A")
  // 外缘泥砖墙
  mb(((28, 26), (296, 34), (300, 456), (30, 460), (28, 26)), w: 7)
  // 内部泥砖墙
  mb(((62, 36), (60, 150), (120, 160), (124, 320), (66, 332), (64, 450)), w: 6)
  mb(((124, 118), (260, 108), (262, 170), (128, 176)), w: 6)
  mb(((128, 200), (256, 194), (258, 244), (130, 250)), w: 6)
  mb(((130, 278), (250, 272), (252, 330), (132, 336)), w: 6)
  mb(((132, 360), (256, 356), (258, 418), (134, 422)), w: 6)
  mb(((170, 176), (172, 260)), w: 5)
  mb(((210, 110), (212, 448)), w: 5)
  mb(((72, 210), (128, 214)), w: 5)
  mb(((258, 118), (262, 456)), w: 6)
  mb(((30, 332), (72, 330)), w: 5)
  mb(((70, 400), (132, 404)), w: 5)
  // 灶（白框，墙体间隙处）
  hearth(64, 380, 86, 400); hearth(240, 170, 260, 190); hearth(236, 260, 256, 280)
  hearth(70, 60, 88, 78); hearth(282, 200, 300, 216)
  // 大型储粮罐列（中部，自北向南）
  for (jx, jy, rx, ry) in ((192, 134, 11, 14), (206, 150, 10, 13), (190, 170, 11, 14),
      (212, 192, 11, 14), (188, 216, 11, 14), (204, 232, 11, 14), (194, 256, 11, 14),
      (214, 276, 12, 15), (188, 294, 11, 14)) {
    jar(jx, jy, rx, ry)
  }
  // 两个小罐/壶
  jar(196, 318, 9, 10); jar(188, 332, 9, 10)
  // 侵入坑（虚线圈）
  ipit(94, 262, 30, 26)
  // 坑（黑点）
  pit(196, 404, 5, 5)
  // 四角零散
  draw.circle(P(76, 88), radius: 10 * u, fill: rgb("#d8d8d8"), stroke: ln)
  gl(160, 496, "建筑 第 2 层")

  // ================= Building Level 3A（中上平面） =================
  frame(360, 18, 642, 462)
  gl(420, 10, "C1"); gl(570, 10, "C"); gl(350, 96, "C1"); gl(350, 232, "B1")
  gl(350, 378, "A1"); gl(652, 94, "C"); gl(652, 234, "B"); gl(652, 388, "A")
  gl(420, 474, "A1"); gl(568, 474, "A")
  // 外墙
  mb(((366, 24), (636, 32), (638, 454), (368, 458), (366, 24)), w: 6)
  // 内墙
  mb(((410, 34), (412, 190), (470, 200), (468, 320), (412, 330), (410, 452)), w: 6)
  mb(((470, 132), (628, 122), (630, 170), (472, 180)), w: 6)
  mb(((520, 180), (524, 260), (572, 266), (570, 186)), w: 6)
  mb(((412, 268), (566, 262), (568, 318), (414, 324)), w: 6)
  mb(((412, 342), (630, 336), (632, 400), (414, 402)), w: 6)
  mb(((542, 396), (544, 456)), w: 5)
  mb(((490, 34), (494, 130)), w: 5)
  mb(((560, 34), (564, 126)), w: 5)
  mb(((590, 376), (592, 452)), w: 5)
  mb(((482, 402), (482, 450)), w: 5)
  // 弧形夯土墙（左中）
  draw.hobby(P(366, 240), P(392, 244), P(412, 262), stroke: (paint: rgb("#9a9a9a"), thickness: 5pt))
  draw.hobby(P(366, 240), P(392, 244), P(412, 262), stroke: (paint: packed, thickness: 4pt))
  // 房间标注
  rooml(486, 136, "房间 211")
  rooml(590, 132, "房间 373")
  rooml(578, 222, "房间 63")
  rooml(398, 336, "房间 304")
  rooml(488, 314, "房间 271")
  // 灶/小方框
  hearth(524, 152, 540, 168); hearth(430, 62, 446, 78); hearth(480, 250, 494, 266)
  hearth(576, 330, 590, 344); hearth(436, 300, 452, 314)
  // 小虚线方框
  draw.rect(P(432, 372), P(456, 392), fill: none, stroke: dash)
  gl(500, 496, "建筑 第 3A 层")

  // ================= Building Level 4A（右上窄条） =================
  frame(712, 12, 872, 354)
  gl(736, 6, "C1"); gl(866, 6, "C"); gl(702, 120, "B1"); gl(702, 230, "B")
  gl(700, 332, "A1"); gl(882, 122, "B"); gl(882, 240, "A"); gl(736, 364, "A1"); gl(866, 360, "A")
  // 倾斜长墙（泥砖）
  mb(((728, 40), (760, 46), (800, 210), (780, 330), (812, 344)), w: 8)
  mb(((760, 46), (770, 130), (756, 236), (774, 336)), w: 7)
  mb(((824, 60), (850, 96), (846, 180), (862, 240)), w: 6)
  mb(((804, 96), (846, 108)), w: 5)
  mb(((800, 170), (846, 160), (854, 200)), w: 5)
  mb(((786, 220), (846, 236), (858, 278)), w: 6)
  mb(((780, 268), (842, 292), (850, 336)), w: 6)
  mb(((738, 204), (774, 220), (780, 290)), w: 7)
  mb(((742, 296), (778, 306)), w: 6)
  mb(((816, 40), (838, 50), (842, 86)), w: 5)
  // Pit 236（黑点）与 Area 307
  pit(808, 146, 5, 5)
  gl(838, 140, "坑 236")
  gl(748, 248, "区 307")
  // 小虚线方框
  draw.rect(P(796, 124), P(826, 160), fill: none, stroke: dash)
  draw.rect(P(836, 96), P(868, 126), fill: none, stroke: dash)
  gl(800, 386, "建筑 第 4A 层")

  // ================= Building Level 5（右下平面） =================
  frame(806, 400, 1034, 668)
  gl(830, 392, "C1"); gl(1022, 392, "C"); gl(798, 482, "B1"); gl(798, 578, "B")
  gl(798, 660, "A1"); gl(1044, 484, "B"); gl(1044, 580, "A"); gl(830, 682, "A1"); gl(1022, 678, "A")
  // 外墙（斜边）
  mb(((840, 410), (1022, 418), (1012, 658), (850, 650), (840, 410)), w: 7)
  // 内部墙格（近方格状）
  mb(((874, 414), (880, 650)), w: 6)
  mb(((934, 418), (940, 654)), w: 6)
  mb(((992, 422), (996, 656)), w: 6)
  mb(((844, 460), (1016, 466)), w: 6)
  mb(((848, 520), (1018, 526)), w: 6)
  mb(((850, 580), (1012, 586)), w: 6)
  // 灶（白框）
  hearth(888, 430, 906, 446); hearth(952, 488, 968, 504); hearth(900, 546, 916, 562)
  hearth(958, 602, 976, 618)
  gl(900, 700, "建筑 第 5 层")

  // ================= 图例 =================
  // 行 1：Mud brick wall
  draw.rect(P(240, 564), P(278, 580), fill: mudb, stroke: rgb("#5a5a5a"))
  draw.content(P(288, 572), text(size: 8pt)[泥砖墙], anchor: "west")
  // 行 1 右：Pit
  pit(410, 572, 9, 8)
  draw.content(P(428, 572), text(size: 8pt)[坑], anchor: "west")
  // 行 2：Packed mud wall
  draw.rect(P(240, 590), P(278, 606), fill: packed, stroke: rgb("#8a8a8a"))
  draw.content(P(288, 598), text(size: 8pt)[夯泥墙], anchor: "west")
  // 行 2 右：Intrusive pit
  ipit(410, 598, 12, 10)
  draw.content(P(428, 598), text(size: 8pt)[侵入坑], anchor: "west")
  // 行 3：Hearth
  draw.rect(P(240, 616), P(278, 632), fill: white, stroke: ln)
  draw.content(P(288, 624), text(size: 8pt)[火塘], anchor: "west")
  // 行 3 右：Large storage jar
  draw.circle(P(408, 628), radius: 9 * u, fill: rgb("#9a9a9a"), stroke: ln)
  draw.content(P(428, 628), text(size: 8pt)[大 储存 罐], anchor: "west")

  // ================= 指北针与比例尺 =================
  draw.line(P(218, 668), P(218, 606), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(218, 606), P(208, 640), P(218, 632), P(228, 640), close: true, fill: ink, stroke: none)
  draw.content(P(206, 600), text(size: 11pt)[N], anchor: "center")
  // 比例尺 0–5 m
  let sx0 = 260
  let sy = 648
  for k in range(5) {
    draw.rect(P(sx0 + k * 20, sy), P(sx0 + (k + 1) * 20, sy + 5),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.4pt))
  }
  draw.content(P(sx0 - 4, sy + 14), text(size: 7pt)[0], anchor: "center")
  draw.content(P(sx0 + 118, sy + 14), text(size: 7pt)[5 m], anchor: "center")
})
