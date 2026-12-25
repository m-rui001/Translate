// 图 9.13  SATURNE 2 同步加速器（4 周期 FODO 晶格）周围的光学函数 βx、βy、ηx、ηy
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 8.25cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#let W = 1063
#let H = 585
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 绘图区（像素坐标）
#let x0 = 105
#let x1 = 1000
#let y0 = 35
#let y1 = 492
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  // 横轴：s [m]，0–100（绘图区）与顶部 0–120 刻度
  for i in range(6) {
    let x = x0 + i * (x1 - x0) / 5.2
    if x <= x1 + 1 {
      draw.line(P(x, y1), P(x, y1 - 8), stroke: 0.7pt)
      draw.line(P(x, y0), P(x, y0 + 8), stroke: 0.7pt)
      draw.content(P(x, y1 + 20), anchor: "center", text(9pt)[#(i * 20)])
    }
  }
  for i in range(7) {
    let x = x0 + i * (x1 - x0) / 6.25
    if x <= x1 + 1 {
      draw.content(P(x + 4, y0 - 14), anchor: "center", text(9pt)[#(i * 20)])
    }
  }
  // 左纵轴：β [m] 0–16，刻度间隔 2
  for i in range(9) {
    let y = y1 - i * (y1 - y0) / 8
    draw.line(P(x0, y), P(x0 + 8, y), stroke: 0.7pt)
    draw.content(P(x0 - 8, y), anchor: "east", text(8pt)[#(i * 2)])
  }
  // 右纵轴：η 从 −6 到 8，刻度间隔 2
  for i in range(8) {
    let val = -6 + i * 2
    let y = y1 - (val + 6) / 14 * (y1 - y0)
    draw.line(P(x1, y), P(x1 - 8, y), stroke: 0.7pt)
    draw.content(P(x1 + 8, y), anchor: "west", text(8pt)[#val])
  }
  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 58), anchor: "center", text(11pt)[s \u{2009} [m]])
  draw.content(P(34, (y0 + y1) / 2), anchor: "center", text(11pt, rotate(-90deg)[$β_x, β_y$ [m]]))
  draw.content(P(1048, (y0 + y1) / 2), anchor: "center", text(11pt, rotate(90deg)[$η_x, η_y$]))
  // 曲线横坐标映射：s∈[0,105] → x；左轴 β∈[0,16] → y；右轴 η∈[-6,8]
  let X(s) = x0 + s / 105 * (x1 - x0)
  let Yb(v) = y1 - v / 16 * (y1 - y0)
  let Ye(v) = y1 - (v + 6) / 14 * (y1 - y0)
  // βx（红）：FODO 周期 ~12.5 m，峰值 16、谷值 1.5
  let bx = ()
  let by = ()
  for k in range(0, 281) {
    let s = k / 280 * 105
    bx.push(P(X(s), Yb(8.0 + 6.4 * calc.cos(2 * calc.pi * s / 12.5))))
    by.push(P(X(s), Yb(8.0 + 6.4 * calc.cos(2 * calc.pi * (s + 6.0) / 12.5))))
  }
  draw.line(..bx, stroke: (paint: rgb("#d43c2a"), thickness: 0.9pt))
  draw.line(..by, stroke: (paint: rgb("#2c3fb5"), thickness: 0.9pt))
  // ηx（黑）：峰约 14，谷约 1.5
  let ex = ()
  for k in range(0, 281) {
    let s = k / 280 * 105
    ex.push(P(X(s), Ye(1.0 + 7.2 * calc.cos(2 * calc.pi * (s + 0.4) / 12.5))))
  }
  draw.line(..ex, stroke: (paint: black, thickness: 0.9pt))
  // ηy（绿）：位于 η≈0 附近，略微下倾
  draw.line(P(X(0), Ye(0.1)), P(X(105), Ye(-0.15)), stroke: (paint: rgb("#2f9e4f"), thickness: 0.9pt))
  // 图例（绘图区顶部）
  let leg(x, lab, col) = {
    draw.line(P(x, 70), P(x + 34, 70), stroke: (paint: col, thickness: 0.9pt))
    draw.content(P(x + 44, 70), anchor: "west", text(10pt)[#lab])
  }
  leg(280, $β_x$, rgb("#d43c2a"))
  leg(500, $β_y$, rgb("#2c3fb5"))
  leg(720, $η_x$, black)
  leg(925, $η_y$, rgb("#2e9e4f"))
})
