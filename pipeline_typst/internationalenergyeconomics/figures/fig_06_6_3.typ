// ============================================================
// 图 6.3：2000–2018 年某能源指标占比变化（折线图，%）
// 原图 882×305 px；数据点与数值标注按原图逐一重现
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 5.53cm, margin: 0pt)
#set text(font: font, size: 7pt)
#let W = 882
#let H = 305

#canvas(length: 16cm / 882, {
  rect(0, 0, W, H, fill: white)
  let base = 276.0       // 15% 所在 y
  let top = 12.0         // 25% 所在 y
  let ky = (base - top) / 10.0
  // 横向网格与纵轴刻度 15%–25%，每 2%
  for i in range(0, 6) {
    let v = 15 + i * 2
    let y = base - (v - 15) * ky
    seg(62, y, 862, y, col: rgb("#d9d9d9"), w: 0.6pt)
    txt(54, y, str(v) + ".00%", size: 7pt, fill: ink, anchor: "east")
  }
  seg(62, top - 2, 62, base, col: rgb("#bfbfbf"), w: 0.7pt)

  // 数据（2000–2018）
  let vals = (17.76, 18.61, 19.21, 19.47, 20.05, 20.33, 20.66, 21.34, 21.69, 21.94, 22.58, 22.05, 22.74, 21.70, 21.98, 23.05, 23.43, 23.18, 23.23)
  let dys = (18, -20, 18, -20, 18, -20, 18, -20, 18, -20, -20, 18, -20, 18, 18, -20, -20, 18, -20)
  let x0 = 86.0
  let dx = 41.8

  // 折线与数据点
  let pts = ()
  for i in range(vals.len()) {
    pts.push((x0 + i * dx, base - (vals.at(i) - 15) * ky))
  }
  pline(pts, col: rgb("#2e75b6"), w: 1.6pt)
  for i in range(vals.len()) {
    let (x, y) = pts.at(i)
    circ(x, y, 4.6, fill: rgb("#d9e021"), stroke: rgb("#3a4a1a"), sw: 0.8pt)
    txt(x, y + dys.at(i), str(vals.at(i)) + "%", size: 7.2pt, fill: ink, weight: "bold")
    txt(x, 292, str(2000 + i), size: 7pt, fill: ink)
  }
})
