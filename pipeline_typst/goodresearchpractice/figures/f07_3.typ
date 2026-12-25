// 图 7.3  阳性对照与阴性对照无显著差异时结果的解释（三个实验行 + 表格说明）
#set page(width: 15cm, height: 8.33cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1376
#let PXH = 764
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let c-band-g = rgb(241, 248, 237)   // 阳性对照历史范围（浅绿）
#let c-band-b = rgb(236, 241, 248)   // 阴性对照历史范围（浅蓝）
#let c-blue = rgb(145, 170, 217)
#let c-green = rgb(169, 210, 144)
#let c-orange = rgb(243, 177, 132)
#let c-yellow = rgb(252, 215, 103)

// 每行四根柱的像素范围（x0, x1, ytop）与基线
#let rows = (
  (base: 261, gband: (71, 115), bband: (196, 239),
   bars: ((46, 97, 217, c-blue), (109, 158, 101, c-green), (171, 220, 204, c-orange), (239, 288, 102, c-yellow)),
   star: ((133, 90), (262, 88)),
   outcome: ("阳性对照与阴性", "（如溶媒）对照", "有显著差异"),
   interp: ("实验有效，受试物", "效应可判为阴性", "（T1）或阳性（T2）"),
   questions: ()),
  (base: 479, gband: (289, 333), bband: (414, 457),
   bars: ((46, 97, 355, c-blue), (109, 158, 320, c-green), (171, 220, 422, c-orange), (239, 288, 320, c-yellow)),
   star: ((195, 405),),
   outcome: ("阳性对照与阴性", "（如溶媒）对照", "无显著差异"),
   interp: ("实验无效，受试物", "效应无法可靠判定"),
   questions: ("与历史研究相比，", "方案（品系、溶媒等）", "是否存在可解释", "该差异的不同？")),
  (base: 697, gband: (508, 551), bband: (632, 676),
   bars: ((46, 97, 654, c-blue), (109, 158, 620, c-green), (171, 220, 640, c-orange), (239, 288, 538, c-yellow)),
   star: ((260, 518),),
   outcome: ("阳性对照与阴性", "（如溶媒）对照", "无显著差异"),
   interp: ("实验无效，受试物", "效应无法可靠判定"),
   questions: ("阳性对照的配制方式", "是否有差异？", "是否来自同一供应商/批号？", "储存是否正确？", "是否超过复检期限？")),
)

#let lines-at(x, y0, lh, arr, size-px: 25) = {
  for (i, s) in arr.enumerate() {
    draw.content(P(x, y0 + i * lh), anchor: "north-west", text(size: fs(size-px))[#s])
  }
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 表头
  content(P(8, 24), anchor: "north-west", text(size: fs(25), weight: "bold")[实验])
  content(P(348, 24), anchor: "north-west", text(size: fs(25), weight: "bold")[结果])
  content(P(672, 24), anchor: "north-west", text(size: fs(25), weight: "bold")[解释])
  content(P(952, 24), anchor: "north-west", text(size: fs(25), weight: "bold")[应提出的问题])

  // 三条黑色水平分隔线
  for y in (61, 280, 501) {
    line(P(0, y), P(1370, y), stroke: (paint: rgb(30, 30, 30), thickness: 1.3pt))
  }

  // 三行内容
  for (ri, r) in rows.enumerate() {
    let ybase = r.base
    // 历史范围色带（横跨左栏）
    rect(P(0, r.gband.at(0)), P(320, r.gband.at(1)), fill: c-band-g, stroke: none)
    rect(P(0, r.bband.at(0)), P(320, r.bband.at(1)), fill: c-band-b, stroke: none)
    // 柱
    for (x0, x1, ytop, col) in r.bars {
      rect(P(x0, ytop), P(x1, ybase), fill: col, stroke: none)
      rect(P(x0, ytop), P(x1, ybase), fill: none, stroke: (paint: rgb(70, 70, 70), thickness: 0.8pt))
    }
    // 星号
    for (sx, sy) in r.star {
      content(P(sx, sy), text(size: fs(38), weight: "bold", "*"))
    }
    // 行标签
    content(P(8, (82, 300, 518).at(ri)), anchor: "north-west", text(size: fs(25), weight: "bold")[实验 #(ri + 1)])
    // 文字列
    let yt = (72, 292, 510).at(ri)
    lines-at(348, yt, 33, r.outcome)
    lines-at(672, yt, 33, r.interp)
    lines-at(952, yt, 33, r.questions)
  }

  // 底部横轴标签（仅最后一行下方）
  for (x, s) in ((72, "溶媒"), (133, "阳性"), (195, "T1"), (262, "T2")) {
    content(P(x, 720), text(size: fs(24))[#s])
  }
})
