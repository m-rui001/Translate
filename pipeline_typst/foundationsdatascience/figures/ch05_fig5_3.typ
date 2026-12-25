// 图 5.3：覆盖（overlapping）样本的两种几何配置：(a) 矩形块；(b) 凸区域与边界/内部点
#set page(width: 13cm, height: 5.7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1126.0
#let PH = 494.0
#let u = 13cm / PW
#let P(x, y) = (x * u, -y * u)

#let dot(x, y) = draw.circle(P(x, y), radius: 12 * u, fill: black)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- (a) 四个相交矩形，各含一个中心样本点 ----------
  // 水平矩形
  draw.rect(P(60, 145), P(420, 255), stroke: 1.1pt, fill: none)
  // 竖直矩形（上）
  draw.rect(P(215, 50), P(320, 280), stroke: 1.1pt, fill: none)
  // 竖直矩形（下）
  draw.rect(P(215, 200), P(320, 430), stroke: 1.1pt, fill: none)
  // 外层大矩形
  draw.rect(P(45, 155), P(350, 420), stroke: 1.1pt, fill: none)
  // 右侧小矩形
  draw.rect(P(345, 185), P(455, 275), stroke: 1.1pt, fill: none)

  for p in ((265, 115), (130, 200), (265, 325), (400, 230)) {
    dot(..p)
  }
  draw.content(P(215, 465), anchor: "center", text(size: 16pt)[$(a)$])

  // ---------- (b) 凸区域与 A、B、C、D 四点 ----------
  draw.rect(P(730, 85), P(1060, 385), stroke: 1.1pt, fill: none)
  dot(960, 110)   // A 顶边
  dot(732, 255)   // B 左边
  dot(1045, 375)  // C 右下角
  dot(895, 235)   // D 内部
  draw.content(P(960, 55), anchor: "center", text(size: 17pt)[A])
  draw.content(P(690, 250), anchor: "center", text(size: 17pt)[B])
  draw.content(P(1090, 380), anchor: "center", text(size: 17pt)[C])
  draw.content(P(895, 180), anchor: "center", text(size: 17pt)[D])
  draw.content(P(895, 465), anchor: "center", text(size: 16pt)[$(b)$])
})
