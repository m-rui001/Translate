// =====================================================================
// odesinpython 图组公共绘图辅助（CeTZ 0.5.3）
// 约定：所有坐标按原图像素量取（左上原点，y 向下），P(x,y) 转为 CeTZ 坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": draw

#let ink = rgb("#000000")
#let blue = rgb("#1f77b4")
#let orange = rgb("#ff7f0e")
#let green = rgb("#2ca02c")
#let red = rgb("#d62728")
#let pure-blue = rgb("#0000ff")
#let pure-red = rgb("#ff0000")
#let gridcol = rgb("#b0b0b0")
#let legedge = rgb("#cccccc")

// 折线；pts 为像素坐标数组
#let poly(P, pts, col, w: 0.7pt, dash: none) = {
  if pts.len() < 2 { return }
  let q = pts.map(p => P(p.at(0), p.at(1)))
  if dash == none {
    draw.line(..q, stroke: (paint: col, thickness: w))
  } else {
    draw.line(..q, stroke: (paint: col, thickness: w, dash: dash))
  }
}

// 十字“+”标记（用于 Forward Euler 等显式方法）
#let plus-mark(P, x, y, half, col, w: 0.7pt) = {
  draw.line(P(x - half, y), P(x + half, y), stroke: (paint: col, thickness: w))
  draw.line(P(x, y - half), P(x, y + half), stroke: (paint: col, thickness: w))
}

// 坐标轴：边框、外向刻度、刻度标签、标题与轴标题
// xt / yt 为 (像素位置, 标签内容) 数组；s 为 PDF 点→像素的比例（用于字号和刻度长度）
#let axes(P, box, xt, yt, s, fs: 10pt, grid: false, tlen: 3.5, pad: 3.0,
           title: none, titlepad: 6.0, xlabel: none, ylabel: none, labpad: 5.0,
           w: 0.8pt) = {
  let (l, r, t, b) = box
  let ticklen = tlen * s
  if grid {
    for (x, lab) in xt {
      draw.line(P(x, t), P(x, b), stroke: (paint: gridcol, thickness: 0.45pt))
    }
    for (y, lab) in yt {
      draw.line(P(l, y), P(r, y), stroke: (paint: gridcol, thickness: 0.45pt))
    }
  }
  // 坐标框
  draw.rect(P(l, t), P(r, b), stroke: (paint: ink, thickness: w), fill: none)
  // x 轴刻度与标签
  for (x, lab) in xt {
    draw.line(P(x, b), P(x, b + ticklen), stroke: (paint: ink, thickness: 0.7pt))
    if lab != none {
      draw.content(P(x, b + ticklen + pad * s), anchor: "north", text(size: fs, fill: ink, lab))
    }
  }
  // y 轴刻度与标签
  for (y, lab) in yt {
    draw.line(P(l, y), P(l - ticklen, y), stroke: (paint: ink, thickness: 0.7pt))
    if lab != none {
      draw.content(P(l - ticklen - pad * s, y), anchor: "east", text(size: fs, fill: ink, lab))
    }
  }
  // 标题
  if title != none {
    draw.content(P((l + r) / 2, t - titlepad * s), anchor: "south",
      text(size: fs * 1.2, fill: ink, weight: "regular", title))
  }
  // x 轴标题
  if xlabel != none {
    draw.content(P((l + r) / 2, b + (tlen + pad + 10 + labpad) * s), anchor: "south",
      text(size: fs, fill: ink, xlabel))
  }
  // y 轴标题（旋转 90°，自下而上）
  if ylabel != none {
    draw.content(P(l - (tlen + pad + 10 + labpad + 2) * s, (t + b) / 2), anchor: "center",
      rotate(-90deg, reflow: true, text(size: fs, fill: ink, ylabel)))
  }
}

// 图例：rect 为映射后的像素矩形；rows 为 (kind, color, label) 数组
// kind: "line" 实线 / "dash" 点线 / "plus" 十字标记
#let legend(P, rect, s, fs, rows, padk: 0.42) = {
  let (x0, y0, x1, y1) = rect
  draw.rect(P(x0, y0), P(x1, y1), fill: white,
    stroke: (paint: legedge, thickness: 0.8pt), radius: 1.5pt)
  let fpx = 10 * s
  let pad = padk * fpx
  let n = rows.len()
  // 行距按图例框高度自适应，保证末行不超出边框
  let rh = if n > 1 { (y1 - y0 - 2 * pad - fpx) / (n - 1) } else { fpx }
  for (i, row) in rows.enumerate() {
    let cy = y0 + pad + 0.5 * fpx + i * rh
    let hx0 = x0 + pad + 0.05 * fpx
    let hx1 = hx0 + 1.9 * fpx
    if row.at(0) == "line" {
      draw.line(P(hx0, cy), P(hx1, cy), stroke: (paint: row.at(1), thickness: 0.9pt))
    } else if row.at(0) == "dash" {
      draw.line(P(hx0, cy), P(hx1, cy), stroke: (paint: row.at(1), thickness: 0.9pt, dash: (1.2pt, 1.8pt)))
    } else if row.at(0) == "plus" {
      plus-mark(P, (hx0 + hx1) / 2, cy, 2.6 * s, row.at(1), w: 0.8pt)
    }
    draw.content(P(x0 + (0.42 + 2.05 + 0.8) * fpx, cy), anchor: "west",
      text(size: fs, fill: ink, row.at(2)))
  }
}

// 生成 n 个等距刻度：(px0, px1, v0, v1, n)
#let ticks(px0, px1, v0, v1, n, fmt: x => str(x)) = {
  range(n + 1).map(i => {
    let f = i / n
    (px0 + (px1 - px0) * f, fmt(v0 + (v1 - v0) * f))
  })
}
