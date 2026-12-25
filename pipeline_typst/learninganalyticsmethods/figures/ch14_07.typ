// 图 14.7：绝对案例过程图（按案例覆盖数标注节点与转换）——单幅图，去掉原图重复的上半幅。
#set page(width: 14.0cm, height: 14.0cm * 560 / 920, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_ch14_clean.typ": draw-pmap

#let vals = (
  ("start", 0), ("assignment", 2218), ("course", 8203), ("practicals", 2455),
  ("group", 5221), ("instructions", 2407), ("end", 0),
)
#let edges = (
  ("start", "assignment", 0, "793"),
  ("start", "course", 38, "5069"),
  ("start", "group", -150, "2129"),
  ("start", "group", 185, "542"),
  ("assignment", "group", -122, "1253"),
  ("assignment", "group", -98, "293"),
  ("assignment", "group", -76, "195"),
  ("assignment", "group", -138, "927"),
  ("assignment", "practicals", -48, "127"),
  ("assignment", "course", 22, "1527"),
  ("assignment", "course", 48, "1243"),
  ("course", "group", -40, "3829"),
  ("course", "group", -22, "3367"),
  ("course", "instructions", 42, "1746"),
  ("course", "instructions", 58, "1464"),
  ("course", "instructions", 8, "126"),
  ("practicals", "group", -18, "300"),
  ("practicals", "group", -4, "295"),
  ("practicals", "course", 28, "1051"),
  ("practicals", "course", 48, "1356"),
  ("practicals", "instructions", 18, "161"),
  ("practicals", "instructions", 32, "181"),
  ("practicals", "instructions", 48, "150"),
  ("group", "end", 0, "2912"),
  ("group", "instructions", 32, "3366"),
  ("instructions", "group", -24, "1286"),
  ("instructions", "end", 0, "693"),
  ("practicals", "end", 50, "654"),
)
#let loops = (
  ("assignment", "1637"), ("course", "4546"), ("practicals", "778"),
  ("group", "4065"), ("instructions", "996"),
)
#context canvas({
  import draw: *
  draw.rect((0pt, 0pt), (14.0cm, -14.0cm * 560 / 920), fill: white, stroke: none)
  draw-pmap(vals, edges, loops, 8203)
})
