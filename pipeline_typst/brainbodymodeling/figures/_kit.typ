// ============================================================
//  brainbodymodeling 插图 CeTZ 重绘公用工具
//  约定：
//   - 坐标沿用原图像素坐标（左上原点、y 向下），由 kit 换算并翻转 y 轴；
//   - 每张图先画满幅白色底板固定包围盒，避免 CeTZ 自动裁切造成漂移；
//   - 文字一律写入 text(...) 后再交给 draw.content（CeTZ 0.5.x 规则）；
//   - 所有数据点均由图源逐点量取后手工列入各图 .typ。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let gray = rgb("#666666")
#let lgray = rgb("#b0b0b0")
#let gridc = rgb("#d9d9d9")
// 常用科研绘图色（与原图 matplotlib/MATLAB 默认色系对应）
#let mblue = rgb("#1f77b4")
#let dred = rgb("#d62728")
#let dblue = rgb("#1f4e9c")
#let green = rgb("#2ca02c")
#let orange = rgb("#ff7f0e")
#let yellow = rgb("#bcbd22")
#let purple = rgb("#9467bd")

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
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 平滑折线（Catmull-Rom）
  let curve(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.9pt) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  let txt(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg) = {
    let c = text(size: size, fill: fill, weight: weight, style: style, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  let axis(a, b, col: ink, t: 0.9pt, scale: 0.6) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (end: "stealth", scale: scale, fill: col))
  }
  (
    u: u, P: P, rect: rect, circle: circle, ln: ln, arr: arr,
    pl: pl, curve: curve, txt: txt, axis: axis,
  )
}

// 数据坐标 → 像素坐标的线性映射
#let mapf(x0, y0, x1, y1, xr, yr) = (
  x: (v => x0 + (v - xr.at(0)) / (xr.at(1) - xr.at(0)) * (x1 - x0)),
  y: (v => y1 - (v - yr.at(0)) / (yr.at(1) - yr.at(0)) * (y1 - y0)),
)

// 画一条数据折线（可带圆点标记）；以数组累积 draw 内容，避免嵌套回调丢失
#let dline(k, m, xs, ys, col: mblue, t: 1.1pt, mark: 0pt, dash: none) = {
  let pts = ()
  for i in range(calc.min(xs.len(), ys.len())) { pts.push(((m.x)(xs.at(i)), (m.y)(ys.at(i)))) }
  let out = ()
  out.push((k.pl)(pts, stroke: st(col, t, dash: dash)))
  if mark > 0pt {
    for p in pts { out.push((k.circle)(p.at(0), p.at(1), mark, fill: col, stroke: none)) }
  }
  out.join()
}

// 坐标框、刻度与标题（像素坐标）；返回绘制内容，数据映射由 mapf 单独计算
#let axes(k, x0, y0, x1, y1, xr, yr, xticks: (), yticks: (), xticklabels: none, yticklabels: none, title: "", xlabel: "", ylabel: "", grid: false, tick-len: 6, tick-size: 6pt, label-size: 6.5pt, title-size: 7pt, lw: 0.75pt, xlab-pad: 26, ylab-pad: 34) = {
  let m = mapf(x0, y0, x1, y1, xr, yr)
  let out = ()
  if grid {
    for xt in xticks {
      let px = (m.x)(xt)
      out.push((k.ln)((px, y0), (px, y1), stroke: st(gridc, 0.35pt)))
    }
    for yt in yticks {
      let py = (m.y)(yt)
      out.push((k.ln)((x0, py), (x1, py), stroke: st(gridc, 0.35pt)))
    }
  }
  // 外框与刻度
  out.push((k.rect)(x0, y0, x1, y1, fill: none, stroke: st(ink, lw)))
  for i in range(xticks.len()) {
    let xt = xticks.at(i)
    let px = (m.x)(xt)
    out.push((k.ln)((px, y1), (px, y1 + tick-len), stroke: st(ink, lw)))
    if i < xticks.len() - 1 or xticklabels != none {
      out.push((k.ln)((px, y0), (px, y0 + tick-len), stroke: st(ink, lw)))
    }
    let lab = if xticklabels == none { str(xt) } else { xticklabels.at(i) }
    if lab != "" { out.push((k.txt)(px, y1 + tick-len + 8, lab, size: tick-size)) }
  }
  for i in range(yticks.len()) {
    let yt = yticks.at(i)
    let py = (m.y)(yt)
    out.push((k.ln)((x0 - tick-len, py), (x0, py), stroke: st(ink, lw)))
    out.push((k.ln)((x1, py), (x1 + tick-len, py), stroke: st(ink, lw)))
    let lab = if yticklabels == none { str(yt) } else { yticklabels.at(i) }
    if lab != "" { out.push((k.txt)(x0 - tick-len - 4, py, lab, size: tick-size, anchor: "east")) }
  }
  if title != "" { out.push((k.txt)((x0 + x1) / 2, y0 - 20, title, size: title-size, weight: "bold")) }
  if xlabel != "" { out.push((k.txt)((x0 + x1) / 2, y1 + xlab-pad, xlabel, size: label-size)) }
  if ylabel != "" { out.push((k.txt)(x0 - ylab-pad, (y0 + y1) / 2, ylabel, size: label-size, angle: -90deg)) }
  out.join()
}

// 图例（按原图位置与配色）；以数组累积 draw 内容
#let legend(k, x, y, items, size: 5.8pt, gap: 13) = {
  let yy = y
  let out = ()
  for it in items {
    let (name, col) = it
    out.push((k.ln)((x, yy), (x + 20, yy), stroke: st(col, 0.9pt)))
    out.push((k.circle)(x + 10, yy, 2.2, fill: col, stroke: none))
    out.push((k.txt)(x + 25, yy, name, size: size, anchor: "west"))
    yy += gap
  }
  out.join()
}

// MATLAB 默认配色：精度 0/1/2 分别对应蓝、橙、黄
#let mb = rgb("#0072bd")
#let mo = rgb("#d95319")
#let my = rgb("#edb120")

// 椭圆弧折线（角度为屏幕坐标角度，y 向下）；返回 draw.line 内容
#let ellarc(k, cx, cy, rx, ry, t0, t1, stroke: st(ink, 0.9pt), mark: none, n: 60) = {
  let pts = ()
  for i in range(n + 1) {
    let t = (t0 + (t1 - t0) * i / n) * 1deg
    pts.push((k.P)(cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
  }
  draw.line(..pts, stroke: stroke, mark: mark)
}

// 完整椭圆折线（闭合），返回 draw.line 内容
#let ell(k, cx, cy, rx, ry, stroke: st(ink, 0.9pt), fill: none, n: 72) = {
  let pts = ()
  for i in range(n) {
    let t = (i / n) * 360deg
    pts.push((k.P)(cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
  }
  draw.line(..pts, stroke: stroke, fill: fill, close: true)
}
