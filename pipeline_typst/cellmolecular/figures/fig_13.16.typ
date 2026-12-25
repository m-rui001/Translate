// =====================================================================
// 图 13.16 —— 氨基酸匮乏时 GCN4 的高水平翻译（CeTZ 手工重绘）
// 原图：fig_13.16.jpeg（1348×553 px）
// 注：原图底部为裁切黑边，这里保留黑边与全部可见元素
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1348
#let H = 553
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#0E8A1A")
#let pink = rgb("#E8A8E0")
#let lgreen = rgb("#CCE8CC")
#let orange = rgb("#F0A060")
#let dblue = rgb("#3A4A8A")
// 60S 大亚基（橙色球）
#let s60(x, y, r: 30) = draw.circle(P(x, y), radius: r * u, fill: orange, stroke: stroke(paint: dblue, thickness: 2pt))
// 三元复合物小图标
#let ternary(x, y) = {
  draw.rect(P(x - 14, y - 8), P(x + 14, y + 8), radius: 8 * u, fill: rgb("#F0E030"), stroke: 0.8pt)
  draw.content(P(x, y), text(size: 3.31pt, weight: "bold", fill: ink)[eIF2], anchor: "center")
  draw.line(P(x + 16, y), P(x + 30, y + 8), stroke: 1.4pt)
  draw.circle(P(x + 34, y + 10), radius: 5 * u, fill: rgb("#A0C8F0"), stroke: 0.8pt)
  draw.content(P(x + 34, y - 6), text(size: 3.31pt, weight: "bold", fill: ink)[Met], anchor: "center")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(674, 26), text(size: 9.62pt, weight: "bold", fill: ink)[氨基酸缺乏导致GCN4翻译水平升高], anchor: "center")
  // 散布的 60S 大亚基
  for p in ((125,130),(310,110),(460,100),(710,125),(940,155),(1015,130),(1140,265),(1240,110),(845,300),(280,270),(1085,245),(375,470),(705,520)) {
    s60(p.at(0), p.at(1), r: if p.at(1) > 450 { 30 } else { 28 })
  }
  draw.content(P(1120, 150), text(size: 9.02pt, weight: "bold", fill: ink)[60S], anchor: "center")
  draw.content(P(1120, 182), text(size: 9.02pt, weight: "bold", fill: ink)[亚基], anchor: "center")
  // 三元复合物（多个小图标）
  for p in ((450,170),(535,170),(365,245),(720,222),(820,155)) {
    ternary(p.at(0), p.at(1))
  }
  draw.content(P(430, 222), text(size: 7.81pt, weight: "bold", fill: ink)[三元], anchor: "center")
  draw.content(P(440, 255), text(size: 7.81pt, weight: "bold", fill: ink)[复合物], anchor: "center")
  // 虚线弯箭头：三元复合物 → uORF4
  for k in range(16) {
    let t = k / 15
    draw.circle(P(820 - 110 * calc.sin(t * 3.14159) * 0.8, 195 + 120 * t), radius: 2 * u, fill: ink, stroke: none)
  }
  draw.line(P(700, 320), P(710, 345), stroke: 2pt)
  draw.line(P(700, 336), P(710, 350), P(718, 333), stroke: 2pt)
  // 结合在 uORF4 附近的复合物小图标
  for p in ((805,335),(880,335)) {
    draw.rect(P(p.at(0) - 16, p.at(1) - 10), P(p.at(0) + 16, p.at(1) + 10), radius: 9 * u, fill: rgb("#F0E030"), stroke: 0.8pt)
    draw.content(P(p.at(0), p.at(1)), text(size: 3.31pt, weight: "bold", fill: ink)[eIF2], anchor: "center")
    draw.circle(P(p.at(0) + 22, p.at(1) - 6), radius: 5 * u, fill: rgb("#A0C8F0"), stroke: 0.8pt)
  }
  // mRNA 主干
  draw.line(P(20, 395), P(1300, 395), stroke: 3pt)
  draw.content(P(18, 380), text(size: 9.02pt, weight: "bold", fill: green)[5’], anchor: "center")
  draw.content(P(1320, 380), text(size: 9.02pt, weight: "bold", fill: green)[3’], anchor: "center")
  // 小黄点（起始复合物）
  for x in (185, 482, 615, 778, 835, 870, 900) {
    draw.rect(P(x - 10, 378), P(x + 10, 392), radius: 5 * u, fill: rgb("#F0E030"), stroke: 0.8pt)
  }
  // uORF 框
  for (x0, x1, lab) in ((190, 320, "uORF1"), (365, 495, "uORF2"), (540, 670, "uORF3"), (705, 810, "uORF4")) {
    draw.rect(P(x0, 375), P(x1, 425), fill: pink, stroke: 1.4pt)
    draw.content(P((x0 + x1) / 2, 400), text(size: 7.81pt, weight: "bold", fill: ink, lab), anchor: "center")
  }
  // uORF4 底部粉色高亮圆
  draw.circle(P(678, 400), radius: 34 * u, fill: rgb("#F8D0F0"), stroke: stroke(paint: rgb("#F0C000"), thickness: 2pt))
  // GCN4 ORF
  draw.rect(P(910, 370), P(1215, 430), fill: lgreen, stroke: 1.4pt)
  draw.content(P(1062, 400), text(size: 9.02pt, weight: "bold", fill: ink)[GCN4 ORF], anchor: "center")
  // 翻译起始箭头
  draw.line(P(905, 370), P(905, 340), P(1000, 340), stroke: 2.4pt)
  draw.line(P(986, 332), P(1002, 340), P(986, 348), stroke: 2.4pt)
  // 60S 结合在 uORF4 后（橙色小圆）
  s60(865, 395, r: 26)
  // 底部黑边（原图裁切残留）
  draw.rect(P(0, 428), P(W, H), fill: black, stroke: none)
  draw.circle(P(375, 470), radius: 28 * u, fill: orange, stroke: stroke(paint: dblue, thickness: 2pt))
  draw.circle(P(705, 520), radius: 28 * u, fill: orange, stroke: stroke(paint: dblue, thickness: 2pt))
})
