// 专栏图 4.2：染色体范围的组蛋白 H4 低乙酰化由 Xist 触发，独立于基因沉默
// 底图为荧光显微照片拼图；其上覆盖中文栏目名与图例标注。
#set page(width: 13cm, height: (13 * 1140 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 1140
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let bg = rgb("#dee5f4")
#let ink = rgb("#1a1a1a")

#place(top + left, image("fig_box_box4_2.png", width: 13cm, height: (13 * 1057 / 1511) * 1cm))

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: none, stroke: none)

  // ===== 覆盖原英文栏目名并写入中文 =====
  draw.rect(P(284, 56), P(376, 94), fill: bg, stroke: none)
  draw.content(P(332, 75), text(size: 8.4pt, weight: "bold", fill: ink)[H4 乙酰化（H4ac）], anchor: "center")

  draw.rect(P(595, 56), P(685, 94), fill: bg, stroke: none)
  draw.content(P(645, 75), text(size: 8.4pt, weight: "bold", fill: ink)[DAPI（DNA）], anchor: "center")

  draw.rect(P(900, 54), P(1031, 98), fill: bg, stroke: none)
  draw.content(P(966, 75), text(size: 8.4pt, weight: "bold", fill: ink)[合并], anchor: "center")

  // ===== 覆盖 “X paint” 并写入中文 =====
  draw.rect(P(1120, 356), P(1266, 404), fill: rgb("#180b0e"), stroke: none)
  draw.content(P(1136, 381), text(size: 8.2pt, weight: "bold", fill: rgb("#ef4570"))[X 染色体涂染], anchor: "west")

  // ===== 右侧留白：放大说明与光色图例 =====
  draw.content(P(1330, 466), text(size: 8.4pt, weight: "bold", fill: ink)[放大], anchor: "west")
  draw.content(P(1330, 496), text(size: 7.4pt, fill: ink)[（携带活性], anchor: "west")
  draw.content(P(1330, 520), text(size: 7.4pt, fill: ink)[基因的 X], anchor: "west")
  draw.content(P(1330, 544), text(size: 7.4pt, fill: ink)[染色体）], anchor: "west")
  draw.line(P(1332, 590), P(1312, 600), stroke: 1.4pt + ink, mark: (end: "stealth", fill: ink))

  draw.rect(P(1332, 760), P(1348, 774), fill: rgb("#20c060"), stroke: 0.5pt + rgb("#118844"))
  draw.content(P(1356, 767), text(size: 7.4pt, fill: ink)[H4ac], anchor: "west")
  draw.rect(P(1332, 792), P(1348, 806), fill: rgb("#e03060"), stroke: 0.5pt + rgb("#a01030"))
  draw.content(P(1356, 799), text(size: 7.4pt, fill: ink)[X 涂染], anchor: "west")
  draw.rect(P(1332, 824), P(1348, 838), fill: rgb("#cccccc"), stroke: 0.5pt + rgb("#777777"))
  draw.content(P(1356, 831), text(size: 7.4pt, fill: ink)[DAPI], anchor: "west")

  // ===== 底部注释条（分两行，避免超出版心）=====
  draw.rect(P(0, 1057), P(W, H), fill: rgb("#f6f8fb"), stroke: none)
  draw.line(P(0, 1057), P(W, 1057), stroke: 0.8pt + rgb("#c5ccd6"))
  draw.content(P(46, 1080), text(size: 7.2pt, fill: rgb("#333333"))[注：H4ac 为乙酰化组蛋白 H4（绿色）；X 涂染为 X 染色体涂染探针（红色）。], anchor: "west")
  draw.content(P(46, 1112), text(size: 7.2pt, fill: rgb("#333333"))[Xiag 表示携带活性基因的 X 染色体；白色箭头指示所分析的 X 或 Y 染色体。], anchor: "west")
})
