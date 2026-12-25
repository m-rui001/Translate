// 图 8.5  不一致的暴露图（左）与一致的暴露图（右）：10 项试验的暴露时间窗口
#set page(width: 16cm, height: 6.32cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PXW = 1605
#let PXH = 634
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let c-bar = rgb(52, 52, 52)
#let c-fr = rgb(65, 65, 65)

// 试验名称（自上而下 10 行）
#let names = (
  "体内毒理学", "体外毒理学 2", "体外毒理学 1",
  "体内药效 3", "体内药效 2", "体内药效 1",
  "离体受体占有率", "体外功能 2",
  "体外功能 1", "体外结合",
)
// 左右面板各 10 个暴露窗口 (x0, x1)，按原图像素量取
#let left-bars = (
  (490, 545), (406, 463), (264, 347), (90, 149), (108, 165),
  (80, 137), (90, 141), (80, 141), (100, 123), (114, 143),
)
#let right-bars = (
  (1493, 1550), (1409, 1466), (1267, 1364), (1477, 1534), (1353, 1408),
  (1211, 1276), (1093, 1144), (1309, 1376), (1211, 1266), (1051, 1116),
)
// 行中心 y（原图像素）
#let row-y(i) = 43.5 + i * 60.5

#let y-axis-ticks(x0, x1) = {
  for i in range(10) {
    let y = row-y(i)
    draw.line(P(x0, y), P(x1, y), stroke: (paint: c-fr, thickness: 1.0pt))
  }
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 两个面板边框
  for (x0, x1) in ((16, 589), (1019, 1592)) {
    rect(P(x0, 13), P(x1, 617), fill: none, stroke: (paint: c-fr, thickness: 1.4pt))
  }

  // 左面板：y 轴刻度（左侧短刻度）
  for i in range(10) {
    line(P(16, row-y(i)), P(24, row-y(i)), stroke: (paint: c-fr, thickness: 1.2pt))
  }
  // 右面板：y 轴刻度
  for i in range(10) {
    line(P(1019, row-y(i)), P(1027, row-y(i)), stroke: (paint: c-fr, thickness: 1.2pt))
  }

  // 竖直虚线（左 3 条，右 3 条）
  let dash(x) = {
    line(P(x, 18), P(x, 612), stroke: (paint: c-fr, thickness: 1.7pt, dash: (5pt, 3.2pt)))
  }
  for x in (164.5, 304.5, 446.5, 1167.5, 1309.5, 1451.5) { dash(x) }

  // 暴露窗口条
  for (i, b) in left-bars.enumerate() {
    let y = row-y(i)
    rect(P(b.at(0), y - 12), P(b.at(1), y + 12), fill: c-bar, stroke: (paint: black, thickness: 0.4pt))
  }
  for (i, b) in right-bars.enumerate() {
    let y = row-y(i)
    rect(P(b.at(0), y - 12), P(b.at(1), y + 12), fill: c-bar, stroke: (paint: black, thickness: 0.4pt))
  }

  // 中间试验名称（右对齐到 x=1004）
  for (i, s) in names.enumerate() {
    content(P(1004, row-y(i)), anchor: "east", text(size: fs(31))[#s])
  }
})
