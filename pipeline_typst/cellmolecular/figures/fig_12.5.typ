// =====================================================================
// 图 12.5 —— lac 操纵子去阻遏：结合异乳糖的阻遏蛋白解离（CeTZ 手工重绘）
// 原图：fig_12.5.png（1218×694 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1218
#let H = 694
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#10A010")
#let peach = rgb("#F2BFA0")
#let lgreen = rgb("#9CC88C")
#let red = rgb("#F00A0A")
#let purple = rgb("#B88AE8")
#let magenta = rgb("#F07AF0")
#let magpurp = rgb("#A050C8")
#let orange = rgb("#F07A1A")
#let allolactose(x, y, s: 1) = {
  draw.line(P(x - 18 * s, y - 10 * s), P(x - 8 * s, y - 20 * s), P(x + 8 * s, y - 20 * s), P(x + 18 * s, y - 10 * s), P(x + 8 * s, y), P(x - 8 * s, y), close: true, fill: ink, stroke: none)
  draw.line(P(x + 12 * s, y - 6 * s), P(x + 22 * s, y - 16 * s), P(x + 38 * s, y - 16 * s), P(x + 48 * s, y - 6 * s), P(x + 38 * s, y + 4 * s), P(x + 22 * s, y + 4 * s), close: true, fill: ink, stroke: none)
}
#let repressor(x, y, s: 1) = {
  draw.line(P(x - 40 * s, y - 8 * s), P(x - 25 * s, y - 38 * s), P(x - 5 * s, y - 30 * s), P(x + 20 * s, y - 42 * s), P(x + 35 * s, y - 25 * s), P(x + 45 * s, y - 5 * s), P(x + 30 * s, y + 30 * s), P(x - 10 * s, y + 35 * s), P(x - 35 * s, y + 22 * s), close: true, fill: magenta, stroke: 1.2pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(600, 34), text(size: 11.16pt, weight: "bold", fill: ink)[#text(style: "italic")[lac] Operon Derepressed, Some Transcription], anchor: "center")
  // 蓝色 DNA 线
  draw.line(P(0, 265), P(W, 265), stroke: 1.6pt)
  draw.line(P(0, 322), P(W, 322), stroke: 1.6pt)
  draw.rect(P(118, 265), P(268, 322), fill: lgreen, stroke: 1.2pt)
  draw.content(P(192, 288), text(size: 10.61pt, weight: "bold", fill: ink)[lac I], anchor: "center")
  draw.rect(P(330, 265), P(470, 322), fill: peach, stroke: 1.2pt)
  draw.content(P(400, 288), text(size: 7.81pt, weight: "bold", fill: ink)[启动子], anchor: "center")
  draw.content(P(540, 292), text(size: 8.93pt, weight: "bold", fill: ink)[操纵区], anchor: "center")
  draw.rect(P(605, 265), P(760, 322), fill: red, stroke: 1.2pt)
  draw.content(P(682, 294), text(size: 10.05pt, weight: "bold", style: "italic", fill: ink)[lac Z], anchor: "center")
  draw.rect(P(763, 265), P(925, 322), fill: purple, stroke: 1.2pt)
  draw.content(P(844, 294), text(size: 10.05pt, weight: "bold", style: "italic", fill: ink)[lac Y], anchor: "center")
  draw.rect(P(928, 265), P(1065, 322), fill: white, stroke: 1.2pt)
  draw.content(P(996, 294), text(size: 10.05pt, weight: "bold", style: "italic", fill: ink)[lac A], anchor: "center")
  // 两个 RNA 聚合酶（绿色 pentagon）
  draw.line(P(355, 235), P(405, 235), P(435, 262), P(405, 285), P(355, 285), close: true, fill: green, stroke: none)
  draw.line(P(675, 235), P(725, 235), P(755, 262), P(725, 285), P(675, 285), close: true, fill: green, stroke: none)
  draw.content(P(360, 130), text(size: 8.93pt, weight: "bold", fill: rgb("#2A6A1A"))[RNA聚合酶], anchor: "center")
  draw.content(P(360, 180), text(size: 8.37pt, weight: "bold", fill: ink)[开始转录], anchor: "center")
  // 聚合酶移动虚线
  for k in range(11) {
    draw.circle(P(470 + k * 15, 262), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.line(P(625, 262), P(645, 262), stroke: 2pt)
  draw.line(P(632, 254), P(647, 262), P(632, 270), stroke: 2pt)
  // 两个阻遏蛋白（一个带异乳糖游离，一个小）
  repressor(660, 180, s: 0.9)
  allolactose(645, 130)
  repressor(795, 75, s: 0.85)
  allolactose(780, 40)
  draw.content(P(900, 105), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[结合异乳糖], anchor: "center")
  draw.content(P(905, 135), text(size: 7.81pt, weight: "bold", fill: ink)[lac], anchor: "center")
  draw.content(P(900, 162), text(size: 7.81pt, weight: "bold", fill: magpurp)[阻遏物（非活性）], anchor: "center")
  draw.content(P(910, 195), text(size: 7.81pt, weight: "bold", fill: ink)[与……分离], anchor: "center")
  draw.content(P(910, 225), text(size: 7.81pt, weight: "bold", fill: ink)[操纵区序列], anchor: "center")
  // 阻遏蛋白解离的弯箭头
  draw.bezier(P(650, 215), P(670, 110), P(740, 80), P(775, 80), stroke: 2.4pt)
  draw.line(P(760, 70), P(780, 80), P(760, 90), stroke: 2.4pt)
  // 左：lac I 转录翻译
  draw.content(P(40, 370), text(size: 7.81pt, weight: "bold", fill: ink)[转录，], anchor: "center")
  draw.content(P(85, 410), text(size: 7.81pt, weight: "bold", fill: ink)[翻译], anchor: "center")
  draw.line(P(190, 332), P(190, 430), stroke: 2.4pt)
  draw.line(P(182, 416), P(190, 432), P(198, 416), stroke: 2.4pt)
  repressor(180, 490, s: 0.85)
  draw.content(P(185, 555), text(size: 7.81pt, weight: "bold", fill: magpurp)[活性], anchor: "center")
  draw.content(P(210, 582), text(size: 7.81pt, weight: "bold", style: "italic", fill: magpurp)[lac], anchor: "center")
  draw.content(P(185, 610), text(size: 7.81pt, weight: "bold", fill: magpurp)[阻遏蛋白], anchor: "center")
  // 右侧多基因转录
  draw.content(P(700, 410), text(size: 9.49pt, weight: "bold", fill: ink)[some #text(style: "italic")[lac] gene transcription], anchor: "center")
  draw.line(P(850, 335), P(800, 470), stroke: 2.4pt)
  draw.line(P(806, 456), P(798, 472), P(814, 466), stroke: 2.4pt)
  // 多顺反子 mRNA
  draw.line(P(495, 510), P(520, 502), P(540, 512), P(565, 502), stroke: 2pt)
  draw.line(P(565, 502), P(590, 512), P(610, 502), stroke: 2pt)
  draw.line(P(640, 502), P(660, 512), P(680, 502), stroke: 2pt)
  draw.line(P(740, 502), P(760, 512), P(780, 502), stroke: 2pt)
  draw.rect(P(515, 480), P(605, 530), fill: orange, stroke: 1.2pt)
  draw.content(P(560, 505), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[lac Z], anchor: "center")
  draw.rect(P(605, 480), P(745, 530), fill: rgb("#B8B8F0"), stroke: 1.2pt)
  draw.content(P(675, 505), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[lac Y], anchor: "center")
  draw.rect(P(745, 480), P(855, 530), fill: rgb("#E8E8F8"), stroke: 1.2pt)
  draw.content(P(800, 505), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[lac A], anchor: "center")
  draw.content(P(490, 505), text(size: 10.05pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(870, 505), text(size: 10.05pt, weight: "bold", fill: ink)[3’], anchor: "center")
  // 乳糖存在，生成异乳糖
  draw.content(P(1010, 585), text(size: 7.81pt, weight: "bold", fill: ink)[存在乳糖；], anchor: "center")
  draw.content(P(1010, 615), text(size: 7.81pt, weight: "bold", fill: ink)[合成异乳糖], anchor: "center")
  for p in ((900,435),(960,435),(1050,435),(820,475),(920,475),(1010,475),(1060,475),(880,525),(945,525),(1020,525),(1080,525),(840,575),(900,575),(965,575),(1040,575),(1095,575)) {
    allolactose(p.at(0), p.at(1), s: 0.9)
  }
})
