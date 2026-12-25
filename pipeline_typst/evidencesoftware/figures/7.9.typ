// =====================================================================
// 图 7.9 —— C 源代码中嵌套基块的 for 循环数量（上：指数拟合，下：幂律拟合）
// 原图：figures/7.9.png（754×1508 px）
// 上：x 线性（0–25）；下：x 对数（1–20）；两图 y 均为对数（1–1000）。
// 青色“+”为数据点，红线为拟合线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 754
#set page(width: W*1cm, height: 1508 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let C = rgb("#00FFFF")
#let R = rgb("#FF0000")
#let d-top = ((158,39), (180,138), (202,143), (227,228), (247,234), (218,231), (224,237), (269,294), (291,305), (313,319), (335,338), (358,372), (403,379), (380,387), (427,403), (448,443), (514,461), (470,472), (490,474), (582,499), (537,540), (559,573), (626,573), (648,629), (693,629), (715,629), (669,631))
#let d-bot = ((158,800), (276,899), (346,905), (394,993), (433,996), (464,1056), (491,1061), (488,1069), (497,1067), (515,1078), (536,1097), (527,1099), (533,1105), (552,1134), (582,1141), (568,1148), (596,1167), (609,1205), (642,1223), (626,1234), (670,1261), (652,1302), (662,1335), (686,1335), (705,1391))

// 共用 y 刻度（上下面板相同：1000/500/100/50/10/5/1）
#let yticks(t) = for (y, s) in ((71, "1000"), (127, "500"), (257, "100"), (313, "50"), (443, "10"), (499, "5"), (629, "1")) {
  draw.line(P(128, y + t), P(135, y + t), stroke: 1pt + K)
  draw.content(P(122, y + t), [#s], anchor: "east")
}
#let plus(pts, t) = for (x, y) in pts {
  draw.line(P(x - 6, y + t), P(x + 6, y + t), stroke: 0.9pt + C)
  draw.line(P(x, y + t - 6), P(x, y + t + 6), stroke: 0.9pt + C)
}

#context canvas({
  draw.rect(P(0, 0), P(754, 1508), fill: white, stroke: none)
  // ---------- 上面板：指数拟合 ----------
  draw.line(P(135, 15), P(135, 653), stroke: 1.1pt + K)
  draw.line(P(135, 653), P(738, 653), stroke: 1.1pt + K)
  yticks(0)
  for (x, t) in ((135, "0"), (247, "5"), (358, "10"), (470, "15"), (581, "20"), (693, "25")) {
    draw.line(P(x, 653), P(x, 660), stroke: 1pt + K)
    draw.content(P(x, 686), [#t], anchor: "center")
  }
  draw.content(P(430, 722), [基本块深度], anchor: "center")
  draw.content(P(42, 320), text(rotate(-90deg, reflow: true)[循环]), anchor: "center")
  plus(d-top, 0)
  draw.line(P(203, 213), P(697, 648), stroke: 1.2pt + R)

  // ---------- 下面板：幂律拟合（偏移 762px） ----------
  let t = 762
  draw.line(P(135, 15 + t), P(135, 653 + t), stroke: 1.1pt + K)
  draw.line(P(135, 653 + t), P(738, 653 + t), stroke: 1.1pt + K)
  yticks(t)
  for (x, s) in ((157.5, "1"), (276, "2"), (433, "5"), (551.5, "10"), (670, "20")) {
    draw.line(P(x, 653 + t), P(x, 660 + t), stroke: 1pt + K)
    draw.content(P(x, 686 + t), [#s], anchor: "center")
  }
  draw.content(P(440, 722 + t), [基本块深度], anchor: "center")
  draw.content(P(42, 320 + t), text(rotate(-90deg, reflow: true)[循环]), anchor: "center")
  plus(d-bot, t)
  draw.line(P(158, 789), P(551, 1115), stroke: 1.2pt + R)
})
