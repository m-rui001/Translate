// ============================================================
// 图 14.5：2010–2050 年储能平准化成本（LCOS）预测
// 原图 881×545 px；两条情景折线 + 其他研究灰色散点
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 9.90cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 545

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let x0 = 84.0
  let x1 = 854.0
  let y0 = 458.0
  let y1 = 24.0
  let ky = (y0 - y1) / 800.0
  // 网格与 y 轴 0–800，每 100
  for i in range(0, 9) {
    let y = y0 - i * 100 * ky
    seg(78, y, 862, y, col: rgb("#e2e2e2"), w: 0.6pt)
    txt(68, y, str(i * 100), size: 9.5pt, fill: ink, anchor: "east")
  }
  rtxt(28, 240, "平准化储能成本（美元/兆瓦时）", size: 12pt, fill: ink)
  seg(78, y0, 862, y0, col: ink, w: 0.8pt)
  seg(x0, y1, x0, y0, col: ink, w: 0.8pt)
  for i in range(0, 9) {
    let x = x0 + i * 5 * (x1 - x0) / 40.0
    txt(x, y0 + 18, str(2010 + i * 5), size: 9.5pt, fill: ink)
  }
  let X(yr) = x0 + (yr - 2010) * (x1 - x0) / 40.0
  let Y(v) = y0 - v * ky

  // 灰色散点（其他研究）
  let other = ((2013, 345), (2014, 345), (2015, 340), (2015.5, 365), (2017.8, 250), (2018, 605), (2018, 365), (2018, 340), (2018, 120), (2023, 90))
  for (yr, v) in other { circ(X(yr), Y(v), 7, fill: rgb("#a6a6a6")) }

  // 橙色：Schmidt et al. - Large Scale（菱形）
  let orange = rgb("#ed7d31")
  let oline = ((2015, 675), (2020, 410), (2025, 280), (2030, 205), (2035, 180), (2040, 170), (2045, 163), (2050, 158))
  let opts = oline.map(p => (X(p.at(0)), Y(p.at(1))))
  pline(opts, col: orange, w: 2.4pt)
  for (x, y) in opts {
    let s = 8.0
    draw.line((x, -(y - s)), (x + s, -y), (x, -(y + s)), (x - s, -y), close: true, fill: orange, stroke: (paint: orange, thickness: 0.5pt))
  }
  // 蓝色：Schmidt et al. - Behind-the-meter（三角形）
  let blue = rgb("#2e75b6")
  let bline = ((2015, 575), (2020, 365), (2025, 275), (2030, 230), (2035, 205), (2040, 195), (2045, 190), (2050, 185))
  let bpts = bline.map(p => (X(p.at(0)), Y(p.at(1))))
  pline(bpts, col: blue, w: 2.4pt)
  for (x, y) in bpts {
    let s = 9.0
    draw.line((x, -(y - s)), (x + s, -(y + s * 0.8)), (x - s, -(y + s * 0.8)), close: true, fill: blue, stroke: (paint: blue, thickness: 0.5pt))
  }
  // 图例
  seg(86, 510, 126, 510, col: blue, w: 2.4pt)
  txt(132, 510, "Schmidt等——表后储能", size: 9pt, fill: ink, anchor: "west")
  seg(356, 510, 396, 510, col: orange, w: 2.4pt)
  txt(402, 510, "Schmidt等——大型储能", size: 9pt, fill: ink, anchor: "west")
  circ(618, 510, 6.5, fill: rgb("#a6a6a6"))
  txt(632, 510, "其他研究", size: 9pt, fill: ink, anchor: "west")
})
