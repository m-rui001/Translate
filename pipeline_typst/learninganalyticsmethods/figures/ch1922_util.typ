// 学习分析教材 ch19–ch22 图形共用绘图助手（CeTZ 0.5.3）
// 约定：沿用原图像素坐标（左上为原点、y 向下），由各图 P(x,y)=（x*u, -y*u）换算到页面；
// 所有颜色、线宽、字号均按原图取色/量取，文字统一使用 Arial（R/qgraph/ggplot2 默认无衬线字体）。
#import "@preview/cetz:0.5.3": canvas, draw

#let INK = rgb("#131413")          // 正文/坐标轴黑
#let GRID = rgb("#EBEBEB")         // ggplot 面板灰网格
#let POS = rgb("#2e2a86")          // qgraph 正相关边色（蓝紫）
#let NEG = rgb("#df3122")          // qgraph 负相关边色（红）
#let QGRAY = rgb("#5e5e5e")        // 次级文字灰

// 普通文本（anchor 用 CeTZ 方位词：center / north / south / west / east / ...）
#let T(P, x, y, s, size: 8pt, fill: INK, anchor: "center", weight: "regular", rot: 0deg, style: "normal", bg: none, pad: 0pt) = {
  let body = text(size: size, fill: fill, weight: weight, style: style, font: "Arial")[#s]
  let kw = if bg == none { (padding: pad) } else { (padding: pad, fill: bg) }
  if rot == 0deg {
    draw.content(P(x, y), body, anchor: anchor, ..kw)
  } else {
    draw.content(P(x, y), rotate(rot, reflow: true, body), anchor: anchor, ..kw)
  }
}

// 直接传 Typst content（便于用 $...$ 数学上下标）
#let TC(P, x, y, body, size: 8pt, fill: INK, anchor: "center", weight: "regular") = {
  let b = text(size: size, fill: fill, weight: weight, font: "Arial", body)
  draw.content(P(x, y), b, anchor: anchor, padding: 0pt)
}

// 线段（像素坐标）
#let L(P, x1, y1, x2, y2, stroke: 1pt + INK) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: stroke)
}

// 矩形（左上 x0,y0 → 右下 x1,y1）
#let R(P, x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
  draw.rect(P(x0, y1), P(x1, y0), fill: fill, stroke: stroke, radius: radius)
}

// 椭圆（用 72 边形闭合折线近似，避免依赖特定 CeTZ 版本的 ellipse 接口）
#let ELL(P, u, cx, cy, rx, ry, fill: none, stroke: 1pt + INK) = {
  let pts = ()
  for i in range(72) {
    let a = 2 * calc.pi * i / 72
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: stroke, close: true)
}

// 圆/椭圆/多边形/折线
#let D(P, u, x, y, r, fill: INK, stroke: none) = {
  draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
}
#let E(P, u, x, y, rx, ry, fill: none, stroke: 1pt + INK) = {
  draw.ellipse(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
}
#let PLINE(P, pts, stroke: 1pt + INK, close: false, fill: none) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, close: close, fill: fill)
}

// qgraph 边宽/配色：权重越大越粗、越深；弱边向白色淡化（正=蓝紫，负=红）
#let qcol(w, pos: true, maxw: 0.32) = {
  let t = calc.clamp(w / maxw, 0, 1)
  let base = if pos { POS } else { NEG }
  // 透明度随权重非线性变化：强边接近原色，弱边明显淡化到接近白色
  let alpha = 0.22 + 0.78 * calc.pow(t, 1.35)
  base.transparentize(100% * (1 - alpha))
}

// 网络边：从节点圆周到圆周，自动避开节点内部
#let QEDGE(P, u, a, b, r, w, pos: true, maxw: 0.32, r2: none, wpx: 20) = {
  let (x1, y1) = a
  let (x2, y2) = b
  let dx = x2 - x1
  let dy = y2 - y1
  let d = calc.sqrt(dx * dx + dy * dy)
  if d > 0 {
    let rr = if r2 == none { r } else { r2 }
    let sx = x1 + dx / d * r
    let sy = y1 + dy / d * r
    let ex = x2 - dx / d * rr
    let ey = y2 - dy / d * rr
    // 宽度按权重线性映射到像素（wpx 为 maxw 对应的最大边宽像素数）
    let wd = calc.max(0.7 * u, w / maxw * wpx * u)
    draw.line(P(sx, sy), P(ex, ey), stroke: wd + qcol(w, pos: pos, maxw: maxw))
  }
}

// qgraph 节点：白底黑边圆 + 居中标签
#let QNODE(P, u, x, y, r, label, fs: 8.5pt, fill: white, stroke: 0.9pt + INK) = {
  draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  draw.content(P(x, y), text(font: "Arial", size: fs, fill: INK, label), padding: 0pt)
}

// 有向网络边（带箭头）
#let QARROW(P, u, a, b, r, w, pos: true, maxw: 0.6, wpx: 20, mscale: 0.45) = {
  let (x1, y1) = a
  let (x2, y2) = b
  let dx = x2 - x1
  let dy = y2 - y1
  let d = calc.sqrt(dx * dx + dy * dy)
  if d > 0 {
    let sx = x1 + dx / d * r
    let sy = y1 + dy / d * r
    let ex = x2 - dx / d * r
    let ey = y2 - dy / d * r
    let col = qcol(w, pos: pos, maxw: maxw)
    let wd = calc.max(0.7 * u, w / maxw * wpx * u)
    draw.line(P(sx, sy), P(ex, ey), stroke: wd + col, mark: (end: "stealth", fill: col, scale: mscale))
  }
}

// 整个网络（节点字典按插入顺序绘制；边为 (a, b, w, pos) 列表）
#let QNET(P, u, nodes, edges, r: 28, fs: 8.5pt, maxw: 0.32, wpx: 20, stroke: 0.9pt + INK) = {
  for e in edges {
    let (a, b, w) = e
    let pos = if e.len() >= 4 { e.at(3) } else { true }
    QEDGE(P, u, nodes.at(a), nodes.at(b), r, w, pos: pos, maxw: maxw, wpx: wpx)
  }
  for (name, xy) in nodes {
    QNODE(P, u, xy.at(0), xy.at(1), r, name, fs: fs, stroke: stroke)
  }
}

// 边权标签（放在两节点中点，可用 dx/dy 微调）
#let ELBL(P, u, a, b, r, txt, fs: 5.4pt, dx: 0, dy: 0, fill: INK) = {
  let mx = (a.at(0) + b.at(0)) / 2 + dx
  let my = (a.at(1) + b.at(1)) / 2 + dy
  draw.content(P(mx, my), text(font: "Arial", size: fs, fill: fill, txt), padding: 1pt, fill: white)
}

// 曲线箭头（SEM 双箭头/自环）：三次贝塞尔
#let BEZ(P, p0, p1, p2, p3, stroke: 1pt + INK, mark: none) = {
  draw.bezier(P(p0.at(0), p0.at(1)), P(p3.at(0), p3.at(1)), P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: stroke, mark: mark)
}

// 带箭头的直线
#let ARROW(P, x1, y1, x2, y2, stroke: 1pt + INK, mark: (end: "stealth", fill: INK, scale: 0.55)) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: stroke, mark: mark)
}
