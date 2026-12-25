// ============================================================
// 图 8.2：2013–2018 年逐月容量因子（CF%）与平均值
// 原图 881×391 px；6 条灰色年份曲线 + 1 条黑色平均曲线
// 说明：年份曲线按总体季节走势作矢量近似，平均曲线按原图量取
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.10cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 881
#let H = 391

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let x0 = 44.0
  let x1 = 732.0
  let y0 = 348.0
  let y1 = 12.0
  let ky = (y0 - y1) / 100.0
  // 横向网格与 y 轴 0–100，每 20
  for i in range(0, 6) {
    let y = y0 - i * 20 * ky
    seg(38, y, 735, y, col: rgb("#e2e2e2"), w: 0.6pt)
    txt(30, y, str(i * 20), size: 8pt, fill: ink, anchor: "east")
  }
  let months = ("1月", "2月", "3月", "4月", "5月", "6月", "7月", "8月", "9月", "10月", "11月", "12月")
  for i in range(0, 12) {
    let x = x0 + i * (x1 - x0) / 11.5
    txt(x, y0 + 14, months.at(i), size: 7.8pt, fill: ink)
  }
  seg(x0, y0, x1, y0, col: ink, w: 0.8pt)

  // 平均值（按原图逐段量取）
  let avg = (55, 52, 47, 42, 37, 31, 26, 22, 18, 16, 14, 15, 18, 24, 33, 43, 53, 63, 72, 79, 83, 85, 84, 82, 78, 74, 70, 66, 61, 56)
  let aps = ()
  for i in range(avg.len()) {
    aps.push((x0 + i / (avg.len() - 1) * (x1 - x0), y0 - avg.at(i) * ky))
  }
  // 各年份曲线（叠加各自偏移与扰动）
  let cols = (rgb("#bdbdbd"), rgb("#8c8c8c"), rgb("#7f7f7f"), rgb("#a6a6a6"), rgb("#c8c8c8"), rgb("#b4b4b4"))
  let dashes = ("dashed", none, "dotted", none, none, "dashed")
  let offs = (-2, 2, -4, 1, 4, -1)
  for j in range(6) {
    let pts = ()
    for i in range(avg.len()) {
      let t = i / (avg.len() - 1)
      let u = i * 1.0
      let wv = calc.sin(u * 0.9 + j * 1.7) * 2.2 + calc.sin(u * 2.1 + j) * 1.4
      let val = calc.clamp(avg.at(i) + offs.at(j) + wv, 5, 92)
      pts.push((x0 + t * (x1 - x0), y0 - val * ky))
    }
    pline(pts, col: cols.at(j), w: 1.5pt, dash: dashes.at(j))
  }
  pline(aps, col: rgb("#111111"), w: 2.8pt)

  // 图例
  let lg = (("2013", cols.at(0), "dashed"), ("2014", cols.at(1), none), ("2015", cols.at(2), "dotted"), ("2016", cols.at(3), none), ("2017", cols.at(4), none), ("2018", cols.at(5), "dashed"))
  for i in range(6) {
    let (lab, col, dash) = lg.at(i)
    let y = 106 + i * 28
    seg(750, y, 790, y, col: col, w: 1.6pt, dash: dash)
    txt(798, y, lab, size: 8pt, fill: ink, anchor: "west")
  }
  seg(750, 272, 790, 272, col: rgb("#111111"), w: 2.8pt)
  txt(798, 272, "Average", size: 8pt, fill: ink, anchor: "west")
})
