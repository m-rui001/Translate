// =====================================================================
// 图 12.3 —— lac 操纵子通常处于阻遏状态（CeTZ 手工重绘）
// 原图：fig_12.3.png（1202×788 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1202
#let H = 788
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
#let olive = rgb("#8A8A00")
// 品红色阻遏蛋白块（不规则星形）
#let repressor(x, y, s: 1) = {
  draw.line(P(x - 40 * s, y - 8 * s), P(x - 25 * s, y - 38 * s), P(x - 5 * s, y - 30 * s), P(x + 20 * s, y - 42 * s), P(x + 35 * s, y - 25 * s), P(x + 45 * s, y - 5 * s), P(x + 30 * s, y + 30 * s), P(x - 10 * s, y + 35 * s), P(x - 35 * s, y + 22 * s), close: true, fill: magenta, stroke: 1.2pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(600, 48), text(size: 7.81pt, weight: "bold", fill: ink)[The #text(style: "italic")[lac] Operon is Usually Repressed], anchor: "center")
  // 蓝色 DNA 横线
  draw.line(P(0, 310), P(W, 310), stroke: 1.6pt)
  draw.line(P(0, 390), P(W, 390), stroke: 1.6pt)
  // 基因框
  draw.rect(P(18, 310), P(155, 390), fill: peach, stroke: 1.2pt)
  draw.rect(P(210, 310), P(392, 390), fill: lgreen, stroke: 1.2pt)
  draw.content(P(300, 338), text(size: 7.81pt, weight: "bold", fill: ink)[lac I], anchor: "center")
  draw.rect(P(458, 310), P(595, 390), fill: peach, stroke: 1.2pt)
  draw.rect(P(768, 310), P(945, 390), fill: red, stroke: 1.2pt)
  draw.content(P(856, 350), text(size: 9.77pt, weight: "bold", fill: ink)[lac Z], anchor: "center")
  draw.rect(P(948, 310), P(1132, 390), fill: purple, stroke: 1.2pt)
  draw.content(P(1040, 350), text(size: 9.77pt, weight: "bold", fill: ink)[lac Y], anchor: "center")
  draw.rect(P(1135, 310), P(1200, 390), fill: white, stroke: 1.2pt)
  draw.content(P(1168, 350), text(size: 8.6pt, weight: "bold", fill: ink)[lac A], anchor: "center")
  draw.content(P(660, 350), text(size: 7.81pt, weight: "bold", fill: ink)[操纵区], anchor: "center")
  // promoters 文字与指向
  draw.content(P(250, 210), text(size: 7.81pt, weight: "bold", fill: olive)[启动子], anchor: "center")
  draw.line(P(165, 235), P(100, 305), stroke: 2pt)
  draw.line(P(270, 245), P(495, 345), stroke: 2pt)
  // RNA 聚合酶（绿色 pentagon）
  draw.line(P(520, 222), P(580, 222), P(615, 265), P(580, 305), P(520, 305), close: true, fill: green, stroke: none)
  draw.content(P(600, 150), text(size: 7.03pt, weight: "bold", fill: rgb("#2A6A1A"))[RNA], anchor: "center")
  draw.content(P(610, 205), text(size: 7.03pt, weight: "bold", fill: rgb("#2A6A1A"))[聚合酶], anchor: "center")
  // 结合在 operator 上的阻遏蛋白
  repressor(660, 255, s: 1)
  draw.rect(P(640, 280), P(660, 292), fill: rgb("#6A2A0A"), stroke: none)
  // 转录方向箭头
  draw.line(P(745, 305), P(745, 268), P(800, 268), stroke: 2.4pt)
  draw.line(P(788, 258), P(802, 268), P(788, 278), stroke: 2.4pt)
  // 左：lac I 转录翻译
  draw.content(P(65, 438), text(size: 7.03pt, weight: "bold", fill: ink)[转录，], anchor: "center")
  draw.content(P(125, 485), text(size: 7.03pt, weight: "bold", fill: ink)[翻译], anchor: "center")
  draw.line(P(255, 400), P(255, 540), stroke: 2.4pt)
  draw.line(P(246, 526), P(255, 542), P(264, 526), stroke: 2.4pt)
  repressor(240, 625, s: 1)
  draw.content(P(260, 700), text(size: 7.42pt, weight: "bold", fill: magpurp)[活性lac], anchor: "center")
  draw.content(P(260, 745), text(size: 7.42pt, weight: "bold", fill: magpurp)[阻遏蛋白], anchor: "center")
  // 阻遏蛋白结合到 operator 的弯曲虚线
  for k in range(26) {
    let t = k / 25
    let x = 570 + 70 * t
    let y = 590 - 340 * t + 40 * calc.sin(t * 3.14159)
    draw.circle(P(x, y), radius: 2.6 * u, fill: ink, stroke: none)
  }
  // 右：无转录
  draw.line(P(985, 405), P(985, 520), stroke: 2.4pt)
  draw.line(P(975, 505), P(985, 524), P(995, 505), stroke: 2.4pt)
  draw.content(P(960, 458), text(size: 13.29pt, weight: "bold", fill: red)[#("//")], anchor: "center")
  draw.content(P(985, 575), text(size: 7.42pt, weight: "bold", fill: ink)[无转录], anchor: "center")
})
