// =====================================================================
// 辐射带各图 CeTZ 重绘的公共绘图辅助
//   * 坐标沿用原图像素（左上原点、y 向下），P(x, y, u) 换算为 cm；
//   * smooth 用 Catmull-Rom 样条把少量控制点插值为光滑折线；
//   * 所有函数只做坐标计算或显式 draw.*，可在 canvas 内直接调用。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 调色板（取自原图常用色）
#let ink   = rgb("#1a1a1a")
#let gray  = rgb("#8c8c8c")
#let lgray = rgb("#d9d9d9")
#let blue  = rgb("#1f5fd0")
#let lblue = rgb("#2f7fd6")
#let red   = rgb("#d62728")
#let dred  = rgb("#b01818")
#let orange = rgb("#e07b1a")
#let green = rgb("#2c8c3a")
#let purple = rgb("#7b3f9e")

// 字体
#let pfont = ("Arial", "Noto Sans SC")
#let sfont = ("Times New Roman", "Noto Serif SC")
#let cfont = ("Noto Sans SC", "Arial")

// 像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y, u) = (x * u, -y * u)
// 线条宽度：以原图像素为单位换算
#let lw(px, u) = px * u * 28.346 * 1pt

// Catmull-Rom 样条插值（仅输出坐标点，不调用 draw）
#let smooth(ps, seg: 8) = {
  let out = ()
  let n = ps.len()
  if n == 0 { out }
  else if n == 1 { ps }
  else {
    for i in range(n - 1) {
      let p0 = ps.at(calc.max(i - 1, 0))
      let p1 = ps.at(i)
      let p2 = ps.at(i + 1)
      let p3 = ps.at(calc.min(i + 2, n - 1))
      for k in range(seg) {
        let t = k / seg
        let t2 = t * t
        let t3 = t2 * t
        let f(a, b, c, d) = 0.5 * (2 * b + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
        out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
      }
    }
    out.push(ps.at(n - 1))
    out
  }
}

// 坐标变换列表
#let tr(ps, u) = ps.map(p => (p.at(0) * u, -p.at(1) * u))

// 光滑曲线
#let curve(ps, u, color: ink, w: 1pt, seg: 8, close: false, dash: none, fill: none) = {
  let d = if close { 0 } else { none }
  if close {
    draw.line(..tr(smooth(ps, seg: seg), u), close: true, fill: fill, stroke: (paint: color, thickness: w, dash: dash))
  } else {
    draw.line(..tr(smooth(ps, seg: seg), u), stroke: (paint: color, thickness: w, dash: dash))
  }
}

// 折线（直接连接）
#let poly(ps, u, fill: none, color: ink, w: 1pt, close: true, dash: none) = {
  draw.line(..tr(ps, u), close: close, fill: fill, stroke: (paint: color, thickness: w, dash: dash))
}

// 直线段
#let seg(a, b, u, color: ink, w: 1pt, dash: none) = {
  draw.line(P(a.at(0), a.at(1), u), P(b.at(0), b.at(1), u), stroke: (paint: color, thickness: w, dash: dash))
}

// 箭头
#let arrow(a, b, u, color: ink, w: 1pt, dash: none, scale: 0.65, start: false, end: true) = {
  let mk = if start and end {
    (start: ">", end: ">", fill: color, scale: scale)
  } else if start {
    (start: ">", fill: color, scale: scale)
  } else {
    (end: ">", fill: color, scale: scale)
  }
  draw.line(P(a.at(0), a.at(1), u), P(b.at(0), b.at(1), u), stroke: (paint: color, thickness: w, dash: dash), mark: mk)
}

// 文本
#let txt(x, y, u, body, size: 8pt, color: ink, anchor: "center", weight: "regular", font: pfont) = {
  draw.content(P(x, y, u), anchor: anchor, text(font: font, size: size, fill: color, weight: weight, body))
}

// 竖排/旋转文本（-90°，从下向上读）
#let rtxt(x, y, u, body, size: 8pt, color: ink, anchor: "center", font: pfont) = {
  draw.content(P(x, y, u), anchor: anchor, rotate(-90deg, reflow: true, text(font: font, size: size, fill: color, body)))
}

// 圆/椭圆
#let circ(x, y, r, u, fill: none, color: ink, w: 1pt) = {
  draw.circle(P(x, y, u), radius: r * u, fill: fill, stroke: if color == none { none } else { (paint: color, thickness: w) })
}
#let oval(x, y, rx, ry, u, fill: none, color: ink, w: 1pt, dash: none) = {
  draw.circle(P(x, y, u), radius: (rx * u, ry * u), fill: fill, stroke: if color == none { none } else { (paint: color, thickness: w, dash: dash) })
}

// 白底矩形（固定页面 bbox）
#let bg(W, H, u) = {
  draw.rect(P(0, 0, u), P(W, H, u), fill: white, stroke: none)
}
