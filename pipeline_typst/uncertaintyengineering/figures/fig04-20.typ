// =====================================================================
// 图 4.20 —— 多阶段传感器冲突识别矩阵与各阶段传感器状态
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-20.png（985×970 px）
// 上部：冲突矩阵 C^(m)（Q1–Q3，数值用小数逗号），及其收缩/传递到后续阶段；
// 中部：19 个传感器/模型名称 × 六个阶段 (I)–(VI) 的状态（白=无冲突，
//   灰=含受冲突影响的传感器，黑=冲突），右侧 Rc/% 为冲突率；
// 下部：各阶段方框编号 (I)…(VI)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 985
#set page(width: 14cm + 0.50 * 1cm, height: 970 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#c8c8c8")
#let c-light = rgb("#dddddd")

// 19 个传感器的名称与行 y 坐标
#let names = (
  [$F_("S6")$], [$epsilon^U_1$], [$epsilon^U_11$], [$epsilon^U_13$], [$epsilon^U_15$],
  [$epsilon^U_19$], [$epsilon^U_4$], [$epsilon^U_7$], [$epsilon^L_1$], [$epsilon^L_2$],
  [$epsilon^L_3$], [$F_("P1")$], [$F_("P2")$], [$F_("P3")$], [$F_("S4")$],
  [$F_("S5")$], [$D_11$], [$D_12$], [$D_13$],
)
#let rowy(i) = 264 + 30.8 * i

// 绘制竖直细杆
#let bar(x-left, x-right, fill, y0: 245, y1: 845) = {
  draw.rect(P(x-left, y0), P(x-right, y1), fill: fill, stroke: 1.0pt + c-ink)
  // 底部向下箭头
  draw.line(P((x-left + x-right) / 2, y1), P((x-left + x-right) / 2, y1 + 16), stroke: 1.4pt + c-ink)
  draw.line(P((x-left + x-right) / 2, y1 + 18), P((x-left + x-right) / 2 - 5, y1 + 9), P((x-left + x-right) / 2 + 5, y1 + 9), close: true, fill: c-ink, stroke: none)
}

// 状态圆
#let dot(x, y, fill) = {
  draw.circle(P(x, y), radius: 14 * u, fill: fill, stroke: 1.0pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(985, 970), fill: white, stroke: none)

  // ======================= 图例（右上） =======================
  draw.rect(P(550, 46), P(590, 74), fill: c-ink, stroke: 1.0pt + c-ink)
  draw.content(P(600, 60), text(size: 10pt)[冲突], anchor: "west")
  draw.rect(P(550, 86), P(590, 112), fill: c-gray, stroke: 1.0pt + c-ink)
  draw.content(P(600, 99), text(size: 10pt)[含受冲突影响的传感器], anchor: "west")
  draw.rect(P(550, 124), P(590, 150), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(600, 137), text(size: 10pt)[无冲突], anchor: "west")

  // ======================= 冲突矩阵 C^(m) =======================
  draw.content(P(255, 24), text(size: 11pt)[$C^((m))$], anchor: "center")
  draw.content(P(338, 20), text(size: 10pt)[$Q_1^("III")$], anchor: "center")
  draw.content(P(395, 20), text(size: 10pt)[$Q_2^("III")$], anchor: "center")
  draw.content(P(452, 20), text(size: 10pt)[$Q_3^("III")$], anchor: "center")
  // 行标签
  draw.content(P(262, 68), text(size: 10pt)[$Q_1^("III")$], anchor: "center")
  draw.content(P(262, 110), text(size: 10pt)[$Q_2^("III")$], anchor: "center")
  draw.content(P(262, 152), text(size: 10pt)[$Q_3^("III")$], anchor: "center")
  // 单元格（x: 308|365|422|481；y: 47|89|131|173）
  let xs = (308, 365, 422, 481)
  let ys = (47, 89, 131, 173)
  let cell-fill = ((false, true, true), (true, false, false), (true, false, false))
  let cell-text = (("0", "5,5", "6,5"), ("5,5", "0", "1,5"), ("6,5", "1,5", "0"))
  for r in range(3) {
    for c in range(3) {
      let fill = if cell-fill.at(r).at(c) { c-ink } else { white }
      draw.rect(P(xs.at(c), ys.at(r)), P(xs.at(c + 1), ys.at(r + 1)), fill: fill, stroke: 1.0pt + c-ink)
      draw.content(
        P((xs.at(c) + xs.at(c + 1)) / 2, (ys.at(r) + ys.at(r + 1)) / 2),
        text(size: 10pt, fill: (if cell-fill.at(r).at(c) { white } else { c-ink }))[#(cell-text.at(r).at(c))],
        anchor: "center",
      )
    }
  }
  // 由矩阵指向阶段 III 的漏斗连线
  draw.line(P(308, 173), P(350, 240), stroke: 0.8pt + c-ink)
  draw.line(P(481, 173), P(440, 240), stroke: 0.8pt + c-ink)

  // ======================= 左侧名称 =======================
  draw.content(P(12, 183), text(size: 10.5pt)[传感器 k], anchor: "west")
  draw.content(P(12, 220), text(size: 10.5pt)[名称], anchor: "west")
  for (i, lab) in names.enumerate() {
    draw.content(P(92, rowy(i)), text(size: 9.5pt)[#lab], anchor: "east")
  }

  // ======================= 水平虚线 =======================
  let conflict-rows = (0, 1, 3, 10, 11, 12)
  for i in range(19) {
    let yy = rowy(i)
    if i in conflict-rows {
      draw.line(P(125, yy), P(858, yy), stroke: (paint: c-ink, thickness: 0.7pt, dash: (6pt, 5pt)))
    } else {
      draw.line(P(125, yy), P(768, yy), stroke: (paint: c-light, thickness: 0.7pt, dash: (5pt, 4pt)))
    }
  }

  // ======================= 阶段标题与“收缩”框 =======================
  draw.content(P(160, 225), text(size: 10pt)[$Q_1^("I")$], anchor: "center")
  draw.content(P(190, 225), text(size: 10pt)[$Q_2^("I")$], anchor: "center")
  draw.content(P(225, 230), text(size: 11pt)[…], anchor: "center")
  draw.rect(P(240, 200), P(337, 232), radius: 5 * u, fill: c-gray, stroke: 1.0pt + c-ink)
  draw.content(P(288, 216), text(size: 10.5pt)[收缩], anchor: "center")
  draw.content(P(486, 225), text(size: 8.5pt)[$Q_1^("IV")$], anchor: "center")
  draw.content(P(523, 225), text(size: 8.5pt)[$Q_2^("IV")$], anchor: "center")
  draw.content(P(588, 225), text(size: 8.5pt)[$Q_1^("V")$], anchor: "center")
  draw.content(P(624, 225), text(size: 8.5pt)[$Q_2^("V")$], anchor: "center")
  draw.content(P(699, 225), text(size: 8.5pt)[$Q_1^("VI")$], anchor: "center")
  draw.content(P(735, 225), text(size: 8.5pt)[$Q_2^("VI")$], anchor: "center")
  draw.content(P(790, 230), text(size: 11pt)[…], anchor: "center")

  // ======================= 竖直杆 =======================
  // 阶段 I
  bar(160, 170, white)
  bar(184, 195, white)
  // 阶段 II
  bar(262, 272, white)
  bar(285, 295, white)
  bar(310, 319, white)
  // 阶段 III（黑）
  bar(365, 375, c-ink)
  bar(390, 400, c-ink)
  bar(415, 425, c-ink)
  // 阶段 IV（黑）
  bar(484, 494, c-ink)
  bar(515, 525, c-ink)
  // 阶段 V（灰）
  bar(588, 598, c-gray)
  bar(613, 623, c-gray)
  // 阶段 VI（灰）
  bar(699, 709, c-gray)
  bar(723, 733, c-gray)

  // ======================= 状态圆 =======================
  // 阶段 I
  dot(165, rowy(0), white); dot(190, rowy(0), white)
  dot(190, rowy(7), white); dot(190, rowy(8), white); dot(190, rowy(9), white)
  dot(190, rowy(14), white)
  // 阶段 II
  dot(267, rowy(0), c-gray)
  dot(290, rowy(5), white); dot(314, rowy(6), white); dot(267, rowy(7), white)
  dot(314, rowy(8), white); dot(290, rowy(9), white)
  dot(290, rowy(15), white); dot(267, rowy(16), white); dot(314, rowy(17), white)
  // 阶段 III（黑圆）
  dot(370, rowy(10), c-ink); dot(395, rowy(11), c-ink); dot(420, rowy(12), c-ink)
  // 阶段 IV（黑圆）
  dot(489, rowy(0), c-ink); dot(489, rowy(1), c-ink); dot(489, rowy(3), c-ink); dot(520, rowy(10), c-ink)
  // 阶段 V
  dot(593, rowy(1), c-gray); dot(593, rowy(2), white); dot(593, rowy(6), white)
  dot(618, rowy(8), white); dot(618, rowy(11), c-gray)
  // 阶段 VI
  dot(704, rowy(2), white); dot(704, rowy(3), c-gray); dot(704, rowy(5), white)
  dot(704, rowy(11), c-gray); dot(728, rowy(12), c-gray)

  // ======================= 右侧冲突率 Rc / % =======================
  draw.line(P(858, 219), P(858, 821), stroke: 1.2pt + c-ink)
  draw.line(P(856, 821), P(968, 821), stroke: 1.2pt + c-ink)
  draw.line(P(972, 821), P(958, 815), P(958, 827), close: true, fill: c-ink, stroke: none)
  draw.line(P(952, 196), P(952, 821), stroke: (paint: c-ink, thickness: 0.9pt, dash: (4pt, 3pt)))
  draw.content(P(952, 184), text(size: 11pt, style: "italic")[100], anchor: "center")
  draw.content(P(900, 852), text(size: 11pt)[Rc \/ %], anchor: "center")
  // Rc 条形
  for (ri, pct) in ((0, 33), (1, 50), (3, 50), (10, 67), (11, 33), (12, 33)) {
    let yy = rowy(ri)
    let w = pct * 0.94
    draw.rect(P(858, yy - 10.5), P(858 + w, yy + 10.5), fill: c-ink, stroke: none)
    draw.content(P(858 + w / 2, yy), text(size: 10pt, fill: white)[#pct], anchor: "center")
  }

  // ======================= 底部阶段方框 =======================
  let boxes = (
    (130, 222, white, "I", ("冲击", "力")),
    (240, 339, white, "II", ("收缩",)),
    (350, 442, c-ink, "III", ("力", "对称")),
    (456, 548, c-ink, "IV", ("支承力", "1")),
    (564, 656, c-gray, "V", ("支承力", "2")),
    (668, 761, c-gray, "VI", ("支承力", "3")),
  )
  for (x0, x1, fill, roman, lines) in boxes {
    draw.rect(P(x0, 862), P(x1, 930), fill: fill, stroke: 1.0pt + c-ink)
    let tc = if fill == c-ink { white } else { c-ink }
    let cx = (x0 + x1) / 2
    if lines.len() == 1 {
      draw.content(P(cx, 896), text(size: 11pt, fill: tc)[#(lines.at(0))], anchor: "center")
    } else {
      draw.content(P(cx, 884), text(size: 10.5pt, fill: tc)[#(lines.at(0))], anchor: "center")
      draw.content(P(cx, 908), text(size: 10.5pt, fill: tc)[#(lines.at(1))], anchor: "center")
    }
    draw.content(P(cx, 951), text(size: 11pt)[#roman], anchor: "center")
  }
  // 末尾“…”方框
  draw.rect(P(780, 862), P(865, 930), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(822, 896), text(size: 11pt)[…], anchor: "center")

  // ======================= 左侧底部说明 =======================
  draw.content(P(10, 874), text(size: 10pt)[比较量], anchor: "west")
  draw.content(P(10, 902), text(size: 10pt)[（指标 m）], anchor: "west")
  draw.content(P(88, 868), text(size: 11pt)[…], anchor: "center")
})
