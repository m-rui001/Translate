// =====================================================================
//  粒子加速器（particleaccelerators）第 11–14 章插图 CeTZ 公用工具
//  - 坐标沿用原图像素（左上原点、y 向下），P(x, y) 换算并翻转 y 轴
//  - 每张图先画满幅白色底板，固定 canvas 包围盒（防止自动裁切）
//  - 文字一律包在 text(...) 中再交给 draw.content（CeTZ 0.5.x 规则）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")
#let gray = rgb("#777777")
#let lgray = rgb("#b8b8b8")
#let mblue = rgb("#1f3d99")
#let dred = rgb("#d62728")
#let dgreen = rgb("#1a8a3a")
#let orange = rgb("#e07b00")

#let st(c, t, dash: none) = {
  if dash == none { (paint: c, thickness: t) } else { (paint: c, thickness: t, dash: dash) }
}

// 按原图像素尺寸 wpx×hpx、成品宽 wcm 建立像素坐标工具箱
#let kit(wpx, hpx, wcm: 14.0) = {
  let u = wcm / wpx
  let P(x, y) = (x * u, -y * u)
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }
  let circle(cx, cy, r, fill: none, stroke: none) = {
    draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: stroke)
  }
  let ln(a, b, stroke: none, mark: none, dash: none) = {
    if stroke == none { stroke = st(ink, 0.6pt, dash: dash) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: mark)
  }
  let arr(a, b, col: ink, t: 0.7pt, scale: 0.5, both: false, dash: none) = {
    let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 平滑曲线（Catmull-Rom 样条）
  let curve(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.9pt) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let amap = ("left": "west", "right": "east", "left + top": "north-west", "right + top": "north-east", "left + bottom": "south-west", "right + bottom": "south-east")
  let txt(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular", angle: 0deg) = {
    let b = if type(body) == str or type(body) == content { body } else { str(body) }
    let c = text(size: size, fill: fill, weight: weight, b)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    let a = if anchor in amap { amap.at(anchor) } else { anchor }
    draw.content(P(x, y), anchor: a, c)
  }
  // 多行等宽文本（模拟 MAD-X 输出），lh 为行距像素
  let mono(x, y, lines, size: 7pt, lh: 10, fill: ink, font: "DejaVu Sans Mono", anchor: "north-west") = {
    let n = 0
    for line in lines {
      draw.content(P(x, y + n * lh), anchor: anchor, text(font: font, size: size, fill: fill, line))
      n += 1
    }
  }
  (u: u, w: wcm, h: hpx * u, P: P, rect: rect, circle: circle, ln: ln, arr: arr, pl: pl, curve: curve, txt: txt, mono: mono)
}
