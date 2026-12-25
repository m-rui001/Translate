// 公司金融（corporatefinance）插图重绘公共工具。
// 全部插图采用与原图像素一致的坐标系：1 个坐标单位 = 1pt，左上角为原点，y 向下。
// 这样字号、线宽、间距都能按原图像素直接换算，SVG 页面宽高比与原图完全相同。
#import "@preview/cetz:0.5.3": canvas, draw

#let fig(pw, ph, body) = {
  set page(width: pw * 1pt, height: ph * 1pt, margin: 0pt, fill: white)
  set text(font: ("Arial", "Noto Sans SC"), size: 12pt, fill: black, lang: "zh", region: "cn")
  canvas(length: 1pt, {
    draw.rect((0, 0), (pw, -ph), fill: white, stroke: none)
    body
  })
}

// 单行文本（坐标为中心/锚点位置，y 向下）
#let tc(x, y, s, size: 12, fill: black, anchor: "center", weight: "regular", italic: false) = {
  draw.content((x, -y), text(size: size * 1pt, fill: fill, weight: weight, style: if italic { "italic" } else { "normal" }, s), anchor: anchor)
}

// 可换行文本块：w 为最大宽度（px），al 为对齐方式
#let tb(x, y, w, s, size: 12, fill: black, anchor: "center", weight: "regular", al: center, lh: 0.55em, italic: false) = {
  // anchor 为 "north" 时约定 (x, y) 是文本块左上角，便于整块左对齐排版
  let ax = if anchor == "north" { x + w / 2 } else { x }
  draw.content((ax, -y), {
    set par(justify: false, leading: lh, spacing: 0pt)
    block(width: w * 1pt, align(al, text(size: size * 1pt, fill: fill, weight: weight, style: if italic { "italic" } else { "normal" }, s)))
  }, anchor: anchor)
}

// 矩形：(x, y) 为左上角
#let rect(x, y, w, h, fill: none, stroke: 1, color: black, radius: 0, dash: none) = {
  draw.rect((x, -y), (x + w, -(y + h)), fill: fill,
    stroke: if stroke == none { none } else { (paint: color, thickness: stroke * 1pt, dash: dash) }, radius: radius * 1pt)
}

// 直线/箭头
#let line(x1, y1, x2, y2, color: black, w: 1, dash: none, arrow: false, both: false, mark-size: 0.38) = {
  let m = if arrow or both {
    (end: if arrow { "triangle" } else { none }, start: if both { "triangle" } else { none }, size: mark-size * 1pt)
  } else { none }
  draw.line((x1, -y1), (x2, -y2), stroke: (paint: color, thickness: w * 1pt, dash: dash), mark: m)
}

// 折线/闭合多边形
#let poly(pts, fill: none, stroke: 1, color: black, close: false, dash: none) = {
  let ps = pts.map(((x, y)) => (x, -y))
  draw.line(..ps, close: close, fill: fill, stroke: if stroke == none { none } else { (paint: color, thickness: stroke * 1pt, dash: dash) })
}

#let circ(cx, cy, r, fill: none, stroke: 1, color: black) = {
  draw.circle((cx, -cy), radius: r * 1pt, fill: fill, stroke: if stroke == none { none } else { (paint: color, thickness: stroke * 1pt) })
}

#let ell(cx, cy, rx, ry, fill: none, stroke: 1, color: black) = {
  // cetz 0.5 没有 ellipse，用 72 个点闭合折线近似椭圆
  let ps = ()
  for i in range(72) {
    let a = i * 5deg
    ps.push((cx + rx * calc.cos(a), -cy - ry * calc.sin(a)))
  }
  draw.line(..ps, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: color, thickness: stroke * 1pt) })
}

// 数据坐标映射
#let xm(v, vmin, vmax, x0, x1) = x0 + (v - vmin) / (vmax - vmin) * (x1 - x0)
#let ym(v, vmin, vmax, ytop, ybot) = ybot - (v - vmin) / (vmax - vmin) * (ybot - ytop)

// 在矩形绘图区内画数据折线（y 值向上增大）
#let dline(pts, x0, y0, x1, y1, xmin, xmax, ymin, ymax, color: black, w: 1.6, dash: none, close: false, fill: none) = {
  let ps = pts.map(((a, b)) => (xm(a, xmin, xmax, x0, x1), -ym(b, ymin, ymax, y0, y1)))
  if close {
    draw.line(..ps, close: true, fill: fill, stroke: (paint: color, thickness: w * 1pt, dash: dash))
  } else {
    // 逐段绘制，避免 dash 接头异常
    for i in range(ps.len() - 1) {
      draw.line(ps.at(i), ps.at(i + 1), stroke: (paint: color, thickness: w * 1pt, dash: dash))
    }
  }
}

// 在矩形绘图区内画散点
#let dpoint(a, b, x0, y0, x1, y1, xmin, xmax, ymin, ymax, r: 2.6, fill: black, stroke: none, color: black) = {
  draw.circle((xm(a, xmin, xmax, x0, x1), -ym(b, ymin, ymax, y0, y1)), radius: r * 1pt, fill: fill, stroke: if stroke == none { none } else { (paint: color, thickness: stroke * 1pt) })
}

// 常用颜色
#let c-blue = rgb("#4472c4")
#let c-lblue = rgb("#8faadc")
#let c-green = rgb("#70ad47")
#let c-dgreen = rgb("#548235")
#let c-orange = rgb("#ed7d31")
#let c-red = rgb("#c00000")
#let c-yellow = rgb("#ffc000")
#let c-gray = rgb("#7f7f7f")
#let c-lgray = rgb("#a6a6a6")
#let c-navy = rgb("#1f3864")
#let c-teal = rgb("#00b0a0")

// “本章概述”路线图：四行方框 + 右侧章节列表
// rows: 四个方框的 (top, bottom)；groups: ((y, ("line1", "line2")), ...)；brace: 是否在第三、四行右侧画花括号
#let roadmap(ph, rows, groups, brace: false, title-italic: false) = {
  fig(685, ph, {
    // 四个方框
    for (t, b) in rows {
      rect(1, t, 360, b - t, stroke: 0.9)
    }
    // 左侧文字
    let labels = ("可持续性意识不足", "ESG 整合 / 向内视角", "影响 / 向外视角", "综合价值")
    for i in range(4) {
      let (t, b) = rows.at(i)
      tc(10, (t + b) / 2, labels.at(i), size: 10.5, anchor: "west")
    }
    let r1 = 16.5
    let green = rgb("#6eb146")
    let red = rgb("#e03323")
    let blue = rgb("#496fb6")
    let blk = rgb("#141414")
    let fy(pair) = (pair.at(0) + pair.at(1)) / 2
    // 第一行：FV
    circ(185.5, fy(rows.at(0)), r1, fill: blk, stroke: none)
    tc(185.5, fy(rows.at(0)), "FV", size: 10, fill: white, weight: "bold")
    // 第二行：FV <- E, FV <- S
    let (t2, b2) = rows.at(1)
    let ey = t2 + 22
    let sy = t2 + 47
    circ(185.5, ((t2 + b2) / 2), r1, fill: blk, stroke: none)
    tc(185.5, ((t2 + b2) / 2), "FV", size: 10, fill: white, weight: "bold")
    circ(225.5, ey, 17, fill: green, stroke: none)
    tc(225.5, ey, "E", size: 10, fill: white, weight: "bold")
    circ(278.5, sy, 17, fill: red, stroke: none)
    tc(278.5, sy, "S", size: 10, fill: white, weight: "bold")
    // 指向 FV 的箭头
    line(208.5, ey, 201.5, ey + 5, arrow: true, w: 1, mark-size: 0.3)
    line(262, sy, 201.5, ((t2 + b2) / 2) + 3, arrow: true, w: 1, mark-size: 0.3)
    // 第三行：EV, SV
    let (t3, b3) = rows.at(2)
    circ(225.5, ((t3 + b3) / 2), 17, fill: green, stroke: none)
    tc(225.5, ((t3 + b3) / 2), "EV", size: 10, fill: white, weight: "bold")
    circ(278.5, ((t3 + b3) / 2), 17, fill: red, stroke: none)
    tc(278.5, ((t3 + b3) / 2), "SV", size: 10, fill: white, weight: "bold")
    // 第四行：FV + EV + SV = IV
    let (t4, b4) = rows.at(3)
    let y4 = ((t4 + b4) / 2)
    circ(185.5, y4, r1, fill: blk, stroke: none)
    tc(185.5, y4, "FV", size: 10, fill: white, weight: "bold")
    tc(205.5, y4, "+", size: 15, weight: "bold")
    circ(225.5, y4, 17, fill: green, stroke: none)
    tc(225.5, y4, "EV", size: 10, fill: white, weight: "bold")
    tc(252, y4, "+", size: 15, weight: "bold")
    circ(278.5, y4, 17, fill: red, stroke: none)
    tc(278.5, y4, "SV", size: 10, fill: white, weight: "bold")
    tc(305.5, y4, "=", size: 15, weight: "bold")
    circ(331, y4, 17, fill: blue, stroke: none)
    tc(331, y4, "IV", size: 10, fill: white, weight: "bold")
    // 第三、四行右侧花括号
    if brace {
      let y0 = rows.at(2).at(0)
      let y1 = rows.at(3).at(1)
      let my = (y0 + y1) / 2
      poly(((365, y0), (369, y0 + 4), (369, my - 5), (373, my), (369, my + 5), (369, y1 - 4), (365, y1)), stroke: 0.9)
    }
    // 右侧“This chapter:”与章节列表
    tc(379, 12, "This chapter:", size: 10.5, anchor: "west", weight: "bold", italic: title-italic)
    for (gy, lines) in groups {
      for (i, s) in lines.enumerate() {
        tc(379, gy + i * 18, s, size: 10.5, anchor: "west")
      }
    }
  })
}

// 粗弧形箭头（用于循环/转型图）：角度为屏幕坐标（度，顺时针为正，0 度为右方）
#let carrow(cx, cy, r, a0, a1, color: rgb("#4472c4"), w: 14, head: 26, n: 18) = {
  let rad(d) = d * 1deg
  let outer = ()
  let inner = ()
  for i in range(n + 1) {
    let a = rad(a0 + (a1 - a0) * i / n)
    outer.push((cx + (r + w / 2) * calc.cos(a), cy + (r + w / 2) * calc.sin(a)))
    inner.push((cx + (r - w / 2) * calc.cos(a), cy + (r - w / 2) * calc.sin(a)))
  }
  let a1r = rad(a1)
  let tip = (cx + (r + w * 0.35) * calc.cos(a1r + 4deg), cy + (r + w * 0.35) * calc.sin(a1r + 4deg))
  let base = (cx + (r + w * 1.15) * calc.cos(a1r), cy + (r + w * 1.15) * calc.sin(a1r))
  let headpts = (outer.at(n), base, tip, inner.at(n))
  poly(outer + inner.rev(), fill: color, stroke: none, close: true)
  poly(headpts, fill: color, stroke: none, close: true)
}

// 圆角矩形补充（带文字）
#let label-box(x, y, w, h, s, fill: rgb("#4472c4"), tc-fill: white, size: 11, weight: "bold", stroke: none, color: black) = {
  rect(x, y, w, h, fill: fill, stroke: stroke, color: color, radius: 2)
  tb(x + w / 2, y + h / 2, w - 6, s, size: size, fill: tc-fill, weight: weight)
}

// 旋转文字（rot 为角度，顺时针为正；常用于纵排的柱状图类别标签）
#let tr(x, y, s, size: 10, fill: black, anchor: "north", rot: -90) = {
  draw.content((x, -y), text(size: size * 1pt, fill: fill, rotate(rot * 1deg, reflow: true)[#s]), anchor: anchor)
}

// 期权收益图通用面板：x0,y0 为绘图区左上，w,h 为宽高；pts 为 (标的, 收益) 折线点
#let opt(x0, y0, w, h, title, pts, color: rgb("#4472c4"), ymin: -10, ymax: 20, xlabel: "Underlying value: wheat price", xstep: 2, ystep: 5, xmax: 20, title-size: 12, tick-size: 7.5) = {
  // 标题
  if title != none { tc(x0 + w / 2, y0 - 12, title, size: title-size) }
  // 水平网格与 y 刻度
  let t = ymin
  while t <= ymax + 0.01 {
    let yy = ym(t, ymin, ymax, y0, y0 + h)
    line(x0, yy, x0 + w, yy, color: rgb("#e6e6e6"), w: 0.6)
    tc(x0 - 3, yy, str(t), size: tick-size, anchor: "east")
    t += ystep
  }
  // x 刻度
  let xv = 0
  while xv <= xmax {
    let xx = xm(xv, 0, xmax, x0, x0 + w)
    line(xx, y0 + h, xx, y0 + h + 2.5, color: rgb("#7f7f7f"), w: 0.6)
    tc(xx, y0 + h + 9, str(xv), size: tick-size)
    xv += xstep
  }
  // 坐标轴
  let yz = ym(0, ymin, ymax, y0, y0 + h)
  line(x0, y0, x0, y0 + h, color: rgb("#7f7f7f"), w: 1)
  line(x0, y0 + h, x0 + w, y0 + h, color: rgb("#7f7f7f"), w: 1)
  line(x0, yz, x0 + w, yz, color: rgb("#404040"), w: 1.2)
  // 纵轴标签
  draw.content((x0 - 20, -(y0 + h / 2)), text(size: tick-size * 1pt, rotate(-90deg, reflow: true)[Pay-off]), anchor: "center")
  // 横轴标签
  tc(x0 + w / 2, y0 + h + 24, xlabel, size: tick-size)
  // 折线
  let ps = pts.map(((a, b)) => (xm(a, 0, xmax, x0, x0 + w), -ym(b, ymin, ymax, y0, y0 + h)))
  draw.line(..ps, stroke: (paint: color, thickness: 1.8pt))
}

// 期权图之间的加号/等号色块
#let oplus(x, y, color: rgb("#4472c4"), s: 38) = {
  rect(x, y, s, s, fill: color, stroke: none)
  rect(x + s * 0.28, y - s * 0.12, s * 0.44, s * 1.24, fill: color, stroke: none)
}
#let ominus(x, y, color: rgb("#4472c4"), s: 38) = {
  rect(x, y, s, s, fill: color, stroke: none)
  rect(x - s * 0.12, y + s * 0.28, s * 1.24, s * 0.44, fill: color, stroke: none)
}
