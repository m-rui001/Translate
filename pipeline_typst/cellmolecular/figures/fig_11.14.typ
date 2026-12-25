// =====================================================================
// 图 11.14 —— 延伸：aa2-tRNA 进入 A 位需要 GTP 与延伸因子（CeTZ 手工重绘）
// 原图：fig_11.14.png（1605×1022 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1605
#let H = 1022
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
#let dgold = rgb("#C9920A")
// EFTu 椭圆
#let eftu(x, y, label) = {
  draw.rect(P(x - 62, y - 28), P(x + 62, y + 28), radius: 28 * u, fill: teal, stroke: stroke(paint: rgb("#0A8A7A"), thickness: 2pt))
  draw.content(P(x, y), text(size: 6.51pt, weight: "bold", fill: ink, label), anchor: "center")
}
// EFTs 黄色椭圆
#let efts(x, y) = {
  draw.rect(P(x - 55, y - 26), P(x + 55, y + 26), radius: 26 * u, fill: yellow, stroke: 1.6pt)
  draw.content(P(x, y), text(size: 6.51pt, weight: "bold", fill: ink)[EF-Ts], anchor: "center")
}
// 黑色线团肽链/tRNA 主干
#let squiggle(x, y, n: 3) = {
  for k in range(n) {
    draw.bezier(P(x + k * 22, y), P(x - 8 + k * 22, y - 18), P(x + 30 + k * 22, y - 26), P(x + 28 + k * 22, y - 4), stroke: 2.2pt)
  }
}
// 核糖体金色块（上圆下平）
#let ribo(x0, x1, y0, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 50 * u, fill: gold, stroke: none)
  draw.rect(P(x0 + 55, y1 - 40), P(x1 - 55, y1 + 70), radius: 30 * u, fill: gold, stroke: none)
}
// 虚线位点柱
#let sites(x1, x2, x3, y0) = {
  for x in (x1, x2, x3) {
    for k in range(8) {
      draw.line(P(x, y0 + k * 24), P(x + 18, y0 + k * 24), stroke: stroke(paint: rgb("#2A2AB0"), thickness: 4pt, dash: (3pt, 6pt)))
    }
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(750, 55), text(size: 9.55pt, weight: "bold", fill: rgb("#8A5A1A"))[延伸：], anchor: "center")
  draw.content(P(700, 130), text(size: 9.55pt, weight: "bold", fill: ink)[entry of aa2-tRNA#sub[aa2] requires #text(fill: red)[GTP]], anchor: "center")
  draw.content(P(750, 210), text(size: 9.55pt, weight: "bold", fill: ink)[and elongation factors (#text(fill: rgb("#2A2AD0"))[EFs])], anchor: "center")
  // 顶部 EFTu-GTP 与 aa2 线团
  eftu(420, 340, [EF-Tu])
  draw.content(P(505, 335), text(size: 9.55pt, weight: "bold", fill: red)[-GTP], anchor: "west")
  squiggle(860, 250, n: 4)
  draw.content(P(960, 290), text(size: 6.51pt, weight: "bold", fill: ink, rotate(35deg, reflow: true)[aa2]), anchor: "center")
  draw.content(P(900, 350), text(size: 7.81pt, weight: "bold", fill: ink)[1], anchor: "center")
  draw.line(P(630, 345), P(1265, 345), stroke: 2pt)
  draw.line(P(1248, 336), P(1268, 345), P(1248, 354), stroke: 2pt)
  // 右上 EFTu-GTP + aa2
  eftu(1420, 365, [EF-Tu])
  draw.content(P(1510, 360), text(size: 9.55pt, weight: "bold", fill: red)[-GTP], anchor: "west")
  squiggle(1250, 390, n: 2)
  draw.content(P(1340, 440), text(size: 6.51pt, weight: "bold", fill: ink, rotate(35deg, reflow: true)[aa2]), anchor: "center")
  draw.line(P(1340, 420), P(1080, 560), stroke: 2pt)
  draw.line(P(1094, 548), P(1076, 562), P(1100, 566), stroke: 2pt)
  draw.content(P(1040, 470), text(size: 7.81pt, weight: "bold", fill: ink)[2], anchor: "center")
  // 左：GTP-GDP exchange
  draw.content(P(110, 390), text(size: 8.68pt, weight: "bold", fill: ink)[GDP], anchor: "center")
  draw.content(P(60, 635), text(size: 6.08pt, weight: "bold", fill: ink)[GTP-GDP], anchor: "center")
  draw.content(P(60, 675), text(size: 6.08pt, weight: "bold", fill: ink)[交换], anchor: "center")
  efts(300, 620)
  draw.content(P(60, 860), text(size: 9.55pt, weight: "bold", fill: red)[GTP], anchor: "center")
  // 双曲线交换箭头
  draw.bezier(P(180, 380), P(170, 500), P(240, 580), P(350, 590), stroke: 2.2pt)
  draw.line(P(335, 578), P(352, 590), P(333, 596), stroke: 2.2pt)
  draw.bezier(P(170, 830), P(180, 700), P(240, 640), P(350, 650), stroke: 2.2pt)
  draw.line(P(335, 642), P(352, 650), P(334, 658), stroke: 2.2pt)
  draw.line(P(190, 620), P(190, 700), stroke: 1pt)
  draw.line(P(190, 620), P(220, 645), stroke: 1pt)
  // 左侧大核糖体
  ribo(430, 725, 520, 850)
  sites(515, 595, 675, 540)
  draw.content(P(515, 495), text(size: 8.68pt, weight: "bold", fill: ink)[E], anchor: "center")
  draw.content(P(598, 495), text(size: 8.68pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.content(P(675, 495), text(size: 8.68pt, weight: "bold", fill: ink)[A], anchor: "center")
  // 核糖体上 fmet-tRNA 与 aa2-tRNA
  squiggle(585, 555, n: 2)
  draw.content(P(565, 605), text(size: 6.95pt, weight: "bold", fill: ink, rotate(55deg, reflow: true)[fmet]), anchor: "center")
  squiggle(675, 610, n: 2)
  draw.content(P(700, 690), text(size: 6.95pt, weight: "bold", fill: ink)[AUG], anchor: "center")
  draw.content(P(580, 700), text(size: 6.95pt, weight: "bold", fill: ink)[AUG], anchor: "center")
  // 募集到 A 位的 EFTu 椭圆
  draw.line(P(680, 590), P(735, 555), P(782, 580), P(760, 625), P(690, 625), close: true, fill: teal, stroke: stroke(paint: rgb("#0A8A7A"), thickness: 2pt))
  draw.content(P(745, 585), text(size: 6.08pt, weight: "bold", fill: rgb("#2A2AD0"), rotate(35deg, reflow: true)[EF-Tu]), anchor: "center")
  draw.content(P(815, 575), text(size: 6.08pt, weight: "bold", fill: red, rotate(-35deg, reflow: true)[-GTP]), anchor: "center")
  draw.content(P(740, 650), text(size: 5.64pt, weight: "bold", fill: ink, rotate(35deg, reflow: true)[aa2]), anchor: "center")
  // mRNA 绿色线
  draw.bezier(P(320, 790), P(380, 760), P(450, 790), P(560, 790), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(560, 790), P(660, 770), P(720, 790), P(780, 785), stroke: stroke(paint: green, thickness: 4pt))
  for k in range(5) {
    draw.circle(P(790 + k * 12, 785 + k * 2), radius: 2.6 * u, fill: green, stroke: none)
  }
  draw.content(P(310, 815), text(size: 7.38pt, weight: "bold", fill: ink)[5’], anchor: "center")
  // 箭头 3：识别并进入 A 位后的状态
  draw.line(P(750, 725), P(1230, 745), stroke: 2pt)
  draw.line(P(1214, 737), P(1234, 745), P(1216, 755), stroke: 2pt)
  draw.content(P(900, 770), text(size: 7.81pt, weight: "bold", fill: ink)[3], anchor: "center")
  // 右侧核糖体（aa2 已进入 A 位）
  ribo(1180, 1475, 520, 850)
  sites(1265, 1345, 1425, 540)
  draw.content(P(1265, 495), text(size: 8.68pt, weight: "bold", fill: ink)[E], anchor: "center")
  draw.content(P(1345, 495), text(size: 8.68pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.content(P(1425, 495), text(size: 8.68pt, weight: "bold", fill: ink)[A], anchor: "center")
  squiggle(1315, 555, n: 2)
  draw.content(P(1320, 615), text(size: 6.95pt, weight: "bold", fill: ink, rotate(55deg, reflow: true)[fmet]), anchor: "center")
  squiggle(1405, 610, n: 2)
  draw.content(P(1460, 590), text(size: 6.95pt, weight: "bold", fill: ink, rotate(45deg, reflow: true)[aa2]), anchor: "center")
  draw.bezier(P(1075, 790), P(1130, 760), P(1220, 790), P(1320, 790), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(1320, 790), P(1420, 770), P(1480, 790), P(1540, 780), stroke: stroke(paint: green, thickness: 4pt))
  for k in range(5) {
    draw.circle(P(1550 + k * 10, 782 + k * 2), radius: 2.6 * u, fill: green, stroke: none)
  }
  draw.content(P(1085, 815), text(size: 7.38pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(1360, 700), text(size: 6.95pt, weight: "bold", fill: ink)[AUG], anchor: "center")
  // 箭头 4：EFTu-GDP + Pi 释放与循环
  draw.line(P(820, 730), P(870, 930), P(730, 990), stroke: 2pt)
  draw.line(P(744, 982), P(724, 990), P(742, 998), stroke: 2pt)
  draw.content(P(900, 880), text(size: 7.81pt, weight: "bold", fill: ink)[4], anchor: "center")
  eftu(850, 970, [EF-Tu])
  draw.content(P(945, 965), text(size: 9.55pt, weight: "bold", fill: ink)[- GDP + Pi], anchor: "west")
})
