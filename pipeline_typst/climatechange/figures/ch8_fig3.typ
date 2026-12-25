// =====================================================================
// 图 8-3 —— 古新世—始新世极热事件（PETM）前后氧、碳同位素与大气 CO₂
// 原图：figures/ch8_fig3.png（886×1426）
// 上：底栖/浮游有孔虫氧同位素；中：碳同位素；下：大气 pCO₂ 范围。
// 黄色竖带（约 60–49 Ma）标出 PETM 及其后的暖期，橙箭头指示 56 Ma 突变。
// 曲线按原图形态与关键突变位置重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 1426
#let kit = kit(W, H, wcm: 10.0)
#let (P, rect, ln, txt, pl, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve)
#let u = kit.u

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2f4f9a")
#let c-red = rgb("#e04b3a")
#let c-orange = rgb("#e0601a")
#let c-band = rgb("#f2ecc4")

#let X(ma) = 876.5 - ma * 11.44
#let interp(pts, ma) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (a0, v0) = pts.at(i)
    let (a1, v1) = pts.at(i + 1)
    let lo = calc.min(a0, a1)
    let hi = calc.max(a0, a1)
    if ma >= lo and ma <= hi { v = v0 + (v1 - v0) * (ma - a0) / (a1 - a0) }
  }
  v
}

// 氧同位素控制点（Ma, ‰；数值越大越冷/冰量越大，图上向下增大）
#let oxy = ((58, 0.4), (57, 0.7), (56.6, 0.8), (56, 0.7), (55.5, 0.0), (54, -0.2), (52, -0.5), (50, -0.4), (48, -0.2), (46, 0.4), (44, 0.7), (42, 0.8), (40, 1.4), (38, 1.6), (36, 1.8), (34, 2.4), (32, 2.3), (30, 2.2), (28, 2.4), (26, 2.2), (24, 2.4), (22, 2.2), (20, 2.2), (17, 2.0), (15, 2.2), (13, 2.8), (11, 3.0), (8, 3.1), (5, 3.3), (2, 4.0), (0, 4.6))
// 碳同位素控制点（Ma, ‰）
#let carb = ((58, 0.5), (57, 0.3), (56.5, 0.4), (56, 0.9), (55.6, 1.0), (55.5, -2.8), (55.3, -1.0), (54, -1.2), (52, -0.6), (50, -0.5), (48, -0.4), (46, -0.5), (44, -0.3), (42, -0.4), (40, -0.1), (38, -0.6), (36, -0.3), (34, 0.0), (32, -0.2), (30, -0.4), (28, -0.2), (26, -0.3), (24, 0.1), (22, -0.5), (20, -0.2), (18, -0.4), (16, 0.1), (14, 0.6), (12, 0.3), (10, 0.5), (8, 0.6), (6, 1.0), (4, 1.3), (2, 1.2), (0, 1.0))

// 子面板框
#let frame(y0, y1, ymin, ymax, ylabels) = {
  rect(98, y0, 881, y1, stroke: st(ink, 1.0pt))
  for v in ylabels {
    let yy = y0 + (v - ymin) * (y1 - y0) / (ymax - ymin)
    txt(88, yy, str(v), size: 8.5pt, anchor: "east")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 黄色 PETM 暖期竖带（贯穿三幅面板）
  rect(X(60), 2, X(50), 1321, fill: c-band, stroke: none)

  // ============ 面板 1：氧同位素 ============
  let y1a = 2
  let y1b = 435
  frame(y1a, y1b, -1.5, 5.5, (-1, 0, 1, 2, 3, 4, 5))
  let YO(v) = y1a + (v + 1.5) * (y1b - y1a) / 7.0
  txt(30, 220, [氧同位素值], size: 10pt, angle: 90deg)
  let op = ()
  for i in range(0, 681) {
    let ma = 68 - i * 0.1
    let v = interp(oxy, ma) + 0.22 * calc.sin(ma * 3.1) + 0.15 * calc.sin(ma * 7.3 + 0.5) + 0.10 * calc.sin(ma * 13.1 + 1.3)
    if ma > 57 and ma < 57.6 { v += 0.15 }
    op.push((X(ma), YO(v)))
  }
  pl(op, stroke: st(c-blue, 0.9pt))
  // 56 Ma 异常尖峰
  draw.line(P(X(56.0), YO(0.4)), P(X(56.0), YO(-1.35)), stroke: st(c-blue, 1.2pt))
  // 橙色箭头
  ln((180, 62), (201, 38), stroke: st(c-orange, 2pt), mark: (end: "stealth", scale: 0.8, fill: c-orange))

  // ============ 面板 2：碳同位素 ============
  let y2a = 441
  let y2b = 876
  frame(y2a, y2b, -3.5, 1.5, (-3, -2, -1, 0, 1))
  let YC(v) = y2a + (v + 3.5) * (y2b - y2a) / 5.0
  txt(30, 658, [碳同位素值], size: 10pt, angle: 90deg)
  let cp = ()
  for i in range(0, 681) {
    let ma = 68 - i * 0.1
    let v = interp(carb, ma) + 0.18 * calc.sin(ma * 3.3 + 0.4) + 0.13 * calc.sin(ma * 7.7) + 0.08 * calc.sin(ma * 15.3 + 0.9)
    cp.push((X(ma), YC(v)))
  }
  pl(cp, stroke: st(c-blue, 0.9pt))
  // 约 56 Ma 的负偏尖峰
  draw.line(P(X(56.0), YC(-1.2)), P(X(56.0), YC(-3.15)), stroke: st(c-blue, 1.2pt))
  // 橙色箭头
  ln((268, 426), (225, 446), stroke: st(c-orange, 2pt), mark: (end: "stealth", scale: 0.8, fill: c-orange))

  // ============ 面板 3：大气 pCO2 ============
  let y3a = 885
  let y3b = 1321
  frame(y3a, y3b, 3020, 0, (500, 1000, 1500, 2000, 2500))
  let YP(v) = y3b - v * (y3b - y3a) / 3020.0
  txt(16, 1103, [大气 pCO₂（ppm）], size: 9pt, angle: 90deg)
  // 红色 pCO2 范围带：上下界控制点（对照原图逐点量取）
  let top = ((68, 2500), (66, 2347), (64, 2181), (62, 2021), (60, 1875), (58, 1743), (56, 1625), (54, 1514), (52, 1403), (50, 1306), (48, 1215), (46, 1132), (44, 1049), (42, 965), (40, 896), (38, 826), (36, 764), (34, 701), (32, 653), (30, 597), (28, 549), (26, 507), (24, 458), (22, 424), (20, 382), (18, 347), (16, 319), (14, 292), (12, 264), (10, 243), (8, 222), (6, 201), (4, 194), (2, 201), (0, 208))
  let bot = ((68, 1340), (66, 1271), (64, 1194), (62, 1118), (60, 1056), (58, 986), (56, 924), (54, 861), (52, 806), (50, 750), (48, 701), (46, 646), (44, 597), (42, 556), (40, 514), (38, 472), (36, 431), (34, 396), (32, 368), (30, 333), (28, 306), (26, 278), (24, 257), (22, 236), (20, 215), (18, 201), (16, 188), (14, 174), (12, 167), (10, 160), (8, 160), (6, 160), (4, 160), (2, 160), (0, 174))
  let pt = ()
  let pb = ()
  for ma in range(0, 69) {
    pt.push((X(ma), YP(interp(top, ma))))
    pb.push((X(ma), YP(interp(bot, ma))))
  }
  pl(pt + pb.rev(), fill: c-red, stroke: none, close: true)
  // 60–50 Ma 暖期带内叠橙色（近似）
  let pt2 = ()
  let pb2 = ()
  for ma in range(50, 61) {
    pt2.push((X(ma), YP(interp(top, ma))))
    pb2.push((X(ma), YP(interp(bot, ma))))
  }
  pl(pt2 + pb2.rev(), fill: rgb("#f08a3a"), stroke: none, close: true)

  // 横轴刻度（最下）
  for ma in range(0, 61, step: 10) {
    ln((X(ma), 1321), (X(ma), 1333), stroke: st(ink, 0.8pt))
    txt(X(ma), 1346, str(ma), size: 10pt)
  }
  txt(470, 1408, [年龄（百万年）], size: 13pt)
  // 上两个面板的横轴刻度线
  for (y, ylen) in ((435, 0), (876, 0)) {
    for ma in range(0, 61, step: 10) {
      ln((X(ma), y), (X(ma), y - 8), stroke: st(ink, 0.6pt))
    }
  }
})
