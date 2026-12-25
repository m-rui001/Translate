// 图 16.1  不同实验动物物种中 tPA 效应的估计精确度（按分析所用数据比例分组）
#set page(width: 13cm, height: 7.59cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PXW = 951
#let PXH = 555
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 柱顶 y 坐标（原图实测），柱子底边 y=452，0.5 对应 y=36
#let base-y = 452.0
#let yv(v) = base-y - v * 832.0

#let cols = (rgb(60, 108, 182), rgb(198, 92, 28), rgb(70, 132, 30), rgb(96, 30, 158))
#let ytitle = text(size: fs(26), rotate(-90deg, reflow: true)[效应估计的精确度])

// 每个物种：柱 x 起点与对应数值（按 25/50/75/100% 顺序；缺省为 missing）
#let groups = (
  (name: "狒狒", xs: (159, 183, 207, 231), vals: (0.038, 0.032, 0.033, 0.031)),
  (name: "豚鼠", xs: (363,), vals: (0.056,)),
  (name: "猴", xs: (498,), vals: (0.049,)),
  (name: "小鼠", xs: (558, 582, 608, 630), vals: (0.058, 0.076, 0.098, 0.142)),
  (name: "兔", xs: (690, 714, 740, 764), vals: (0.141, 0.111, 0.145, 0.160)),
  (name: "大鼠", xs: (824, 848, 872, 896), vals: (0.225, 0.200, 0.322, 0.435)),
)
// 单柱物种对应的比例索引（Guinea pig、Monkey 仅为 100%）

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 坐标轴
  line(P(128, 36), P(128, base-y), stroke: (paint: rgb(110, 110, 110), thickness: 0.8pt))
  line(P(128, base-y), P(930, base-y), stroke: (paint: rgb(110, 110, 110), thickness: 0.8pt))
  // y 刻度
  for i in range(0, 11) {
    let v = i / 20
    let y = yv(v)
    line(P(128, y), P(920, y), stroke: (paint: rgb(225, 225, 225), thickness: 0.45pt))
    line(P(122, y), P(128, y), stroke: (paint: rgb(80, 80, 80), thickness: 0.7pt))
    let lab = if i == 0 { "0" } else { str(i / 20) }
    content(P(115, y), anchor: "east", text(size: fs(27))[#lab])
  }

  // 柱
  for (gi, g) in groups.enumerate() {
    for (k, x) in g.xs.enumerate() {
      let v = g.vals.at(k)
      let ci = if gi == 1 or gi == 2 { 3 } else { k }
      rect(P(x, yv(v)), P(x + 19, base-y), fill: cols.at(ci), stroke: none)
    }
  }

  // 图例
  content(P(180, 68), anchor: "west", text(size: fs(27), weight: "bold")[分析所用数据比例])
  let leg = (("25%", 0, 180, 110), ("50%", 1, 332, 110), ("75%", 2, 180, 176), ("100%", 3, 332, 176))
  for (s, ci, lx, ly) in leg {
    rect(P(lx, ly), P(lx + 25, ly + 25), fill: cols.at(ci), stroke: none)
    content(P(lx + 36, ly + 13), anchor: "west", text(size: fs(27))[#s])
  }

  // 横轴物种标签与标题
  for (gi, g) in groups.enumerate() {
    let cx = if gi == 0 { 205 } else if gi == 1 { 372 } else if gi == 2 { 507 } else if gi == 3 { 604 } else if gi == 4 { 737 } else { 870 }
    content(P(cx, 488), text(size: fs(27))[#g.name])
  }
  content(P(520, 535), text(size: fs(31))[物种])
  // 纵轴标题（水平旋转）
  content(P(40, 250), ytitle)
})
