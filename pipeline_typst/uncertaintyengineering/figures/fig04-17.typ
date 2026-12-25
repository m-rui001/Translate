// =====================================================================
// 图 4.17 —— 机器人结构上的传感器/模型布置与模型组 B1、B11、B15 划分
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-17.png（989×1054 px）
// 背景照片（机器人桁架）以灰阶矢量示意近似；灰色圆为各类传感器
//   （ε^U 上桁架应变片、ε^L 下桁架应变片、F_S 应变式力传感器、
//    F_P 压电力传感器、D_1 电感性位移传感器），深灰圆 m 为模型节点；
// 粗黑线给出传感器—模型间的连接/约束关系，右上细实线与虚线勾出模型组边界。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 989
#set page(width: 14cm, height: 1054 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-node = rgb("#c9c9c9")   // 传感器圆填充（浅灰）
#let c-model = rgb("#858585")  // 模型圆填充（深灰）
#let c-photo = rgb("#cfcfcf")  // 背景照片浅灰
#let c-photo2 = rgb("#dedede")

// 传感器/模型圆圈
#let circle-node(x, y, r, label, dark: false, fs: 8.5pt) = {
  draw.circle(P(x, y), radius: r * u, fill: (if dark { c-model } else { c-node }), stroke: none)
  draw.content(P(x, y), text(size: fs)[#label], anchor: "center")
}

// 粗黑连接线
#let link(xa, ya, xb, yb, lw: 1.8pt) = {
  draw.line(P(xa, ya), P(xb, yb), stroke: lw + c-ink)
}

// 平滑闭合曲线采样（Catmull–Rom）
#let smooth-closed(pts, n: 6) = {
  let res = ()
  let m = pts.len()
  for i in range(m) {
    let p0 = pts.at(calc.rem(i - 1 + m, m))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, m))
    let p3 = pts.at(calc.rem(i + 2, m))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      res.push((x, y))
    }
  }
  res
}

#canvas({
  draw.rect(P(0, 0), P(989, 1054), fill: white, stroke: none)

  // ===================== 背景照片（机器人桁架，示意） =====================
  // 中央立柱与顶部安装座
  draw.rect(P(603, 330), P(660, 368), fill: c-photo2, stroke: 1.0pt + c-photo)
  draw.rect(P(616, 368), P(648, 900), fill: c-photo2, stroke: 0.8pt + c-photo)
  // 上部环形轮毂
  draw.circle(P(635, 425), radius: 52 * u, fill: c-photo, stroke: 1.4pt + rgb("#b6b6b6"))
  draw.circle(P(635, 425), radius: 35 * u, fill: c-photo2, stroke: 1.0pt + c-photo)
  // 上部框架撑杆
  let strut(a, b, w: 4.5pt, c: c-photo) = { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: w + c) }
  let upper-joints = ((450, 400), (330, 472), (760, 428), (852, 492))
  for j in upper-joints {
    strut((635, 425), j)
  }
  // 外围竖杆与斜杆
  let joints-mid = ((452, 602), (332, 600), (758, 600), (850, 600))
  for (i, j) in upper-joints.enumerate() {
    strut(j, joints-mid.at(i), w: 4.0pt)
  }
  strut((452, 602), (758, 602), w: 4.0pt)
  strut((332, 600), (452, 602), w: 3.0pt)
  strut((758, 602), (850, 600), w: 3.0pt)
  strut((332, 680), (758, 680), w: 3.0pt)
  strut((332, 600), (332, 700), w: 3.5pt)
  strut((850, 600), (850, 700), w: 3.5pt)
  strut((452, 602), (452, 720), w: 3.0pt)
  strut((758, 602), (758, 720), w: 3.0pt)
  // 顶部两道横向细杆
  strut((470, 455), (800, 455), w: 3.0pt, c: c-photo2)
  strut((400, 485), (840, 510), w: 3.0pt, c: c-photo2)
  // 下部 V 形桁架汇向底部关节
  strut((332, 700), (632, 835), w: 4.0pt)
  strut((850, 700), (632, 835), w: 4.0pt)
  strut((452, 720), (632, 835), w: 3.0pt)
  strut((758, 720), (632, 835), w: 3.0pt)
  strut((332, 700), (480, 760), w: 2.5pt, c: c-photo2)
  strut((850, 700), (790, 760), w: 2.5pt, c: c-photo2)
  // 关节小圆盘
  for j in upper-joints {
    draw.circle(P(j.at(0), j.at(1)), radius: 16 * u, fill: c-photo2, stroke: 1.2pt + c-photo)
  }
  for j in ((332, 700), (850, 700), (632, 825)) {
    draw.circle(P(j.at(0), j.at(1)), radius: 18 * u, fill: c-photo, stroke: 1.2pt + rgb("#b6b6b6"))
  }
  // 底部执行器/圆筒
  draw.rect(P(600, 880), P(665, 940), fill: c-photo2, stroke: 1.0pt + c-photo)
  draw.circle(P(632, 900), radius: 42 * u, fill: c-photo, stroke: 1.0pt + rgb("#b6b6b6"))
  draw.rect(P(602, 900), P(662, 940), fill: c-photo2, stroke: none)
  draw.rect(P(610, 940), P(655, 990), fill: c-photo2, stroke: 0.8pt + c-photo)

  // ===================== 粗黑连接线 =====================
  // 顶部与左侧框架
  link(269, 142, 522, 110)
  link(269, 142, 434, 166)
  link(434, 166, 578, 174)
  link(522, 110, 688, 84)
  link(688, 84, 770, 71)
  link(770, 71, 835, 71)
  link(770, 71, 826, 131)
  link(826, 131, 884, 197)
  link(884, 197, 942, 196)
  link(912, 132, 884, 197)
  link(578, 174, 884, 197)
  // 左侧斜向路径
  link(269, 142, 345, 278)
  link(345, 278, 451, 406)
  link(578, 174, 512, 338)
  link(512, 338, 451, 406)
  // 右上向下路径
  link(770, 71, 730, 228)
  link(730, 228, 695, 355)
  link(884, 197, 855, 305)
  link(855, 305, 761, 428)
  // 下部 V 形与底部
  link(632, 875, 540, 735)
  link(632, 875, 720, 712)
  link(690, 668, 628, 772)
  link(632, 875, 632, 1000)
  // 中央竖直线与 D12–D11 横线
  link(637, 382, 637, 742, lw: 1.4pt)
  link(458, 535, 818, 528, lw: 1.5pt)

  // ===================== 模型组边界（B1 实线 / B15 虚线） =====================
  let b1 = (
    (575, 62), (640, 45), (730, 35), (815, 42), (858, 72), (888, 115),
    (905, 160), (890, 200), (845, 228), (805, 285), (740, 302), (675, 300),
    (625, 268), (606, 210), (568, 150), (556, 95),
  )
  let b15 = (
    (598, 70), (650, 48), (742, 38), (830, 50), (880, 88), (918, 128),
    (926, 166), (898, 196), (845, 214), (795, 232), (760, 272), (742, 306),
    (708, 312), (662, 292), (628, 242), (612, 190), (580, 140), (574, 96),
  )
  draw.line(..smooth-closed(b1).map(p => P(p.at(0), p.at(1))), close: true, stroke: 0.8pt + c-ink)
  draw.line(
    ..smooth-closed(b15).map(p => P(p.at(0), p.at(1))), close: true,
    stroke: (paint: c-ink, thickness: 0.8pt, dash: (3pt, 2.5pt)),
  )

  // ===================== 节点圆圈 =====================
  // 先画被 F_S4 遮挡的深灰节点
  circle-node(683, 363, 20, [], dark: true)
  circle-node(268, 84, 29, $F_("P3")$)
  circle-node(269, 142, 21, $m$, dark: true)
  circle-node(434, 166, 29, $epsilon^U_13$)
  circle-node(522, 110, 21, $m$, dark: true)
  circle-node(345, 278, 29, $epsilon^U_4$)
  circle-node(512, 338, 29, $epsilon^U_19$)
  circle-node(451, 406, 21, $m$, dark: true)
  circle-node(622, 350, 32, $F_("S4")$)
  circle-node(688, 84, 29, $epsilon^U_15$)
  circle-node(770, 71, 21, $m$, dark: true)
  circle-node(835, 71, 29, $F_("P1")$)
  circle-node(912, 132, 29, $epsilon^U_11$)
  circle-node(826, 131, 21, $m$, dark: true)
  circle-node(884, 197, 21, $m$, dark: true)
  circle-node(942, 196, 29, $F_("P2")$)
  circle-node(730, 228, 29, $epsilon^U_1$)
  circle-node(855, 305, 29, $epsilon^U_7$)
  circle-node(761, 428, 21, $m$, dark: true)
  circle-node(428, 535, 29, $D_12$)
  circle-node(850, 527, 29, $D_11$)
  circle-node(540, 735, 29, $epsilon^L_3$)
  circle-node(690, 668, 28, $epsilon^L_1$)
  circle-node(720, 712, 28, $epsilon^L_2$)
  circle-node(628, 770, 31, $F_("S5")$)
  circle-node(632, 875, 21, $m$, dark: true)
  circle-node(632, 1000, 29, $F_("S6")$)

  // ===================== 顶部标注与引线 =====================
  draw.content(P(640, 34), text(size: 11.5pt, style: "italic")[B15], anchor: "center")
  draw.line(P(662, 44), P(690, 62), stroke: 0.9pt + c-ink)
  draw.content(P(560, 68), text(size: 11.5pt, style: "italic")[B1], anchor: "center")
  draw.line(P(585, 78), P(640, 120), stroke: 0.9pt + c-ink)
  draw.content(P(925, 20), text(size: 11.5pt, style: "italic")[FE1], anchor: "center")
  draw.line(P(900, 28), P(860, 44), stroke: 0.9pt + c-ink)
  draw.content(P(925, 48), text(size: 11.5pt, style: "italic")[B11], anchor: "center")
  draw.line(P(905, 58), P(890, 100), stroke: 0.9pt + c-ink)

  // ===================== 左侧图例 =====================
  let legend(cy, label, l1, l2: none) = {
    draw.circle(P(39, cy), radius: 28 * u, fill: (if label == $m$ { c-model } else { c-node }), stroke: none)
    draw.content(P(39, cy), text(size: 10pt)[#label], anchor: "center")
    draw.content(P(74, cy - 10), text(size: 10pt)[#l1], anchor: "west")
    if l2 != none {
      draw.content(P(74, cy + 17), text(size: 10pt)[#l2], anchor: "west")
    }
  }
  legend(394, $epsilon^U_j$, "梁应变片：", l2: "上桁架")
  legend(479, $epsilon^L_j$, "梁应变片：", l2: "下桁架")
  legend(564, $F_(S j)$, "应变式力", l2: "传感器")
  legend(646, $F_(P j)$, "压电力", l2: "传感器（支承点）")
  legend(730, $D_(1 j)$, "电感性位移", l2: "传感器")
  legend(804, $m$, "模型")
})
