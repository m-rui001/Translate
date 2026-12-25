// ============================================================
//  贝叶斯认知模型 —— 插图 CeTZ 重绘公用工具
//  约定：坐标沿用原图像素坐标（左上原点、y 向下），由 kit() 换算；
//  每张图先画满幅白色底板固定包围盒；文字用 text(...) 包裹。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let gray = rgb("#808080")
#let lgray = rgb("#b8b8b8")
#let gridc = rgb("#d9d9d9")
#let mblue = rgb("#1f77b4")
#let dred = rgb("#d62728")
#let mgreen = rgb("#2ca02c")
#let morange = rgb("#ff7f0e")
#let mpurple = rgb("#9467bd")
#let mteal = rgb("#17becf")
#let mgray = rgb("#7f7f7f")

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

#let kit(wpx, hpx, wcm: 14.0) = {
  let u = wcm / wpx
  let P(x, y) = (x * u, -y * u)
  let mkwcm(v) = v * u * 1cm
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
  let arr(a, b, col: ink, t: 0.8pt, scale: 0.5, both: false, dash: none) = {
    let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let curve(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.9pt, dash: dash) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let polygon(pts, fill: none, stroke: none) = {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: true)
  }
  let txt(x, y, body, size: 7pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg) = {
    let c = text(size: size, fill: fill, weight: weight, style: style, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  // 数学/普通文本简写
  let mt(x, y, body, size: 7pt, fill: ink, anchor: "center") = {
    txt(x, y, $#body$, size: size, fill: fill, anchor: anchor)
  }
  let axis(a, b, col: ink, t: 0.8pt, scale: 0.5) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (end: "stealth", scale: scale, fill: col))
  }
  // 白色满幅底板
  let bg(w: wpx, h: hpx) = {
    draw.rect(P(0, 0), P(w, h), fill: white, stroke: none)
  }
  // 数据折线：直接给像素坐标数组
  let data(pts, col: ink, t: 0.7pt, dash: none, wall: none) = {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(col, t, dash: dash))
  }
  (
    u: u, P: P, mkwcm: mkwcm, rect: rect, circle: circle, ellipse: ellipse,
    ln: ln, arr: arr, pl: pl, curve: curve, polygon: polygon,
    txt: txt, mt: mt, axis: axis, bg: bg, data: data,
  )
}

// 常用派生：页面尺寸 + 标题栏/面板标签
#let pageset(K, wcm: 14.0, wpx: 1040, hpx: 700, fs: 7pt) = {
  // 返回 (page-width, page-height) 供调用方 set page
}
