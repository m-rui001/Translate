// ============================================================
// 图 2.16：LNG 长期合同的三类灵活性（成交量/期限/目的地）
// 原图 882×371 px；三组 100% 堆积柱，每组 2017–2019 三年
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.73cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 882
#let H = 371

#canvas(length: 16cm / 882, {
  rect(0, 0, W, H, fill: white)
  let nv = rgb("#1f3864")
  let c-dark = rgb("#1f6f8b")
  let c-mid = rgb("#9dc3e6")
  let c-green = rgb("#1a9641")
  let base = 299.0
  let top = 42.0
  let kh = (base - top) / 100.0

  // 三组各自的起始横坐标（组宽约 250px）
  let groups = (
    (0.0, "数量", ((0.74, 0.19, 0.07), (0.44, 0.38, 0.18), (0.28, 0.23, 0.49)), ("大型（>40亿立方米/年）", "中型（20–40亿立方米/年）", "小型（<20亿立方米/年）")),
    (280.0, "期限", ((0.57, 0.13, 0.30), (0.13, 0.15, 0.72), (0.03, 0.09, 0.88)), ("长期（>10年）", "中期（5–10年）", "短期（<5年）")),
    (560.0, "目的地灵活性", ((0.74, 0.26, 0.0), (0.31, 0.69, 0.0), (0.16, 0.84, 0.0)), ("固定", "灵活", "")),
  )
  for (ox, title, data, leg) in groups {
    txt(ox + 128, 18, title, size: 10.5pt, fill: rgb("#1a1a1a"), weight: "bold")
    // 每组 3 根柱
    for j in range(3) {
      let x = ox + 69 + j * 67
      let (a, b, c) = data.at(j)
      // 自底向上：第一类（深）、第二类（浅）、第三类（绿）
      let y0 = base
      let h1 = a * 100 * kh
      rect(x, y0 - h1, 26, h1, fill: c-dark)
      let h2 = b * 100 * kh
      if h2 > 0.5 { rect(x, y0 - h1 - h2, 26, h2, fill: c-mid) }
      let h3 = c * 100 * kh
      if h3 > 0.5 { rect(x, y0 - h1 - h2 - h3, 26, h3, fill: c-green) }
      txt(x + 13, base + 11, str(2017 + j), size: 7.5pt, fill: ink)
    }
    // 组内浅灰水平网格线（每 10%）
    for k in range(0, 11) {
      let y = base - k * 10 * kh
      if k > 0 { seg(ox + 50, y, ox + 228, y, col: rgb("#e8e8e8"), w: 0.45pt) }
    }
    // 左侧百分比刻度（仅第一组外侧显示，其余组仅小刻度）
    if ox == 0.0 {
      for k in range(0, 11) {
        let y = base - k * 10 * kh
        txt(47, y, str(k * 10) + "%", size: 7pt, fill: ink, anchor: "east")
      }
    } else {
      for k in range(0, 11) {
        let y = base - k * 10 * kh
        seg(ox + 50, y, ox + 55, y, col: rgb("#c8c8c8"), w: 0.6pt)
      }
    }
    seg(ox + 50, base, ox + 228, base, col: rgb("#c8c8c8"), w: 0.6pt)
    // 图例：逐项纵向排列，避免长标签在 16cm 宽画布内相互重叠
    let ly = 326
    rect(ox + 14, ly, 9, 9, fill: c-dark)
    if leg.at(0) != "" { txt(ox + 27, ly + 5, leg.at(0), size: 6.5pt, anchor: "west") }
    if leg.at(1) != "" {
      rect(ox + 14, ly + 17, 9, 9, fill: c-mid)
      txt(ox + 27, ly + 22, leg.at(1), size: 6.5pt, anchor: "west")
    }
    if leg.at(2) != "" {
      rect(ox + 14, ly + 34, 9, 9, fill: c-green)
      txt(ox + 27, ly + 39, leg.at(2), size: 6.5pt, anchor: "west")
    }
  }
})
