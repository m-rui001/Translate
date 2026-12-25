// 图 11.16 不同 MLCC 型号的阻抗-频率与 ESR-频率（数据手册曲线）
#import "./_kit.typ": *
#fig(582, 297, 12.0, u => {
  let cols = (rgb("#d97706"), rgb("#c0392b"), rgb("#b0105a"), rgb("#f0a868"))
  let names = ("885392005006", "885012005080", "885012005074", "885012005018")
  // ---------- 左：Impedance / Frequency ----------
  let x0 = 66.0
  let y0 = 252.0
  let x1 = 200.0
  let y1 = 62.0
  rect(u, x0, y1, x1, y0, stroke: 0.5pt + ink)
  txt(u, 130, 34, "阻抗/频率", size: 7pt)
  txt(u, 16, 160, "阻抗", size: 7pt, angle: 90deg)
  txt(u, 130, 270, "频率", size: 7pt)
  for (i, lab) in ((0, "10 k$Omega$"), (1, "1 k$Omega$"), (2, "100 $Omega$"), (3, "10 $Omega$"), (4, "1 $Omega$"), (5, "100 m$Omega$"), (6, "10 m$Omega$"), (7, "1 m$Omega$")) {
    let y = y1 + i * (y0 - y1) / 7.0
    ln(u, (x0, y), (x1, y), stroke: 0.3pt + rgb("#cfcfcf"))
    txt(u, x0 - 4, y, lab, size: 5pt, anchor: "right")
  }
  for (i, lab) in ((0, "100赫兹"), (1, "1kHz"), (2, "10kHz"), (3, "100kHz"), (4, "1兆赫"), (5, "10兆赫"), (6, "100兆赫"), (7, "1GHz"), (8, "10GHz")) {
    let x = x0 + i * (x1 - x0) / 8.0
    ln(u, (x, y1), (x, y0), stroke: 0.3pt + rgb("#dcdcdc"))
    txt(u, x, y0 + 12, lab, size: 4.2pt, angle: -50deg)
  }
  // 多条 V 形曲线
  let vshape(xbase, peak, ybase, color, wid) = {
    curve(u, ((xbase, ybase), (xbase + wid * 0.45, ybase + peak * 0.55), (xbase + wid * 0.72, ybase + peak), (xbase + wid * 0.85, ybase + peak * 0.55), (xbase + wid, ybase + peak * 0.25)), stroke: 0.9pt + color)
  }
  // 橙色（最低频、最低谷）
  curve(u, ((92, 190), (120, 152), (140, 132), (154, 140), (164, 170), (176, 110), (190, 124)), stroke: 1.0pt + cols.at(0))
  // 浅橙
  curve(u, ((78, 184), (100, 150), (112, 124), (122, 132), (130, 156), (142, 108), (156, 132)), stroke: 1.0pt + cols.at(3))
  // 品红
  curve(u, ((88, 146), (110, 118), (130, 98), (142, 110), (152, 138), (166, 86), (180, 116)), stroke: 1.0pt + cols.at(2))
  // 红色
  curve(u, ((104, 138), (122, 118), (140, 108), (150, 118), (160, 138), (170, 96), (184, 120)), stroke: 1.0pt + cols.at(1))

  // ---------- 右：ESR / Frequency ----------
  let bx0 = 300.0
  let by0 = 252.0
  let bx1 = 434.0
  let by1 = 62.0
  rect(u, bx0, by1, bx1, by0, stroke: 0.5pt + ink)
  txt(u, 364, 34, "等效串联电阻/频率", size: 7pt)
  txt(u, 250, 160, "ESR", size: 7pt, angle: 90deg)
  txt(u, 364, 270, "频率", size: 7pt)
  for (i, lab) in ((0, "100 $Omega$"), (1, "10 $Omega$"), (2, "1 $Omega$"), (3, "100 m$Omega$"), (4, "10 m$Omega$"), (5, "1 m$Omega$")) {
    let y = by1 + i * (by0 - by1) / 5.0
    ln(u, (bx0, y), (bx1, y), stroke: 0.3pt + rgb("#cfcfcf"))
    txt(u, bx0 - 4, y, lab, size: 5pt, anchor: "right")
  }
  for (i, lab) in ((0, "100赫兹"), (1, "1kHz"), (2, "10kHz"), (3, "100kHz"), (4, "1兆赫"), (5, "10兆赫"), (6, "100兆赫"), (7, "1GHz"), (8, "10GHz")) {
    let x = bx0 + i * (bx1 - bx0) / 8.0
    ln(u, (x, by1), (x, by0), stroke: 0.3pt + rgb("#dcdcdc"))
    txt(u, x, by0 + 12, lab, size: 4.2pt, angle: -50deg)
  }
  // ESR 曲线（靠右，急剧上升至高频）
  curve(u, ((328, 188), (362, 172), (386, 164), (404, 168), (414, 120), (420, 80), (424, 62)), stroke: 1.2pt + cols.at(0))
  curve(u, ((372, 196), (396, 176), (410, 148), (418, 130), (422, 108), (426, 70)), stroke: 0.9pt + cols.at(1))
  curve(u, ((356, 198), (382, 180), (400, 158), (412, 140), (418, 122), (424, 80)), stroke: 0.9pt + cols.at(2))
  curve(u, ((350, 206), (380, 184), (400, 166), (410, 152), (418, 132), (426, 88)), stroke: 0.9pt + cols.at(3))
  // 图例
  for (i, n) in names.enumerate() {
    let y = 150 + i * 18
    ln(u, (452, y), (478, y), stroke: 1.4pt + cols.at(i))
    txt(u, 482, y, n, size: 6pt, anchor: "left")
  }
})
