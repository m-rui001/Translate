// =====================================================================
// 图 11.6 —— 氨酰-tRNA 与核糖体滤膜结合实验破译剩余密码子（CeTZ 手工重绘）
// 原图：fig_11.6.png（1044×788 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1044
#let H = 788
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
// tRNA 三叶草简化图标：三个环 + 底部反密码子茎
#let trna(cx, cy, s: 1) = {
  let r = 10 * s
  draw.circle(P(cx, cy - 16 * s), radius: r * u, stroke: 1.4pt)
  draw.circle(P(cx - 20 * s, cy + 2 * s), radius: r * u, stroke: 1.4pt)
  draw.circle(P(cx + 20 * s, cy + 2 * s), radius: r * u, stroke: 1.4pt)
  draw.line(P(cx, cy - 6 * s), P(cx, cy + 26 * s), stroke: 1.4pt)
  draw.line(P(cx - 8 * s, cy + 16 * s), P(cx + 8 * s, cy + 16 * s), stroke: 1.4pt)
}
// 核糖体（灰色带纹理的哑铃形）
#let ribo(cx, cy) = {
  draw.circle(P(cx - 12, cy - 6), radius: 16 * u, fill: rgb("#B8B8B8"), stroke: 1pt)
  draw.circle(P(cx + 12, cy + 4), radius: 18 * u, fill: rgb("#9A9A9A"), stroke: 1pt)
  draw.rect(P(cx - 10, cy - 8), P(cx + 14, cy + 12), fill: rgb("#ACACAC"), stroke: none)
  // 深色细节
  for i in range(10) {
    draw.circle(P(cx - 16 + calc.rem(i * 11, 44), cy - 10 + calc.rem(i * 13, 24)), radius: 2 * u, fill: rgb("#555555"), stroke: none)
  }
}
// 灰色滤膜椭圆
#let filter(cx, cy) = draw.rect(P(cx - 100, cy - 44), P(cx + 100, cy + 44), radius: 44 * u, fill: rgb("#D0D0D0"), stroke: 1pt)
// 向下箭头
#let down(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: 1.5pt)
  draw.line(P(x - 7, y1 - 12), P(x, y1), P(x + 7, y1 - 12), stroke: 1.5pt)
}
// 标签（tRNA 旁的小字）
#let lbl(x, y, s) = draw.content(P(x, y), text(size: 8.73pt, weight: "bold", fill: ink, s), anchor: "center")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(522, 38), text(size: 15.45pt, weight: "bold", fill: ink)[破解剩余的密码], anchor: "center")
  draw.content(P(522, 92), text(size: 11.42pt, weight: "bold", fill: ink)[#text(fill: ink)[氨基酰基]-tRNAs help crack the genetic code:], anchor: "center")
  // ============ 左栏：全部通过滤膜 ============
  // 上方三个 tRNA
  trna(140, 190); lbl(120, 135, [Leu])
  trna(300, 175); lbl(285, 240, [Glu])
  trna(415, 190); lbl(360, 255, [Phe])
  lbl(275, 285, [UUU])
  // 箭头 1/2/3
  down(140, 250, 400)
  down(300, 265, 350)
  down(415, 250, 440)
  down(330, 310, 370) // UUU 进入
  // 滤膜
  filter(215, 390)
  draw.line(P(270, 385), P(270, 425), stroke: 1pt)
  draw.line(P(270, 425), P(255, 425), P(270, 436), P(285, 425), P(270, 425), stroke: 1pt)
  lbl(275, 465, [UUU])
  // 下方三个 tRNA
  down(140, 420, 495)
  trna(140, 525); lbl(120, 470, [Leu])
  down(385, 450, 560)
  trna(385, 605); lbl(365, 660, [Glu])
  down(465, 460, 560)
  trna(465, 605); lbl(470, 660, [Phe])
  draw.content(P(215, 700), text(size: 11.42pt, weight: "bold", fill: ink)[所有物质都能通过], anchor: "center")
  draw.content(P(215, 742), text(size: 11.42pt, weight: "bold", fill: ink)[通过滤器], anchor: "center")
  // ============ 中栏：核糖体被截留 ============
  ribo(480, 200)
  ribo(560, 170)
  down(480, 235, 390)
  down(565, 205, 400)
  filter(500, 430)
  ribo(475, 480)
  ribo(545, 478)
  draw.content(P(550, 545), text(size: 10.75pt, weight: "bold", fill: ink)[核糖体是], anchor: "center")
  draw.content(P(550, 585), text(size: 10.75pt, weight: "bold", fill: ink)[保留并粘附], anchor: "center")
  draw.content(P(550, 625), text(size: 10.75pt, weight: "bold", fill: ink)[到过滤器], anchor: "center")
  // ============ 右栏：核糖体结合的氨酰-tRNA 存留 ============
  trna(700, 170); lbl(680, 120, [Leu])
  trna(890, 230); lbl(880, 285, [Glu])
  lbl(745, 130, [UUU])
  ribo(840, 190)
  // 带 tRNA 的核糖体：phe-tRNA 在 P 位
  trna(790, 290); lbl(770, 240, [Phe])
  draw.line(P(752, 290), P(820, 290), stroke: 1pt)
  filter(800, 430)
  down(700, 245, 480)
  trna(700, 500); lbl(680, 450, [Leu])
  down(880, 300, 480)
  trna(880, 500); lbl(890, 450, [Glu])
  down(760, 300, 480)
  lbl(770, 450, [UUU])
  draw.content(P(815, 585), text(size: 11.09pt, weight: "bold", fill: ink)[核糖体结合氨基], anchor: "center")
  draw.content(P(815, 625), text(size: 11.09pt, weight: "bold", fill: ink)[酰基tRNA被保留], anchor: "center")
  // 底部结论
  draw.content(P(522, 758), text(size: 12.77pt, weight: "bold", fill: ink)[这些实验将每个密码子与一个氨基酸匹配！], anchor: "center")
})
