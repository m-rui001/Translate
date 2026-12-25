// ============================================================
// 图 7.1 固定效应（复数）模型的可视化（子组内为随机效应模型）
// 原图：ch07_ch07-0030_0_subgroups_sep.png（3000×3000）
// 上方：子组 A/B 的总体效应分布；下方：各子组内 4 项研究分布与抽样误差。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 1568
#let k = kit(W, H, wcm: 14.0, font: "Arial")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 14.0cm, height: 14.0cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 正态曲线（像素坐标系）：中心 cx、基线 by、峰值 top、标准差 sd
#let bell(cx, by, top, sd) = range(0, 160).map(i => {
  let x = cx - 3.2 * sd + i * 6.4 * sd / 159
  let y = by - (by - top) * calc.exp(-((x - cx) * (x - cx)) / (2 * sd * sd))
  (x, y)
})
#let bell-fill(cx, by, top, sd, fillc) = {
  let pts = bell(cx, by, top, sd)
  let poly = ((cx - 3.2 * sd, by),) + pts + ((cx + 3.2 * sd, by),)
  draw.line(..poly.map(p => P(p.at(0), p.at(1))), fill: fillc, stroke: none, close: true)
}
#let bell-stroke(cx, by, top, sd, t: 1.2pt) = {
  draw.line(..bell(cx, by, top, sd).map(p => P(p.at(0), p.at(1))), stroke: st(ink, t))
}

// 研究小图：分布曲线 + 均值虚线 + 估计点与误差箭头
#let study(cx, by, top, sd, est-dx, eps-label) = {
  bell-fill(cx, by, top, sd, rgb("#ebebeb"))
  bell-stroke(cx, by, top, sd, t: 1.3pt)
  ln((cx, by), (cx, top + 8), stroke: st(rgb("#555555"), 0.8pt, dash: (1.5pt, 1.5pt)))
  let ex = cx + est-dx
  // 误差箭头
  if est-dx > 0 {
    ln((cx, top + 75), (ex, top + 75), stroke: st(rgb("#444444"), 0.9pt))
  } else {
    ln((cx, top + 75), (ex, top + 75), stroke: st(rgb("#444444"), 0.9pt))
  }
  dot(cx, top + 75, 9, fill: rgb("#a0a0a0"))
  dot(ex, top + 75, 13, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.6pt))
  txt((cx + ex) / 2, top + 60, eps-label, size: 6.5pt)
  txt(cx, by + 26, [$theta_(#("1"))$], size: 8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 上方子组总体分布 ----------------
  txt(590, 117, [子组 A（固定）], size: 9.5pt, weight: "bold")
  txt(950, 117, [子组 B（固定）], size: 9.5pt, weight: "bold")
  txt(650, 205, [$hat(mu)_A$], size: 11pt)
  txt(895, 205, [$hat(mu)_B$], size: 11pt)

  bell-fill(650, 455, 253, 115, rgb("#c4c4c4"))
  bell-fill(895, 455, 338, 78, rgb("#b0b0b0"))
  // 两曲线轮廓（无描边，仅填充）
  // 子组均值虚线
  draw.line(P(650, 220), P(650, 505), stroke: st(ink, 1.0pt), dash: (1.2pt, 2.2pt))
  draw.line(P(895, 220), P(895, 505), stroke: st(ink, 1.0pt), dash: (1.2pt, 2.2pt))
  // 折线连接子组均值线与各研究
  draw.line(P(650, 505), P(410, 637), P(410, 1345), stroke: st(ink, 1.0pt), dash: (1.2pt, 2.2pt))
  draw.line(P(895, 505), P(1132, 637), P(1132, 1320), stroke: st(ink, 1.0pt), dash: (1.2pt, 2.2pt))

  // 标准差箭头
  ln((572, 368), (646, 368), stroke: st(ink, 1.2pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(520, 345, [$hat(sigma)_A$], size: 11pt)
  ln((898, 398), (990, 398), stroke: st(ink, 1.2pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(1022, 390, [$hat(sigma)_B$], size: 11pt)

  // ---------------- 左侧子组 A 的 4 项研究 ----------------
  // Study 1: 中心 315，基线 770，峰值 680，估计点偏左
  bell-fill(315, 770, 680, 92, rgb("#ebebeb"))
  bell-stroke(315, 770, 680, 92)
  ln((315, 770), (315, 690), stroke: st(rgb("#555555"), 0.8pt, dash: (1.5pt, 1.5pt)))
  ln((262, 752), (311, 752), stroke: st(rgb("#444444"), 0.9pt))
  ln((262, 752), (262, 764), stroke: st(rgb("#444444"), 0.9pt), mark: (end: "stealth", scale: 0.4, fill: rgb("#444444")))
  dot(262, 752, 12, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.6pt))
  txt(287, 736, [$epsilon_1$], size: 6.5pt)
  txt(258, 793, [$hat(theta)_1$], size: 8pt)
  txt(315, 793, [$theta_1$], size: 8pt)

  // Study 2: 中心 487，估计点偏右
  bell-fill(487, 955, 870, 75, rgb("#ebebeb"))
  bell-stroke(487, 955, 870, 75)
  ln((487, 955), (487, 880), stroke: st(rgb("#555555"), 0.8pt, dash: (1.5pt, 1.5pt)))
  ln((491, 950), (551, 950), stroke: st(rgb("#444444"), 0.9pt))
  dot(562, 950, 12, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.6pt))
  txt(520, 935, [$epsilon_2$], size: 6.5pt)
  txt(487, 978, [$theta_2$], size: 8pt)
  txt(568, 978, [$hat(theta)_2$], size: 8pt)

  // Study 3: 中心 430，估计点偏右
  bell-fill(430, 1140, 1045, 80, rgb("#ebebeb"))
  bell-stroke(430, 1140, 1045, 80)
  ln((430, 1140), (430, 1055), stroke: st(rgb("#555555"), 0.8pt, dash: (1.5pt, 1.5pt)))
  ln((435, 1128), (505, 1128), stroke: st(rgb("#444444"), 0.9pt))
  dot(515, 1128, 13, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.6pt))
  txt(470, 1112, [$epsilon_3$], size: 6.5pt)
  txt(430, 1164, [$theta_3$], size: 8pt)
  txt(521, 1164, [$hat(theta)_3$], size: 8pt)

  // Study 4: 中心 292，估计点偏左
  bell-fill(292, 1325, 1235, 98, rgb("#ebebeb"))
  bell-stroke(292, 1325, 1235, 98)
  ln((292, 1325), (292, 1245), stroke: st(rgb("#555555"), 0.8pt, dash: (1.5pt, 1.5pt)))
  ln((250, 1310), (287, 1310), stroke: st(rgb("#444444"), 0.9pt))
  dot(240, 1310, 12, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.6pt))
  txt(268, 1295, [$epsilon_4$], size: 6.5pt)
  txt(292, 1350, [$theta_4$], size: 8pt)
  txt(238, 1350, [$hat(theta)_4$], size: 8pt)

  // ---------------- 右侧子组 B 的 4 项研究 ----------------
  // Study 1: 中心 1035，估计点偏左
  bell-fill(1035, 770, 680, 82, rgb("#ebebeb"))
  bell-stroke(1035, 770, 680, 82)
  ln((1035, 770), (1035, 690), stroke: st(rgb("#555555"), 0.8pt, dash: (1.5pt, 1.5pt)))
  ln((1012, 752), (1031, 752), stroke: st(rgb("#444444"), 0.9pt))
  dot(1005, 752, 11, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.6pt))
  txt(1020, 736, [$epsilon_1$], size: 6.5pt)
  txt(1005, 793, [$hat(theta)_1$], size: 8pt)
  txt(1040, 793, [$theta_1$], size: 8pt)

  // Study 2: 中心 1095，估计点偏左
  bell-fill(1095, 955, 870, 82, rgb("#ebebeb"))
  bell-stroke(1095, 955, 870, 82)
  ln((1095, 955), (1095, 880), stroke: st(rgb("#555555"), 0.8pt, dash: (1.5pt, 1.5pt)))
  ln((1030, 950), (1060, 950), stroke: st(rgb("#444444"), 0.9pt))
  dot(1025, 950, 12, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.6pt))
  txt(1065, 935, [$epsilon_2$], size: 6.5pt)
  txt(1022, 978, [$hat(theta)_2$], size: 8pt)
  txt(1100, 978, [$theta_2$], size: 8pt)

  // Study 3: 中心 1095，估计点偏右
  bell-fill(1095, 1140, 1045, 82, rgb("#ebebeb"))
  bell-stroke(1095, 1140, 1045, 82)
  ln((1095, 1140), (1095, 1055), stroke: st(rgb("#555555"), 0.8pt, dash: (1.5pt, 1.5pt)))
  ln((1100, 1128), (1155, 1128), stroke: st(rgb("#444444"), 0.9pt))
  dot(1165, 1128, 12, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.6pt))
  txt(1132, 1112, [$epsilon_3$], size: 6.5pt)
  txt(1095, 1164, [$theta_3$], size: 8pt)
  txt(1172, 1164, [$hat(theta)_3$], size: 8pt)

  // Study 4: 中心 1240，估计点偏右
  bell-fill(1240, 1325, 1235, 90, rgb("#ebebeb"))
  bell-stroke(1240, 1325, 1235, 90)
  ln((1240, 1325), (1240, 1245), stroke: st(rgb("#555555"), 0.8pt, dash: (1.5pt, 1.5pt)))
  ln((1275, 1310), (1298, 1310), stroke: st(rgb("#444444"), 0.9pt))
  dot(1287, 1310, 12, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.6pt))
  txt(1268, 1295, [$epsilon_4$], size: 6.5pt)
  txt(1238, 1350, [$theta_4$], size: 8pt)
  txt(1295, 1350, [$hat(theta)_4$], size: 8pt)

  // ---------------- 分组说明与底部标题 ----------------
  txt(190, 975, [子组 A 研究], size: 10pt)
  txt(1375, 975, [子组 B 研究], size: 10pt)
  txt(420, 1417, [随机效应模型], size: 11pt, weight: "bold")
  txt(1175, 1417, [随机效应模型], size: 11pt, weight: "bold")
})
