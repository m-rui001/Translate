// ============================================================
// 图 9.1：2000–2016 年各区域太阳能发电量（TWh）
// 原图 879×461 px；7 条区域折线，y 轴 0–250
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.39cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 879
#let H = 461

#canvas(length: 16cm / 879, {
  rect(0, 0, W, H, fill: white)
  let x0 = 82.0
  let x1 = 660.0
  let y0 = 378.0
  let y1 = 26.0
  let ky = (y0 - y1) / 250.0
  // 横向网格与 y 轴 0–250，每 50
  for i in range(0, 6) {
    let y = y0 - i * 50 * ky
    seg(76, y, 668, y, col: rgb("#e2e2e2"), w: 0.6pt)
    txt(68, y, str(i * 50), size: 8pt, fill: ink, anchor: "east")
  }
  rtxt(20, 205, "太阳能发电量（太瓦时）", size: 9pt, fill: ink, weight: "bold")
  seg(76, y0, 668, y0, col: rgb("#bfbfbf"), w: 0.8pt)
  for i in range(0, 17) {
    let x = x0 + i * (x1 - x0) / 16.0
    seg(x, y0, x, y0 + 4, col: ink, w: 0.6pt)
    rtxt(x, y0 + 19, str(2000 + i), size: 7.6pt, fill: ink)
  }

  // 区域数据（2000–2016）
  let yrs = 17
  let series = (
    ("亚洲", rgb("#e36c1c"), (0, 0, 0, 0, 0, 0.1, 0.3, 0.8, 1.5, 3, 7, 11, 24, 48, 94, 150, 210)),
    ("欧洲", rgb("#a6a6a6"), (0.1, 0.2, 0.3, 0.5, 0.8, 1.2, 2, 3, 5, 12, 20, 40, 62, 75, 90, 100, 110, 115)),
    ("北美", rgb("#ffc000"), (0.1, 0.1, 0.2, 0.3, 0.4, 0.6, 1, 1.5, 2.5, 4, 8, 15, 28, 52, 76, 76)),
    ("大洋洲", rgb("#2e86c1"), (0.1, 0.1, 0.1, 0.1, 0.2, 0.2, 0.3, 0.4, 0.5, 0.7, 1, 1.5, 2.5, 4, 6, 8, 10)),
    ("拉丁美洲", rgb("#5cb85c"), (0, 0, 0, 0, 0, 0, 0.1, 0.1, 0.2, 0.3, 0.5, 0.8, 1.2, 2, 3, 5, 7)),
    ("非洲", rgb("#2f4b7c"), (0, 0, 0, 0, 0, 0, 0, 0, 0.1, 0.1, 0.2, 0.3, 0.5, 0.8, 1.2, 2, 3)),
    ("中东", rgb("#8a4b08"), (0, 0, 0, 0, 0, 0, 0, 0, 0, 0.1, 0.1, 0.2, 0.3, 0.5, 0.8, 1.2, 2)),
  )
  for (name, col, vals) in series {
    let pts = ()
    for i in range(vals.len()) {
      pts.push((x0 + i * (x1 - x0) / 16.0, y0 - vals.at(i) * ky))
    }
    pline(pts, col: col, w: 2.4pt)
  }
  // 图例
  let names = ("亚洲", "欧洲", "北美", "大洋洲", "拉丁美洲", "非洲", "中东")
  let lcols = (rgb("#e36c1c"), rgb("#a6a6a6"), rgb("#ffc000"), rgb("#2e86c1"), rgb("#5cb85c"), rgb("#2f4b7c"), rgb("#8a4b08"))
  for i in range(7) {
    let y = 106 + i * 29
    seg(690, y, 732, y, col: lcols.at(i), w: 2.6pt)
    txt(740, y, names.at(i), size: 8.2pt, fill: ink, anchor: "west")
  }
})
