// =====================================================================
// 图 12.4 —— 过量异乳糖结合 lac 阻遏蛋白使其脱离 operator（CeTZ 手工重绘）
// 原图：fig_12.4.png（1199×655 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1199
#let H = 655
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
// 异乳糖（双六边形）
#let allolactose(x, y, s: 1) = {
  draw.line(P(x - 18 * s, y - 10 * s), P(x - 8 * s, y - 20 * s), P(x + 8 * s, y - 20 * s), P(x + 18 * s, y - 10 * s), P(x + 8 * s, y), P(x - 8 * s, y), close: true, fill: ink, stroke: none)
  draw.line(P(x + 12 * s, y - 6 * s), P(x + 22 * s, y - 16 * s), P(x + 38 * s, y - 16 * s), P(x + 48 * s, y - 6 * s), P(x + 38 * s, y + 4 * s), P(x + 22 * s, y + 4 * s), close: true, fill: ink, stroke: none)
}
// 阻遏蛋白
#let repressor(x, y, s: 1) = {
  draw.line(P(x - 40 * s, y - 8 * s), P(x - 25 * s, y - 38 * s), P(x - 5 * s, y - 30 * s), P(x + 20 * s, y - 42 * s), P(x + 35 * s, y - 25 * s), P(x + 45 * s, y - 5 * s), P(x + 30 * s, y + 30 * s), P(x - 10 * s, y + 35 * s), P(x - 35 * s, y + 22 * s), close: true, fill: magenta, stroke: 1.2pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(600, 40), text(size: 9.38pt, weight: "bold", fill: ink)[过量异乳糖结合], anchor: "center")
  draw.content(P(700, 90), text(size: 9.38pt, weight: "bold", style: "italic", fill: ink)[lac阻遏物], anchor: "center")
  // 蓝色 DNA 线
  draw.line(P(0, 265), P(W, 265), stroke: 1.6pt)
  draw.line(P(0, 342), P(W, 342), stroke: 1.6pt)
  draw.rect(P(150, 265), P(295, 342), fill: lgreen, stroke: 1.2pt)
  draw.content(P(222, 292), text(size: 9.9pt, weight: "bold", fill: ink)[lac I], anchor: "center")
  draw.rect(P(360, 265), P(500, 342), fill: peach, stroke: 1.2pt)
  draw.content(P(430, 292), text(size: 7.81pt, weight: "bold", fill: ink)[启动子], anchor: "center")
  draw.rect(P(680, 265), P(855, 342), fill: red, stroke: 1.2pt)
  draw.content(P(768, 300), text(size: 11.46pt, weight: "bold", fill: ink)[lac Z], anchor: "center")
  draw.rect(P(858, 265), P(1040, 342), fill: purple, stroke: 1.2pt)
  draw.content(P(948, 300), text(size: 11.46pt, weight: "bold", fill: ink)[lac Y], anchor: "center")
  draw.rect(P(1042, 265), P(1180, 342), fill: white, stroke: 1.2pt)
  draw.content(P(1110, 300), text(size: 10.42pt, weight: "bold", fill: ink)[lac A], anchor: "center")
  draw.content(P(578, 300), text(size: 7.81pt, weight: "bold", fill: ink)[操纵区], anchor: "center")
  draw.rect(P(392, 222), P(440, 262), fill: green, stroke: none)
  draw.line(P(440, 242), P(462, 242), P(462, 222), P(440, 222), close: true, fill: green, stroke: none)
  draw.line(P(392, 222), P(420, 200), P(448, 222), close: true, fill: green, stroke: none)
  draw.content(P(430, 135), text(size: 7.81pt, weight: "bold", fill: rgb("#2A6A1A"))[RNA], anchor: "center")
  draw.content(P(440, 185), text(size: 7.81pt, weight: "bold", fill: rgb("#2A6A1A"))[聚合酶], anchor: "center")
  // 结合了异乳糖的阻遏蛋白
  repressor(610, 210, s: 1)
  allolactose(600, 150)
  draw.rect(P(580, 215), P(598, 225), fill: rgb("#6A2A0A"), stroke: none)
  draw.line(P(650, 255), P(650, 220), P(700, 220), stroke: 2.4pt)
  draw.line(P(688, 211), P(702, 220), P(688, 229), stroke: 2.4pt)
  // 左：lac I 转录翻译
  draw.content(P(50, 392), text(size: 7.29pt, weight: "bold", fill: ink)[转录，], anchor: "center")
  draw.content(P(100, 435), text(size: 7.29pt, weight: "bold", fill: ink)[翻译], anchor: "center")
  draw.line(P(210, 352), P(210, 450), stroke: 2.4pt)
  draw.line(P(202, 436), P(210, 452), P(218, 436), stroke: 2.4pt)
  repressor(200, 510, s: 0.9)
  draw.content(P(210, 572), text(size: 7.81pt, weight: "bold", fill: magpurp)[活性], anchor: "center")
  draw.content(P(260, 600), text(size: 7.81pt, weight: "bold", style: "italic", fill: magpurp)[lac], anchor: "center")
  draw.content(P(255, 628), text(size: 7.81pt, weight: "bold", fill: magpurp)[阻遏蛋白], anchor: "center")
  // 虚线：active repressor → operator
  for k in range(20) {
    let t = k / 19
    draw.circle(P(280 + 300 * t, 500 - 260 * t + 20 * calc.sin(t * 3.14159)), radius: 2.2 * u, fill: ink, stroke: none)
  }
  // 右：无转录
  draw.line(P(850, 350), P(850, 470), stroke: 2.4pt)
  draw.line(P(842, 456), P(850, 472), P(858, 456), stroke: 2.4pt)
  draw.content(P(852, 405), text(size: 15.63pt, weight: "bold", fill: red)[#("//")], anchor: "center")
  // 异乳糖积累
  draw.content(P(750, 505), text(size: 7.81pt, weight: "bold", fill: ink)[积累], anchor: "center")
  draw.content(P(755, 535), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[异乳糖], anchor: "center")
  draw.content(P(755, 565), text(size: 7.81pt, weight: "bold", fill: ink)[转换自], anchor: "center")
  draw.content(P(755, 595), text(size: 7.81pt, weight: "bold", fill: ink)[乳糖进入], anchor: "center")
  draw.content(P(755, 625), text(size: 7.81pt, weight: "bold", fill: ink)[细胞], anchor: "center")
  // 散布的异乳糖
  for p in ((1010,475),(1070,475),(1160,470),(930,538),(960,538),(1030,510),(1090,510),(991,585),(1030,585),(1070,615),(1140,600),(1130,570),(1170,635)) {
    allolactose(p.at(0), p.at(1), s: 0.9)
  }
  // 右上异乳糖 + 虚线弯箭头
  allolactose(870, 50, s: 1.0)
  draw.bezier(P(850, 62), P(950, 65), P(1050, 62), P(1180, 70), stroke: (paint: ink, thickness: 2pt, dash: (3pt, 5pt)))
  draw.bezier(P(1180, 70), P(1195, 200), P(1155, 260), P(1140, 350), stroke: (paint: ink, thickness: 2pt, dash: (3pt, 5pt)))
  draw.line(P(1130, 338), P(1140, 352), P(1150, 336), stroke: 2pt)
  for k in range(5) {
    draw.circle(P(850 - k * 14, 50 - k * 2), radius: 2.2 * u, fill: ink, stroke: none)
  }
  draw.line(P(790, 45), P(770, 45), P(782, 56), stroke: 2pt)
})
