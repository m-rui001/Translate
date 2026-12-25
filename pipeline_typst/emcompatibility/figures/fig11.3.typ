// 图 11.3 传输线/回路的集总参数等效电路
// (a) 分成两半的 T 型等效（R/2、L_loop/2、C/2）
#import "./_kit.typ": *
#fig(732, 612, 11.5, u => {
  // ============ 上半部分 (a) ============
  let ytop = 132.0
  let ybot = 235.0
  let xa = 42.0
  let xb = 695.0
  let xl = 180.0
  let xr = 545.0
  // 上支路：R/2 与 L_loop/2
  ln(u, (xa, ytop), (xl - 42, ytop), stroke: 0.9pt + ink)
  rect(u, xl - 42, ytop - 14, xl + 48, ytop + 14, fill: white, stroke: 0.9pt + ink)
  ln(u, (xl + 48, ytop), (xl + 120, ytop), stroke: 0.9pt + ink)
  rect(u, xl + 120, ytop - 14, xl + 200, ytop + 14, fill: ink, stroke: 0.9pt + ink)
  ln(u, (xl + 200, ytop), (xr + 30, ytop), stroke: 0.9pt + ink)
  // 下支路
  ln(u, (xa, ybot), (xl - 42, ybot), stroke: 0.9pt + ink)
  rect(u, xl - 42, ybot - 14, xl + 48, ybot + 14, fill: white, stroke: 0.9pt + ink)
  ln(u, (xl + 48, ybot), (xl + 120, ybot), stroke: 0.9pt + ink)
  rect(u, xl + 120, ybot - 14, xl + 200, ybot + 14, fill: ink, stroke: 0.9pt + ink)
  ln(u, (xl + 200, ybot), (xr + 30, ybot), stroke: 0.9pt + ink)
  // 左右电容支路
  // 左 C/2
  ln(u, (xl, ytop), (xl, ytop + 28), stroke: 0.9pt + ink)
  ln(u, (xl - 20, ytop + 28), (xl + 20, ytop + 28), stroke: 1.2pt + ink)
  ln(u, (xl - 20, ytop + 38), (xl + 20, ytop + 38), stroke: 1.2pt + ink)
  ln(u, (xl, ytop + 38), (xl, ybot), stroke: 0.9pt + ink)
  txt(u, xl + 30, ytop + 42, "$C \\/ 2$", size: 9pt, anchor: "left")
  // 右 C/2
  ln(u, (xr, ytop), (xr, ytop + 28), stroke: 0.9pt + ink)
  ln(u, (xr - 20, ytop + 28), (xr + 20, ytop + 28), stroke: 1.2pt + ink)
  ln(u, (xr - 20, ytop + 38), (xr + 20, ytop + 38), stroke: 1.2pt + ink)
  ln(u, (xr, ytop + 38), (xr, ybot), stroke: 0.9pt + ink)
  txt(u, xr + 30, ytop + 42, "$C \\/ 2$", size: 9pt, anchor: "left")
  // 节点黑点
  for p in ((xl, ytop), (xl, ybot), (xr, ytop), (xr, ybot)) {
    circ(u, p.at(0), p.at(1), 4.2, fill: ink)
  }
  // 元件标注
  txt(u, xl + 3, ytop - 26, "$R \\/ 2$", size: 9pt)
  txt(u, xl + 160, ytop - 26, "$L_\"loop\" \\/ 2$", size: 9pt)
  txt(u, xl + 3, ybot + 30, "$R \\/ 2$", size: 9pt)
  txt(u, xl + 160, ybot + 30, "$L_\"loop\" \\/ 2$", size: 9pt)
  txt(u, 375, 270, "(a)", size: 9pt)

  // ============ 下半部分 ============
  let y1 = 405.0
  let y2 = 520.0
  let x0 = 44.0
  let x1 = 700.0
  // 上支路两段，中间节点
  let segs = ((x0 + 20, 128), (226, 340), (442, 548), (600, 690))
  // 上支路：R/4, L/4, 节点, R/4, L/4
  ln(u, (x0, y1), (x0 + 30, y1), stroke: 0.9pt + ink)
  rect(u, x0 + 30, y1 - 14, x0 + 108, y1 + 14, fill: white, stroke: 0.9pt + ink)
  ln(u, (x0 + 108, y1), (x0 + 128, y1), stroke: 0.9pt + ink)
  rect(u, x0 + 128, y1 - 14, x0 + 210, y1 + 14, fill: ink, stroke: 0.9pt + ink)
  ln(u, (x0 + 210, y1), (350, y1), stroke: 0.9pt + ink)
  rect(u, 350, y1 - 14, 430, y1 + 14, fill: white, stroke: 0.9pt + ink)
  ln(u, (430, y1), (452, y1), stroke: 0.9pt + ink)
  rect(u, 452, y1 - 14, 534, y1 + 14, fill: ink, stroke: 0.9pt + ink)
  ln(u, (534, y1), (x1 - 18, y1), stroke: 0.9pt + ink)
  // 下支路
  ln(u, (x0, y2), (x0 + 30, y2), stroke: 0.9pt + ink)
  rect(u, x0 + 30, y2 - 14, x0 + 108, y2 + 14, fill: white, stroke: 0.9pt + ink)
  ln(u, (x0 + 108, y2), (x0 + 128, y2), stroke: 0.9pt + ink)
  rect(u, x0 + 128, y2 - 14, x0 + 210, y2 + 14, fill: ink, stroke: 0.9pt + ink)
  ln(u, (x0 + 210, y2), (350, y2), stroke: 0.9pt + ink)
  rect(u, 350, y2 - 14, 430, y2 + 14, fill: white, stroke: 0.9pt + ink)
  ln(u, (430, y2), (452, y2), stroke: 0.9pt + ink)
  rect(u, 452, y2 - 14, 534, y2 + 14, fill: ink, stroke: 0.9pt + ink)
  ln(u, (534, y2), (x1 - 18, y2), stroke: 0.9pt + ink)
  // 中间电容 C
  circ(u, 392, y1, 4.2, fill: ink)
  circ(u, 392, y2, 4.2, fill: ink)
  ln(u, (392, y1 + 4), (392, y1 + 40), stroke: 0.9pt + ink)
  ln(u, (372, y1 + 40), (412, y1 + 40), stroke: 1.3pt + ink)
  ln(u, (372, y1 + 50), (412, y1 + 50), stroke: 1.3pt + ink)
  ln(u, (392, y1 + 50), (392, y2 - 4), stroke: 0.9pt + ink)
  txt(u, 392, y1 + 18, "$C$", size: 9pt, anchor: "left")
  // 标注
  txt(u, 104, y1 - 26, "$R \\/ 4$", size: 9pt)
  txt(u, 226, y1 - 26, "$L_\"loop\" \\/ 4$", size: 9pt)
  txt(u, 470, y1 - 26, "$R \\/ 4$", size: 9pt)
  txt(u, 590, y1 - 26, "$L_\"loop\" \\/ 4$", size: 9pt)
  txt(u, 104, y2 + 30, "$R \\/ 4$", size: 9pt)
  txt(u, 226, y2 + 30, "$L_\"loop\" \\/ 4$", size: 9pt)
  txt(u, 470, y2 + 30, "$R \\/ 4$", size: 9pt)
  txt(u, 590, y2 + 30, "$L_\"loop\" \\/ 4$", size: 9pt)
})
