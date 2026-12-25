// 图 10.11 信号检测论 2×2 分类表：信号呈现（有/无）× 动物反应（有/无）
// → 正确检测 (CD)、虚警 (FA)、漏报 (MD)、正确拒绝 (CR)
#set page(width: 10.5cm, height: 4.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 561
#let H = 246
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 14
  let y0 = 12
  let lw = 116
  let cw = 207
  let hh = 58   // 表头总高（两层：上层 28，下层 30）
  let rh = 68   // 两个数据行的高

  // 外框
  draw.rect(P(x0, y0), P(x0 + lw + 2 * cw, y0 + hh + 2 * rh), stroke: 1.6pt + ink)

  // 顶部两层列标题
  draw.line(P(x0 + lw, y0 + 28), P(x0 + lw + 2 * cw, y0 + 28), stroke: 1.0pt + ink)
  draw.line(P(x0 + lw + cw, y0 + 28), P(x0 + lw + cw, y0 + hh + 2 * rh), stroke: 1.0pt + ink)
  draw.content(P(x0 + lw + cw, y0 + 14), anchor: "center", text(size: 9.2pt, weight: "bold", fill: ink)[信号呈现])
  draw.content(P(x0 + lw + cw / 2, y0 + 43), anchor: "center", text(size: 8.8pt, fill: ink)[有信号])
  draw.content(P(x0 + lw + cw * 3 / 2, y0 + 43), anchor: "center", text(size: 8.8pt, fill: ink)[无信号])

  // 左侧角格与行标题
  draw.line(P(x0 + lw, y0), P(x0 + lw, y0 + hh + 2 * rh), stroke: 1.2pt + ink)
  draw.line(P(x0, y0 + hh), P(x0 + lw + 2 * cw, y0 + hh), stroke: 1.2pt + ink)
  draw.line(P(x0, y0 + hh + rh), P(x0 + lw + 2 * cw, y0 + hh + rh), stroke: 1.0pt + ink)
  draw.content(P(x0 + lw / 2, y0 + hh / 2), anchor: "center", text(size: 8.8pt, weight: "bold", fill: ink)[动物反应])
  draw.content(P(x0 + lw / 2, y0 + hh + rh / 2), anchor: "center", text(size: 8.8pt, fill: ink)[有反应])
  draw.content(P(x0 + lw / 2, y0 + hh + rh * 3 / 2), anchor: "center", text(size: 8.8pt, fill: ink)[无反应])

  // 四个格子内容：(列, 行, 第一行, 第二行)
  let cells = (
    (0, 0, "正确检测", "(CD)"),
    (1, 0, "虚警", "(FA)"),
    (0, 1, "漏报", "(MD)"),
    (1, 1, "正确拒绝", "(CR)"),
  )
  for (c, r, a, b) in cells {
    let cx = x0 + lw + (c + 0.5) * cw
    let cy = y0 + hh + (r + 0.5) * rh
    draw.content(P(cx, cy - 9), anchor: "center", text(size: 8.8pt, fill: ink)[#a])
    draw.content(P(cx, cy + 12), anchor: "center", text(size: 8.8pt, fill: ink)[#b])
  }
})
