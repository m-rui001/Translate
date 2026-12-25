// =====================================================================
// plastonconcept 第 8/9 章图组专用绘图辅助（PlastonP2R2）
// 坐标一律采用原图像素（左上原点、y 向下），P() 负责换算到 CeTZ 画布。
// 统一使用 cetz 0.5.3；字体默认 Arial（原图多为无衬线科研图）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let p2-kit(W, H, wcm: 14.0, font: "Arial") = {
  let u = wcm / W
  let P(x, y) = (x * u, -y * u)

  // 折线 / 闭合多边形
  let ln(pts, stroke: black + 0.7pt, fill: none, close: false) = {
    if close or fill != none {
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, stroke: stroke, fill: fill)
    } else {
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
    }
  }

  // 矩形（左上 + 右下）
  let rect(x0, y0, x1, y1, fill: none, stroke: black + 0.7pt, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }

  // 圆 / 椭圆
  let circ(x, y, r, fill: none, stroke: black + 0.7pt) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  let ell(x, y, rx, ry, fill: none, stroke: black + 0.7pt) = {
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
  }

  // 文本：body 支持 Typst 标记与数学公式；halo 为白色光晕半径（画布单位，0 表示不画）
  let txt(x, y, body, size: 8pt, fill: black, anchor: "center", weight: "regular", style: "normal", rot: 0deg, font: font, halo: 0) = {
    let mk(f) = box(rotate(rot, reflow: true, text(font: font, size: size, fill: f, weight: weight, style: style, lang: "en")[#body]))
    let base = P(x, y)
    if halo != 0 {
      for (dx, dy) in ((1, 0), (-1, 0), (0, 1), (0, -1), (0.7, 0.7), (-0.7, 0.7), (0.7, -0.7), (-0.7, -0.7)) {
        draw.content((base.at(0) + dx * halo, base.at(1) + dy * halo), mk(white), anchor: anchor)
      }
    }
    draw.content(base, mk(fill), anchor: anchor)
  }

  // 箭头（直线段 + 实心三角头；head/wing 为像素长度）
  let arrow(a, b, stroke: black + 0.9pt, fill: black, head: 10, wing: 5) = {
    let (x0, y0) = (a.at(0), a.at(1))
    let (x1, y1) = (b.at(0), b.at(1))
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    draw.line(P(x0, y0), P(x1 - ux * head * 0.9, y1 - uy * head * 0.9), stroke: stroke)
    let hx = x1 - ux * head
    let hy = y1 - uy * head
    let lx = -uy * wing
    let ly = ux * wing
    draw.line(P(x1, y1), P(hx + lx, hy + ly), P(hx - lx, hy - ly), close: true, fill: fill, stroke: none)
  }

  // 数据点标记：circle / square / triangle / dtriangle / diamond / hex / cross
  let marker(kind, x, y, r: 4.5, fill: black, stroke: black + 0.9pt) = {
    let k = kind
    if k == "circle" {
      draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
    } else if k == "square" {
      draw.rect(P(x - r, y - r), P(x + r, y + r), fill: fill, stroke: stroke)
    } else if k == "triangle" {
      draw.line(P(x, y - r * 1.15), P(x - r, y + r * 0.8), P(x + r, y + r * 0.8), close: true, fill: fill, stroke: stroke)
    } else if k == "dtriangle" {
      draw.line(P(x, y + r * 1.15), P(x - r, y - r * 0.8), P(x + r, y - r * 0.8), close: true, fill: fill, stroke: stroke)
    } else if k == "diamond" {
      draw.line(P(x, y - r * 1.3), P(x + r, y), P(x, y + r * 1.3), P(x - r, y), close: true, fill: fill, stroke: stroke)
    } else if k == "hex" {
      draw.line(
        P(x + r, y), P(x + r * 0.5, y + r * 0.87), P(x - r * 0.5, y + r * 0.87),
        P(x - r, y), P(x - r * 0.5, y - r * 0.87), P(x + r * 0.5, y - r * 0.87),
        close: true, fill: fill, stroke: stroke,
      )
    } else if k == "cross" {
      draw.line(P(x - r, y - r), P(x + r, y + r), stroke: stroke)
      draw.line(P(x - r, y + r), P(x + r, y - r), stroke: stroke)
    }
  }

  // 误差棒（带两端小横帽）
  let err(x, y0, y1, cap: 4, stroke: black + 0.7pt) = {
    draw.line(P(x, y0), P(x, y1), stroke: stroke)
    draw.line(P(x - cap, y0), P(x + cap, y0), stroke: stroke)
    draw.line(P(x - cap, y1), P(x + cap, y1), stroke: stroke)
  }

  (
    u: u, P: P, ln: ln, rect: rect, circ: circ, ell: ell, txt: txt, arrow: arrow,
    marker: marker, err: err,
  )
}
