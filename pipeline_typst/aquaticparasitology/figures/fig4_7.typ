// =====================================================================
// 图 4.7  非洲爪蟾（Xenopus laevis）贸易传播蛙壶菌（Bd）路径示意图
// 原图 1670 x 879 px；坐标沿用原图像素（左上原点，y 向下）。
// 左侧：原生分布区（南非灰色地图 + 爪蟾 + 流程方框）；
// 右侧：输入国（繁殖场/终端用户/野外）；中间虚线为边界。
// =====================================================================
#set page(width: 20cm, height: 10.527cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 879
#let u = 20cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, anchor: "center", bold: false, fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, style: style, fill: fill, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.2pt + rgb("#333333"), n: 6) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.2pt + rgb("#333333")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 带阴影的青色圆角方框
#let tealbox(x0, y0, x1, y1, body) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), radius: 5pt, fill: rgb("#5e5e5e"), stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), radius: 5pt, fill: rgb("#6ebcbc"), stroke: 2pt + rgb("#2e2e2e"))
  draw.content(((x0 + x1) / 2 * u, -(y0 + y1) / 2 * u), text(size: 10.5pt, weight: "bold", fill: rgb("#1e1e1e"), align(center, body)), anchor: "center")
}
// 黑色箭头（直线 + 实心三角头）
#let arrow(x1, y1, x2, y2, sw: 4.2pt, head: 15) = {
  let a = calc.atan2(y2 - y1, x2 - x1) / 1rad
  let bx = x2 - calc.cos(a * 1deg) * head
  let by = y2 - calc.sin(a * 1deg) * head
  draw.line(P(x1, y1), P(bx, by), stroke: sw + black)
  draw.line(P(x2, y2), P(bx - calc.sin(a * 1deg) * head * 0.55, by + calc.cos(a * 1deg) * head * 0.55), P(bx + calc.sin(a * 1deg) * head * 0.55, by - calc.cos(a * 1deg) * head * 0.55), close: true, fill: black, stroke: none)
}
// 编号圆圈
#let num(n, x, y, r: 26) = {
  circ(x, y, r, fill: white, stroke: rgb("#1e1e1e"), sw: 3.4pt)
  T(x, y, [#n], size: 11pt, bold: true)
}
// 蓝绿色弧形箭头
#let tealarrow(pts, sw: 9pt) = {
  let sm = smooth(pts, closed: false, n: 14)
  let a = sm.at(sm.len() - 1)
  let b = sm.at(sm.len() - 4)
  let ang = calc.atan2(a.at(1) - b.at(1), a.at(0) - b.at(0)) / 1rad
  let head = 26
  let bx = a.at(0) - calc.cos(ang * 1deg) * head
  let by = a.at(1) - calc.sin(ang * 1deg) * head
  draw.line(..sm.slice(0, sm.len() - 2).map(p => P(p.at(0), p.at(1))), stroke: sw + rgb("#6ab4ae"))
  draw.line(P(a.at(0), a.at(1)), P(bx - calc.sin(ang * 1deg) * head * 0.55, by + calc.cos(ang * 1deg) * head * 0.55), P(bx + calc.sin(ang * 1deg) * head * 0.55, by - calc.cos(ang * 1deg) * head * 0.55), close: true, fill: rgb("#6ab4ae"), stroke: none)
}

#context canvas({
  draw.rect((0pt, 0pt), (20cm, -10.527cm), fill: white, stroke: none)

  // ===================== 1. 南非地图（原生分布区） =====================
  // 阴影
  let sa = (
    (210, 222), (270, 250), (330, 278), (362, 262), (396, 292), (426, 278), (462, 308), (502, 300), (542, 308),
    (592, 292), (642, 278), (682, 238), (702, 188), (722, 138), (762, 102), (802, 78), (842, 56), (882, 68),
    (918, 92), (948, 102), (964, 148), (972, 188), (990, 228), (1006, 278), (1014, 338), (1046, 318), (1088, 322),
    (1104, 348), (1108, 388), (1094, 438), (1066, 478), (1056, 498), (1068, 522), (1046, 562), (1016, 602),
    (982, 632), (942, 662), (898, 696), (858, 722), (818, 742), (774, 762), (734, 778), (694, 788), (654, 792),
    (614, 798), (574, 810), (534, 818), (504, 812), (474, 798), (434, 788), (404, 768), (374, 762), (344, 772),
    (318, 788), (294, 798), (268, 808), (242, 800), (222, 820), (196, 808), (170, 782), (154, 746), (150, 706),
    (164, 672), (190, 652), (206, 622), (202, 578), (180, 548), (160, 512), (130, 498), (92, 488), (72, 468),
    (62, 442), (88, 418), (122, 428), (152, 440), (180, 444), (204, 436), (226, 416), (236, 380), (240, 344),
    (222, 300), (210, 260),
  )
  // 地图阴影（灰，右下偏移）
  blob(sa.map(p => (p.at(0) + 16, p.at(1) + 12)), fill: rgb("#c8c8c8"), stroke: none, n: 4)
  blob(sa, fill: rgb("#b0b0b0"), stroke: 2pt + rgb("#8a8a8a"), n: 4)
  // 地图内部斑驳（浅灰斑块）
  for k in range(26) {
    let px0 = 240 + calc.rem(k * 137, 760)
    let py0 = 200 + calc.rem(k * 211, 520)
    blob(((px0, py0), (px0 + 60, py0 - 16), (px0 + 130, py0 + 8), (px0 + 110, py0 + 40), (px0 + 30, py0 + 34)), fill: rgb("#a4a4a4").transparentize(55%), stroke: none, n: 3)
  }
  // 莱索托（白色空洞）
  blob(((622, 470), (662, 452), (706, 456), (738, 478), (744, 510), (722, 540), (684, 552), (644, 544), (614, 514)), fill: white, stroke: 1.8pt + rgb("#8a8a8a"))

  // ===================== 2. 爪蟾（Xenopus laevis）照片式示意 =====================
  // 后肢（左，折叠，带爪）
  blob(((152, 610), (170, 588), (206, 590), (226, 610), (210, 630), (184, 626), (168, 620)), fill: rgb("#5e5a3e"), stroke: 1.6pt + rgb("#2e2c1e"))
  curve(((154, 610), (146, 596), (152, 582)), stroke: 3.6pt + rgb("#2e2c1e"))
  // 躯干+头（扁平，头朝右，眼在上）
  blob(((176, 600), (210, 580), (250, 574), (286, 582), (308, 596), (316, 616), (304, 634), (272, 644), (236, 648), (204, 640), (182, 624)), fill: rgb("#6e6a48"), stroke: 1.8pt + rgb("#2e2c1e"))
  // 背部深色斑
  for p in ((212, 598, 11, 7, -20deg), (242, 592, 12, 7, -10deg), (270, 596, 10, 7, 10deg), (224, 622, 12, 7, 10deg), (256, 624, 12, 7, 6deg), (286, 614, 9, 6, 20deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#4a4630"), stroke: none, angle: p.at(4))
  }
  // 眼
  circ(284, 592, 8, fill: rgb("#c8b860"), stroke: rgb("#1e1e14"), sw: 1.6pt)
  circ(284, 592, 4, fill: rgb("#1e1e14"))
  // 前肢（右，细，带趾）
  curve(((292, 636), (310, 660), (318, 684)), stroke: 4pt + rgb("#4a4630"))
  curve(((318, 684), (330, 694), (340, 696)), stroke: 3pt + rgb("#4a4630"))
  curve(((318, 684), (322, 702), (326, 712)), stroke: 3pt + rgb("#4a4630"))
  // 后肢（第二支，向下）
  curve(((224, 644), (222, 676), (204, 702), (184, 712)), stroke: 7pt + rgb("#5e5a3e"))
  curve(((184, 712), (172, 722), (162, 726)), stroke: 3pt + rgb("#2e2c1e"))
  curve(((184, 712), (184, 730), (180, 740)), stroke: 3pt + rgb("#2e2c1e"))
  curve(((184, 712), (198, 726), (204, 736)), stroke: 3pt + rgb("#2e2c1e"))

  // ===================== 3. 左侧流程方框 =====================
  tealbox(392, 368, 520, 474, [Bd 感染#linebreak()来源])
  tealbox(618, 348, 762, 432, [供应商])
  tealbox(870, 348, 1022, 432, [终端用户])
  tealbox(486, 510, 626, 594, [邻近#linebreak()场地])

  // 黑色箭头：source → supplier（编号 2）
  arrow(506, 390, 612, 390)
  num(2, 544, 350)
  // supplier → end user（编号 3）
  arrow(764, 390, 866, 390)
  // supplier → adjacent site（折线向下再向左）
  draw.line(P(690, 434), P(690, 552), stroke: 4.2pt + black)
  arrow(688, 552, 630, 552)
  num(3, 806, 440)
  // 蓝绿色箭头：source → 爪蟾、爪蟾 → adjacent、adjacent → source
  tealarrow(((322, 500), (300, 470), (250, 452), (206, 472)))
  tealarrow(((258, 690), (330, 690), (400, 668), (470, 652)))
  tealarrow(((566, 506), (540, 486), (522, 474), (508, 470)))
  num(1, 372, 542)

  // ===================== 4. 边界 =====================
  T(1125, 16, [边界], size: 11pt, bold: true)
  for k in range(19) {
    draw.line(P(1125, 34 + k * 44), P(1125, 34 + k * 44 + 24), stroke: 4pt + rgb("#1e1e1e"))
  }
  // 标题
  T(142, 42, [_Xenopus laevis_ 原生分布区], size: 14pt, bold: true, anchor: "west")
  T(1198, 42, [输入国], size: 14pt, bold: true, anchor: "west")

  // ===================== 5. 输入国流程 =====================
  tealbox(1164, 348, 1316, 432, [终端用户])
  tealbox(1150, 555, 1326, 645, [繁殖#linebreak()场])
  tealbox(1414, 452, 1614, 550, [野外#linebreak()场地])
  // 跨边界折线：supplier → 输入国分叉
  draw.line(P(708, 434), P(708, 500), P(1138, 500), stroke: 4.2pt + black)
  draw.line(P(1138, 374), P(1138, 596), stroke: 4.2pt + black)
  arrow(1138, 388, 1158, 388)
  arrow(1138, 600, 1158, 600)
  // breeding facility → end user（向上，编号 4）
  arrow(1240, 556, 1240, 436)
  num(4, 1164, 522)
  // end user + breeding facility → feral site（编号 5）
  draw.line(P(1318, 388), P(1372, 388), P(1372, 600), P(1318, 600), stroke: 4.2pt + black)
  draw.line(P(1372, 500), P(1422, 500), stroke: 4.2pt + black)
  draw.line(P(1424, 500), P(1396, 484), P(1396, 516), close: true, fill: black, stroke: none)
  num(5, 1392, 438)
})
