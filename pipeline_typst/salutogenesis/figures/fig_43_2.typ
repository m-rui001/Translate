// =====================================================================
// 图 43.2 —— 三次访谈中三类群体的得分比较（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_43_2.png（1500×970 px）
//
// 六根柱：三组群体（General population 蓝 / families in social welfare 红 /
// migrant families 绿），每组两次访谈（1st/2nd interview）；
// 纵轴 0–75（步长 5），柱顶标注具体数值。左上角注明样本量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 970
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#385B9F")
#let c-red = rgb("#E03323")
#let c-green = rgb("#0EB251")
#let c-ink = rgb("#1A1A1A")
#let c-grid = rgb("#D9D9D9")

// 基线 y=850，1 单位 = 9.93 px（0–75）
#let Y(v) = 850 - v * 9.93

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 左上角样本说明 ----
  draw.content(P(8, 20), text(size: 9.5pt, fill: c-ink)[N = 498 第一次访谈], anchor: "west")
  draw.content(P(8, 50), text(size: 9.5pt, fill: c-ink)[N = 390 第二次访谈], anchor: "west")

  // ---- 横向网格线与纵轴刻度 0–75 ----
  for i in range(16) {
    let v = i * 5
    let y = Y(v)
    draw.line(P(32, y), P(1495, y), stroke: stroke(paint: c-grid, thickness: 1.0pt))
    draw.content(P(28, y), text(size: 8pt, fill: c-ink)[#str(v)], anchor: "east")
  }

  // ---- 六根柱与数值标签 ----
  let bars = (
    (120, 196, 69.99, c-blue),
    (364, 440, 68.37, c-blue),
    (607, 684, 61.54, c-red),
    (851, 927, 67.85, c-red),
    (1095, 1171, 61.5, c-green),
    (1339, 1415, 68.37, c-green),
  )
  for (x0, x1, v, col) in bars {
    let y = Y(v)
    draw.rect(P(x0, y), P(x1, 850), fill: col, stroke: none)
    draw.content(
      P((x0 + x1) / 2, y - 16),
      text(font: ("Calibri", "Arial"), size: 9.5pt, fill: c-ink)[#str(v)],
      anchor: "center",
    )
  }

  // ---- 横轴访谈标签 ----
  let xs = (158, 402, 645.5, 889, 1133, 1377)
  let xs-labels = ([第一次访谈], [第二次访谈], [第一次访谈], [第二次访谈], [第一次访谈], [第二次访谈])
  for (i, body) in xs-labels.enumerate() {
    draw.content(P(xs.at(i), 886), text(size: 9.5pt, fill: c-ink, body), anchor: "center")
  }

  // ---- 分组标签与分隔线 ----
  draw.content(P(290, 933), text(size: 9.5pt, fill: c-ink)[一般人群], anchor: "center")
  draw.content(P(768, 933), text(size: 9.5pt, fill: c-ink)[社会福利家庭], anchor: "center")
  draw.content(P(1256, 933), text(size: 9.5pt, fill: c-ink)[流动家庭], anchor: "center")
  // 组间竖直分隔线
  draw.line(P(527, 858), P(527, 962), stroke: stroke(paint: c-grid, thickness: 1.0pt))
  draw.line(P(1010, 858), P(1010, 962), stroke: stroke(paint: c-grid, thickness: 1.0pt))
})
