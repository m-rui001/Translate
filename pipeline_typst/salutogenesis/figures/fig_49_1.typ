// =====================================================================
// 图 49.1 —— 2018 年 Granit 地区受访者遭遇的损失类型（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_49_1.png（1004×596 px）
//
// 单系列柱状图（蓝色），纵轴 0–80%（步长 10%），五根柱分别对应
// 人员伤亡 / 物质损失 / 主观损失 / 至少三种之一 /
// 全部三种（高暴露），柱顶标注百分比。
// 柱高与原图逐像素对应：基线 y=528，1% = 6.388 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let pw = 1004
#let ph = 596
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#4B70B7")
#let c-ink = rgb("#262626")
#let c-axis = rgb("#BFBFBF")

#let Y(v) = 528 - v * 6.388

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(68, 40), P(68, 528), P(975, 528), stroke: stroke(paint: c-axis, thickness: 1.2pt))
  // 纵轴刻度与标签
  for i in range(9) {
    let v = i * 10
    let y = Y(v)
    draw.line(P(68, y), P(78, y), stroke: stroke(paint: c-axis, thickness: 1.2pt))
    draw.content(P(58, y), text(size: 11pt, fill: c-ink)[#(str(v) + "%")], anchor: "east")
  }

  // ---- 五根柱与数值标签 ----
  let bars = (
    (127, 185, 63.9, [人员伤亡]),
    (314, 373, 23.3, [物质损失]),
    (502, 561, 53.7, [主观\
损失]),
    (690, 749, 75.5, [至少遭受\
三种之一]),
    (878, 936, 16.7, [全部三种\
（高暴露）]),
  )
  for (x0, x1, v, label) in bars {
    let y = Y(v)
    draw.rect(P(x0, y), P(x1, 528), fill: c-blue, stroke: none)
    // 数值标签（柱顶上方）
    draw.content(
      P((x0 + x1) / 2, y - 15),
      text(font: ("Calibri", "Arial"), size: 11pt, weight: "bold", fill: c-ink)[#(str(v) + "%")],
      anchor: "center",
    )
    // 横轴标签（居中，两行时手动换行）
    draw.content(
      P((x0 + x1) / 2, 562),
      text(font: ("Calibri", "Arial"), size: 9.5pt, fill: c-ink, label),
      anchor: "center",
    )
  }
})
