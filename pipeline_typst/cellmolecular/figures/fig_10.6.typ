// =====================================================================
// 图 10.6 —— 真核生物转录本加工（CeTZ 手工重绘）
// 原图：fig_10.6.png（1119×817 px）
// 左：pre-mRNA 剪接/加帽/加尾；中：rRNA 核苷甲基化与切割；右：tRNA 修剪修饰
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1119
#let H = 817
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1010F0")
#let purple = rgb("#8B1A8B")
#let teal = rgb("#1AC0A0")
#let green = rgb("#12961E")
// DNA 双线 + 外显子/内含子
#let dna(x0, x1, y, exons) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1pt)
  draw.line(P(x0, y + 26), P(x1, y + 26), stroke: 1pt)
  for e in exons {
    draw.rect(P(e.at(0), y), P(e.at(1), y + 26), fill: e.at(2), stroke: 1pt)
  }
}
// 向下粗箭头 + 右侧标签
#let down(x, y0, y1, lab, lx) = {
  draw.line(P(x, y0), P(x, y1), stroke: 2.6pt)
  draw.line(P(x - 12, y1 - 22), P(x, y1), P(x + 12, y1 - 22), stroke: 2.6pt)
  draw.content(P(lx, (y0 + y1) / 2), text(size: 8.73pt, weight: "bold", fill: ink, lab), anchor: "west")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(560, 45), text(size: 13.98pt, weight: "bold", fill: ink)[真核转录物加工], anchor: "center")
  // ============ 左列：mRNA ============
  draw.content(P(28, 130), text(size: 9.61pt, weight: "bold", fill: ink)[DNA], anchor: "west")
  dna(28, 372, 136, ((82, 126, blue), (190, 232, blue), (286, 332, blue)))
  down(184, 180, 268, [RNA聚合酶2], 200)
  draw.content(P(28, 280), text(size: 9.61pt, weight: "bold", fill: ink)[前体 RNA], anchor: "west")
  draw.line(P(50, 307), P(322, 307), stroke: 1pt)
  draw.rect(P(68, 301), P(110, 325), fill: blue, stroke: 1pt)
  draw.rect(P(158, 301), P(200, 325), fill: blue, stroke: 1pt)
  draw.rect(P(248, 301), P(292, 325), fill: blue, stroke: 1pt)
  draw.content(P(42, 318), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(332, 318), text(size: 8.73pt, weight: "bold", fill: ink)[3’], anchor: "center")
  down(184, 340, 438, [剪接], 200)
  // 剪接产物
  draw.content(P(76, 458), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(286, 458), text(size: 8.73pt, weight: "bold", fill: ink)[3’], anchor: "center")
  draw.line(P(130, 449), P(238, 449), stroke: 1pt)
  draw.rect(P(124, 436), P(246, 464), fill: blue, stroke: 1pt)
  down(184, 480, 580, [加帽，], 200)
  draw.content(P(212, 596), text(size: 8.73pt, weight: "bold", fill: ink)[多聚腺苷酸化], anchor: "west")
  // 成熟 mRNA
  draw.line(P(70, 612), P(180, 612), stroke: 1pt)
  draw.rect(P(110, 600), P(246, 628), fill: blue, stroke: 1pt)
  draw.content(P(30, 602), text(size: 8.73pt, weight: "bold", fill: ink)[5’ CH#sub[3]-G], anchor: "west")
  draw.content(P(72, 636), text(size: 8.73pt, weight: "bold", fill: ink)[“加帽”], anchor: "center")
  draw.content(P(258, 618), text(size: 12.23pt, weight: "bold", fill: ink)[AAAAAn], anchor: "west")
  draw.content(P(258, 650), text(size: 8.3pt, weight: "bold", fill: ink)[3’ 多聚腺苷酸尾；], anchor: "west")
  draw.content(P(258, 678), text(size: 8.3pt, weight: "bold", fill: ink)[n=100-200+], anchor: "west")
  draw.content(P(190, 738), text(size: 12.23pt, weight: "bold", fill: blue)[功能性成熟mRNA], anchor: "center")
  draw.content(P(190, 772), text(size: 12.23pt, weight: "bold", fill: blue)[（信使RNA）], anchor: "center")
  // ============ 中列：rRNA ============
  draw.content(P(430, 130), text(size: 9.61pt, weight: "bold", fill: ink)[DNA], anchor: "west")
  draw.line(P(438, 142), P(782, 142), stroke: 1pt)
  draw.line(P(438, 168), P(782, 168), stroke: 1pt)
  draw.rect(P(466, 142), P(618, 168), fill: purple, stroke: 1pt)
  draw.rect(P(626, 142), P(644, 168), fill: white, stroke: 1pt)
  draw.rect(P(652, 142), P(764, 168), fill: purple, stroke: 1pt)
  down(628, 185, 272, [RNA聚合酶2], 645)
  draw.line(P(472, 307), P(780, 307), stroke: 1pt)
  draw.rect(P(472, 301), P(618, 326), fill: purple, stroke: 1pt)
  draw.rect(P(626, 301), P(644, 326), fill: white, stroke: 1pt)
  draw.rect(P(652, 301), P(764, 326), fill: purple, stroke: 1pt)
  draw.content(P(456, 318), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(792, 318), text(size: 8.73pt, weight: "bold", fill: ink)[3’], anchor: "center")
  down(630, 340, 438, [核苷酸], 648)
  draw.content(P(660, 466), text(size: 8.73pt, weight: "bold", fill: ink)[甲基化], anchor: "west")
  // 甲基化产物（带星号甲基）
  draw.line(P(472, 449), P(780, 449), stroke: 1pt)
  draw.rect(P(472, 436), P(618, 464), fill: purple, stroke: 1pt)
  draw.rect(P(626, 436), P(644, 464), fill: white, stroke: 1pt)
  draw.rect(P(652, 436), P(764, 464), fill: purple, stroke: 1pt)
  for k in range(7) {
    draw.content(P(484 + k * 20, 480), text(size: 10.48pt, weight: "bold", fill: ink)[∗], anchor: "center")
  }
  for k in range(5) {
    draw.content(P(666 + k * 18, 480), text(size: 10.48pt, weight: "bold", fill: ink)[∗], anchor: "center")
  }
  draw.content(P(472, 410), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(792, 410), text(size: 8.73pt, weight: "bold", fill: ink)[3’], anchor: "center")
  down(630, 486, 560, [裂解], 648)
  // 切割产物（三段）
  draw.rect(P(526, 560), P(716, 588), fill: purple, stroke: 1pt)
  draw.content(P(512, 575), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(730, 575), text(size: 8.73pt, weight: "bold", fill: ink)[3’], anchor: "center")
  for k in range(7) {
    draw.content(P(538 + k * 22, 604), text(size: 10.48pt, weight: "bold", fill: ink)[∗], anchor: "center")
  }
  draw.rect(P(526, 618), P(562, 646), fill: purple, stroke: 1pt)
  draw.content(P(512, 632), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(576, 632), text(size: 8.73pt, weight: "bold", fill: ink)[3’], anchor: "center")
  draw.rect(P(526, 660), P(656, 688), fill: purple, stroke: 1pt)
  draw.content(P(512, 675), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(670, 675), text(size: 8.73pt, weight: "bold", fill: ink)[3’], anchor: "center")
  for k in range(5) {
    draw.content(P(538 + k * 22, 704), text(size: 10.48pt, weight: "bold", fill: ink)[∗], anchor: "center")
  }
  draw.content(P(650, 742), text(size: 12.23pt, weight: "bold", fill: purple)[功能性rRNA], anchor: "center")
  draw.content(P(650, 776), text(size: 12.23pt, weight: "bold", fill: purple)[（核糖体RNA）], anchor: "center")
  // ============ 右列：tRNA ============
  draw.content(P(870, 130), text(size: 9.61pt, weight: "bold", fill: ink)[DNA], anchor: "west")
  draw.line(P(885, 142), P(990, 142), stroke: 1pt)
  draw.line(P(885, 168), P(990, 168), stroke: 1pt)
  draw.rect(P(902, 142), P(950, 168), fill: teal, stroke: 1pt)
  down(925, 185, 272, [RNA聚合酶3], 942)
  draw.line(P(880, 307), P(985, 307), stroke: 1pt)
  draw.rect(P(896, 294), P(952, 322), fill: teal, stroke: 1pt)
  draw.content(P(868, 310), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(1000, 310), text(size: 8.73pt, weight: "bold", fill: ink)[3’], anchor: "center")
  down(925, 340, 438, [修剪，], 942)
  draw.content(P(945, 466), text(size: 8.73pt, weight: "bold", fill: ink)[base], anchor: "west")
  draw.content(P(945, 492), text(size: 8.73pt, weight: "bold", fill: ink)[修饰], anchor: "west")
  draw.line(P(880, 460), P(985, 460), stroke: 1pt)
  draw.rect(P(892, 447), P(958, 475), fill: teal, stroke: 1pt)
  draw.content(P(868, 463), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(1000, 463), text(size: 8.73pt, weight: "bold", fill: ink)[3’], anchor: "center")
  for k in range(3) {
    draw.circle(P(915 + k * 12, 461), radius: 3 * u, fill: ink, stroke: none)
  }
  draw.content(P(925, 538), text(size: 12.23pt, weight: "bold", fill: green)[功能性], anchor: "center")
  draw.content(P(925, 572), text(size: 12.23pt, weight: "bold", fill: green)[tRNA], anchor: "center")
  draw.content(P(925, 606), text(size: 12.23pt, weight: "bold", fill: green)[（转移RNA）], anchor: "center")
})
