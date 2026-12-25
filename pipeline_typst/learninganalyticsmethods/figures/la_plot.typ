// 学习分析教材 ch06–ch07 图形共用绘图助手（CeTZ 0.5.3）
// 约定：所有坐标沿用原图像素坐标（左上为原点、y 向下），由各图的 P(x, y) 换算到页面。
// 文字统一使用 Arial（与原图 ggplot2 无衬线风格一致）；颜色常量与原图取色一致。
#import "@preview/cetz:0.5.3": canvas, draw

#let INK = rgb("#131413")        // ggplot 正文黑色
#let PANEL = rgb("#EBEBEB")      // theme_grey 面板灰
#let GRID = rgb("#FFFFFF")       // 面板白色网格

// 文本：anchor 采用 CeTZ 方位词（center / north / south / west / east / north-west ...）
#let T(P, x, y, s, size: 9pt, fill: INK, anchor: "center", weight: "regular", rot: 0deg, style: "normal") = {
  let body = text(size: size, fill: fill, weight: weight, style: style, font: "Arial")[#s]
  if rot == 0deg {
    draw.content(P(x, y), body, anchor: anchor, padding: 0pt)
  } else {
    draw.content(P(x, y), rotate(rot, reflow: true, body), anchor: anchor, padding: 0pt)
  }
}

// 文本（直接传入 Typst content，便于使用上下标/数学）
#let TC(P, x, y, body, size: 9pt, fill: INK, anchor: "center", weight: "regular", rot: 0deg) = {
  let b = text(size: size, fill: fill, weight: weight, font: "Arial", body)
  if rot == 0deg {
    draw.content(P(x, y), b, anchor: anchor, padding: 0pt)
  } else {
    draw.content(P(x, y), rotate(rot, reflow: true, b), anchor: anchor, padding: 0pt)
  }
}

// 线段
#let L(P, x1, y1, x2, y2, stroke: 1pt + INK) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: stroke)
}

// 矩形（给出左上 x0,y0 与右下 x1,y1）
#let R(P, x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
  draw.rect(P(x0, y1), P(x1, y0), fill: fill, stroke: stroke, radius: radius)
}

// 圆点
#let D(P, u, x, y, r, fill: INK, stroke: none) = {
  draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
}

// 椭圆
#let E(P, u, x, y, rx, ry, fill: INK, stroke: none) = {
  draw.ellipse(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
}

// 多边形（像素点数组）
#let POLY(P, pts, fill: none, stroke: none, close: true) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: stroke, close: close)
}

// 折线（像素点数组）
#let PLINE(P, pts, stroke: 1pt + INK) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}
