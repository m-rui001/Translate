// ============================================================
//  Food Economics 插图 CeTZ 公用工具
//  约定：坐标沿用原图像素坐标（左上原点、y 向下），由 kit 换算为 cm 并翻转 y 轴。
//  每张图先画白色满幅底板固定包围盒，避免 CeTZ 自动裁切导致坐标漂移。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")
#let gray = rgb("#8a8a8a")
#let lgray = rgb("#b9b9b9")
#let gridc = rgb("#dcdcdc")
#let blue = rgb("#3b6ea5")

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

#let kit(wpx, hpx, wcm: 14.0) = {
  let u = wcm / wpx
  let P(x, y) = (x * u, -y * u)
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }
  let circle(x, y, r, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  let ln(a, b, col: ink, t: 0.8pt, dash: none) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash))
  }
  // 带箭头线段
  let arr(a, b, col: ink, t: 0.8pt, scale: 0.5, both: false, dash: none) = {
    let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  // 折线
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.8pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 平滑曲线（Catmull-Rom）
  let curve(pts, col: ink, t: 1.2pt, fill: none, close: false, dash: none) = {
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(col, t, dash: dash), fill: fill, close: close)
  }
  // 实心/空心圆点
  let dot(x, y, r: 5, fill: ink, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  // 文字：anchor 可用 "center"/"north-west"/"south"/"west"/"east" 等；w 为可选的摆字宽度（像素）
  let txt(x, y, body, size: 9pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg, w: none, align: "left") = {
    let c = text(size: size, fill: fill, weight: weight, style: style, body)
    if w != none { c = block(width: w * u * 1cm, align: align, c) }
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  (u: u, P: P, rect: rect, circle: circle, ln: ln, arr: arr, pl: pl, curve: curve, dot: dot, txt: txt)
}
