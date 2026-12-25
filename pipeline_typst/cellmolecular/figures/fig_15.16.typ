// =====================================================================
// 图 15.16 —— 测序反应中四种 ddNTP 的链终止产物（CeTZ 手工重绘）
// 原图：fig_15.16.png（1127×868 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1127
#let H = 868
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A1AE8")
// 一组 5 条泳道 + 终止条带
#let group(x0, title, bandc, heights) = {
  draw.content(P(x0 + 130, 122), text(size: 8.73pt, weight: "bold", fill: ink, title), anchor: "center")
  // 5 条蓝色竖条
  for i in range(5) {
    let x = x0 + i * 48
    draw.rect(P(x, 135), P(x + 22, 790), fill: blue, stroke: none)
    // 下方起始引物块（较宽）
    draw.rect(P(x - 10, 738), P(x + 32, 790), fill: blue, stroke: none)
    draw.rect(P(x, 738), P(x + 22, 790), fill: rgb("#2A3AE8"), stroke: none)
  }
  // 彩色终止椭圆
  for (i, hy) in heights.enumerate() {
    let x = x0 + i * 48 + 24
    draw.rect(P(x - 14, hy - 16), P(x + 14, hy + 16), radius: 14 * u, fill: bandc, stroke: stroke(paint: ink, thickness: 1pt))
    draw.line(P(x - 20, hy), P(x - 6, hy), stroke: 1.6pt)
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(563, 42), text(size: 8.73pt, weight: "bold", fill: ink)[DNA 测序反应中的 DNA 合成], anchor: "center")
  // 四组
  group(40, [双脱氧(A)], rgb("#F02020"), (155, 190, 220, 270, 610))
  group(310, [双脱氧(C)], rgb("#20A020"), (310, 355, 440, 475, 690))
  group(580, [双脱氧(G)], rgb("#F0E020"), (250, 420, 525, 580, 635))
  group(850, [双脱氧(T)], rgb("#C020C0"), (340, 390, 455, 515, 640))
  // 引物箭头与标签
  draw.line(P(98, 815), P(52, 790), stroke: 2pt)
  draw.line(P(115, 815), P(120, 790), stroke: 2pt)
  draw.line(P(130, 815), P(190, 790), stroke: 2pt)
  draw.line(P(150, 815), P(255, 790), stroke: 2pt)
  draw.line(P(170, 815), P(270, 790), stroke: 2pt)
  draw.content(P(125, 850), text(size: 9.15pt, weight: "bold", fill: ink)[引物], anchor: "center")
  // 底部：dideoxy termination 标注
  draw.content(P(470, 810), text(size: 9.57pt, weight: "bold", style: "italic", fill: ink)[二脱氧终止], anchor: "center")
})
