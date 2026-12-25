// ============================================================
// 图 7.2：各类发电技术的平准化成本（USD per MWh, 2018）
// 原图 811×402 px；7 根柱，按低碳/火电着色
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.93cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 811
#let H = 402

#canvas(length: 16cm / 811, {
  rect(0, 0, W, H, fill: white)
  let base = 350.0
  let top = 38.0
  let k = (base - top) / 200.0
  let orange = rgb("#f5a623")
  let green = rgb("#7fb77e")
  let blue = rgb("#4aa8e0")
  // y 轴 0–200，每 25
  for i in range(0, 9) {
    let y = base - i * 25 * k
    seg(58, y, 792, y, col: rgb("#e6e6e6"), w: 0.5pt)
    txt(50, y, str(i * 25), size: 7.6pt, fill: ink, anchor: "east")
  }
  txt(8, 14, "美元/兆瓦时（2018年）", size: 7.8pt, fill: ink, weight: "bold", anchor: "west")
  seg(58, base, 792, base, col: ink, w: 0.8pt)
  seg(58, top - 4, 58, base, col: ink, w: 0.8pt)

  // 7 根柱
  let labels = ("新建核电", "核电延寿", "光伏", "陆上风电", "海上风电", "超临界煤电", "燃气联合循环")
  let vals = (105, 49, 100, 60, 176, 75, 50)
  let cols = (orange, orange, green, green, green, blue, blue)
  let xcs = (94, 198, 302, 406, 511, 616, 721)
  for i in range(7) {
    let x = xcs.at(i) - 19
    bar(x, base - vals.at(i) * k, base, 38, fill: cols.at(i), stroke: (paint: rgb("#555555"), thickness: 0.6pt))
    txt(xcs.at(i), base + 13, labels.at(i), size: 7.6pt, fill: ink)
  }
})
