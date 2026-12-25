// kit_es.typ — 《实证软件工程》第4–6章图表重绘公共工具（手写 CeTZ 辅助函数）
// 约定：所有坐标以原图像素为单位（左上原点、y 向下），由 escanvas 统一换算到 cm 画布。
#import "@preview/cetz:0.5.3": canvas, draw
#let _l(x) = if type(x) == length { x } else { x * 1pt }

// ===== 画布骨架：固定白色满幅底板，避免 CeTZ 自动裁切导致坐标漂移 =====
#let escanvas(w, h, width, body, ox: 0) = {
  let u = width / w
  let P(x, y) = ((x - ox) * u, -y * u)
  set page(width: width, height: h * u, margin: 0pt)
  set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
  context canvas({
    draw.rect(P(ox, 0), P(ox + w, h), fill: white, stroke: none)
    body(P, u)
  })
}

// ===== 线性 / 对数坐标映射（数据值 → 像素坐标） =====
#let lin(v, a, b, p0, p1) = p0 + (v - a) / (b - a) * (p1 - p0)
#let logm(v, a, b, p0, p1) = p0 + (calc.log(v * 1.0) - calc.log(a * 1.0)) / (calc.log(b * 1.0) - calc.log(a * 1.0)) * (p1 - p0)

// ===== 文字（像素定位） =====
#let T(P, x, y, body, size: 8, fill: black, anchor: "center") = {
  draw.content(P(x, y), anchor: anchor, text(size: _l(size), fill: fill, body))
}
// 旋转 90° 的纵轴标题（自下而上阅读）
#let TY(P, x, y, body, size: 8, fill: black) = {
  draw.content(P(x, y), anchor: "center", text(size: _l(size), fill: fill, rotate(-90deg, reflow: true, body)))
}

// ===== 坐标轴：L 形轴线 + 刻度 + 刻度标签 =====
// xmap / ymap 为 数据值→像素 的函数；xt / yt 为 (值, 标签) 数组
#let axis-x(P, x0, y0, x1, xmap, xt, len: 4, labdy: 11, size: 7.5, stroke: 0.6) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: _l(stroke))
  for it in xt {
    let x = xmap(it.at(0))
    draw.line(P(x, y0), P(x, y0 - len), stroke: _l(stroke))
    if it.len() > 1 and it.at(1) != none {
      T(P, x, y0 + labdy, it.at(1), size: size, anchor: "north")
    }
  }
}
#let axis-y(P, x0, y0, y1, ymap, yt, len: 4, labdx: 5, size: 7.5, stroke: 0.6) = {
  draw.line(P(x0, y0), P(x0, y1), stroke: _l(stroke))
  for it in yt {
    let y = ymap(it.at(0))
    draw.line(P(x0, y), P(x0 + len, y), stroke: _l(stroke))
    if it.len() > 1 and it.at(1) != none {
      T(P, x0 - labdx, y, it.at(1), size: size, anchor: "east")
    }
  }
}

// ===== 折线 / 多边形 =====
#let line(P, pts, color: black, width: 0.7, dash: none) = {
  if pts.len() >= 2 {
    for i in range(pts.len() - 1) {
      draw.line(P(..pts.at(i)), P(..pts.at(i + 1)), stroke: (paint: color, thickness: _l(width), dash: dash))
    }
  }
}
#let poly(P, pts, fill: none, stroke: none, width: 0.6, close: true, dash: none) = {
  let coords = pts.map(p => P(..p))
  if coords.len() >= 2 {
    draw.line(..coords, close: close, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: width, dash: dash) })
  }
}

// ===== 散点标记 =====
#let mark(P, x, y, kind: "plus", color: red, size: 2.2, width: 0.6) = {
  if kind == "plus" {
    draw.line(P(x - size, y), P(x + size, y), stroke: (paint: color, thickness: _l(width)))
    draw.line(P(x, y - size), P(x, y + size), stroke: (paint: color, thickness: _l(width)))
  } else if kind == "x" {
    let d = size * 0.7
    draw.line(P(x - d, y - d), P(x + d, y + d), stroke: (paint: color, thickness: _l(width)))
    draw.line(P(x - d, y + d), P(x + d, y - d), stroke: (paint: color, thickness: _l(width)))
  } else if kind == "dot" {
    draw.circle(P(x, y), radius: size * 0.55, fill: color, stroke: none)
  } else if kind == "o" {
    draw.circle(P(x, y), radius: size * 0.8, fill: none, stroke: (paint: color, thickness: _l(width)))
  } else if kind == "o-dot" {
    draw.circle(P(x, y), radius: size * 0.9, fill: white, stroke: (paint: color, thickness: _l(width)))
    draw.circle(P(x, y), radius: size * 0.35, fill: color, stroke: none)
  } else if kind == "sq" {
    draw.rect(P(x - size * 0.7, y - size * 0.7), P(x + size * 0.7, y + size * 0.7), fill: color, stroke: none)
  } else if kind == "diamond" {
    draw.line(P(x, y - size), P(x + size, y), P(x, y + size), P(x - size, y), close: true, fill: color, stroke: none)
  } else if kind == "bar" {
    draw.rect(P(x - size * 0.5, y - size * 3), P(x + size * 0.5, y + size * 3), fill: color, stroke: none)
  }
}

// ===== 图例 =====
#let legend(P, x, y, items, size: 7, dx: 10, dy: 11, sw: 6, kind: "box") = {
  for i in range(items.len()) {
    let it = items.at(i)
    let (col, lab) = (it.at(0), it.at(1))
    let k = if it.len() > 2 { it.at(2) } else { kind }
    let yy = y + i * dy
    if k == "box" {
      draw.rect(P(x, yy - sw / 2), P(x + sw, yy + sw / 2), fill: col, stroke: none)
    } else if k == "plus" {
      mark(P, x + sw / 2, yy, kind: "plus", color: col, size: sw * 0.5)
    } else if k == "line" {
      draw.line(P(x, yy), P(x + sw, yy), stroke: (paint: col, thickness: 0.8pt))
    } else if k == "dash" {
      draw.line(P(x, yy), P(x + sw, yy), stroke: (paint: col, thickness: 0.8pt, dash: "dashed"))
    }
    T(P, x + dx, yy, lab, size: size, anchor: "west")
  }
}

// ===== 小提琴 / 分布轮廓（对称填充） =====
// prof: 数组 (t, w)，t∈[-1,1] 沿长度位置，w∈[0,1] 相对半宽
#let violin(P, cx, cy, len, halfw, prof, fill: blue, stroke: none) = {
  let top = ()
  let bot = ()
  for it in prof {
    let yy = cy + it.at(0) * len / 2
    let ww = it.at(1) * halfw
    top += ((cx - ww, yy),)
    bot += ((cx + ww, yy),)
  }
  let rb = ()
  for i in range(bot.len()) { rb += (bot.at(bot.len() - 1 - i),) }
  bot = rb
  draw.line(..(top + bot).map(p => P(..p)), close: true, fill: fill, stroke: if stroke == none { none } else { stroke })
}

// ===== 常用颜色常量 =====
#let cyan = rgb("#00e0e0")
