// 引力与宇宙学书插图重绘的共用样式与辅助函数
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let gray = rgb("#888888")
#let red = rgb("#c0392b")
#let orange = rgb("#e67e22")
#let blue = rgb("#2e6da4")
#let green = rgb("#2e7d32")
#let purple = rgb("#8e44ad")
#let yellow = rgb("#d4a017")
#let teal = rgb("#1a9a9a")
#let pink = rgb("#e377c2")
#let brown = rgb("#8c564b")

// 绘制数据折线（X,Y 为数据→像素坐标函数，P 为像素→画布坐标函数）
#let marker(pos, kind, col, s: 0.03) = {
  let (x, y) = pos
  if kind == "cross" {
    draw.line((x - s, y), (x + s, y), stroke: 0.7pt + col)
    draw.line((x, y - s), (x, y + s), stroke: 0.7pt + col)
  } else if kind == "x" {
    draw.line((x - s, y - s), (x + s, y + s), stroke: 0.7pt + col)
    draw.line((x - s, y + s), (x + s, y - s), stroke: 0.7pt + col)
  } else if kind == "star" {
    draw.line((x - s, y), (x + s, y), stroke: 0.7pt + col)
    draw.line((x, y - s), (x, y + s), stroke: 0.7pt + col)
    draw.line((x - s * 0.7, y - s * 0.7), (x + s * 0.7, y + s * 0.7), stroke: 0.6pt + col)
    draw.line((x - s * 0.7, y + s * 0.7), (x + s * 0.7, y - s * 0.7), stroke: 0.6pt + col)
  } else if kind == "square" {
    draw.rect((x - s, y + s), (x + s, y - s), stroke: 0.7pt + col)
  } else if kind == "circle" {
    draw.circle((x, y), radius: s, stroke: 0.7pt + col)
  }
}

#let plot-line(X, Y, P, pts, col, w: 1.1pt, smooth: false, dash: none, mark: none, mark-every: 1, mark-s: 0.03) = {
  let q = pts.map(p => P(X(p.at(0)), Y(p.at(1))))
  let st = if dash == none { (paint: col, thickness: w) } else { (paint: col, thickness: w, dash: dash) }
  if smooth { draw.catmull(..q, stroke: st) } else { draw.line(..q, stroke: st) }
  if mark != none {
    let i = 0
    for p in q {
      if calc.rem(i, mark-every) == 0 { marker(p, mark, col, s: mark-s) }
      i += 1
    }
  }
}

// 绘制坐标框、刻度与刻度值（像素坐标）
#let axis-box(P, x0, y0, x1, y1, xt, yt, xfmt: v => str(v), yfmt: v => str(v), fs: 6.6pt, xlab: none, ylab: none, top: true, right: true) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.7pt + ink)
  for v in xt {
    let x = x0 + (v - xt.first()) / (xt.last() - xt.first()) * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: 0.6pt + ink)
    draw.content(P(x, y1 + 11), text(size: fs, xfmt(v)))
    if top { draw.line(P(x, y0), P(x, y0 - 4), stroke: 0.6pt + ink) }
  }
  for v in yt {
    let y = y0 + (1 - (v - yt.first()) / (yt.last() - yt.first())) * (y1 - y0)
    draw.line(P(x0, y), P(x0 - 4, y), stroke: 0.6pt + ink)
    draw.content(P(x0 - 8, y), anchor: "east", text(size: fs, xfmt(v)))
    if right { draw.line(P(x1, y), P(x1 + 4, y), stroke: 0.6pt + ink) }
  }
  if xlab != none { draw.content(P((x0 + x1) / 2, y1 + 25), text(size: fs + 0.8pt, xlab)) }
  if ylab != none { draw.content(P(x0 - 34, (y0 + y1) / 2), text(size: fs + 0.8pt, rotate(-90deg, reflow: true, ylab))) }
}

// 图例（彩线段 + 文字）
#let legend(P, x, y, entries, fs: 6.4pt, gap: 11) = {
  let i = 0
  for e in entries {
    let lab = e.at(0)
    let col = e.at(1)
    let dash = e.at(2)
    let mk = if e.len() > 3 { e.at(3) } else { none }
    let st = if dash == none { (paint: col, thickness: 1pt) } else { (paint: col, thickness: 1pt, dash: dash) }
    draw.content(P(x, y + i * gap), anchor: "west", text(size: fs, lab))
    draw.line(P(x + 52, y + i * gap), P(x + 78, y + i * gap), stroke: st)
    if mk != none { marker(P(x + 65, y + i * gap), mk, col, s: 0.03) }
    i += 1
  }
}

// 面板标签
#let panel(P, x, y, s, fs: 8.5pt) = draw.content(P(x, y), text(size: fs, weight: "bold", s))

// 像素坐标下的椭圆（CeTZ 无 draw.ellipse）
#let ellipse-px(P, cx, cy, rx, ry, fill: none, stroke: 1pt + ink) = {
  let pts = ()
  for k in range(0, 49) {
    let th = k / 48 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(th), cy + ry * calc.sin(th)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
