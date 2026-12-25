// =====================================================================
// 图 12.6 —— 去阻遏且诱导时 lac 基因的最大转录（CeTZ 手工重绘）
// 原图：fig_12.6.png（1307×1079 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1307
#let H = 1079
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
#let blue = rgb("#2A2AD0")
// 灰色 CAP 蛋白（星形）
#let cap(x, y, s: 1, label: "CAP") = {
  draw.line(P(x - 32 * s, y - 4 * s), P(x - 24 * s, y - 28 * s), P(x - 10 * s, y - 20 * s), P(x + 12 * s, y - 32 * s), P(x + 22 * s, y - 16 * s), P(x + 34 * s, y - 6 * s), P(x + 24 * s, y + 22 * s), P(x - 8 * s, y + 28 * s), P(x - 26 * s, y + 18 * s), close: true, fill: rgb("#E0E0E0"), stroke: 1pt)
  draw.content(P(x, y), text(size: 7.49pt * s, weight: "bold", fill: ink, label), anchor: "center")
}
// 品红阻遏蛋白
#let repressor(x, y, s: 1) = {
  draw.line(P(x - 38 * s, y - 6 * s), P(x - 24 * s, y - 34 * s), P(x - 5 * s, y - 26 * s), P(x + 20 * s, y - 36 * s), P(x + 34 * s, y - 22 * s), P(x + 42 * s, y - 4 * s), P(x + 28 * s, y + 26 * s), P(x - 8 * s, y + 30 * s), P(x - 32 * s, y + 20 * s), close: true, fill: magenta, stroke: 1pt)
}
#let allolactose(x, y, s: 1) = {
  draw.line(P(x - 16 * s, y - 8 * s), P(x - 6 * s, y - 18 * s), P(x + 8 * s, y - 18 * s), P(x + 16 * s, y - 8 * s), P(x + 8 * s, y), P(x - 6 * s, y), close: true, fill: ink, stroke: none)
  draw.line(P(x + 12 * s, y - 6 * s), P(x + 20 * s, y - 14 * s), P(x + 36 * s, y - 14 * s), P(x + 44 * s, y - 6 * s), P(x + 36 * s, y + 4 * s), P(x + 20 * s, y + 4 * s), close: true, fill: ink, stroke: none)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(653, 52), text(size: 11.85pt, weight: "bold", fill: ink)[#text(style: "italic")[lac] 基因转录的最大诱导], anchor: "center")
  draw.content(P(653, 132), text(size: 11.85pt, weight: "bold", fill: ink)[操纵子被去阻抑#text(style: "italic")[并]诱导时], anchor: "center")
  // 左上 CAP 激活路径
  draw.content(P(190, 175), text(size: 7.49pt, weight: "bold", fill: ink)[非活性], anchor: "center")
  draw.content(P(190, 210), text(size: 7.49pt, weight: "bold", fill: ink)[CAP], anchor: "center")
  cap(170, 250)
  draw.content(P(75, 300), text(size: 7.49pt, weight: "bold", fill: ink)[葡萄糖], anchor: "center")
  draw.content(P(70, 335), text(size: 7.49pt, weight: "bold", fill: ink)[不存在，], anchor: "center")
  draw.content(P(80, 370), text(size: 7.49pt, weight: "bold", fill: ink)[[cAMP]], anchor: "center")
  draw.content(P(85, 405), text(size: 7.49pt, weight: "bold", fill: ink)[增加], anchor: "center")
  draw.line(P(150, 355), P(290, 355), stroke: 2.4pt)
  draw.line(P(275, 345), P(292, 355), P(275, 365), stroke: 2.4pt)
  cap(400, 330, s: 0.9)
  draw.content(P(400, 290), text(size: 7.49pt, weight: "bold", fill: ink, rotate(-22deg, reflow: true)[cAMP]), anchor: "center")
  draw.content(P(455, 312), text(size: 8.11pt, weight: "bold", fill: ink)[活性], anchor: "center")
  draw.content(P(455, 345), text(size: 8.11pt, weight: "bold", fill: ink)[CAP], anchor: "center")
  draw.bezier(P(250, 280), P(300, 285), P(280, 320), P(290, 340), stroke: 2pt)
  draw.bezier(P(180, 420), P(240, 420), P(280, 380), P(290, 360), stroke: 2pt)
  draw.content(P(200, 430), text(size: 7.49pt, weight: "bold", fill: ink)[cAMP], anchor: "center")
  // 虚线：active CAP → promoter/operator
  for k in range(28) {
    let t = k / 27
    draw.circle(P(420 + 140 * t, 370 + 180 * t), radius: 2.2 * u, fill: ink, stroke: none)
  }
  draw.line(P(556, 536), P(544, 550), P(560, 556), stroke: 2pt)
  draw.content(P(345, 440), text(size: 9.36pt, weight: "bold", fill: ink)[诱导], anchor: "center")
  // 虚线：阻遏蛋白解离
  for k in range(34) {
    let t = k / 33
    draw.circle(P(535 + 430 * t, 505 - 175 * t + 25 * calc.sin(t * 3.14159)), radius: 2.2 * u, fill: ink, stroke: none)
  }
  draw.line(P(948, 338), P(966, 326), P(952, 318), stroke: 2pt)
  repressor(980, 315, s: 1)
  allolactose(965, 265, s: 0.9)
  draw.content(P(765, 440), text(size: 9.36pt, weight: "bold", fill: ink)[去阻抑], anchor: "center")
  // DNA
  draw.line(P(0, 550), P(W, 550), stroke: 1.6pt)
  draw.line(P(0, 630), P(W, 630), stroke: 1.6pt)
  draw.rect(P(155, 550), P(300, 630), fill: lgreen, stroke: 1.2pt)
  draw.content(P(230, 580), text(size: 9.36pt, weight: "bold", style: "italic", fill: ink)[lac I], anchor: "center")
  draw.rect(P(335, 550), P(495, 630), fill: peach, stroke: 1.2pt)
  draw.content(P(415, 580), text(size: 8.11pt, weight: "bold", fill: ink)[启动子], anchor: "center")
  draw.content(P(535, 580), text(size: 8.11pt, weight: "bold", fill: ink)[操纵区], anchor: "center")
  draw.rect(P(610, 550), P(740, 630), fill: red, stroke: 1.2pt)
  draw.content(P(675, 588), text(size: 9.98pt, weight: "bold", style: "italic", fill: ink)[lac Z], anchor: "center")
  draw.rect(P(742, 550), P(872, 630), fill: purple, stroke: 1.2pt)
  draw.content(P(807, 588), text(size: 9.98pt, weight: "bold", style: "italic", fill: ink)[lac Y], anchor: "center")
  draw.rect(P(874, 550), P(1002, 630), fill: white, stroke: 1.2pt)
  draw.content(P(938, 588), text(size: 9.98pt, weight: "bold", style: "italic", fill: ink)[lac A], anchor: "center")
  // CAP 结合在 promoter 上
  cap(535, 560, s: 0.8)
  draw.content(P(420, 510), text(size: 8.11pt, weight: "bold", fill: ink, rotate(-22deg, reflow: true)[cAMP]), anchor: "center")
  // RNA 聚合酶绿色块
  draw.line(P(712, 490), P(765, 490), P(790, 520), P(765, 550), P(712, 550), close: true, fill: green, stroke: none)
  draw.line(P(785, 520), P(930, 520), stroke: 2.4pt)
  draw.line(P(916, 511), P(932, 520), P(916, 529), stroke: 2.4pt)
  // 向下大箭头（lac Z/Y/A 转录）
  for x in (713, 745, 777, 809, 841) {
    draw.line(P(x, 645), P(x, 690), stroke: 4pt)
    draw.line(P(x - 10, 678), P(x, 694), P(x + 10, 678), stroke: 4pt)
  }
  // 6 条 mRNA
  for row in range(6) {
    let y = 725 + row * 46
    draw.content(P(590, y), text(size: 8.11pt, weight: "bold", fill: ink)[5’], anchor: "center")
    draw.rect(P(608, y - 20), P(695, y + 20), fill: orange, stroke: 1.2pt)
    draw.content(P(652, y), text(size: 8.73pt, weight: "bold", style: "italic", fill: ink)[lac Z], anchor: "center")
    draw.rect(P(695, y - 20), P(820, y + 20), fill: rgb("#B8B8F0"), stroke: 1.2pt)
    draw.content(P(758, y), text(size: 8.73pt, weight: "bold", style: "italic", fill: ink)[lac Y], anchor: "center")
    draw.rect(P(820, y - 20), P(940, y + 20), fill: rgb("#E8E8F8"), stroke: 1.2pt)
    draw.content(P(880, y), text(size: 8.73pt, weight: "bold", style: "italic", fill: ink)[lac A], anchor: "center")
    draw.content(P(962, y), text(size: 8.11pt, weight: "bold", fill: ink)[3’], anchor: "center")
  }
  // 左：lac I 转录翻译
  draw.line(P(258, 640), P(258, 730), stroke: 2.4pt)
  draw.line(P(248, 716), P(258, 732), P(268, 716), stroke: 2.4pt)
  draw.content(P(280, 668), text(size: 8.73pt, weight: "bold", fill: ink)[转录，], anchor: "center")
  draw.content(P(280, 702), text(size: 8.73pt, weight: "bold", fill: ink)[翻译], anchor: "center")
  repressor(245, 800, s: 0.95)
  draw.content(P(240, 860), text(size: 8.73pt, weight: "bold", fill: magpurp)[活性], anchor: "center")
  draw.content(P(265, 890), text(size: 8.73pt, weight: "bold", style: "italic", fill: magpurp)[lac], anchor: "center")
  draw.content(P(240, 922), text(size: 8.73pt, weight: "bold", fill: magpurp)[阻遏蛋白], anchor: "center")
  // 虚线箭头 + 异乳糖
  for k in range(10) {
    draw.circle(P(420 + k * 12, 790 - k * 2), radius: 2.2 * u, fill: ink, stroke: none)
  }
  draw.line(P(290, 790), P(310, 782), P(294, 774), stroke: 2pt)
  allolactose(475, 775, s: 0.9)
  // 右侧异乳糖群
  draw.content(P(1135, 735), text(size: 8.11pt, weight: "bold", fill: ink)[存在乳糖；], anchor: "center")
  draw.content(P(1135, 765), text(size: 8.11pt, weight: "bold", fill: ink)[合成异乳糖], anchor: "center")
  for p in ((1040,530),(1100,530),(1195,530),(1000,580),(1065,580),(1150,580),(1200,580),(1015,660),(1080,660),(1165,660),(1030,740),(1120,740),(1180,740)) {
    allolactose(p.at(0), p.at(1), s: 0.9)
  }
  // 底部
  draw.content(P(653, 1030), text(size: 10.61pt, weight: "bold", fill: ink)[#text(style: "italic")[lac] 基因的高水平转录], anchor: "center")
})
