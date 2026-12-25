// =====================================================================
// 图 12.11 —— 色氨酸作为辅阻遏物沉默 trp 操纵子（CeTZ 手工重绘）
// 原图：fig_12.11.png（1462×768 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1462
#let H = 768
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#0E9A1A")
#let gold = rgb("#F0B400")
#let yellow = rgb("#F0F000")
#let magenta = rgb("#F050F0")
#let cyan = rgb("#00E8F0")
#let blue = rgb("#3A8AE8")
#let navy = rgb("#1A6AA8")
#let orange = rgb("#E09A1A")
#let red = rgb("#F00A0A")
// 色氨酸小六边形（深蓝灰）
#let trp(x, y) = draw.line(P(x - 14, y), P(x, y - 14), P(x + 14, y), P(x, y + 14), close: true, fill: rgb("#4A5A70"), stroke: none)
// 橙色的阻遏/辅阻遏复合物
#let orange-blob(cx, cy) = {
  draw.line(P(cx - 35, cy - 6), P(cx - 20, cy - 22), P(cx + 10, cy - 20), P(cx + 32, cy - 12), P(cx + 40, cy + 12), P(cx + 22, cy + 28), P(cx - 15, cy + 28), P(cx - 38, cy + 15), close: true, fill: orange, stroke: 1pt)
}
#let orange-inactive(cx, cy) = {
  draw.line(P(cx - 28, cy - 2), P(cx - 10, cy - 22), P(cx + 10, cy - 22), P(cx + 30, cy - 14), P(cx + 25, cy + 12), P(cx + 5, cy + 12), P(cx - 12, cy + 24), P(cx - 30, cy + 14), close: true, fill: orange, stroke: 1pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(731, 46), text(size: 11.98pt, weight: "bold", fill: ink)[Silencing the #text(style: "italic")[trp] Operon with a #text(style: "italic")[辅阻遏物]], anchor: "center")
  draw.content(P(485, 138), text(size: 9.38pt, weight: "bold", fill: rgb("#2A6A1A"))[RNA聚合酶], anchor: "center")
  draw.content(P(600, 138), text(size: 9.38pt, weight: "bold", fill: ink)[在启动子上], anchor: "center")
  draw.content(P(731, 200), text(size: 9.38pt, weight: "bold", fill: ink)[被阻止转录], anchor: "center")
  // DNA 主干
  draw.line(P(0, 330), P(W, 330), stroke: 2.4pt)
  // 阻遏蛋白基因
  draw.content(P(320, 210), text(size: 7.81pt, weight: "bold", fill: ink)[阻遏物], anchor: "center")
  draw.content(P(320, 255), text(size: 7.81pt, weight: "bold", fill: ink)[蛋白质基因], anchor: "center")
  draw.rect(P(228, 300), P(370, 330), fill: rgb("#B0B0B0"), stroke: 1.2pt)
  // 启动子与操纵子
  draw.rect(P(548, 300), P(682, 330), fill: gold, stroke: 1.2pt)
  draw.content(P(615, 315), text(size: 7.29pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.rect(P(682, 300), P(812, 330), fill: white, stroke: 1.2pt)
  draw.content(P(700, 345), text(size: 7.29pt, weight: "bold", fill: ink)[O], anchor: "center")
  // 结构基因 1-5
  draw.rect(P(812, 300), P(932, 330), fill: yellow, stroke: 1.2pt)
  draw.content(P(872, 315), text(size: 7.29pt, weight: "bold", fill: ink)[1], anchor: "center")
  draw.rect(P(932, 300), P(1048, 330), fill: magenta, stroke: 1.2pt)
  draw.content(P(990, 315), text(size: 7.29pt, weight: "bold", fill: ink)[2], anchor: "center")
  draw.rect(P(1048, 300), P(1162, 330), fill: cyan, stroke: 1.2pt)
  draw.content(P(1105, 315), text(size: 7.29pt, weight: "bold", fill: ink)[3], anchor: "center")
  draw.rect(P(1162, 300), P(1282, 330), fill: blue, stroke: 1.2pt)
  draw.content(P(1222, 315), text(size: 7.29pt, weight: "bold", fill: ink)[4], anchor: "center")
  draw.rect(P(1282, 300), P(1400, 330), fill: navy, stroke: 1.2pt)
  draw.content(P(1341, 315), text(size: 7.29pt, weight: "bold", fill: ink)[5], anchor: "center")
  // 绿色 RNA 聚合酶 + 启动子上的橙/灰辅阻遏复合物
  draw.line(P(612, 262), P(650, 262), P(672, 286), P(650, 312), P(612, 312), close: true, fill: green, stroke: none)
  orange-blob(758, 308)
  trp(712, 288)
  trp(752, 288)
  // 转录受阻的 × 箭头
  draw.line(P(812, 285), P(870, 285), stroke: 2.4pt)
  draw.line(P(858, 278), P(872, 285), P(858, 292), stroke: 2.4pt)
  draw.line(P(822, 265), P(852, 288), stroke: stroke(paint: red, thickness: 3pt))
  draw.line(P(822, 288), P(852, 265), stroke: stroke(paint: red, thickness: 3pt))
  // 左侧转录翻译
  draw.line(P(300, 340), P(300, 465), stroke: 2.2pt)
  draw.line(P(292, 450), P(300, 467), P(308, 450), stroke: 2.2pt)
  draw.content(P(140, 390), text(size: 7.29pt, weight: "bold", fill: ink)[转录], anchor: "center")
  draw.content(P(130, 428), text(size: 7.29pt, weight: "bold", fill: ink)[翻译], anchor: "center")
  orange-inactive(272, 510)
  draw.content(P(300, 615), text(size: 7.81pt, weight: "bold", fill: ink)[非活性], anchor: "center")
  draw.content(P(310, 660), text(size: 7.81pt, weight: "bold", fill: ink)[阻遏物], anchor: "center")
  draw.content(P(310, 705), text(size: 7.81pt, weight: "bold", fill: ink)[蛋白质], anchor: "center")
  // 右侧：trp 积累 → 辅阻遏物
  trp(740, 480); trp(700, 480); trp(720, 505)
  draw.content(P(735, 545), text(size: 7.29pt, weight: "bold", fill: ink)[色氨酸合成], anchor: "center")
  draw.content(P(765, 580), text(size: 7.29pt, weight: "bold", fill: ink)[酶], anchor: "center")
  for p in ((660,470),(700,470),(740,470),(780,470),(660,515),(700,515),(740,515),(780,515),(680,555),(720,555),(760,555),(800,555),(660,590),(700,590),(740,590),(780,590),(680,640)) {
    trp(p.at(0), p.at(1))
  }
  // 虚线弯箭头：trp 积累 → 结合阻遏蛋白
  for k in range(20) {
    let t = k / 19
    draw.circle(P(720 - 250 * t, 440 - 10 * t + 25 * calc.sin(t * 3.14159)), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.line(P(465, 458), P(445, 462), P(460, 474), stroke: 2.4pt)
  orange-inactive(395, 520)
  trp(380, 500); trp(415, 500)
  draw.content(P(345, 585), text(size: 7.29pt, weight: "bold", fill: ink)[excess #text(style: "italic")[trp]], anchor: "center")
  draw.content(P(360, 620), text(size: 7.29pt, weight: "bold", fill: ink)[使阻遏物转化], anchor: "center")
  draw.content(P(370, 655), text(size: 7.29pt, weight: "bold", fill: ink)[进入活性辅阻遏物], anchor: "center")
  // 虚线：辅阻遏物 → operator
  for k in range(24) {
    let t = k / 23
    draw.circle(P(470 + 80 * t, 500 - 180 * t + 40 * calc.sin(t * 3.14159)), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.line(P(695, 292), P(710, 300), stroke: 2pt)
  // 无 mRNA 转录
  draw.line(P(1165, 355), P(1165, 495), stroke: 2.2pt)
  draw.line(P(1157, 480), P(1165, 497), P(1173, 480), stroke: 2.2pt)
  draw.line(P(1140, 390), P(1180, 350), stroke: stroke(paint: red, thickness: 3pt))
  draw.line(P(1150, 430), P(1190, 390), stroke: stroke(paint: red, thickness: 3pt))
  draw.content(P(1195, 525), text(size: 8.86pt, weight: "bold", fill: ink)[无mRNA转录], anchor: "center")
  // 底部结论
  draw.content(P(730, 730), text(size: 9.9pt, weight: "bold", fill: ink)[When #text(style: "italic")[trp] accumulates to excess it becomes a co-repressor…], anchor: "center")
})
