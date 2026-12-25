// =====================================================================
// 心血管生理学 · 心电图插图共享绘图工具（CeTZ）
// 所有坐标沿用原图像素坐标系（左上原点、y 向下），经 P() 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 像素 → cm 坐标（canvas 默认单位 cm）
#let P(u, x, y) = (x * u, -y * u)

// 像素长度 → 磅值（供线宽/字号使用；1 cm = 28.3465 pt）
#let pxpt(u, n) = n * u * 28.3465pt

// 心电图网格：先画细格（1 mm），再画粗格（5 mm）
#let ecg-grid(u, x0, x1, y0, y1, major, minor: auto,
              minor-col: luma(224), major-col: luma(186),
              minor-w: 0.65, major-w: 1.25) = {
  let m = if minor == auto { major / 5 } else { minor }
  let nx = calc.ceil((x1 - x0) / m)
  let ny = calc.ceil((y1 - y0) / m)
  for i in range(nx + 1) {
    let x = x0 + i * m
    if x <= x1 + 0.01 {
      draw.line(P(u, x, y0), P(u, x, y1), stroke: (paint: minor-col, thickness: pxpt(u, minor-w)))
    }
  }
  for i in range(ny + 1) {
    let y = y0 + i * m
    if y <= y1 + 0.01 {
      draw.line(P(u, x0, y), P(u, x1, y), stroke: (paint: minor-col, thickness: pxpt(u, minor-w)))
    }
  }
  let kx = calc.ceil((x1 - x0) / major)
  let ky = calc.ceil((y1 - y0) / major)
  for i in range(kx + 1) {
    let x = x0 + i * major
    if x <= x1 + 0.01 {
      draw.line(P(u, x, y0), P(u, x, y1), stroke: (paint: major-col, thickness: pxpt(u, major-w)))
    }
  }
  for i in range(ky + 1) {
    let y = y0 + i * major
    if y <= y1 + 0.01 {
      draw.line(P(u, x0, y), P(u, x1, y), stroke: (paint: major-col, thickness: pxpt(u, major-w)))
    }
  }
}

// 折线波形：points 为 (x, y) 像素点数组
#let ecg-line(u, points, color: black, width: 2.0, closed: false) = {
  let pts = points.map(p => P(u, p.at(0), p.at(1)))
  if pts.len() >= 2 {
    draw.line(..pts, stroke: (paint: color, thickness: pxpt(u, width)), close: closed)
  }
}

// 文字：size_px 为原图字高（像素）
#let ecg-text(u, x, y, size_px, body,
              weight: "regular", style: "normal", fill: black,
              anchor: "center", font: ("Arial", "Noto Sans SC")) = {
  draw.content(P(u, x, y),
    text(font: font, size: pxpt(u, size_px), weight: weight, style: style, fill: fill, body),
    anchor: anchor)
}

// 直线箭头（主杆 + 两条箭翼），坐标为像素
#let ecg-arrow(u, x0, y0, x1, y1, color: black, width: 1.8, head: 14, angle: 26deg, filled: false) = {
  let dx = x1 - x0
  let dy = -(y1 - y0) // canvas y 向上
  let len = calc.sqrt(dx * dx + dy * dy)
  if len > 0.01 {
    let ang = calc.atan2(dy, dx)
    draw.line(P(u, x0, y0), P(u, x1, y1), stroke: (paint: color, thickness: pxpt(u, width)))
    let a1 = ang + angle
    let a2 = ang - angle
    let hx1 = x1 - head * calc.cos(a1)
    let hy1 = y1 + head * calc.sin(a1)
    let hx2 = x1 - head * calc.cos(a2)
    let hy2 = y1 + head * calc.sin(a2)
    if filled {
      draw.line(P(u, x1, y1), P(u, hx1, hy1), P(u, hx2, hy2), close: true,
                fill: color, stroke: (paint: color, thickness: pxpt(u, width * 0.6)))
    } else {
      draw.line(P(u, hx1, hy1), P(u, x1, y1), P(u, hx2, hy2),
                stroke: (paint: color, thickness: pxpt(u, width)))
    }
  }
}

// 实心/空心圆点
#let ecg-dot(u, x, y, r, fill: black, stroke: none) = {
  draw.circle(P(u, x, y), radius: r * u, fill: fill, stroke: stroke)
}
