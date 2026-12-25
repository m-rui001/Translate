// ============================================================
//  《人类基因组》插图 CeTZ 重绘公用工具
//  约定：坐标沿用原图像素（左上原点、y 向下），P() 换算成厘米并翻转 y。
//  每张图先画满幅白色底板固定 canvas 包围盒，避免自动裁切。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

#let ink = rgb("#1a1a1a")
#let gray = rgb("#7f7f7f")
#let lgray = rgb("#c8c8c8")
#let gridc = rgb("#e2e2e2")
#let mblue = rgb("#1f77b4")
#let dred = rgb("#d62728")
#let dblue = rgb("#2c5aa0")
#let green = rgb("#2ca02c")
#let orange = rgb("#ff7f0e")
#let purple = rgb("#8e44ad")
#let teal = rgb("#17becf")
#let yellow = rgb("#f1c40f")

// 按原图像素宽度 wcm 建立像素坐标系工具箱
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
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: mark)
  }
  let arr(a, b, col: ink, t: 0.8pt, scale: 0.45, both: false, dash: none) = {
    let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.8pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let curve(pts, stroke: none, fill: none, close: false, dash: none, mark: none) = {
    if stroke == none { stroke = st(ink, 0.9pt, dash: dash) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close, mark: mark)
  }
  // 文字（CeTZ 0.5.x 需嵌套 text(...)）
  let txt(x, y, body, size: 7.5pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg, font: none) = {
    let c = if font == none {
      text(size: size, fill: fill, weight: weight, style: style, body)
    } else {
      text(size: size, fill: fill, weight: weight, style: style, font: font, body)
    }
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  // 直角坐标轴（带箭头）
  let axis(a, b, col: ink, t: 0.9pt, scale: 0.45) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (end: "stealth", scale: scale, fill: col))
  }
  (
    u: u, P: P, rect: rect, circle: circle, ln: ln, arr: arr,
    pl: pl, curve: curve, txt: txt, axis: axis,
  )
}


// 简化世界地图（手绘多边形，归一化 1000×450 坐标），用于人群地理分布示意图
#let world-pts = (
  ((0,110),(110,60),(260,70),(330,120),(300,170),(240,200),(250,260),(200,280),(160,230),(110,220),(60,180),(10,160)),
  ((330,20),(430,30),(440,90),(380,110),(330,70)),
  ((230,300),(300,280),(330,340),(310,430),(270,450),(240,390)),
  ((470,100),(560,80),(610,110),(580,160),(520,170),(480,150)),
  ((470,190),(560,180),(600,240),(570,340),(520,400),(490,330),(460,260)),
  ((590,80),(760,60),(900,80),(980,140),(940,200),(860,220),(800,260),(740,230),(700,180),(650,200),(600,160),(580,120)),
  ((700,210),(740,210),(730,260)),
  ((800,260),(880,290),(900,320),(840,320),(800,290)),
  ((840,350),(930,340),(960,400),(880,420),(840,380)),
)
#let wmap(k, x0, y0, w, h, stroke: black, fill: none) = {
  let sx = w / 1000.0
  let sy = h / 450.0
  for poly in world-pts {
    let pts = poly.map(p => (x0 + p.at(0) * sx, y0 + p.at(1) * sy))
    k.at("pl")(pts, stroke: stroke, fill: fill, close: true)
  }
}
