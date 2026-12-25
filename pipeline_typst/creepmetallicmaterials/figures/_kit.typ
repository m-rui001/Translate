// ============================================================
//  《金属材料蠕变》插图 CeTZ 重绘公用工具
//  约定：
//   - 所有坐标沿用原图像素坐标（左上原点、y 向下），
//     由 kit() 换算成 CeTZ 厘米坐标并翻转 y 轴。
//   - 每张图先画满幅白色底板，固定 canvas 包围盒，避免自动裁切。
//   - 文字一律用 text(...) 包裹后再交给 draw.content（CeTZ 0.5.x 规则）。
//   - 数据图：先由数据坐标（线性/对数）映射到原图像素，再经 P() 绘制。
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
#let purple = rgb("#9467bd")
#let brown = rgb("#8c564b")
#let pink = rgb("#e377c2")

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
  // 带箭头线段
  let arr(a, b, col: ink, t: 0.8pt, scale: 0.55, both: false, dash: none) = {
    let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  // 折线
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 平滑曲线（Catmull-Rom）
  let curve(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.9pt) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let txt(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg) = {
    let c = text(size: size, fill: fill, weight: weight, style: style, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  // 数据标记：shape = "o"（空心/实心圆）、"x"、"+"; size 为半径像素
  let marker(x, y, shape: "o", r: 2.6, col: ink, fill: none, t: 1.0pt) = {
    if shape == "o" {
      circle(x, y, r, fill: fill, stroke: st(col, t))
    } else if shape == "x" {
      ln((x - r, y - r), (x + r, y + r), stroke: st(col, t))
      ln((x - r, y + r), (x + r, y - r), stroke: st(col, t))
    } else if shape == "+" {
      ln((x - r, y), (x + r, y), stroke: st(col, t))
      ln((x, y - r), (x, y + r), stroke: st(col, t))
    } else if shape == "*" {
      ln((x - r, y - r), (x + r, y + r), stroke: st(col, t))
      ln((x - r, y + r), (x + r, y - r), stroke: st(col, t))
      ln((x - r, y), (x + r, y), stroke: st(col, t))
      ln((x, y - r), (x, y + r), stroke: st(col, t))
    } else if shape == "s" {
      rect(x - r, y - r, x + r, y + r, stroke: st(col, t), fill: fill)
    } else if shape == "d" {
      pl(((x, y - r), (x + r, y), (x, y + r), (x - r, y)), close: true, stroke: st(col, t), fill: fill)
    }
  }
  // 线性/对数映射：数据值 v → 像素坐标
  let lmap(v, vmin, vmax, p0, p1) = {
    p0 + (v - vmin) / (vmax - vmin) * (p1 - p0)
  }
  let lgmap(v, vmin, vmax, p0, p1) = {
    let t = calc.log(v / vmin, base: 10) / calc.log(vmax / vmin, base: 10)
    p0 + t * (p1 - p0)
  }
  (
    u: u, P: P, rect: rect, circle: circle, ln: ln, arr: arr,
    pl: pl, curve: curve, txt: txt, marker: marker, lmap: lmap, lgmap: lgmap,
  )
}

// 坐标轴边框与刻度（matplotlib 风格：封闭框、刻度朝外）
// xt/yt 为 ((数值, 标签), ...) 序列；xlog/ylog 指定对数映射
#let paxes(k, x0, y0, x1, y1, xmin, xmax, ymin, ymax,
           xt: (), yt: (), xlog: false, ylog: false,
           lw: 0.55pt, tick-len: 5, tick-size: 7.6pt, ylw: 0.55pt) = {
  let (ln, txt, lmap, lgmap) = (k.ln, k.txt, k.lmap, k.lgmap)
  let X(v) = if xlog { lgmap(v, xmin, xmax, x0, x1) } else { lmap(v, xmin, xmax, x0, x1) }
  let Y(v) = if ylog { lgmap(v, ymin, ymax, y1, y0) } else { lmap(v, ymin, ymax, y1, y0) }
  // 四条边框
  let _ = ln((x0, y0), (x1, y0), stroke: st(ink, lw))
  let _ = ln((x1, y0), (x1, y1), stroke: st(ink, lw))
  let _ = ln((x0, y1), (x1, y1), stroke: st(ink, lw))
  let _ = ln((x0, y0), (x0, y1), stroke: st(ink, lw))
  // 下轴刻度与标签
  for (v, lab) in xt {
    let px = X(v)
    let _ = ln((px, y1), (px, y1 + tick-len), stroke: st(ink, lw))
    let _ = txt(px, y1 + tick-len + 9, lab, size: tick-size)
  }
  // 左轴刻度与标签
  for (v, lab) in yt {
    let py = Y(v)
    let _ = ln((x0, py), (x0 - tick-len, py), stroke: st(ink, lw))
    let _ = txt(x0 - tick-len - 3.5, py, lab, size: tick-size, anchor: "east")
  }
  (X, Y)
}

// 图例框：items = ((kind, 颜色, 标签), ...)
// kind: "line"/"dash"/"dot"/"dashdot"/"o"/"x"/"s"/"d"/"+"（空心标记）/ "of"（实心圆）
#let legend(k, x0, y0, x1, y1, items, size: 7.2pt, step: none) = {
  let (rect, ln, txt, marker, curve, pl) = (k.rect, k.ln, k.txt, k.marker, k.curve, k.pl)
  rect(x0, y0, x1, y1, fill: white, stroke: st(ink, 0.5pt))
  let n = items.len()
  let pad = 5.0
  let stp = if step == none { (y1 - y0 - 2 * pad) / n } else { step }
  let xs0 = x0 + 6
  let xs1 = x0 + 38
  let xt = x0 + 45
  for (i, it) in items.enumerate() {
    let y = y0 + pad + stp * (i + 0.5)
    let (kind, col, lab) = it
    if kind == "line" {
      ln((xs0, y), (xs1, y), stroke: st(col, 1.0pt))
    } else if kind == "dash" {
      ln((xs0, y), (xs1, y), stroke: st(col, 1.0pt, dash: "dashed"))
    } else if kind == "dot" {
      ln((xs0, y), (xs1, y), stroke: st(col, 1.0pt, dash: "dotted"))
    } else if kind == "dashdot" {
      ln((xs0, y), (xs1, y), stroke: st(col, 1.0pt, dash: "dash-dotted"))
    } else if kind == "of" {
      marker((xs0 + xs1) / 2, y, shape: "o", r: 4.2, col: col, fill: col, t: 1.2pt)
    } else if kind == "tri-up" {
      let cx = (xs0 + xs1) / 2
      pl(((cx, y - 5.5), (cx + 6, y + 4.6), (cx - 6, y + 4.6)), close: true, stroke: st(col, 1.2pt))
    } else if kind == "tri-down" {
      let cx = (xs0 + xs1) / 2
      pl(((cx, y + 5.5), (cx + 6, y - 4.6), (cx - 6, y - 4.6)), close: true, stroke: st(col, 1.2pt))
    } else if kind == "tri-left" {
      let cx = (xs0 + xs1) / 2
      pl(((cx - 5.5, y), (cx + 5, y - 6), (cx + 5, y + 6)), close: true, stroke: st(col, 1.2pt))
    } else if kind == "tri-right" {
      let cx = (xs0 + xs1) / 2
      pl(((cx + 5.5, y), (cx - 5, y - 6), (cx - 5, y + 6)), close: true, stroke: st(col, 1.2pt))
    } else {
      marker((xs0 + xs1) / 2, y, shape: kind, r: 4.2, col: col, t: 1.3pt)
    }
    txt(xt, y, [ #lab ], size: size, anchor: "west")
  }
}
