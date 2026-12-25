// =====================================================================
// 图 12.1 —— lac 操纵子的转录与翻译（CeTZ 手工重绘）
// 原图：fig_12.1.png（1309×964 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1309
#let H = 964
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#F00A0A")
#let blue = rgb("#1A1AE8")
#let green = rgb("#0E8A1A")
#let gold = rgb("#C9920A")
#let yellow = rgb("#F2C21A")
// 蓝色双螺旋
#let helix(x0, x1, y, amp, freq) = {
  let n = 60
  for k in range(2) {
    let prev = (x0, y + amp * calc.sin(k * 3.14159))
    for i in range(1, n + 1) {
      let x = x0 + (x1 - x0) * i / n
      let ny = y + amp * calc.sin(k * 3.14159 + (x - x0) / (x1 - x0) * freq * 6.28318)
      draw.line(P(prev.at(0), prev.at(1)), P(x, ny), stroke: 2.4pt)
      prev = (x, ny)
    }
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(650, 42), text(size: 10.28pt, weight: "bold", fill: ink)[乳糖操纵子的转录], anchor: "center")
  draw.content(P(705, 155), text(size: 9.25pt, weight: "bold", style: "italic", fill: ink)[乳糖操纵子], anchor: "center")
  // 大括号（lac operon）
  draw.line(P(398, 240), P(398, 215), P(705, 215), P(705, 230), stroke: 2pt)
  draw.line(P(705, 230), P(705, 215), P(1080, 215), P(1080, 240), stroke: 2pt)
  draw.content(P(540, 268), text(size: 8.73pt, weight: "bold", fill: ink)[启动子], anchor: "center")
  draw.content(P(840, 268), text(size: 8.73pt, weight: "bold", fill: ink)[结构基因], anchor: "center")
  // 两个转录起始箭头
  draw.line(P(208, 368), P(208, 335), P(285, 335), stroke: 2.4pt)
  draw.line(P(272, 325), P(288, 335), P(272, 345), stroke: 2.4pt)
  draw.line(P(590, 368), P(590, 335), P(670, 335), stroke: 2.4pt)
  draw.line(P(657, 325), P(672, 335), P(657, 345), stroke: 2.4pt)
  draw.content(P(190, 235), text(size: 8.73pt, weight: "bold", fill: ink)[调节性], anchor: "center")
  draw.content(P(190, 285), text(size: 8.73pt, weight: "bold", fill: ink)[(I) 基因], anchor: "center")
  // DNA 双线
  draw.line(P(0, 380), P(W, 380), stroke: 2.4pt)
  draw.line(P(0, 435), P(W, 435), stroke: 2.4pt)
  // 基因框
  draw.rect(P(75, 382), P(185, 433), fill: rgb("#F2B8A0"), stroke: 2pt)
  draw.rect(P(225, 382), P(335, 433), fill: rgb("#9AC88A"), stroke: 2pt)
  draw.content(P(280, 408), text(size: 8.73pt, weight: "bold", fill: ink)[lac I], anchor: "center")
  draw.rect(P(555, 382), P(690, 433), fill: rgb("#F25A4A"), stroke: 2pt)
  draw.content(P(622, 408), text(size: 8.73pt, weight: "bold", fill: ink)[lac Z], anchor: "center")
  draw.rect(P(692, 382), P(815, 433), fill: rgb("#B89AE0"), stroke: 2pt)
  draw.content(P(753, 408), text(size: 8.73pt, weight: "bold", fill: ink)[lac Y], anchor: "center")
  draw.rect(P(817, 382), P(960, 433), fill: white, stroke: 2pt)
  draw.content(P(888, 408), text(size: 8.73pt, weight: "bold", fill: ink)[lac A], anchor: "center")
  // transcription 标签与长箭头
  draw.content(P(760, 500), text(size: 9.76pt, weight: "bold", fill: ink)[转录], anchor: "center")
  draw.line(P(822, 425), P(520, 660), stroke: 2.4pt)
  draw.line(P(540, 648), P(515, 662), P(542, 668), stroke: 2.4pt)
  draw.line(P(1010, 442), P(1255, 690), stroke: 2.4pt)
  draw.line(P(1238, 685), P(1258, 692), P(1242, 700), stroke: 2.4pt)
  // 下方 DNA 双螺旋 + 转录泡
  helix(0, 480, 725, 18, 10)
  helix(880, 1309, 725, 18, 8)
  draw.bezier(P(480, 725), P(560, 685), P(760, 680), P(860, 720), stroke: 2.4pt)
  draw.bezier(P(480, 725), P(580, 765), P(780, 765), P(870, 735), stroke: 2.4pt)
  // RNA 聚合酶（黄色 + 深棕）
  draw.line(P(790, 645), P(840, 630), P(880, 670), P(870, 730), P(810, 745), P(775, 700), close: true, fill: yellow, stroke: 1.4pt)
  draw.line(P(815, 648), P(835, 642), P(845, 668), P(825, 675), close: true, fill: rgb("#6A4A10"), stroke: none)
  // 绿色 mRNA
  draw.bezier(P(795, 715), P(760, 700), P(740, 745), P(700, 750), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(700, 750), P(620, 770), P(560, 830), P(470, 880), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(470, 880), P(420, 900), P(370, 920), P(330, 930), stroke: stroke(paint: green, thickness: 4pt))
  draw.content(P(320, 935), text(size: 10.79pt, weight: "bold", fill: ink)[5’], anchor: "center")
  // 翻译中的核糖体（金色小块）与红色多肽
  for (cx, cy, lab, lx, ly, rx, ry) in ((680, 895, "一种蛋白质", 600, 815, 585, 845), (605, 935, "z蛋白", 490, 905, 475, 885), (520, 955, "y蛋白", 420, 965, 400, 945)) {
    draw.rect(P(cx - 28, cy - 16), P(cx + 28, cy + 16), radius: 14 * u, fill: gold, stroke: 1.2pt)
    draw.content(P(lx, ly), text(size: 7.71pt, weight: "bold", fill: red, lab), anchor: "center")
    draw.bezier(P(lx + 40, ly + 14), P(rx + 30, ry - 10), P(rx, ry + 10), P(rx + 12, ry + 20), stroke: stroke(paint: red, thickness: 4pt))
    draw.bezier(P(rx + 12, ry + 20), P(rx + 30, ry + 30), P(rx - 10, ry + 30), P(rx + 8, ry + 34), stroke: stroke(paint: red, thickness: 4pt))
  }
  draw.content(P(850, 830), text(size: 9.76pt, weight: "bold", fill: ink)[翻译], anchor: "center")
})
