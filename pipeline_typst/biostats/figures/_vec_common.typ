// ===== biostats ch00–ch04 位图重绘通用辅助 =====
// 约定：所有坐标沿用原图像素坐标（左上角为原点、y 轴向下），
// 由 P(x, y) = (x*u, -y*u) 映射到 CeTZ 坐标；u 为每像素对应的厘米数。
#import "@preview/cetz:0.5.3": canvas, draw

// 新建一幅独立画布：w、h 为原图像素宽高，u 为每像素厘米数
#let fig(w, h, u, body, font: ("Arial", "Noto Sans SC"), size: 7pt) = {
  set page(width: w * u * 1cm, height: h * u * 1cm, margin: 0pt)
  set text(font: font, size: size, lang: "zh", region: "cn")
  context canvas({
    let P(x, y) = (x * u, -y * u)
    // 白色满幅底板：固定 bbox，防止 CeTZ 按内容自动裁切造成坐标漂移
    draw.rect(P(0, 0), P(w, h), fill: white, stroke: none)
    body(P)
  })
}

// 文本：anchor 取 "start" / "center" / "end"，rot 为旋转角（度）
#let t(P, x, y, s, size: 7pt, fill: black, anchor: "start", rot: 0deg, weight: "regular", style: "normal") = {
  let a = if anchor == "center" { "center" } else if anchor == "end" { "east" } else { "west" }
  draw.content(P(x, y), anchor: a, text(size: size, fill: fill, weight: weight, style: style, rotate(rot, reflow: true, s)))
}

// 折线/多边形（closed 时可填充）
#let ln(P, pts, paint: black, sw: 0.6pt, closed: false, fill: none, dash: none) = {
  let q = pts.map(((x, y)) => P(x, y))
  let st = if paint == none { none } else { (paint: paint, thickness: sw, cap: "round", join: "round", dash: dash) }
  draw.line(..q, closed: closed, fill: fill, stroke: st)
}

// 直线段
#let seg(P, x0, y0, x1, y1, paint: black, sw: 0.6pt, dash: none) = {
  let st = if paint == none { none } else { (paint: paint, thickness: sw, dash: dash) }
  draw.line(P(x0, y0), P(x1, y1), stroke: st)
}

// 矩形（x0<x1, y0<y1，屏幕坐标）
#let box(P, x0, y0, x1, y1, fill: none, paint: none, sw: 0.6pt, radius: 0pt, dash: none) = {
  let st = if paint == none { none } else { (paint: paint, thickness: sw, dash: dash) }
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st, radius: radius)
}

// 圆
#let cr(P, cx, cy, r, fill: none, paint: none, sw: 0.6pt, dash: none) = {
  let st = if paint == none { none } else { (paint: paint, thickness: sw, dash: dash) }
  draw.circle(P(cx, cy), radius: r, fill: fill, stroke: st)
}

// ggplot 风格面板：灰色底 + 白色主网格线
#let gpanel(P, x0, y0, x1, y1, xg: (), yg: (), bg: rgb("#EBEBEB"), gc: white, gw: 0.55pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: bg, stroke: none)
  for x in xg { draw.line(P(x, y0), P(x, y1), stroke: (paint: gc, thickness: gw)) }
  for y in yg { draw.line(P(x0, y), P(x1, y), stroke: (paint: gc, thickness: gw)) }
}

// base-R 风格面板：白底 + 黑色边框
#let bpanel(P, x0, y0, x1, y1, bg: white, paint: black, sw: 0.7pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: bg, stroke: (paint: paint, thickness: sw))
}

// 直方图柱：bins 为 (x0, x1, height) 三元组列表，基线 ybase，峰值像素 ytop（高度归一化到 [0,1]）
#let hists(P, bins, ybase, ytop, fill: rgb("#B05CE6"), paint: none, sw: 0.4pt) = {
  let st = if paint == none { none } else { (paint: paint, thickness: sw) }
  for (xa, xb, h) in bins {
    let yy = ybase - h * (ybase - ytop)
    if yy < ybase { draw.rect(P(xa, yy), P(xb, ybase), fill: fill, stroke: st) }
  }
}

// 等宽分箱直方图：heights 为每箱高度（0~1），xs 为箱边界（长度 len+1）
#let hbins(P, xs, heights, ybase, ytop, fill: rgb("#B05CE6"), gap: 0pt) = {
  for i in range(heights.len()) {
    let h = heights.at(i)
    if h <= 0 { continue }
    let xa = xs.at(i) + gap / 2
    let xb = xs.at(i + 1) - gap / 2
    let yy = ybase - h * (ybase - ytop)
    draw.rect(P(xa, yy), P(xb, ybase), fill: fill, stroke: none)
  }
}

// 实心箭头头部：尖端在 (x, y)，(dx, dy) 为箭头方向向量（屏幕坐标）
#let head(P, x, y, dx, dy, size: 10, paint: black) = {
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let px = -uy
  let py = ux
  let w = size * 0.42
  draw.line(
    P(x, y),
    P(x - ux * size + px * w, y - uy * size + py * w),
    P(x - ux * size - px * w, y - uy * size - py * w),
    closed: true, fill: paint, stroke: none,
  )
}

// 直线箭头：从 (x0,y0) 指向 (x1,y1)，hs 为箭头长度
#let arrow(P, x0, y0, x1, y1, paint: black, sw: 1.2pt, hs: 10, both: false) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let s = if both { hs * 0.7 } else { 0 }
  draw.line(P(x0 + s * ux, y0 + s * uy), P(x1 - hs * 0.7 * ux, y1 - hs * 0.7 * uy), stroke: (paint: paint, thickness: sw, cap: "round"))
  head(P, x1, y1, ux, uy, size: hs, paint: paint)
  if both { head(P, x0, y0, -ux, -uy, size: hs, paint: paint) }
}

// 折线箭头：沿 pts 各点连线，末端加箭头头部（折角处不加头）
#let parrow(P, pts, paint: black, sw: 1.2pt, hs: 10) = {
  ln(P, pts, paint: paint, sw: sw)
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  head(P, b.at(0), b.at(1), b.at(0) - a.at(0), b.at(1) - a.at(1), size: hs, paint: paint)
}

// 三次贝塞尔曲线采样点
#let bezpts(p0, p1, p2, p3, n: 24) = {
  let pts = ()
  for k in range(n + 1) {
    let s = k / n
    let t = 1 - s
    pts.push((
      t * t * t * p0.at(0) + 3 * t * t * s * p1.at(0) + 3 * t * s * s * p2.at(0) + s * s * s * p3.at(0),
      t * t * t * p0.at(1) + 3 * t * t * s * p1.at(1) + 3 * t * s * s * p2.at(1) + s * s * s * p3.at(1),
    ))
  }
  pts
}

// base R 风格：横轴刻度（刻度线向下 + 居中标签）
#let bx-tick(P, x, y, lab, size: 7pt, tick: 5) = {
  seg(P, x, y, x, y + tick, sw: 0.7pt)
  t(P, x, y + tick + 2, lab, size: size, anchor: "center")
}
// base R 风格：纵轴刻度（刻度线向左 + 竖排标签，需旋转 90°）
#let by-tick(P, x, y, lab, size: 7pt, tick: 5) = {
  seg(P, x, y, x - tick, y, sw: 0.7pt)
  t(P, x - tick - 3, y, lab, size: size, anchor: "center", rot: 90deg)
}
// ggplot 风格：横轴刻度标签（水平居中）
#let gx-lab(P, x, y, lab, size: 7pt) = t(P, x, y, lab, size: size, anchor: "center")
// ggplot 风格：纵轴刻度标签（水平右对齐）
#let gy-lab(P, x, y, lab, size: 7pt) = t(P, x, y, lab, size: size, anchor: "end")
