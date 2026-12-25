// =====================================================================
// 图 12.5 —— 镁合金与铝合金的杯突值(Index Erichsen)与屈服强度关系
// 原图:figures/fig_12_5.png(673×494)
// 横轴为屈服强度 σ_ys(MPa),纵轴为杯突值 I.E.(mm);
// 图例区分 Mg-Al、Mg-Zn、其他镁合金与 5000/6000 系铝合金。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 673
#let H = 494
#let wcm = 12.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

#let blue = rgb("#2f3f9a")
#let red = rgb("#c0392b")

// 实心方形
#let sq(x, y, s: 5.6, fill: blue, stroke: none) = rect(x - s, y - s, x + s, y + s, fill: fill, stroke: stroke)
// 实心菱形
#let dia(x, y, s: 6.4, fill: blue, stroke: none) = ln(((x, y - s), (x + s, y), (x, y + s), (x - s, y)), close: true, fill: fill, stroke: stroke)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 95
  let x1 = 600
  let y0 = 28
  let y1 = 432
  let X(v) = x0 + (v - 75) / 250 * (x1 - x0)
  let Y(v) = y1 - v / 12 * (y1 - y0)

  // 坐标框
  rect(x0, y0, x1, y1, fill: none, stroke: black + 1.5pt)
  for k in range(0, 6) {
    let v = 100 + k * 50
    let xx = X(v)
    draw.line(P(xx, y1), P(xx, y1 - 9), stroke: black + 1.2pt)
    draw.line(P(xx, y0), P(xx, y0 + 9), stroke: black + 1.2pt)
    txt(xx, y1 + 24, str(v), size: 7.2pt)
  }
  for k in range(0, 7) {
    let yy = Y(k * 2)
    draw.line(P(x0, yy), P(x0 + 9, yy), stroke: black + 1.2pt)
    draw.line(P(x1, yy), P(x1 - 9, yy), stroke: black + 1.2pt)
    txt(x0 - 10, yy, str(k * 2), size: 7.2pt, anchor: "east")
  }
  txt((x0 + x1) / 2, y1 + 56, [屈服强度，$sigma_("ys")$ / MPa], size: 7.7pt)
  txt(32, (y0 + y1) / 2, [杯突指数 I.E.（mm）], size: 7.7pt, rot: -90deg)

  // ---------- 数据点 ----------
  // Mg-Al 基合金（蓝实心圆）
  let mg-al = (
    (85, 4.6), (90, 4.3), (90, 6.4), (95, 7.5), (100, 4.2), (102, 6.6), (105, 4.2),
    (112, 7.6), (115, 4.2), (118, 8.2), (122, 8.7), (125, 7.6), (128, 4.2), (130, 5.3),
    (135, 9.2), (140, 7.5), (150, 7.8), (155, 6.0), (158, 5.1), (160, 4.4), (165, 5.5),
    (172, 4.7), (175, 4.2), (180, 3.3), (185, 4.7), (190, 3.5), (195, 4.8), (197, 4.7),
    (200, 4.2), (205, 3.0), (210, 4.3), (212, 3.9), (225, 5.4), (232, 3.2), (237, 4.1),
    (243, 4.2), (255, 4.0), (260, 3.0),
  )
  for p in mg-al {
    circ(X(p.at(0)), Y(p.at(1)), 6.0, fill: blue, stroke: none)
  }
  // Mg-Zn 基合金（蓝实心方块）
  let mg-zn = (
    (85, 5.6), (87, 5.8), (88, 6.6), (90, 6.9), (100, 8.4), (102, 8.5), (115, 8.2),
    (140, 8.6), (152, 7.2), (155, 8.6), (168, 8.2), (185, 7.7), (190, 7.5), (213, 4.3),
    (310, 2.4),
  )
  for p in mg-zn {
    sq(X(p.at(0)), Y(p.at(1)))
  }
  // 其他镁合金（蓝实心菱形）
  let mg-other = ((123, 6.5), (130, 7.0), (137, 5.3), (142, 4.4), (148, 7.0), (248, 1.7))
  for p in mg-other {
    dia(X(p.at(0)), Y(p.at(1)))
  }
  // 5000 系 Al（红空心菱形）
  for p in ((93, 9.6), (112, 10.2), (118, 10.3), (147, 9.7)) {
    dia(X(p.at(0)), Y(p.at(1)), s: 6.8, fill: white, stroke: red + 1.3pt)
  }
  // 6000 系 Al（红空心圆）
  for p in ((126, 8.3), (127, 10.4), (130, 10.6), (136, 10.2)) {
    circ(X(p.at(0)), Y(p.at(1)), 6.2, fill: white, stroke: red + 1.3pt)
  }
  // 6000 系 Al (BH)（红空心方块）
  for p in ((162, 10.9), (190, 10.3), (193, 10.4), (198, 10.6), (243, 9.6)) {
    sq(X(p.at(0)), Y(p.at(1)), s: 6.2, fill: white, stroke: red + 1.3pt)
  }

  // ---------- 图例 ----------
  txt(452, 48, [镁合金], size: 6.6pt, weight: "bold")
  circ(512, 72, 6.0, fill: blue, stroke: none)
  txt(528, 72, [Mg–Al 系合金], size: 6.1pt, anchor: "west")
  sq(512, 96)
  txt(528, 96, [Mg–Zn 系合金], size: 6.1pt, anchor: "west")
  dia(512, 120)
  txt(528, 120, [其他合金], size: 6.1pt, anchor: "west")
  txt(452, 148, [铝合金], size: 6.6pt, weight: "bold")
  dia(512, 172, s: 6.8, fill: white, stroke: red + 1.3pt)
  txt(528, 172, [5000 系铝合金], size: 6.1pt, anchor: "west")
  circ(512, 196, 6.2, fill: white, stroke: red + 1.3pt)
  txt(528, 196, [6000 系铝合金], size: 6.1pt, anchor: "west")
  sq(512, 220, s: 6.2, fill: white, stroke: red + 1.3pt)
  txt(528, 220, [6000 系铝合金（BH）], size: 6.1pt, anchor: "west")
})
