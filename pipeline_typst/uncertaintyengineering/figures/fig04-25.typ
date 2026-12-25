// =====================================================================
// 图 4.25 —— 不同模型下条件概率 P(H_{y,k,q} | A_{y,k}) 随事件 k 的变化
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-25.png（550×443 px）
// 画面：横轴事件 k（1–9），纵轴概率（0–0.5）。四条折线分别为：
//   点线（最高的一条）、点划线、长虚线、实线（最低的一条）。
// 折线在 k=1..9 各整数点的数值由原图逐点量取，折线用直线段连接。
// 坐标轴：x 轴 y=358，k=1 在 x=111，每单位 53.5 px；y 轴 x=111，每单位 684 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 550
#set page(width: 12cm, height: 443 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 数据坐标 → 原图像素
#let X(k) = 111 + 53.5 * (k - 1)
#let Y(d) = 358 - 684 * d

// 将 (k, p) 数据序列转换成像素折线并绘制
#let series(data, st) = {
  let pts = data.map(p => P(X(p.at(0)), Y(p.at(1))))
  draw.line(..pts, stroke: st)
}

#canvas({
  draw.rect(P(0, 0), P(550, 443), fill: white, stroke: none)

  // --- 1. 坐标轴 ---
  draw.line(P(111, 358), P(544, 358), stroke: 1.2pt + c-ink)
  draw.line(P(111, 12), P(111, 358), stroke: 1.2pt + c-ink)
  // y 轴刻度与标签 0..0.5
  for k in range(6) {
    let yy = Y(k * 0.1)
    draw.line(P(104, yy), P(111, yy), stroke: 1.0pt + c-ink)
    let lab = if k == 0 { "0" } else { "0." + str(k) }
    draw.content(P(96, yy), text(size: 11pt)[#lab], anchor: "east")
  }
  // x 轴刻度与标签 2/4/6/8（刻度向下）
  for k in (2, 4, 6, 8) {
    let xx = X(k)
    draw.line(P(xx, 358), P(xx, 366), stroke: 1.0pt + c-ink)
    draw.content(P(xx, 386), text(size: 11pt)[#k], anchor: "center")
  }

  // --- 2. 四条折线（数据点为 k=1..9 的逐点量取值）---
  // 点线（最高）
  series(
    ((1, 0.360), (2, 0.400), (3, 0.480), (4, 0.410), (5, 0.380), (6, 0.410), (7, 0.380), (8, 0.420), (9, 0.345)),
    (paint: c-ink, thickness: 1.1pt, dash: "dotted"),
  )
  // 点划线
  series(
    ((1, 0.352), (2, 0.440), (3, 0.360), (4, 0.420), (5, 0.332), (6, 0.300), (7, 0.415), (8, 0.408), (9, 0.380)),
    (paint: c-ink, thickness: 1.1pt, dash: "dash-dotted"),
  )
  // 长虚线
  series(
    ((1, 0.190), (2, 0.085), (3, 0.135), (4, 0.110), (5, 0.215), (6, 0.225), (7, 0.115), (8, 0.088), (9, 0.200)),
    (paint: c-ink, thickness: 1.1pt, dash: "dashed"),
  )
  // 实线（最低）
  series(
    ((1, 0.110), (2, 0.050), (3, 0.038), (4, 0.050), (5, 0.074), (6, 0.068), (7, 0.088), (8, 0.090), (9, 0.088)),
    (paint: c-ink, thickness: 1.1pt),
  )

  // --- 3. 轴标题 ---
  draw.content(
    P(26, 185),
    text(size: 13pt, rotate(-90deg, reflow: true)[概率 $P(H_(y,k,q) | A_(y,k))$]),
    anchor: "center",
  )
  draw.content(P(300, 425), text(size: 13pt)[事件 $k$], anchor: "center")
})
