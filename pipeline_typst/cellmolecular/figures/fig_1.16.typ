// =====================================================================
// 图 1.16 —— 核糖体组成（CeTZ 手工重绘）
// 原图：fig_1.16.png（1108×763 px）
//  prokaryotes / eukaryotes 两栏，每栏大亚基(半圆)与小亚基(圆弧)示意图 + rDNA 组成文字
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1108
#let H = 763
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
// 大亚基：上半圆 + 平底横线
#let large-sub(cx, cy, r, label) = {
  draw.arc(P(cx, cy), start: 180deg, stop: 0deg, radius: r * u, stroke: 1.4pt)
  draw.line(P(cx - r, cy), P(cx + r, cy), stroke: 1.4pt)
  draw.content(P(cx, cy - r * 0.45), text(size: 7.21pt, weight: "bold", fill: ink, label), anchor: "center")
}
// 小亚基：下半圆弧 + 顶横线
#let small-sub(cx, cy, r, label) = {
  draw.line(P(cx - r, cy), P(cx + r, cy), stroke: 1.4pt)
  draw.arc(P(cx, cy), start: 180deg, stop: 360deg, radius: r * u, stroke: 1.4pt)
  draw.content(P(cx, cy + r * 0.42), text(size: 6.01pt, weight: "bold", fill: ink, label), anchor: "center")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(554, 42), text(size: 12.02pt, weight: "bold", fill: ink)[核糖体组成], anchor: "center")
  // 原核
  draw.content(P(556, 128), text(size: 8.42pt, weight: "bold", fill: ink)[PROKARYOTES], anchor: "center")
  large-sub(108, 236, 72, [50S])
  draw.content(P(108, 266), text(size: 6.61pt, weight: "bold", fill: ink)[大亚基], anchor: "center")
  draw.content(P(222, 206), text(size: 7.81pt, weight: "bold", fill: ink)[23S rRNA + 5S rRNA + 31种核糖体蛋白], anchor: "west")
  small-sub(108, 313, 34, [30S])
  draw.content(P(108, 356), text(size: 6.61pt, weight: "bold", fill: ink)[小亚基], anchor: "center")
  draw.content(P(222, 336), text(size: 7.81pt, weight: "bold", fill: ink)[16S rRNA + 31种核糖体蛋白], anchor: "west")
  // 真核
  draw.content(P(560, 470), text(size: 8.42pt, weight: "bold", fill: ink)[EUKARYOTES], anchor: "center")
  large-sub(108, 586, 74, [60S])
  draw.content(P(108, 616), text(size: 6.61pt, weight: "bold", fill: ink)[大亚基], anchor: "center")
  draw.content(P(222, 564), text(size: 7.81pt, weight: "bold", fill: ink)[28S rRNA + 5S rRNA + 5.8S rRNA + 50个核糖体蛋白], anchor: "west")
  small-sub(108, 674, 34, [40S])
  draw.content(P(108, 716), text(size: 6.61pt, weight: "bold", fill: ink)[小亚基], anchor: "center")
  draw.content(P(222, 700), text(size: 7.81pt, weight: "bold", fill: ink)[18S rRNA + 33种核糖体蛋白], anchor: "west")
})
