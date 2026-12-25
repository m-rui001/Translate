// 图 3.3 不同资源类型的氮含量（干重，%）
// 原图 1377×962 px，横向条形图
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1377
#let PH = 962
#let W = 13.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 条形数据：标签、数值、颜色（自上而下）
#let bars = (
  ("脊椎动物尸体", 10.2, rgb("#8AC926")),
  ("昆虫尸体",     9.6, rgb("#8AC926")),
  ("昆虫粪便",     3.2, rgb("#C28E0E")),
  ("脊椎动物粪便", 2.2, rgb("#C28E0E")),
  ("落叶阔叶凋落物", 0.6, rgb("#E8A020")),
  ("针叶凋落物",   0.6, rgb("#E8A020")),
  ("枯木",         0.2, rgb("#6B3A10")),
)

#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 绘图区边框（原图坐标）
  let x0 = 282
  let x1 = 1348
  let y0 = 12
  let y1 = 828
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1pt + rgb("#333333"))

  // 纵向网格线（每 2 个单位）
  for v in range(2, 13, step: 2) {
    let x = x0 + (x1 - x0) * v / 12
    draw.line(P(x, y0), P(x, y1), stroke: 0.5pt + rgb("#DDDDDD"))
  }

  // 7 根横条：等间距排列
  let n = bars.len()
  let pitch = (y1 - y0) / n
  let barH = 52
  for (i, b) in bars.enumerate() {
    let (label, val, col) = b
    let cy = y0 + pitch * (i + 0.5)
    let xr = x0 + (x1 - x0) * val / 12
    draw.rect(P(x0, cy - barH / 2), P(xr, cy + barH / 2),
      fill: col, stroke: 1.2pt + rgb("#333333"))
    // 左侧类别标签（右对齐）
    draw.content(P(x0 - 16, cy), anchor: "east",
      text(size: 10pt, align(right)[#label])
    )
  }

  // x 轴刻度与数字
  for v in range(0, 13, step: 2) {
    let x = x0 + (x1 - x0) * v / 12
    draw.line(P(x, y1), P(x, y1 + 10), stroke: 0.8pt)
    draw.content(P(x, y1 + 22), anchor: "north",
      text(size: 10pt)[#v])
  }
  // x 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 62), anchor: "north",
    text(size: 11pt)[氮含量（干重，%）])
})
