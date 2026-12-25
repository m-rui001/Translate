// =====================================================================
// 图 8.23 —— GitHub 项目中语言/文件类型的共现网络（节点框 + 连线）
// 原图：figures/8.23.png（755×549 px）
// 橙色节点框内为语言/扩展名缩写（椭圆与原图一致大小），
// 连线宽度、颜色、透明度表示共现次数；下方蓝色大节点为 ANSI C。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 755
#set page(width: W*1cm, height: 549 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let OR = rgb("#F7A23B")
#let BL = rgb("#6A8CE0")
#let ED = rgb("#B04A30")

#let nodes = (
  (73,50,"c",26,15),(100,120,"sh",26,15),(80,210,"asm",28,15),(75,300,"pl",24,15),
  (60,80,"cpp",30,15),(120,300,"cpp",30,15),(40,340,"py",26,15),(135,40,"cpp",30,15),
  (160,110,"ml",24,15),(170,200,"sh",26,15),(155,240,"c",24,15),(210,330,"pl",24,15),
  (230,400,"sh",24,15),(290,340,"java",32,15),(350,430,"pl",24,15),(340,490,"c",24,15),
  (400,430,"py",26,15),(420,490,"c",24,15),(470,470,"c",24,15),(520,480,"cpp",30,15),
  (560,460,"c",24,15),(620,480,"java",32,15),(650,450,"c",24,15),(690,470,"py",26,15),
  (350,520,"ANSI C",150,34),
)

#context canvas({
  draw.rect(P(0, 0), P(755, 549), fill: white, stroke: none)
  // 连线
  let edges = ((0,1),(0,4),(0,7),(1,4),(1,8),(1,9),(2,3),(4,5),(4,2),(5,10),(6,3),(7,8),(7,9),(8,9),(9,10),(10,11),(11,12),(12,13),(13,14),(14,15),(15,16),(16,17),(17,18),(18,19),(19,20),(20,21),(21,22),(22,23),(13,24),(14,24),(16,24),(18,24),(20,24),(22,24),(9,16),(11,19))
  for (a, b) in edges {
    let na = nodes.at(a); let nb = nodes.at(b)
    draw.line(P(na.at(0), na.at(1)), P(nb.at(0), nb.at(1)), stroke: (paint: ED, thickness: 0.5pt))
  }
  for (x, y, t, w, h) in nodes {
    let col = if t == "ANSI C" { BL } else { OR }
    draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: col, stroke: 0.7pt + K, radius: 2pt)
    draw.content(P(x, y), text(size: if t == "ANSI C" { 13pt } else { 7pt }, fill: if t == "ANSI C" { rgb("#FFFFFF") } else { K })[#t], anchor: "center")
  }
})
