// =====================================================================
// 图 11.13 —— 起始：加入 50S 大亚基完成核糖体组装（CeTZ 手工重绘）
// 原图：fig_11.13.png（1107×665 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1107
#let H = 665
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#F00A0A")
#let gold = rgb("#C9920A")
#let green = rgb("#0E8A1A")
#let teal = rgb("#12B8A8")
#let yellow = rgb("#FFFF3A")
#let lpurple = rgb("#B8B8F0")
#let glpurple = rgb("#D0C8F8")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(20, 42), text(size: 8.79pt, weight: "bold", fill: red)[起始：], anchor: "west")
  draw.content(P(178, 42), text(size: 8.79pt, weight: "bold", fill: ink)[核糖体组装的完成], anchor: "west")
  // 右上角 50S 大亚基
  draw.line(P(750, 110), P(835, 90), P(950, 150), P(970, 270), P(895, 320), P(735, 200), close: true, fill: gold, stroke: none)
  draw.content(P(905, 190), text(size: 10.75pt, weight: "bold", fill: ink, rotate(28deg, reflow: true)[50S]), anchor: "center")
  // 虚线弯箭头从 50S 指向 30S
  for k in range(16) {
    let t = k / 15
    let x = 805 - 460 * t
    let y = 140 - 90 * calc.sin(t * 3.14159) + 100 * t
    draw.circle(P(x, y), radius: 2.9 * u, fill: ink, stroke: none)
  }
  draw.line(P(355, 250), P(322, 240), P(340, 222), stroke: 2.6pt)
  // 金色 30S/70S 块
  draw.line(P(210, 340), P(300, 300), P(420, 320), P(445, 460), P(420, 540), P(270, 560), P(200, 480), close: true, fill: gold, stroke: none)
  // E P A 位点字母
  draw.content(P(240, 345), text(size: 10.75pt, weight: "bold", fill: ink, rotate(-28deg, reflow: true)[E]), anchor: "center")
  draw.content(P(300, 375), text(size: 10.75pt, weight: "bold", fill: ink, rotate(-28deg, reflow: true)[P]), anchor: "center")
  draw.content(P(370, 395), text(size: 10.75pt, weight: "bold", fill: ink, rotate(-28deg, reflow: true)[A]), anchor: "center")
  for x in (255, 320, 390) {
    for k in range(8) {
      draw.line(P(x, 355 + k * 16), P(x + 12, 348 + k * 16), stroke: stroke(paint: ink, thickness: 2pt, dash: (1pt, 6pt)))
    }
  }
  // 黑色 fmet 线团与 AUG
  draw.bezier(P(330, 430), P(305, 395), P(350, 375), P(370, 400), stroke: 2.6pt)
  draw.bezier(P(370, 400), P(390, 420), P(360, 450), P(340, 435), stroke: 2.6pt)
  draw.bezier(P(340, 435), P(370, 455), P(390, 470), P(365, 480), stroke: 2.6pt)
  draw.content(P(452, 435), text(size: 8.3pt, weight: "bold", style: "italic", fill: ink)[fmet], anchor: "center")
  draw.content(P(360, 500), text(size: 5.86pt, weight: "bold", fill: ink)[AUC], anchor: "center")
  // mRNA 绿线
  draw.bezier(P(95, 430), P(150, 430), P(190, 450), P(240, 500), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(240, 500), P(340, 520), P(430, 540), P(540, 560), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(540, 560), P(680, 590), P(780, 590), P(880, 620), stroke: stroke(paint: green, thickness: 4pt))
  // 左侧 H2O + GTP → GDP + Pi 弯箭头
  draw.content(P(70, 470), text(size: 6.84pt, weight: "bold", fill: ink)[H#sub[2]O], anchor: "center")
  draw.content(P(100, 520), text(size: 7.81pt, weight: "bold", fill: red)[GTP], anchor: "center")
  draw.content(P(155, 505), text(size: 7.81pt, weight: "bold", fill: ink)[+], anchor: "center")
  draw.bezier(P(95, 498), P(130, 540), P(110, 570), P(140, 570), stroke: 2.4pt)
  draw.content(P(130, 590), text(size: 6.84pt, weight: "bold", fill: ink)[GDP], anchor: "center")
  draw.content(P(140, 635), text(size: 6.84pt, weight: "bold", fill: ink)[+ Pi], anchor: "center")
  // 起始因子：IF2、IF1、IF3
  draw.line(P(150, 490), P(195, 470), P(215, 495), P(195, 520), P(150, 510), close: true, fill: lpurple, stroke: 1.4pt)
  draw.content(P(185, 495), text(size: 6.35pt, weight: "bold", fill: ink)[IF2], anchor: "center")
  draw.rect(P(330, 495), P(405, 545), fill: yellow, stroke: 1.6pt)
  draw.content(P(367, 520), text(size: 6.84pt, weight: "bold", fill: ink)[IF1], anchor: "center")
  draw.line(P(255, 590), P(300, 545), P(345, 590), P(300, 635), close: true, fill: teal, stroke: 1.4pt)
  draw.content(P(300, 590), text(size: 6.35pt, weight: "bold", fill: ink)[IF3], anchor: "center")
  // 释放的起始因子终点
  draw.line(P(360, 545), P(380, 590), stroke: (paint: ink, thickness: 2pt, dash: (1pt, 6pt)))
  draw.line(P(240, 520), P(255, 590), stroke: (paint: ink, thickness: 2pt, dash: (1pt, 6pt)))
  draw.line(P(440, 520), P(530, 580), stroke: (paint: ink, thickness: 2pt, dash: (1pt, 6pt)))
  draw.line(P(370, 650), P(405, 600), P(445, 650), P(405, 700), close: true, fill: glpurple, stroke: 1.4pt)
  draw.content(P(405, 650), text(size: 6.35pt, weight: "bold", fill: ink)[IF2], anchor: "center")
  draw.line(P(430, 655), P(465, 610), P(500, 655), P(465, 700), close: true, fill: teal, stroke: 1.4pt)
  draw.content(P(465, 655), text(size: 6.35pt, weight: "bold", fill: ink)[IF3], anchor: "center")
  draw.rect(P(515, 630), P(590, 680), fill: yellow, stroke: 1.6pt)
  draw.content(P(552, 655), text(size: 6.84pt, weight: "bold", fill: ink)[IF1], anchor: "center")
  // 右侧说明
  draw.content(P(795, 410), text(size: 7.81pt, weight: "bold", fill: ink)[只需添加大亚基 -], anchor: "center")
  draw.content(P(795, 460), text(size: 7.81pt, weight: "bold", fill: ink)[GTP水解和释放], anchor: "center")
  draw.content(P(795, 510), text(size: 7.81pt, weight: "bold", fill: ink)[起始因子], anchor: "center")
})
