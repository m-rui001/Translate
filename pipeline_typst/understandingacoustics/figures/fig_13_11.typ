// 图 13.11 贝塞尔函数 J_p(x)（p = 0…10，x 至 20）的三维瀑布图
#set page(width: 14cm, height: 9.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 955
#let H = 663
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// J0、J1 级数，再用递推得到 J_p(x)
#let j0(x) = {
  let s = 0
  let t = 1
  for k in range(0, 16) {
    s += t
    t = -t * (x / 2) * (x / 2) / ((k + 1) * (k + 1))
  }
  s
}
#let j1(x) = {
  let s = 0
  let t = x / 2
  for k in range(0, 16) {
    s += t / (k + 1)
    t = -t * (x / 2) * (x / 2) / ((k + 1) * (k + 2))
  }
  s
}
// p=0..10 时按 x 计算 J_p
#let jp(p, x) = {
  if p == 0 { j0(x) } else if p == 1 { j1(x) } else {
    let a = j0(x)
    let b = j1(x)
    let out = b
    for k in range(2, p + 1) {
      if x < 0.05 { out = 0 } else {
        out = (2 * (k - 1) / x) * b - a
        a = b
        b = out
      }
    }
    out
  }
}

// 投影：x 轴向右，p 轴向右下，函数值向上
#let S(x, p, v) = P(95 + 33 * x + 12 * p, 120 + 46 * p - 105 * v)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三条坐标轴
  draw.line(S(0, 0, 0), S(20, 0, 0), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.line(S(0, 0, 0), S(0, 10, 0), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.line(S(0, 0, 0), S(0, 0, 1), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.content(S(20.3, 0, 0), anchor: "west", text(size: 10pt)[$x$])
  draw.content(S(0, 10.6, 0), anchor: "north", text(size: 10pt)[$p$])
  draw.content(S(0, 0, 1.15), anchor: "south", text(size: 10pt)[$J_p(x)$])
  // x 刻度 0,10,20
  for k in (0, 5, 10, 15, 20) {
    draw.line(S(k, 0, 0), S(k, 0, 0.04), stroke: 0.8pt + ink)
    draw.content(P(95 + 33 * k - 6, 130), anchor: "center", text(size: 8pt)[#k])
  }
  // 各行曲线（自后向前：p=10 先画）
  for pp in range(11) {
    let p = 10 - pp
    // 竖直填充线（阴影）
    for i in range(0, 81) {
      let x = 0.25 * i
      if x <= 20 {
        let v = jp(p, x)
        let vc = calc.max(0, v)
        if vc > 0.01 { draw.line(S(x, p, 0), S(x, p, vc), stroke: 0.35pt + luma(120)) }
      }
    }
    // 曲线
    let pts = ()
    for i in range(241) {
      let x = 0.05 + 19.95 * i / 240
      pts.push(S(x, p, jp(p, x)))
    }
    draw.line(..pts, stroke: 0.9pt + ink)
    // p 轴刻度
    if calc.rem(p, 2) == 0 {
      draw.line(S(0, p, 0), S(-0.25, p, 0), stroke: 0.8pt + ink)
      draw.content(S(-0.3, p, 0), anchor: "east", text(size: 8.5pt)[#p])
    }
  }
})
