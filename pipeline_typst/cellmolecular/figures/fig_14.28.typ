// =====================================================================
// 图 14.28 —— DNA 转座子介导的外显子改组（CeTZ 手工重绘）
// 原图：fig_14.28.png（1230×931 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1230
#let H = 931
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#2A8A1A")
#let red = rgb("#E01A1A")
#let blue = rgb("#1A1AE8")
#let purple = rgb("#B8B0E0")
#let orange = rgb("#E88020")
#let gray = rgb("#8A8A8A")
// 基因横线 + 虚线端
#let gene-line(y) = {
  draw.line(P(140, y), P(1260, y), stroke: 2.4pt)
  draw.line(P(140, y + 38), P(1260, y + 38), stroke: 2.4pt)
  for k in range(7) {
    draw.line(P(150 + k * 10, y), P(156 + k * 10, y), stroke: 2.4pt)
    draw.line(P(150 + k * 10, y + 38), P(156 + k * 10, y + 38), stroke: 2.4pt)
  }
}
// 外显子绿框
#let exon(x0, x1, y, fillc) = draw.rect(P(x0, y), P(x1, y + 38), fill: fillc, stroke: none)
// 转座子（蓝块 + 两侧淡紫）
#let transposon(x0, x1, y) = {
  draw.rect(P(x0, y), P(x0 + 16, y + 38), fill: purple, stroke: none)
  draw.rect(P(x0 + 16, y), P(x1 - 16, y + 38), fill: blue, stroke: none)
  draw.rect(P(x1 - 16, y), P(x1, y + 38), fill: purple, stroke: none)
}
// 向下箭头
#let down(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: 4pt)
  draw.line(P(x - 12, y1 - 20), P(x, y1), P(x + 12, y1 - 20), stroke: 4pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(615, 45), text(size: 11.65pt, weight: "bold", fill: ink)[DNA转座子介导的], anchor: "center")
  draw.content(P(615, 118), text(size: 11.65pt, weight: "bold", fill: ink)[外显子改组], anchor: "center")
  // gene A
  draw.content(P(60, 245), text(size: 11.06pt, weight: "bold", fill: green)[基因A], anchor: "start")
  gene-line(230)
  exon(255, 385, 230, rgb("#2A9A1A"))
  exon(580, 685, 230, rgb("#2A9A1A"))
  exon(985, 1105, 230, rgb("#2A9A1A"))
  transposon(435, 540, 230)
  transposon(715, 820, 230)
  draw.content(P(290, 192), text(size: 8.73pt, weight: "bold", fill: green)[外显子1], anchor: "center")
  draw.content(P(632, 192), text(size: 8.73pt, weight: "bold", fill: green)[外显子2], anchor: "center")
  draw.content(P(1045, 192), text(size: 8.73pt, weight: "bold", fill: green)[外显子3], anchor: "center")
  draw.content(P(485, 315), text(size: 8.73pt, weight: "bold", fill: blue)[转座子], anchor: "center")
  draw.content(P(768, 315), text(size: 8.73pt, weight: "bold", fill: blue)[转座子], anchor: "center")
  // 转座酶箭头
  down(635, 320, 405)
  draw.content(P(660, 385), text(size: 8.73pt, weight: "bold", fill: ink)[转座酶], anchor: "west")
  // excised transposon
  transposon(440, 545, 420)
  draw.rect(P(545, 420), P(682, 458), fill: rgb("#2A9A1A"), stroke: none)
  transposon(682, 790, 420)
  draw.content(P(810, 448), text(size: 9.9pt, weight: "bold", fill: ink)[切除的转座子], anchor: "west")
  // 第二个箭头
  down(635, 475, 560)
  draw.content(P(660, 520), text(size: 8.73pt, weight: "bold", fill: ink)[转座酶], anchor: "west")
  // gene B
  draw.content(P(60, 592), text(size: 11.06pt, weight: "bold", fill: red)[基因 B], anchor: "start")
  gene-line(580)
  exon(370, 580, 580, orange)
  exon(720, 885, 580, orange)
  draw.content(P(465, 560), text(size: 8.73pt, weight: "bold", fill: red)[外显子1], anchor: "center")
  draw.content(P(800, 560), text(size: 8.73pt, weight: "bold", fill: red)[外显子2], anchor: "center")
  // 第三个箭头
  down(630, 625, 700)
  draw.content(P(360, 660), text(size: 8.73pt, weight: "bold", fill: ink)[转座子侧翼], anchor: "center")
  draw.content(P(360, 692), text(size: 8.73pt, weight: "bold", fill: ink)[插入到], anchor: "center")
  draw.content(P(660, 655), text(size: 8.73pt, weight: "bold", fill: green)[基因A的外显子2], anchor: "west")
  draw.content(P(660, 692), text(size: 8.73pt, weight: "bold", fill: red)[基因 B], anchor: "west")
  // 最终 gene B
  draw.content(P(60, 775), text(size: 11.06pt, weight: "bold", fill: red)[基因 B], anchor: "start")
  gene-line(760)
  exon(270, 460, 760, orange)
  transposon(500, 600, 760)
  exon(640, 750, 760, rgb("#2A9A1A"))
  transposon(790, 880, 760)
  exon(935, 1125, 760, orange)
  // 底部说明
  draw.content(P(615, 845), text(size: 11.65pt, weight: "bold", fill: ink)[The 2#super[nd] exon in #text(fill: red)[基因 B] is], anchor: "center")
  draw.content(P(615, 908), text(size: 11.65pt, weight: "bold", fill: ink)[a copy of exon 2 from #text(fill: green)[基因A]], anchor: "center")
})
