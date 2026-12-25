// =====================================================================
// 图 2.8  空间相似性与时空相似性度量分类树
// 原图：fig_2_8.png（824×505 px）。两棵树：左 Spatial similarity、
// 右 Spatio-temporal similarity；白框/灰框分别表示类别与具体度量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.5
#let u = W / 824
#let H = 505
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Serif SC"), size: 7.5pt, lang: "zh")
#let grey = rgb("#e6e6e6")

// 方框 + 居中多行文字（逐行给定）
#let node(x1, y1, x2, y2, lines, fill: white, size: 8pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: 0.9pt + black)
  let lines = if type(lines) == array { lines } else { (lines,) }
  let n = lines.len()
  for (i, ln) in lines.enumerate() {
    let yy = (y1 + y2) / 2 + (i - (n - 1) / 2) * 15
    draw.content(P((x1 + x2) / 2, yy), text(size: size, ln), anchor: "center")
  }
}
#let link(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.7pt + black)

#canvas({
  draw.rect(P(0, 0), P(824, 505), fill: white, stroke: none)
  // ============ 左树 ============
  node(140, 6, 355, 40, ([空间相似性],))
  // 分支横线
  draw.line(P(140, 62), P(355, 62), stroke: 0.7pt + black)
  draw.line(P(247, 40), P(247, 62), stroke: 0.7pt + black)
  for x in (76, 237, 432) { link(x, 62, x, 82) }
  node(6, 82, 148, 146, ([空间数据], [相似性]))
  node(160, 82, 318, 146, ([基于运动方向], [的相似性]))
  node(336, 82, 502, 146, ([基于几何形状], [的相似性]))
  // 第三层
  link(76, 146, 76, 168)
  node(6, 168, 148, 218, ([欧氏距离],), fill: grey)
  link(237, 146, 237, 168)
  node(160, 168, 318, 218, ([轨迹], [match]), fill: grey)
  link(400, 146, 400, 168)
  node(336, 168, 502, 218, ([空间组合], [距离]), fill: grey)
  // 第四层
  link(237, 218, 237, 242)
  node(160, 242, 318, 304, ([运动模式串], [编辑距离]), fill: grey)
  link(400, 218, 400, 242)
  node(336, 242, 502, 304, ([Hausdorff–], [Fréchet 距离]), fill: grey)
  link(400, 304, 400, 328)
  node(336, 328, 502, 396, ([形状角], [度度量]), fill: grey)
  // ============ 右树 ============
  node(500, 6, 752, 40, ([时空相似性],))
  draw.line(P(500, 62), P(752, 62), stroke: 0.7pt + black)
  draw.line(P(626, 40), P(626, 62), stroke: 0.7pt + black)
  for x in (516, 704) { link(x, 62, x, 82) }
  node(436, 82, 640, 128, ([基于时间序列], [的相似性]))
  node(650, 82, 824, 128, ([基于移动速度], [的相似性]))
  // 左支
  link(538, 128, 538, 150)
  node(436, 150, 640, 196, ([时间弯曲], [距离]), fill: grey)
  link(538, 196, 538, 218)
  node(436, 218, 640, 264, ([编辑距离]), fill: grey)
  link(538, 264, 538, 286)
  node(436, 286, 640, 332, ([动态时间], [规整]), fill: grey)
  link(538, 332, 538, 354)
  node(436, 354, 640, 400, ([实数序列], [编辑距离]), fill: grey)
  link(538, 400, 538, 422)
  node(436, 422, 640, 468, ([最长公共], [子序列]), fill: grey)
  // 右支
  link(728, 128, 728, 150)
  node(650, 150, 824, 196, ([基于 DTW], [的方法]), fill: grey)
})
