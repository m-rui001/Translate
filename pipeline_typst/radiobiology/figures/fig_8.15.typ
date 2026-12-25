// =====================================================================
// 图 8.15 —— 急性放射损伤患者的分诊与处置流程图
// 原图：fig_8.15.png（934×1644 px）
// 纯 CeTZ 手绘：紫色圆角流程框（深紫=决定/终点，中紫=判断）、
// 虚线框（现场去污/分诊、医院分诊）、黑色箭头与 YES/NO 分支标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 1644
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let dark = rgb("#5a2a6e")
#let mid = rgb("#8a4a8a")

// 流程框
#let box(x1, y1, x2, y2, label, col: dark, size: 7.8pt, dashed: false, fill: none) = {
  let bw = (x2 - x1 - 12) * u * 1cm
  if dashed {
    draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: (paint: dark, thickness: 2.4pt, dash: (7pt, 5pt)), radius: 6pt)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), block(width: bw, align(center, text(size: size, fill: dark, weight: "bold")[#label])), anchor: "center")
  } else {
    draw.rect(P(x1, y1), P(x2, y2), fill: col, stroke: none, radius: 12pt)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), block(width: bw, align(center, text(size: size, fill: white, weight: "bold")[#label])), anchor: "center")
  }
}

// 直线箭头
#let arrow(x1, y1, x2, y2, size: 1.8pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: size))
  let dx = x2 - x1
  let dy = y2 - y1
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  draw.line(P(x2, y2), P(x2 - ux * 11 - uy * 5, y2 - uy * 11 + ux * 5), stroke: (paint: black, thickness: size))
  draw.line(P(x2, y2), P(x2 - ux * 11 + uy * 5, y2 - uy * 11 - ux * 5), stroke: (paint: black, thickness: size))
}

// 折线（无箭头）
#let poly(pts, size: 1.8pt) = {
  let pp = ()
  for (x, y) in pts { pp.push(P(x, y)) }
  draw.line(..pp, stroke: (paint: black, thickness: size))
}

#let lab(x, y, s) = {
  draw.content(P(x, y), text(size: 7.8pt, weight: "bold")[#s], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部 =================
  box(723, 13, 878, 117, [开始], col: dark, size: 9.1pt)
  arrow(800, 126, 800, 214)
  box(739, 267, 860, 388, [躯体外伤？], col: mid, size: 5.85pt)
  box(398, 304, 613, 390, [退出创伤分诊], col: dark, size: 5.85pt)
  arrow(733, 350, 639, 350)
  lab(683, 313, [否])
  arrow(803, 396, 803, 472)
  lab(838, 449, [是])

  // ================= 第二层：P1? / P2? / 现场去污 =================
  box(742, 526, 864, 652, [P1?], col: mid, size: 9.1pt)
  box(484, 542, 608, 663, [P2?], col: mid, size: 9.1pt)
  arrow(733, 594, 618, 594)
  lab(679, 572, [否])
  // 现场去污虚线框（左上）
  box(8, 519, 238, 622, [现场 \ 去污], dashed: true, size: 5.53pt)
  // P2 -> 现场去污（NO 折线）
  poly(((490, 572), (232, 572)), size: 1.8pt)
  arrow(360, 572, 232, 572)
  lab(417, 548, [否])
  // P1 向左到现场去污的上支线
  poly(((742, 548), (232, 548)), size: 1.8pt)
  arrow(340, 548, 232, 548)

  // P2 向下
  arrow(547, 668, 547, 760)
  lab(573, 726, [是])
  box(415, 788, 645, 904, [可在现场 \ 去污？], col: mid, size: 5.53pt)
  // 现场去污可能 -> 右侧汇流线（NO）
  arrow(650, 846, 909, 846)
  lab(678, 804, [否])
  // 现场去污可能 -> 左侧现场去污（YES，折线）
  poly(((415, 836), (365, 836), (365, 574)), size: 1.8pt)
  arrow(365, 574, 232, 574)
  lab(378, 800, [是])

  // P1 向下（YES）汇入右侧主线
  poly(((803, 655), (803, 675), (909, 675), (909, 790)), size: 1.8pt)
  arrow(909, 790, 909, 820)
  lab(866, 715, [是])

  // 现场去污 -> 现场分诊 -> P2?
  arrow(118, 632, 118, 750)
  box(8, 756, 239, 851, [现场 \ 放射分诊], dashed: true, size: 5.85pt)
  arrow(118, 895, 118, 990)
  box(54, 995, 180, 1108, [P2?], col: mid, size: 9.1pt)

  // ================= 第三层：医院容量 =================
  arrow(184, 1037, 313, 1037)
  lab(248, 1002, [是])
  box(317, 978, 501, 1094, [医院 \ 容量已满？], col: mid, size: 6.5pt)
  arrow(505, 1037, 640, 1037)
  lab(576, 1002, [否])
  arrow(660, 1037, 900, 1037)

  // 容量不足（YES）折线到 Delay 10-12 h
  poly(((424, 1100), (424, 1152), (629, 1152), (629, 1188)), size: 1.8pt)
  arrow(629, 1188, 629, 1206)
  lab(524, 1128, [是])

  // P2? 向下（NO）
  arrow(118, 1115, 118, 1194)
  lab(149, 1152, [否])
  box(19, 1202, 213, 1343, [门诊 \ 治疗？], col: mid, size: 7.15pt)
  arrow(219, 1273, 313, 1273)
  lab(274, 1240, [否])

  // Delay 框
  box(341, 1260, 484, 1351, [延迟至多 \ 24 h], col: dark, size: 5.85pt)
  box(522, 1260, 664, 1351, [延迟 \ 10–12 h], col: dark, size: 5.85pt)

  // 门诊（YES）向下
  arrow(118, 1352, 118, 1436)
  lab(149, 1400, [是])
  box(8, 1446, 220, 1545, [门诊 \ 治疗], col: dark, size: 6.83pt)

  // Delay -> Hospital
  arrow(413, 1358, 413, 1418)
  arrow(593, 1358, 593, 1418)
  box(356, 1441, 681, 1519, [医院], col: dark, size: 9.1pt)

  // 右侧主线 -> Hospital（向左箭头）
  poly(((909, 1100), (909, 1482)), size: 1.8pt)
  arrow(909, 1482, 686, 1482)

  // Hospital -> 医院分诊虚线框（折线）
  poly(((424, 1524), (424, 1592), (520, 1592)), size: 1.8pt)
  box(526, 1545, 927, 1655, [医院放射分诊], dashed: true, size: 6.83pt)
})
