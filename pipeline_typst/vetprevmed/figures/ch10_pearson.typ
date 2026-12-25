// =====================================================================
// 图 ch10_pearson —— 皮尔逊方格（Pearson square）原理图
// 原图：ch10_pearson.png（900 × 600 px）
// =====================================================================
#set page(width: 11cm, height: 600 / 900 * 11cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 900
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
#let red = rgb("#c02030")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(900, 600), fill: white, stroke: none)

  // 外框
  draw.rect(P(14, 14), P(886, 586), fill: none, stroke: (paint: ink, thickness: 1.5pt))

  // 标题与副标题
  draw.content(P(450, 68), anchor: "center", text(size: 14.5pt, weight: "bold", fill: ink)[皮尔逊方格])
  draw.content(P(450, 116), anchor: "center", text(size: 8.4pt, fill: ink)[所有数值均以干物质基础表示!])

  // 表头
  draw.content(P(290, 162), anchor: "center", text(size: 8.2pt, fill: ink)[养分%])
  draw.content(P(560, 162), anchor: "center", text(size: 8.2pt, fill: ink)[差值])
  draw.content(P(752, 162), anchor: "center", text(size: 8.2pt, fill: ink)[占日粮比例])
  draw.line(P(240, 186), P(676, 186), stroke: (paint: ink, thickness: 1.3pt))

  // 行名
  draw.content(P(116, 240), anchor: "center", text(size: 9pt, weight: "bold", fill: ink)[玉米])
  draw.content(P(116, 332), anchor: "center", text(size: 9pt, weight: "bold", fill: ink)[目标])
  draw.content(P(116, 424), anchor: "center", text(size: 9pt, weight: "bold", fill: ink)[大豆])

  // 交叉线（X）
  draw.line(P(286, 240), P(392, 455), stroke: (paint: rgb("#444444"), thickness: 0.8pt))
  draw.line(P(392, 240), P(286, 455), stroke: (paint: rgb("#444444"), thickness: 0.8pt))

  // 左侧数值与目标
  draw.content(P(340, 240), anchor: "center", text(size: 8.4pt, fill: ink)[A%])
  draw.content(P(340, 426), anchor: "center", text(size: 8.4pt, fill: ink)[B%])
  draw.content(P(338, 332), anchor: "center", text(size: 8.4pt, fill: red)[C%])

  // 差值列
  draw.content(P(490, 240), anchor: "center", text(size: 8.4pt, fill: ink)[D=C-B])
  draw.content(P(490, 426), anchor: "center", text(size: 8.4pt, fill: ink)[E=C-A])

  // 占日粮比例列（红色）
  draw.content(P(688, 240), anchor: "center", text(size: 8.4pt, weight: "bold", fill: red)[D/F%])
  draw.content(P(688, 426), anchor: "center", text(size: 8.4pt, weight: "bold", fill: red)[E/F%])

  // 底线与说明
  draw.line(P(240, 489), P(676, 489), stroke: (paint: ink, thickness: 1.3pt))
  draw.content(P(490, 520), anchor: "center", text(size: 8.4pt, fill: ink)[总和 F=D+E])
  draw.content(P(490, 560), anchor: "center", text(size: 8.4pt, fill: ink)[差值(D 和 E)以正数表示])
})
