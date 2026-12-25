// ============================================================
//  计算生理学 —— 科学线图公共绘图辅助（CeTZ 0.5.3）
//  所有坐标沿用原图像素（左上原点、y 向下），由 u 换算为 cm。
//  提供：折线、坐标框/刻度、文本、图例、矩形/圆/箭头等基础件。
// ============================================================
#import "@preview/cetz:0.5.3": draw

// 像素坐标 → CeTZ 画布坐标（y 轴翻转）
#let p-pt(x, y, u) = (x * u, -y * u)

// 折线：pts 为像素坐标数组 ((x, y), ...)
#let p-line(u, pts, color: rgb("#386cb0"), thickness: 1.1pt, dash: none, closed: false) = {
  if pts.len() < 2 { return }
  let out = ()
  for q in pts { out = out + (p-pt(q.at(0), q.at(1), u),) }
  if closed { out = out + (out.at(0),) }
  draw.line(..out, stroke: (paint: color, thickness: thickness, dash: dash))
}

// 矩形（由左上/右下像素坐标给出）
#let p-rect(u, x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
  draw.rect(p-pt(x0, y0, u), p-pt(x1, y1, u), fill: fill, stroke: stroke, radius: radius)
}

// 圆（像素坐标圆心与半径）
#let p-circle(u, cx, cy, r, fill: none, stroke: none) = {
  draw.circle(p-pt(cx, cy, u), radius: r * u, fill: fill, stroke: stroke)
}

// 椭圆近似：用多边形折线绘制（像素坐标）
#let p-ellipse(u, cx, cy, rx, ry, fill: none, stroke: none, n: 48, angle: 0deg) = {
  let a = angle.deg() * calc.pi / 180
  let pts = ()
  for i in range(n) {
    let t = 2 * calc.pi * i / n
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts = pts + (p-pt(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a), u),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 文本：x/y 为像素坐标；anchor 取 cetz 标准方位（"center"/"north"/"south"/"east"/"west" 等）
#let p-text(u, x, y, body, size: 9pt, anchor: "center", fill: rgb("#222222"), font: "Arial", angle: 0deg, weight: "regular") = {
  let t = text(font: font, size: size, fill: fill, weight: weight, body)
  let t = if angle == 0deg { t } else { text(font: font, size: size, fill: fill, weight: weight, rotate(angle, reflow: true, body)) }
  draw.content(p-pt(x, y, u), t, anchor: anchor)
}

// 坐标框：只画左轴 + 下轴（despine）或整框
#let p-frame(u, x0, y0, x1, y1, boxed: false, color: rgb("#333333"), lw: 0.85pt) = {
  draw.line(p-pt(x0, y0, u), p-pt(x0, y1, u), stroke: (paint: color, thickness: lw))
  draw.line(p-pt(x0, y1, u), p-pt(x1, y1, u), stroke: (paint: color, thickness: lw))
  if boxed {
    draw.line(p-pt(x0, y0, u), p-pt(x1, y0, u), stroke: (paint: color, thickness: lw))
    draw.line(p-pt(x1, y0, u), p-pt(x1, y1, u), stroke: (paint: color, thickness: lw))
  }
}

// x 轴刻度（刻度朝内，标签在轴下）
#let p-xticks(u, ticks, labels, y1, fs: 9pt, len: 5, color: rgb("#333333"), lw: 0.85pt, label-dy: 7, fill: rgb("#222222"), outward: false) = {
  let s = if outward { 1 } else { -1 }
  for (i, x) in ticks.enumerate() {
    draw.line(p-pt(x, y1, u), p-pt(x, y1 + s * len, u), stroke: (paint: color, thickness: lw))
    if i < labels.len() and labels.at(i) != none {
      p-text(u, x, y1 + label-dy, labels.at(i), size: fs, anchor: "north", fill: fill)
    }
  }
}

// y 轴刻度（刻度朝内，标签在轴左）
#let p-yticks(u, ticks, labels, x0, fs: 9pt, len: 5, color: rgb("#333333"), lw: 0.85pt, label-dx: 7, fill: rgb("#222222"), outward: false) = {
  let s = if outward { -1 } else { 1 }
  for (i, y) in ticks.enumerate() {
    draw.line(p-pt(x0, y, u), p-pt(x0 + s * len, y, u), stroke: (paint: color, thickness: lw))
    if i < labels.len() and labels.at(i) != none {
      p-text(u, x0 - label-dx, y, labels.at(i), size: fs, anchor: "east", fill: fill)
    }
  }
}

// 上/右边框刻度（用于全框科学图）
#let p-xticks-top(u, ticks, y0, len: 5, color: rgb("#333333"), lw: 0.85pt) = {
  for x in ticks {
    draw.line(p-pt(x, y0, u), p-pt(x, y0 + len, u), stroke: (paint: color, thickness: lw))
  }
}
#let p-yticks-right(u, ticks, x1, len: 5, color: rgb("#333333"), lw: 0.85pt) = {
  for y in ticks {
    draw.line(p-pt(x1, y, u), p-pt(x1 - len, y, u), stroke: (paint: color, thickness: lw))
  }
}

// 坐标轴标题
#let p-xlabel(u, x, y, body, size: 11pt, fill: rgb("#222222")) = {
  p-text(u, x, y, body, size: size, anchor: "center", fill: fill)
}
#let p-ylabel(u, x, y, body, size: 11pt, fill: rgb("#222222")) = {
  p-text(u, x, y, body, size: size, anchor: "center", fill: fill, angle: -90deg)
}

// 图例：box 为像素外框；rows 每项 (颜色, 虚线样式, 标签 content)
#let p-legend(u, box, rows, fs: 9pt, swatch: 24, lw: 1.1pt, pad: 9) = {
  let (x0, y0, x1, y1) = box
  draw.rect(p-pt(x0, y0, u), p-pt(x1, y1, u), fill: white, stroke: 0.7pt + rgb("#cccccc"), radius: 3pt)
  let n = rows.len()
  let rh = (y1 - y0 - 2 * pad) / n
  for (i, r) in rows.enumerate() {
    let cy = y0 + pad + rh * (i + 0.5)
    draw.line(p-pt(x0 + pad + 2, cy, u), p-pt(x0 + pad + 2 + swatch, cy, u), stroke: (paint: r.at(0), thickness: lw, dash: r.at(1)))
    draw.content(p-pt(x0 + pad + swatch + 9, cy, u), text(font: "Arial", size: fs, fill: rgb("#222222"), r.at(2)), anchor: "west")
  }
}

// 箭头（像素坐标）
#let p-arrow(u, x0, y0, x1, y1, color: rgb("#222222"), lw: 1.1pt, head: 9) = {
  draw.line(p-pt(x0, y0, u), p-pt(x1, y1, u), stroke: (paint: color, thickness: lw))
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  if L == 0 { return }
  let ux = dx / L
  let uy = dy / L
  let bx = x1 - ux * head
  let by = y1 - uy * head
  let w = head * 0.42
  draw.line(
    p-pt(x1, y1, u), p-pt(bx - uy * w, by + ux * w, u),
    p-pt(bx + uy * w, by - ux * w, u), p-pt(x1, y1, u),
    stroke: (paint: color, thickness: lw),
  )
}
