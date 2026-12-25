// =====================================================================
// 证据软件工程（evidencesoftware）第 10–15 章矢量插图公共工具
// 约定：所有坐标沿用原图像素（左上原点、y 向下），P(x,y) 翻转 y 轴；
//       字号/线宽用原图像素单位换算（L(px)），缩放后与原图比例一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")
#let red = rgb("#e60000")
#let blue = rgb("#0000e6")
#let green = rgb("#00b000")
#let cyan = rgb("#00d5d5")
#let magenta = rgb("#d000d0")
#let orange = rgb("#ff8c00")
#let brown = rgb("#9a4d00")
#let gray = rgb("#7f7f7f")
#let lgray = rgb("#d9d9d9")
#let purple = rgb("#8e44ad")
#let pink = rgb("#ff69b4")
#let yellow = rgb("#f2e600")

  // fs: 字号缩放系数（auto = 按原图像素换算，但不超过 10.5pt；个别图可显式覆盖）
#let kit(W, H, wcm, ox: 0, oy: 0, fs: auto) = {
  let u = wcm / W
  let P(x, y) = ((x - ox) * u, -(y - oy) * u)
  // U: 几何尺寸（线宽/半径，按原图比例不缩放）；L: 字号（按 fs 缩放）
  let U(px) = px * u * 1cm
  let f = if fs == auto { 1.0 } else { fs }
  let L(px) = if fs == auto { calc.min(px * u * 1cm, 10.5pt) } else { px * u * fs * 1cm }

  // 描边参数（dash: "dashed" / "dotted" / none）
  let st(c: ink, w: 1.5, dash: none) = {
    if dash == none {
      stroke(paint: c, thickness: U(w), cap: "round", join: "round")
    } else {
      (paint: c, thickness: U(w), dash: dash, cap: "round", join: "round")
    }
  }

  // 折线/多边形
  let line(pts, c: ink, w: 1.5, dash: none, close: false, fill: none) = {
    let pp = pts.map(p => P(p.at(0), p.at(1)))
    draw.line(..pp, stroke: st(c: c, w: w, dash: dash), close: close, fill: fill)
  }

  // 矩形
  let rect(x0, y0, x1, y1, fill: none, c: ink, w: 1.4, dash: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st(c: c, w: w, dash: dash), radius: radius)
  }

  // 圆
  let circle(x, y, r, fill: none, c: ink, w: 1.4, dash: none) = {
    draw.circle(P(x, y), radius: U(r), fill: fill, stroke: st(c: c, w: w, dash: dash))
  }

  // 椭圆（CeTZ 0.5 支持 radius 为长度数组）
  let ellipse(x, y, rx, ry, fill: none, c: ink, w: 1.4, dash: none) = {
    draw.circle(P(x, y), radius: (U(rx), U(ry)), fill: fill, stroke: st(c: c, w: w, dash: dash))
  }

  // 文字
  let txt(x, y, body, px: 14, c: ink, anchor: "center", weight: "regular", style: "normal", font: ("Times New Roman", "Noto Serif SC")) = {
    draw.content(P(x, y), anchor: anchor, text(size: L(px), fill: c, weight: weight, style: style, font: font, body))
  }

  // 旋转文字（deg 逆时针为正）
  let rtxt(x, y, deg, body, px: 14, c: ink) = {
    draw.content(P(x, y), anchor: "center", rotate(deg, reflow: true, text(size: L(px), fill: c, font: ("Times New Roman", "Noto Serif SC"), body)))
  }

  // 常用数据点标记
  let mark(x, y, kind: "circle", r: 2.4, c: ink, w: 1.5, fill: none) = {
    if kind == "circle" or kind == "open-circle" {
      let fl = if fill == none { white } else { fill }
      if kind == "circle" and fill != none {
        draw.circle(P(x, y), radius: U(r), fill: fill, stroke: st(c: c, w: w))
      } else {
        draw.circle(P(x, y), radius: U(r), fill: fl, stroke: st(c: c, w: w))
      }
    } else if kind == "square" {
      let f = if fill == none { white } else { fill }
      draw.rect(P(x - r, y - r), P(x + r, y + r), fill: f, stroke: st(c: c, w: w))
    } else if kind == "tri" {
      let f = if fill == none { white } else { fill }
      let pp = ((x, y - r * 1.15), (x + r * 1.1, y + r * 0.9), (x - r * 1.1, y + r * 0.9)).map(p => P(p.at(0), p.at(1)))
      draw.line(..pp, close: true, fill: f, stroke: st(c: c, w: w))
    } else if kind == "plus" {
      draw.line(P(x - r, y), P(x + r, y), stroke: st(c: c, w: w))
      draw.line(P(x, y - r), P(x, y + r), stroke: st(c: c, w: w))
    } else if kind == "x" {
      draw.line(P(x - r, y - r), P(x + r, y + r), stroke: st(c: c, w: w))
      draw.line(P(x - r, y + r), P(x + r, y - r), stroke: st(c: c, w: w))
    } else if kind == "diamond" {
      let f = if fill == none { white } else { fill }
      let pp = ((x, y - r * 1.25), (x + r, y), (x, y + r * 1.25), (x - r, y)).map(p => P(p.at(0), p.at(1)))
      draw.line(..pp, close: true, fill: f, stroke: st(c: c, w: w))
    }
  }

  // 箭头：从 a 到 b，手绘实心箭头翼
  let arrow(a, b, c: ink, w: 1.6, head: 9) = {
    let (ax, ay) = (a.at(0), a.at(1))
    let (bx, by) = (b.at(0), b.at(1))
    let dx = bx - ax
    let dy = by - ay
    let len = calc.sqrt(dx * dx + dy * dy)
    if len > 0.001 {
      let ux = dx / len
      let uy = dy / len
      let px = -uy
      let py = ux
      let basex = bx - ux * head
      let basey = by - uy * head
      let half = head * 0.42
      let p1 = P(bx, by)
      let p2 = P(basex + px * half, basey + py * half)
      let p3 = P(basex - px * half, basey - py * half)
      draw.line(P(ax, ay), P(basex, basey), stroke: st(c: c, w: w))
      draw.line(p1, p2, p3, close: true, fill: c, stroke: st(c: c, w: w * 0.6))
    }
  }

  // 双箭头
  let darrow(a, b, c: ink, w: 1.5, head: 8) = {
    let (ax, ay) = (a.at(0), a.at(1))
    let (bx, by) = (b.at(0), b.at(1))
    let dx = bx - ax
    let dy = by - ay
    let len = calc.sqrt(dx * dx + dy * dy)
    if len > 0.001 {
      let ux = dx / len
      let uy = dy / len
      let px = -uy
      let py = ux
      let half = head * 0.42
      draw.line(P(ax, ay), P(bx, by), stroke: st(c: c, w: w))
      let b1 = P(bx, by)
      let b2 = P(bx - ux * head + px * half, by - uy * head + py * half)
      let b3 = P(bx - ux * head - px * half, by - uy * head - py * half)
      draw.line(b1, b2, b3, close: true, fill: c, stroke: st(c: c, w: w * 0.6))
      let a1 = P(ax, ay)
      let a2 = P(ax + ux * head + px * half, ay + uy * head + py * half)
      let a3 = P(ax + ux * head - px * half, ay + uy * head - py * half)
      draw.line(a1, a2, a3, close: true, fill: c, stroke: st(c: c, w: w * 0.6))
    }
  }

  // Catmull-Rom 平滑插值：输入 [(x,y),...] 返回加密折线点
  let smooth(pts, sub: 8) = {
    if pts.len() < 3 { return pts }
    let out = ()
    for i in range(pts.len() - 1) {
      let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
      let p1 = pts.at(i)
      let p2 = pts.at(i + 1)
      let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
      for k in range(sub) {
        let t = k / sub
        let t2 = t * t
        let t3 = t2 * t
        let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
        let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
        out.push((x, y))
      }
    }
    out.push(pts.at(pts.len() - 1))
    out
  }

  // 坐标轴：x0..x1 水平轴、y0..y1 垂直轴（像素坐标），带刻度与刻度标签
  // xt: ((pos_px, label), ...)，yt: ((pos_px, label), ...)
  let axes(x0, y0, x1, y1, xt: (), yt: (), c: ink, w: 1.8, tick: 6, px: 13, xlabel: none, ylabel: none, lx: 0, ly: 0, tick-side: "out") = {
    draw.line(P(x0, y0), P(x1, y0), stroke: st(c: c, w: w))
    draw.line(P(x0, y0), P(x0, y1), stroke: st(c: c, w: w))
    for (xp, lab) in xt {
      let d = if tick-side == "in" { tick } else { tick }
      if tick-side == "in" { draw.line(P(xp, y0 + d), P(xp, y0), stroke: st(c: c, w: w * 0.8)) }
      else { draw.line(P(xp, y0), P(xp, y0 + d), stroke: st(c: c, w: w * 0.8)) }
      if lab != none {
        txt(xp, y0 + tick + px * 0.75, lab, px: px, c: c, anchor: "north")
      }
    }
    for (yp, lab) in yt {
      draw.line(P(x0, yp), P(x0 - tick, yp), stroke: st(c: c, w: w * 0.8))
      if lab != none {
        txt(x0 - tick - px * 0.35, yp, lab, px: px, c: c, anchor: "east")
      }
    }
    if xlabel != none {
      if lx == 0 { lx = (x0 + x1) / 2 }
      txt(lx, y0 + tick + px * 2.35, xlabel, px: px * 1.15, c: c, anchor: "center")
    }
    if ylabel != none {
      if ly == 0 { ly = (y0 + y1) / 2 }
      rtxt(x0 - tick - px * 2.4, ly, 90deg, ylabel, px: px * 1.15, c: c)
    }
  }

  // 刻度线（不含标签），用于次刻度
  let ticks(x0, y0, x1, y1, xs: (), ys: (), c: ink, w: 1.4, len: 4) = {
    for xp in xs { draw.line(P(xp, y0), P(xp, y0 + len), stroke: st(c: c, w: w)) }
    for yp in ys { draw.line(P(x0, yp), P(x0 - len, yp), stroke: st(c: c, w: w)) }
  }

  // 画布外框（白底）
  let bg() = draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  (W: W, H: H, wcm: wcm, u: u, fs: f, P: P, L: L, st: st, line: line, rect: rect, circle: circle, ellipse: ellipse, txt: txt, rtxt: rtxt, mark: mark, arrow: arrow, darrow: darrow, smooth: smooth, axes: axes, ticks: ticks, bg: bg)
}

// Catmull-Rom 平滑插值（全局版，供不愿解构 kit 的文件使用）
#let smooth(pts, sub: 8) = {
  if pts.len() < 3 { return pts }
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
    for k in range(sub) {
      let t = k / sub
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(pts.len() - 1))
  out
}
