// ============================================================
//  bandit 插图 CeTZ 重绘公用工具
//  约定：
//   - 所有坐标沿用原图像素坐标（左上原点、y 向下），
//     由 kit(wpx, hpx, wcm) 换算成厘米坐标并翻转 y 轴。
//   - 每张图先画满幅白色底板，固定 canvas 包围盒，避免自动裁切。
//   - 文字一律用 text(...) 包裹后再交给 draw.content（CeTZ 0.5.x 规则）。
//   - 所有图统一使用 @preview/cetz:0.5.3。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let gray = rgb("#808080")
#let lgray = rgb("#c3c3c3")
#let mgray = rgb("#8c8c8c")

// 构造描边参数；dash 为 none 时画实线
#let st(col, t, dash: none, cap: "butt") = {
  if dash == none { (paint: col, thickness: t, cap: cap) } else { (paint: col, thickness: t, dash: dash, cap: cap) }
}

// 按原图像素宽度 wcm 建立页面并生成像素坐标工具箱
#let kit(wpx, hpx, wcm: 14.0) = {
  let u = wcm / wpx
  // 像素 → CeTZ 坐标（y 翻转）
  let P(x, y) = (x * u, -y * u)
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt, inset: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius, inset: inset)
  }
  let circle(x, y, r, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  // 椭圆（中心 x, y；半径 rx, ry）
  let ell(x, y, rx, ry, fill: none, stroke: none) = {
    draw.ellipse(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
  }
  let ln(a, b, stroke: none, mark: none, dash: none) = {
    if stroke == none { stroke = st(ink, 0.6pt, dash: dash) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: mark)
  }
  // 带箭头线段（默认 stealth 箭头）
  let arr(a, b, col: ink, t: 0.8pt, scale: 0.55, both: false, dash: none) = {
    let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  // 折线（像素坐标序列）
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 平滑折线（Catmull-Rom）
  let curve(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.9pt) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 三次贝塞尔路径：pts 为 (x, y) 序列，首点为起点，其后每三个一组为控制点与终点
  let bez(pts, stroke: none, fill: none, close: false) = {
    if stroke == none { stroke = st(ink, 0.9pt) }
    draw.bezier(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 像素弧线（CeTZ 角度按 y 向上计算）：中心 (cx, cy)，半径 r，起止角（屏幕坐标，向下为正）
  let arc(cx, cy, r, a0, a1, stroke: none) = {
    if stroke == none { stroke = st(ink, 0.9pt) }
    // 屏幕角 → 数学角取负
    draw.arc(P(cx, cy), start: -a1, stop: -a0, radius: r * u, stroke: stroke, mode: "center")
  }
  let txt(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg, font: none) = {
    let c = if font == none { text(size: size, fill: fill, weight: weight, style: style, body) } else { text(size: size, fill: fill, weight: weight, style: style, font: font, body) }
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  // 坐标轴：从 a 到 b，末端带箭头
  let axis(a, b, col: ink, t: 0.9pt, scale: 0.6) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (end: "stealth", scale: scale, fill: col))
  }
  // 小实心圆点
  let dot(x, y, r: 3, col: ink) = {
    draw.circle(P(x, y), radius: r * u, fill: col, stroke: none)
  }
  // 空心圆点
  let odot(x, y, r: 3, col: ink, t: 0.7pt) = {
    draw.circle(P(x, y), radius: r * u, fill: white, stroke: st(col, t))
  }
  (
    u: u, P: P, rect: rect, circle: circle, ell: ell, ln: ln, arr: arr,
    pl: pl, curve: curve, bez: bez, arc: arc, txt: txt, axis: axis, dot: dot, odot: odot,
  )
}
