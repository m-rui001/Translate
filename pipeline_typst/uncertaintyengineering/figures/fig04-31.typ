// =====================================================================
// 图 4.31 —— 压力-体积（p-V）工作图与气体弹簧刚度示意
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-31.png（790×633 px）
// 画面：p-V 坐标系中画出两条等温/多变压缩曲线，形成上下限工作压力带；
//       左侧浅灰阴影为过程功 |W01| 的积分面积的一部分，右侧深灰阴影为另一部分；
//       虚线表示刚度 K = Δp/ΔV 的割线关系。
// 坐标沿用原图像素（左上原点，y 向下），曲线数据点由原图逐列量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 13 / 790
#set page(width: 13cm, height: 633 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray1 = rgb("#e6e6e6")   // 左侧浅灰阴影
#let c-gray2 = rgb("#b0b0b0")   // 右侧深灰阴影

// 压力-体积坐标系关键坐标（原图像素）
#let ox = 70                     // 纵轴 x
#let oy = 523                     // 横轴 y
#let p1y = 123                    // 上限工作压力 p1 水平线
#let p0y = 374                    // 平均工作压力 p0 水平线
#let v1x = 343                    // V1 竖线
#let v1px = 433                   // V1' 竖线
#let v0x = 643                    // V0 竖线

// 曲线 1（从 (343,123) 到 (643,370)）逐点量取值
#let curve1 = (
  (343, 123), (360, 153), (380, 175), (400, 197), (420, 218), (440, 238),
  (460, 256), (480, 274), (500, 289), (520, 304), (540, 317), (560, 329),
  (580, 340), (600, 351), (620, 362), (643, 374),
)
// 曲线 2（从 (433,123) 到 (643,370)）逐点量取值
#let curve2 = (
  (433, 123), (440, 135), (460, 158), (480, 193), (500, 220), (520, 244),
  (540, 266), (560, 287), (580, 308), (600, 328), (620, 349), (643, 374),
)

// 实心三角箭头（用于坐标轴末端）
#let solid-head(x, y, dir) = {
  let w = 10
  let l = 22
  if dir == "up" {
    draw.line(P(x - w, y + l), P(x, y), P(x + w, y + l), close: true, fill: c-ink, stroke: none)
  } else {
    draw.line(P(x - l, y - w), P(x, y), P(x - l, y + w), close: true, fill: c-ink, stroke: none)
  }
}

#canvas({
  draw.rect(P(0, 0), P(790, 633), fill: white, stroke: none)

  // --- 1. 阴影面积（先画，位于曲线/圆点之下）---
  // 左侧浅灰：x∈[v1x, v0x]，上边界为曲线 1（后画的深灰会覆盖其右半部分下方）
  let poly1 = curve1 + ((v0x, oy), (v1x, oy))
  draw.line(..poly1.map(p => P(p.at(0), p.at(1))), close: true, fill: c-gray1, stroke: none)
  // 右侧深灰：x∈[v1px, v0x]，上边界为曲线 2
  let poly2 = curve2 + ((v0x, oy), (v1px, oy))
  draw.line(..poly2.map(p => P(p.at(0), p.at(1))), close: true, fill: c-gray2, stroke: none)

  // --- 2. 参考线：p1、p0 水平线，V1、V1'、V0 竖线 ---
  draw.line(P(ox, p1y), P(v1px + 14, p1y), stroke: 0.9pt + c-ink)
  draw.line(P(ox, p0y), P(v0x, p0y), stroke: 0.9pt + c-ink)
  draw.line(P(v1x, p1y), P(v1x, oy), stroke: 1.4pt + c-ink)
  draw.line(P(v1px, p1y), P(v1px, oy), stroke: 1.4pt + c-ink)
  draw.line(P(v0x, p0y), P(v0x, oy), stroke: 1.4pt + c-ink)

  // --- 3. 两条压缩曲线与刚度割线（虚线）---
  draw.line(..curve1.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)
  draw.line(..curve2.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + c-ink)
  draw.line(P(433, 123), P(643, 374), stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"))
  // 刚度切线（过顶部圆点、比割线更陡的细实线）
  draw.line(P(390, 212), P(452, 57), stroke: 0.9pt + c-ink)

  // --- 4. 三个工作点（白底圆点）---
  for (cx, cy) in ((343, 123), (433, 123), (643, 374)) {
    draw.circle(P(cx, cy), radius: 15 * u, fill: white, stroke: 1.2pt + c-ink)
  }

  // --- 5. 坐标轴（带实心箭头）---
  draw.line(P(ox, oy), P(ox, 26), stroke: 1.2pt + c-ink)
  solid-head(ox, 14, "up")
  draw.line(P(ox, oy), P(762, oy), stroke: 1.2pt + c-ink)
  solid-head(774, oy, "right")
  // 横轴下方细边线（原图底部有一条浅灰水平线）
  draw.line(P(ox, oy), P(690, oy), stroke: 0.6pt + rgb("#777777"))

  // --- 6. 轴标题与文字标注 ---
  // 纵轴标题（旋转 -90°，从下往上读）
  draw.content(P(22, 255), text(size: 12pt, rotate(-90deg, reflow: true)[压力 p]), anchor: "center")
  // 横轴标题
  draw.content(P(338, 612), text(size: 12pt)[体积 V], anchor: "center")
  // 压力带说明
  draw.content(P(143, 68), text(size: 12pt)[上限工作], anchor: "center")
  draw.content(P(143, 99), text(size: 12pt)[压力 p1], anchor: "center")
  draw.content(P(143, 321), text(size: 12pt)[平均工作], anchor: "center")
  draw.content(P(143, 358), text(size: 12pt)[压力 p0], anchor: "center")

  // 过程功公式（绝对值积分）
  draw.content(
    P(585, 52),
    text(size: 15pt)[$|W_(01)| = | integral_(V_0)^(V_1) p dif V |$],
    anchor: "center",
  )
  // 刚度标注
  draw.content(P(595, 205), text(size: 12pt)[刚度 K = Δp/ΔV], anchor: "center")

  // 体积刻度标签 V1 / V1' / V0
  draw.content(P(v1x, 548), text(size: 12pt)[$V_1$], anchor: "center")
  draw.content(P(v1px, 548), text(size: 12pt)[$V_1'$], anchor: "center")
  draw.content(P(v0x, 548), text(size: 12pt)[$V_0$], anchor: "center")
})
