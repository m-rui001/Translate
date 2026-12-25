// 基因组区域层级注释示意图：TSS > Exon > Intron > Intergenic。原图 909×505。
#set page(width: 13cm, height: 7.222cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 13.0 / 909
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(909, 505), fill: white, stroke: none)
  // 标题
  draw.content(P(454, 40), text(size: 8.1pt)[层级注释], anchor: "center")
  // 左侧图例文字
  draw.content(P(16, 125), text(size: 7.3pt)[Category], anchor: "west")
  draw.content(P(258, 125), text(size: 7.3pt)[Rank], anchor: "west")
  let rows = (("TSS", "1.", 168), ("Exon", "2.", 224), ("Intron", "3.", 282), ("Intergenic", "4.", 340))
  for (name, rk, y) in rows {
    draw.content(P(16, y), text(size: 7.3pt)[#name], anchor: "west")
    draw.content(P(295, y), text(size: 7.3pt)[#rk], anchor: "center")
  }
  draw.content(P(16, 420), text(size: 7.3pt)[目标], anchor: "west")
  draw.content(P(16, 450), text(size: 7.3pt)[区域], anchor: "west")
  // 右侧基因模型（横向）
  let gx0 = 470
  // 主干线
  draw.line(P(gx0, 130), P(840, 130), stroke: 1.6pt + rgb("#999999"))
  // 外显子（深灰）
  draw.rect(P(580, 100), P(640, 152), fill: rgb("#666666"), stroke: none)
  draw.rect(P(640, 122), P(730, 138), fill: rgb("#666666"), stroke: none)
  draw.rect(P(730, 104), P(778, 156), fill: rgb("#666666"), stroke: none)
  // 基因范围竖线
  draw.line(P(468, 132), P(468, 362), stroke: 1.2pt + rgb("#555555"))
  draw.line(P(480, 132), P(480, 228), stroke: 1.2pt + rgb("#555555"))
  draw.line(P(630, 152), P(630, 350), stroke: 1.2pt + rgb("#555555"))
  draw.line(P(700, 152), P(700, 350), stroke: 1.2pt + rgb("#555555"))
  draw.line(P(850, 140), P(850, 350), stroke: 1.2pt + rgb("#555555"))
  // TSS（第 1 层，深红）
  draw.rect(P(480, 138), P(510, 164), fill: rgb("#b01010"), stroke: none)
  // Exon（第 2 层，粉红）
  draw.rect(P(540, 194), P(630, 220), fill: rgb("#f28a8a"), stroke: none)
  draw.rect(P(700, 194), P(780, 220), fill: rgb("#f28a8a"), stroke: none)
  // Intron（第 3 层，橙）
  draw.rect(P(630, 248), P(700, 274), fill: rgb("#f7b88a"), stroke: none)
  // Intergenic（第 4 层，灰）
  draw.rect(P(447, 300), P(472, 326), fill: rgb("#bfbfbf"), stroke: none)
  draw.rect(P(850, 300), P(875, 326), fill: rgb("#bfbfbf"), stroke: none)
  // Region of interest（深红条）
  draw.rect(P(440, 405), P(560, 432), fill: rgb("#b01010"), stroke: none)
})
