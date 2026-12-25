// 图 1.5  光学元件中的笛卡尔参考系与圆柱参考系
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 6.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 326
#let H = 139
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ========== 左：笛卡尔参考系 ==========
  draw.content(P(70, 20), anchor: "center", text(9pt)[笛卡尔坐标系])
  // 矩形光学元件框
  draw.rect(P(8, 44), P(144, 130), stroke: (paint: rgb("#4a6fb5"), thickness: 0.7pt), fill: none)
  // 坐标轴
  draw.line(P(0, 96), P(164, 96), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(28, 140), P(28, 30), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(20, 96), anchor: "center", text(9pt)[$O$])
  draw.content(P(20, 62), anchor: "center", text(9pt)[$Y$])
  draw.content(P(80, 106), anchor: "center", text(9pt)[$X$])
  // 粒子轨迹与投影
  draw.line(P(46, 76), P(64, 71), P(84, 68), P(102, 69), P(128, 66),
    stroke: (paint: black, thickness: 0.7pt))
  draw.circle(P(84, 68), radius: 0.09, fill: black, stroke: none)
  draw.content(P(84, 56), anchor: "center", text(9pt)[$m$])
  draw.line(P(28, 68), P(84, 68), stroke: (paint: black, thickness: 0.4pt, dash: "dotted"))
  draw.line(P(84, 68), P(84, 96), stroke: (paint: black, thickness: 0.4pt, dash: "dotted"))
  draw.content(P(124, 60), anchor: "center", text(7pt)[$dot(s)$])
  // ========== 右：圆柱参考系 ==========
  draw.content(P(258, 22), anchor: "center", text(9pt)[柱坐标系])
  // 两条径向边界线与圆弧（扇形）
  draw.line(P(190, 40), P(284, 132), stroke: (paint: rgb("#4a6fb5"), thickness: 0.7pt))
  draw.line(P(310, 40), P(284, 132), stroke: (paint: rgb("#4a6fb5"), thickness: 0.7pt))
  // 参考圆弧 R0
  draw.line(P(202, 62), P(222, 82), P(246, 94), P(270, 96), P(288, 91), P(303, 78),
    stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  draw.content(P(220, 88), anchor: "center", text(7pt, fill: rgb("#3a5fa8"))[$R_0$])
  // 外圆弧
  draw.line(P(214, 30), P(242, 38), P(268, 44), P(292, 44), P(310, 40),
    stroke: (paint: black, thickness: 0.6pt))
  // 局部坐标：径向 X，沿弧 Y
  draw.line(P(236, 114), P(232, 52), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(240, 82), anchor: "west", text(9pt)[$X$])
  draw.line(P(238, 56), P(284, 40), stroke: (paint: black, thickness: 0.4pt, dash: "dotted"),
    mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(258, 50), anchor: "center", text(9pt)[$Y$])
  draw.circle(P(248, 37), radius: 0.09, fill: black, stroke: none)
  draw.content(P(248, 27), anchor: "center", text(9pt)[$m$])
  // 角度 Delta T
  draw.circle(P(284, 132), radius: 0.08, fill: black, stroke: none)
  draw.content(P(281, 138), anchor: "center", text(9pt)[$O$])
  draw.line(P(272, 118), P(296, 117), stroke: (paint: rgb("#4a6fb5"), thickness: 0.5pt))
  draw.content(P(284, 111), anchor: "center", text(7pt, fill: rgb("#3a5fa8"))[$Delta T$])
})
