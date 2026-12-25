// 图 5.7 多稳态密度依赖关系（上：R–N 曲线与三个平衡点；下：种群丰度分布）
// 原图 1081×1441 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1081
#let PH = 1441
#let W = 12.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 上图：R(N) 曲线 =================
  let ax0 = 150
  let ax1 = 1040
  let ay0 = 34
  let ay1 = 720
  let xOf(v) = ax0 + (ax1 - ax0) * v / 5.5
  let yOf(v) = ay1 - (ay1 - ay0) * (v + 4.2) / 7.4

  draw.line(P(ax0, ay0), P(ax0, ay1), stroke: 2.2pt + rgb("#111111"))
  draw.line(P(ax0, ay1), P(ax1, ay1), stroke: 2.2pt + rgb("#111111"))
  for v in (-4, -3, -2, -1, 0, 1, 2, 3) {
    let y = yOf(v)
    draw.line(P(ax0 - 10, y), P(ax0, y), stroke: 1.4pt)
    draw.content(P(ax0 - 20, y), anchor: "east",
      text(size: 13.8pt)[#if v < 0 { "−" + str(-v) } else { str(v) }])
  }
  for v in (0, 1, 2, 3, 4, 5) {
    let x = xOf(v)
    draw.line(P(x, ay1), P(x, ay1 + 10), stroke: 1.4pt)
    draw.content(P(x, ay1 + 22), anchor: "north", text(size: 13.8pt)[#v])
  }
  // y=0 虚线（蓝色）
  draw.line(P(ax0, yOf(0)), P(ax1, yOf(0)),
    stroke: (paint: rgb("#2B3C8C"), thickness: 2pt, dash: "dashed"))
  draw.content(P(48, (ay0 + ay1) / 2), anchor: "center", text(size: 16.8pt)[R])

  // 紫色 R(N) 曲线：过 (0.17,0), (1.1,0), (3.4,0)，极大在 2.45、极小在 0.55
  // 用五次多项式形状近似：R = k*(N-0.17)*(N-1.1)*(N-3.4) + 微小线性修正
  let cpts = ()
  for k in range(220) {
    let n = 0.0 + 4.2 * k / 219
    // 调整为原图形态：左端 1.55，极小 -0.75@0.55，极大 2.22@2.45
    let r = 0.92 * (n - 0.17) * (n - 1.1) * (n - 3.4)
    cpts.push((n, r))
  }
  // 归一化振幅以贴近原图（多项式在 n=0 得 0.636*0.92=0.585，需放大）
  let cmax = 0
  for (n, r) in cpts {
    if r > cmax { cmax = r }
  }
  let scale = 2.22 / cmax
  // 平移使左端符合 1.55（n=0 时 r 应为 1.55）
  let r0 = 0.92 * (-0.17) * (-1.1) * (-3.4) * scale
  let sh = 1.55 - r0
  let poly = ()
  for (n, r) in cpts {
    poly.push(P(xOf(n), yOf(r * scale + sh * calc.max(0, 1 - n / 0.8))))
  }
  // 简单起见，直接使用重新构造的实测曲线点（Hermite 平滑）
  let ctrl = (
    (0.0, 1.55), (0.17, 0.0), (0.55, -0.75), (1.1, 0.0), (1.8, 1.55),
    (2.45, 2.22), (3.0, 1.6), (3.4, 0.0), (4.2, -3.45),
  )
  // Catmull-Rom 平滑
  let smooth-ctrl = ()
  for i in range(ctrl.len() - 1) {
    let p0 = ctrl.at(i)
    let p1 = ctrl.at(i + 1)
    let pm = if i > 0 { ctrl.at(i - 1) } else { p0 }
    let pn = if i + 2 < ctrl.len() { ctrl.at(i + 2) } else { p1 }
    for k in range(40) {
      let t = k / 40
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p0.at(0)) + (-pm.at(0) + p1.at(0)) * t + (2 * pm.at(0) - 5 * p0.at(0) + 4 * p1.at(0) - pn.at(0)) * t2 + (-pm.at(0) + 3 * p0.at(0) - 3 * p1.at(0) + pn.at(0)) * t3)
      let y = 0.5 * ((2 * p0.at(1)) + (-pm.at(1) + p1.at(1)) * t + (2 * pm.at(1) - 5 * p0.at(1) + 4 * p1.at(1) - pn.at(1)) * t2 + (-pm.at(1) + 3 * p0.at(1) - 3 * p1.at(1) + pn.at(1)) * t3)
      smooth-ctrl.push((x, y))
    }
  }
  smooth-ctrl.push(ctrl.last())
  let curve = smooth-ctrl.map(p => P(xOf(p.at(0)), yOf(p.at(1))))
  draw.line(..curve, stroke: 2.6pt + rgb("#7A2E8C"))

  // 三个平衡点与竖虚线
  // 实心点 N=0.17、3.4；空心点 N=1.1
  for (n, filled) in ((0.17, true), (3.4, true)) {
    let x = xOf(n)
    draw.line(P(x, ay0 + 20), P(x, ay1),
      stroke: (paint: rgb("#222222"), thickness: 1.6pt, dash: "dashed"))
    draw.circle(P(x, yOf(0)), radius: 12 * u,
      fill: if filled { rgb("#111111") } else { white }, stroke: 1.6pt + rgb("#111111"))
  }
  let xn = xOf(1.1)
  draw.line(P(xn, ay0 + 20), P(xn, ay1),
    stroke: (paint: rgb("#222222"), thickness: 1.4pt, dash: "dotted"))
  draw.circle(P(xn, yOf(0)), radius: 12 * u, fill: white, stroke: 1.6pt + rgb("#111111"))

  // ================= 下图：种群丰度分布直方图 =================
  let by0 = 800
  let by1 = 1330
  let bx0 = 150
  let bx1 = 1040
  let yOf2(v) = by1 - (by1 - by0) * v / 0.8
  let xOf2(v) = bx0 + (bx1 - bx0) * v / 5.5
  draw.line(P(bx0, by0 - 20), P(bx0, by1), stroke: 2.2pt + rgb("#111111"))
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 2.2pt + rgb("#111111"))
  for (v, lab) in ((0, "0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8")) {
    let y = yOf2(v)
    draw.line(P(bx0 - 10, y), P(bx0, y), stroke: 1.4pt)
    draw.content(P(bx0 - 20, y), anchor: "east", text(size: 10.8pt)[#lab])
  }
  for v in (0, 1, 2, 3, 4, 5) {
    let x = xOf2(v)
    draw.line(P(x, by1), P(x, by1 + 10), stroke: 1.4pt)
    draw.content(P(x, by1 + 22), anchor: "north", text(size: 13.2pt)[#v])
  }
  // 直方图柱（宽度 0.5，高为比例近似）
  let hist = (
    (0.0, 0.76), (0.5, 0.10), (1.0, 0.005), (1.5, 0.025), (2.0, 0.055),
    (2.5, 0.215), (3.0, 0.27), (3.5, 0.32), (4.0, 0.21), (4.5, 0.065),
    (5.0, 0.01),
  )
  let blue = rgb("#2B5CA8")
  for (x0v, h) in hist {
    draw.rect(P(xOf2(x0v), yOf2(h)), P(xOf2(x0v + 0.5), by1),
      fill: blue, stroke: 1.8pt + rgb("#111111"))
  }
  // 两条竖虚线（与上图平衡点对应）
  for n in (0.17, 3.4) {
    let x = xOf2(n)
    draw.line(P(x, by0 - 40), P(x, by1),
      stroke: (paint: rgb("#222222"), thickness: 2pt, dash: "dashed"))
  }

  // 轴标题
  draw.content(P(58, (by0 + by1) / 2), anchor: "center",
    text(size: 15.0pt)[#rotate(-90deg, reflow: true)[种群比例]])
  draw.content(P((bx0 + bx1) / 2, by1 + 120), anchor: "north",
    text(size: 15.6pt)[种群丰度（N）])
})
