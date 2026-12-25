// ============================================================
//  气候变化插图 CeTZ 重绘公用工具
//  约定：
//   - 所有坐标沿用原图像素坐标（左上原点、y 向下），
//     由 kit(u) 换算成 CeTZ 厘米坐标并翻转 y 轴。
//   - 每张图先画满幅白色底板，固定 canvas 包围盒，避免自动裁切。
//   - 文字一律用 text(...) 包裹后再交给 draw.content（CeTZ 0.5.x 规则）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let gray = rgb("#808080")
#let lgray = rgb("#b0b0b0")
#let gridc = rgb("#d9d9d9")
// matplotlib 常用色
#let mblue = rgb("#1f77b4")
#let dred = rgb("#d62728")
#let dblue = rgb("#1f4e9c")
#let green = rgb("#2ca02c")
#let orange = rgb("#ff7f0e")

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

// 按原图像素宽度 wcm 建立页面并生成像素坐标工具箱
#let kit(wpx, hpx, wcm: 14.0) = {
  let u = wcm / wpx
  let P(x, y) = (x * u, -y * u)
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }
  let circle(x, y, r, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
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
  let pl(pts, stroke: auto, fill: none, close: false, dash: none) = {
    if stroke == auto { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 平滑折线（Catmull-Rom）
  let curve(pts, stroke: auto, fill: none, close: false) = {
    if stroke == auto { stroke = st(ink, 0.9pt) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let txt(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg) = {
    let c = text(size: size, fill: fill, weight: weight, style: style, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  // 轴：从 (ax,ay) 到 (bx,by) 的直角坐标轴示意，带末端箭头
  let axis(a, b, col: ink, t: 0.9pt, scale: 0.6) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (end: "stealth", scale: scale, fill: col))
  }
  // 多边形/闭合填充
  let poly(pts, fill: none, stroke: none, close: true) = {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 椭圆（像素半轴 rx, ry）
  let ellipse(cx, cy, rx, ry, fill: none, stroke: none) = {
    // 以 96 点折线逼近椭圆（CeTZ 0.5.3 无 draw.ellipse）
    let pts = ()
    for i in range(96) {
      let a = i * 2 * calc.pi / 96
      pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: stroke, close: true)
  }
  // 实心圆点
  let dot(x, y, r, fill: ink) = { draw.circle(P(x, y), radius: r * u, fill: fill, stroke: none) }
  // 多行文字：按行数组逐行绘制
  let lines(x, y, rows, size: 8pt, fill: ink, anchor: "center", lh: 1.25) = {
    let n = rows.len()
    for i in range(n) {
      let dy = (i - (n - 1) / 2) * size * lh
      draw.content(P(x, y + dy * 2.66), anchor: anchor, text(size: size, fill: fill, rows.at(i)))
    }
  }
  (
    u: u, P: P, rect: rect, circle: circle, ln: ln, arr: arr,
    pl: pl, curve: curve, txt: txt, axis: axis, poly: poly, ellipse: ellipse, dot: dot, lines: lines,
  )
}
