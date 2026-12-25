// 图 16.7 差分与单端信号线上的滤波电路：(a) 差分 Cx + 共模电感 + Cy；(b) 单端 L + C
#import "./_kit.typ": *
#fig(912, 628, 13.0, u => {
  let dk = rgb("#222222")
  // ---------- 左上 (a) 差分 ----------
  let y1 = 64.0
  let y2 = 96.0
  let yg = 140.0
  txt(u, 8, y1, "S+", size: 8pt, anchor: "left")
  txt(u, 8, y2, "S-", size: 8pt, anchor: "left")
  txt(u, 8, yg, "GND", size: 8pt, anchor: "left")
  ln(u, (56, y1), (200, y1), stroke: 0.9pt + dk)
  ln(u, (200, y1), (356, y1), stroke: 0.9pt + dk)
  ln(u, (56, y2), (200, y2), stroke: 0.9pt + dk)
  ln(u, (200, y2), (356, y2), stroke: 0.9pt + dk)
  ln(u, (56, yg), (356, yg), stroke: 0.9pt + dk)
  // Cx 跨接 S+/S-
  circ(u, 78, y1, 3.2, fill: dk)
  circ(u, 78, y2, 3.2, fill: dk)
  ln(u, (78, y1), (78, y1 + 14), stroke: 0.8pt + dk)
  ln(u, (68, y1 + 14), (88, y1 + 14), stroke: 1.3pt + dk)
  ln(u, (68, y1 + 20), (88, y1 + 20), stroke: 1.3pt + dk)
  ln(u, (78, y1 + 20), (78, y2), stroke: 0.8pt + dk)
  txt(u, 92, y1 + 16, "$C_x$", size: 8pt, anchor: "left")
  // 电感 L+
  ln(u, (104, y1), (128, y1), stroke: 0.9pt + dk)
  rect(u, 128, y1 - 10, 176, y1 + 4, fill: dk, stroke: 0.5pt + dk)
  txt(u, 152, y1 - 22, "$L_+$", size: 8pt)
  ln(u, (176, y1), (230, y1), stroke: 0.9pt + dk)
  // 电感 L-
  ln(u, (104, y2), (128, y2), stroke: 0.9pt + dk)
  rect(u, 128, y2 - 4, 176, y2 + 10, fill: dk, stroke: 0.5pt + dk)
  txt(u, 152, y2 + 26, "$L_-$", size: 8pt)
  ln(u, (176, y2), (230, y2), stroke: 0.9pt + dk)
  // Cy 到地
  for (x, lab, yy) in ((210, "$C_(y+)$", y1), (250, "$C_(y-)$", y2)) {
    circ(u, x, yy, 3.2, fill: dk)
    ln(u, (x, yy), (x, yg - 18), stroke: 0.8pt + dk)
    ln(u, (x - 10, yg - 18), (x + 10, yg - 18), stroke: 1.3pt + dk)
    ln(u, (x - 10, yg - 12), (x + 10, yg - 12), stroke: 1.3pt + dk)
    ln(u, (x, yg - 12), (x, yg), stroke: 0.8pt + dk)
    txt(u, x + 12, yg - 12, lab, size: 7pt, anchor: "left")
  }
  circ(u, 210, yg, 3.2, fill: dk)
  circ(u, 250, yg, 3.2, fill: dk)
  // 地符号
  ln(u, (56, yg), (56, yg + 6), stroke: 0.8pt + dk)
  ln(u, (46, yg + 6), (66, yg + 6), stroke: 0.9pt + dk)
  ln(u, (50, yg + 11), (62, yg + 11), stroke: 0.9pt + dk)
  ln(u, (54, yg + 16), (58, yg + 16), stroke: 0.9pt + dk)
  txt(u, 208, yg + 26, "(a)", size: 8pt)

  // ---------- 右上 (a 的单端对应) 单端 L + C ----------
  let sy = 96.0
  let sg = 140.0
  txt(u, 282, sy, "信号", size: 8pt, anchor: "left")
  txt(u, 282, sg, "GND", size: 8pt, anchor: "left")
  ln(u, (326, sy), (352, sy), stroke: 0.9pt + dk)
  rect(u, 352, sy - 8, 402, sy + 8, fill: dk, stroke: 0.5pt + dk)
  txt(u, 377, sy - 20, "$L$", size: 8pt)
  ln(u, (402, sy), (430, sy), stroke: 0.9pt + dk)
  circ(u, 430, sy, 3.2, fill: dk)
  ln(u, (430, sy), (430, sg - 16), stroke: 0.8pt + dk)
  ln(u, (420, sg - 16), (440, sg - 16), stroke: 1.3pt + dk)
  ln(u, (420, sg - 10), (440, sg - 10), stroke: 1.3pt + dk)
  ln(u, (430, sg - 10), (430, sg), stroke: 0.8pt + dk)
  txt(u, 444, sg - 12, "$C$", size: 8pt, anchor: "left")
  ln(u, (430, sy), (444, sy), stroke: 0.9pt + dk)
  ln(u, (326, sg), (444, sg), stroke: 0.9pt + dk)
  ln(u, (326, sg), (326, sg + 6), stroke: 0.8pt + dk)
  ln(u, (316, sg + 6), (336, sg + 6), stroke: 0.9pt + dk)
  ln(u, (320, sg + 11), (332, sg + 11), stroke: 0.9pt + dk)
  ln(u, (324, sg + 16), (328, sg + 16), stroke: 0.9pt + dk)

  // ---------- 左下：另一种差分配置（Cy- 跨接 S- 到地） ----------
  let ly1 = 288.0
  let ly2 = 320.0
  let lyg = 364.0
  txt(u, 8, ly1, "S+", size: 8pt, anchor: "left")
  txt(u, 8, ly2, "S-", size: 8pt, anchor: "left")
  txt(u, 8, lyg, "GND", size: 8pt, anchor: "left")
  ln(u, (56, ly1), (352, ly1), stroke: 0.9pt + dk)
  ln(u, (56, ly2), (352, ly2), stroke: 0.9pt + dk)
  ln(u, (56, lyg), (352, lyg), stroke: 0.9pt + dk)
  // Cx
  circ(u, 78, ly1, 3.2, fill: dk)
  circ(u, 78, ly2, 3.2, fill: dk)
  ln(u, (78, ly1), (78, ly1 + 10), stroke: 0.8pt + dk)
  ln(u, (68, ly1 + 10), (88, ly1 + 10), stroke: 1.3pt + dk)
  ln(u, (68, ly1 + 16), (88, ly1 + 16), stroke: 1.3pt + dk)
  ln(u, (78, ly1 + 16), (78, ly2), stroke: 0.8pt + dk)
  txt(u, 92, ly1 + 12, "$C_x$", size: 8pt, anchor: "left")
  // L+
  ln(u, (104, ly1), (128, ly1), stroke: 0.9pt + dk)
  rect(u, 128, ly1 - 12, 172, ly1 + 2, fill: dk, stroke: 0.5pt + dk)
  txt(u, 150, ly1 - 22, "$L_+$", size: 8pt)
  ln(u, (172, ly1), (220, ly1), stroke: 0.9pt + dk)
  // Cy- 到地
  ln(u, (210, ly2), (210, lyg - 20), stroke: 0.8pt + dk)
  ln(u, (200, lyg - 20), (220, lyg - 20), stroke: 1.3pt + dk)
  ln(u, (200, lyg - 14), (220, lyg - 14), stroke: 1.3pt + dk)
  ln(u, (210, lyg - 14), (210, lyg), stroke: 0.8pt + dk)
  circ(u, 210, ly2, 3.2, fill: dk)
  circ(u, 210, lyg, 3.2, fill: dk)
  txt(u, 224, lyg - 14, "$C_(y-)$", size: 7pt, anchor: "left")
  // 地符号
  ln(u, (56, lyg), (56, lyg + 6), stroke: 0.8pt + dk)
  ln(u, (46, lyg + 6), (66, lyg + 6), stroke: 0.9pt + dk)
  ln(u, (50, lyg + 11), (62, lyg + 11), stroke: 0.9pt + dk)
  ln(u, (54, lyg + 16), (58, lyg + 16), stroke: 0.9pt + dk)

  // 右下（单端：L 与 GND 上 L）
  let ry = 320.0
  let rg = 364.0
  txt(u, 282, ry, "信号", size: 8pt, anchor: "left")
  txt(u, 282, rg, "GND", size: 8pt, anchor: "left")
  ln(u, (326, ry), (352, ry), stroke: 0.9pt + dk)
  rect(u, 352, ry - 8, 402, ry + 8, fill: dk, stroke: 0.5pt + dk)
  txt(u, 377, ry - 20, "$L$", size: 8pt)
  ln(u, (402, ry), (434, ry), stroke: 0.9pt + dk)
  circ(u, 434, ry, 3.2, fill: dk)
  ln(u, (434, ry), (434, rg - 16), stroke: 0.8pt + dk)
  ln(u, (424, rg - 16), (444, rg - 16), stroke: 1.3pt + dk)
  ln(u, (424, rg - 10), (444, rg - 10), stroke: 1.3pt + dk)
  ln(u, (434, rg - 10), (434, rg), stroke: 0.8pt + dk)
  txt(u, 448, rg - 12, "$C$", size: 8pt, anchor: "left")
  // GND 线上电感
  ln(u, (326, rg), (352, rg), stroke: 0.9pt + dk)
  rect(u, 352, rg - 6, 402, rg + 8, fill: dk, stroke: 0.5pt + dk)
  txt(u, 377, rg + 24, "$L$", size: 8pt)
  ln(u, (402, rg), (444, rg), stroke: 0.9pt + dk)
  ln(u, (326, rg), (326, rg + 6), stroke: 0.8pt + dk)
  ln(u, (316, rg + 6), (336, rg + 6), stroke: 0.9pt + dk)
  ln(u, (320, rg + 11), (332, rg + 11), stroke: 0.9pt + dk)
  ln(u, (324, rg + 16), (328, rg + 16), stroke: 0.9pt + dk)
})
