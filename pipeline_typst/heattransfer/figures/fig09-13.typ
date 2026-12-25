// =====================================================================
// 图 9.13 —— 不同加热器几何下临界热流密度的实验关联（a–e）
// 原图：figures/fig09-13.png（1706×2138）
// 说明：五个子图分别为水平圆柱、球、竖直取向水平条带、单面绝热水平条带、
//       综合预测曲线；保留原图坐标、图例与数据点分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1706
#let H = 2138
#let wcm = 11.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 11.52cm, height: 14.59cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.8pt, lang: "zh", region: "cn")

// 双对数子图坐标框
#let logx(x0, x1, a, b, v) = x0 + (calc.log(v, base: 10) - calc.log(a, base: 10)) / (calc.log(b, base: 10) - calc.log(a, base: 10)) * (x1 - x0)
#let logy(y0, y1, a, b, v) = y1 - (calc.log(v, base: 10) - calc.log(a, base: 10)) / (calc.log(b, base: 10) - calc.log(a, base: 10)) * (y1 - y0)

#let frame(x0, y0, x1, y1) = { rect(x0, y0, x1, y1, stroke: st(ink, 1.0pt)) }

// 通用小刻度（对数坐标）
#let ticks(x0, y0, x1, y1, xa, xb, ya, yb) = {
  for v in (0.1, 0.2, 0.3, 0.5, 1, 2, 3, 5, 10, 20, 50, 100) {
    if v > xa and v < xb {
      let x = logx(x0, x1, xa, xb, v)
      pl(((x, y1), (x, y1 - 7)), stroke: st(ink, 0.6pt))
    }
    if v > ya and v < yb {
      let y = logy(y0, y1, ya, yb, v)
      pl(((x0, y), (x0 + 7, y)), stroke: st(ink, 0.6pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 水平圆柱 =================
  frame(125, 65, 685, 460)
  ticks(125, 65, 685, 460, 0.1, 20, 0.5, 3)
  txt(110, 80, [2.0], size: 4.6pt, anchor: "east")
  txt(110, 180, [1.5], size: 4.6pt, anchor: "east")
  txt(110, 290, [1.0], size: 4.6pt, anchor: "east")
  txt(110, 390, [0.5], size: 4.6pt, anchor: "east")
  for v in (0.1, 0.5, 1, 5, 10, 20) {
    txt(logx(125, 685, 0.1, 20, v), 478, if v == 0.1 { [0.1] } else { str(v) }, size: 4.6pt)
  }
  txt(400, 505, [$R' = R sqrt(g (rho_f - rho_g) \/ sigma)$], size: 6pt)
  txt(70, 260, rotate(-90deg, reflow: true)[$q_"max" \/ q_"max,z"$], size: 5.6pt)
  // 理论曲线与数据带
  let c1 = ()
  for i in range(0, 40) {
    let v = 0.12 * calc.pow(10, i * 0.045)
    let q = 1.35 * calc.pow(v / 0.15, -0.25)
    c1.push((logx(125, 685, 0.1, 20, v), logy(65, 460, 0.5, 3, q)))
  }
  curve(c1, stroke: st(ink, 1.0pt))
  // 900 组数据的散布带（上下包络 + 斜线）
  let up = ()
  let dn = ()
  for i in range(0, 32) {
    let v = 0.13 * calc.pow(10, i * 0.05)
    let q0 = 1.35 * calc.pow(v / 0.15, -0.25)
    up.push((logx(125, 685, 0.1, 20, v), logy(65, 460, 0.5, 3, q0 * 1.35)))
    dn.push((logx(125, 685, 0.1, 20, v), logy(65, 460, 0.5, 3, q0 * 0.72)))
  }
  curve(up, stroke: st(ink, 0.7pt))
  curve(dn, stroke: st(ink, 0.7pt))
  for i in range(0, 18) {
    let xx = 195 + i * 6
    let ytop = 165 + i * 6.0
    let ybot = 235 + i * 6.5
    if xx < 470 { pl(((xx, ytop), (xx + 22, ybot)), stroke: st(ink, 0.45pt)) }
  }
  txt(230, 30, [预测范围], size: 5.4pt)
  txt(290, 220, [900 个数据], size: 5pt, anchor: "west")
  txt(290, 250, [报道范围], size: 5pt, anchor: "west")
  txt(290, 280, [in [9.20]], size: 5pt, anchor: "west")
  txt(150, 400, [式 (9.18)], size: 5pt, anchor: "west")
  arr((250, 380), (260, 330), t: 0.7pt, scale: 0.45)
  txt(360, 520, [水平圆柱], size: 6.4pt)

  // ================= (b) 球 =================
  frame(830, 65, 1620, 420)
  ticks(830, 65, 1620, 420, 0.1, 50, 0.3, 5)
  for (v, lab) in ((0.1, [0.1]), (0.5, [0.5]), (1.0, [1.0]), (5, [5]), (10, [10]), (20, [20]), (50, [50])) {
    txt(logx(830, 1620, 0.1, 50, v), 438, lab, size: 4.6pt)
  }
  for (v, lab) in ((0.3, [0.3]), (0.5, [0.5]), (1.0, [1.0]), (3.0, [3.0]), (5.0, [5.0])) {
    txt(815, logy(65, 420, 0.3, 5, v), lab, size: 4.6pt, anchor: "east")
  }
  txt(830, 500, [$R' = R sqrt(g (rho_f - rho_g) \/ sigma)$], size: 6pt)
  txt(740, 230, rotate(-90deg, reflow: true)[$q_"max" \/ q_"max,z"$], size: 5.6pt)
  txt(1010, 95, [球体], size: 6.4pt)
  // 关联曲线
  let c2 = ()
  for i in range(0, 45) {
    let v = 0.13 * calc.pow(10, i * 0.045)
    let q = 1.734 / calc.sqrt(v)
    c2.push((logx(830, 1620, 0.1, 50, v), logy(65, 420, 0.3, 5, q)))
  }
  curve(c2, stroke: st(ink, 1.0pt))
  pl(((logx(830, 1620, 0.1, 50, 7), logy(65, 420, 0.3, 5, 0.84)),
    (logx(830, 1620, 0.1, 50, 45), logy(65, 420, 0.3, 5, 0.84))), stroke: st(ink, 0.9pt))
  arr((990, 245), (1010, 225), t: 0.7pt, scale: 0.45)
  txt(930, 235, [$1.734 / sqrt(R')$], size: 5.4pt)
  txt(1500, 300, [0.84], size: 5pt)
  // 图例
  txt(1190, 95, [氮气], size: 5pt)
  rect(1160, 90, 1178, 108, fill: white, stroke: st(ink, 0.8pt))
  txt(1190, 135, [水], size: 5pt)
  draw.circle(P(1169, 131), radius: 7 * u, fill: white, stroke: st(ink, 0.8pt))
  txt(1190, 175, [Freon-113], size: 5pt)
  pl(((1160, 180), (1169, 168), (1178, 180)), stroke: st(ink, 0.8pt), close: true)
  // 数据点
  for (v, q) in ((0.12, 3.6), (0.18, 2.1), (0.28, 1.5), (0.45, 1.3), (0.65, 1.25), (0.8, 1.15),
    (0.95, 1.0), (1.3, 0.95), (1.6, 0.92), (2.2, 0.88), (3.2, 0.95), (4.5, 0.9), (6, 0.86),
    (9, 0.88), (14, 0.86), (22, 0.88), (38, 0.85)) {
    let xx = logx(830, 1620, 0.1, 50, v)
    let yy = logy(65, 420, 0.3, 5, q)
    if calc.rem(calc.round(v * 100), 3) == 0 {
      rect(xx - 6, yy - 6, xx + 6, yy + 6, fill: white, stroke: st(ink, 0.8pt))
    } else if calc.rem(calc.round(v * 100), 2) == 0 {
      draw.circle(P(xx, yy), radius: 7 * u, fill: white, stroke: st(ink, 0.8pt))
    } else {
      pl(((xx, yy - 7), (xx - 6, yy + 5), (xx + 6, yy + 5)), stroke: st(ink, 0.8pt), close: true)
    }
  }

  // ================= (c) 竖直取向水平条带 =================
  frame(140, 640, 690, 1085)
  ticks(140, 640, 690, 1085, 0.4, 20, 0.1, 3)
  for (v, lab) in ((0.4, [0.4]), (1, [1]), (2, [2]), (4, [4]), (10, [10]), (20, [20])) {
    txt(logx(140, 690, 0.4, 20, v), 1105, lab, size: 4.6pt)
  }
  for (v, lab) in ((0.1, [0.1]), (0.2, [0.2]), (1.0, [1]), (3.0, [3])) {
    txt(125, logy(640, 1085, 0.1, 3, v), lab, size: 4.6pt, anchor: "east")
  }
  txt(85, 860, rotate(-90deg, reflow: true)[$q_"max" \/ q_"max,z"$], size: 5.6pt)
  txt(180, 1120, [$H' = H sqrt(g (rho_f - rho_g) \/ sigma)$], size: 6pt)
  // 曲线
  let c3 = ()
  for i in range(0, 40) {
    let v = 0.45 * calc.pow(10, i * 0.04)
    let q = 1.18 / calc.sqrt(v)
    c3.push((logx(140, 690, 0.4, 20, v), logy(640, 1085, 0.1, 3, q)))
  }
  curve(c3, stroke: st(ink, 1.0pt))
  txt(320, 760, [$1.18 / sqrt(H')$], size: 5.4pt)
  txt(630, 860, [0.9], size: 5pt)
  pl(((130, 880), (650, 880)), stroke: st(ink, 0.7pt))
  // 图例
  txt(180, 940, [数据], size: 5pt, anchor: "west")
  txt(210, 975, [丙酮], size: 5pt)
  pl(((180, 985), (189, 973), (198, 985)), stroke: st(ink, 0.8pt), close: true)
  txt(210, 1010, [苯], size: 5pt)
  pl(((180, 995), (198, 1015), (180, 1020)), stroke: st(ink, 0.8pt), close: true)
  txt(210, 1045, [甲醇], size: 5pt)
  draw.circle(P(189, 1041), radius: 7 * u, fill: white, stroke: st(ink, 0.8pt))
  txt(210, 1080, [异丙醇], size: 5pt)
  pl(((180, 1070), (198, 1076), (190, 1090)), stroke: st(ink, 0.8pt), close: true)
  txt(210, 1115, [12 组环己烷数据，], size: 4.6pt)
  txt(210, 1145, [覆盖一定压力范围], size: 4.6pt)
  // 数据点
  for (v, q) in ((0.6, 1.7), (0.8, 1.5), (1.0, 1.4), (1.1, 1.45), (1.4, 1.2), (1.7, 1.1),
    (2.2, 1.05), (2.8, 1.1), (3.4, 0.95), (4.2, 1.0), (5.2, 1.05), (6.5, 0.95), (8.5, 1.05),
    (11, 1.0), (14, 1.02), (18, 0.98)) {
    let xx = logx(140, 690, 0.4, 20, v)
    let yy = logy(640, 1085, 0.1, 3, q)
    draw.circle(P(xx, yy), radius: 6 * u, fill: white, stroke: st(ink, 0.8pt))
  }
  txt(390, 1200, [竖直取向水平带], size: 6pt)
  txt(390, 1230, [], size: 6pt)

  // ================= (d) 单面绝热水平条带 =================
  frame(870, 620, 1620, 1070)
  ticks(870, 620, 1620, 1070, 0.6, 30, 0.6, 5)
  for (v, lab) in ((0.6, [0.6]), (1, [1]), (2, [2]), (4, [4]), (10, [10]), (20, [20]), (30, [30])) {
    txt(logx(870, 1620, 0.6, 30, v), 1090, lab, size: 4.6pt)
  }
  for (v, lab) in ((0.6, [0.6]), (1.0, [1]), (3.0, [3]), (5.0, [5])) {
    txt(855, logy(620, 1070, 0.6, 5, v), lab, size: 4.6pt, anchor: "east")
  }
  txt(820, 845, rotate(-90deg, reflow: true)[$q_"max" \/ q_"max,z"$], size: 5.6pt)
  txt(1230, 1135, [$H' = H sqrt(g (rho_f - rho_g) \/ sigma)$], size: 6pt)
  // 曲线
  let c4 = ()
  for i in range(0, 40) {
    let v = 0.65 * calc.pow(10, i * 0.04)
    let q = 1.4 / calc.pow(v, 0.25)
    c4.push((logx(870, 1620, 0.6, 30, v), logy(620, 1070, 0.6, 5, q)))
  }
  curve(c4, stroke: st(ink, 1.0pt))
  txt(1080, 740, [$1.4 \/ root(4, H')$], size: 5.4pt)
  arr((1120, 760), (1160, 790), t: 0.7pt, scale: 0.45)
  txt(1600, 870, [0.9], size: 5pt)
  // 图例
  rect(1020, 660, 1038, 678, fill: white, stroke: st(ink, 0.8pt))
  txt(1046, 669, [甲醇], size: 5pt, anchor: "west")
  pl(((1020, 705), (1029, 690), (1038, 705)), stroke: st(ink, 0.8pt), close: true)
  txt(1046, 698, [丙酮], size: 5pt, anchor: "west")
  pl(((1020, 730), (1029, 720), (1038, 730), (1029, 742)), fill: ink, stroke: st(ink, 0.8pt), close: true)
  txt(1046, 728, [高重力下的水], size: 5pt, anchor: "west")
  // 数据点
  for (v, q) in ((0.7, 1.7), (1.1, 1.4), (1.4, 1.25), (1.8, 1.1), (2.5, 1.05), (3.2, 1.0),
    (4.0, 1.02), (5.2, 1.0), (6.5, 0.98), (8.5, 1.0), (11, 1.0), (15, 0.98), (22, 0.97)) {
    let xx = logx(870, 1620, 0.6, 30, v)
    let yy = logy(620, 1070, 0.6, 5, q)
    draw.circle(P(xx, yy), radius: 6 * u, fill: white, stroke: st(ink, 0.8pt))
  }
  txt(1240, 1200, [水平带，一侧], size: 6pt)
  txt(1240, 1230, [绝热], size: 6pt)

  // ================= (e) 综合预测 =================
  frame(840, 1340, 1660, 2070)
  ticks(840, 1340, 1660, 2070, 0.1, 10, 0.3, 10)
  for (v, lab) in ((0.1, [0.1]), (0.2, [0.2]), (0.4, [0.4]), (1.0, [1.0]), (2, [2]), (4, [4]), (10, [10])) {
    txt(logx(840, 1660, 0.1, 10, v), 2090, lab, size: 4.6pt)
  }
  for (v, lab) in ((0.3, [0.3]), (1.0, [1.0]), (2.0, [2]), (4.0, [4]), (6.0, [6]), (10.0, [10])) {
    txt(825, logy(1340, 2070, 0.3, 10, v), lab, size: 4.6pt, anchor: "east")
  }
  txt(790, 1700, rotate(-90deg, reflow: true)[$q_"max" \/ q_"max,z"$], size: 5.6pt)
  txt(1250, 2140, [$L' = L sqrt(g (rho_f - rho_g) \/ sigma)$], size: 6pt)
  // 曲线族
  for (k0, q0) in ((0.15, 6.0), (0.3, 3.2), (0.45, 2.6), (0.7, 1.8), (1.0, 1.4)) {
    let pts = ()
    for i in range(0, 30) {
      let v = k0 * calc.pow(10, i * 0.06)
      let q = q0 * calc.pow(v / k0, -0.22)
      if v <= 10 { pts.push((logx(840, 1660, 0.1, 10, v), logy(1340, 2070, 0.3, 10, q))) }
    }
    curve(pts, stroke: st(ink, 0.9pt))
  }
  pl(((logx(840, 1660, 0.1, 10, 2.0), logy(1340, 2070, 0.3, 10, 0.9)),
    (logx(840, 1660, 0.1, 10, 9.5), logy(1340, 2070, 0.3, 10, 0.9))), stroke: st(ink, 0.8pt))
  txt(1570, 1810, [0.9], size: 5pt)
  txt(1180, 1500, [由上述曲线汇总的预测], size: 5.4pt)
  txt(1180, 1540, [], size: 5.4pt)
  // 三个小图：球、水平条带、竖直条带
  draw.circle(P(1030, 1585), radius: 27 * u, fill: white, stroke: st(ink, 0.9pt))
  pl(((1007, 1580), (1053, 1590)), stroke: st(ink, 0.8pt))
  rect(1090, 1660, 1180, 1695, fill: white, stroke: st(ink, 0.9pt))
  pl(((1170, 1670), (1190, 1690)), stroke: st(ink, 0.7pt))
  rect(1020, 1740, 1090, 1768, fill: white, stroke: st(ink, 0.9pt))
})
