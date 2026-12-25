// =====================================================================
// 图 26.11 —— 新车与在用车的平均油耗/能耗对比（1990/2000/2010/2018）
// 原图：fig_26_26_11.png（757×264 px）
// 4 组类别 × 4 个年份（蓝=1990、橙=2000、灰=2010、黄=2018）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 757
#let H0 = 414
#let u = W / W0
#let P(x, y) = (x * u, -y * u * 1.567)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c90 = rgb("#4472C4")
#let c00 = rgb("#ED7D31")
#let c10 = rgb("#BFBFBF")
#let c18 = rgb("#FFC000")
#let cols = (c90, c00, c10, c18)

// 绘图区：x=42..748，y=14（10）..188（0）
#let xl = 42
#let xr = 748
#let ytop = 14
#let ybot = 188
#let yy(v) = ybot - v * (ybot - ytop) / 10

#let groups = (
  ("新汽油车
（测试值）", (7.4, 6.9, 5.5, 5.0)),
  ("汽油车
平均", (8.6, 8.0, 7.8, 7.1)),
  ("新柴油车
（测试值）", (6.4, 5.8, 4.9, 4.3)),
  ("柴油车
平均", (6.6, 6.7, 6.35, 5.95)),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度 0..10
  for k in range(6) {
    let v = k * 2
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(30, yy(v), str(v), size: 8.5pt, anchor: "east")
  }
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: rgb("#BFBFBF"), thickness: 0.7pt))

  // 4 组，每组 4 根柱
  let slot = (xr - xl) / 4
  let bw = 34
  for (gi, (label, vals)) in groups.enumerate() {
    let gx = xl + (gi + 0.5) * slot
    for (j, v) in vals.enumerate() {
      let cx = gx + (j - 1.5) * (bw + 2.5)
      draw.rect(P(cx - bw / 2, yy(v)), P(cx + bw / 2, ybot), fill: cols.at(j), stroke: none)
    }
    // 多行标签
    let lines = label.split("\n")
    for (li, line) in lines.enumerate() {
      txt(gx, 207 + li * 14, line, size: 8.5pt)
    }
  }

  // 底部图例
  let years = ("1990", "2000", "2010", "2018")
  for (j, yr) in years.enumerate() {
    let lx = 220 + j * 78
    draw.rect(P(lx, 248), P(lx + 12, 260), fill: cols.at(j), stroke: none)
    txt(lx + 18, 254, yr, size: 8.5pt, anchor: "west")
  }
})
