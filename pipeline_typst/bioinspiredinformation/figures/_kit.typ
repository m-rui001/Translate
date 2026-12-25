// ============================================================
//  bioinspiredinformation 插图 CeTZ 重绘公用工具
//  约定：
//   - 坐标沿用原图像素坐标（左上原点、y 向下），P(x,y) 换算成 CeTZ 坐标并翻转 y 轴。
//   - 每张图先画满幅白色底板固定包围盒。
//   - 文字用 text(...) 包裹后交给 draw.content。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let gray = rgb("#808080")
#let lgray = rgb("#b4b4b4")
#let gridc = rgb("#d8d8d8")
#let mblue = rgb("#1f77b4")
#let dred = rgb("#d62728")
#let dblue = rgb("#1f4e9c")
#let green = rgb("#2ca02c")
#let orange = rgb("#ff7f0e")
#let teal = rgb("#17becf")
#let purple = rgb("#8c6bb1")

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

// 按原图宽高（px）和输出宽度 wcm 建立页面与坐标助手
#let kit(wpx, hpx, wcm: 14.0) = {
  let u = wcm / wpx
  let P(x, y) = (x * u, -y * u)
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }
  let circle(x, y, r, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  let ellipse(x, y, rx, ry, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
  }
  let ln(a, b, stroke: none, mark: none, dash: none) = {
    if stroke == none { stroke = st(ink, 0.6pt, dash: dash) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: mark)
  }
  // 带箭头线段（默认 stealth 箭头）
  let arr(a, b, col: ink, t: 0.8pt, scale: 0.55, both: false, dash: none) = {
    let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  // 折线
  let pl(pts, stroke: none, fill: none, close: false, dash: none, mark: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    if mark == none { draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close) }
    else { draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close, mark: mark) }
  }
  // 平滑折线（Catmull-Rom）
  let curve(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.9pt) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let txt(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg, font: none) = {
    let c = if font == none { text(size: size, fill: fill, weight: weight, style: style, body) } else { text(size: size, fill: fill, weight: weight, style: style, font: font, body) }
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  // 直角坐标轴（末端箭头）
  let axis(a, b, col: ink, t: 0.9pt, scale: 0.6) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (end: "stealth", scale: scale, fill: col))
  }
  // 三次贝塞尔
  // 平滑曲线（原 bez 仅供 1–2 控制点的贝塞尔；统一改用 Catmull-Rom 平滑）
  let bez(pts, stroke: none, fill: none, close: false, mark: none) = {
    if mark == none { draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close) }
    else { draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close, mark: mark) }
  }
  (
    u: u, P: P, rect: rect, circle: circle, ellipse: ellipse, ln: ln, arr: arr,
    pl: pl, curve: curve, bez: bez, txt: txt, axis: axis,
  )
}
