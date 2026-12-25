// =====================================================================
// 图 16.3  铁路线路站点与三个供电分区（SOhA / SOhB / SOhC）位置
// 原图：fig_16_3.png（935×410 px）。蓝色水平线路、黑色站点竖线与旋转
// 90° 站名、红色供电分区箭头与旋转标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.5
#let u = W / 935
#let H = 410
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Serif SC"), size: 8pt, lang: "zh")
#let red = rgb("#d02020")

#canvas({
  draw.rect(P(0, 0), P(935, 410), fill: white, stroke: none)
  // 蓝色线路
  draw.rect(P(14, 206), P(330, 214), fill: rgb("#1f5fd0"), stroke: none)
  draw.rect(P(330, 206), P(900, 214), fill: rgb("#1f5fd0"), stroke: none)
  // 站点：x 位置、站名、高度
  let stations = (
    (40, [哥伦布大道（0.09 km）], 96),
    (118, [公园街（0.86 km）], 96),
    (210, [北广场（1.82 km）], 96),
    (764, [国内航站楼（7.32 km）], 96),
    (846, [国际航站楼（8.03 km）], 96),
    (928, [货运航站楼（8.82 km）], 96),
  )
  for (i, s) in stations.enumerate() {
    let (x, t, h) = s
    draw.line(P(x, 206), P(x, 206 - h), stroke: 1.6pt + black)
    draw.circle(P(x, 206 - h), radius: 6 * u, fill: black, stroke: none)
    // 站名旋转 90°（从下往上读）
    draw.content(P(x - 4, 206 - h - 8), text(size: 10pt)[#rotate(-90deg, reflow: true, t)], anchor: "center")
  }
  // 红色供电分区箭头（从下方指向线路）
  let red-arrow(x, l1, l2) = {
    draw.line(P(x, 232), P(x, 214), stroke: 2pt + red, mark: (end: ">", fill: red, scale: 0.6))
    draw.content(P(x - 4, 240), text(size: 10pt, fill: red)[#rotate(-90deg, reflow: true, l1)], anchor: "center")
    draw.content(P(x - 18, 240), text(size: 10pt, fill: red)[#rotate(-90deg, reflow: true, l2)], anchor: "center")
  }
  red-arrow(210, [SOhA (1.79 km)], [])
  red-arrow(633, [SOhB (5.70 km)], [])
  red-arrow(928, [SOhC (8.83 km)], [])
})
