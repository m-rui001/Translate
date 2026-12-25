// =====================================================================
// 图 7.23 —— “之前/之后/著名/虚构”四组传记的假阳性率（上图 2 天，下图 1 周）
// 原图：figures/7.23.png（748×1467 px）
// 横轴：主题相关性（中性/低/中等/高）；纵轴：误报率（百分比 0–40）。
// 四条折线：之前（红）、之后（绿）、著名（青）、虚拟（紫）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 748
#set page(width: W*1cm, height: 1467 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let R = rgb("#FF0000")
#let G = rgb("#80FF00")
#let C = rgb("#00FFFF")
#let P_ = rgb("#8000FF")

// 像素坐标数据（x 为四个类别位置 156/336/520/701）
#let d-red = ((156,611.5),(336,426),(520,74.5),(701,310))
#let d-green = ((156,631),(336,621),(520,377.5),(701,579))
#let d-cyan = ((156,627),(336,504),(520,307),(701,193))
#let d-purple = ((156,641),(336,463),(520,387.5),(701,542.5))
#let d2-red = ((156,1299),(336,1056),(520,785),(701,938))
#let d2-green = ((156,1350.5),(336,1017.6),(520,1055),(701,1055.5))
#let d2-cyan = ((156,1367.5),(336,1291),(520,899.4),(701,785.5))
#let d2-purple = ((156,1384.5),(336,1330),(520,1096),(701,1371))

#let plus(pts, col) = for (x, y) in pts {
  draw.line(P(x - 8, y), P(x + 8, y), stroke: 1.1pt + col)
  draw.line(P(x, y - 8), P(x, y + 8), stroke: 1.1pt + col)
}
#let series(pts, col) = {
  for i in range(1, pts.len()) {
    draw.line(P(pts.at(i - 1).at(0), pts.at(i - 1).at(1)),
              P(pts.at(i).at(0), pts.at(i).at(1)), stroke: 1.2pt + col)
  }
  plus(pts, col)
}

#context canvas({
  draw.rect(P(0, 0), P(748, 1467), fill: white, stroke: none)
  // ============ 上面板：2 天 ============
  draw.line(P(133, 30), P(133, 659), stroke: 1.1pt + K)
  draw.line(P(133, 659), P(730, 659), stroke: 1.1pt + K)
  for (x, t) in ((156, "中性"), (336, "低"), (520, "中等"), (701, "高")) {
    draw.line(P(x, 659), P(x, 666), stroke: 1pt + K)
    draw.content(P(x, 692), [#t], anchor: "center")
  }
  for (y, t) in ((36, "40"), (192, "30"), (347.5, "20"), (503.5, "10"), (658.5, "0")) {
    draw.line(P(126, y), P(133, y), stroke: 1pt + K)
    draw.content(P(120, y), [#t], anchor: "east")
  }
  draw.content(P(48, 330), text(rotate(-90deg, reflow: true)[误报率（百分比）]), anchor: "center")
  series(d-red, R)
  series(d-green, G)
  series(d-cyan, C)
  series(d-purple, P_)
  for (y, col, lab) in ((70, R, "之前"), (104, G, "之后"), (139, C, "著名"), (174, P_, "虚拟")) {
    draw.rect(P(162, y), P(180, y + 15), fill: col, stroke: 0.9pt + K)
    draw.content(P(192, y + 8), [#lab], anchor: "west")
  }
  draw.content(P(505, 478), [2 天], anchor: "center")

  // ============ 下面板：1 周 ============
  draw.line(P(133, 777), P(133, 1405), stroke: 1.1pt + K)
  draw.line(P(133, 1405), P(730, 1405), stroke: 1.1pt + K)
  for (x, t) in ((156, "中性"), (336, "低"), (520, "中等"), (701, "高")) {
    draw.line(P(x, 1405), P(x, 1412), stroke: 1pt + K)
    draw.content(P(x, 1438), [#t], anchor: "center")
  }
  for (y, t) in ((783, "40"), (938.5, "30"), (1094, "20"), (1250, "10"), (1405, "0")) {
    draw.line(P(126, y), P(133, y), stroke: 1pt + K)
    draw.content(P(120, y), [#t], anchor: "east")
  }
  draw.content(P(48, 1076), text(rotate(-90deg, reflow: true)[误报率（百分比）]), anchor: "center")
  series(d2-red, R)
  series(d2-green, G)
  series(d2-cyan, C)
  series(d2-purple, P_)
  for (y, col, lab) in ((816, R, "之前"), (850, G, "之后"), (886, C, "著名"), (920, P_, "虚拟")) {
    draw.rect(P(162, y), P(180, y + 15), fill: col, stroke: 0.9pt + K)
    draw.content(P(192, y + 8), [#lab], anchor: "west")
  }
  draw.content(P(505, 1228), [1 周], anchor: "center")
})
