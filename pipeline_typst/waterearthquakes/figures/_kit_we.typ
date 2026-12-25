// =====================================================================
//  waterearthquakes 插图 CeTZ 重绘公用工具
//  坐标沿用原图像素坐标（左上原点、y 向下），统一换算为厘米并翻转 y。
//  每张图先铺白色满幅底板，固定 canvas 包围盒，避免自动裁切。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#161616")
#let gray = rgb("#777777")
#let lgray = rgb("#c8c8c8")
#let gridc = rgb("#dcdcdc")
#let mblue = rgb("#1f77b4")
#let dblue = rgb("#1f4e9c")
#let dred = rgb("#d62728")
#let green = rgb("#2ca02c")
#let orange = rgb("#ff7f0e")
#let ocher = rgb("#d4a017")
#let sand = rgb("#f2e3b3")
#let waterc = rgb("#dcecf5")
#let rockc = rgb("#c9c2b6")

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

// 按原图像素宽度 wcm 建立工具箱
#let kit(wpx, hpx, wcm: 14.0) = {
  let u = wcm / wpx
  let P(x, y) = (x * u, -y * u)
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }
  let circle(x, y, r, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  let ln(a, b, stroke: none, mark: none) = {
    if stroke == none { stroke = st(ink, 0.7pt) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: mark)
  }
  // 带箭头线段
  let arr(a, b, col: ink, t: 0.7pt, scale: 0.45, both: false, dash: none) = {
    let m = if both {
      (start: "stealth", end: "stealth", scale: scale, fill: col)
    } else {
      (end: "stealth", scale: scale, fill: col)
    }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  // 折线/闭合多边形
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 平滑曲线
  let curve(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.9pt) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 文本
  let txt(x, y, body, size: 7pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg) = {
    let c = text(size: size, fill: fill, weight: weight, style: style, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  // 坐标轴（带箭头）
  let axis(a, b, col: ink, t: 0.7pt, scale: 0.4) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (end: "stealth", scale: scale, fill: col))
  }
  (
    u: u, P: P, rect: rect, circle: circle, ln: ln, arr: arr,
    pl: pl, curve: curve, txt: txt, axis: axis,
  )
}

// 常用画框：带刻度矩形坐标框
#let frame(rect, x0, y0, x1, y1, stroke: st(ink, 0.6pt)) = {
  rect(x0, y0, x1, y1, stroke: stroke)
}
