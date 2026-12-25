// =====================================================================
// 图 9.x —— 分配函数 g 的二部图表示示例（原图 ch9_bipartite.png，420×198 px）
// 上排：●, d1, d2, d3；下排：●, d1, d2, d3。
// 边：●→●、●→d1、d2→d3、d3→d3（均为从左上到右下的箭头）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11.0
#let PW = 420
#let PH = 198
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 上/下两排的节点坐标
#let top-y = 33
#let bot-y = 160
#let xs = (89, 170, 258, 345)

// 实心点（抽象符号 ●）
#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 5.5 * u, fill: black, stroke: none)

// 带箭头的连线
#let arr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.3pt,
  mark: (end: "stealth", fill: black, scale: 1.7))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 节点文字 ----
  dot(xs.at(0), top-y)
  dot(xs.at(0), bot-y)
  for i in range(1, 4) {
    draw.content(P(xs.at(i), top-y), text(size: 18pt)[$d_#i$], anchor: "center")
    draw.content(P(xs.at(i), bot-y), text(size: 18pt)[$d_#i$], anchor: "center")
  }

  // ---- 边：dot → dot ----
  arr((89, 39), (89, 154))

  // ---- 边：top dot → bottom d1 ----
  arr((94, 38), (165, 152))

  // ---- 边：top d2 → bottom d3 ----
  arr((264, 39), (336, 152))

  // ---- 边：top d3 → bottom d3 ----
  arr((345, 40), (345, 153))
})
