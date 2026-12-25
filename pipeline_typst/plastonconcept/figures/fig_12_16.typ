// =====================================================================
// 图 12.16 —— AZMX1110、AZ31 与多种镁/铝合金的杯突值–屈服强度对比
// 原图:figures/fig_12_16.png(670×704)
// 横轴为屈服强度(MPa),纵轴为杯突值 I.E.(mm);红点为本工作
// AZMX1110,蓝点为 AZ31 基准;红色拟合/包络曲线与 BH、T6 箭头标注。
// 底部为 4 列共 22 种合金的图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 670
#let H = 704
#let wcm = 12.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

#let red = rgb("#c0392b")
#let blue = rgb("#2f3f9a")
#let purple = rgb("#7a5ab8")
#let orange = rgb("#e08a1e")
#let green = rgb("#3f9a2e")
#let teal = rgb("#4fb8b0")

// 基础标记
#let sq(x, y, s: 4.0, fill: none, stroke: black + 1.0pt) = rect(x - s, y - s, x + s, y + s, fill: fill, stroke: stroke)
#let dia(x, y, s: 5.0, fill: none, stroke: black + 1.0pt) = ln(((x, y - s), (x + s, y), (x, y + s), (x - s, y)), close: true, fill: fill, stroke: stroke)
#let tri-t(x, y, s: 5.2, fill: none, stroke: black + 1.0pt) = ln(((x, y - s), (x + s * 0.9, y + s * 0.75), (x - s * 0.9, y + s * 0.75)), close: true, fill: fill, stroke: stroke)
#let tri-b(x, y, s: 5.2, fill: none, stroke: black + 1.0pt) = ln(((x, y + s), (x + s * 0.9, y - s * 0.75), (x - s * 0.9, y - s * 0.75)), close: true, fill: fill, stroke: stroke)
#let tri-l(x, y, s: 5.2, fill: none, stroke: black + 1.0pt) = ln(((x - s, y), (x + s * 0.75, y - s * 0.9), (x + s * 0.75, y + s * 0.9)), close: true, fill: fill, stroke: stroke)
#let tri-r(x, y, s: 5.2, fill: none, stroke: black + 1.0pt) = ln(((x + s, y), (x - s * 0.75, y - s * 0.9), (x - s * 0.75, y + s * 0.9)), close: true, fill: fill, stroke: stroke)
#let half-c(x, y, r: 4.6, col: black, fill: black) = {
  circ(x, y, r, fill: white, stroke: col + 1.0pt)
  draw.line(P(x - r, y), P(x + r, y), stroke: none)
  // 用下半圆（楔形）近似半填充
  ln(((x - r, y), (x + r, y), (x + r * 0.9, y + r * 0.45), (x + r * 0.5, y + r * 0.85),
      (x, y + r), (x - r * 0.5, y + r * 0.85), (x - r * 0.9, y + r * 0.45)), close: true, fill: fill, stroke: none)
  circ(x, y, r, fill: none, stroke: col + 1.0pt)
}
#let half-sq(x, y, s: 5.4, col: black) = {
  rect(x - s, y - s, x + s, y + s, fill: white, stroke: col + 1.0pt)
  rect(x - s, y, x + s, y + s, fill: black, stroke: none)
  rect(x - s, y - s, x + s, y + s, fill: none, stroke: col + 1.0pt)
}
#let star(x, y, s: 6.2, col: red) = {
  // 六角星形（实心）
  ln(((x, y - s), (x + s * 0.35, y - s * 0.35), (x + s, y - s * 0.2), (x + s * 0.45, y + s * 0.2),
      (x + s * 0.7, y + s * 0.9), (x, y + s * 0.45), (x - s * 0.7, y + s * 0.9),
      (x - s * 0.45, y + s * 0.2), (x - s, y - s * 0.2), (x - s * 0.35, y - s * 0.35)),
     close: true, fill: col, stroke: col + 0.6pt)
}
#let plus(x, y, s: 5.6, col: teal) = {
  draw.line(P(x - s, y), P(x + s, y), stroke: col + 2.4pt)
  draw.line(P(x, y - s), P(x, y + s), stroke: col + 2.4pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 83
  let x1 = 632
  let y0 = 22
  let y1 = 435
  let X(v) = x0 + (v - 75) / 275 * (x1 - x0)
  let Y(v) = y1 - v / 12 * (y1 - y0)

  // 坐标框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: black + 1.5pt)
  for k in range(0, 6) {
    let v = 100 + k * 50
    let xx = X(v)
    draw.line(P(xx, y1), P(xx, y1 - 8), stroke: black + 1.2pt)
    draw.line(P(xx, y0), P(xx, y0 + 8), stroke: black + 1.2pt)
    txt(xx, y1 + 22, str(v), size: 7.2pt)
  }
  for k in range(0, 7) {
    let yy = Y(k * 2)
    draw.line(P(x0, yy), P(x0 + 8, yy), stroke: black + 1.2pt)
    draw.line(P(x1, yy), P(x1 - 8, yy), stroke: black + 1.2pt)
    txt(x0 - 9, yy, str(k * 2), size: 7.2pt, anchor: "east")
  }
  txt((x0 + x1) / 2, y1 + 40, [屈服强度（MPa）], size: 7.7pt)
  txt(30, (y0 + y1) / 2, [杯突指数 I.E.（mm）], size: 7.7pt, rot: -90deg)

  // 顶部图例
  circ(338, 38, 6.0, fill: red, stroke: red + 1.0pt)
  txt(350, 38, [AZMX1110（本研究）], size: 6.6pt, anchor: "west")
  circ(338, 62, 6.0, fill: blue, stroke: blue + 1.0pt)
  txt(350, 62, [AZ31（基准）], size: 6.6pt, anchor: "west")

  // ---------- 红色包络/拟合曲线 ----------
  let fit = ((112, 10.5), (118, 9.3), (126, 8.0), (135, 6.9), (143, 5.6), (152, 4.8),
             (162, 4.15), (172, 3.75), (182, 3.4), (198, 3.1), (215, 2.85), (235, 2.65),
             (252, 2.52), (275, 2.42), (300, 2.36), (312, 2.33))
  for i in range(0, fit.len() - 1) {
    let a = fit.at(i)
    let b = fit.at(i + 1)
    draw.line(P(X(a.at(0)), Y(a.at(1))), P(X(b.at(0)), Y(b.at(1))), stroke: red + 1.5pt)
  }

  // ---------- AZ31 基准（蓝实心圆） ----------
  for p in ((173, 3.15), (180, 3.15), (192, 3.25), (196, 3.3)) {
    circ(X(p.at(0)), Y(p.at(1)), 6.0, fill: blue, stroke: blue + 1.0pt)
  }
  // AZMX1110 本工作（红实心圆 + 箭头）
  circ(X(162), Y(8.1), 7.2, fill: red, stroke: red + 1.0pt)
  circ(X(180), Y(8.1), 7.2, fill: red, stroke: red + 1.0pt)
  // 红色水平箭头（BH 处理路径）
  draw.line(P(X(140), Y(7.8)), P(X(235), Y(7.8)), stroke: red + 1.6pt)
  ln(((X(235), Y(7.8)), (X(226), Y(7.5)), (X(226), Y(8.1))), fill: red, stroke: none)
  txt(X(204), Y(8.55), [BH], size: 7.2pt)
  draw.line(P(X(204), Y(8.35)), P(X(186), Y(8.12)), stroke: black + 1.2pt)
  ln(((X(186), Y(8.12)), (X(193), Y(8.12)), (X(192), Y(8.2))), fill: black, stroke: none)
  txt(X(150), Y(7.0), [T6], size: 6.9pt)
  draw.line(P(X(155), Y(7.15)), P(X(162), Y(8.0)), stroke: black + 1.2pt)
  // 蓝箭头（AZ31 的 BH）
  txt(X(174), Y(2.25), [BH], size: 6.9pt)
  draw.line(P(X(178), Y(2.5)), P(X(180), Y(3.1)), stroke: blue + 1.5pt)
  ln(((X(180), Y(3.1)), (X(176), Y(3.0)), (X(181), Y(2.92))), fill: blue, stroke: none)
  draw.line(P(X(160), Y(7.6)), P(X(190), Y(7.6)), stroke: red + 1.0pt)

  // ---------- 各系数据点 ----------
  // AZ31 空心黑方块
  for p in ((110, 4.9), (118, 8.1), (122, 4.3), (128, 8.3), (131, 4.3), (140, 8.6),
            (150, 8.7), (165, 7.4), (168, 3.2), (175, 3.2), (185, 3.9), (186, 4.0),
            (205, 6.4), (210, 3.9), (218, 4.8), (230, 3.8), (240, 3.1), (244, 2.9),
            (252, 2.7), (260, 2.8), (262, 2.4), (262, 4.0), (232, 5.3), (212, 3.0)) {
    sq(X(p.at(0)), Y(p.at(1)))
  }
  // AZ61 空心蓝圆
  for p in ((115, 7.6), (128, 6.4), (130, 7.9), (135, 7.4), (142, 8.0), (147, 6.0),
            (150, 7.3), (158, 5.1), (162, 4.7), (165, 4.7), (172, 3.3), (174, 3.3),
            (195, 5.2), (200, 4.4), (205, 3.7), (160, 6.3)) {
    circ(X(p.at(0)), Y(p.at(1)), 4.6, fill: white, stroke: blue + 1.0pt)
  }
  // ZE20 红空心左上三角
  for p in ((105, 8.6), (108, 8.8), (112, 8.5), (155, 8.0), (195, 4.2)) {
    tri-l(X(p.at(0)), Y(p.at(1)), s: 5.6, fill: white, stroke: red + 1.1pt)
  }
  // ZW20 绿空心倒三角
  for p in ((90, 7.4), (120, 7.9), (125, 9.2)) {
    tri-b(X(p.at(0)), Y(p.at(1)), s: 5.6, fill: white, stroke: green + 1.1pt)
  }
  // ZX20 红空心左三角
  for p in ((183, 6.1),) {
    tri-l(X(p.at(0)), Y(p.at(1)), s: 5.6, fill: white, stroke: red + 1.1pt)
  }
  // ZW41 橙空心右三角
  for p in ((92, 5.6), (95, 6.3), (98, 6.5), (100, 7.4), (102, 6.6)) {
    tri-r(X(p.at(0)), Y(p.at(1)), s: 5.6, fill: white, stroke: orange + 1.1pt)
  }
  // ZK60 红空心圆
  circ(X(250), Y(1.7), 5.6, fill: white, stroke: red + 1.1pt)
  // ZKX600 紫空心菱形
  for p in ((110, 7.9), (220, 5.1)) {
    dia(X(p.at(0)), Y(p.at(1)), s: 6.0, fill: white, stroke: purple + 1.1pt)
  }
  // ZMA611 黑实心方块
  for p in ((185, 3.9), (310, 2.3)) {
    sq(X(p.at(0)), Y(p.at(1)), s: 4.6, fill: black, stroke: black + 0.8pt)
  }
  // WE43 橙实心圆
  for p in ((150, 4.4), (245, 1.7)) {
    circ(X(p.at(0)), Y(p.at(1)), 5.8, fill: orange, stroke: orange + 1.0pt)
  }
  // GZ21, GZ31 蓝实心上三角
  for p in ((118, 6.7), (123, 7.4)) {
    tri-t(X(p.at(0)), Y(p.at(1)), s: 5.8, fill: blue, stroke: blue + 1.0pt)
  }
  // Mg-8.5Li-1Zn 绿实心倒三角
  tri-b(X(110), Y(8.8), s: 5.8, fill: green, stroke: green + 1.0pt)
  // XKZ100 [7] 半填充圆
  half-c(X(165), Y(3.2), r: 4.6, col: black)
  // AZMX1000 [15] 红空心菱形
  for p in ((104, 8.8), (130, 8.8), (160, 7.9)) {
    dia(X(p.at(0)), Y(p.at(1)), s: 6.2, fill: white, stroke: red + 1.1pt)
  }
  // ZX40 [18] 黑实心圆
  circ(X(212), Y(8.1), 5.2, fill: black, stroke: black + 0.8pt)
  // ZAX400 [18] 黑实心菱形
  dia(X(195), Y(8.0), s: 5.8, fill: black, stroke: black + 0.8pt)
  // ZWX400 [18] 黑实心左三角
  tri-l(X(152), Y(7.7), s: 5.8, fill: black, stroke: black + 0.8pt)
  // ZCX400 [18] 黑实心右三角
  tri-r(X(133), Y(7.8), s: 5.8, fill: black, stroke: black + 0.8pt)
  // AZMX3110 [19] 半填充方块
  for p in ((180, 7.5), (245, 7.7)) {
    half-sq(X(p.at(0)), Y(p.at(1)), s: 5.4)
  }
  // AI5052 青色加号
  plus(X(79), Y(7.2), s: 5.6, col: teal)
  // AI6016 红色星形
  star(X(103), Y(8.8), s: 6.2, col: red)

  // ==================== 底部图例 ====================
  let ly = (512, 534, 556, 578, 600, 622, 644, 666)
  let lx1 = 118
  let lx2 = 292
  let lx3 = 470
  let lx4 = 588
  // 第一列
  sq(lx1, ly.at(0)); txt(lx1 + 18, ly.at(0), [AZ31], size: 6.1pt, anchor: "west")
  circ(lx1, ly.at(1), 4.6, fill: white, stroke: blue + 1.0pt); txt(lx1 + 18, ly.at(1), [AZ61], size: 6.1pt, anchor: "west")
  tri-l(lx1, ly.at(2), s: 5.6, fill: white, stroke: red + 1.1pt); txt(lx1 + 18, ly.at(2), [ZE20], size: 6.1pt, anchor: "west")
  tri-b(lx1, ly.at(3), s: 5.6, fill: white, stroke: green + 1.1pt); txt(lx1 + 18, ly.at(3), [ZW20], size: 6.1pt, anchor: "west")
  tri-l(lx1, ly.at(4), s: 5.6, fill: white, stroke: red + 1.1pt); txt(lx1 + 18, ly.at(4), [ZX20], size: 6.1pt, anchor: "west")
  tri-r(lx1, ly.at(5), s: 5.6, fill: white, stroke: orange + 1.1pt); txt(lx1 + 18, ly.at(5), [ZW41], size: 6.1pt, anchor: "west")
  circ(lx1, ly.at(6), 5.6, fill: white, stroke: red + 1.1pt); txt(lx1 + 18, ly.at(6), [ZK60], size: 6.1pt, anchor: "west")

  // 第二列
  dia(lx2, ly.at(0), s: 6.0, fill: white, stroke: purple + 1.1pt); txt(lx2 + 18, ly.at(0), [ZKX600], size: 6.1pt, anchor: "west")
  sq(lx2, ly.at(1), s: 4.6, fill: black, stroke: black + 0.8pt); txt(lx2 + 18, ly.at(1), [ZMA611], size: 6.1pt, anchor: "west")
  circ(lx2, ly.at(2), 5.8, fill: orange, stroke: orange + 1.0pt); txt(lx2 + 18, ly.at(2), [WE43], size: 6.1pt, anchor: "west")
  tri-t(lx2, ly.at(3), s: 5.8, fill: blue, stroke: blue + 1.0pt); txt(lx2 + 18, ly.at(3), [GZ21, GZ31], size: 6.1pt, anchor: "west")
  tri-b(lx2, ly.at(4), s: 5.8, fill: green, stroke: green + 1.0pt); txt(lx2 + 18, ly.at(4), [Mg-8.5Li-1Zn], size: 6.1pt, anchor: "west")
  half-c(lx2, ly.at(5), r: 4.6, col: black); txt(lx2 + 18, ly.at(5), [XKZ100 [7]], size: 6.1pt, anchor: "west")
  dia(lx2, ly.at(6), s: 6.2, fill: white, stroke: red + 1.1pt); txt(lx2 + 18, ly.at(6), [AZMX1000 [15]], size: 6.1pt, anchor: "west")

  // 第三列
  circ(lx3, ly.at(0), 5.2, fill: black, stroke: black + 0.8pt); txt(lx3 + 18, ly.at(0), [ZX40 [18]], size: 6.1pt, anchor: "west")
  dia(lx3, ly.at(1), s: 5.8, fill: black, stroke: black + 0.8pt); txt(lx3 + 18, ly.at(1), [ZAX400 [18]], size: 6.1pt, anchor: "west")
  tri-l(lx3, ly.at(2), s: 5.8, fill: black, stroke: black + 0.8pt); txt(lx3 + 18, ly.at(2), [ZWX400 [18]], size: 6.1pt, anchor: "west")
  tri-r(lx3, ly.at(3), s: 5.8, fill: black, stroke: black + 0.8pt); txt(lx3 + 18, ly.at(3), [ZCX400 [18]], size: 6.1pt, anchor: "west")
  half-sq(lx3, ly.at(4), s: 5.4); txt(lx3 + 18, ly.at(4), [AZMX3110 [19]], size: 6.1pt, anchor: "west")

  // 第四列
  plus(lx4, ly.at(1), s: 5.6, col: teal);   txt(lx4 + 18, ly.at(1), [Al5052], size: 6.1pt, anchor: "west")
  star(lx4, ly.at(2), s: 6.2, col: red);   txt(lx4 + 18, ly.at(2), [Al6016], size: 6.1pt, anchor: "west")
})
