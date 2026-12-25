// ============================================================
//  strandcorrosion 矢量插图通用绘图库（CeTZ 0.5.3）
//  约定：所有图元采用 y 向上的厘米坐标系；每幅图先在
//  canvas 中用 whitebg(W, H) 铺满白底，固定页面包围盒。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let trot(body) = rotate(-90deg, reflow: true, body)
#import draw: *

// ---------- 调色板 ----------
#let ink = rgb("#1a1a1a")
#let blue = rgb("#1f4e9c")
#let lblue = rgb("#2e6fb7")
#let red = rgb("#c0392b")
#let green = rgb("#1e7a3a")
#let orange = rgb("#d07a00")
#let purple = rgb("#6a3d9a")
#let teal = rgb("#0f7b8a")
#let gray = luma(115)
#let mgray = luma(160)
#let lgray = luma(205)
#let llgray = luma(235)

#let cjk = ("Times New Roman", "Noto Sans SC", "SimSun")

// ---------- 基础图元 ----------
// 白色满幅底板：
#let whitebg(W, H) = rect((0, 0), (W, H), fill: white, stroke: none)

// 折线/多边形：
#let ln(pts, col: ink, th: 0.8pt, dash: none) = line(
  ..pts, stroke: (paint: col, thickness: th, dash: dash),
)
#let poly(pts, col: ink, th: 0.8pt, fill: none, close: true, dash: none) = line(
  ..pts, close: close, fill: fill, stroke: (paint: col, thickness: th, dash: dash),
)

// 实心点、方块、三角、菱形标记：
#let dot(x, y, r: 0.055, fill: ink, stroke: none) = circle((x, y), radius: r, fill: fill, stroke: stroke)
#let sq(x, y, s: 0.09, fill: ink, stroke: none) = rect((x - s / 2, y - s / 2), (x + s / 2, y + s / 2), fill: fill, stroke: stroke)
#let tri(x, y, s: 0.09, fill: ink, stroke: none, dir: "up") = {
  if dir == "up" { line((x, y + s), (x - s * 0.9, y - s * 0.7), (x + s * 0.9, y - s * 0.7), close: true, fill: fill, stroke: stroke) }
  else { line((x, y - s), (x - s * 0.9, y + s * 0.7), (x + s * 0.9, y + s * 0.7), close: true, fill: fill, stroke: stroke) }
}
#let diam(x, y, s: 0.09, fill: ink, stroke: none) = line((x, y + s), (x + s, y), (x, y - s), (x - s, y), close: true, fill: fill, stroke: stroke)

// 文字标签：
#let lbl(x, y, body, size: 7.4pt, fill: ink, anchor: "center", weight: "regular", style: "normal") = content(
  (x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, style: style, body),
)

// 箭头（直线）：
#let arrow(a, b, col: ink, th: 0.8pt, dash: none, sym: ">") = line(
  a, b, stroke: (paint: col, thickness: th, dash: dash),
  mark: (end: (symbol: sym, fill: col, scale: 0.55)),
)

// 带尺寸的箭头线（两端箭头）：
#let dimline(a, b, col: ink, th: 0.6pt) = line(
  a, b, stroke: (paint: col, thickness: th),
  mark: (start: (symbol: ">", fill: col, scale: 0.5), end: (symbol: ">", fill: col, scale: 0.5)),
)

// ---------- 数据坐标变换 ----------
// 返回 (px, py) => 画布坐标 的映射闭包；选框 (x0, y0) 为左下角，宽 w 高 h。
#let mapper(x0, y0, w, h, xr, yr) = {
  let (xa, xb) = xr
  let (ya, yb) = yr
  (px, py) => (x0 + (px - xa) / (xb - xa) * w, y0 + (py - ya) / (yb - ya) * h)
}

// ---------- 坐标轴 ----------
// 画矩形边框 + 刻度 + 刻度数字 + 轴标题。
// xr/yr 为坐标范围；xt/yt 为刻度数组；xf/yf 为刻度格式化函数（默认 str）。
#let axes(
  x0, y0, w, h,
  xr: (0, 1), yr: (0, 1),
  xt: (), yt: (),
  xf: none, yf: none,
  xl: none, yl: none,
  fs: 6.8pt,
  tick: 0.07,
  grid: false,
  boxed: true,
  xl-pos: none, yl-pos: none,
) = {
  let fx(v) = if xf == none { str(v) } else { xf(v) }
  let fy(v) = if yf == none { str(v) } else { yf(v) }
  if boxed { rect((x0, y0), (x0 + w, y0 + h), stroke: 0.7pt + ink, fill: none) }
  for t in xt {
    let px = x0 + (t - xr.at(0)) / (xr.at(1) - xr.at(0)) * w
    line((px, y0), (px, y0 - tick), stroke: 0.6pt + ink)
    if grid { line((px, y0), (px, y0 + h), stroke: (paint: lgray, thickness: 0.4pt, dash: "dashed")) }
    content((px, y0 - tick - 0.04), anchor: "north", text(size: fs, fill: ink, fx(t)))
  }
  for t in yt {
    let py = y0 + (t - yr.at(0)) / (yr.at(1) - yr.at(0)) * h
    line((x0, py), (x0 - tick, py), stroke: 0.6pt + ink)
    if grid { line((x0, py), (x0 + w, py), stroke: (paint: lgray, thickness: 0.4pt, dash: "dashed")) }
    content((x0 - tick - 0.04, py), anchor: "east", text(size: fs, fill: ink, fy(t)))
  }
  if xl != none {
    let p = if xl-pos == none { (x0 + w / 2, y0 - 0.5) } else { xl-pos }
    content(p, anchor: "north", text(size: fs + 0.6pt, fill: ink, xl))
  }
  if yl != none {
    let p = if yl-pos == none { (x0 - 0.62, y0 + h / 2) } else { yl-pos }
    content(p, anchor: "center", text(size: fs + 0.6pt, fill: ink, trot(yl)))
  }
}

// ---------- 曲线与标记 ----------
#let curry(m, pts, col: ink, th: 0.9pt, dash: none) = {
  line(..pts.map(p => m(p.at(0), p.at(1))), stroke: (paint: col, thickness: th, dash: dash))
}

// 折线 + 数据点标记（kind: "circle" | "square" | "tri" | "diam" | "cross"）
#let curvy(m, pts, col: ink, th: 0.85pt, dash: none, kind: "circle", r: 0.045, filled: true) = {
  line(..pts.map(p => m(p.at(0), p.at(1))), stroke: (paint: col, thickness: th, dash: dash))
  for p in pts {
    let (x, y) = m(p.at(0), p.at(1))
    if kind == "circle" { circle((x, y), radius: r, fill: if filled { col } else { white }, stroke: (paint: col, thickness: 0.55pt)) }
    else if kind == "square" { rect((x - r, y - r), (x + r, y + r), fill: if filled { col } else { white }, stroke: (paint: col, thickness: 0.55pt)) }
    else if kind == "tri" { tri(x, y, s: r, fill: if filled { col } else { white }, stroke: (paint: col, thickness: 0.55pt)) }
    else if kind == "diam" { diam(x, y, s: r, fill: if filled { col } else { white }, stroke: (paint: col, thickness: 0.55pt)) }
    else if kind == "cross" { line((x - r, y - r), (x + r, y + r), stroke: 0.6pt + col); line((x - r, y + r), (x + r, y - r), stroke: 0.6pt + col) }
  }
}

// 仅画标记点
#let marks(m, pts, col: ink, kind: "circle", r: 0.045, filled: true) = {
  for p in pts {
    let (x, y) = m(p.at(0), p.at(1))
    if kind == "circle" { circle((x, y), radius: r, fill: if filled { col } else { white }, stroke: (paint: col, thickness: 0.55pt)) }
    else if kind == "square" { rect((x - r, y - r), (x + r, y + r), fill: if filled { col } else { white }, stroke: (paint: col, thickness: 0.55pt)) }
    else if kind == "tri" { tri(x, y, s: r, fill: if filled { col } else { white }, stroke: (paint: col, thickness: 0.55pt)) }
    else if kind == "diam" { diam(x, y, s: r, fill: if filled { col } else { white }, stroke: (paint: col, thickness: 0.55pt)) }
    else if kind == "cross" { line((x - r, y - r), (x + r, y + r), stroke: 0.6pt + col); line((x - r, y + r), (x + r, y - r), stroke: 0.6pt + col) }
  }
}

// 柱状图：bars 为 [(x 左边界, 宽, 高度), ...]（数据坐标）
#let bars(m, xs, ws, hs, fill: lblue, col: ink, th: 0.7pt) = {
  for i in range(xs.len()) {
    let (x1, y1) = m(xs.at(i), 0)
    let (x2, y2) = m(xs.at(i) + ws.at(i), hs.at(i))
    rect((x1, y1), (x2, y2), fill: fill, stroke: (paint: col, thickness: th))
  }
}

// 图例：items = ((标签, 颜色, 类型), ...)，类型 "line"|"dash"|"dot"|"sq"|"tri"|"diam"
#let legend(x, y, items, fs: 6.6pt, dy: 0.27, lw: 0.42) = {
  for (i, it) in items.enumerate() {
    let lab = it.at(0)
    let col = it.at(1)
    let kind = it.at(2)
    let yy = y - i * dy
    if kind == "line" { line((x, yy), (x + lw, yy), stroke: 0.9pt + col) }
    else if kind == "dash" { line((x, yy), (x + lw, yy), stroke: (paint: col, thickness: 0.9pt, dash: "dashed")) }
    else if kind == "dot" { circle((x + lw / 2, yy), radius: 0.05, fill: col, stroke: none) }
    else if kind == "sq" { rect((x + lw / 2 - 0.045, yy - 0.045), (x + lw / 2 + 0.045, yy + 0.045), fill: col, stroke: none) }
    else if kind == "tri" { tri(x + lw / 2, yy, s: 0.05, fill: col) }
    else if kind == "diam" { diam(x + lw / 2, yy, s: 0.055, fill: col) }
    content((x + lw + 0.08, yy), anchor: "west", text(size: fs, fill: ink, lab))
  }
}

// 子图编号 (a)/(b)/...
#let panel(x, y, s, size: 9.5pt) = content((x, y), anchor: "north", text(size: size, fill: ink, s))

// 波浪/不规则曲线工具：在两点间以 sin 扰动生成折线（用于裂缝、锈蚀轮廓等）
#let wavy(a, b, amp: 0.06, n: 14, seed: 0, col: ink, th: 0.7pt, dash: none) = {
  let (xa, ya) = a
  let (xb, yb) = b
  let pts = ()
  for i in range(n + 1) {
    let t = i / n
    let off = amp * calc.sin(t * calc.pi * 2 * 3 + seed) * calc.sin(t * calc.pi)
    pts.push((xa + (xb - xa) * t - (yb - ya) * off, ya + (yb - ya) * t + (xb - xa) * off))
  }
  line(..pts, stroke: (paint: col, thickness: th, dash: dash))
}

// 简易文本行（多行字号统一、行距合适）：rows 为字符串数组
#let lines(x, y, rows, size: 6.8pt, lh: 0.28, fill: ink, anchor: "north") = {
  for (i, r) in rows.enumerate() {
    content((x, y - i * lh), anchor: anchor, text(size: size, fill: fill, r))
  }
}

// ---------- 彩虹色带（蓝→青→绿→黄→红，用于云图/热图） ----------
#let jet(v) = {
  let t = calc.max(0, calc.min(1, v))
  let (r, g, b) = if t < 0.25 { (0, t * 4, 1) }
    else if t < 0.5 { (0, 1, 1 - (t - 0.25) * 4) }
    else if t < 0.75 { ((t - 0.5) * 4, 1, 0) }
    else { (1, 1 - (t - 0.75) * 4, 0) }
  rgb(int(calc.round(r * 255)), int(calc.round(g * 255)), int(calc.round(b * 255)))
}

// 竖直色条（下方为 min，上方为 max）
#let colorbar(x, y, w, h, vmin, vmax, title: none, n: 40, fs: 6.2pt, ticks: none) = {
  for i in range(n) {
    let t0 = i / n
    let t1 = (i + 1) / n
    rect((x, y + t0 * h), (x + w, y + t1 * h), fill: jet(t0), stroke: none)
  }
  rect((x, y), (x + w, y + h), stroke: 0.5pt + ink)
  // 刻度数字保留至多 2 位小数，并去掉多余的 .0，避免浮点尾数（如 5.7560000001）
  let fmt(v) = {
    let r = calc.round(v, digits: 2)
    if calc.abs(r - calc.round(r)) < 1e-9 { str(int(calc.round(r))) } else { str(r) }
  }
  if ticks == none {
    for k in (0, 0.25, 0.5, 0.75, 1.0) {
      let val = vmin + (vmax - vmin) * k
      content((x + w + 0.08, y + k * h), anchor: "west", text(size: fs, fmt(val)))
    }
  } else {
    for k in ticks {
      let val = vmin + (vmax - vmin) * k
      content((x + w + 0.08, y + k * h), anchor: "west", text(size: fs, fmt(val)))
    }
  }
  if title != none { content((x + w / 2, y + h + 0.14), anchor: "south", text(size: fs, title)) }
}
