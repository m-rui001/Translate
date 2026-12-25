// =====================================================================
// 图 8.6 —— 不同温度下纳米压痕载荷-压入深度曲线（含 pop-in 与 Hertz 拟合）
// 原图：figures/fig_8_6.png（886×754）
// 四条曲线：0C（浅灰）、3C（中灰）、30C（深灰）、120C（黑）；
// 虚线标出 Pc、Δh 与 Hertzian fit。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 886
#let H = 754
#let wcm = 13.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// 坐标映射：x 159–860（0–180 nm），y 626（0）–29（2000 µN）
#let px(v) = 159 + v / 180 * 701
#let py(v) = 626 - v / 2000 * 597

#let c0 = rgb("#b9b9b9")
#let c3 = rgb("#777777")
#let c30 = rgb("#333333")

// 四条曲线共用的初始加载段（未 pop-in 前重叠）
#let init = (
  (0, 0), (4, 40), (8, 100), (12, 180), (15, 250), (17, 310), (19, 400),
  (21, 500), (23, 610), (25, 720), (27, 830), (29, 960), (31, 1090), (32, 1150),
)
// 120C
#let c120 = (
  (32, 1150), (78, 1140), (82, 1220), (90, 1340), (100, 1480), (110, 1580),
  (120, 1690), (130, 1800), (140, 1890), (150, 1960), (155, 1990), (157, 2000),
)
#let u120 = (
  (157, 2000), (156, 1900), (155, 1700), (154, 1500), (153, 1300), (151, 1100),
  (149, 900), (147, 700), (145, 500), (140, 300), (134, 150), (130, 50), (128, 0),
)
// 30C
#let c30l = ((22, 580), (78, 580), (82, 640), (86, 700), (91, 760), (96, 830), (101, 900), (106, 960), (109, 990), (110, 1000))
#let u30 = ((110, 1000), (116, 900), (115, 700), (114, 500), (111, 300), (108, 100), (103, 20), (100, 0))
// 3C
#let c3l = ((18, 395), (58, 395), (62, 450), (68, 505), (75, 585), (82, 655), (89, 725), (96, 795), (104, 875), (111, 942), (117, 990), (118, 1000))
#let u3 = ((118, 1000), (121, 900), (120, 700), (119, 500), (117, 300), (115, 100), (110, 20), (108, 0))
// 0C
#let c0l = ((16, 300), (44, 300), (47, 340), (53, 400), (60, 470), (68, 540), (76, 610), (84, 690), (92, 760), (101, 840), (110, 910), (120, 990), (125, 1000))
#let u0 = ((125, 1000), (125, 900), (124, 700), (123.5, 500), (123, 300), (121.6, 100), (119, 20), (118, 0))

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 14pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 水平网格线（每 200 µN） ----------------
  for i in range(1, 10) {
    let y = py(i * 200)
    draw.line(P(159, y), P(860, y), stroke: rgb("#777777") + 1.0pt)
  }

  // ---------------- 坐标框与刻度 ----------------
  draw.line(P(159, 29), P(159, 626), stroke: black + 1.6pt)
  draw.line(P(159, 626), P(860, 626), stroke: black + 1.6pt)
  draw.line(P(860, 29), P(860, 626), stroke: black + 1.0pt)
  draw.line(P(159, 29), P(860, 29), stroke: black + 1.0pt)
  for h in (0, 50, 100, 150) {
    draw.line(P(px(h), 626), P(px(h), 626 - 14), stroke: black + 1.2pt)
    txt(px(h), 660, str(h), size: 14pt)
  }
  for i in range(0, 11) {
    let load = i * 200
    draw.line(P(159, py(load)), P(159 + 14, py(load)), stroke: black + 1.2pt)
    txt(146, py(load), str(load), size: 14pt, anchor: "east")
  }

  // ---------------- 轴标题（粗体） ----------------
  txt(38, 327, [载荷，$P$ / µN], size: 15.5pt, weight: "bold", rot: -90deg)
  txt(510, 706, [压入深度，$h$ / nm], size: 15.5pt, weight: "bold")

  // ---------------- Hertzian 拟合虚线（按原图量取：约 28.5 nm@1090、36.5 nm@1430、44.4 nm@1930） ----------------
  let hertz = ((0, 0), (6, 100), (11, 250), (17, 450), (23, 700), (28, 1000), (34, 1350), (39, 1650), (43, 1900), (45, 2000))
  ln(hertz.map(p => (px(p.at(0)), py(p.at(1)))), stroke: (paint: black, thickness: 1.6pt, dash: (array: (5pt, 4pt))))
  txt(px(53), py(1905), [赫兹拟合], size: 16pt)

  // ---------------- 曲线绘制（浅到深叠放） ----------------
  let draw-curve(pts, color, width: 3.0pt) = ln(pts.map(p => (px(p.at(0)), py(p.at(1)))), stroke: color + width)
  // 0C
  draw-curve(init, c0)
  draw-curve(c0l, c0)
  draw-curve(u0, c0)
  // 3C
  draw-curve(c3l, c3)
  draw-curve(u3, c3)
  // 30C
  draw-curve(c30l, c30)
  draw-curve(u30, c30)
  // 120C（最上层，黑色）
  draw-curve(init, black)
  draw-curve(c120, black)
  draw-curve(u120, black)

  // ---------------- 四组 Pc / Δh 标线（虚线 + 双箭头） ----------------
  let dash = (paint: black, thickness: 1.5pt, dash: (array: (5pt, 4pt)))
  let darrow(a, b) = {
    let (x0, y0) = a
    let (x1, y1) = b
    draw.line(P(px(x0), py(y0)), P(px(x1), py(y1)), stroke: dash)
    // 左端箭头
    draw.line(P(px(x0), py(y0)), P(px(x0 + 4.5), py(y0 + 26)), P(px(x0 + 4.5), py(y0 - 26)), close: true, fill: black, stroke: none)
    // 右端箭头
    draw.line(P(px(x1), py(y1)), P(px(x1 - 4.5), py(y1 + 26)), P(px(x1 - 4.5), py(y1 - 26)), close: true, fill: black, stroke: none)
  }
  // 120C：y = 1150
  darrow((35, 1150), (74, 1150))
  txt(px(23), py(1160), [$P_c$], size: 13.5pt, style: "italic")
  txt(px(54), py(1088), [$Delta h$], size: 13.5pt, style: "italic")
  // 30C：y = 580
  darrow((27, 580), (75, 580))
  txt(px(15), py(588), [$P_c$], size: 13.5pt, style: "italic")
  txt(px(49), py(525), [$Delta h$], size: 13.5pt, style: "italic")
  // 3C：y = 400（与原图 400 µN 网格线对齐）
  darrow((23, 400), (55, 400))
  txt(px(12), py(408), [$P_c$], size: 13.5pt, style: "italic")
  txt(px(40), py(350), [$Delta h$], size: 13.5pt, style: "italic")
  // 0C：y = 300
  darrow((21, 300), (41, 300))
  txt(px(10), py(308), [$P_c$], size: 13.5pt, style: "italic")
  txt(px(32), py(252), [$Delta h$], size: 13.5pt, style: "italic")

  // ---------------- 温度标注与灰色引线 ----------------
  let temps = (
    ("120C", (167.5, 1900), (158, 1845), (154, 1705)),
    ("30C", (86, 948), (88, 928), (94, 862)),
    ("3C", (118, 1125), (117, 1103), (112, 1000)),
    ("0C", (133, 1068), (130, 1044), (124, 982)),
  )
  for (label, lp, l0, l1) in temps {
    draw.line(P(px(l0.at(0)), py(l0.at(1))), P(px(l1.at(0)), py(l1.at(1))), stroke: black + 1.0pt)
    txt(px(lp.at(0)), py(lp.at(1)), label, size: 14.5pt)
  }
})
