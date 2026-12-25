// 图 8.1 氢、碳、氧、硫稳定同位素分馏随温度变化
// 纵轴为 1000 ln α（矿物–流体），横轴为 10^6/T^2（K^-2），顶部为摄氏温度 T（°C）
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1265 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1265
#let u = 15cm / W

// 数据坐标 -> 画布坐标
#let coords(x0, w, y0, h, ymin, ymax) = {
  let X(v) = x0 + (v - 1) / 9 * w
  let Y(v) = y0 + (ymax - v) / (ymax - ymin) * h
  (x: X, y: Y)
}

// 画一个面板：坐标框、刻度、上轴温度与标题
#let draw_panel(x0, y0, w, h, ymin, ymax, ylab, tag, title, X, Y) = {
  frame(u, x0, y0, w, h, sw: 1.1pt)
  for i in range(10) {
    let v = i + 1
    ln(u, X(v), y0 + h, X(v), y0 + h - 8, w: 0.7pt)
    txt(u, X(v), y0 + h + 18, str(v), size: 8pt)
  }
  txt(u, x0 + w / 2, y0 + h + 46, [$10^6\/T^2 ("K"^(-2))$], size: 10pt)
  for i in range(6) {
    let v = ymin + i * (ymax - ymin) / 5
    ln(u, x0, Y(v), x0 + 8, Y(v), w: 0.7pt)
    txt(u, x0 - 8, Y(v), str(calc.round(v)), size: 8pt, anchor: "east")
  }
  txt(u, x0 - 74, y0 + h / 2, ylab, size: 10.5pt, rot: -90deg)
  for t in (500, 300, 250, 200, 150, 100, 50) {
    let xv = 1e6 / calc.pow(t + 273.15, 2)
    if xv >= 1 and xv <= 10 {
      ln(u, X(xv), y0, X(xv), y0 - 8, w: 0.7pt)
      txt(u, X(xv), y0 - 20, str(t), size: 6.5pt)
    }
  }
  txt(u, x0 - 14, y0 - 20, [T (°C)], size: 9pt, anchor: "east")
  txt(u, x0 + 14, y0 + 28, tag, size: 12.5pt, anchor: "west", weight: "bold")
  txt(u, x0 + 62, y0 + 28, title, size: 12.5pt, anchor: "west")
}

#context canvas({
  bg(u, W, H)

  // ==================== (A) 氢 D/H ====================
  let pA = coords(115, 590, 62, 430, -100, 40)
  draw_panel(115, 62, 590, 430, -100, 40, [$1000 ln α_("矿物–H"_2"O")$], [(A)], [氢：D/H], pA.x, pA.y)
  let XA = pA.at("x"); let YA = pA.at("y")
  let alab(vx, vy, body, c: black, anchor: "center", size: 8pt) = txt(u, (pA.at("x"))(vx), (pA.at("y"))(vy), body, size: size, c: c, anchor: anchor)
  // 金云母 / 黑云母 / 铁云母 褐边区
  pg(u, ((1.12, -18), (3.05, -22), (3.05, -92), (1.85, -90), (1.12, -60)), fill: rgb("#e3b596"), stroke: none, sw: 0pt)
  pg(u, ((1.12, -18), (2.9, -22), (3.05, -30), (1.12, -27)), fill: rgb("#e3b596"), stroke: none, sw: 0pt)
  // 绿泥石 / 绿帘石 绿区
  pg(u, ((2.25, -32), (3.1, -35), (4.1, -34), (5.3, -28), (6.45, -17), (5.3, -23), (4.0, -30), (3.0, -31)), fill: rgb("#6cb46c"), stroke: rgb("#2f6f3f"), sw: 0.8pt)
  // 曲线
  let cl(col, pts, w: 1pt, dash: none) = {
    for i in range(pts.len() - 1) {
      ln(u, (pA.at("x"))(pts.at(i).at(0)), (pA.at("y"))(pts.at(i).at(1)), (pA.at("x"))(pts.at(i + 1).at(0)), (pA.at("y"))(pts.at(i + 1).at(1)), c: col, w: w, dash: dash)
    }
  }
  cl(rgb("#3a5fa8"), ((1.12, -5), (2.0, -14), (3.0, -20), (4.2, -23), (5.5, -25), (7.0, -27), (9.5, -30)))  // 白云母
  cl(rgb("#7a2a7a"), ((3.0, -14), (5.0, -18), (7.0, -23), (9.5, -28.5)))  // 高岭石
  cl(rgb("#2f6f3f"), ((1.35, -33), (2.5, -33), (4.0, -32), (5.5, -29), (6.6, -26)), dash: "dashed")  // 绿泥石下界
  cl(rgb("#8a5a2a"), ((1.55, -22), (2.3, -29), (3.0, -37)), dash: "dashed")
  cl(rgb("#2f8f3f"), ((4.45, -48), (4.95, -26), (5.45, 0), (5.95, 28)), w: 1.1pt)  // 绿帘石
  cl(black, ((2.05, -31), (2.5, -14), (3.05, -3), (3.8, 1.0), (4.5, 0.5), (5.5, -3), (7.0, -14), (8.5, -29), (9.5, -44)), w: 1.1pt)  // H2O(g)
  cl(rgb("#8a5a2a"), ((1.5, -70), (2.0, -78), (2.5, -86), (3.0, -92)))  // 铁云母
  // 标签（分散排布，避免重叠）
  alab(2.55, -8.8, [白云母], c: rgb("#3a5fa8"))
  alab(4.05, -12.0, [高岭石], c: rgb("#7a2a7a"))
  alab(4.85, -21.5, [绿帘石], c: rgb("#2f8f3f"))
  alab(4.65, -38.5, [绿泥石], c: rgb("#1f5f2f"))
  alab(1.82, -14.5, [金云母], c: rgb("#8a4a20"))
  alab(2.05, -53, [黑云母], c: rgb("#8a4a20"))
  alab(1.78, -84, [铁云母], c: rgb("#8a4a20"))
  alab(5.55, -7.2, [$"H"_2"O(g)"$])
  alab(3.15, -24.5, [b], c: rgb("#2f6f3f"), size: 7pt)
  alab(2.72, -37.5, [a], c: rgb("#2f6f3f"), size: 7pt)

  // ==================== (B) 碳 13C/12C ====================
  let pB = coords(865, 575, 62, 430, -60, 20)
  draw_panel(865, 62, 575, 430, -60, 20, [$1000 ln α_("矿物–CO"_2" (aq)")$], [(B)], [碳：$""^(13)"C"/""^(12)"C"$], pB.x, pB.y)
  let XB = pB.at("x"); let YB = pB.at("y")
  let blab(vx, vy, body, c: black, anchor: "center", size: 8pt) = txt(u, (pB.at("x"))(vx), (pB.at("y"))(vy), body, size: size, c: c, anchor: anchor)
  let cb(col, pts, w: 1pt) = {
    for i in range(pts.len() - 1) {
      ln(u, (pB.at("x"))(pts.at(i).at(0)), (pB.at("y"))(pts.at(i).at(1)), (pB.at("x"))(pts.at(i + 1).at(0)), (pB.at("y"))(pts.at(i + 1).at(1)), c: col, w: w)
    }
  }
  cb(rgb("#3a5fa8"), ((1.9, -4.5), (3.0, -1.5), (4.5, 2.5), (6.0, 6.0), (8.0, 9.5), (9.5, 12.0)))  // 方解石
  cb(rgb("#7a2a7a"), ((1.9, -4.0), (4.0, 0.0), (6.0, 4.5), (9.5, 10.5)))  // 白云石
  cb(rgb("#2f6f3f"), ((1.9, -4.3), (4.0, -1.0), (6.0, 2.5), (9.5, 8.0)))  // 菱铁矿
  cb(rgb("#777777"), ((1.9, -10.5), (3.0, -13.0), (5.0, -15.5), (7.0, -15.2), (9.5, -15.0)))  // 石墨
  cb(black, ((1.9, -24.0), (4.0, -39.0), (6.0, -49.0), (8.0, -57.0), (9.5, -61.0)), w: 1.1pt)  // CH4
  blab(9.15, 17.0, [方解石], c: rgb("#3a5fa8"), anchor: "east")
  blab(8.85, 11.0, [白云石], c: rgb("#7a2a7a"), anchor: "east")
  blab(9.35, 5.2, [菱铁矿], c: rgb("#2f6f3f"), anchor: "east")
  blab(9.0, -11.2, [石墨], c: rgb("#666666"), anchor: "east")
  blab(9.35, -51.5, [$"CH"_4$], anchor: "east")

  // ==================== (C) 氧 18O/16O ====================
  let pC = coords(115, 590, 675, 430, -15, 30)
  draw_panel(115, 675, 590, 430, -15, 30, [$1000 ln α_("矿物–H"_2"O")$], [(C)], [氧：$""^(18)"O"/""^(16)"O"$], pC.x, pC.y)
  let XC = pC.at("x"); let YC = pC.at("y")
  let clab(vx, vy, body, c: black, anchor: "center", size: 7.8pt) = txt(u, (pC.at("x"))(vx), (pC.at("y"))(vy), body, size: size, c: c, anchor: anchor)
  let cc(col, y1, y2, w: 1pt) = {
    ln(u, (pC.at("x"))(1.5), (pC.at("y"))(y1), (pC.at("x"))(5.5), (pC.at("y"))((y1 + y2) / 2 + 0.4), c: col, w: w)
    ln(u, (pC.at("x"))(5.5), (pC.at("y"))((y1 + y2) / 2 + 0.4), (pC.at("x"))(9.5), (pC.at("y"))(y2), c: col, w: w)
  }
  cc(black, 3.0, 29.5)              // 石英
  cc(rgb("#777777"), 2.6, 27.0)      // 硬石膏
  cc(rgb("#3a5fa8"), 1.8, 24.5)      // 白云母
  cc(rgb("#7a2a7a"), 1.0, 21.0)      // 高岭石
  cc(rgb("#1f3f8f"), 0.5, 19.0)      // 方解石
  cc(rgb("#b02a2a"), 0.2, 17.5)      // 钾长石
  cc(rgb("#2f8f3f"), 0.0, 16.0)      // 绿帘石
  cc(rgb("#8a5a2a"), -0.5, 14.0)     // 黑云母
  cc(rgb("#b02a2a"), -1.2, 11.5)     // 铁铝榴石
  cc(rgb("#2f8f3f"), -2.0, 8.0)      // 透辉石
  cc(rgb("#2f8f3f"), -2.2, 4.5)      // 绿泥石
  cc(rgb("#777777"), -7.0, -4.5)     // 磁铁矿
  cc(rgb("#8a2020"), -8.0, -10.5)    // 赤铁矿
  // 沿右缘错开排列标签
  clab(8.55, 27.6, [石英], anchor: "east")
  clab(5.6, 20.4, [硬石膏], anchor: "center")
  clab(9.25, 22.8, [白云母], c: rgb("#3a5fa8"), anchor: "east")
  clab(8.9, 18.6, [高岭石], c: rgb("#7a2a7a"), anchor: "east")
  clab(1.55, 11.2, [方解石], c: rgb("#1f3f8f"), anchor: "west")
  clab(1.55, 6.8, [钾长石], c: rgb("#b02a2a"), anchor: "west")
  clab(9.25, 15.1, [绿帘石], c: rgb("#2f8f3f"), anchor: "east")
  clab(9.1, 11.1, [铁铝榴石], c: rgb("#b02a2a"), anchor: "east")
  clab(7.3, 12.2, [黑云母], c: rgb("#8a5a2a"), anchor: "east")
  clab(5.5, 3.0, [透辉石], c: rgb("#2f8f3f"), anchor: "center")
  clab(3.05, -3.2, [绿泥石], c: rgb("#2f8f3f"), anchor: "center")
  clab(9.2, -3.8, [磁铁矿], c: rgb("#555555"), anchor: "east")
  clab(8.55, -11.8, [赤铁矿], c: rgb("#8a2020"), anchor: "east")

  // ==================== (D) 硫 34S/32S ====================
  let pD = coords(865, 575, 675, 430, -10, 60)
  draw_panel(865, 675, 575, 430, -10, 60, [$1000 ln α_("矿物–H"_2"S")$], [(D)], [硫：$""^(34)"S"/""^(32)"S"$], pD.x, pD.y)
  let XD = pD.at("x"); let YD = pD.at("y")
  let dlab(vx, vy, body, c: black, anchor: "center", size: 6.8pt) = txt(u, (pD.at("x"))(vx), (pD.at("y"))(vy), body, size: size, c: c, anchor: anchor)
  let cd(col, pts, w: 1pt, dash: none) = {
    for i in range(pts.len() - 1) {
      ln(u, (pD.at("x"))(pts.at(i).at(0)), (pD.at("y"))(pts.at(i).at(1)), (pD.at("x"))(pts.at(i + 1).at(0)), (pD.at("y"))(pts.at(i + 1).at(1)), c: col, w: w, dash: dash)
    }
  }
  cd(black, ((1.6, 12), (3.0, 21), (5.0, 33), (7.0, 43), (9.5, 55)), w: 1.1pt)  // SO4
  cd(black, ((1.6, 5), (3.0, 9), (5.0, 15), (7.0, 20), (9.5, 26)), w: 1.1pt)   // SO2
  cd(rgb("#3a5fa8"), ((1.6, 14.5), (3.0, 21.5), (4.3, 29)))                      // 硫酸盐矿物
  cd(rgb("#3a5fa8"), ((2.9, 17.5), (4.4, 28.5)))
  cd(rgb("#8a2a6a"), ((1.6, 2.5), (5.0, 4.0), (9.5, 7.2)))                       // 闪锌矿
  cd(rgb("#3a5fa8"), ((1.6, 1.5), (5.0, 2.2), (9.5, 3.2)))                       // 黄铜矿
  cd(rgb("#777777"), ((1.6, 1.4), (5.0, 1.2), (9.5, 0.2)))                       // 磁黄铁矿
  cd(rgb("#8a5a2a"), ((1.6, 1.2), (5.0, 0.3), (9.5, -1.5)))                      // 斑铜矿
  cd(black, ((1.6, 0.8), (5.0, -1.5), (9.5, -5.5)))                              // HS-
  cd(rgb("#777777"), ((1.6, -0.5), (5.0, -2.5), (9.5, -6.8)))                    // 方铅矿
  cd(rgb("#b02a2a"), ((2.2, 1.0), (4.7, 2.5)))                                   // 黄铁矿
  dlab(9.15, 56.2, [$"SO"_4^(2-) "(aq)"$], anchor: "east")
  dlab(9.15, 27.0, [$"SO"_2 "(aq)"$], anchor: "east")
  dlab(9.15, 8.6, [闪锌矿], c: rgb("#8a2a6a"), anchor: "east")
  dlab(7.55, 4.3, [黄铜矿], c: rgb("#3a5fa8"), anchor: "east")
  dlab(9.15, 2.9, [磁黄铁矿], c: rgb("#666666"), anchor: "east")
  dlab(6.95, -0.2, [斑铜矿], c: rgb("#8a5a2a"), anchor: "east")
  dlab(9.15, -2.2, [$"HS"^- "(aq)"$], anchor: "east")
  dlab(9.15, -7.9, [方铅矿], c: rgb("#666666"), anchor: "east")
  dlab(3.35, 3.4, [黄铁矿], c: rgb("#b02a2a"))
  // 左上方多行说明
  lines(u, (pD.at("x"))(1.55), (pD.at("y"))(21.0), ([硫酸盐矿物：], [硬石膏、石膏、], [重晶石、明矾石]), size: 7pt, c: rgb("#3a5fa8"), anchor: "west", lh: 13)
})
