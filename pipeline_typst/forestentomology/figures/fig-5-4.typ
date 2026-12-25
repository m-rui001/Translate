// 图 5.4 非线性密度依赖的 R–N 关系 (a) 与相应种群动态 (b)
// 原图 1199×635 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1199
#let PH = 635
#let W = 13.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 面板 (a) =================
  let ax0 = 118
  let ax1 = 608
  let ay0 = 22
  let ay1 = 520
  let yOf(v) = ay1 - (ay1 - ay0) * (v + 7) / 9
  let xOf(v) = ax0 + (ax1 - ax0) * v / 300
  draw.line(P(ax0, ay0), P(ax0, ay1), stroke: 2pt + rgb("#111111"))
  draw.line(P(ax0, ay1), P(ax1, ay1), stroke: 2pt + rgb("#111111"))
  for v in (-6, -4, -2, 0, 2) {
    let y = yOf(v)
    draw.line(P(ax0 - 8, y), P(ax0, y), stroke: 1.2pt)
    draw.content(P(ax0 - 16, y), anchor: "east",
      text(size: 10.8pt)[#if v == 0 { "0" } else if v < 0 { "−" + str(-v) } else { str(v) }])
  }
  for v in (0, 50, 100, 150, 200, 250, 300) {
    let x = xOf(v)
    draw.line(P(x, ay1), P(x, ay1 + 8), stroke: 1.2pt)
    draw.content(P(x, ay1 + 18), anchor: "north", text(size: 10.8pt)[#v])
  }
  // y=0 虚线
  draw.line(P(ax0, yOf(0)), P(ax1, yOf(0)),
    stroke: (paint: rgb("#222222"), thickness: 1.6pt, dash: "dashed"))
  draw.content(P(140, 28), anchor: "west", text(size: 15.6pt)[(a)])
  draw.content(P(42, (ay0 + ay1) / 2), anchor: "center", text(size: 15.6pt)[R])
  draw.content(P((ax0 + ax1) / 2, ay1 + 78), anchor: "north", text(size: 14.4pt)[N])

  // 三条曲线均过 (0,1) 与 (150,0)
  // 黑：近似直线 y = 1 - N/150
  let c1 = ()
  let c2 = ()
  let c3 = ()
  for k in range(101) {
    let n = 300 * k / 100
    let y1 = 1 - n / 150
    let y2 = 1 - n / 150 - 0.00009 * n * (n - 150) * -1
    // 红：中等曲率；蓝：强曲率
    let yr = 1 - n / 150 - 0.00014 * n * (n - 150)
    let yb = 1 - n / 150 - 0.00058 * n * (n - 150)
    c1.push(P(xOf(n), yOf(calc.max(-7, y1))))
    c2.push(P(xOf(n), yOf(calc.max(-7, yr))))
    c3.push(P(xOf(n), yOf(calc.max(-7, yb))))
  }
  draw.line(..c1, stroke: 2pt + rgb("#111111"))
  draw.line(..c2, stroke: 2pt + rgb("#C8281E"))
  draw.line(..c3, stroke: 2pt + rgb("#2B3C8C"))

  // ================= 面板 (b) =================
  let bx0 = 700
  let bx1 = 1170
  let by0 = 22
  let by1 = 520
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 2pt + rgb("#111111"))
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 2pt + rgb("#111111"))
  for v in (0, 50, 100, 150, 200) {
    let y = by1 - (by1 - by0) * v / 200
    draw.line(P(bx0 - 8, y), P(bx0, y), stroke: 1.2pt)
    draw.content(P(bx0 - 16, y), anchor: "east", text(size: 10.8pt)[#v])
  }
  for v in (0, 10, 20, 30, 40, 50) {
    let x = bx0 + (bx1 - bx0) * v / 50
    draw.line(P(x, by1), P(x, by1 + 8), stroke: 1.2pt)
    draw.content(P(x, by1 + 18), anchor: "north", text(size: 10.8pt)[#v])
  }
  draw.content(P(720, 28), anchor: "west", text(size: 15.6pt)[(b)])
  draw.content(P(628, (by0 + by1) / 2), anchor: "center", text(size: 15.6pt)[N])
  draw.content(P((bx0 + bx1) / 2, by1 + 96), anchor: "north", text(size: 10.2pt)[时间（t）])

  // 逻辑斯谛黑线
  let clog = ()
  for k in range(100) {
    let t = 50 * k / 99
    let n = 150 / (1 + 99 * calc.exp(-0.85 * t))
    clog.push(P(bx0 + (bx1 - bx0) * t / 50, by1 - (by1 - by0) * n / 200))
  }
  draw.line(..clog, stroke: 2.4pt + rgb("#111111"))

  // 蓝色大幅振荡
  let cblue = ()
  for k in range(400) {
    let t = 50 * k / 399
    let amp = calc.min(1, t / 7)
    // 用 cos 生成振荡：在 t>7 后振幅约 55，偏置 150
    let n2 = 150 - 55 * amp * calc.cos(4.6 * (t - 7)) * (0.65 + 0.35 * calc.sin(0.9 * t))
    cblue.push(P(bx0 + (bx1 - bx0) * t / 50, by1 - (by1 - by0) * calc.max(0, calc.min(200, n2)) / 200))
  }
  draw.line(..cblue, stroke: 2pt + rgb("#2B3C8C"))

  // 红色虚线小幅振荡
  let cred = ()
  for k in range(300) {
    let t = 50 * k / 299
    let amp = calc.min(1, t / 7)
    let n = 150 + 25 * amp * calc.cos(3.1 * (t - 7))
    cred.push(P(bx0 + (bx1 - bx0) * t / 50, by1 - (by1 - by0) * n / 200))
  }
  draw.line(..cred, stroke: (paint: rgb("#C8281E"), thickness: 1.8pt, dash: "dashed"))
})
