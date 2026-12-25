// ============================================================
//  hyperparametertuning 矢量重绘公共助手
//  约定：所有坐标均为「原图像素坐标（左上原点、y 向下）」，
//  由各图设置 u = 画布宽 / 原图宽，在 canvas(length: 1cm) 内
//  通过 lbl/seg/poly 等助手自动换算为 cm 坐标并翻转 y 轴。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let muted = rgb("#555555")
#let gridcol = rgb("#e4e4e4")
#let frame-col = rgb("#333333")
// ggplot2 默认离散色板（5 色 / 8 色）
#let gcols5 = (rgb("#F8766D"), rgb("#A3A500"), rgb("#00BF7D"), rgb("#00B0F6"), rgb("#E76BF3"))
#let gcols8 = (rgb("#F8766D"), rgb("#CD9600"), rgb("#7CAE00"), rgb("#00BE67"), rgb("#00BFC4"), rgb("#00A9FF"), rgb("#C77CFF"), rgb("#FF61CC"))

#let cfont = ("Times New Roman", "Noto Serif SC")
#let sfont = ("Noto Sans SC", "Times New Roman")

// 文字标签：x, y 为原图像素坐标
#let lbl(u, x, y, body, size: 9pt, fill: ink, anchor: "center", weight: "regular", rot: 0deg, font: cfont, style: "normal") = {
  let b = if type(body) in (str, float, int) { [#str(body)] } else { body }
  let c = text(font: font, size: size, fill: fill, weight: weight, style: style, lang: "zh", region: "cn", b)
  if rot != 0deg { c = rotate(rot, reflow: true, c) }
  draw.content((x * u, -y * u), c, anchor: anchor)
}

// 线段
#let seg(u, x1, y1, x2, y2, color: ink, thick: 0.8pt, dash: none) = {
  let st = if dash == none { (paint: color, thickness: thick) } else { (paint: color, thickness: thick, dash: dash) }
  draw.line((x1 * u, -y1 * u), (x2 * u, -y2 * u), stroke: st)
}

// 折线 / 多边形（保护空数组）
#let poly(u, pts, color: ink, thick: 0.9pt, fill: none, close: false, dash: none) = {
  if pts.len() < 2 { return }
  let pp = ()
  for p in pts { pp.push((p.at(0) * u, -p.at(1) * u)) }
  let st = if color == none { none } else if dash == none { (paint: color, thickness: thick) } else { (paint: color, thickness: thick, dash: dash) }
  draw.line(..pp, fill: fill, stroke: st, close: close)
}

// 平滑曲线：Catmull-Rom 样条采样为密集折线（ggplot 平滑曲线用）
#let spline(u, pts, color: ink, thick: 0.9pt) = {
  if pts.len() < 2 { return }
  let p = pts.map(q => (q.at(0), q.at(1)))
  let n = p.len()
  let out = ()
  let steps = 6
  for i in range(n - 1) {
    let p0 = if i == 0 { p.at(0) } else { p.at(i - 1) }
    let p1 = p.at(i)
    let p2 = p.at(i + 1)
    let p3 = if i + 2 < n { p.at(i + 2) } else { p.at(i + 1) }
    for s in range(steps) {
      let t = s / steps
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(p.at(n - 1))
  poly(u, out, color: color, thick: thick)
}

// 矩形
#let rect(u, x0, y0, x1, y1, fill: none, color: ink, thick: 0.8pt, radius: 0, dash: none) = {
  let st = if color == none { none } else if dash == none { (paint: color, thickness: thick) } else { (paint: color, thickness: thick, dash: dash) }
  draw.rect((x0 * u, -y0 * u), (x1 * u, -y1 * u), fill: fill, stroke: st, radius: radius)
}

// 圆 / 点
#let circ(u, cx, cy, r, fill: ink, color: none, thick: 0.8pt) = {
  let st = if color == none { none } else { (paint: color, thickness: thick) }
  draw.circle((cx * u, -cy * u), radius: r * u, fill: fill, stroke: st)
}

// 椭圆
#let oval(u, cx, cy, rx, ry, fill: none, color: ink, thick: 0.8pt, dash: none) = {
  let st = if color == none { none } else if dash == none { (paint: color, thickness: thick) } else { (paint: color, thickness: thick, dash: dash) }
  draw.circle((cx * u, -cy * u), radius: (rx * u, ry * u), fill: fill, stroke: st)
}

// 带箭头线段
#let arr(u, x1, y1, x2, y2, color: ink, thick: 0.8pt, dash: none, scale: 0.55) = {
  let st = if dash == none { (paint: color, thickness: thick) } else { (paint: color, thickness: thick, dash: dash) }
  draw.line((x1 * u, -y1 * u), (x2 * u, -y2 * u), stroke: st, mark: (end: "stealth", scale: scale, fill: color))
}

// 圆弧（y 向下坐标系：角度按屏幕顺时针为正，start/stop 用度）
#let arc-s(u, cx, cy, r, a0, a1, color: ink, thick: 0.8pt, dash: none) = {
  // 在屏幕坐标采样生成折线，避免 CeTZ 弧方向坑
  let pts = ()
  let n = int(calc.max(8, calc.abs(a1 - a0) / 4))
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  poly(u, pts, color: color, thick: thick, dash: dash)
}
