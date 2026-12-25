// 原图：figures/ch17_01.png（866×197px）。时间网络 vs 静态网络对比：
// 左侧五个小面板分别为周一至周五的每日互动网络（节点数少、边稀疏），
// 右侧“Static network of the whole week”把一周所有互动合并后得到的稠密静态网络。
// 橙色/黄色圆点为参与者，灰色细线为当日互动关系。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 866
#let H = 197
#let u = 15.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 15cm, height: 15 * 197 / 866 * 1cm, margin: 0pt, fill: white)

// 相对节点坐标（以各面板中心为原点；p0 顶部 111，p1 左 127，p2 右 92，p3 中 138，p4 下 163，p5 左下 148，p6 最下偏左 118）
#let rel = ((0, -36), (-34, -6), (34, -18), (6, -4), (18, 30), (-18, 28), (-30, 44))
#let labels = ("111", "127", "92", "138", "163", "148", "118")
#let colors = ("#c8741e", "#e8942e", "#e8b84a", "#d88a2a", "#e8942e", "#e8b044", "#e8d27a")

// 各面板的连线（节点索引对）：周一/周二较密，周三递减，周四/周五近乎孤立
#let day-edges = (
  ((0,1),(0,2),(0,3),(1,2),(1,3),(1,5),(2,3),(2,6),(3,4),(3,5),(4,5),(4,6)),
  ((0,1),(0,2),(0,3),(1,2),(1,3),(1,5),(2,3),(2,6),(3,4),(3,5),(4,5),(4,6),(1,4)),
  ((0,1),(0,2),(0,3),(1,5),(2,4),(3,5),(3,6),(4,6)),
  (),
  (),
)
#let centers = ((68, 88), (200, 88), (332, 88), (475, 88), (612, 88))
#let daynames = ("Monday", "Tuesday", "Wednesday", "Thursday", "Friday")
// 周四/周五仍有少量连线（原图：周四是零星横线，周五无）
#let day-edges-extra = (
  (),
  (),
  (),
  ((0,1),(2,3),(4,5)),
  (),
)

#let draw-panel(cx, cy, edges, draw-nodes: true) = {
  for e in edges {
    let (a, b) = e
    let x1 = cx + rel.at(a).at(0)
    let y1 = cy + rel.at(a).at(1)
    let x2 = cx + rel.at(b).at(0)
    let y2 = cy + rel.at(b).at(1)
    draw.line(P(x1, y1), P(x2, y2), stroke: 0.5pt + rgb("#c8c8c8"))
  }
  if draw-nodes {
    for (i, r) in rel.enumerate() {
      let x = cx + r.at(0)
      let y = cy + r.at(1)
      let rad = if i == 0 { 7.5 } else { 6.5 }
      draw.circle(P(x, y), radius: rad * u * 1cm, fill: rgb(colors.at(i)), stroke: 0.4pt + rgb("#ffffff"))
      draw.content(P(x, y), text(font: "Arial", size: 3.2pt, fill: rgb("#3a2a1a"))[#labels.at(i)], padding: 0pt)
    }
  }
}

#context canvas({
  BG(P, W, H)
  // 顶部说明文字
  draw.content(P(40, 6), text(font: "Arial", size: 8.6pt, fill: rgb("#111111"))[A network contains only the interaction for each day of the week], anchor: "north-west", padding: 0pt)
  draw.content(P(690, 10), text(font: "Arial", size: 8.6pt, fill: rgb("#111111"), align(left)[Static network of the#linebreak()whole week]), anchor: "north-west", padding: 0pt)
  // 五个每日面板
  for i in range(5) {
    let (cx, cy) = centers.at(i)
    let edges = day-edges.at(i) + day-edges-extra.at(i)
    draw-panel(cx, cy, edges)
    draw.content(P(cx, 168), text(font: "Arial", size: 11pt, fill: rgb("#3a3a3a"))[#daynames.at(i)], padding: 0pt)
  }
  // 右侧静态网络：同一组节点 + 更密的连线
  let cx = 790
  let cy = 86
  let static-edges = ((0,1),(0,2),(0,3),(0,4),(0,5),(1,2),(1,3),(1,4),(1,5),(1,6),(2,3),(2,4),(2,5),(2,6),(3,4),(3,5),(3,6),(4,5),(4,6),(5,6),(0,6),(1,0),(3,0),(4,6))
  draw-panel(cx, cy, static-edges)
})
