// =====================================================================
// 图 4.13 —— 不确定数据融合/解释的总体框架
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-13.png（912×1048 px）
// 上部：传感器 s1/s2（受“知识缺乏”影响）、模型 m1–m4 与模型组（灰色双线包络），
//       m3→m4 变换；右上说明“解析冗余：通过变换现有传感器”。
// 下部：数据源 Q1–Q4 依次经过 (i) 合理性、(ii) 冲突检测、(iii) 敏感化/可视化、
//       (iv) 解释（求解/控制：融合 / 排除）；右侧为元数据双向交互。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 912
#set page(width: 14cm, height: 1048 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-blob = rgb("#ededed")
#let c-blob2 = rgb("#8a8a8a")

// 闭合平滑曲线采样（Catmull–Rom 样条，周期边界），返回像素点列
#let smooth-closed(pts, n: 8) = {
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

// 把点列向质心内缩，得到内层双线轮廓
#let inset-pts(pts, cx, cy, k: 0.94) = {
  pts.map(p => (cx + (p.at(0) - cx) * k, cy + (p.at(1) - cy) * k))
}

// 灰色双线包络（外轮廓填充 + 内轮廓线）
#let blob(ctrl, cx, cy) = {
  let outer = smooth-closed(ctrl)
  let inner = inset-pts(outer, cx, cy, k: 0.945)
  draw.line(..outer.map(p => P(p.at(0), p.at(1))), close: true, fill: c-blob, stroke: 0.6pt + c-ink)
  draw.line(..inner.map(p => P(p.at(0), p.at(1))), close: true, stroke: 0.6pt + c-blob2)
}

// 节点圆：白底黑边 + 斜体标签
#let node(x, y, r, label) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(x, y), text(size: 11pt)[#label], anchor: "center")
}

// 粗实线箭头（单/双向）
#let arrow(xa, ya, xb, yb, both: false, lw: 2.2pt, head: 11) = {
  let dx = xb - xa
  let dy = yb - ya
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 主干（两端留出箭头长度）
  let sa = if both { head } else { 0 }
  draw.line(P(xa + ux * sa, ya + uy * sa), P(xb - ux * head, yb - uy * head), stroke: lw + c-ink)
  // 终点箭头
  draw.line(P(xb, yb), P(xb - ux * head - uy * 5.5, yb - uy * head + ux * 5.5), P(xb - ux * head + uy * 5.5, yb - uy * head - ux * 5.5), close: true, fill: c-ink, stroke: none)
  if both {
    draw.line(P(xa, ya), P(xa + ux * head - uy * 5.5, ya + uy * head + ux * 5.5), P(xa + ux * head + uy * 5.5, ya + uy * head - ux * 5.5), close: true, fill: c-ink, stroke: none)
  }
}

// 细线箭头（水平/竖直/斜线）
#let thin-arrow(xa, ya, xb, yb, lw: 1.1pt, head: 8) = {
  let dx = xb - xa
  let dy = yb - ya
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(xa, ya), P(xb - ux * head * 0.8, yb - uy * head * 0.8), stroke: lw + c-ink)
  draw.line(P(xb, yb), P(xb - ux * head - uy * 4, yb - uy * head + ux * 4), P(xb - ux * head + uy * 4, yb - uy * head - ux * 4), close: true, fill: c-ink, stroke: none)
}

// 数据子图里的“I”形误差棒：中心 x，上下 y
#let ibar(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: 1.4pt + c-ink)
  draw.line(P(x - 5, y0), P(x + 5, y0), stroke: 1.4pt + c-ink)
  draw.line(P(x - 5, y1), P(x + 5, y1), stroke: 1.4pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(912, 1048), fill: white, stroke: none)

  // ============================ 左上图例 ============================
  draw.content(P(30, 45), text(size: 10.5pt)[$s$], anchor: "center")
  draw.content(P(58, 45), text(size: 10pt)[传感器], anchor: "west")
  draw.content(P(30, 73), text(size: 10.5pt)[$m$], anchor: "center")
  draw.content(P(58, 73), text(size: 10pt)[模型], anchor: "west")
  draw.content(P(26, 101), text(size: 10pt)[软测量], anchor: "west")
  draw.content(P(30, 129), text(size: 10.5pt)[$Q$], anchor: "center")
  draw.content(P(58, 129), text(size: 10pt)[数据源], anchor: "west")

  // ============================ 顶部说明 ============================
  draw.content(P(410, 44), text(size: 10.5pt)[知识缺乏], anchor: "center")
  draw.content(P(650, 44), text(size: 10.5pt)[解析冗余], anchor: "center")
  draw.content(P(650, 72), text(size: 10pt)[通过变换], anchor: "center")
  draw.content(P(650, 100), text(size: 10pt)[现有传感器], anchor: "center")

  // 知识缺乏 → 两个传感器的 4 条箭头
  for (xb, yb) in ((287, 150), (332, 136), (478, 136), (514, 151)) {
    thin-arrow(410, 62, xb, yb, lw: 1.2pt, head: 9)
  }

  // ============================ 灰色模型包络 ============================
  // 左包络（s1、m1、m2）
  blob(
    (
      (302, 116), (340, 128), (355, 160), (348, 196), (332, 214), (336, 242),
      (356, 270), (360, 302), (338, 334), (300, 344), (260, 344), (224, 336),
      (204, 318), (166, 336), (132, 322), (112, 292), (112, 256), (130, 228),
      (166, 214), (206, 203), (234, 178), (256, 138),
    ),
    235, 240,
  )
  // 右包络（s2、m3、m4）
  blob(
    (
      (505, 116), (542, 128), (560, 158), (552, 196), (536, 216), (540, 240),
      (548, 262), (585, 268), (620, 260), (680, 258), (712, 272), (726, 300),
      (712, 330), (680, 344), (640, 340), (610, 320), (575, 322), (555, 340),
      (525, 344), (490, 330), (468, 304), (468, 272), (480, 240), (492, 214),
      (486, 186), (470, 154), (478, 130),
    ),
    595, 240,
  )

  // ============================ 节点与箭头 ============================
  node(302, 175, 30, $s_1$)
  node(505, 175, 30, $s_2$)
  node(167, 295, 30, $m_1$)
  node(300, 295, 30, $m_2$)
  node(505, 295, 30, $m_3$)
  node(662, 295, 30, $m_4$)

  arrow(279, 194, 188, 277, both: true, lw: 2.4pt, head: 12)
  arrow(300, 205, 300, 263, lw: 2.4pt, head: 12)
  arrow(505, 205, 505, 263, lw: 2.4pt, head: 12)
  arrow(535, 295, 630, 295, lw: 2.4pt, head: 12)

  // ============================ 数据源 Q1..Q4 ============================
  for (i, xx) in ((0, 160), (1, 300), (2, 507), (3, 668)) {
    draw.content(P(xx - 14, 354), text(size: 11pt)[$Q_(#(i + 1))$], anchor: "center")
    thin-arrow(xx, 364, xx, 413, lw: 1.8pt, head: 11)
  }

  // ============================ 左侧“方法”括线 ============================
  draw.line(P(73, 372), P(73, 1038), stroke: 0.9pt + c-ink)
  draw.content(P(48, 700), text(size: 10.5pt, rotate(-90deg, reflow: true)[方法]), anchor: "center")

  // ============================ 四个处理框 ============================
  // ---- (i) 合理性 ----
  draw.rect(P(95, 417), P(770, 519), fill: white, stroke: 1.1pt + c-ink)
  draw.content(P(112, 440), text(size: 10.5pt)[(i)], anchor: "center")
  draw.content(P(380, 468), text(size: 10.5pt)[合理性], anchor: "center")
  // 数据子图
  draw.content(P(630, 460), text(size: 8.5pt, rotate(-90deg, reflow: true)[数据]), anchor: "center")
  for yy in (440, 458, 476) {
    draw.line(P(655, yy), P(738, yy), stroke: (paint: c-ink, thickness: 0.8pt, dash: (6pt, 4pt)))
  }
  ibar(696, 452, 466)
  draw.content(P(744, 440), text(size: 9pt)[$l_u$], anchor: "west")
  draw.content(P(744, 476), text(size: 9pt)[$l_l$], anchor: "west")
  draw.line(P(644, 492), P(738, 492), stroke: 1.0pt + c-ink)
  draw.content(P(690, 507), text(size: 9pt)[$l_l <= Q_i <= l_u$], anchor: "center")

  // ---- (ii) 冲突检测 ----
  draw.rect(P(95, 560), P(770, 663), fill: white, stroke: 1.1pt + c-ink)
  draw.content(P(112, 582), text(size: 10.5pt)[(ii)], anchor: "center")
  draw.content(P(365, 612), text(size: 10.5pt)[冲突检测], anchor: "center")
  draw.content(P(630, 604), text(size: 8.5pt, rotate(-90deg, reflow: true)[数据]), anchor: "center")
  for yy in (586, 600, 616) {
    draw.line(P(650, yy), P(755, yy), stroke: (paint: c-ink, thickness: 0.8pt, dash: (6pt, 4pt)))
  }
  ibar(662, 592, 606)
  ibar(696, 584, 598)
  ibar(730, 610, 622)
  // 闪电符号（冲突）
  draw.line(..((736, 588), (728, 601), (738, 601), (731, 614)).map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)
  draw.line(P(644, 632), P(755, 632), stroke: 1.0pt + c-ink)
  for (lab, xx) in (("Q_1", 660), ("Q_2", 700), ("Q_3", 740)) {
    draw.content(P(xx, 653), text(size: 9pt)[$#lab$], anchor: "center")
  }

  // ---- (iii) 敏感化/可视化 ----
  draw.rect(P(95, 707), P(770, 793), fill: white, stroke: 1.1pt + c-ink)
  draw.content(P(108, 740), text(size: 10.5pt)[(iii)], anchor: "center")
  draw.content(P(395, 752), text(size: 10.5pt)[敏感化/可视化], anchor: "center")
  // 缩略的双包络网络示意（灰色粗线）
  let miniblob(ctrl, x0, x1, y0, y1) = {
    // 归一化到目标小框
    let xs = ctrl.map(p => p.at(0))
    let ys = ctrl.map(p => p.at(1))
    let bx0 = calc.min(..xs)
    let bx1 = calc.max(..xs)
    let by0 = calc.min(..ys)
    let by1 = calc.max(..ys)
    let pts = ctrl.map(p => (x0 + (p.at(0) - bx0) / (bx1 - bx0) * (x1 - x0), y0 + (p.at(1) - by0) / (by1 - by0) * (y1 - y0)))
    let sm = smooth-closed(pts, n: 5)
    draw.line(..sm.map(p => P(p.at(0), p.at(1))), close: true, stroke: 2.6pt + c-blob2)
    let sm2 = inset-pts(sm, (x0 + x1) / 2, (y0 + y1) / 2, k: 0.86)
    draw.line(..sm2.map(p => P(p.at(0), p.at(1))), close: true, stroke: 0.8pt + c-blob2)
  }
  let left-ctrl = (
    (302, 116), (340, 128), (355, 160), (348, 196), (332, 214), (336, 242),
    (356, 270), (360, 302), (338, 334), (300, 344), (260, 344), (224, 336),
    (204, 318), (166, 336), (132, 322), (112, 292), (112, 256), (130, 228),
    (166, 214), (206, 203), (234, 178), (256, 138),
  )
  let right-ctrl = (
    (505, 116), (542, 128), (560, 158), (552, 196), (536, 216), (540, 240),
    (548, 262), (585, 268), (620, 260), (680, 258), (712, 272), (726, 300),
    (712, 330), (680, 344), (640, 340), (610, 320), (575, 322), (555, 340),
    (525, 344), (490, 330), (468, 304), (468, 272), (480, 240), (492, 214),
    (486, 186), (470, 154), (478, 130),
  )
  miniblob(left-ctrl, 648, 694, 728, 784)
  miniblob(right-ctrl, 702, 748, 728, 784)
  // 缩略网络中的小圆节点
  for (x, y) in ((668, 742), (672, 768), (686, 766), (712, 742), (706, 768), (726, 770)) {
    draw.circle(P(x, y), radius: 4.5 * u, fill: white, stroke: 0.8pt + c-ink)
  }
  // 两个包络顶部之间的虚线连接
  draw.line(P(672, 728), P(690, 716), P(706, 728), stroke: (paint: c-ink, thickness: 0.7pt, dash: (4pt, 3pt)))

  // ---- (iv) 解释（求解/控制）----
  draw.rect(P(95, 833), P(770, 1037), fill: white, stroke: 1.1pt + c-ink)
  draw.content(P(110, 878), text(size: 10.5pt)[(iv)], anchor: "center")
  draw.content(P(372, 878), text(size: 10.5pt)[解释（求解/控制）], anchor: "center")

  // 融合子框
  draw.rect(P(270, 905), P(385, 1015), fill: white, stroke: 1.1pt + c-ink)
  draw.content(P(328, 926), text(size: 10.5pt)[融合], anchor: "center")
  for (x, y) in ((295, 966), (360, 966), (328, 997)) {
    draw.circle(P(x, y), radius: 12 * u, fill: white, stroke: 1.0pt + c-ink)
  }
  arrow(322, 988, 300, 976, lw: 2.0pt, head: 9)
  arrow(334, 988, 355, 976, lw: 2.0pt, head: 9)

  // 排除子框
  draw.rect(P(455, 905), P(570, 1015), fill: white, stroke: 1.1pt + c-ink)
  draw.content(P(512, 926), text(size: 10.5pt)[排除], anchor: "center")
  draw.circle(P(490, 963), radius: 12 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.circle(P(512, 999), radius: 12 * u, fill: white, stroke: 1.0pt + c-ink)
  arrow(507, 989, 493, 972, lw: 2.0pt, head: 9)
  draw.circle(P(548, 958), radius: 13 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.line(P(539, 949), P(557, 967), stroke: 1.0pt + c-ink)
  draw.line(P(539, 967), P(557, 949), stroke: 1.0pt + c-ink)

  // ============================ 框间竖直箭头 ============================
  thin-arrow(432, 519, 432, 560, lw: 2.0pt, head: 11)
  thin-arrow(432, 663, 432, 707, lw: 2.0pt, head: 11)
  thin-arrow(432, 793, 432, 833, lw: 2.0pt, head: 11)

  // ============================ 右侧元数据栏 ============================
  draw.rect(P(827, 370), P(895, 1037), fill: white, stroke: 1.1pt + c-ink)
  draw.content(
    P(861, 703),
    text(size: 10.5pt, rotate(-90deg, reflow: true)[元数据（边界条件、不确定性等）]),
    anchor: "center",
  )
  // 左右交替的双向交换箭头
  for (yy, dir) in ((437, 1), (487, -1), (572, 1), (627, -1), (712, 1), (757, -1)) {
    if dir == 1 {
      thin-arrow(772, yy, 825, yy, lw: 1.8pt, head: 11)
    } else {
      thin-arrow(825, yy, 772, yy, lw: 1.8pt, head: 11)
    }
  }
})
