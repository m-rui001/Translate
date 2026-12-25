// =====================================================================
// p21_f3 —— 基于知识转移的网络图（CeTZ 手工重绘）
// 原图：pipeline_typst/tourismict/figures/p21_f3.png（891×538 px）
// 6 个行动者节点（Štrba、Vysoké Tatry、DMO、TMR、Poprad、Tourism
// Association）及有向加权连边；线宽表示关系强弱，箭头表示转移方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 891×538，宽 14 cm
#let u = 14 / 891
#set page(width: 14cm, height: 538 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gray = rgb("#7a7a7a")

#let node(x, y, r) = draw.circle(P(x, y), radius: r * u, fill: ink, stroke: none)
#let lab(x, y, body, anc: "center") = draw.content(P(x, y), anchor: anc,
  text(size: 8.6pt, fill: ink, body))
#let edge(x1, y1, x2, y2, w, col: ink, scale: 0.9) = draw.line(
  P(x1, y1), P(x2, y2),
  stroke: (w * 1pt) + col,
  mark: (end: "stealth", fill: col, scale: scale))

#context canvas({
  draw.rect(P(0, 0), P(891, 538), fill: white, stroke: none)

  // 先画细灰色边
  edge(450, 78, 239, 500, 0.8, col: gray, scale: 0.7)   // Štrba → Tourism Association
  edge(423, 291, 450, 80, 0.8, col: gray, scale: 0.7)   // DMO → Štrba
  edge(423, 291, 782, 250, 0.8, col: gray, scale: 0.7)  // DMO → TMR
  edge(782, 250, 757, 429, 1.2, col: ink, scale: 0.8)   // TMR → Poprad

  // 粗/中等权重边
  edge(171, 191, 423, 291, 3.0)                          // Vysoké Tatry → DMO
  edge(171, 191, 239, 500, 1.5)                          // Vysoké Tatry → Tourism Association
  edge(239, 500, 423, 291, 5.0)                          // Tourism Association → DMO
  edge(239, 500, 782, 250, 2.5)                          // Tourism Association → TMR
  edge(423, 291, 757, 429, 2.5)                          // DMO → Poprad

  // 节点
  node(450, 78, 6)
  node(171, 191, 12)
  node(423, 291, 8)
  node(782, 250, 14)
  node(757, 429, 12)
  node(239, 500, 11)

  // 标签
  lab(540, 66, "什特尔巴市镇")
  lab(237, 163, "上塔特拉山市镇")
  lab(423, 274, "DMO")
  lab(782, 231, "TMR")
  lab(806, 414, "波普拉德市镇")
  lab(239, 520, "旅游协会")
})
