// =====================================================================
// 证据软件（evidencesoftware）第 1–3 章插图重绘公共绘图工具
// 约定：所有坐标沿用原图像素（左上原点、y 向下），由 fig 统一换算到
// CeTZ 的 y 向上坐标；每幅图第一句画满幅白色底板固定包围盒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 字体与常用颜色
#let esfont = ("Times New Roman", "Noto Sans SC")
#let ink = rgb("#000000")
#let gray = rgb("#666666")
#let red = rgb("#e41a1c")
#let blue = rgb("#1f4fd8")
#let green = rgb("#17c934")
#let cyan = rgb("#00cccc")
#let magenta = rgb("#d000d0")
#let orange = rgb("#ff9900")
#let yellow = rgb("#e6d800")
#let purple = rgb("#7a00cc")
#let brown = rgb("#a0522d")

// 画布外壳：W/H 为原图像素宽高，wcm 为成品宽度（cm）。
// body 接收 (u, P)，u = 每像素对应 cm，P(x,y) 得到 CeTZ 坐标。
#let fig(W, H, wcm: 12, size: 8pt, body) = {
  let u = wcm / W
  let P(x, y) = (x * u, -y * u)
  set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
  set text(font: esfont, size: size, lang: "zh", region: "cn")
  context canvas({
    draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
    body(u, P)
  })
}

// 折线（像素坐标点列）
#let line(u, pts, color: ink, w: 0.9pt, dash: none, close: false, fill: none, cap: "butt") = {
  let c = pts.map(p => (p.at(0) * u, -p.at(1) * u))
  if fill != none {
    draw.line(..c, close: true, fill: fill, stroke: (paint: color, thickness: w, dash: dash, cap: cap))
  } else if close {
    draw.line(..c, close: true, stroke: (paint: color, thickness: w, dash: dash, cap: cap))
  } else {
    draw.line(..c, stroke: (paint: color, thickness: w, dash: dash, cap: cap))
  }
}

// 多边形/矩形
#let poly(u, pts, fill: none, color: ink, w: 0.9pt, dash: none) = {
  line(u, pts, color: color, w: w, dash: dash, fill: fill)
}
#let rect(u, x0, y0, x1, y1, fill: none, color: ink, w: 0.9pt, dash: none, radius: 0pt) = {
  let a = (x0 * u, -y0 * u)
  let b = (x1 * u, -y1 * u)
  if radius > 0pt {
    draw.rect(a, b, fill: fill, stroke: (paint: color, thickness: w, dash: dash), radius: radius)
  } else if fill == none and dash == none {
    draw.rect(a, b, fill: none, stroke: (paint: color, thickness: w))
  } else {
    draw.rect(a, b, fill: fill, stroke: (paint: color, thickness: w, dash: dash))
  }
}
#let circle(u, x, y, r, fill: none, color: ink, w: 0.9pt, dash: none) = {
  draw.circle((x * u, -y * u), radius: r * u, fill: fill, stroke: (paint: color, thickness: w, dash: dash))
}

// 文本：默认中心锚点；anchor 可用 north/south/east/west/center 等
#let txt(u, x, y, body, size: 8pt, color: ink, anchor: "center", rot: 0deg, pad: 0pt, weight: "regular") = {
  let t = text(size: size, fill: color, weight: weight, body)
  if rot != 0deg {
    t = rotate(rot, reflow: true, t)
  }
  draw.content((x * u, -y * u), anchor: anchor, padding: pad, t)
}

// 实心点 / 空心圆
#let dot(u, x, y, r: 2.6, color: ink) = {
  draw.circle((x * u, -y * u), radius: r * u, fill: color, stroke: none)
}
#let ring(u, x, y, r: 3.0, color: ink, w: 0.9pt, fill: white) = {
  draw.circle((x * u, -y * u), radius: r * u, fill: fill, stroke: (paint: color, thickness: w))
}

// 散点标记：kind = plus / cross / circle / dot / square / triangle / diamond / star
#let mark(u, kind, x, y, s: 4.0, color: ink, w: 0.9pt, fill: none) = {
  if kind == "dot" {
    dot(u, x, y, r: s, color: color)
  } else if kind == "plus" {
    line(u, ((x - s, y), (x + s, y)), color: color, w: w)
    line(u, ((x, y - s), (x, y + s)), color: color, w: w)
  } else if kind == "cross" {
    let d = s * 0.72
    line(u, ((x - d, y - d), (x + d, y + d)), color: color, w: w)
    line(u, ((x - d, y + d), (x + d, y - d)), color: color, w: w)
  } else if kind == "circle" {
    circle(u, x, y, s, fill: fill, color: color, w: w)
  } else if kind == "square" {
    rect(u, x - s, y - s, x + s, y + s, fill: fill, color: color, w: w)
  } else if kind == "triangle" {
    poly(u, ((x, y - s), (x + s * 0.95, y + s * 0.75), (x - s * 0.95, y + s * 0.75)), fill: fill, color: color, w: w)
  } else if kind == "diamond" {
    poly(u, ((x, y - s * 1.15), (x + s, y), (x, y + s * 1.15), (x - s, y)), fill: fill, color: color, w: w)
  } else if kind == "star" {
    let pts = ()
    for i in range(10) {
      let r = if calc.rem(i, 2) == 0 { s * 1.15 } else { s * 0.45 }
      let a = -90deg + i * 36deg
      pts.push((x + r * calc.cos(a), y + r * calc.sin(a)))
    }
    poly(u, pts, fill: fill, color: color, w: w)
  }
}

// 箭头（直线 + 两翼），像素坐标
#let arr(u, x1, y1, x2, y2, color: ink, w: 0.9pt, head: 9, angle: 24deg, both: false) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let L = calc.sqrt(dx * dx + dy * dy)
  if L > 0 {
    let ux = dx / L
    let uy = dy / L
    line(u, ((x1, y1), (x2, y2)), color: color, w: w)
    let ca = calc.cos(angle)
    let sa = calc.sin(angle)
    let bx = -ux
    let by = -uy
    line(u, ((x2, y2), (x2 + head * (bx * ca - by * sa), y2 + head * (bx * sa + by * ca))), color: color, w: w)
    line(u, ((x2, y2), (x2 + head * (bx * ca + by * sa), y2 + head * (-bx * sa + by * ca))), color: color, w: w)
    if both {
      line(u, ((x1, y1), (x1 - head * (bx * ca - by * sa), y1 - head * (bx * sa + by * ca))), color: color, w: w)
      line(u, ((x1, y1), (x1 - head * (bx * ca + by * sa), y1 - head * (-bx * sa + by * ca))), color: color, w: w)
    }
  }
}

// 平滑曲线：采样函数 fn(t) -> (x, y)（像素坐标），t ∈ [t0, t1]
#let curve(u, fn, t0, t1, n: 90, color: ink, w: 0.9pt, dash: none) = {
  let pts = ()
  for i in range(n + 1) {
    let t = t0 + (t1 - t0) * i / n
    pts.push(fn(t))
  }
  line(u, pts, color: color, w: w, dash: dash)
}

// 底部 x 轴与刻度（X 为数据值到像素 x 的映射函数）
#let xaxis(u, x0, x1, y, X, ticks: (), labels: none, fs: 8pt, color: ink, tick: 6, lw: 0.95pt, dir: "out") = {
  line(u, ((x0, y), (x1, y)), color: color, w: lw)
  for i in range(ticks.len()) {
    let v = ticks.at(i)
    let px = X(v)
    if dir == "in" {
      line(u, ((px, y), (px, y - tick)), color: color, w: lw * 0.8)
    } else {
      line(u, ((px, y), (px, y + tick)), color: color, w: lw * 0.8)
    }
    let lab = if labels == none { str(v) } else { labels.at(i) }
    if lab != "" and lab != none {
      txt(u, px, y + tick + 4, lab, size: fs, color: color, anchor: "north")
    }
  }
}

// 左侧 y 轴与刻度（Y 为数据值到像素 y 的映射函数）
#let yaxis(u, x, y0, y1, Y, ticks: (), labels: none, fs: 8pt, color: ink, tick: 6, lw: 0.95pt, dir: "out") = {
  line(u, ((x, y0), (x, y1)), color: color, w: lw)
  for i in range(ticks.len()) {
    let v = ticks.at(i)
    let py = Y(v)
    if dir == "in" {
      line(u, ((x, py), (x + tick, py)), color: color, w: lw * 0.8)
    } else {
      line(u, ((x, py), (x - tick, py)), color: color, w: lw * 0.8)
    }
    let lab = if labels == none { str(v) } else { labels.at(i) }
    if lab != "" and lab != none {
      txt(u, x - tick - 4, py, lab, size: fs, color: color, anchor: "east")
    }
  }
}

// 线性映射：数据区间 [d0, d1] → 像素区间 [p0, p1]
#let lin(d0, d1, p0, p1) = {
  let f(v) = p0 + (v - d0) / (d1 - d0) * (p1 - p0)
  f
}

// 对数映射：数据 v → 像素 p（v0/v1 为数据端点，p0/p1 为像素端点）
#let logmap(v0, v1, p0, p1) = {
  let f(v) = p0 + (calc.log(v / v0, base: 10) / calc.log(v1 / v0, base: 10)) * (p1 - p0)
  f
}

// 图例方块：x,y 为方块左上角像素，s 为边长
#let swatch(u, x, y, s, fill: none, color: ink, w: 0.9pt) = {
  rect(u, x, y, x + s, y + s, fill: fill, color: color, w: w)
}

// 点列转像素点列（便于把数据点写进 .typ 后统一映射）
#let pts-map(data, X, Y) = {
  data.map(p => (X(p.at(0)), Y(p.at(1))))
}

// 用数据系列绘制折线
#let series(u, data, X, Y, color: ink, w: 1pt, dash: none) = {
  line(u, data.map(p => (X(p.at(0)), Y(p.at(1)))), color: color, w: w, dash: dash)
}

// 用数据系列绘制标记点
#let marks(u, data, X, Y, kind: "plus", s: 4, color: ink, w: 0.9pt, fill: none) = {
  for p in data {
    mark(u, kind, X(p.at(0)), Y(p.at(1)), s: s, color: color, w: w, fill: fill)
  }
}
