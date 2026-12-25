// =====================================================================
// 图 9.3 —— 塑料从陆地和海洋来源进入海洋环境
// 原图：figures/fig9.3.jpg（1338×650 px，书内中文版）
// 自上而下的树状流程图：原生塑料（树脂）→ 塑料产品 → 使用中 / 丢弃
// → 8 类来源；右上角图例：海事资源（蓝）、土地资源（米）、两个都（黄）。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let px-w = 1338
#let px-h = 650
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-ink = rgb("#1f1f1f")
#let c-sea = rgb("#c5d6ea")
#let c-land = rgb("#f4dfd0")
#let c-both = rgb("#f6e9a8")

// 圆角矩形
#let rbox(x1, y1, x2, y2, fill: white, r: 14, sw: 2.2pt) = {
  let pts = ()
  let corners = (
    (x2 - r, y1 + r, -90deg, 0deg), (x2 - r, y2 - r, 0deg, 90deg),
    (x1 + r, y2 - r, 90deg, 180deg), (x1 + r, y1 + r, 180deg, 270deg),
  )
  for c in corners {
    for k in range(5) {
      let a = c.at(2) + (c.at(3) - c.at(2)) * k / 4
      pts.push(P(c.at(0) + r * calc.cos(a), c.at(1) + r * calc.sin(a)))
    }
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: c-ink, thickness: sw))
}
#let tc(x, y, body, sz: 9pt) = draw.content(P(x, y), anchor: "center", text(size: sz, fill: c-ink, body))
#let wire(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: c-ink, thickness: 1.5pt))

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 连线（先画在框下） ----------
  // 原生塑料 → 塑料产品 及 左侧“遗失颗粒”
  wire(490, 88, 490, 108)
  wire(82, 108, 900, 108)
  wire(82, 108, 82, 562)
  wire(900, 108, 900, 122)
  // 塑料产品 → 使用中 / 丢弃
  wire(900, 206, 900, 226)
  wire(576, 226, 1174, 226)
  wire(576, 226, 576, 262)
  wire(1174, 226, 1174, 262)
  // 使用中 → 下方六类来源
  wire(576, 346, 576, 380)
  wire(82, 380, 920, 380)
  for x in (82, 250, 410, 575, 745, 920) { wire(x, 380, x, 562) }
  // 丢弃 → 适当地管理的浪费 / 不当管理的浪费
  wire(1174, 346, 1174, 395)
  wire(1080, 395, 1255, 395)
  wire(1080, 395, 1080, 420)
  wire(1255, 395, 1255, 562)
  wire(1080, 520, 1080, 562)

  // ---------- 中层与顶层框 ----------
  rbox(408, 5, 572, 90)
  tc(490, 34, [原生塑料], sz: 10.5pt)
  tc(490, 64, [(树脂)], sz: 8pt)
  rbox(820, 122, 980, 208)
  tc(900, 150, [塑料], sz: 10.5pt)
  tc(900, 182, [产品], sz: 10.5pt)
  rbox(497, 262, 655, 348)
  tc(576, 305, [使用中], sz: 10.5pt)
  rbox(1095, 262, 1253, 348)
  tc(1174, 305, [丢弃], sz: 10.5pt)
  rbox(1005, 420, 1155, 520)
  tc(1080, 450, [适当地], sz: 9.5pt)
  tc(1080, 478, [管理的], sz: 9.5pt)
  tc(1080, 505, [浪费], sz: 9.5pt)

  // ---------- 底部八类来源 ----------
  let bottom = (
    (5, 140, c-both, ([遗失], [颗粒])),
    (172, 330, c-both, ([灾难性的], [事件])),
    (330, 495, c-sea, ([钓鱼 &], [水产养殖])),
    (498, 645, c-sea, ([航运],)),
    (648, 815, c-sea, ([海洋], [科学])),
    (820, 996, c-sea, ([其他船舶&], [平台])),
    (1000, 1160, c-land, ([废水], [排放])),
    (1178, 1335, c-both, ([不当], [管理的], [浪费])),
  )
  for (xa, xb, col, lines) in bottom {
    rbox(xa, 562, xb, 644, fill: col, r: 14)
    let cx = (xa + xb) / 2
    let n = lines.len()
    for i in range(n) {
      tc(cx, 602 + (i - (n - 1) / 2) * 25, lines.at(i), sz: 9.5pt)
    }
  }

  // ---------- 图例 ----------
  draw.rect(P(1010, 18), P(1050, 42), fill: c-sea, stroke: (paint: c-ink, thickness: 1.2pt))
  tc(1085, 30, [海事资源], sz: 8.5pt)
  draw.rect(P(1010, 58), P(1050, 82), fill: c-land, stroke: (paint: c-ink, thickness: 1.2pt))
  tc(1085, 70, [土地资源], sz: 8.5pt)
  draw.rect(P(1010, 98), P(1050, 122), fill: c-both, stroke: (paint: c-ink, thickness: 1.2pt))
  tc(1085, 110, [两个都], sz: 8.5pt)
})
