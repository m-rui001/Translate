// 图 11.6 三类寄生虫利用的宿主物种数分布（百分比，0–80%）
// 左：Monogeneans（单殖吸虫，321 species）；中：Trematodes（吸虫，127 species）；
// 右：Cestodes（绦虫，116 species）。横轴类别 1–10 与 >10 = 单一寄生虫种利用的宿主物种数。
// 各柱高度按原图像素描取（基线 y=452，80% 对应 y=28，比例 5.3 px/%）。
#set page(width: 13.0cm, height: 4.352cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 559
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 7.5pt, weight: "bold", anchor: "center", ang: 0deg) = draw.content(
  P(x, y), text(size: size, weight: weight, fill: black, rotate(ang, reflow: true, body)), anchor: anchor,
)

#let bar-col = rgb(71, 84, 128)
#let ink = rgb(0, 0, 0)

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -4.352cm), fill: white, stroke: none)

  let ax = (paint: ink, thickness: 1.3pt)
  let base-y = 452

  // 单幅面板：axis-x = 纵轴 x；bars 给出 11 根柱的顶部 y；tick-x = 刻度文字右边界；
  // title / subtitle / title-cx 为标题中心；cats 为横轴 11 个类别（文本中心用柱中心）
  let panel(axis-x, bars, tick-x, title, subtitle, title-cx, sub-cx, first-cx) = {
    // 柱（细柱，无描边）
    for (i, top) in bars.enumerate() {
      let cx = first-cx + i * 41.2
      if top < base-y {
        draw.rect(P(cx - 16, top), P(cx + 16, base-y), fill: bar-col, stroke: none)
      }
    }
    // 坐标轴
    draw.line(P(axis-x, 28), P(axis-x, base-y + 1), stroke: ax)
    draw.line(P(axis-x, base-y), P(axis-x + 445, base-y), stroke: ax)
    // 纵轴刻度 0–80（步长 10）
    for i in range(0, 9) {
      let v = i * 10
      T(tick-x, base-y - v * 5.3, str(v), size: 6.5pt, anchor: "east")
    }
    // 纵轴标题（逆时针 90°）
    T(24, 229, [寄生虫物种百分比], size: 7pt, ang: -90deg)
    // 面板标题与物种数小字
    T(title-cx, 36, title, size: 8.5pt)
    T(sub-cx, 68, subtitle, size: 7.8pt)
    // 横轴类别标签（1..10, >10）
    let labels = ("1", "2", "3", "4", "5", "6", "7", "8", "9", "10", ">10")
    for (i, lab) in labels.enumerate() {
      T(first-cx + i * 41.2, 485, lab, size: 6pt)
    }
  }

  // Monogeneans（321 species）
  panel(115, (87, 379, 415, 436, 444, 448, 450, 452, 452, 452, 452), 104,
        [单殖吸虫], [(321 种)], 358, 358, 138.5)
  // 吸虫（127 种）
  panel(657, (111, 384, 387, 441, 449, 441, 449, 449, 452, 452, 445), 646,
        [吸虫], [(127 种)], 888, 888, 680.5)
  // 绦虫（116 种）
  panel(1206, (93, 359, 421, 421, 449, 452, 452, 452, 452, 452, 452), 1195,
        [绦虫], [(116 种)], 1477, 1477, 1230.5)

  // 共用横轴标题
  T(878, 538, [每种寄生虫利用的宿主物种数], size: 8.5pt)
})
