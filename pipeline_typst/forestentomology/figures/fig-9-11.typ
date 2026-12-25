// 图 9.11 宿主—天敌/寄主密度时间序列与相空间吸引子（a、b 时间序列 + c 散点相图）
// 原图 1378×1064 px；时间序列与相图点云为按原图形态重绘的确定性近似
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1378
#let PH = 1064
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

// 由确定性函数生成的时间序列
#let series1 = {
  let arr = ()
  for k in range(68) {
    let v = 2.6 + 2.4 * calc.sin(k * 0.52 + 0.6) * calc.cos(k * 0.17) + 1.2 * calc.sin(k * 1.31) + 0.5 * calc.sin(k * 2.3)
    // 周期性归零/低值事件（模拟暴发后的崩溃）
    if (1, 11, 13, 21, 22, 31, 37, 38, 41, 48, 52, 55, 58, 62, 63).contains(k) { v = 0.05 }
    arr.push((k, calc.max(0, calc.min(6.4, v + 2.0))))
  }
  arr
}
#let series2 = {
  let arr = ()
  for k in range(68) {
    let v = 0.25 * calc.sin(k * 0.63 + 0.4) + 0.55 * calc.cos(k * 0.21) + 0.35 * calc.sin(k * 1.17 + 1.0)
    if (4, 6, 10, 21, 22, 37, 38, 41, 47, 52, 58, 59, 63, 64).contains(k) { v = -1.9 }
    arr.push((k, calc.max(-2, calc.min(1.9, v))))
  }
  arr
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 面板 a =================
  let ax0 = 252
  let ax1 = 660
  let ay0 = 30
  let ay1 = 300
  let xOf(t) = ax0 + (ax1 - ax0) * t / 68
  let yOf1(v) = ay1 - (ay1 - ay0) * v / 6.5
  draw.line(P(ax0, ay0), P(ax0, ay1), stroke: 1.4pt + rgb("#333333"))
  draw.line(P(ax0, ay1), P(ax1, ay1), stroke: 1.4pt + rgb("#333333"))
  for v in (0, 1, 2, 3, 4, 5, 6) {
    let y = yOf1(v)
    draw.line(P(ax0 - 8, y), P(ax0, y), stroke: 1.1pt)
    draw.content(P(ax0 - 16, y), anchor: "east", text(size: 12.0pt)[#v])
  }
  for t in (0, 20, 40, 60) {
    draw.line(P(xOf(t), ay1), P(xOf(t), ay1 + 8), stroke: 1.1pt)
    draw.content(P(xOf(t), ay1 + 16), anchor: "north", text(size: 12.0pt)[#t])
  }
  let p1 = series1.map(p => P(xOf(p.at(0)), yOf1(p.at(1))))
  draw.line(..p1, stroke: 1.8pt + rgb("#444444"))
  for p in p1 {
    draw.circle(p, radius: 7 * u, fill: white, stroke: 1.4pt + rgb("#333333"))
  }
  draw.rect(P(22, 20), P(98, 82), fill: white, stroke: 1.6pt + rgb("#222222"))
  draw.content(P(60, 50), anchor: "center", text(size: 21.6pt, weight: "bold")[a])
  draw.content(P(118, 160), anchor: "center",
    text(size: 4.2pt, align(center)[失叶面积（ \ log10）]))

  // ================= 面板 b =================
  let by0 = 358
  let by1 = 868
  let yOf2(v) = by1 - (by1 - by0) * (v + 2) / 4
  draw.line(P(ax0, by0), P(ax0, by1), stroke: 1.4pt + rgb("#333333"))
  draw.line(P(ax0, by1), P(ax1, by1), stroke: 1.4pt + rgb("#333333"))
  for v in (-2, -1, 0, 1, 2) {
    let y = yOf2(v)
    draw.line(P(ax0 - 8, y), P(ax0, y), stroke: 1.1pt)
    draw.content(P(ax0 - 16, y), anchor: "east",
      text(size: 12.0pt)[#if v < 0 { "−" + str(-v) } else { str(v) }])
  }
  for t in (0, 20, 40, 60) {
    draw.line(P(xOf(t), by1), P(xOf(t), by1 + 8), stroke: 1.1pt)
    draw.content(P(xOf(t), by1 + 16), anchor: "north", text(size: 12.0pt)[#t])
  }
  let p2 = series2.map(p => P(xOf(p.at(0)), yOf2(p.at(1))))
  draw.line(..p2, stroke: 1.8pt + rgb("#444444"))
  for p in p2 {
    draw.circle(p, radius: 7 * u, fill: white, stroke: 1.4pt + rgb("#333333"))
  }
  draw.rect(P(22, 348), P(98, 410), fill: white, stroke: 1.6pt + rgb("#222222"))
  draw.content(P(60, 378), anchor: "center", text(size: 21.6pt, weight: "bold")[b])
  draw.content(P(118, 560), anchor: "center",
    text(size: 4.2pt, align(center)[标度寄主密度（ \ log10）]))
  // 底部 x 轴标题
  draw.content(P(456, 990), anchor: "center", text(size: 16.2pt)[时间（世代）])

  // ================= 面板 c：相空间散点吸引子 =================
  let cx0 = 840
  let cx1 = 1300
  let cy0 = 640
  let cy1 = 860
  let X(v) = cx0 + (cx1 - cx0) * (v + 2.4) / 4.2   // x 范围 -2.4 .. 1.8
  let Y(v) = cy0 + (cy1 - cy0) * (3.2 - v) / 4.6   // y 范围 3.2 .. -1.4
  // 坐标轴
  draw.line(P(cx0, cy0 - 20), P(cx0, cy1), stroke: 1.4pt + rgb("#333333"))
  draw.line(P(cx0, Y(0)), P(cx1, Y(0)), stroke: 1.4pt + rgb("#333333"))
  for v in (-2, -1, 0, 1) {
    draw.line(P(X(v), Y(0)), P(X(v), Y(0) + 8), stroke: 1.1pt)
    draw.content(P(X(v), Y(0) + 16), anchor: "north", text(size: 12.0pt)[#if v < 0 { "−" + str(-v) } else { str(v) }])
  }
  for v in (-1, 0, 1, 2, 3) {
    draw.line(P(cx0 - 8, Y(v)), P(cx0, Y(v)), stroke: 1.1pt)
    draw.content(P(cx0 - 16, Y(v)), anchor: "east", text(size: 12.0pt)[#if v < 0 { "−" + str(-v) } else { str(v) }])
  }
  draw.content(P(1075, 960), anchor: "center", text(size: 16.2pt)[标度寄主密度（log10）])
  draw.rect(P(740, 420), P(816, 482), fill: white, stroke: 1.6pt + rgb("#222222"))
  draw.content(P(778, 450), anchor: "center", text(size: 21.6pt, weight: "bold")[c])

  // 点云：倾斜椭圆环带 + 中心密集区 + 左尾细丝 + 下方卷须
  // 通过确定性伪随机（黄金角 + 三角波）生成
  for i in range(2600) {
    let s = i * 1.6180339887
    let tt = s * 3.14159265
    // 椭圆：中心 (0.15, 1.25)、长轴沿 x-y 对角方向倾斜
    // 环状分布：减去中心部分
    let rr = calc.rem(i * 0.37, 1.0)
    let rad2 = if calc.rem(i, 3) == 0 { 0.25 + 0.7 * rr } else { 0.35 * rr }
    let ux = rad2 * calc.cos(tt) * 1.15
    let uy = rad2 * calc.sin(tt) * 0.78
    let ang = 0.35
    let x = 0.15 + ux * calc.cos(ang) - uy * calc.sin(ang)
    let y = 1.25 + ux * calc.sin(ang) + uy * calc.cos(ang)
    // 限制在原图区域
    if x > -2.3 and x < 1.25 and y > -0.95 and y < 3.0 {
      draw.circle(P(X(x), Y(y)), radius: 1.8 * u, fill: rgb("#222222"), stroke: none)
    }
  }
  // 左尾细丝（x -2.2..-0.5, y ≈ 0.3）
  for i in range(160) {
    let x = -2.25 + 1.8 * i / 159
    let y = 0.30 + 0.05 * calc.sin(i * 0.9) * (i / 160)
    draw.circle(P(X(x), Y(y)), radius: 1.8 * u, fill: rgb("#222222"), stroke: none)
  }
  // 下方卷须（x -0.9..-0.2, y 0..-0.9）
  for i in range(180) {
    let t = i / 179
    let x = -0.92 + 0.72 * t + 0.05 * calc.sin(i * 1.3)
    let y = -0.92 + 1.05 * calc.pow(t, 0.75) + 0.04 * calc.cos(i * 1.1)
    draw.circle(P(X(x), Y(y)), radius: 1.8 * u, fill: rgb("#222222"), stroke: none)
  }
})
