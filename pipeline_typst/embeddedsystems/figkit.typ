// ============================================================
//  《嵌入式系统》插图 CeTZ 重绘公用工具
//  约定：
//   - 所有坐标沿用原图像素坐标（左上原点、y 向下），
//     kit(wpx, hpx, wcm) 生成 P(x,y) 把像素换算为 CeTZ 厘米坐标并翻转 y 轴。
//   - 每张图首先画满幅白色底板，固定 canvas 包围盒，避免内容自动裁切导致漂移。
//   - 字号以“原图像素字高”为单位，经 u 换算，随画布缩放保持一致比例。
//   - 文字一律用 text(...) 包裹后再交给 draw.content（CeTZ 0.5.x 规则）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let PI = 3.141592653589793

// 常用配色（与原书插图一致）
#let ink = rgb("#111111")
#let gray = rgb("#808080")
#let lgray = rgb("#c8c8c8")
#let pale = rgb("#f2f2f2")
#let blue = rgb("#1f77b4")
#let lblue = rgb("#9ecae1")
#let dblue = rgb("#204a87")
#let red = rgb("#d62728")
#let green = rgb("#2ca02c")
#let lgreen = rgb("#98df8a")
#let yellow = rgb("#ffd92f")
#let orange = rgb("#ff7f0e")
#let purple = rgb("#9467bd")
#let teal = rgb("#2aa39a")
#let cream = rgb("#fffbe6")
#let pink = rgb("#fadce4")

// 建立像素坐标系工具箱
#let kit(wpx, hpx, wcm: 14.0) = {
  let u = wcm / wpx
  // 像素坐标 -> CeTZ 坐标；返回 (x_cm, -y_cm)
  let P(x, y) = (x * u, -y * u)
  // 原图像素字号 -> Typst pt
  let fs(px) = px * u * 28.35pt

  // 满幅白色底板
  let bg(col: white) = {
    draw.rect((0pt, 0pt), (wpx * u, -hpx * u), fill: col, stroke: none)
  }

  // 矩形框
  let rect(x0, y0, x1, y1, fill: none, stroke: ink, lw: 0.6, radius: 0pt, dash: none) = {
    let st = if stroke == none { none } else if dash == none {
      (paint: stroke, thickness: lw * 1pt)
    } else {
      (paint: stroke, thickness: lw * 1pt, dash: dash)
    }
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st, radius: radius)
  }

  // 椭圆
  let ell(cx, cy, rx, ry, fill: none, stroke: ink, lw: 0.6, angle: 0deg) = {
    let st = if stroke == none { none } else { (paint: stroke, thickness: lw * 1pt) }
    // 用多边形逼近椭圆，便于自定义旋转
    let a = angle
    let pts = ()
    let n = 64
    for i in range(n) {
      let t = 2 * PI * i / n
      let x0 = rx * calc.cos(t)
      let y0 = ry * calc.sin(t)
      pts.push((cx + x0 * calc.cos(a) - y0 * calc.sin(a), cy + x0 * calc.sin(a) + y0 * calc.cos(a)))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), close: true, fill: fill, stroke: st)
  }

  // 圆
  let circ(cx, cy, r, fill: none, stroke: ink, lw: 0.6) = {
    let st = if stroke == none { none } else { (paint: stroke, thickness: lw * 1pt) }
    draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: st)
  }

  // 直线
  let ln(x0, y0, x1, y1, stroke: ink, lw: 0.6, dash: none) = {
    let st = if stroke == none { none } else if dash == none {
      (paint: stroke, thickness: lw * 1pt)
    } else {
      (paint: stroke, thickness: lw * 1pt, dash: dash)
    }
    draw.line(P(x0, y0), P(x1, y1), stroke: st)
  }

  // 折线/多边形
  let pl(pts, stroke: ink, lw: 0.7, fill: none, close: false, dash: none) = {
    let st = if stroke == none { none } else if dash == none {
      (paint: stroke, thickness: lw * 1pt)
    } else {
      (paint: stroke, thickness: lw * 1pt, dash: dash)
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st, fill: fill, close: close)
  }

  // 带箭头线段（默认 stealth 箭头）
  let arr(x0, y0, x1, y1, col: ink, lw: 0.7, both: false, dash: none, scale: 0.55, start: none) = {
    let st = if dash == none { (paint: col, thickness: lw * 1pt) } else { (paint: col, thickness: lw * 1pt, dash: dash) }
    let m = if both {
      (start: if start == none { "stealth" } else { start }, end: "stealth", scale: scale, fill: col)
    } else {
      (end: "stealth", scale: scale, fill: col)
    }
    draw.line(P(x0, y0), P(x1, y1), stroke: st, mark: m)
  }

  // 圆弧（屏幕坐标，角度按 y 向下：0°=右，90°=下）
  let arc(cx, cy, r, a0, a1, stroke: ink, lw: 0.7, fill: none) = {
    let n = 48
    let pts = ()
    for i in range(n + 1) {
      let t = (a0 + (a1 - a0) * i / n) * PI / 180
      pts.push((cx + r * calc.cos(t), cy + r * calc.sin(t)))
    }
    let st = if stroke == none { none } else { (paint: stroke, thickness: lw * 1pt) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st, fill: fill, close: fill != none)
  }

  // 文字（默认居中；anchor 可用 "west"/"east"/"north"/"south" 等）
  let txt(x, y, body, px: 18, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg) = {
    let c = text(size: fs(px), fill: fill, weight: weight, style: style, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }

  // 带框文字（框内居中）
  let box(x0, y0, x1, y1, body, fill: white, stroke: ink, lw: 0.6, px: 18, radius: 0pt, dash: none) = {
    rect(x0, y0, x1, y1, fill: fill, stroke: stroke, lw: lw, radius: radius, dash: dash)
    if body != none {
      txt((x0 + x1) / 2, (y0 + y1) / 2, body, px: px)
    }
  }

  // 竖向 / 横向带箭头时间轴
  let axis_h(x0, y0, x1, y1, col: ink, lw: 0.8) = arr(x0, y0, x1, y1, col: col, lw: lw)
  let axis_v(x0, y0, x1, y1, col: ink, lw: 0.8) = arr(x0, y0, x1, y1, col: col, lw: lw)

  // 竖直双向箭头（表示区间/时隙高度）
  let double_v(x, y0, y1, col: ink, lw: 0.7) = arr(x, y0, x, y1, col: col, lw: lw, both: true, scale: 0.45)

  // 正弦/余弦类平滑曲线采样
  let curve(pts, stroke: ink, lw: 0.8, fill: none, close: false, dash: none) = {
    let st = if stroke == none { none } else if dash == none { (paint: stroke, thickness: lw * 1pt) } else { (paint: stroke, thickness: lw * 1pt, dash: dash) }
    // Catmull-Rom 插值使折线更平滑
    if pts.len() < 2 { return }
    let out = ()
    let n = pts.len()
    for i in range(n - 1) {
      let p0 = pts.at(calc.max(i - 1, 0))
      let p1 = pts.at(i)
      let p2 = pts.at(i + 1)
      let p3 = pts.at(calc.min(i + 2, n - 1))
      for k in range(10) {
        let t = k / 10
        let t2 = t * t
        let t3 = t2 * t
        let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
        let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
        out.push((x, y))
      }
    }
    out.push(pts.at(n - 1))
    draw.line(..out.map(p => P(p.at(0), p.at(1))), stroke: st, fill: fill, close: close)
  }

  (
    u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box,
    axis_h, axis_v, double_v, curve,
  )
}
