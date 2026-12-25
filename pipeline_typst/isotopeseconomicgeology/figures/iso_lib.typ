// 同位素经济地质学：CeTZ 手绘矢量图共用工具
// 所有坐标以原图像素为单位（左上原点，y 向下），u 为每像素对应厘米长度
#import "@preview/cetz:0.5.3": canvas, draw

#let bg(u, w, h, fill: white) = draw.rect((0pt, 0pt), (w*u, -h*u), fill: fill, stroke: none)

#let ln(u, x1, y1, x2, y2, c: black, w: 0.6pt, dash: none) = draw.line(
  (x1*u, -y1*u), (x2*u, -y2*u), stroke: (paint: c, thickness: w, dash: dash))

#let ar(u, x1, y1, x2, y2, c: black, w: 0.7pt, mark: "stealth", dash: none) = draw.line(
  (x1*u, -y1*u), (x2*u, -y2*u), stroke: (paint: c, thickness: w, dash: dash), mark: (end: mark, scale: 0.55, fill: c))

#let rc(u, x, y, w, h, fill: none, stroke: black, sw: 0.6pt, dash: none, radius: 0pt) = {
  let st = if stroke == none { none } else { (paint: stroke, thickness: sw, dash: dash) }
  if radius == 0pt {
    draw.rect((x*u, -y*u), (x*u + w*u, -(y+h)*u), fill: fill, stroke: st)
  } else {
    draw.rect((x*u, -y*u), (x*u + w*u, -(y+h)*u), fill: fill, stroke: st, radius: radius)
  }
}

#let el(u, x, y, rx, ry, fill: none, stroke: black, sw: 0.7pt, dash: none) = {
  let pts = range(48).map(i => {
    let a = i / 48 * 2 * calc.pi
    (x + rx * calc.cos(a), y + ry * calc.sin(a))
  })
  let st = if stroke == none { none } else { (paint: stroke, thickness: sw, dash: dash) }
  draw.line(..pts.map(((px, py)) => (px*u, -py*u)), close: true, fill: fill, stroke: st)
}

#let dk(u, x, y, r, fill: black, stroke: none, sw: 0.5pt) = draw.circle((x*u, -y*u), radius: r*u, fill: fill, stroke: stroke)

#let pg(u, pts, fill: none, stroke: black, sw: 0.6pt, dash: none, close: true) = {
  let p = pts.map(((x, y)) => (x*u, -y*u))
  let st = if stroke == none { none } else { (paint: stroke, thickness: sw, dash: dash) }
  draw.line(..p, fill: fill, stroke: st, close: close)
}

#let txt(u, x, y, body, size: 8pt, c: black, anchor: "center", rot: 0deg, style: "normal", weight: "regular") = {
  let t = text(size: size, fill: c, style: style, weight: weight, lang: "zh", region: "cn")[#body]
  if rot == 0deg {
    draw.content((x*u, -y*u), t, anchor: anchor)
  } else {
    draw.content((x*u, -y*u), text(size: size, fill: c, style: style, weight: weight, rotate(rot, reflow: true)[#body]), anchor: anchor)
  }
}

// 多行文本：rows 为字符串数组，lh 为像素行距
#let lines(u, x, y, rows, size: 8pt, c: black, anchor: "center", lh: 14, weight: "regular") = {
  let n = rows.len()
  for (i, r) in rows.enumerate() {
    draw.content((x*u, -(y + i*lh)*u), text(size: size, fill: c, weight: weight, lang: "zh", region: "cn")[#r], anchor: anchor)
  }
}

// 坐标轴（矩形框 + 刻度）；上下左右可分别开关
#let frame(u, x, y, w, h, sw: 0.8pt) = {
  draw.line((x*u, -y*u), ((x+w)*u, -y*u), ((x+w)*u, -(y+h)*u), (x*u, -(y+h)*u), close: true, stroke: (paint: black, thickness: sw))
}

// 简单箭头（用于标注引线）
#let arrow(u, x1, y1, x2, y2, c: black, w: 0.7pt) = ar(u, x1, y1, x2, y2, c: c, w: w)

// 颜色常量
#let ink = rgb("#222222")
#let gray = rgb("#777777")
#let lightgray = rgb("#dddddd")
#let blue = rgb("#2b6cb0")
#let red = rgb("#c0392b")
#let green = rgb("#2f855a")
#let orange = rgb("#d97706")
#let purple = rgb("#6b46c1")
#let brown = rgb("#8b5a2b")
#let teal = rgb("#2c7a7b")
#let gold = rgb("#c9a227")

// 直方图图例：按文字实测宽度右对齐，白底避免与柱体混淆
#let hist_legend(u, x, y, w, legend, colors: none, fs: 7.4pt, step: 27) = {
  let tw = legend.map(name => measure(text(size: fs, name)).width)
  let maxw = if tw.len() > 0 { calc.max(..tw) } else { 0pt }
  let lw = maxw / u + 40
  let lh = 10 + legend.len() * step
  rc(u, x + w - lw - 6, y + 34, lw, lh, fill: white.transparentize(8%), stroke: lightgray, sw: 0.4pt)
  let palette = (rgb("#7fbcaa"), rgb("#e8e8a0"), rgb("#a8a8d8"), rgb("#d9534f"), rgb("#6a9fd0"), rgb("#5fa85f"),
    rgb("#7fc87f"), rgb("#a8d8a0"), rgb("#52a052"), rgb("#5a8a5a"), rgb("#8a8a8a"), rgb("#6a4a9a"), rgb("#9a6a5a"),
    rgb("#e8a0a0"), rgb("#c0392b"), rgb("#9b1a1a"), rgb("#f06a4a"))
  for (i, name) in legend.enumerate() {
    let col = if colors != none and i < colors.len() { colors.at(i) } else { palette.at(calc.rem(i, palette.len())) }
    let ly = y + 46 + i * step
    rc(u, x + w - lw + 4, ly, 16, 11, fill: col, stroke: black, sw: 0.4pt)
    txt(u, x + w - lw + 26, ly + 5.5, name, size: fs, anchor: "west")
  }
}

// ---------- 通用直方图绘制（ch10/ch11 频数直方图） ----------
// gauss: 由若干峰值 (中心, 高度, 宽度) 生成平滑的柱高数组（用于近似原图的频数分布）
#let gauss(nb, peaks, xmin, xmax) = range(nb).map(i => {
  let x = xmin + (i + 0.5) / nb * (xmax - xmin)
  let v = 0.0
  for (c, a, s) in peaks {
    let d = (x - c) / s
    v += a * calc.exp(-d * d)
  }
  v
})

// hist_chart: 多组叠加频数直方图
#let hist_chart(u, x, y, w, h, xmin, xmax, ymax, series, legend, lab: none, xlabel: [δ18O VSMOW (‰)], xstep: 5) = {
  frame(u, x, y, w, h, sw: 1.1pt)
  if lab != none { txt(u, x + 24, y + 62, lab, size: 15pt, weight: "bold") }
  txt(u, x - 42, y + h/2, [频数], size: 9.5pt, rot: -90deg)
  txt(u, x + w/2, y + h + 52, xlabel, size: 9.5pt)
  let x0 = x + 42; let x1 = x + w - 10
  let v = calc.ceil(xmin / xstep) * xstep
  while v <= xmax {
    let xx = x0 + (v - xmin) / (xmax - xmin) * (x1 - x0)
    ln(u, xx, y + h, xx, y + h - 6, w: 0.7pt)
    txt(u, xx, y + h + 20, str(v), size: 8pt)
    v += xstep
  }
  for i in range(5) { txt(u, x0 - 9, y + h - i * (h - 15) / 4, str(calc.round(ymax * i / 4)), size: 8pt, anchor: "east") }
  let nb = series.at(0).at(0).len()
  let bw = (x1 - x0) / nb
  for (vals, col) in series {
    let ybase = y + h
    for i in range(nb) {
      let vv = vals.at(i)
      if vv > 0.05 {
        let hh = vv / ymax * (h - 18)
        rc(u, x0 + i * bw + 0.4, ybase - hh, bw - 0.8, hh, fill: col, stroke: black, sw: 0.3pt)
      }
    }
  }
  let palette = (rgb("#8fb8dc"), rgb("#e88a8a"), rgb("#b8b8d8"), rgb("#f0e070"), rgb("#5fa85f"),
    rgb("#c07a3a"), rgb("#9a6ab0"), rgb("#5a8a8a"), rgb("#d95f5f"), rgb("#7a7a7a"), rgb("#a8c8e0"), rgb("#e8a0a0"))
  hist_legend(u, x, y, w, legend, colors: series.map(s => s.at(1)))
}

// ---------- 通用等温线散点图面板（ch10 图 15–17） ----------
#let scatter_panel(u, x, y, w, h, xmin, xmax, ymin, ymax, lines, pts, lab: none, xlab: [], ylab: [], nt: 5, fs: 9pt) = {
  frame(u, x, y, w, h, sw: 1pt)
  if lab != none { txt(u, x + 14, y + 22, lab, size: 15pt, weight: "bold") }
  if xlab != [] { txt(u, x + w/2, y + h + 58, xlab, size: 11pt) }
  if ylab != [] { txt(u, x - 54, y + h/2, ylab, size: 9.5pt, rot: -90deg) }
  for i in range(nt) {
    let xv = xmin + i * (xmax - xmin) / (nt - 1)
    let xx = x + i * w / (nt - 1)
    ln(u, xx, y + h, xx, y + h - 5, w: 0.6pt); txt(u, xx, y + h + 22, str(xv), size: fs)
    let yv = ymin + i * (ymax - ymin) / (nt - 1)
    let yy = y + h - i * h / (nt - 1)
    let yt = if calc.abs(yv - calc.round(yv)) < 0.05 { str(calc.round(yv)) } else { str(calc.round(yv * 10) / 10) }
    ln(u, x, yy, x + 5, yy, w: 0.6pt); txt(u, x - 7, yy, yt, size: fs, anchor: "east")
  }
  for (m, b, col) in lines {
    let x1 = xmin; let y1 = m * x1 + b
    let x2 = xmax; let y2 = m * x2 + b
    // 裁剪到绘图区（近似）
    if y1 < ymin { x1 = (ymin - b) / m; y1 = ymin }
    if y2 > ymax { x2 = (ymax - b) / m; y2 = ymax }
    if y1 <= ymax and y2 >= ymin and x1 < x2 {
      ln(u, x + (x1 - xmin)/(xmax - xmin)*w, y + h - (y1 - ymin)/(ymax - ymin)*h,
         x + (x2 - xmin)/(xmax - xmin)*w, y + h - (y2 - ymin)/(ymax - ymin)*h, c: col, w: 1.1pt)
    }
  }
  for (px, py, fill, kind) in pts {
    let xx = x + (px - xmin)/(xmax - xmin)*w
    let yy = y + h - (py - ymin)/(ymax - ymin)*h
    let s = 6
    if kind == "s" { rc(u, xx - s, yy - s, 2*s, 2*s, fill: fill, stroke: black, sw: 0.6pt) }
    else if kind == "t" { pg(u, ((xx, yy - s*1.2), (xx + s*1.1, yy + s), (xx - s*1.1, yy + s)), fill: fill, stroke: black, sw: 0.6pt) }
    else { dk(u, xx, yy, s, fill: fill, stroke: black, sw: 0.6pt) }
  }
}

// 颜色：年龄
#let age-colors = (rgb("#6fa8dc"), rgb("#e87a6a"), rgb("#a8a8c8"), rgb("#f0e070"), rgb("#6fc0b0"))

// ---------- 水平箱线图（ch11 硫同位素） ----------
#let box_rows(u, x, y, w, h, xmin, xmax, rows, xlabel: [δ34S (‰)], lab: none, xstep: 10, ytitle: []) = {
  frame(u, x, y, w, h, sw: 1.2pt)
  if lab != none { txt(u, x + w - 40, y + 35, lab, size: 15pt, weight: "bold") }
  txt(u, x + w/2, y + h + 58, xlabel, size: 12pt, weight: "bold")
  if ytitle != [] { txt(u, x - 150, y + h/2, ytitle, size: 12pt, rot: -90deg) }
  let v = calc.ceil(xmin / xstep) * xstep
  while v <= xmax {
    let xx = x + (v - xmin) / (xmax - xmin) * w
    ln(u, xx, y + h, xx, y + h - 5, w: 0.6pt); txt(u, xx, y + h + 24, str(v), size: 8pt)
    v += xstep
  }
  let rowh = h / (rows.len() + 1)
  for (i, row) in rows.enumerate() {
    let (name, lo, q1, med, q3, hi, fill, mean, n, outs) = row
    let cy = y + 10 + (i + 0.5) * rowh
    txt(u, x - 8, cy, name, size: 9pt, anchor: "east")
    let fx(vv) = x + (vv - xmin) / (xmax - xmin) * w
    ln(u, fx(lo), cy, fx(q1), cy, c: black, w: 0.8pt)
    ln(u, fx(q3), cy, fx(hi), cy, c: black, w: 0.8pt)
    ln(u, fx(lo), cy - rowh*0.18, fx(lo), cy + rowh*0.18, w: 0.8pt)
    ln(u, fx(hi), cy - rowh*0.18, fx(hi), cy + rowh*0.18, w: 0.8pt)
    rc(u, fx(q1), cy - rowh*0.28, fx(q3) - fx(q1), rowh*0.56, fill: fill, stroke: black, sw: 0.7pt)
    ln(u, fx(med), cy - rowh*0.28, fx(med), cy + rowh*0.28, c: black, w: 1.1pt)
    if mean != none {
      ln(u, fx(mean) - 5, cy - 5, fx(mean) + 5, cy + 5, c: black, w: 0.7pt)
      ln(u, fx(mean) - 5, cy + 5, fx(mean) + 5, cy - 5, c: black, w: 0.7pt)
    }
    if n != none { txt(u, x + w - 4, cy, n, size: 8pt, anchor: "east") }
    for o in outs { dk(u, fx(o), cy, 4, fill: fill, stroke: black, sw: 0.5pt) }
  }
}

// 三角形与菱形标记
#let tri(u, x, y, r, fill: blue, stroke: black, sw: 0.6pt) = pg(u, ((x, y - r*1.2), (x + r*1.1, y + r), (x - r*1.1, y + r)), fill: fill, stroke: stroke, sw: sw)
#let dm(u, x, y, r, fill: gold, stroke: black, sw: 0.6pt) = pg(u, ((x, y - r), (x + r, y), (x, y + r), (x - r, y)), fill: fill, stroke: stroke, sw: sw)
