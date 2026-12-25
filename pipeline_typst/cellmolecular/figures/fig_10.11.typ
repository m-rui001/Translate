// =====================================================================
// 图 10.11 —— 原核与真核转录所用 RNA 聚合酶对比（CeTZ 手工重绘）
// 原图：fig_10.11.png（991×658 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 991
#let H = 658
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#000000")
#let dblue = rgb("#1A2AA8")
#let green = rgb("#0E8A1A")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(495, 42), text(size: 10.42pt, weight: "bold", fill: ink)[原核转录], anchor: "center")
  draw.content(P(495, 118), text(size: 7.81pt, weight: "bold", fill: dblue)[Catalyzed by #text(style: "italic")[一种RNA聚合酶]], anchor: "center")
  draw.content(P(495, 240), text(size: 10.42pt, weight: "bold", fill: ink)[真核转录], anchor: "center")
  draw.content(P(495, 322), text(size: 7.81pt, weight: "bold", fill: dblue)[Catalyzed by #text(style: "italic")[3种不同的RNA聚合酶：]], anchor: "center")
  // 三条列标题 + 下划线
  for (x, s) in ((160, "RNA聚合酶I"), (482, "RNA聚合酶II"), (802, "RNA聚合酶III")) {
    draw.content(P(x, 390), text(size: 7.81pt, weight: "bold", fill: ink, s), anchor: "center")
  }
  draw.line(P(70, 422), P(920, 422), stroke: 2.4pt)
  // 第一列
  draw.content(P(180, 470), text(size: 6.25pt, weight: "bold", fill: ink)[28S, 18S, 5.8S], anchor: "center")
  draw.content(P(180, 520), text(size: 6.25pt, weight: "bold", fill: ink)[rRNA], anchor: "center")
  draw.content(P(180, 620), text(size: 6.77pt, weight: "bold", fill: green)[(>90%)], anchor: "center")
  // 第二列
  draw.content(P(482, 470), text(size: 5.73pt, weight: "bold", fill: ink)[mRNA], anchor: "center")
  draw.content(P(482, 620), text(size: 6.77pt, weight: "bold", fill: green)[(#("<5%"))], anchor: "center")
  // 第三列：4S,5S → tRNA / rRNA
  draw.content(P(760, 470), text(size: 5.73pt, weight: "bold", fill: ink)[4S, 5S], anchor: "center")
  draw.line(P(760, 490), P(690, 555), stroke: 2pt)
  draw.line(P(790, 490), P(855, 555), stroke: 2pt)
  draw.content(P(680, 570), text(size: 6.25pt, weight: "bold", fill: ink)[tRNA], anchor: "center")
  draw.content(P(855, 570), text(size: 6.25pt, weight: "bold", fill: ink)[rRNA], anchor: "center")
  draw.content(P(760, 620), text(size: 6.77pt, weight: "bold", fill: green)[(~5%)], anchor: "center")
})
