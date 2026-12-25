// =====================================================================
// 图 49.6 —— 过去 12 个月显著改善个人福祉的元素（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_49_6.png（1500×911 px）
//
// 横向分组条形图：Lac-Mégantic（黑）与 Granit (elsewhere)（浅青），
// 纵轴 10 个福祉改善元素，横轴 0–80%（步长 10%）。
// 数值按原图条形端点换算（x=412 为 0%，13.2 px/%）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 911
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-black = rgb("#1F1F1F")
#let c-teal = rgb("#A8D5D8")
#let c-ink = rgb("#1A1A1A")
#let c-grid = rgb("#A6A6A6")

// 数据：(类别, Lac-Mégantic 值, Granit 值)
#let data = (
  ([亲戚的支持], 67.4, 67.4),
  ([相互支持的气氛], 64.7, 50.0),
  ([个人项目], 42.5, 41.4),
  ([集体活动], 33.9, 23.3),
  ([绕行路线], 31.4, 24.6),
  ([社区项目], 26.7, 22.9),
  ([刑事审判结束], 25.5, 16.1),
  ([集体行动], 21.3, 8.0),
  ([政府援助], 19.8, 12.3),
  ([心理咨询], 19.8, 12.6),
)

// 横轴：0% 在 x=412，13.2 px/%
#let X(v) = 412 + v * 13.2

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 纵向网格线（0%..80%）与横轴刻度标签 ----
  for i in range(9) {
    let v = i * 10
    let x = X(v)
    draw.line(P(x, 15), P(x, 750), stroke: stroke(paint: c-grid, thickness: 0.9pt))
    draw.content(P(x, 780), text(size: 10.5pt, fill: c-ink)[#(str(v) + "%")], anchor: "center")
  }

  // ---- 10 组横向条形 ----
  let y0 = 28.5
  let dy = 75.2
  for (i, row) in data.enumerate() {
    let (label, a, b) = row
    let yb = y0 + i * dy      // 第一根（黑）中心
    let yt = yb + 22.5        // 第二根（青）中心
    // 类别标签（右对齐于 x=400）
    draw.content(P(400, (yb + yt) / 2), text(size: 10pt, fill: c-ink, label), anchor: "east")
    // Lac-Mégantic（黑）
    draw.rect(P(412, yb - 8.5), P(X(a), yb + 8.5), fill: c-black, stroke: none)
    // Granit (elsewhere)（浅青）
    draw.rect(P(412, yt - 8.5), P(X(b), yt + 8.5), fill: c-teal, stroke: none)
  }

  // ---- 底部图例 ----
  let ly = 850
  draw.rect(P(315, ly - 10), P(337, ly + 12), fill: c-black, stroke: none)
  draw.content(P(347, ly), text(size: 10.5pt, fill: c-ink)[梅甘提克湖], anchor: "west")
  draw.rect(P(715, ly - 10), P(737, ly + 12), fill: c-teal, stroke: none)
  draw.content(P(747, ly), text(size: 10.5pt, fill: c-ink)[花岗岩（其他地方）], anchor: "west")
})
