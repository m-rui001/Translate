// 图 16.1 不同植物组织的营养成分组成（% 干重，堆叠柱状图）
// 原图 1198×847 px；灰阶 + 条纹/斜线纹样区分组分
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1198
#let PH = 847
#let W = 13cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 纹样例程：在矩形内绘制水平条纹 / 竖直条纹 / 斜线
#let h-stripes(x0, y0, x1, y1, gap: 8) = {
  let y = y0 + gap
  while y < y1 {
    draw.line(P(x0, y), P(x1, y), stroke: 0.7pt + rgb("#333333"))
    y += gap
  }
}
#let v-stripes(x0, y0, x1, y1, gap: 8) = {
  let x = x0 + gap
  while x < x1 {
    draw.line(P(x, y0), P(x, y1), stroke: 0.7pt + rgb("#333333"))
    x += gap
  }
}
#let d-stripes(x0, y0, x1, y1, gap: 10) = {
  // 45° 斜线（自左上向右下），逐条裁剪到矩形内
  let w = x1 - x0
  let h = y1 - y0
  let c = -w
  while c < h {
    // 直线 y = y0 + (x - x0) + c
    let xa = x0
    let ya = y0 + c
    let xb = x1
    let yb = y0 + w + c
    if ya < y0 { xa = x0 - c; ya = y0 }
    if yb > y1 { xb = x0 + (y1 - y0 - c); yb = y1 }
    if xb > xa and yb > ya {
      draw.line(P(xa, ya), P(xb, yb), stroke: 0.7pt + rgb("#333333"))
    }
    c += gap
  }
}

// 每种植物的堆叠段：自底向上 [高度, 纹样类型, 名称]
// 类型：diag=斜线（纤维+灰分）、white=白色、vert=竖条纹（蛋白质）、dark=深灰（水分）、horiz=横条纹
#let data = (
  ("种子", ((62, "diag"), (2, "white"), (11, "vert"), (10, "dark"), (15, "horiz"))),
  ("果实\n果肉", ((20, "diag"), (5, "white"), (2.5, "vert"), (70, "dark"), (2.5, "horiz"))),
  ("成熟\n叶片", ((2.5, "diag"), (1.5, "white"), (5, "vert"), (60, "dark"), (31, "horiz"))),
  ("幼嫩\n叶片", ((4, "diag"), (0.5, "white"), (5.5, "vert"), (73, "dark"), (17, "horiz"))),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  let x0 = 128
  let x1 = 1140
  let y0 = 64
  let y1 = 652
  for v in range(0, 101, step: 10) {
    let y = y1 - (y1 - y0) * v / 100
    draw.line(P(x0 - 16, y), P(x0, y), stroke: 0.9pt)
    draw.content(P(x0 - 24, y), anchor: "east", text(size: 9pt)[#v])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.2pt)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.2pt)

  // 四根柱
  let centers = (250, 520, 770, 1035)
  let bw = 110
  for (i, (label, segs)) in data.enumerate() {
    let cx = centers.at(i)
    let bx0 = cx - bw / 2
    let bx1 = cx + bw / 2
    let y = y1
    for (h, kind) in segs {
      let yTop = y - (y1 - y0) * h / 100
      let fill = if kind == "white" { white } else if kind == "dark" { rgb("#2B2B2B") } else { white }
      draw.rect(P(bx0, yTop), P(bx1, y), fill: fill, stroke: 1pt + rgb("#222222"))
      if kind == "horiz" { h-stripes(bx0 + 1, yTop + 1, bx1 - 1, y - 1, gap: 7) }
      if kind == "vert" { v-stripes(bx0 + 1, yTop + 1, bx1 - 1, y - 1, gap: 7) }
      if kind == "diag" { d-stripes(bx0 + 1, yTop + 1, bx1 - 1, y - 1, gap: 11) }
      y = yTop
    }
    // 类别标签
    let lines = label.split("\n")
    for (li, ln) in lines.enumerate() {
      draw.content(P(cx, y1 + 24 + li * 34), anchor: "north", text(size: 11pt)[#ln])
    }
  }
  // x 轴刻度分隔
  for x in (385, 645, 905) {
    draw.line(P(x, y1), P(x, y1 + 16), stroke: 1pt)
  }

  // 顶部图例
  // 碳水化合物（文字带浅灰底？原图为无底框文字；脂肪、蛋白质、水分带图例符号）
  draw.content(P(250, 34), anchor: "center", text(size: 11pt)[碳水化合物])
  draw.content(P(450, 34), anchor: "center", text(size: 11pt)[脂肪])
  // 蛋白质：竖条纹小方块
  draw.rect(P(560, 14), P(586, 42), fill: white, stroke: 1pt + rgb("#222222"))
  v-stripes(561, 15, 585, 41, gap: 5)
  draw.content(P(600, 34), anchor: "west", text(size: 11pt)[蛋白质])
  // 水分：黑色小方块
  draw.rect(P(700, 14), P(726, 42), fill: rgb("#2B2B2B"), stroke: 1pt + rgb("#222222"))
  draw.content(P(740, 34), anchor: "west", text(size: 11pt)[水分])
  draw.content(P(950, 34), anchor: "center", text(size: 11pt)[纤维+灰分])

  // y 轴标题
  draw.content(P(40, (y0 + y1) / 2), anchor: "center",
    text(size: 12pt)[#rotate(-90deg, reflow: true)[组成成分（%）]])
  // x 轴标题
  draw.content(P((x0 + x1) / 2, 770), anchor: "north", text(size: 12pt)[植物组织])
})
