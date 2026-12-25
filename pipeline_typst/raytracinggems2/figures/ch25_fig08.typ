// ============================================================
// 图 25-8：四组方法的平均开销柱状图（Motion Vector / Temporal
// Filtering / Spatial Filtering / Total），纵轴 Average cost (ms)。
// 849×544 像素；数值取自原图柱顶标注。
// ============================================================
#set page(width: 849pt, height: 544pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let c1 = rgb(40, 120, 190)
#let c2 = rgb(215, 65, 65)
#let c3 = rgb(250, 205, 60)
#let c4 = rgb(130, 70, 170)

#let x0 = 92
#let y0 = 452
#let y1 = 34
#let x1 = 812
#let ymax = 4.5
#let yof(v) = y0 - (y0 - y1) * v / ymax

#let val(x, y, v) = draw.content(P(x, y - 10), anchor: "center", text(size: 9pt)[#v])

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 544), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.5pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.5pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  // y 轴刻度 0..4.5
  for k in range(10) {
    let v = k * 0.5
    draw.line(P(x0 - 5, yof(v)), P(x0, yof(v)), stroke: 1pt + black)
    draw.content(P(x0 - 8, yof(v)), anchor: "east", text(size: 11pt)[#calc.round(v, digits: 1)])
  }
  // y 轴标题
  draw.content(P(34, (y0 + y1) / 2), anchor: "center",
    text(size: 12.5pt, rotate(-90deg, reflow: true)[Average cost (ms)]))

  // 图例
  let lx = 150; let ly = 42
  for (k, lab) in ((0, "Motion Vector"), (1, "Temporal Filtering"), (2, "Spatial Filtering"), (3, "Total")) {
    let yy = ly + k * 18
    let col = (c1, c2, c3, c4).at(k)
    draw.rect(P(lx, yy), P(lx + 16, yy + 9), fill: col, stroke: none)
    draw.content(P(lx + 22, yy + 5), anchor: "west", text(size: 10.5pt)[#lab])
  }

  // 四组数据（标签，4 个值）
  let groups = (
    ("SWBF", (0.87, 0.25, 2.02, 3.15), 112),
    ("Ours Direct\n[Shadow]", (0.08, 0.31, 1.28, 1.98), 274),
    ("Ours Glossy\n[Glossy Reflections]", (0.30, 0.15, 1.21, 1.85), 436),
    ("Ours Indirect\n[Occlusions]", (0.85, 0.22, 3.13, 4.20), 628),
  )
  let cols = (c1, c2, c3, c4)
  for (gname, vals, cx) in groups {
    let bw = 19
    for k in range(4) {
      let v = vals.at(k)
      let bx = cx - 40 + k * 22
      draw.rect(P(bx, yof(v)), P(bx + bw, y0), fill: cols.at(k), stroke: none)
      // 柱顶数值
      let txt = if v < 1 { str(v) } else { str(v) }
      draw.content(P(bx + bw / 2, yof(v) - 10), anchor: "center", text(size: 8.5pt)[#txt])
    }
    // 类别标签（两行）
    let parts = gname.split("\n")
    if parts.len() == 2 {
      draw.content(P(cx, y0 + 22), anchor: "center", text(size: 11pt)[#parts.at(0)])
      draw.content(P(cx, y0 + 38), anchor: "center", text(size: 11pt)[#parts.at(1)])
    } else {
      draw.content(P(cx, y0 + 26), anchor: "center", text(size: 11pt)[#parts.at(0)])
    }
  }

  draw.line(P(14, 520), P(836, 520), stroke: 4pt + rgb(0, 71, 49))
})
