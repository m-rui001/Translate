// =====================================================================
// 图 9.14 —— 铜-戊烷池沸腾实验：表面清洁度与粗糙度的影响（双对数）
// 原图：figures/fig09-14.png（1221×2184）
// 说明：上下两幅 q-ΔT 双对数图，上图为清洁度影响，下图为粗糙度影响。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1221
#let H = 2184
#let wcm = 9.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt, lang: "zh", region: "cn")

#let lx(x0, x1, v) = x0 + (calc.log(v, base: 10) - 1) / 2 * (x1 - x0)
#let ly(y0, y1, v) = y1 - (calc.log(v, base: 10) - 3) / 2 * (y1 - y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上图：清洁度影响 =================
  let x0 = 160.0
  let x1 = 1090.0
  let ya = 30.0
  let yb = 770.0
  rect(x0, ya, x1, yb, stroke: st(ink, 1.1pt))
  // 刻度
  for (v, lab) in ((10, [10]), (30, [30]), (100, [100]), (300, [300]), (1000, [1000])) {
    let x = lx(x0, x1, v)
    pl(((x, yb), (x, yb - 12)), stroke: st(ink, 0.9pt))
    txt(x, yb + 22, lab, size: 5.2pt)
  }
  for (v, lab) in ((1000, [1000]), (3000, [3000]), (10000, [10^4]), (30000, [3 × 10⁴]), (100000, [10^5])) {
    let y = ly(ya, yb, v)
    pl(((x0, y), (x0 + 12, y)), stroke: st(ink, 0.9pt))
    txt(x0 - 10, y, lab, size: 5.2pt, anchor: "east")
  }
  txt(x0 - 78, (ya + yb) / 2, rotate(-90deg, reflow: true)[$q$ Btu \/ ft^2 hr], size: 5.6pt)
  txt((x0 + x1) / 2, yb + 62, [$Delta T$ (°F)], size: 5.8pt)
  // 三条直线（不同清洁度）
  for (x3, x4, y3, y4) in ((10.5, 16, 800, 3000), (12, 24, 900, 50000), (22, 70, 5000, 60000)) {
    pl(((lx(x0, x1, x3), ly(ya, yb, y3)), (lx(x0, x1, x4), ly(ya, yb, y4))), stroke: st(ink, 0.9pt))
  }
  // 数据标记（实心圆、空心圆、×）
  for (vx, vy, kind) in ((11, 900, "f"), (12, 1500, "f"), (13, 2500, "f"), (14, 4200, "f"),
    (16, 7000, "f"), (18, 12000, "f"), (22, 2500, "f"), (24, 6000, "f"), (28, 9000, "f"),
    (35, 15000, "f"), (45, 2200, "f"), (60, 1200, "f"), (80, 1500, "f"), (100, 2100, "f"),
    (130, 1800, "f"), (160, 2400, "f"), (12.5, 1100, "o"), (14, 3000, "o"), (16, 8000, "o"),
    (20, 16000, "o"), (25, 28000, "o"), (32, 16000, "o"), (40, 9000, "o"), (55, 5000, "o"),
    (75, 2500, "o"), (90, 1600, "o"), (110, 2600, "o"), (140, 3500, "o"), (170, 5000, "o"),
    (200, 7500, "o"), (230, 9000, "o"), (13, 700, "x"), (15, 1200, "x"), (14.5, 1800, "x"),
    (18, 3500, "x"), (25, 9000, "x"), (40, 12000, "x"), (55, 14000, "x"), (80, 11000, "x")) {
    let p = (lx(x0, x1, vx), ly(ya, yb, vy))
    if kind == "f" { draw.circle(P(p.at(0), p.at(1)), radius: 4.2 * u, fill: ink, stroke: none)
    } else if kind == "o" { draw.circle(P(p.at(0), p.at(1)), radius: 4.2 * u, fill: white, stroke: st(ink, 0.8pt))
    } else {
      draw.line(P(p.at(0) - 4, p.at(1) - 4), P(p.at(0) + 4, p.at(1) + 4), stroke: st(ink, 0.8pt))
      draw.line(P(p.at(0) - 4, p.at(1) + 4), P(p.at(0) + 4, p.at(1) - 4), stroke: st(ink, 0.8pt))
    }
  }
  // 图例
  txt(lx(x0, x1, 400), 100, [洁净，光滑与粗糙], size: 5.2pt, anchor: "west")
  txt(lx(x0, x1, 400), 140, [], size: 5.2pt, anchor: "west")
  txt(lx(x0, x1, 400), 190, [不洁净，氧化与未氧化], size: 5.2pt, anchor: "west")
  txt(lx(x0, x1, 400), 230, [], size: 5.2pt, anchor: "west")
  draw.circle(P(lx(x0, x1, 380), 108), radius: 4.2 * u, fill: white, stroke: st(ink, 0.8pt))
  draw.line(P(lx(x0, x1, 380) - 4, 136), P(lx(x0, x1, 380) + 4, 144), stroke: st(ink, 0.8pt))
  draw.line(P(lx(x0, x1, 380) - 4, 144), P(lx(x0, x1, 380) + 4, 136), stroke: st(ink, 0.8pt))
  txt(280, 660, [铜-戊烷结果], size: 5.6pt)
  txt(280, 700, [显示……的影响], size: 5.6pt)
  txt(280, 740, [表面洁净度], size: 5.6pt)

  // ================= 下图：粗糙度影响 =================
  let yc = 955.0
  let yd = 2090.0
  rect(x0, yc, x1, yd, stroke: st(ink, 1.1pt))
  for (v, lab) in ((10, [10]), (30, [30]), (100, [100]), (300, [300]), (1000, [1000])) {
    let x = lx(x0, x1, v)
    pl(((x, yd), (x, yd - 12)), stroke: st(ink, 0.9pt))
    txt(x, yd + 22, lab, size: 5.2pt)
  }
  for (v, lab) in ((1000, [1000]), (3000, [3000]), (10000, [10^4]), (30000, [3 × 10⁴]), (100000, [10^5])) {
    let y = ly(yc, yd, v)
    pl(((x0, y), (x0 + 12, y)), stroke: st(ink, 0.9pt))
    txt(x0 - 10, y, lab, size: 5.2pt, anchor: "east")
  }
  txt(x0 - 78, (yc + yd) / 2, rotate(-90deg, reflow: true)[$q$ Btu \/ ft^2 hr], size: 5.6pt)
  txt((x0 + x1) / 2, yd + 62, [$Delta T$ (°F)], size: 5.8pt)
  // 四条直线
  for (x3, x4, y3, y4) in ((11, 17, 1200, 15000), (14, 28, 2500, 60000), (20, 40, 4000, 90000),
    (30, 75, 8000, 90000)) {
    pl(((lx(x0, x1, x3), ly(yc, yd, y3)), (lx(x0, x1, x4), ly(yc, yd, y4))), stroke: st(ink, 0.9pt))
  }
  // 数据点
  for (vx, vy, kind) in ((11, 1100, "o"), (12, 3000, "o"), (14, 8000, "o"), (16, 16000, "o"),
    (13, 2400, "x"), (16, 4500, "x"), (20, 9000, "x"), (26, 14000, "x"), (14, 2800, "f"),
    (18, 4500, "f"), (24, 12000, "f"), (30, 19000, "f"), (22, 3200, "sq"), (27, 5500, "sq"),
    (34, 11000, "sq"), (42, 17000, "sq"), (52, 24000, "sq"), (62, 28000, "sq"), (75, 30000, "sq"),
    (88, 30000, "sq"), (100, 4000, "o"), (120, 3500, "o"), (140, 4200, "o"), (110, 2800, "f"),
    (130, 2500, "f"), (150, 3500, "f"), (180, 5000, "f"), (210, 6500, "f"), (100, 1100, "x"),
    (130, 1200, "x"), (160, 1800, "x"), (190, 2400, "x"), (220, 3200, "x"), (260, 4500, "x"),
    (300, 6000, "x"), (350, 7000, "x"), (120, 2000, "sq"), (160, 2800, "sq"), (200, 4000, "sq"),
    (250, 6000, "sq")) {
    let p = (lx(x0, x1, vx), ly(yc, yd, vy))
    if kind == "f" { draw.circle(P(p.at(0), p.at(1)), radius: 4.2 * u, fill: ink, stroke: none)
    } else if kind == "o" { draw.circle(P(p.at(0), p.at(1)), radius: 4.2 * u, fill: white, stroke: st(ink, 0.8pt))
    } else if kind == "sq" { rect(p.at(0) - 4.2, p.at(1) - 4.2, p.at(0) + 4.2, p.at(1) + 4.2, fill: white, stroke: st(ink, 0.8pt))
    } else {
      draw.line(P(p.at(0) - 4, p.at(1) - 4), P(p.at(0) + 4, p.at(1) + 4), stroke: st(ink, 0.8pt))
      draw.line(P(p.at(0) - 4, p.at(1) + 4), P(p.at(0) + 4, p.at(1) - 4), stroke: st(ink, 0.8pt))
    }
  }
  // 图例
  txt(lx(x0, x1, 200), 1060, [数据：], size: 5.4pt, anchor: "west")
  draw.circle(P(lx(x0, x1, 215), 1100), radius: 4.2 * u, fill: white, stroke: st(ink, 0.8pt))
  txt(lx(x0, x1, 240), 1104, [最粗糙], size: 5.2pt, anchor: "west")
  draw.line(P(lx(x0, x1, 215) - 4, 1132), P(lx(x0, x1, 215) + 4, 1140), stroke: st(ink, 0.8pt))
  draw.line(P(lx(x0, x1, 215) - 4, 1140), P(lx(x0, x1, 215) + 4, 1132), stroke: st(ink, 0.8pt))
  txt(lx(x0, x1, 240), 1140, [ ], size: 5.2pt)
  draw.circle(P(lx(x0, x1, 215), 1176), radius: 4.2 * u, fill: ink, stroke: none)
  txt(lx(x0, x1, 240), 1180, [最光滑], size: 5.2pt, anchor: "west")
  txt(280, 1940, [铜-戊烷结果], size: 5.6pt)
  txt(280, 1980, [显示……的影响], size: 5.6pt)
  txt(280, 2020, [粗糙度], size: 5.6pt)
})
