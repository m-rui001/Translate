// ============================================================
// 图 2.21：陆上液化与浮式液化（FSRU）单位投资成本对比（2013–2017）
// 原图 881×382 px；两组柱：Onshore（深蓝）与 FSRU（亮蓝）
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.94cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 881
#let H = 382

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let nv = rgb("#1f2c5c")
  let cb = rgb("#1f9bd8")
  let base = 314.0
  let top = 8.0
  let k = (base - top) / 350.0
  // y 轴 0–350，每 50
  for i in range(0, 8) {
    let y = base - i * 50 * k
    txt(60, y, str(i * 50), size: 7.4pt, fill: nv, weight: "bold", anchor: "east")
  }
  rtxt(20, 170, "美元/吨", size: 8pt, fill: nv, weight: "bold")
  seg(66, base, 870, base, col: rgb("#bfbfbf"), w: 0.7pt)
  // 数据
  let onshore = (190, 276, 246, 305, 274)
  let fsru = (143, 96, 108, 77, 130)
  let xs = (142, 294, 446, 598, 750)
  for i in range(5) {
    bar(xs.at(i) - 36, base - onshore.at(i) * k, base, 34, fill: nv)
    bar(xs.at(i) + 2, base - fsru.at(i) * k, base, 34, fill: cb)
    txt(xs.at(i), base + 14, str(2013 + i), size: 8pt, fill: nv, weight: "bold")
  }
  // 图例
  rect(384, 354, 11, 11, fill: nv)
  txt(400, 360, "陆上", size: 7.5pt, fill: nv, weight: "bold", anchor: "west")
  rect(478, 354, 11, 11, fill: cb)
  txt(494, 360, "FSRU", size: 7.5pt, fill: nv, weight: "bold", anchor: "west")
})
