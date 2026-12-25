// ============================================================
// 海洋哺乳动物声学：手写 CeTZ 矢量图公共工具库
// 约定：所有坐标以原图像素（左上为原点、y 向下）量取；
//       P(x, y) 将其换算为 CeTZ 的画布坐标（cm，y 向上）。
// 本库只提供基础图元与平滑曲线，不含任何自动描摹/散点提取。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let CN = ("Times New Roman", "Noto Sans SC")
#let ink = luma(20)
#let gry = luma(95)
#let mid = luma(140)
#let lt = luma(225)
#let xlt = luma(242)
#let blu = rgb("#1f4e9c")
#let lblue = rgb("#4a86c8")
#let red = rgb("#c0392b")
#let darkred = rgb("#8b2020")
#let grn = rgb("#2e8b57")
#let org = rgb("#d47a1e")
#let gold = rgb("#c9a227")

#let enumerate(x) = x.enumerate()

// 步长整数序列（Typst 0.15 的 range 不支持步长）
#let rstep(a, b, s) = range(0, calc.ceil((b - a) / s)).map(i => a + i * s)

// 像素 → 画布坐标换算器
#let make-p(u) = (x, y) => (x * u, -y * u)

// 满幅白色底板（固定 bbox，防止 CeTZ 自动裁切导致坐标漂移）
#let bg(P, W, H) = draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

// 文字：anchor 取 "center"/"west"/"east"/"north"/"south" 等
#let tx(P, x, y, body, size: 6.5pt, fill: ink, anchor: "center", rot: 0deg, weight: "regular", width: none) = {
  let b = if width == none { body } else { block(width: width, align(center, body)) }
  let t = if rot == 0deg {
    text(font: CN, size: size, fill: fill, weight: weight, b)
  } else {
    text(font: CN, size: size, fill: fill, weight: weight, rotate(rot, reflow: true, b))
  }
  draw.content(P(x, y), t, anchor: anchor)
}

// 折线/直线
#let ln(P, pts, paint: ink, thick: 0.7pt, dash: none) = {
  let q = pts.map(((x, y)) => P(x, y))
  if dash == none {
    draw.line(..q, stroke: (paint: paint, thickness: thick))
  } else {
    draw.line(..q, stroke: (paint: paint, thickness: thick, dash: dash))
  }
}

// Catmull-Rom 平滑插值（仅对人工给定的少量控制点做插值，不是数据提取）
#let smooth-pts(pts, n: 8) = {
  let out = ()
  let m = pts.len()
  assert(m >= 2)
  for i in range(m - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < m { pts.at(i + 2) } else { pts.at(m - 1) }
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out = out + ((x, y),)
    }
  }
  out.push(pts.at(m - 1))
  out
}

// 平滑曲线
#let curve(P, pts, n: 10, paint: ink, thick: 0.7pt, dash: none) = {
  ln(P, smooth-pts(pts, n: n), paint: paint, thick: thick, dash: dash)
}

// 矩形（给定左上/右下像素坐标）
#let box(P, x0, y0, x1, y1, fill: none, stroke: none, sw: 0.7pt, radius: 0pt) = {
  let st = if stroke == none { none } else { (paint: stroke, thickness: sw) }
  if radius == 0pt {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st)
  } else {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st, radius: radius)
  }
}

// 圆
#let circ(P, x, y, r, fill: none, stroke: none, sw: 0.7pt) = {
  let st = if stroke == none { none } else { (paint: stroke, thickness: sw) }
  let q = P(x, y)
  // 半径以原图像素给出，换算到画布单位（与坐标同一比例）
  let rr = calc.abs(P(x + r, y).at(0) - q.at(0))
  draw.circle(q, radius: rr, fill: fill, stroke: st)
}

// 椭圆（以像素半径 rx, ry）
#let ell(P, x, y, rx, ry, fill: none, stroke: none, sw: 0.7pt) = {
  let st = if stroke == none { none } else { (paint: stroke, thickness: sw) }
  let q = P(x, y)
  let dx = calc.abs(P(x + rx, y).at(0) - q.at(0))
  let dy = calc.abs(P(x, y + ry).at(1) - q.at(1))
  draw.circle(q, radius: (dx, dy), fill: fill, stroke: st)
}

// 多边形
#let poly(P, pts, fill: none, stroke: none, sw: 0.7pt) = {
  let q = pts.map(((x, y)) => P(x, y))
  let st = if stroke == none { none } else { (paint: stroke, thickness: sw) }
  draw.line(..q, close: true, fill: fill, stroke: st)
}

// 箭头（像素起止点）
#let arr(P, x0, y0, x1, y1, paint: ink, thick: 0.8pt, dash: none, both: false) = {
  let st = (paint: paint, thickness: thick)
  if dash != none { st.insert("dash", dash) }
  let mk = if both { (start: (symbol: ">", fill: paint), end: (symbol: ">", fill: paint)) } else { (end: (symbol: ">", fill: paint)) }
  draw.line(P(x0, y0), P(x1, y1), stroke: st, mark: mk)
}

// 坐标轴：带刻度的横轴/纵轴（tick 位置与标签由调用者给出）
#let xaxis(P, x0, x1, y, ticks: (), labels: (), size: 6pt, label: none, paint: ink, thick: 0.7pt, ticklen: 6, labdy: 15, fmt: none) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: paint, thickness: thick))
  for i in range(ticks.len()) {
    let xt = ticks.at(i)
    draw.line(P(xt, y), P(xt, y + ticklen), stroke: (paint: paint, thickness: thick))
    if i < labels.len() and labels.at(i) != none {
      tx(P, xt, y + labdy, labels.at(i), size: size, fill: paint, anchor: "center")
    }
  }
  if label != none {
    tx(P, (x0 + x1) / 2, y + labdy + 32, label, size: size + 0.5pt, fill: paint, anchor: "center")
  }
}

#let yaxis(P, x, y0, y1, ticks: (), labels: (), size: 6pt, label: none, paint: ink, thick: 0.7pt, ticklen: 6, labdx: 10, labrot: 0deg) = {
  draw.line(P(x, y0), P(x, y1), stroke: (paint: paint, thickness: thick))
  for i in range(ticks.len()) {
    let yt = ticks.at(i)
    draw.line(P(x, yt), P(x - ticklen, yt), stroke: (paint: paint, thickness: thick))
    if i < labels.len() and labels.at(i) != none {
      tx(P, x - labdx, yt, labels.at(i), size: size, fill: paint, anchor: "east", rot: labrot)
    }
  }
  if label != none {
    tx(P, x - labdx - 26, (y0 + y1) / 2, label, size: size + 0.5pt, fill: paint, anchor: "center", rot: -90deg)
  }
}

// 坐标框（四边或 L 形）：tick 在外部；简化图常用
#let frame(P, x0, y0, x1, y1, paint: ink, thick: 0.7pt) = {
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: (paint: paint, thickness: thick))
}

// 灰度频谱图底板与确定性纹理（模拟原图灰度噪点，非数据提取）
#let spec-bg(P, x0, y0, x1, y1, base: luma(228), streaks: 40) = {
  box(P, x0, y0, x1, y1, fill: base, stroke: none)
  let w = x1 - x0
  let h = y1 - y0
  for i in range(streaks) {
    let fx = calc.rem(i * 0.6180339, 1.0)
    let fw = 0.004 + 0.012 * calc.rem(i * 0.381966, 1.0)
    let a = 0.05 + 0.09 * calc.rem(i * 0.754877, 1.0)
    box(P, x0 + fx * w, y0, x0 + (fx + fw) * w, y1, fill: luma(120).transparentize((1 - a) * 100%), stroke: none)
  }
}

// 频谱图中的一条深色能量带（手绘控制点 + 平滑）
#let spec-band(P, pts, thick: 6pt, paint: luma(55), n: 8) = {
  curve(P, pts, n: n, paint: paint, thick: thick)
}

// 通用面板：坐标框、刻度、标签；gray 为真时铺灰度频谱底纹
// xt/yt 为数值刻度位置，xl/yl 为对应标签（字符串）；xlog/ylog 为对数轴
#let sp-panel(P, x0, y0, x1, y1, xmin: 0, xmax: 10, ymin: 0, ymax: 10, xt: (), xl: (), yt: (), yl: (), xlab: none, ylab: none, title: none, gray: true, xlog: false, ylog: false, streak: 30, boxed: true, fs: 7pt, ylab-pad: 38) = {
  if gray { spec-bg(P, x0, y0, x1, y1, streaks: streak) } else { box(P, x0, y0, x1, y1, fill: white, stroke: none) }
  let lx(v) = if xlog { calc.log(v, base: 10) } else { v }
  let ly(v) = if ylog { calc.log(v, base: 10) } else { v }
  let xa = lx(xmin)
  let xb = lx(xmax)
  let ya = ly(ymin)
  let yb = ly(ymax)
  let xpos(v) = x0 + (lx(v) - xa) / (xb - xa) * (x1 - x0)
  let ypos(v) = y1 - (ly(v) - ya) / (yb - ya) * (y1 - y0)
  if boxed { box(P, x0, y0, x1, y1, fill: none, stroke: luma(35), sw: 0.7pt) }
  for (i, v) in xt.enumerate() {
    let xx = xpos(v)
    ln(P, ((xx, y1), (xx, y1 + 5)), thick: 0.6pt)
    if i < xl.len() { tx(P, xx, y1 + 16, xl.at(i), size: fs) }
  }
  for (i, v) in yt.enumerate() {
    let yy = ypos(v)
    ln(P, ((x0, yy), (x0 - 5, yy)), thick: 0.6pt)
    // 标签数与刻度数一致时用显式标签；否则按刻度数值自动标注，避免错位
    if yl.len() == yt.len() {
      tx(P, x0 - 9, yy, yl.at(i), size: fs, anchor: "east")
    } else {
      tx(P, x0 - 9, yy, str(v), size: fs, anchor: "east")
    }
  }
  if xlab != none { tx(P, (x0 + x1) / 2, y1 + 32, xlab, size: fs + 0.8pt) }
  if ylab != none { tx(P, x0 - ylab-pad, (y0 + y1) / 2, ylab, size: fs + 0.8pt, rot: -90deg) }
  if title != none { tx(P, (x0 + x1) / 2, y0 - 12, title, size: fs + 1.2pt) }
}
