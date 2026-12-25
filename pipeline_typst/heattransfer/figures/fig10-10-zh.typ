// =====================================================================
// 图 10.10 —— 三种几何的角系数图线（平行矩形、共边垂直矩形、圆盘与矩形）
// 原图：figures/fig10-10-zh.png（1775×2190）
// 说明：(a) 两平行矩形；(b) 两垂直矩形；(c) 圆盘与矩形。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1775
#let H = 2190
#let wcm = 12.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 12.52cm, height: 15.97cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

// 对数坐标换算
#let lx(x0, x1, a, b, v) = x0 + (calc.log(v, base: 10) - calc.log(a, base: 10)) / (calc.log(b, base: 10) - calc.log(a, base: 10)) * (x1 - x0)
#let ly(y0, y1, a, b, v) = y1 - (calc.log(v, base: 10) - calc.log(a, base: 10)) / (calc.log(b, base: 10) - calc.log(a, base: 10)) * (y1 - y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 两平行矩形（y 20–650） =================
  let ax0 = 130.0
  let ax1 = 1010.0
  let ay0 = 40.0
  let ay1 = 600.0
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.1pt))
  for (v, lab) in ((0.1, [0.1]), (0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6]), (1, [1]), (2, [2]),
    (4, [4]), (6, [6]), (10, [10]), (20, [20])) {
    txt(lx(ax0, ax1, 0.1, 20, v), ay1 + 28, lab, size: 6.2pt)
  }
  for (v, lab) in ((0.003, [0.003]), (0.004, [0.004]), (0.006, [0.006]), (0.01, [0.01]),
    (0.02, [0.02]), (0.04, [0.04]), (0.06, [0.06]), (0.1, [0.1]), (0.2, [0.2])) {
    txt(ax0 - 14, ly(ay0, ay1, 0.003, 0.2, v), lab, size: 6.0pt, anchor: "east")
  }
  txt(ax0 + 40, 110, [$F_(1-2)$], size: 7.2pt)
  txt((ax0 + ax1) / 2, ay1 + 90, [$a \/ c$], size: 7.6pt)
  for (i, bc) in ((0.1,), (0.15,), (0.2,), (0.3,), (0.4,),
    (0.6,), (1.0,), (2.0,)).enumerate() {
    let bc = bc.at(0)
    let pts = ()
    for j in range(0, 40) {
      let v = 0.115 * calc.pow(10, j * 0.055)
      let f = (bc * 0.36) * calc.tanh(v * 0.9) / (1 + 0.28 * v * (1.2 - bc * 0.2))
      pts.push((lx(ax0, ax1, 0.1, 20, v), ly(ay0, ay1, 0.003, 0.2, calc.max(f, 0.004))))
    }
    curve(pts, stroke: st(ink, 0.85pt))
    let yv = 0.36 * bc
    txt(lx(ax0, ax1, 0.1, 20, 1.8), ly(ay0, ay1, 0.003, 0.2, calc.min(calc.max(yv * 0.72, 0.004), 0.18)),
      if bc == 0.1 { [b/c = 0.1] } else { str(bc) }, size: 6.0pt, anchor: "west")
  }
  // 右侧几何示意 (a)
  let t1 = ((1220, 170), (1560, 140), (1660, 235), (1320, 275))
  let t2 = ((1440, 420), (1690, 390), (1740, 460), (1500, 495))
  pl(t1, fill: white, stroke: st(ink, 1.3pt), close: true)
  pl(t2, fill: white, stroke: st(ink, 1.3pt), close: true)
  txt(1430, 210, [2], size: 8pt)
  txt(1610, 455, [1], size: 8pt)
  arr((1240, 110), (1560, 90), t: 1.0pt, both: true)
  txt(1400, 70, [$a$], size: 7.4pt)
  arr((1150, 330), (1300, 150), t: 1.0pt, both: true)
  txt(1190, 230, [$b$], size: 7.4pt)
  arr((1710, 150), (1710, 440), t: 1.0pt, both: true)
  txt(1730, 300, [$c$], size: 7.4pt)

  // ================= (b) 两垂直矩形（y 690–1310） =================
  let bx0 = 130.0
  let bx1 = 1010.0
  let by0 = 720.0
  let by1 = 1240.0
  rect(bx0, by0, bx1, by1, stroke: st(ink, 1.1pt))
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6]),
    (1, [1]), (2, [2]), (4, [4]), (6, [6]), (8, [8]), (10, [10]), (20, [20])) {
    let x = bx0 + v / 20 * (bx1 - bx0)
    txt(x, by1 + 28, lab, size: 6.2pt)
  }
  for (v, lab) in ((0.004, [0.004]), (0.006, [0.006]), (0.01, [0.01]), (0.02, [0.02]),
    (0.04, [0.04]), (0.06, [0.06]), (0.1, [0.1]), (0.2, [0.2])) {
    txt(bx0 - 14, ly(by0, by1, 0.004, 0.2, v), lab, size: 6.0pt, anchor: "east")
  }
  txt(bx0 + 40, 820, [$F_(1-2)$], size: 7.2pt)
  txt((bx0 + bx1) / 2, by1 + 90, [$c \/ b$], size: 7.6pt)
  for (i, ab) in ((0.1,), (0.2,), (0.4,), (0.6,), (1.0,),
    (2.0,), (4.0,), (10.0,)).enumerate() {
    let ab = ab.at(0)
    let pts = ()
    for j in range(0, 36) {
      let v = 0.02 + j * 0.55
      let f = 0.2 * calc.pow(1 + v / calc.max(ab, 0.1), -0.85)
      pts.push((bx0 + v / 20 * (bx1 - bx0), ly(by0, by1, 0.004, 0.2, calc.max(f, 0.004))))
    }
    curve(pts, stroke: st(ink, 0.85pt))
    if ab < 10 {
      txt(bx0 + 50 + i * 72, by0 + 55 + i * 20, if ab == 0.1 { [a/b = 0.1] } else { str(ab) }, size: 6.0pt)
    } else {
      txt(bx1 - 50, by0 + 240, [$infinity$], size: 7pt)
    }
  }
  let lx0 = 260
  let lx1 = 470
  pl(((lx0, 1160), (lx0, 1135)), stroke: st(ink, 0.8pt))
  pl(((lx1, 1160), (lx1, 1135)), stroke: st(ink, 0.8pt))
  txt((lx0 + lx1) / 2, 1150, [线性刻度], size: 6.0pt)
  // 右侧几何示意 (b)：共边垂直矩形
  let q2 = ((1250, 780), (1520, 750), (1590, 1130), (1310, 1160))
  pl(q2, fill: white, stroke: st(ink, 1.3pt), close: true)
  txt(1410, 960, [2], size: 8pt)
  let q1 = ((1610, 1190), (1730, 1160), (1760, 1230), (1640, 1255))
  pl(q1, fill: white, stroke: st(ink, 1.3pt), close: true)
  txt(1690, 1205, [1], size: 6pt)
  arr((1150, 870), (1240, 860), t: 1.0pt, both: true)
  txt(1195, 830, [$b$], size: 7.4pt)
  arr((1470, 700), (1470, 1100), t: 1.0pt, both: true)
  txt(1500, 900, [$a$], size: 7.4pt)
  arr((1300, 1270), (1680, 1265), t: 1.0pt, both: true)
  txt(1490, 1300, [$c$], size: 7.4pt)
  txt(1650, 1090, [$c$], size: 6.4pt)
  txt(1560, 900, [$a$], size: 6.4pt)

  // ================= (c) 圆盘与矩形（y 1360–2150） =================
  let cx0 = 130.0
  let cx1 = 1010.0
  let cy0 = 1380.0
  let cy1 = 2080.0
  rect(cx0, cy0, cx1, cy1, stroke: st(ink, 1.1pt))
  for (v, lab) in ((0.01, [0.01]), (0.02, [0.02]), (0.04, [0.04]), (0.06, [0.06]), (0.1, [0.1]),
    (0.2, [0.2]), (0.4, [0.4]), (1, [1]), (2, [2]), (4, [4])) {
    txt(lx(cx0, cx1, 0.01, 4, v), cy1 + 28, lab, size: 6.2pt)
  }
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]), (0.5, [0.5])) {
    txt(cx0 - 14, cy1 - v / 0.5 * (cy1 - cy0), lab, size: 6.2pt, anchor: "east")
  }
  txt(cx0 + 45, cy0 + 60, [$F_(1-2)$], size: 7.2pt)
  txt((cx0 + cx1) / 2, cy1 + 90, [$a \/ c$], size: 7.6pt)
  for (i, bc) in ((0.4,), (0.5,), (0.6,), (0.7,), (0.8,),
    (0.9,), (0.95,), (0.975,), (1.0,)).enumerate() {
    let bc = bc.at(0)
    let pts = ()
    let vpeak = 0.13 * (1.15 - bc * 0.5)
    let fpeak = 0.5 * bc * bc
    for j in range(0, 42) {
      let v = 0.01 * calc.pow(10, j * 0.065)
      let f = fpeak * calc.exp(-(calc.log(v / vpeak, base: 10)) * (calc.log(v / vpeak, base: 10)) * 0.28)
      pts.push((lx(cx0, cx1, 0.01, 4, v), cy1 - calc.min(f, 0.49) / 0.5 * (cy1 - cy0)))
    }
    curve(pts, stroke: st(ink, 0.8pt))
    if bc >= 0.8 {
      txt(lx(cx0, cx1, 0.01, 4, vpeak * 1.7), cy1 - fpeak * 0.86 / 0.5 * (cy1 - cy0) - 4,
        str(bc), size: 5.8pt)
    } else {
      txt(lx(cx0, cx1, 0.01, 4, vpeak * 3.2), cy1 - fpeak * 1.05 / 0.5 * (cy1 - cy0) - 4,
        if bc == 0.4 { [b/c = 0.4] } else { str(bc) }, size: 5.8pt)
    }
  }
  // 右侧几何示意 (c)：圆盘 2 与下方小矩形 1
  let ex = 1500.0
  let ey = 1750.0
  let rx = 105.0
  let ry = 165.0
  let ell = ()
  for i in range(0, 30) {
    let a = i * 12deg
    ell.push((ex + rx * calc.cos(a), ey + ry * calc.sin(a)))
  }
  pl(ell, fill: white, stroke: st(ink, 1.3pt), close: true)
  draw.circle(P(ex, ey), radius: 4 * u, fill: ink, stroke: none)
  arr((ex, ey), (ex - rx * 0.72, ey + ry * 0.35), t: 1.0pt, scale: 0.5)
  txt(1310, 1850, [$r = b$], size: 7.4pt)
  pl(((ex, 1500), (ex, 2050)), stroke: st(ink, 0.9pt, dash: (8pt, 5pt)))
  // 小矩形 1
  pl(((1590, 1990), (1700, 1965), (1740, 2020), (1630, 2045)), fill: white, stroke: st(ink, 1.3pt), close: true)
  txt(1665, 2005, [1], size: 6.4pt)
  txt(ex, 1550, [2], size: 8pt)
  arr((1350, 2120), (1680, 2110), t: 1.0pt, both: true)
  txt(1515, 2145, [$a$], size: 7.4pt)
  arr((1760, 1750), (1760, 2010), t: 1.0pt, both: true)
  txt(1760 - 16, 1880, [$c$], size: 7.4pt)
})
