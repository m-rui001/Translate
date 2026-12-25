// ============================================================
//  并行编程书插图公用绘图助手（CeTZ 0.5.3）
//  各图 .typ 通过 `#import "../figkit.typ": *` 复用。
//  约定：所有坐标均为「cm」，由各图内的 P(x, y) 把原图像素
//  （左上原点、y 向下）换算成 CeTZ 坐标（y 向上）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")
#let gray = rgb("#8a8a8a")
#let lgray = rgb("#d9d9d9")
#let blue = rgb("#4a90d9")
#let lblue = rgb("#cfe2f3")
#let greens = rgb("#5cb85c")
#let lgreen = rgb("#d9ead3")
#let red = rgb("#e06666")
#let lred = rgb("#f4cccc")
#let orange = rgb("#f0a030")
#let yellow = rgb("#ffe599")
#let brown = rgb("#a07a4a")
#let purple = rgb("#9b72cf")
#let lpurple = rgb("#d9d2e9")

#let sans = ("Arial", "Noto Sans SC")

// 文字（默认居中）；s 可为字符串或 content
#let tx(p, s, size: 8pt, fill: ink, anchor: "center", weight: "regular", font: sans) = {
  draw.content(p, text(size: size, fill: fill, weight: weight, font: font, lang: "en", s), anchor: anchor)
}

// 矩形
#let rc(a, b, fill: white, stroke: 0.75pt + ink, radius: 0pt) = {
  draw.rect(a, b, fill: fill, stroke: stroke, radius: radius)
}

// 直线 / 箭头
#let ln(a, b, thick: 0.8pt, fill: ink, dash: none, arrow: false, start-arrow: false, scale: 0.55) = {
  let st = if dash == none { (paint: fill, thickness: thick) } else { (paint: fill, thickness: thick, dash: dash) }
  if arrow and start-arrow {
    draw.line(a, b, stroke: st, mark: (start: "stealth", end: "stealth", scale: scale))
  } else if arrow {
    draw.line(a, b, stroke: st, mark: (end: "stealth", scale: scale))
  } else if start-arrow {
    draw.line(a, b, stroke: st, mark: (start: "stealth", scale: scale))
  } else {
    draw.line(a, b, stroke: st)
  }
}

// 折线
#let poly(pts, thick: 0.8pt, fill: ink, dash: none, arrow: false, close: false, area: none) = {
  let st = if dash == none { (paint: fill, thickness: thick) } else { (paint: fill, thickness: thick, dash: dash) }
  if arrow {
    draw.line(..pts, stroke: st, mark: (end: "stealth", scale: 0.55), close: close)
  } else if area != none {
    draw.line(..pts, stroke: none, close: close, fill: area)
  } else {
    draw.line(..pts, stroke: st, close: close)
  }
}

// 圆
#let cir(p, r, fill: white, stroke: 0.75pt + ink) = {
  draw.circle(p, radius: r, fill: fill, stroke: stroke)
}

// 带居中标签的矩形单元格
#let cell(a, b, label: none, fill: white, stroke: 0.75pt + ink, size: 8pt, fill-text: ink, radius: 0pt) = {
  rc(a, b, fill: fill, stroke: stroke, radius: radius)
  if label != none {
    let c = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
    tx(c, label, size: size, fill: fill-text)
  }
}

// 斜线阴影填充（用于“空洞/ghost”单元格）：在矩形内画满平行细线
#let hatch(a, b, fill: rgb("#b7b7b7"), thick: 0.5pt, step: 0.12) = {
  let x0 = calc.min(a.at(0), b.at(0))
  let x1 = calc.max(a.at(0), b.at(0))
  let y0 = calc.min(a.at(1), b.at(1))
  let y1 = calc.max(a.at(1), b.at(1))
  // 45° 斜线族：x + y = c
  let c0 = x0 + y0
  let c1 = x1 + y1
  let c = c0 + step
  while c < c1 {
    let p1 = (calc.max(x0, c - y1), calc.min(y1, c - x0))
    let p2 = (calc.min(x1, c - y0), calc.max(y0, c - x1))
    if p1.at(0) < p2.at(0) {
      draw.line(p1, p2, stroke: (paint: fill, thickness: thick))
    }
    c += step
  }
}

// 闭合光滑曲线（Catmull-Rom 样条采样后折线绘制），用于团块/邻域轮廓
#let blob(pts, thick: 1.2pt, stroke-col: ink, fill-col: none, samples: 10, closed: true, arrow: false) = {
  let n = pts.len()
  let out = ()
  let m = if closed { n } else { n - 1 }
  for i in range(m) {
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, n))
    let p0 = if closed { pts.at(calc.rem(i - 1 + n, n)) } else { p1 }
    let p3 = if closed { pts.at(calc.rem(i + 2, n)) } else { p2 }
    for j in range(samples) {
      let t = j / samples
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  let st = (paint: stroke-col, thickness: thick)
  if arrow {
    draw.line(..out, stroke: st, mark: (end: "stealth", scale: 0.75))
  } else if fill-col != none {
    draw.line(..out, stroke: st, close: closed, fill: fill-col)
  } else {
    draw.line(..out, stroke: st, close: closed)
  }
}

// 斜纹灰色数据块（MPI 数据类型示意图常用）
#let hatch-cell(a, b, fill-col: rgb("#d9d9d9"), line-col: rgb("#9a9a9a"), thick: 1.1pt) = {
  rc(a, b, fill: fill-col, stroke: thick + rgb("#666666"))
  let x0 = calc.min(a.at(0), b.at(0))
  let x1 = calc.max(a.at(0), b.at(0))
  let y0 = calc.min(a.at(1), b.at(1))
  let y1 = calc.max(a.at(1), b.at(1))
  let h = y1 - y0
  let c = x0 - h
  while c < x1 {
    let ax = calc.max(x0, c + y0)
    let ay = ax - c
    let bx = calc.min(x1, c + y1)
    let by = bx - c
    if ax < bx { draw.line((ax, ay), (bx, by), stroke: (paint: line-col, thickness: 0.5pt)) }
    c += 6
  }
  rc(a, b, fill: none, stroke: thick + rgb("#666666"))
}
