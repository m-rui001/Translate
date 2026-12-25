// ============================================================
// 图 2.3：各类土地/地形/土壤/植被/地下/海域条件的资源占比（%）
// 原图 884×432 px；17 根柱，按 6 组分类，组间以竖线分隔
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.82cm, margin: 0pt)
#set text(font: font, size: 7pt)
#let W = 884
#let H = 432

#let labels = ("农业用地", "工业用地", "城镇用地", "起伏地形", "丘陵", "山地", "季节性湿润", "常年湿润", "沼泽", "灌木", "林地", "森林", "软岩", "中硬岩", "硬岩", "海上", "超深")
#let vals = (9, 29, 73, 13, 34, 123, 13, 34, 64, 9, 34, 58, 34, 48, 118, 65, 148)
#let xs = (81, 129, 177, 224, 272, 320, 368, 416, 464, 512, 560, 607, 655, 703, 751, 799, 847)

#canvas(length: 16cm / 884, {
  rect(0, 0, W, H, fill: white)
  let base = 272.0
  let ytop = 10.0           // 160% 所在高度
  let k = (base - ytop) / 160.0
  let bc = rgb("#2f3b85")

  // 纵轴刻度（0–160%，每 20%）与浅灰水平参考线
  for v in range(0, 9) {
    let y = base - v * 20 * k
    if v > 0 { seg(56, y, 862, y, col: rgb("#ececec"), w: 0.5pt) }
    txt(45, y, str(v * 20) + "%", size: 7pt, fill: navy, anchor: "east")
  }
  seg(56, base, 862, base, col: rgb("#e0e0e0"), w: 0.6pt)

  // 柱体
  for i in range(vals.len()) {
    let x = xs.at(i) - 7.5
    let h = vals.at(i) * k
    bar(x, base - h, base, 15, fill: bc)
    // 竖排类别标签（自下而上阅读）
    rtxt(xs.at(i) + 2, 330, labels.at(i), size: 7.2pt, fill: navy, angle: -90deg)
  }

  // 组间分隔竖线与分组名
  let seps = (200, 345, 490, 636, 780)
  for x in seps { seg(x, base + 8, x, 424, col: rgb("#e0e0e0"), w: 0.7pt) }
  let groups = (((140, "土地利用")), ((272, "地形")), ((416, "土壤湿度")), ((560, "植被")), ((703, "底土")), ((818, "海上")))
  for (gx, s) in groups { txt(gx, 415, s, size: 7.5pt, fill: navy, weight: "bold") }
})
