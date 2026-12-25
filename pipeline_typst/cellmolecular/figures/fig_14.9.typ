// =====================================================================
// 图 14.9 —— 雌性三隐性 × 雄性显性纯合杂交的预期（CeTZ 手工重绘）
// 原图：fig_14.9.png（1285×581 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1285
#let H = 581
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gray = rgb("#B0B0B0")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(642, 34), text(size: 7.81pt, weight: "bold", fill: ink)[雌性三隐性杂交的预期（对于], anchor: "center")
  draw.content(P(642, 84), text(size: 7.81pt, weight: "bold", fill: ink)[具有相同基因纯合的雄性C、B和D基因], anchor: "center")
  // 两个灰框
  draw.rect(P(16, 120), P(635, 330), radius: 8 * u, stroke: stroke(paint: gray, thickness: 5pt))
  draw.rect(P(668, 120), P(1268, 330), radius: 8 * u, stroke: stroke(paint: gray, thickness: 5pt))
  // 左框文字
  draw.content(P(35, 155), text(size: 7.81pt, fill: ink)[Eggs (from females producing #text(style: "italic")[有色]], anchor: "west")
  draw.content(P(35, 200), text(size: 7.81pt, fill: ink)[kernels) homozygous for #text(style: "italic")[隐性]], anchor: "west")
  draw.content(P(35, 245), text(size: 7.81pt, fill: ink)[3个基因的等位基因：], anchor: "west")
  draw.content(P(340, 300), text(size: 7.81pt, weight: "bold", fill: ink)[CCbzbz\_ \_（无 Ds 基因）], anchor: "center")
  // 右框文字
  draw.content(P(690, 155), text(size: 7.81pt, fill: ink)[雄性产生的花粉（精子）], anchor: "west")
  draw.content(P(690, 200), text(size: 7.81pt, fill: ink)[#text(style: "italic")[无色籽粒）纯合子]], anchor: "west")
  draw.content(P(690, 245), text(size: 7.81pt, fill: ink)[#text(style: "italic")[显性] alleles of the 3 genes:], anchor: "west")
  draw.content(P(990, 300), text(size: 7.81pt, weight: "bold", fill: ink)[C’C’BzBzDsDs], anchor: "center")
  // 花括号
  draw.line(P(375, 365), P(375, 395), P(620, 395), P(620, 365), stroke: 3pt)
  draw.line(P(370, 365), P(375, 395), stroke: 3pt)
  draw.line(P(830, 365), P(925, 365), P(935, 395), P(940, 365), stroke: 3pt)
  draw.line(P(935, 395), P(935, 420), stroke: 3pt)
  // 花括号下文字
  draw.content(P(650, 395), text(size: 8.93pt, weight: "bold", fill: ink)[孟德尔亲本杂交……], anchor: "center")
  // 分叉箭头
  draw.line(P(645, 425), P(645, 460), stroke: 3pt)
  draw.line(P(645, 460), P(480, 470), stroke: 3pt)
  draw.line(P(495, 460), P(478, 470), P(497, 478), stroke: 3pt)
  draw.line(P(645, 460), P(805, 470), stroke: 3pt)
  draw.line(P(790, 460), P(807, 470), P(790, 478), stroke: 3pt)
  // 左侧基因型
  draw.content(P(350, 505), text(size: 9.49pt, weight: "bold", fill: ink)[C’CBzbz\_Ds], anchor: "center")
  draw.content(P(350, 552), text(size: 7.81pt, fill: ink)[二倍体受精卵], anchor: "center")
  // 右侧基因型
  draw.content(P(985, 505), text(size: 9.49pt, weight: "bold", fill: ink)[C’CCBzbzbz\_ \_Ds], anchor: "center")
  draw.content(P(930, 540), text(size: 7.26pt, fill: ink)[三倍体糊粉层细胞；预期], anchor: "center")
  draw.content(P(930, 565), text(size: 7.26pt, fill: ink)[表型 = 全部无色籽粒], anchor: "center")
})
