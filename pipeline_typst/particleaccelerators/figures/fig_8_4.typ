// 图 8.4  闭合轨道与动量偏移：方框形磁铁边缘（2l）、参考轨道（p0）与 p、p0+Δp 轨道
// 原图 886×896 px，蓝/黑线稿
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12.5cm, height: 12.64cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.9pt)
#let W = 886
#let H = 896
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2647b8")

// 圆角方框路径（八点圆角近似）
#let rounded-square(x0, y0, x1, y1, r) = (
  P(x0 + r, y0), P(x1 - r, y0), P(x1, y0 + r), P(x1, y1 - r),
  P(x1 - r, y1), P(x0 + r, y1), P(x0, y1 - r), P(x0, y0 + r),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外磁铁边界（黑色圆角方框，角部用弧线近似）
  let r = 120
  let x0 = 48
  let x1 = 818
  let y0 = 72
  let y1 = 858
  // 四边
  draw.line(P(x0 + r, y0), P(x1 - r, y0), stroke: 1.4pt)
  draw.line(P(x0 + r, y1), P(x1 - r, y1), stroke: 1.4pt)
  draw.line(P(x0, y0 + r), P(x0, y1 - r), stroke: 1.4pt)
  draw.line(P(x1, y0 + r), P(x1, y1 - r), stroke: 1.4pt)
  // 四角圆弧
  for (cx, cy, a0) in ((x0 + r, y0 + r, 180), (x1 - r, y0 + r, 270), (x1 - r, y1 - r, 0), (x0 + r, y1 - r, 90)) {
    draw.line(..range(0, 19).map(i => {
      let a = (a0 + i * 5) * calc.pi / 180
      P(cx + r * calc.cos(a), cy + r * calc.sin(a))
    }), stroke: 1.4pt)
  }
  // 参考闭合轨道（蓝色圆角方框）
  let bx0 = 148
  let bx1 = 732
  let by0 = 182
  let by1 = 750
  let br = 110
  draw.line(P(bx0 + br, by0), P(bx1 - br, by0), stroke: (paint: blue, thickness: 1.5pt))
  draw.line(P(bx0 + br, by1), P(bx1 - br, by1), stroke: (paint: blue, thickness: 1.5pt))
  draw.line(P(bx0, by0 + br), P(bx0, by1 - br), stroke: (paint: blue, thickness: 1.5pt))
  draw.line(P(bx1, by0 + br), P(bx1, by1 - br), stroke: (paint: blue, thickness: 1.5pt))
  for (cx, cy, a0) in ((bx0 + br, by0 + br, 180), (bx1 - br, by0 + br, 270), (bx1 - br, by1 - br, 0), (bx0 + br, by1 - br, 90)) {
    draw.line(..range(0, 19).map(i => {
      let a = (a0 + i * 5) * calc.pi / 180
      P(cx + br * calc.cos(a), cy + br * calc.sin(a))
    }), stroke: (paint: blue, thickness: 1.5pt))
  }
  // 虚线网格：竖线 x=344,449,550；横线 y=372,466,566
  for xx in (344, 449, 552) {
    draw.line(P(xx, y0), P(xx, y1), stroke: (paint: blk, thickness: 1.1pt, dash: "dashed"))
  }
  for yy in (374, 466, 568) {
    draw.line(P(x0, yy), P(x1, yy), stroke: (paint: blk, thickness: 1.1pt, dash: "dashed"))
  }
  draw.line(P(2, 466), P(W, 466), stroke: (paint: blk, thickness: 1.1pt, dash: "dashed"))
  draw.line(P(449, 0), P(449, H), stroke: (paint: blk, thickness: 1.1pt, dash: "dashed"))
  // 顶部标注 —2l—
  draw.line(P(346, 36), P(552, 36), stroke: 1.2pt)
  draw.content(P(449, 46), anchor: "center", text(size: 14pt)[$-2l-$])
  // 向量 p（左侧，从 (344,374) 指向左上）
  draw.line(P(344, 374), P(162, 300), stroke: (paint: blue, thickness: 1.5pt))
  draw.content(P(252, 310), anchor: "center", text(fill: blue, size: 10pt)[$p$])
  // 向量 p0（右上，从 (535,374) 指向 O=(662,103)）
  draw.line(P(535, 374), P(662, 103), stroke: 1.2pt)
  draw.content(P(606, 302), anchor: "center", text(size: 10pt)[$p_0$])
  // O 点与局部坐标 z / s / y
  draw.circle(P(662, 103), radius: 6 * u, fill: white, stroke: (paint: blk, thickness: 1.2pt))
  draw.content(P(680, 142), anchor: "center", text(size: 11pt)[$O$])
  // z 轴（左上）
  draw.line(P(660, 103), P(708, 28), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.content(P(708, 26), anchor: "center", text(size: 10pt)[$z$])
  // s 轴（右下）
  draw.line(P(662, 103), P(792, 160), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.content(P(800, 160), anchor: "center", text(size: 10pt)[$s$])
  // y 方向标注
  draw.line(P(620, 130), P(634, 112), stroke: (paint: blk, thickness: 0.9pt, dash: "dotted"))
  draw.content(P(620, 160), anchor: "center", text(size: 10pt)[$y$])
  // 左下：p0+Δp 折线箭头（蓝色）
  draw.line(P(344, 596), P(232, 506), P(246, 500), P(192, 660), stroke: (paint: blue, thickness: 1.5pt),
    mark: (end: "stealth", fill: blue, scale: 0.5))
  draw.content(P(420, 590), anchor: "center", text(fill: blue, size: 11pt)[$p_0 + Delta p$])
  // 下方：p0 与外侧轨道偏移（黑/蓝）
  draw.line(P(374, 714), P(320, 700), P(338, 690), P(268, 846), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.content(P(430, 716), anchor: "center", text(size: 11pt)[$p_0$])
})
