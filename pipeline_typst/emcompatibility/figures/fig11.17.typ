// 图 11.17 不同介质类型 MLCC 的电容随直流偏压变化
// 上：C0G/X7R/X5R/Z5U/Y5V；下：X5R 不同封装尺寸
#import "./_kit.typ": *
#fig(512, 570, 11.5, u => {
  let c = (rgb("#1f4e9c"), rgb("#e0a020"), rgb("#7a7a7a"), rgb("#2e8b57"), rgb("#6a3d9a"))
  // ---------- 上图 ----------
  let x0 = 42.0
  let y0 = 244.0
  let x1 = 500.0
  let y1 = 38.0
  rect(u, x0, y1, x1, y0, stroke: 0.5pt + rgb("#888888"))
  for (i, lab) in ((0, "10"), (1, "0"), (2, "-10"), (3, "-20"), (4, "-30"), (5, "-40"), (6, "-50"), (7, "-60"), (8, "-70"), (9, "-80"), (10, "-90")) {
    let y = y1 + i * (y0 - y1) / 10.0
    ln(u, (x0, y), (x1, y), stroke: 0.3pt + rgb("#d8d8d8"))
    txt(u, x0 - 5, y, lab, size: 5.5pt, anchor: "right")
  }
  for i in range(0, 6) {
    let x = x0 + i * (x1 - x0) / 5.0
    ln(u, (x, y1), (x, y0), stroke: 0.3pt + rgb("#d8d8d8"))
    txt(u, x, y0 + 12, str(i * 20), size: 5.5pt)
  }
  txt(u, 20, 140, "电容变化[%]", size: 6pt, angle: 90deg)
  txt(u, 270, 264, "直流电压 $V \\/ V_\"norm\"$ [%]", size: 6pt)
  // 曲线（按 DC 偏压）
  let curvev(pts, col, label, lx_pos, ly_pos) = {
    curve(u, pts, stroke: 1.1pt + col)
    txt(u, lx_pos, ly_pos, label, size: 6pt, fill: col, anchor: "left")
  }
  curvev(((42, 38), (120, 40), (200, 46), (300, 56), (400, 70), (500, 86)), c.at(0), "C0G", 462, 44)
  curvev(((42, 38), (120, 42), (200, 50), (300, 62), (400, 78), (500, 96)), c.at(1), "X7R", 462, 60)
  curvev(((42, 38), (120, 44), (200, 54), (300, 74), (400, 108), (500, 146)), c.at(2), "X5R", 462, 104)
  curvev(((42, 38), (120, 46), (200, 60), (300, 88), (400, 132), (500, 188)), c.at(3), "Z5U", 462, 176)
  curvev(((42, 38), (120, 48), (200, 64), (300, 96), (400, 152), (500, 214)), c.at(4), "Y5V", 462, 210)

  // ---------- 下图 ----------
  let bx0 = 42.0
  let by0 = 540.0
  let bx1 = 500.0
  let by1 = 320.0
  rect(u, bx0, by1, bx1, by0, stroke: 0.5pt + rgb("#888888"))
  for (i, lab) in ((0, "10"), (1, "0"), (2, "-10"), (3, "-20"), (4, "-30"), (5, "-40"), (6, "-50"), (7, "-60"), (8, "-70"), (9, "-80"), (10, "-90")) {
    let y = by1 + i * (by0 - by1) / 10.0
    ln(u, (bx0, y), (bx1, y), stroke: 0.3pt + rgb("#d8d8d8"))
    txt(u, bx0 - 5, y, lab, size: 5.5pt, anchor: "right")
  }
  for i in range(0, 6) {
    let x = bx0 + i * (bx1 - bx0) / 5.0
    ln(u, (x, by1), (x, by0), stroke: 0.3pt + rgb("#d8d8d8"))
    txt(u, x, by0 + 12, str(i * 20), size: 5.5pt)
  }
  txt(u, 20, 430, "电容变化[%]", size: 6pt, angle: 90deg)
  txt(u, 270, 560, "直流电压 $V \\/ V_\"norm\"$ [%]", size: 6pt)
  // 三条曲线
  curve(u, ((42, 320), (140, 326), (240, 346), (340, 384), (420, 426), (500, 460)), stroke: 1.1pt + c.at(0))
  curve(u, ((42, 320), (140, 330), (220, 352), (320, 398), (420, 446), (500, 480)), stroke: 1.1pt + c.at(1))
  curve(u, ((42, 320), (100, 330), (150, 362), (200, 420), (260, 472), (340, 508), (500, 528)), stroke: 1.1pt + c.at(2))
  txt(u, 340, 360, "X5R, 1206, 16V", size: 6pt, fill: c.at(0), anchor: "left")
  txt(u, 340, 412, "X5R, 0805, 16V", size: 6pt, fill: c.at(1), anchor: "left")
  txt(u, 340, 512, "X5R, 0603, 16V", size: 6pt, fill: c.at(2), anchor: "left")
})
