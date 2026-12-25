// 图 14.6：修剪后的过程图（按频次标注节点与转换）——单幅图，去掉原图重复的下半幅。
#set page(width: 14.0cm, height: 14.0cm * 560 / 920, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_ch14_clean.typ": draw-pmap

#let vals = (
  ("start", 0), ("assignment", 7389), ("course", 25293), ("practicals", 10020),
  ("group", 32748), ("instructions", 6474), ("end", 0),
)
#let edges = (
  ("start", "assignment", 0, "793"),
  ("start", "course", 38, "9069"),
  ("start", "group", -150, "2129"),
  ("start", "group", 185, "542"),
  ("start", "instructions", 70, "125"),
  ("assignment", "group", -122, "1253"),
  ("assignment", "group", -98, "313"),
  ("assignment", "group", -76, "219"),
  ("assignment", "group", -138, "927"),
  ("assignment", "practicals", -48, "148"),
  ("assignment", "practicals", -28, "153"),
  ("assignment", "course", 22, "1280"),
  ("assignment", "course", 48, "1608"),
  ("course", "group", -40, "6089"),
  ("course", "group", -22, "6885"),
  ("course", "instructions", 42, "2566"),
  ("course", "instructions", 58, "2246"),
  ("course", "instructions", 8, "158"),
  ("practicals", "group", -18, "361"),
  ("practicals", "group", -4, "324"),
  ("practicals", "course", 28, "1960"),
  ("practicals", "course", 48, "1651"),
  ("practicals", "instructions", 18, "175"),
  ("practicals", "instructions", 32, "203"),
  ("practicals", "end", 50, "782"),
  ("practicals", "end", 68, "654"),
  ("group", "end", 0, "2912"),
  ("group", "instructions", 32, "3306"),
  ("instructions", "group", -24, "1286"),
  ("instructions", "course", 22, "1266"),
  ("instructions", "end", 0, "693"),
)
#let loops = (
  ("assignment", "4344"), ("practicals", "6631"),
  ("group", "22479"), ("instructions", "2392"),
)
#context canvas({
  import draw: *
  draw.rect((0pt, 0pt), (14.0cm, -14.0cm * 560 / 920), fill: white, stroke: none)
  draw-pmap(vals, edges, loops, 32748)
})
