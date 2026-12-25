// =====================================================================
// 图 4.3 —— 1970–2020 年世界化肥消费量（含预测量）
// 原图：figures/fig4.3.jpg（965×532 px，书内中文版）
// 浅灰水平网格 + 蓝色折线与圆形数据点（圆内白色数值）。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let px-w = 965
#let px-h = 532
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-blue = rgb("#4a8cc4")
#let c-ink = rgb("#222222")

// 数据圆：圆心与数值（原图像素坐标逐点量取）
#let pts = (
  (147, 390, "32"), (226, 372, "42"), (303, 340, "60"), (378, 312, "75"),
  (452, 303, "80"), (531, 301, "81"), (608, 293, "85"), (685, 281, "92"),
  (759, 251, "108"), (829, 131, "174"), (908, 38, "225"),
)

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 水平网格线 ----------
  for gy in (5, 93, 182, 270, 359) {
    draw.line(P(54, gy), P(933, gy), stroke: (paint: rgb("#d9d9d9"), thickness: 0.8pt))
  }
  // ---------- 坐标轴 ----------
  draw.line(P(54, 449), P(933, 449), stroke: (paint: c-ink, thickness: 1.2pt))
  // x 轴刻度与年份标签（原图 1960 与 1970 之间亦等距排布）
  let xlabels = (
    (73, "1960"), (149, "1970"), (225, "1975"), (301, "1980"), (377, "1985"),
    (454, "1990"), (530, "1995"), (606, "2000"), (681, "2005"), (758, "2010"),
    (834, "2015"), (910, "2020"),
  )
  for xl in xlabels {
    draw.line(P(xl.at(0), 449), P(xl.at(0), 462), stroke: (paint: c-ink, thickness: 1.0pt))
    draw.content(P(xl.at(0), 476), anchor: "center", text(size: 9pt, c-ink)[#xl.at(1)])
  }
  // 轴标题
  draw.content(P(492, 516), anchor: "center", text(size: 9.5pt, c-ink)[年])
  // 左侧纵轴标题（原图中文版略微裁切，保持相同位置）
  draw.content(P(20, 217), anchor: "center", text(size: 5.6pt, c-ink)[使用量（百万吨）])

  // ---------- 折线 ----------
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
      stroke: (paint: c-blue, thickness: 3.4pt))
  }
  // ---------- 圆形数据点与数值 ----------
  for pt in pts {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 30 * u * 1cm, fill: c-blue, stroke: none)
    draw.content(P(pt.at(0), pt.at(1)), anchor: "center",
      text(size: 11.5pt, weight: "bold", fill: white)[#pt.at(2)])
  }
})
