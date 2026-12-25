// ============================================================
//  cellmolecular 第 3 部分插图 CeTZ 重绘公用工具（part3 专用，避免与其他分片冲突）
//  约定：
//   - 坐标沿用原图像素坐标（左上原点、y 向下），P(x,y) 自动换算并翻转 y 轴。
//   - 每张图先画满幅白色底板，固定 canvas 包围盒。
//   - 文字用 text(...) 包裹后交给 draw.content（CeTZ 0.5.x 规则）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")
#let gray = rgb("#808080")
#let lgray = rgb("#c8c8c8")
#let dgray = rgb("#4d4d4d")
#let red = rgb("#d62728")
#let blue = rgb("#1f4e9c")
#let green = rgb("#2ca02c")
#let orange = rgb("#e67e22")
#let purple = rgb("#6a3d9a")
#let yellow = rgb("#f5e642")
#let cyan = rgb("#1fb5c4")

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

// 建立像素坐标工具箱；wcm 为页面宽度（cm）
#let kit(wpx, hpx, wcm: 14.0) = {
  let u = wcm / wpx
  let P(x, y) = (x * u, -y * u)
  // 矩形（x0,y0 左上；x1,y1 右下）
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }
  let ellipse(x, y, rx, ry, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
  }
  let circle(x, y, r, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  // 线段：a/b 为 (x,y) 像素点
  let ln(a, b, stroke: none, mark: none, dash: none) = {
    if stroke == none { stroke = st(ink, 0.6pt, dash: dash) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: mark)
  }
  // 带箭头线段
  let arr(a, b, col: ink, t: 0.8pt, scale: 0.5, both: false, dash: none) = {
    let m = if both {
      (start: "stealth", end: "stealth", scale: scale, fill: col)
    } else {
      (end: "stealth", scale: scale, fill: col)
    }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  // 折线 / 多边形
  let poly(pts, stroke: none, fill: none, close: false, dash: none, t: 0.7pt, mark: none) = {
    if stroke == none { stroke = st(ink, t, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close, mark: mark)
  }
  // 平滑曲线（Catmull-Rom）
  let curve(pts, stroke: none, fill: none, close: false, t: 0.9pt, mark: none) = {
    if stroke == none { stroke = st(ink, t) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close, mark: mark)
  }
  // 文字：body 为 content 或字符串
  let txt(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg, width: none) = {
    let c = if width == none {
      text(size: size, fill: fill, weight: weight, style: style, body)
    } else {
      block(width: width * u * 1cm, text(size: size, fill: fill, weight: weight, style: style, body))
    }
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  (
    u: u, P: P, rect: rect, ellipse: ellipse, circle: circle, ln: ln, arr: arr,
    poly: poly, curve: curve, txt: txt,
  )
}
