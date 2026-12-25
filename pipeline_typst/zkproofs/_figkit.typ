// ============================================================
//  zkproofs 插图 CeTZ 重绘公用工具
//  约定：坐标沿用原图像素坐标（左上原点、y 向下），P 负责换算并翻转 y 轴；
//  每张图先铺满幅白色底板，固定包围盒，避免自动裁切。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")
#let blue = rgb("#3b6fb5")
#let lblue = rgb("#dce9f8")
#let red = rgb("#d62728")
#let purple = rgb("#7b2c8f")
#let lpurple = rgb("#eadcf3")
#let cyan = rgb("#b9dcf2")
#let gray = rgb("#888888")
#let lgray = rgb("#e8e8e8")
#let orange = rgb("#f6d39b")
#let gridc = rgb("#555555")

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

// 按原图像素尺寸建立坐标工具箱；wcm 为成品宽度（cm）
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
    draw.ellipse(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
  }
  let ln(a, b, stroke: none, mark: none, dash: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: mark)
  }
  // 带箭头线段（默认 stealth 箭头）
  let arr(a, b, col: ink, t: 0.7pt, scale: 0.45, both: false, dash: none) = {
    let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let curve(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.8pt) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let txt(x, y, body, size: 9pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg) = {
    let c = text(size: size, fill: fill, weight: weight, style: style, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  (
    u: u, P: P, rect: rect, circle: circle, ellipse: ellipse, ln: ln, arr: arr,
    pl: pl, curve: curve, txt: txt,
  )
}
