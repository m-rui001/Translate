// =====================================================================
// 图 10.1 —— rRNA 与细菌核糖体两个亚基（CeTZ 手工重绘）
// 原图：fig_10.1.png（1001×562 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1001
#let H = 562
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let ochre = rgb("#C9A00D")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(500, 30), text(size: 8.86pt, weight: "bold", fill: ink)[rRNA（核糖体RNA）], anchor: "center")
  draw.content(P(500, 82), text(size: 7.29pt, weight: "bold", fill: ink)[…part of ribosome #emph[结构]], anchor: "center")
  // 大亚基（不规则圆角块）
  draw.rect(P(365, 135), P(630, 345), radius: 60 * u, fill: ochre, stroke: 1.6pt)
  // 小亚基
  draw.rect(P(390, 330), P(620, 430), radius: 24 * u, fill: ochre, stroke: 1.6pt)
  // 两亚基之间的分界白线
  draw.bezier(P(372, 338), P(430, 322), P(520, 352), P(618, 335), stroke: 4pt)
  // 亚基内部文字
  draw.content(P(497, 225), text(size: 7.81pt, weight: "bold", fill: ink)[2个RNA + ~30], anchor: "center")
  draw.content(P(497, 270), text(size: 7.81pt, weight: "bold", fill: ink)[蛋白质], anchor: "center")
  draw.content(P(497, 368), text(size: 7.29pt, weight: "bold", fill: ink)[1 RNA + ~20], anchor: "center")
  draw.content(P(497, 408), text(size: 7.29pt, weight: "bold", fill: ink)[蛋白质], anchor: "center")
  // 左右标注
  draw.content(P(255, 270), text(size: 9.38pt, weight: "bold", fill: ink)[细菌的], anchor: "center")
  draw.content(P(255, 315), text(size: 9.38pt, weight: "bold", fill: ink)[核糖体], anchor: "center")
  draw.content(P(760, 300), text(size: 7.81pt, weight: "bold", fill: ink)[两个亚基], anchor: "center")
  // 底部说明
  draw.content(P(500, 480), text(size: 7.29pt, weight: "bold", fill: ink)[真核细胞具有更大的核糖体，具有更多的], anchor: "center")
  draw.content(P(500, 525), text(size: 7.29pt, weight: "bold", fill: ink)[蛋白质和额外的rRNA。], anchor: "center")
})
