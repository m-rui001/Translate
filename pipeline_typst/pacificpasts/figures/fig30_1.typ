// 图 30.1　法属波利尼西亚（前 EFO）地图（原图 1004×830 px）
// 语义：法属波利尼西亚各群岛与主要岛屿名称；原图为极简海域示意图（无岛礁轮廓）。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10.04cm, height: 8.30cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 7.2pt, lang: "zh", region: "cn")

#let W = 1004
#let H = 830
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

#let sea = rgb(220, 236, 244)
#let ink = rgb(35, 35, 35)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: sea, stroke: none)

  // 群岛与岛屿名称
  draw.content(P(588, 260), text(size: 7.4pt, fill: ink)[马克萨斯群岛], anchor: "center")
  draw.content(P(430, 472), text(size: 7.4pt, fill: ink)[土阿莫土群岛], anchor: "center")
  draw.content(P(240, 514), text(size: 6.6pt, fill: ink)[莫雷阿], anchor: "center")
  draw.content(P(265, 546), text(size: 6.6pt, fill: ink)[向风群岛], anchor: "center")
  draw.content(P(312, 585), text(size: 9.6pt, fill: ink)[社会群岛], anchor: "center")
  draw.content(P(260, 763), text(size: 7.4pt, fill: ink)[南方群岛], anchor: "center")
  draw.content(P(695, 742), text(size: 7.4pt, fill: ink)[甘比尔群岛], anchor: "center")

  // 背风群岛一组小字（原图该处文字相互叠压，按原样重排）
  draw.content(P(122, 498), text(size: 6.0pt, fill: ink)[背风群岛], anchor: "center")
  draw.content(P(112, 510), text(size: 6.0pt, fill: ink)[莫雷阿], anchor: "center")
  draw.content(P(120, 520), text(size: 6.0pt, fill: ink)[莫皮蒂], anchor: "center")
  draw.content(P(128, 530), text(size: 6.0pt, fill: ink)[塔希提], anchor: "center")

  // 比例尺
  draw.line(P(795, 790), P(878, 790), stroke: (paint: ink, thickness: 2.0pt))
  draw.content(P(797, 772), text(size: 6.4pt, fill: ink)[0], anchor: "center")
  draw.content(P(838, 772), text(size: 6.4pt, fill: ink)[2000], anchor: "center")
  draw.content(P(878, 772), text(size: 6.4pt, fill: ink)[千米], anchor: "center")

  // 图框
  draw.rect(P(2, 2), P(1002, 828), fill: none, stroke: (paint: ink, thickness: 0.8pt))
})
