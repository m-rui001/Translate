// =====================================================================
// 图 ch05_insecticide —— 牛用自处理杀虫设施（带帘通道、杀虫剂罐、刮擦器、支架）
// 原图：ch05_insecticide.png（814 × 388 px）
// 照片式示意图，用简化矢量形状重现，全部中文标注与引线位置对应原图。
// =====================================================================
#set page(width: 12cm, height: 388 / 814 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 814
#let P(x, y) = (x * u, -y * u)

// 配色
#let metal = rgb("#8d8d8d")
#let metal-dark = rgb("#5d5d5d")
#let metal-light = rgb("#c2c2c2")
#let red = rgb("#c62836")
#let red-dark = rgb("#9c1b27")
#let tan = rgb("#efe2cb")
#let tan-dark = rgb("#c9b696")
#let bag-white = rgb("#f4f4f4")
#let bag-shadow = rgb("#dcdcdc")
#let rail = rgb("#7a7a7a")

// 黑色引线端点圆点
#let dot(x, y) = draw.circle(P(x, y), radius: 5.2 * u, fill: rgb("#111111"), stroke: none)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(814, 388), fill: white, stroke: none)

  // ============ 金属框架 ============
  // 竖立支柱
  draw.line(P(285, 48), P(285, 305), stroke: (paint: metal, thickness: 3.6pt))
  draw.line(P(345, 82), P(345, 318), stroke: (paint: metal, thickness: 3.2pt))
  draw.line(P(408, 70), P(408, 310), stroke: (paint: metal, thickness: 3.0pt))
  draw.line(P(456, 68), P(456, 305), stroke: (paint: metal, thickness: 3.0pt))
  draw.line(P(548, 55), P(548, 300), stroke: (paint: metal, thickness: 3.4pt))
  // 上部横杆（连接左柱与左袋）
  draw.line(P(283, 118), P(350, 118), stroke: (paint: metal-dark, thickness: 3.4pt))
  // 底部主横梁（左 → 中）与右下斜梁
  draw.line(P(158, 306), P(300, 304), P(548, 298), stroke: (paint: rail, thickness: 4.0pt))
  draw.line(P(548, 298), P(650, 302), P(762, 356), stroke: (paint: metal-light, thickness: 3.8pt))
  // 底部小支撑杆
  draw.line(P(300, 340), P(360, 322), P(420, 312), stroke: (paint: metal, thickness: 3.0pt))

  // ============ 左侧“易路”药袋 ============
  // 白色袋体（悬挂）
  draw.rect(P(200, 168), P(300, 352), radius: 8 * u, fill: bag-white, stroke: (paint: bag-shadow, thickness: 1.2pt))
  // 袋体竖向褶皱浅影
  for x in (216, 236, 256, 276) {
    draw.line(P(x, 182), P(x, 344), stroke: (paint: bag-shadow, thickness: 1.0pt))
  }
  // 红色顶带（“易路”标牌）
  draw.rect(P(192, 136), P(304, 168), radius: 4 * u, fill: red, stroke: (paint: red-dark, thickness: 1.0pt))
  draw.content(P(248, 152), anchor: "center", text(size: 8.5pt, weight: "bold", fill: white)[易路])
  // 最左缘露出的另一只红色药袋一角
  draw.rect(P(0, 146), P(20, 182), fill: red, stroke: none)

  // ============ 中央：大型杀虫剂罐 ============
  // 罐身（白色半透明塑料桶）
  draw.rect(P(352, 160), P(454, 268), radius: 16 * u, fill: rgb("#eeeeee"), stroke: (paint: rgb("#cfcfcf"), thickness: 1.2pt))
  // 桶底深色托盘
  draw.rect(P(350, 258), P(456, 276), radius: 5 * u, fill: rgb("#4a4a4a"), stroke: none)
  // 红色桶盖（圆弧顶）
  draw.catmull(P(350, 160), P(352, 142), P(380, 136), P(430, 136), P(452, 142), P(455, 160), close: true, fill: red, stroke: (paint: red-dark, thickness: 1.2pt))
  // 桶盖提手小凸起
  draw.rect(P(366, 128), P(384, 138), radius: 3 * u, fill: red-dark, stroke: none)
  draw.rect(P(420, 128), P(438, 138), radius: 3 * u, fill: red-dark, stroke: none)
  // 罐身标签浅灰块
  draw.rect(P(364, 186), P(442, 226), radius: 4 * u, fill: rgb("#e2e2e2"), stroke: none)
  // 顶部小方罐（米色）
  draw.rect(P(414, 56), P(462, 102), radius: 4 * u, fill: tan, stroke: (paint: tan-dark, thickness: 1.2pt))
  draw.line(P(414, 76), P(462, 76), stroke: (paint: tan-dark, thickness: 0.8pt))

  // ============ 灯芯式刮擦器 / 链条刮擦器（右上至右下的斜杆） ============
  // 主斜杆（深灰）
  draw.line(P(465, 56), P(775, 352), stroke: (paint: rgb("#3d3d3d"), thickness: 4.4pt))
  // 平行浅灰副杆
  draw.line(P(452, 66), P(762, 360), stroke: (paint: metal-light, thickness: 2.2pt))
  // 链条横档（两杆之间的短横线）
  for i in range(1, 16) {
    let t = i / 16
    let x1 = 465 + (775 - 465) * t
    let y1 = 56 + (352 - 56) * t
    let x2 = 452 + (762 - 452) * t
    let y2 = 66 + (360 - 66) * t
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#6a6a6a"), thickness: 1.4pt))
  }
  // 顶部灯芯式刮擦器接头（深色套管）
  draw.rect(P(462, 52), P(486, 72), radius: 4 * u, fill: rgb("#3d3d3d"), stroke: none)
  // 底部重型刮擦器头（深色块）
  draw.catmull(P(752, 336), P(786, 352), P(802, 376), P(772, 376), P(748, 360), close: true, fill: rgb("#3d3d3d"), stroke: none)

  // ============ 黑色引线端点 ============
  dot(431, 80)   // 顶部小方罐
  dot(410, 143)  // 红色桶盖
  dot(494, 88)   // 灯芯式刮擦器杆
  dot(558, 208)  // 链条刮擦器
  dot(222, 197)  // 左侧药袋
  dot(382, 267)  // 桶底帘幕
  dot(503, 284)  // 超重型支架（横梁处）
  dot(453, 326)  // 大型橡胶槽（斜梁起点）

  // ============ 中文标注与引线 ============
  // 大型杀虫剂罐（两条引线分别指向顶部方罐与红色桶盖）
  draw.content(P(342, 32), anchor: "center", text(size: 7.6pt, fill: rgb("#111111"))[大型杀虫剂罐])
  draw.line(P(362, 42), P(431, 80), stroke: (paint: rgb("#222222"), thickness: 0.9pt))
  draw.line(P(354, 44), P(410, 143), stroke: (paint: rgb("#222222"), thickness: 0.9pt))

  // 灯芯式刮擦器
  draw.content(P(592, 72), anchor: "center", text(size: 7.6pt, fill: rgb("#111111"))[灯芯式刮擦器])
  draw.line(P(556, 82), P(500, 88), stroke: (paint: rgb("#222222"), thickness: 0.9pt))

  // 坚固链条刮擦器
  draw.content(P(736, 202), anchor: "center", text(size: 7.6pt, fill: rgb("#111111"))[坚固链条#linebreak()刮擦器])
  draw.line(P(696, 206), P(565, 208), stroke: (paint: rgb("#222222"), thickness: 0.9pt))

  // 带帘通道处理整个背部
  draw.content(P(90, 128), anchor: "center", text(size: 7.6pt, fill: rgb("#111111"))[带帘通道#linebreak()处理整个背部])
  draw.line(P(136, 176), P(222, 197), stroke: (paint: rgb("#222222"), thickness: 0.9pt))

  // 面蝇帘（灯芯供药）
  draw.content(P(190, 272), anchor: "center", text(size: 7.6pt, fill: rgb("#111111"))[面蝇帘（灯芯供药）])
  draw.line(P(248, 260), P(382, 267), stroke: (paint: rgb("#222222"), thickness: 0.9pt))

  // 超重型支架
  draw.content(P(548, 258), anchor: "center", text(size: 7.6pt, fill: rgb("#111111"))[超重型#linebreak()支架])
  draw.line(P(516, 280), P(503, 284), stroke: (paint: rgb("#222222"), thickness: 0.9pt))

  // 用于盐和矿物质的大型橡胶槽
  draw.content(P(390, 362), anchor: "center", text(size: 7.6pt, fill: rgb("#111111"))[用于盐和矿物质的大型橡胶槽])
  draw.line(P(404, 342), P(453, 326), stroke: (paint: rgb("#222222"), thickness: 0.9pt))
})
