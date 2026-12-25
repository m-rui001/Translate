// 高通量测序读段比对与下游汇总示意（每碱基覆盖度、按区域计数、读段突变计数）。原图 720×498。
#set page(width: 13cm, height: 9.25cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 13.0 / 720
#let P(x, y) = (x * u, -y * u)
#let rot = rotate

#let teal = rgb("#2b8fa8")
#let readcol = rgb("#8ec4dc")

// 单个读段（小矩形）
#let read(x, y, w: 14) = {
  draw.rect(P(x, y), P(x + w, y + 7), fill: readcol, stroke: 0.5pt + rgb("#2f6c88"))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(720, 498), fill: white, stroke: none)
  // 顶部说明文字
  draw.content(P(12, 16), text(size: 7.2pt)[基因组或转录组的部分区域可被富集], anchor: "west")
  draw.content(P(12, 35), text(size: 7.2pt)[用于特定目的后再测序。], anchor: "west")
  draw.content(P(12, 54), text(size: 7.2pt)[例：蛋白编码基因、蛋白结合等。], anchor: "west")
  // 实验设置框
  draw.rect(P(12, 68), P(116, 140), stroke: 1.2pt + black)
  draw.content(P(64, 92), text(size: 7.5pt)[实验], anchor: "center")
  draw.content(P(64, 112), text(size: 7.5pt)[建库], anchor: "center")
  // 橙色箭头 produces
  draw.line(P(154, 86), P(182, 86), stroke: 12pt + rgb("#ff7f0e"))
  draw.line(P(154, 86), P(182, 86), stroke: 12pt + rgb("#ff7f0e"))
  draw.content(P(160, 108), text(size: 9pt)[产生], anchor: "center")
  // DNA 双螺旋
  for i in range(28) {
    let x = 14 + i * 3.6
    let y1 = 160 + 10 * calc.sin(i * 0.55)
    let y2 = 160 - 10 * calc.sin(i * 0.55)
    draw.line(P(x, y1), P(x, y2), stroke: 1.4pt + teal)
  }
  draw.line(..range(28).map(i => P(14 + i * 3.6, 168 + 9 * calc.sin(i * 0.55))), stroke: 2.2pt + teal)
  draw.line(..range(28).map(i => P(14 + i * 3.6, 168 - 9 * calc.sin(i * 0.55))), stroke: 2.2pt + teal)
  // 测序读段圆
  draw.circle(P(234, 122), radius: 46 * u, stroke: 1.2pt + black)
  for (k, x, y) in ((0, 206, 100), (1, 232, 96), (2, 254, 100), (3, 214, 118), (4, 238, 116), (5, 258, 120),
    (6, 204, 136), (7, 226, 132), (8, 246, 136), (9, 218, 150), (10, 240, 152), (11, 258, 148)) {
    let w = 16 + calc.rem(k, 3) * 4
    draw.rect(P(x, y), P(x + w, y + 7), fill: readcol, stroke: 0.5pt + rgb("#2f6c88"))
  }
  draw.content(P(234, 182), text(size: 8pt)[测序读段], anchor: "center")
  // Read alignment 聚合
  draw.line(P(280, 148), P(392, 148), stroke: 0.8pt + black)
  draw.content(P(336, 170), text(size: 10pt)[读段比对], anchor: "center")
  // 中央堆叠读段（呈两个峰状）
  for i in range(40) {
    let x = 230 + calc.rem(i * 37, 240)
    let peak = 0.55 * calc.exp(-calc.pow((x - 270) / 28, 2)) + 0.5 * calc.exp(-calc.pow((x - 390) / 26, 2))
    let h = 22 + 80 * peak + 7 * (calc.rem(i * 7, 4))
    let y = 300 - h
    let w = 18
    read(x, y, w: w)
  }
  // 基因模型（红色方框）与灰色折线
  draw.line(P(228, 316), P(440, 316), stroke: 1.0pt + rgb("#888888"))
  draw.line(P(300, 316), P(320, 302), P(340, 302), P(360, 316), stroke: 1.6pt + rgb("#e02020"))
  draw.rect(P(258, 306), P(296, 322), fill: rgb("#e01010"), stroke: none)
  draw.rect(P(368, 306), P(406, 322), fill: rgb("#e01010"), stroke: none)
  // 下方三分支
  draw.line(P(224, 330), P(120, 382), stroke: 0.8pt + black)
  draw.line(P(322, 330), P(322, 378), stroke: 0.8pt + black)
  draw.line(P(410, 330), P(560, 382), stroke: 0.8pt + black)
  // 左：每碱基覆盖度
  draw.content(P(110, 394), text(size: 7pt)[按碱基汇总读段], anchor: "center")
  draw.line(P(28, 430), P(28, 484), stroke: 0.8pt + black)
  draw.line(P(28, 484), P(250, 484), stroke: 0.8pt + black)
  draw.content(P(8, 457), text(size: 6.6pt, rot(-90deg, reflow: true)[归一化读段]), anchor: "center")
  draw.content(P(22, 457), text(size: 6.6pt, rot(-90deg, reflow: true)[按碱基计数]), anchor: "center")
  let pts = range(48).map(i => {
    let x = 34 + i * 4.5
    let y = 482 - (14 + 42 * calc.exp(-calc.pow((x - 96) / 16, 2)) + 58 * calc.exp(-calc.pow((x - 188) / 14, 2)) + 6 * calc.sin(i * 1.7))
    P(x, y)
  })
  draw.line(..pts, stroke: 1.0pt + teal)
  // 填充覆盖度曲线下面积
  let area = pts + (P(34, 482), P(245.5, 482))
  draw.line(..area, close: true, fill: rgb("#2b8fa8").transparentize(55%), stroke: none)
  draw.content(P(205, 498), text(size: 7pt)[基因组], anchor: "center")
  draw.line(P(100, 498), P(120, 498), stroke: 0.8pt + rgb("#888888"))
  draw.rect(P(60, 494), P(96, 502), fill: rgb("#e01010"), stroke: none)
  draw.rect(P(130, 494), P(166, 502), fill: rgb("#e01010"), stroke: none)
  // 中：按区域/转录本计数
  draw.content(P(350, 394), text(size: 7pt)[按区域/转录本汇总读段], anchor: "center")
  for (k, y, lab) in ((0, 416, "4 条读段"), (1, 442, "6 条读段"), (2, 468, "7 条读段")) {
    for j in range(3) {
      read(244 + j * 22, y, w: 18)
    }
    // 彩色堆叠条（表示不同样本/区域）
    draw.rect(P(240, y + 8 + k * 2), P(320, y + 12 + k * 2), fill: rgb(if k == 0 { "#4477cc" } else if k == 1 { "#9a6ad0" } else { "#d06060" }), stroke: none)
    draw.content(P(328, y + 6), text(size: 9pt)[#lab], anchor: "west")
  }
  // 右：读段上的突变计数
  draw.content(P(590, 394), text(size: 7pt)[统计读段上的突变], anchor: "center")
  draw.line(P(500, 486), P(650, 486), stroke: 0.8pt + rgb("#888888"))
  for g in range(2) {
    let bx = 512 + g * 70
    for k in range(4) {
      read(bx + k * 8, 418 + calc.rem(k, 2) * 18, w: 16)
    }
  }
  draw.content(P(530, 408), text(size: 8pt)[4 C>T], anchor: "center")
  draw.content(P(600, 408), text(size: 8pt)[3 C>T], anchor: "center")
  draw.content(P(620, 462), text(size: 8pt)[3 A>G], anchor: "center")
  draw.line(P(590, 474), P(650, 474), stroke: 0.8pt + rgb("#888888"))
})
