// ============================================================
//  《元分析导论》插图重绘公用工具（CeTZ 0.5.3）
//  约定：
//   - 坐标沿用原图像素坐标（左上原点、y 向下），由 kit 换算为
//     CeTZ 厘米坐标并翻转 y 轴，便于逐点对照原图。
//   - 每张图先画满幅白色底板固定 canvas 包围盒，避免自动裁切。
//   - CeTZ 0.5.x 中 draw.content 的文字样式须写进嵌套 text(...)。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let gray = rgb("#808080")
#let lgray = rgb("#b8b8b8")
#let gridc = rgb("#e2e2e2")
#let blue = rgb("#2f6fb5")
#let mblue = rgb("#1f77b4")
#let dred = rgb("#d62728")
#let green = rgb("#2ca02c")
#let orange = rgb("#ff7f0e")
#let red = rgb("#e02020")
#let col-green = rgb("#3cb44b")
#let col-yellow = rgb("#ffe119")
#let col-red = rgb("#e60000")
#let col-lgreen = rgb("#8fd694")
#let col-lyellow = rgb("#f7f26c")

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

// 按原图像素宽度 wcm、像素尺寸 wpx×hpx 生成工具箱
#let kit(wpx, hpx, wcm: 14.0, font: "Arial") = {
  let u = wcm / wpx
  let P(x, y) = (x * u, -y * u)
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }
  let circle(x, y, r, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  let dot(x, y, r, fill: ink, stroke: none) = {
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
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 平滑折线（Catmull-Rom）
  let curve(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.9pt) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 多边形（填充 / 描边）
  let poly(pts, fill: none, stroke: none) = {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: stroke, close: true)
  }
  // 文字：anchor 为 west/east/center/north/south 等
  let txt(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg, font: font) = {
    let c = text(size: size, fill: fill, weight: weight, style: style, font: font, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  // 细虚线 / 点线
  let vline(x, y0, y1, col: ink, t: 0.6pt, dash: none) = {
    draw.line(P(x, y0), P(x, y1), stroke: st(col, t, dash: dash))
  }
  let hline(x0, x1, y, col: ink, t: 0.6pt, dash: none) = {
    draw.line(P(x0, y), P(x1, y), stroke: st(col, t, dash: dash))
  }
  (
    u: u, P: P, rect: rect, circle: circle, dot: dot, ln: ln, arr: arr,
    pl: pl, curve: curve, poly: poly, txt: txt, vline: vline, hline: hline,
  )
}
