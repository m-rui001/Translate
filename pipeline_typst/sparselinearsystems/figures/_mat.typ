// 稀疏线性系统各图共用的 CeTZ 绘图助手（手工重绘用）
// 仅用于本目录下的独立 .typ 文件，通过 #import "_mat.typ": * 引入。
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#151515")
#let red = rgb("#D6271E")
#let blue = rgb("#1E71B3")
#let midblue = rgb("#3045A0")

// 五条辐射短线组成的印刷体星号
#let star(P, x, y, rr: 4.6, th: 0.95pt, col: ink) = {
  for k in range(5) {
    let ang = 90deg + k * 72deg
    let dx = calc.cos(ang) * rr
    let dy = calc.sin(ang) * rr
    draw.line(P(x - dx, y - dy), P(x + dx, y + dy), stroke: (paint: col, thickness: th * 0.62))
  }
}

// 斜体 f（填充元素）
#let flet(P, x, y, fs: 14pt, col: ink) = {
  draw.content(P(x, y), anchor: "center", text(size: fs, fill: col)[$f$])
}

// 小元素 δ
#let dsym(P, x, y, fs: 13pt, col: ink) = {
  draw.content(P(x, y), anchor: "center", text(size: fs, fill: col)[$delta$])
}

// 文本 / 数字 / 数学标签
#let lab(P, x, y, body, fs: 12pt, col: ink) = {
  draw.content(P(x, y), anchor: "center", text(size: fs, fill: col, body))
}

// 一个平滑括号曲线：xout 为最外侧，xtip 为上下端点位置
#let paren(P, xout, xtip, y0, y1, st: 1.0pt + ink) = {
  let pts = ()
  for k in range(0, 33) {
    let q = 2 * k / 32 - 1
    let y = y0 + (y1 - y0) * (k / 32)
    let x = xout + (xtip - xout) * q * q
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: st)
}

// 一对大括号（xl 左外侧、xr 右外侧）
#let brackets(P, xl, xr, y0, y1, d: 11, st: 1.0pt + ink) = {
  paren(P, xl, xl + d, y0, y1, st: st)
  paren(P, xr, xr - d, y0, y1, st: st)
}

// 圆节点（白底 + 黑色描边 + 居中标签）
#let node(P, u, x, y, r, body, fs: 16pt, col: ink, st: 1.2pt + ink, fill: white) = {
  draw.circle(P(x, y), radius: r * u, fill: fill, stroke: st)
  draw.content(P(x, y), anchor: "center", text(size: fs, fill: col, body))
}

// 带箭头的有向边；自动把端点缩到圆周半径 r 处
#let arrow(P, a, b, r: 25, col: ink, dashed: false, lw: 1.1pt) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let p1 = (a.at(0) + ux * (r + 1), a.at(1) + uy * (r + 1))
  let p2 = (b.at(0) - ux * (r + 4), b.at(1) - uy * (r + 4))
  let st = if dashed {
    (paint: col, thickness: lw, dash: (5pt, 3pt))
  } else {
    (paint: col, thickness: lw)
  }
  draw.line(P(..p1), P(..p2), stroke: st)
  // 箭头翼（在终点 p2 处）
  let L = 11
  let Wd = 5.5
  let bx = p2.at(0) - ux * L
  let by = p2.at(1) - uy * L
  let l = (bx - uy * Wd, by + ux * Wd)
  let rr = (bx + uy * Wd, by - ux * Wd)
  draw.line(P(..l), P(..p2), P(..rr), stroke: (paint: col, thickness: lw))
  // 若有线段太短，补画到箭头根部
  if false { draw.line(P(..p1), P(..p2), stroke: st) }
}

// 双向箭头（两端都带箭头）
#let biarrow(P, a, b, r: 25, col: ink, lw: 1.1pt) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let p1 = (a.at(0) + ux * (r + 3), a.at(1) + uy * (r + 3))
  let p2 = (b.at(0) - ux * (r + 3), b.at(1) - uy * (r + 3))
  draw.line(P(..p1), P(..p2), stroke: (paint: col, thickness: lw))
  let L = 11
  let Wd = 5.5
  // p2 端箭头
  let bx = p2.at(0) - ux * L
  let by = p2.at(1) - uy * L
  draw.line(P(bx - uy * Wd, by + ux * Wd), P(..p2), P(bx + uy * Wd, by - ux * Wd), stroke: (paint: col, thickness: lw))
  // p1 端箭头（反向）
  let cx = p1.at(0) + ux * L
  let cy = p1.at(1) + uy * L
  draw.line(P(cx - uy * Wd, cy + ux * Wd), P(..p1), P(cx + uy * Wd, cy - ux * Wd), stroke: (paint: col, thickness: lw))
}
