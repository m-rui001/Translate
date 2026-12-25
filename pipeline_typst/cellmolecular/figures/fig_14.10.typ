// =====================================================================
// 图 14.10 —— 杂交的预期三倍体糊粉层细胞基因型（CeTZ 手工重绘）
// 原图：fig_14.10.png（1213×646 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1213
#let H = 646
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let lpurple = rgb("#D0B8E8")
#let lpurple2 = rgb("#E0D0F0")
#let yellow = rgb("#F0C020")
#let lyellow = rgb("#F0E0A0")
#let cyan = rgb("#90E0F0")
#let lcyan = rgb("#C8E8F0")
// 染色体杆
#let chrom(y, h: 44) = draw.rect(P(90, y), P(930, y + h), fill: white, stroke: 2pt)
// 基因框
#let gene(x, y, w, h, fillc, lab) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: fillc, stroke: 1.4pt)
  draw.content(P(x + w / 2, y + h / 2), text(size: 6.77pt, weight: "bold", fill: ink, lab), anchor: "center")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(600, 38), text(size: 7.81pt, weight: "bold", fill: ink)[Expected of #text(style: "italic")[三倍体酵母]rone Cell Genotypes From the], anchor: "center")
  draw.content(P(600, 88), text(size: 7.81pt, weight: "bold", fill: ink)[图14.9中的交叉], anchor: "center")
  // 雌性符号与染色体
  draw.circle(P(42, 136), radius: 16 * u, stroke: 2pt)
  draw.line(P(42, 152), P(42, 166), stroke: 2pt)
  draw.line(P(32, 166), P(52, 166), stroke: 2pt)
  draw.line(P(42, 166), P(42, 182), stroke: 2pt)
  chrom(112)
  gene(292, 112, 80, 44, lpurple, [C])
  gene(426, 112, 60, 44, yellow, [bz])
  // 雄性符号与染色体
  draw.circle(P(42, 200), radius: 16 * u, stroke: 2pt)
  draw.line(P(56, 188), P(70, 174), stroke: 2pt)
  draw.line(P(58, 176), P(70, 174), P(68, 186), stroke: 2pt)
  chrom(176)
  gene(292, 176, 80, 44, lpurple, [C’])
  gene(426, 176, 60, 44, yellow, [Bz])
  gene(750, 176, 60, 44, cyan, [Ds])
  // hybrid cross 粗箭头
  draw.line(P(470, 250), P(755, 392), stroke: 6pt)
  draw.line(P(722, 360), P(760, 396), P(714, 390), stroke: 6pt)
  draw.content(P(855, 292), text(size: 9.38pt, weight: "bold", fill: ink)[“杂种”杂交], anchor: "center")
  // 左侧说明
  draw.content(P(45, 450), text(size: 8.86pt, weight: "bold", fill: ink)[expected #text(style: "italic")[三倍体]], anchor: "west")
  draw.content(P(65, 505), text(size: 8.86pt, weight: "bold", style: "italic", fill: ink)[糊粉层细胞], anchor: "west")
  draw.content(P(150, 560), text(size: 8.86pt, weight: "bold", fill: ink)[基因型], anchor: "west")
  // 三条染色体
  chrom(415); gene(292, 415, 80, 44, lpurple, [C]); gene(426, 415, 60, 44, yellow, [bz])
  chrom(475); gene(292, 475, 80, 44, lpurple, [C]); gene(426, 475, 60, 44, yellow, [bz])
  chrom(535); gene(292, 535, 80, 44, lpurple, [C’]); gene(426, 535, 60, 44, yellow, [Bz]); gene(750, 535, 60, 44, cyan, [Ds])
})
