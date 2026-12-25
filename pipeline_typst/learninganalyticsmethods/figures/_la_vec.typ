// 学习分析教材 ch16–ch18 矢量图共用基础绘图助手（CeTZ 0.5.3）。
// 约定：各图自行定义像素坐标到厘米的映射 P(x, y)（左上原点、y 向下），
// 本文件只提供与坐标无关的通用图元包装，避免各图重复样板代码。
#import "@preview/cetz:0.5.3": canvas, draw

#let INK = rgb("#1a1a1a")
#let GREY = rgb("#8a8a8a")
#let RED = rgb("#d62728")
#let BLUE = rgb("#1f77b4")

// 文本：P 为像素→坐标换算闭包，u 为每像素厘米数（用于字号之外的定位换算）。
// anchor 用 CeTZ 方位词（center / north / south / west / east / ...）。
#let T(P, x, y, body, size: 9pt, fill: INK, anchor: "center", weight: "regular", font: "Arial", rot: 0deg) = {
  let b = text(size: size, fill: fill, weight: weight, font: font)[#body]
  if rot == 0deg {
    draw.content(P(x, y), b, anchor: anchor, padding: 0pt)
  } else {
    draw.content(P(x, y), rotate(rot, b), anchor: anchor, padding: 0pt)
  }
}

// 直线段
#let L(P, x1, y1, x2, y2, stroke: 0.8pt + INK) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: stroke)
}

// 带箭头线段（mark 默认 stealth，可改 "triangle"）
#let A(P, x1, y1, x2, y2, stroke: 0.8pt + INK, mark: "stealth") = {
  draw.line(P(x1, y1), P(x2, y2), stroke: stroke, mark: (end: mark, fill: stroke.paint, scale: 0.6))
}

// 矩形（左上 x0,y0 与右下 x1,y1）
#let R(P, x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
  draw.rect(P(x0, y1), P(x1, y0), fill: fill, stroke: stroke, radius: radius)
}

// 圆点：r 为像素半径，u 为每像素厘米数
#let D(P, u, x, y, r, fill: INK, stroke: none) = {
  draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
}

// 椭圆（rx, ry 为像素半径）
#let E(P, u, x, y, rx, ry, fill: none, stroke: none) = {
  draw.ellipse(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
}

// 折线（像素点数组；close 为真时闭合）
#let PL(P, pts, fill: none, stroke: none, close: false) = {
  let pp = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp, fill: fill, stroke: stroke, close: close)
}

// 贝塞尔曲线：起终点 + 控制点（像素坐标）
#let BEZ(P, x1, y1, cx1, cy1, cx2, cy2, x2, y2, stroke: 0.8pt + INK) = {
  draw.bezier(P(x1, y1), P(cx1, cy1), P(cx2, cy2), P(x2, y2), stroke: stroke)
}

// 旋转文字（用于纵轴标题等；reflow 防止包围盒越界）
#let RT(P, x, y, deg, body, size: 9pt, fill: INK, anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill, font: "Arial", rotate(deg)[#body]), anchor: anchor, padding: 0pt)
}

// 白色满幅底板：固定画布 bbox，防止内容包围盒漂移
#let BG(P, W, H) = {
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)
}

// 通用页面外壳：宽高按原图像素 × u 计算，margin 0
#let setup(W, H, u) = {
  set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt, fill: white)
}
