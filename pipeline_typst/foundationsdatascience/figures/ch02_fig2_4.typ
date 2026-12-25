// 图 2.4：单位半径球、内接超立方体顶点与体积集中在赤道附近（三幅示意）
#set page(width: 16cm, height: 4.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1819.0
#let PH = 539.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

// 带箭头的线段
#let arrow(a, b) = draw.line(P(..a), P(..b), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 第一幅：圆与内接正方形 ----------
  draw.circle(P(220, 275), radius: 195 * u, stroke: 1.3pt)
  draw.rect(P(110, 165), P(330, 385), stroke: 1.2pt, fill: none)
  arrow((220, 275), (220, 80))
  arrow((220, 275), (110, 275))
  arrow((220, 275), (330, 165))
  draw.content(P(220, 38), anchor: "center", text(size: 16pt)[$1$])
  draw.content(P(65, 278), anchor: "center", text(size: 16pt)[$1/2$])
  draw.content(P(360, 105), anchor: "center", text(size: 16pt)[$frac(sqrt(2), 2)$])

  // ---------- 第二幅：圆与超立方体投影（四角星） ----------
  draw.circle(P(805, 275), radius: 195 * u, stroke: 1.3pt)
  let star2 = ((667, 133), (805, 180), (943, 133), (878, 275), (943, 408), (805, 360), (667, 408), (733, 275))
  draw.line(..star2.map(p => P(..p)), close: true, stroke: 1.2pt)
  arrow((805, 275), (805, 80))
  arrow((805, 275), (695, 275))
  arrow((805, 275), (943, 133))
  draw.content(P(805, 38), anchor: "center", text(size: 16pt)[$1$])
  draw.content(P(645, 278), anchor: "center", text(size: 16pt)[$1/2$])
  draw.content(P(985, 105), anchor: "center", text(size: 16pt)[$1$])

  // ---------- 第三幅：单位半径球与超立方体顶点（四角星） ----------
  draw.circle(P(1215, 275), radius: 105 * u, stroke: 1.3pt)
  let star3 = ((1005, 70), (1215, 205), (1375, 65), (1288, 275), (1375, 480), (1215, 348), (1005, 480), (1142, 275))
  draw.line(..star3.map(p => P(..p)), close: true, stroke: 1.2pt)
  arrow((1215, 275), (1215, 170))
  arrow((1215, 275), (1110, 275))
  arrow((1215, 275), (1375, 65))
  draw.content(P(1215, 128), anchor: "center", text(size: 16pt)[$1$])
  draw.content(P(1070, 282), anchor: "center", text(size: 16pt)[$1/2$])
  draw.content(P(1410, 55), anchor: "center", text(size: 16pt)[$frac(sqrt(d), 2)$])

  // 右侧标注与箭头
  draw.content(P(1370, 285), anchor: "west", text(size: 13pt)[单位半径球体])
  draw.line(P(1345, 285), P(1305, 285), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(1390, 385), anchor: "west", text(size: 13pt)[几乎全部体积])
  draw.line(P(1380, 385), P(1315, 385), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(1390, 455), anchor: "west", text(size: 13pt)[超立方体顶点])
  draw.line(P(1380, 455), P(1345, 450), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))
})
