// =====================================================================
// 图 3.4 —— 不同正极化学体系生产 75-kWh 车用电池所需关键矿物
// 原图：figures/fig3.4.png（1384×588 px）
// 水平堆叠条形图：铜、锂、镍、锰、钴、石墨的质量（kg）。
// 各段分界点按原图像素量取；坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1384
#let H = 588
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 6 种矿物配色（取自原图）
#let c-copper = rgb("#d34949")
#let c-lithium = rgb("#84cfe2")
#let c-nickel = rgb("#05ab3d")
#let c-manganese = rgb("#ed7d1b")
#let c-cobalt = rgb("#fcbd24")
#let c-graphite = rgb("#674a80")

// 每种矿物对应的颜色（按名称索引）
#let colors = (
  "铜": c-copper, "锂": c-lithium, "镍": c-nickel,
  "锰": c-manganese, "钴": c-cobalt, "石墨": c-graphite,
)
// 图例顺序
#let legend-order = ("铜", "锂", "镍", "锰", "钴", "石墨")

// 各行：名称、y 范围、各段 (矿物名, 左边界 x)
#let rows = (
  ("NCA", 19, 48, (("铜", 109), ("锂", 207), ("镍", 239), ("钴", 453), ("石墨", 494), ("_end", 778))),
  ("NCA+", 80, 109, (("铜", 109), ("锂", 207), ("镍", 239), ("钴", 479), ("石墨", 494), ("_end", 778))),
  ("NMC 333", 140, 169, (("铜", 109), ("锂", 228), ("镍", 273), ("锰", 384), ("钴", 489), ("石墨", 600), ("_end", 887))),
  ("NMC 532", 201, 230, (("铜", 109), ("锂", 225), ("镍", 268), ("锰", 429), ("钴", 520), ("石墨", 585), ("_end", 872))),
  ("NMC 622", 262, 291, (("铜", 109), ("锂", 214), ("镍", 252), ("锰", 421), ("钴", 474), ("石墨", 530), ("_end", 810))),
  ("NMC 811", 323, 351, (("铜", 109), ("锂", 203), ("镍", 235), ("锰", 426), ("钴", 449), ("石墨", 472), ("_end", 752))),
  ("LFP", 383, 412, (("铜", 109), ("锂", 274), ("石墨", 304), ("_end", 626))),
  ("LMO", 444, 473, (("铜", 109), ("锂", 264), ("锰", 298), ("石墨", 741), ("_end", 1011))),
)
// 纵向网格线（kg 坐标：0,50,...,250）
#let grid-x = (107, 319, 530, 742, 954, 1165)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 纵向网格线与 kg 刻度
  for i in range(6) {
    let x = grid-x.at(i)
    draw.line(P(x, 8), P(x, 520), stroke: 0.9pt + rgb("#d9d9d9"))
    if i > 0 {
      draw.content(P(x, 510), text(size: 9.5pt)[#(i * 50)], anchor: "north")
    }
  }
  draw.content(P(940, 562), text(size: 10pt)[kg], anchor: "center")

  // 堆叠条形
  for r in rows {
    let (name, y0, y1, segs) = r
    draw.content(P(92, (y0 + y1) / 2), text(size: 9.5pt, name), anchor: "east")
    for i in range(segs.len() - 1) {
      let (mineral, x0) = segs.at(i)
      let x1 = segs.at(i + 1).at(1)
      draw.rect(P(x0, y0), P(x1, y1), fill: colors.at(mineral), stroke: none)
    }
  }

  // 图例
  let ly = (70, 138, 204, 272, 341, 408)
  for i in range(6) {
    let nm = legend-order.at(i)
    draw.rect(P(1256, ly.at(i) - 7), P(1268, ly.at(i) + 6), fill: colors.at(nm), stroke: none)
    draw.content(P(1274, ly.at(i)), text(size: 9pt, nm), anchor: "west")
  }
})
