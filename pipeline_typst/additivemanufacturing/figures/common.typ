// 全书 CeTZ 插图公共助手
#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#let PI = 3.141592653589793
#let ink = rgb("#2b2b2b")
#let bblue = rgb("#1e4d7b")
#let bred = rgb("#b23a2b")
#let bgreen = rgb("#1e7a46")
#let bgray = luma(115)
#let lgray = rgb("#d9d9d9")

// 圆角/普通矩形
#let rct(x0, y0, x1, y1, fill: white, stroke: 0.65pt + ink, radius: 0.03, dash: false) = {
  let st = if stroke == none { none } else if dash {
    (paint: stroke.paint, thickness: stroke.thickness, dash: "dashed")
  } else { stroke }
  draw.rect((x0, y0), (x1, y1), fill: fill, stroke: st, radius: radius)
}

#let poly(pts, fill: white, stroke: 0.65pt + ink) = {
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 文本标注
#let lbl(x, y, body, size: 7.4pt, fill: ink, anchor: "center") = {
  draw.content((x, y), text(size: size, fill: fill, body), anchor: anchor)
}

// 带箭头的连线
#let arr(a, b, stroke: 0.7pt + ink, dashed: false, scale: 0.36) = {
  let st = if dashed {
    (paint: stroke.paint, thickness: stroke.thickness, dash: "dashed")
  } else { stroke }
  draw.line(a, b, stroke: st, mark: (end: "stealth", scale: scale))
}

// 无箭头连线（可多点折线）
#let lin(..pts, stroke: 0.7pt + ink, dashed: false) = {
  let st = if dashed {
    (paint: stroke.paint, thickness: stroke.thickness, dash: "dashed")
  } else { stroke }
  draw.line(..pts, stroke: st)
}

// 指引箭头（文字到目标）
#let ptr(from, to, stroke: 0.6pt + rgb("#2b7a78"), scale: 0.32) = {
  draw.line(from, to, stroke: stroke, mark: (end: "stealth", scale: scale))
}

// 椭圆（用闭合折线逼近）
#let oval(cx, cy, rx, ry, fill: none, stroke: 0.65pt + ink, n: 48) = {
  let pts = ()
  for i in range(n) {
    let a = 2 * PI * i / n
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 小圆点
#let dot(x, y, r: 0.07, fill: ink, stroke: none) = {
  draw.circle((x, y), radius: r, fill: fill, stroke: stroke)
}

// 双向箭头
#let biarr(a, b, stroke: 0.75pt + ink, scale: 0.36) = {
  draw.line(a, b, stroke: stroke, mark: (start: "stealth", end: "stealth", scale: scale))
}

// 三维坐标轴
#let axes3d(x, y, s: 0.55, labels: ("x", "y", "z"), size: 6.8pt) = {
  // x 向右下，y 向右上，z 向上
  arr((x, y), (x + s * 1.0, y - s * 0.35), stroke: 0.55pt + ink, scale: 0.28)
  arr((x, y), (x + s * 0.75, y + s * 0.5), stroke: 0.55pt + ink, scale: 0.28)
  arr((x, y), (x, y + s * 1.0), stroke: 0.55pt + ink, scale: 0.28)
  lbl(x + s * 1.08, y - s * 0.42, labels.at(0), size: size)
  lbl(x + s * 0.85, y + s * 0.6, labels.at(1), size: size)
  lbl(x - 0.05, y + s * 1.12, labels.at(2), size: size)
}

// 2D 坐标轴（原点在左下）
#let axes2d(x0, y0, x1, y1, xlabel, ylabel, size: 7pt) = {
  arr((x0, y0), (x1, y0), stroke: 0.7pt + ink)
  arr((x0, y0), (x0, y1), stroke: 0.7pt + ink)
  lbl((x0 + x1) / 2, y0 - 0.38, xlabel, size: size)
  draw.content((x0 - 0.22, (y0 + y1) / 2), rotate(-90deg, reflow: false, text(size: size, fill: ink, ylabel)), anchor: "center")
}
