// ============================================================
//  mediasystemseurope 图表矢量重绘公共库（CeTZ 0.5.3）
//  所有坐标沿用原图像素（左上原点、y 向下），便于逐点对照原图。
//  字体统一用 Arial（原图图表为 Excel/Arial 风格英文标签）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#262626")
#let grid-col = rgb("#d9d9d9")
#let bg-col = rgb("#ffffff")
#let font = ("Arial", "Noto Sans SC")

// 像素坐标 → CeTZ 坐标（单位 cm，u = 每像素厘米数）
#let p(x, y, u) = (x * u, -y * u)

// 绘制文本（size 为原图像素字高，按 u 换算为 pt）
#let tx(x, y, u, s, size: 14, anchor: "center", fill: ink, rot: 0deg, weight: "regular") = {
  let t = text(font: font, size: size * u * 28.35pt, fill: fill, weight: weight, s)
  if rot == 0deg {
    draw.content(p(x, y, u), anchor: anchor, t)
  } else {
    draw.content(p(x, y, u), anchor: anchor, rotate(rot, reflow: true, t))
  }
}

// 只画文本（供 helper 内部不带 draw 前缀时使用）
#let T(x, y, u, s, size: 14, anchor: "center", fill: ink, rot: 0deg, weight: "regular") = {
  let t = text(font: font, size: size * u * 28.35pt, fill: fill, weight: weight, s)
  if rot == 0deg { draw.content(p(x, y, u), anchor: anchor, t) }
  else { draw.content(p(x, y, u), anchor: anchor, rotate(rot, reflow: true, t)) }
}

// 全幅白色底板：固定 bbox，防止 CeTZ 按内容自动裁切导致坐标漂移
#let backdrop(W, H, u) = draw.rect(p(0, 0, u), p(W, H, u), fill: bg-col, stroke: none)

// 图表骨架：水平网格线 + 底部轴线 + 纵轴刻度标签 + 横轴刻度标签
//   area: (x0, ytop, x1, ybot) 绘图区像素框
//   ygrid: 每条水平网格线的像素 y（若为 none 则不画该线）
//   ylabels: 与 ygrid 逐一对应的刻度文字（可为 none）
//   xticks: 横轴刻度 [(x, label), ...]
#let frame(W, H, u, area, ygrid: (), ylabels: (), xticks: (), gridx: (), axis: true, ysize: 22, xsize: 22, grid-width: 0.55pt, xlab: none) = {
  let (x0, yt, x1, yb) = area
  backdrop(W, H, u)
  // 水平网格线
  for i in range(ygrid.len()) {
    let gy = ygrid.at(i)
    if gy != none {
      draw.line(p(x0, gy, u), p(x1, gy, u), stroke: (paint: grid-col, thickness: grid-width))
    }
    if i < ylabels.len() and ylabels.at(i) != none {
      T(x0 - 8, gy + 1, u, ylabels.at(i), size: ysize, anchor: "east")
    }
  }
  // 纵向网格线（仅部分图有）
  for gx in gridx {
    draw.line(p(gx, yt, u), p(gx, yb, u), stroke: (paint: grid-col, thickness: grid-width))
  }
  // 底部轴线
  if axis {
    draw.line(p(x0, yb, u), p(x1, yb, u), stroke: (paint: rgb("#7f7f7f"), thickness: 0.8pt))
  }
  // 横轴刻度文字
  let xly = if xlab == none { yb + 14 } else { xlab }
  for it in xticks {
    let (xx, lab) = it
    if lab != none {
      T(xx, xly, u, lab, size: xsize, anchor: "north")
    }
  }
}

// 折线系列：pts 为像素坐标数组；smooth 用 CeTZ 曲线平滑；markers 为数据点标记
#let series(u, pts, col, width: 1.8pt, smooth: false, mark: none, mark-r: 3.2) = {
  if pts.len() < 2 { return }
  let pp = pts.map(q => p(q.at(0), q.at(1), u))
  if smooth {
    draw.line(..pp, stroke: (paint: col, thickness: width), smooth: true)
  } else {
    draw.line(..pp, stroke: (paint: col, thickness: width))
  }
  if mark != none {
    for q in pts {
      draw.circle(p(q.at(0), q.at(1), u), radius: mark-r * u, fill: col, stroke: none)
    }
  }
}

// 柱形：rects = ((x, y, w, h), ...) 像素坐标（y 为上边、h 为高度）
#let bars(u, rects, col) = {
  for r in rects {
    let (x, y, w, h) = r
    draw.rect(p(x, y + h, u), p(x + w, y, u), fill: col, stroke: none)
  }
}

// 图例（横向线型）：items = ((x, y, w, col, label), ...)
// 色条位于 (x,y) 起、宽 w，文字紧接色条右侧
#let legend-line(u, items, size: 20, lw: 2.0pt) = {
  for it in items {
    let (x, y, w, col, lab) = it
    draw.line(p(x, y, u), p(x + w, y, u), stroke: (paint: col, thickness: lw))
    T(x + w + 6, y + 1, u, lab, size: size, anchor: "west", weight: "bold")
  }
}

// 数值标签（柱顶/柱内文字，居中）
#let vlabel(u, x, y, s, size: 11, fill: ink, anchor: "center") = {
  T(x, y, u, s, size: size, anchor: anchor, fill: fill)
}
