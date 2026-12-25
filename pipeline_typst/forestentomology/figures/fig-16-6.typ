// 图 16.6 不同海拔样地寄生蜂与蝇类寄生比例（堆叠柱状图）
// 原图 1198×807 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1198
#let PH = 807
#let W = 13.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 条纹绘制
#let h-lines(x0, y0, x1, y1, gap: 9) = {
  let y = y0 + gap
  while y < y1 {
    draw.line(P(x0, y), P(x1, y), stroke: 0.9pt + rgb("#333333"))
    y += gap
  }
}
#let d-lines(x0, y0, x1, y1, gap: 13) = {
  let w = x1 - x0
  let h = y1 - y0
  let c = -w
  while c < h {
    let xa = x0
    let ya = y0 + c
    let xb = x1
    let yb = y0 + w + c
    if ya < y0 { xa = x0 - c; ya = y0 }
    if yb > y1 { xb = x0 + (y1 - y0 - c); yb = y1 }
    if xb > xa and yb > ya {
      draw.line(P(xa, ya), P(xb, yb), stroke: 0.9pt + rgb("#333333"))
    }
    c += gap
  }
}
#let dots(x0, y0, x1, y1, gap: 14) = {
  let yy = y0 + gap / 2
  let row = 0
  while yy < y1 {
    let xx = x0 + gap / 2 + if calc.rem(row, 2) == 0 { 0 } else { gap / 2 }
    while xx < x1 {
      draw.circle(P(xx, yy), radius: 1.6 * u, fill: rgb("#222222"), stroke: none)
      xx += gap
    }
    yy += gap * 0.8
    row += 1
  }
}

// 各海拔柱段（自底向上：高度比例数组，类型：line/black/dot/stripe/white）
#let bars = (
  ("1000", ((5.8, "line"), (0.6, "black"), (17.3, "dot"), (8.8, "stripe"))),
  ("1100", ((0.8, "line"), (2.7, "black"), (7.9, "dot"), (1.6, "stripe"))),
  ("1200", ((2.5, "line"), (5.8, "black"), (19.7, "dot"), (2.5, "stripe"))),
  ("1300", ((2.5, "line"), (6.5, "black"), (8.0, "dot"), (2.8, "stripe"))),
  ("1400", ((2.3, "line"), (10.7, "black"), (4.0, "dot"), (3.8, "stripe"))),
  ("1500", ((8.0, "line"), (8.0, "black"), (2.6, "dot"), (0.6, "stripe"))),
  ("> 1500", ((8.0, "line"), (5.5, "black"), (4.7, "dot"), (8.8, "stripe"))),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x0 = 130
  let x1 = 1178
  let y0 = 18
  let y1 = 700

  // y 轴 0–35（每 5）
  for v in range(0, 36, step: 5) {
    let y = y1 - (y1 - y0) * v / 35
    draw.line(P(x0 - 12, y), P(x0, y), stroke: 0.9pt)
    draw.content(P(x0 - 20, y), anchor: "east", text(size: 11pt)[#v])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt)

  // 7 根柱，等间距
  let centers = (205, 355, 505, 655, 810, 960, 1110)
  let bw = 112
  for (i, (label, segs)) in bars.enumerate() {
    let cx = centers.at(i)
    let bx0 = cx - bw / 2
    let bx1 = cx + bw / 2
    let y = y1
    for (h, kind) in segs {
      let yTop = y - (y1 - y0) * h / 35
      if kind == "black" {
        draw.rect(P(bx0, yTop), P(bx1, y), fill: rgb("#222222"), stroke: 1.1pt + rgb("#222222"))
      } else if kind == "line" {
        draw.rect(P(bx0, yTop), P(bx1, y), fill: white, stroke: 1.1pt + rgb("#222222"))
        h-lines(bx0 + 1, yTop + 1, bx1 - 1, y - 1, gap: 9)
      } else if kind == "dot" {
        draw.rect(P(bx0, yTop), P(bx1, y), fill: white, stroke: 1.1pt + rgb("#222222"))
        dots(bx0 + 3, yTop + 3, bx1 - 3, y - 3, gap: 14)
      } else if kind == "stripe" {
        draw.rect(P(bx0, yTop), P(bx1, y), fill: white, stroke: 1.1pt + rgb("#222222"))
        d-lines(bx0 + 1, yTop + 1, bx1 - 1, y - 1, gap: 13)
      }
      y = yTop
    }
    draw.content(P(cx, y1 + 22), anchor: "north", text(size: 11pt)[#label])
    // x 轴小刻度
    draw.line(P(cx - bw / 2 - 8, y1), P(cx - bw / 2 - 8, y1 + 9), stroke: 0.9pt)
    draw.line(P(cx + bw / 2 + 8, y1), P(cx + bw / 2 + 8, y1 + 9), stroke: 0.9pt)
  }

  // 图例（右上）
  let lx = 700
  let ly = 60
  // 斜线框
  draw.rect(P(lx, ly), P(lx + 26, ly + 26), fill: white, stroke: 1.2pt + rgb("#222222"))
  d-lines(lx + 1, ly + 1, lx + 25, ly + 25, gap: 8)
  draw.content(P(lx + 38, ly + 13), anchor: "west", text(size: 13pt, style: "italic")[Anagmus sp.])
  // 点纹框
  let ly2 = ly + 52
  draw.rect(P(lx, ly2), P(lx + 26, ly2 + 26), fill: white, stroke: 1.2pt + rgb("#222222"))
  dots(lx + 2, ly2 + 2, lx + 24, ly2 + 24, gap: 9)
  draw.content(P(lx + 38, ly2 + 13), anchor: "west", text(size: 13pt, style: "italic")[Torymus sp.])
  // 黑框
  let ly3 = ly + 104
  draw.rect(P(lx, ly3), P(lx + 20, ly3 + 28), fill: rgb("#222222"), stroke: none)
  draw.content(P(lx + 60, ly3 + 10), anchor: "west", text(size: 8pt)[A. strobilanae])
  draw.content(P(lx + 60, ly3 + 62), anchor: "west", text(size: 8pt)[P. contorticornis])

  // 轴标题
  draw.content(P(34, (y0 + y1) / 2), anchor: "center",
    text(size: 13pt)[#rotate(-90deg, reflow: true)[（%）]])
  draw.content(P((x0 + x1) / 2, y1 + 64), anchor: "north",
    text(size: 13pt)[海拔（m）])
})
