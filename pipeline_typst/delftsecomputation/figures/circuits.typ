// CeTZ 逻辑门与电路绘图辅助
#import "@preview/cetz:0.5.3": draw

#let g-stroke = 0.8pt + black
#let g-fill = white

// 三次贝塞尔采样
#let cubic(p0, p1, p2, p3, n: 18) = range(n + 1).map(i => {
  let t = i / n
  let u = 1 - t
  (
    u * u * u * p0.at(0) + 3 * u * u * t * p1.at(0) + 3 * u * t * t * p2.at(0) + t * t * t * p3.at(0),
    u * u * u * p0.at(1) + 3 * u * u * t * p1.at(1) + 3 * u * t * t * p2.at(1) + t * t * t * p3.at(1),
  )
})

// 与门：左边缘 x，中心 y，宽 w，高 h；输出在 (x+w, y)
#let and-gate(x, y, w: 1.12, h: 0.92, stroke: g-stroke, fill: g-fill) = {
  let r = h / 2
  let xc = x + w - r
  let pts = ((x, y + r), (xc, y + r))
  for i in range(0, 19) {
    let a = 90deg - i * 180deg / 18
    pts.push((xc + r * calc.cos(a), y + r * calc.sin(a)))
  }
  pts.push((x, y - r))
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 或门：左边缘 x，中心 y，宽 w，高 h；输出在 (x+w, y)
#let or-gate(x, y, w: 1.32, h: 1.04, stroke: g-stroke, fill: g-fill) = {
  let r = h / 2
  let a0 = (x + 0.19, y + r)
  let b0 = (x + 0.19, y - r)
  let tip = (x + w, y)
  let back = cubic(a0, (x - 0.04, y + 0.30), (x - 0.04, y - 0.30), b0, n: 16)
  let lower = cubic(b0, (x + 0.48, y - r), (x + 0.93, y - 0.18), tip, n: 18)
  let upper = cubic(tip, (x + 0.93, y + 0.18), (x + 0.48, y + r), a0, n: 18)
  draw.line(..back, ..lower.slice(1), ..upper.slice(1), close: true, fill: fill, stroke: stroke)
}

// 非门：输入在 (x, y)，输出在 (x+w+0.14, y)
#let not-gate(x, y, w: 0.56, h: 0.56, stroke: g-stroke, fill: g-fill) = {
  draw.line((x, y + h / 2), (x, y - h / 2), (x + w, y), close: true, fill: fill, stroke: stroke)
  draw.circle((x + w + 0.07, y), radius: 0.07, fill: fill, stroke: stroke)
}

// 导线
#let wire(..pts, stroke: 0.75pt + black) = {
  draw.line(..pts.pos(), fill: none, stroke: stroke)
}

// 连接点
#let junction(x, y, r: 0.045) = {
  draw.circle((x, y), radius: r, fill: black, stroke: none)
}

// 端口标签
#let pin(x, y, label, side: "left", size: 9pt) = {
  let dx = if side == "left" { -0.16 } else { 0.16 }
  let align = if side == "left" { right } else { left }
  draw.content((x + dx, y), text(size: size, label), anchor: if side == "left" { "east" } else { "west" })
}
