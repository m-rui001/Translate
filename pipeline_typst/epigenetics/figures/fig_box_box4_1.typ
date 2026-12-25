// 专栏图 4.1：S2 细胞中 msl2 和 mof 的敲低
// a Western 分析（原始条带裁剪保留）；b H4K16ac 富集热图（原始数据裁剪保留）。
// 周围栏目、染色体区段与图例全部以中文重排标注。
#set page(width: 13cm, height: (13 * 1720 / 1000) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 1720
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let red = rgb("#c00000")

#place(top + left, dx: (355 * u) * 1cm, dy: (130 * u) * 1cm, image("_assets/box4_1_blot.png", width: (430 * u) * 1cm, height: (294 * u) * 1cm))
#place(top + left, dx: (350 * u) * 1cm, dy: (500 * u) * 1cm, image("_assets/box4_1_heatmap.png", width: (441 * u) * 1cm, height: (1164 * u) * 1cm))

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: none, stroke: none)

  // ================= 面板 a：Western 分析 =================
  draw.content(P(80, 122), text(size: 14pt, weight: "bold", fill: ink)[a], anchor: "west")
  // 转染处理（列）
  draw.content(P(422, 98), text(size: 9.5pt, fill: ink)[Mock对照], anchor: "center")
  draw.content(P(562, 98), text(size: 9.5pt, fill: ink)[msl2 RNAi], anchor: "center")
  draw.content(P(712, 98), text(size: 9.5pt, fill: ink)[mof RNAi], anchor: "center")
  // 抗体（行）
  draw.content(P(340, 177), text(size: 10.5pt, fill: ink)[αMSL2], anchor: "east")
  draw.content(P(340, 281), text(size: 10.5pt, fill: ink)[αMOF], anchor: "east")
  draw.content(P(340, 379), text(size: 10.5pt, fill: ink)[αTUB], anchor: "east")

  // ================= 面板 b：H4K16ac 热图 =================
  draw.content(P(80, 520), text(size: 14pt, weight: "bold", fill: ink)[b], anchor: "west")
  draw.content(P(420, 478), text(size: 9.5pt, fill: ink)[Mock对照], anchor: "center")
  draw.content(P(562, 478), text(size: 9.5pt, fill: ink)[msl2 RNAi], anchor: "center")
  draw.content(P(712, 478), text(size: 9.5pt, fill: ink)[mof RNAi], anchor: "center")

  // 左上说明
  draw.content(P(70, 438), text(size: 10pt, weight: "bold", fill: ink)[表达基因], anchor: "west")
  draw.content(P(70, 474), text(size: 8.5pt, fill: rgb("#555555"))[（每行一个基因）], anchor: "west")

  // 左侧：染色体区段
  draw.content(P(330, 731), text(size: 10.5pt, weight: "bold", fill: red)[X 染色体], anchor: "east")
  draw.content(P(330, 1382), text(size: 10.5pt, weight: "bold", fill: ink)[3 号染色体右臂], anchor: "east")

  // 右侧：区段括号与标签（Xa–Xc 为 X 染色体；Aa–Ac 为 3 号染色体右臂）
  let brk(x, y1, y2, lab, col) = {
    draw.line(P(x, y1), P(x, y2), stroke: 1.1pt + ink)
    draw.line(P(x - 9, y1), P(x + 9, y1), stroke: 1.1pt + ink)
    draw.line(P(x - 9, y2), P(x + 9, y2), stroke: 1.1pt + ink)
    draw.content(P(x + 18, (y1 + y2) / 2), text(size: 10pt, weight: "bold", fill: col)[#lab], anchor: "west")
  }
  brk(804, 502, 654, "Xa", red)
  brk(804, 663, 871, "Xb", red)
  brk(804, 882, 963, "Xc", red)
  brk(804, 998, 1213, "Aa", ink)
  brk(804, 1225, 1532, "Ab", ink)
  brk(804, 1544, 1658, "Ac", ink)

  // 底部图例
  draw.rect(P(300, 1690), P(342, 1712), fill: rgb("#32408c"), stroke: 0.6pt + rgb("#222a5e"))
  draw.content(P(352, 1701), text(size: 9.5pt, fill: ink)[低 H4K16ac（蓝色）], anchor: "west")
  draw.rect(P(640, 1690), P(682, 1712), fill: rgb("#e8e23c"), stroke: 0.6pt + rgb("#a8a020"))
  draw.content(P(692, 1701), text(size: 9.5pt, fill: ink)[高 H4K16ac（黄色）], anchor: "west")
})
