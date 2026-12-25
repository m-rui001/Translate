// =====================================================================
// plastonconcept 图 1 分片专用绘图辅助（Plaston1）
// 约定：所有坐标按原图像素（左上原点、y 向下）书写，P() 负责换算到 CeTZ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let book-kit(W, H, wcm: 14.0) = {
  let u = wcm / W
  let P(x, y) = (x * u, -y * u)

  // 折线 / 多边形
  let ln(pts, stroke: black + 0.6pt, fill: none, close: false) = {
    if close or fill != none {
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, stroke: stroke, fill: fill)
    } else {
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
    }
  }

  // 矩形（左上 + 右下）
  let rect(x0, y0, x1, y1, fill: none, stroke: black + 0.6pt, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }

  // 圆
  let circ(x, y, r, fill: none, stroke: black + 0.6pt) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }

  // 椭圆
  let ell(x, y, rx, ry, fill: none, stroke: black + 0.6pt) = {
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
  }

  // 文本
  let txt(x, y, body, size: 7pt, fill: black, anchor: "center", weight: "regular", style: "normal", rot: 0deg, font: "Times New Roman") = {
    draw.content(
      P(x, y),
      box(rotate(rot, reflow: true, text(font: font, size: size, fill: fill, weight: weight, style: style, lang: "en")[#body])),
      anchor: anchor,
    )
  }

  // 箭头（直线段 + 实心三角头；head/wing 为像素长度）
  let arrow(a, b, stroke: black + 0.7pt, fill: black, head: 9, wing: 4.5) = {
    let (x0, y0) = (a.at(0), a.at(1))
    let (x1, y1) = (b.at(0), b.at(1))
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    // 缩短线端给箭头留位置
    draw.line(P(x0, y0), P(x1 - ux * head * 0.9, y1 - uy * head * 0.9), stroke: stroke)
    let hx = x1 - ux * head
    let hy = y1 - uy * head
    let lx = -uy * wing
    let ly = ux * wing
    draw.line(P(x1, y1), P(hx + lx, hy + ly), P(hx - lx, hy - ly), close: true, fill: fill, stroke: none)
  }

  (
    u: u, P: P, ln: ln, rect: rect, circ: circ, ell: ell, txt: txt, arrow: arrow,
  )
}
