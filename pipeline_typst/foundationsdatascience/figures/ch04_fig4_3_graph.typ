// 图 4.3：二维环面上的 3×3 马尔可夫链状态图（含自环与环绕边）
#set page(width: 12cm, height: 14.64cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 855.0
#let PH = 1043.0
#let u = 12cm / PW
#let P(x, y) = (x * u, -y * u)

// 节点中心坐标：列 1..3，行 3..1（行号从上到下递减）
#let xs = (108, 342, 562)
#let ys = (400, 648, 892)
#let R = 62

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 网格边（横、竖）
  for r in range(3) {
    for c in range(2) {
      draw.line(P(xs.at(c) + R, ys.at(r)), P(xs.at(c + 1) - R, ys.at(r)), stroke: 1.2pt)
    }
  }
  for c in range(3) {
    for r in range(2) {
      draw.line(P(xs.at(c), ys.at(r) + R), P(xs.at(c), ys.at(r + 1) - R), stroke: 1.2pt)
    }
  }

  // 环绕边：每行左右首尾相连（绕外侧的大弧）
  // 第 3 行（上）：从右节点绕过上方到左节点
  draw.bezier(P(xs.at(2) + R, 330), P(760, 170), P(60, 170), P(xs.at(0) - R, 330), stroke: 1.0pt)
  // 第 2 行（中）：从右节点绕过右侧/上方到左节点
  draw.bezier(P(xs.at(2) + R, 600), P(790, 520), P(20, 520), P(xs.at(0) - R, 600), stroke: 1.0pt)
  // 第 1 行（下）：从右节点绕过下方到左节点
  draw.bezier(P(xs.at(2) + R, 960), P(760, 1090), P(60, 1090), P(xs.at(0) - R, 960), stroke: 1.0pt)

  // 环绕边：每列上下首尾相连（绕左侧/右侧的大弧）
  draw.bezier(P(60, ys.at(2) + 20), P(10, 1080), P(10, 250), P(60, ys.at(0) - 20), stroke: 1.0pt)
  draw.bezier(P(xs.at(2) + 60, ys.at(2) + 20), P(800, 1080), P(800, 250), P(xs.at(2) + 60, ys.at(0) - 20), stroke: 1.0pt)

  // 每个节点：自环 + 标签 + 下方权值
  let vals = (
    ([$3,1$], [$1/6$]), ([$3,2$], [$1/6$]), ([$3,3$], [$1/12$]),
    ([$2,1$], [$1/8$]), ([$2,2$], [$1/6$]), ([$2,3$], [$1/12$]),
    ([$1,1$], [$1/3$]), ([$1,2$], [$1/4$]), ([$1,3$], [$1/6$]),
  )
  for r in range(3) {
    for c in range(3) {
      let cx = xs.at(c)
      let cy = ys.at(r)
      draw.circle(P(cx, cy), radius: R * u, stroke: 1.2pt, fill: white)
      draw.content(P(cx, cy - 4), anchor: "center", text(size: 12pt, vals.at(r * 3 + c).at(0)))
      draw.content(P(cx - 25, cy + R + 30), anchor: "center", text(size: 9pt, vals.at(r * 3 + c).at(1)))
    }
  }

  // 列和（顶部）
  draw.content(P(112, 65), anchor: "center", text(size: 10pt)[$5/8$])
  draw.content(P(342, 65), anchor: "center", text(size: 10pt)[$7/12$])
  draw.content(P(575, 65), anchor: "center", text(size: 10pt)[$1/3$])
  // 行和（右侧）
  draw.content(P(772, 400), anchor: "center", text(size: 10pt)[$5/12$])
  draw.content(P(772, 648), anchor: "center", text(size: 10pt)[$3/8$])
  draw.content(P(772, 892), anchor: "center", text(size: 10pt)[$3/4$])
})
