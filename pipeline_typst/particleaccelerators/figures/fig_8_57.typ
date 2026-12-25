// 图 8.57  双纵轴多曲线图：四条左轴曲线（实线、虚线、点线）与蓝色右轴曲线
// 原图 1063×764 px，顶部双行图例
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 10.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt)
#let W = 1063
#let H = 764
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let red = rgb("#c02020")
#let blue = rgb("#1a3fc0")
#let pur = rgb("#8a20b0")
#let grn = rgb("#1a9850")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 95
  let x1 = 890
  let y0 = 70
  let y1 = 660
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(s) = x0 + s / 40 * (x1 - x0)
  let ym(v) = y1 - v / 1.05 * (y1 - y0)
  for i in (0, 5, 10, 15, 20, 25, 30, 35, 40) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(i), y1 + 22), anchor: "center", text(size: 9pt)[#i])
  }
  for i in range(0, 11) {
    let v = i * 0.1
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 9pt)[#calc.round(v, digits: 1)])
  }
  // 四条左轴曲线（振荡）
  let curves = (
    (blk, 0.62, 0.22, 1.4, "scR"),
    (red, 0.56, 0.20, 1.5, "B"),
    (pur, 0.70, 0.18, 1.6, "dF"),
    (grn, 0.50, 0.22, 1.45, "Y"),
  )
  for (col, base, amp, freq, name) in curves {
    let pts = range(0, 400).map(i => {
      let s = i / 399 * 40
      let v = base + amp * calc.sin(s * freq * 2 * calc.pi / 20 + 0.4) + 0.05 * calc.sin(s * 0.8)
      P(xm(s), ym(calc.max(0.02, calc.min(1.03, v))))
    })
    draw.line(..pts, stroke: (paint: col, thickness: 0.85pt))
  }
  // 蓝色右轴曲线
  let bl = range(0, 400).map(i => {
    let s = i / 399 * 40
    let v = 0.35 + 0.28 * calc.sin(s * 1.9 + 1.2) + 0.08 * calc.sin(s * 0.4)
    P(xm(s), ym(calc.max(0.02, v)))
  })
  draw.line(..bl, stroke: (paint: blue, thickness: 0.9pt, dash: "dashed"))
  // 右轴刻度
  for i in range(0, 11) {
    let v = i * 0.1
    draw.line(P(x1, ym(v)), P(x1 + 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x1 + 12, ym(v)), anchor: "west", text(size: 9pt)[#calc.round(v - 0.1, digits: 1)])
  }
  // 图例（顶部两行）
  draw.line(P(x0 + 40, y0 - 30), P(x0 + 90, y0 - 30), stroke: (paint: blk, thickness: 1pt))
  draw.content(P(x0 + 96, y0 - 30), anchor: "west", text(size: 8pt)[`zpop1.plt` : (M,1) $s_z$])
  draw.line(P(x0 + 220, y0 - 30), P(x0 + 270, y0 - 30), stroke: (paint: red, thickness: 1pt))
  draw.content(P(x0 + 276, y0 - 30), anchor: "west", text(size: 8pt)[`zpop1.plt` : (M,2) $B$])
  draw.line(P(x0 + 400, y0 - 30), P(x0 + 450, y0 - 30), stroke: (paint: pur, thickness: 1pt))
  draw.content(P(x0 + 456, y0 - 30), anchor: "west", text(size: 8pt)[`zpop1.plt` : (M,3) $d F$])
  draw.line(P(x0 + 580, y0 - 30), P(x0 + 630, y0 - 30), stroke: (paint: grn, thickness: 1pt))
  draw.content(P(x0 + 636, y0 - 30), anchor: "west", text(size: 8pt)[`zpop1.plt` : (M,4) $Y$])
  draw.line(P(x0 + 150, y0 - 12), P(x0 + 200, y0 - 12), stroke: (paint: blue, thickness: 1pt, dash: "dashed"))
  draw.content(P(x0 + 206, y0 - 12), anchor: "west", text(size: 8pt)[`zpop1.plt` : (M,5) $nu_y$])
  draw.content(P(492, 700), anchor: "center", text(size: 11pt)[$s$ (m)])
  draw.content(P(30, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[$s_z$]))
  draw.content(P(950, 340), anchor: "center", rotate(90deg, reflow: true, text(size: 11pt)[$nu_y$]))
  draw.content(P(500, 24), anchor: "center", text(size: 9pt)[Zgoubi: Spop  13-10-2023])
})
