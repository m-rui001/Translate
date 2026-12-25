// =====================================================================
// 图 10.15 —— snRNP 结合 pre-mRNA 的剪接位点（CeTZ 手工重绘）
// 原图：fig_10.15.png（1133×689 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1133
#let H = 689
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let purple = rgb("#8A2BE2")
#let dpurple = rgb("#6A1AA8")
#let green = rgb("#12961E")
#let red = rgb("#E01010")
// 紫色 snRNP 团块（近似多边形）
#let snrnp(pts, c) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: c, stroke: stroke(paint: rgb("#5A1490"), thickness: 1.2pt))
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(566, 45), text(size: 11.07pt, weight: "bold", fill: ink)[#text(fill: purple)[snRNPs] (#text(fill: purple, style: "italic")[小核核糖核酸]ar #text(style: "italic")[蛋白质]) bind to pre-mRNA:], anchor: "center")
  // 五个紫色 snRNP 块
  snrnp(((296, 235), (345, 210), (390, 220), (385, 285), (350, 300), (305, 280)), rgb("#9A3AE0"))
  snrnp(((440, 180), (505, 190), (500, 235), (455, 240), (435, 220), (445, 190)), rgb("#7A22C8"))
  snrnp(((665, 255), (700, 235), (705, 275), (680, 290), (650, 280)), rgb("#8A2BE2"))
  snrnp(((392, 385), (455, 370), (470, 420), (435, 465), (395, 445), (380, 410)), rgb("#7A22C8"))
  snrnp(((595, 355), (650, 350), (660, 385), (625, 405), (590, 385)), rgb("#8A2BE2"))
  // 团块内小波形（内部结构示意）
  for (pts) in (
    ((315, 250), (330, 238), (345, 255), (360, 242), (375, 258)),
    ((455, 205), (470, 195), (485, 210), (492, 200)),
    ((665, 268), (678, 260), (692, 272)),
    ((405, 405), (420, 395), (438, 410), (452, 400)),
    ((605, 372), (620, 365), (635, 378)),
  ) {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt)
  }
  // 向下的长黑箭头
  draw.line(P(540, 150), P(540, 540), stroke: 3pt)
  draw.line(P(520, 522), P(540, 548), P(560, 522), stroke: 3pt)
  // 底部 pre-mRNA 线
  draw.line(P(225, 580), P(955, 580), stroke: 3pt)
  draw.line(P(435, 580), P(635, 580), stroke: stroke(paint: green, thickness: 8pt))
  draw.line(P(500, 580), P(535, 580), stroke: stroke(paint: red, thickness: 8pt))
  draw.content(P(225, 550), text(size: 9.77pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(955, 550), text(size: 9.77pt, weight: "bold", fill: ink)[3’], anchor: "center")
  // GU / AG 位点
  draw.line(P(295, 580), P(295, 565), stroke: stroke(paint: green, thickness: 8pt))
  draw.line(P(800, 580), P(800, 565), stroke: stroke(paint: green, thickness: 8pt))
  draw.content(P(295, 552), text(size: 7.16pt, weight: "bold", fill: ink)[GU], anchor: "center")
  draw.content(P(800, 552), text(size: 7.16pt, weight: "bold", fill: ink)[AG], anchor: "center")
  draw.content(P(270, 622), text(size: 7.81pt, weight: "bold", fill: ink)[5’ GU 剪接], anchor: "center")
  draw.content(P(270, 656), text(size: 7.81pt, weight: "bold", fill: ink)[位点], anchor: "center")
  draw.content(P(800, 622), text(size: 7.81pt, weight: "bold", fill: ink)[3’ AG剪接], anchor: "center")
  draw.content(P(800, 656), text(size: 7.81pt, weight: "bold", fill: ink)[位点], anchor: "center")
  // 分支位点
  draw.line(P(517, 616), P(517, 590), stroke: 2.4pt)
  draw.line(P(510, 602), P(517, 590), P(524, 602), stroke: 2.4pt)
  draw.content(P(517, 656), text(size: 7.81pt, weight: "bold", fill: red)[分支位点], anchor: "center")
})
