// ============================================================
// 图 16.4：各类电源可靠可用容量占比（%）
// 原图 883×484 px；100% 堆积柱，深蓝=可靠可用容量，浅灰=不可用容量
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.77cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 883
#let H = 483

#canvas(length: 16cm / 883, {
  rect(0, 0, W, H, fill: white)
  let base = 392.0
  let top = 22.0
  let ky = (base - top) / 100.0
  let nv = rgb("#1f3864")
  let gy = rgb("#e0e0e0")
  // y 轴 0–100%，每 20%
  for i in range(0, 6) {
    let y = base - i * 20 * ky
    seg(54, y, 752, y, col: rgb("#e8e8e8"), w: 0.5pt)
    txt(46, y, str(i * 20) + "%", size: 8.2pt, fill: ink, anchor: "east")
  }
  let vals = (98, 95, 94, 95, 24, 15, 10)
  let labs = (("燃气轮机",), ("核电",), ("燃气联合循环",), ("煤炭",), ("风电", "海上"), ("风电", "陆上"), ("光伏",))
  let xcs = (97, 196, 295, 393, 492, 590, 689)
  for i in range(7) {
    let xc = xcs.at(i)
    let h = vals.at(i) * ky
    rect(xc - 21, base - h, 42, h, fill: nv)
    rect(xc - 21, top, 42, base - h - top, fill: gy)
    for (j, l) in labs.at(i).enumerate() {
      txt(xc, base + 16 + j * 14, l, size: 7.8pt, fill: ink)
    }
  }
  // 红色下降箭头（不可用容量随部署增加而增大）
  let red = rgb("#e01b24")
  for (i, xc) in (492, 590, 689).enumerate() {
    let y = base - vals.at(4 + i) * ky
    arrow(xc, y - 24, xc, y - 2, col: red, w: 2pt, markscale: 0.32)
  }
  txt(762, 330, "随着部署增加", size: 7.6pt, fill: red, weight: "bold", anchor: "west")
  txt(762, 346, "可靠容量下降", size: 7.6pt, fill: red, weight: "bold", anchor: "west")
  // 图例
  rect(758, 108, 11, 11, fill: nv)
  txt(775, 114, "可靠可用容量", size: 7.8pt, fill: ink, anchor: "west")
  rect(758, 190, 11, 11, fill: gy, stroke: (paint: rgb("#c8c8c8"), thickness: 0.5pt))
  txt(775, 196, "不可用容量", size: 7.8pt, fill: ink, anchor: "west")
})
