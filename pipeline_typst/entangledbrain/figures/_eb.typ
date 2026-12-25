// =====================================================================
// entangledbrain 插图公共 CeTZ 辅助（手写矢量图基础设施）
// 统一字体、颜色、像素坐标换算(P: 左上原点)、文字、直线/箭头、曲线、椭圆
// =====================================================================
#import "@preview/cetz:0.5.3": draw

#let FONT = ("Times New Roman", "Noto Serif SC")
#let ink = rgb("#1b1b1b")
#let gray = rgb("#8a8a8a")
#let mgray = rgb("#b9b9b9")
#let lgray = rgb("#e2e2e2")
#let bgray = rgb("#efefef")
#let blue = rgb("#4a7ebb")
#let lightblue = rgb("#bcd2ee")
#let red = rgb("#b83b32")
#let orange = rgb("#d98c3f")
#let green = rgb("#6a9a55")
#let purple = rgb("#8064a2")

#let P(x, y, u) = (x * u, -y * u)

// 统一文字绘制：坐标采用原图像素、y 向下
#let txt(x, y, u, body, size: 9pt, anchor: "center", fill: ink, weight: "regular", ..args) = {
  draw.content(P(x, y, u), anchor: anchor,
    text(font: FONT, size: size * 0.6, fill: fill, weight: weight, lang: "en", ..args, body))
}

// 直线（可虚线）与箭头
#let ln(a, b, u, stroke: 1pt, color: ink, dash: none) = {
  draw.line(P(a.at(0), a.at(1), u), P(b.at(0), b.at(1), u),
    stroke: (paint: color, thickness: stroke, dash: dash))
}
#let arr(a, b, u, stroke: 1.2pt, color: ink, scale: 0.38, dash: none) = {
  draw.line(P(a.at(0), a.at(1), u), P(b.at(0), b.at(1), u),
    stroke: (paint: color, thickness: stroke, dash: dash),
    mark: (end: "stealth", scale: scale, fill: color))
}
#let arr2(a, b, u, stroke: 1.1pt, color: ink, scale: 0.34) = {
  draw.line(P(a.at(0), a.at(1), u), P(b.at(0), b.at(1), u),
    stroke: (paint: color, thickness: stroke),
    mark: (start: "stealth", end: "stealth", scale: scale, fill: color))
}

// 折线 / 平滑曲线（catmull-rom 近似，points 为像素坐标）
#let pline(pts, u, stroke: 1pt, color: ink, closed: false, fill: none, dash: none) = {
  let path = ()
  for p in pts { path.push(P(p.at(0), p.at(1), u)) }
  if closed {
    draw.line(..path, close: true, fill: fill, stroke: (paint: color, thickness: stroke, dash: dash))
  } else {
    draw.line(..path, stroke: (paint: color, thickness: stroke, dash: dash))
  }
}
#let curve(pts, u, stroke: 1pt, color: ink, fill: none, closed: false, dash: none) = {
  let path = ()
  for p in pts { path.push(P(p.at(0), p.at(1), u)) }
  draw.line(..path, fill: fill, close: closed, stroke: (paint: color, thickness: stroke, dash: dash))
}

// 椭圆/圆/矩形
#let ell(cx, cy, rx, ry, u, stroke: 1pt, color: ink, fill: none, dash: none) = {
  let path = ()
  for k in range(0, 40) {
    let a = k / 40 * 2 * calc.pi
    path.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a), u))
  }
  draw.line(..path, close: true, fill: fill, stroke: (paint: color, thickness: stroke, dash: dash))
}
#let circ(cx, cy, r, u, stroke: 1pt, color: ink, fill: none) = {
  draw.circle(P(cx, cy, u), radius: r * u, fill: fill, stroke: (paint: color, thickness: stroke))
}
#let rect(x, y, w, h, u, stroke: 1pt, color: ink, fill: none, radius: 0pt, dash: none) = {
  draw.rect(P(x, y, u), P(x + w, y + h, u), fill: fill,
    stroke: (paint: color, thickness: stroke, dash: dash), radius: radius)
}

// 虚线云状装饰（用椭圆代替，保留语义）
#let cloud(cx, cy, rx, ry, u, stroke: 1pt, color: gray) = {
  ell(cx, cy, rx, ry, u, stroke: stroke, color: color, dash: (4pt, 3pt))
}

// 简化大鼠轮廓（侧面，头朝右）：cx,cy 为身体中心，s 为缩放
#let rat(cx, cy, s, u, fill: rgb("#e0e0e0"), stroke: 1.1pt) = {
  // 身体与头
  curve(((cx - 98 * s, cy + 8 * s), (cx - 82 * s, cy - 28 * s), (cx - 34 * s, cy - 46 * s),
    (cx + 26 * s, cy - 44 * s), (cx + 66 * s, cy - 34 * s), (cx + 92 * s, cy - 30 * s),
    (cx + 122 * s, cy - 22 * s), (cx + 138 * s, cy - 4 * s), (cx + 130 * s, cy + 12 * s),
    (cx + 104 * s, cy + 16 * s), (cx + 72 * s, cy + 10 * s), (cx + 36 * s, cy + 22 * s),
    (cx - 8 * s, cy + 30 * s), (cx - 52 * s, cy + 34 * s), (cx - 82 * s, cy + 28 * s)), u,
    stroke: stroke, color: ink, fill: fill, closed: true)
  // 耳朵
  curve(((cx + 60 * s, cy - 38 * s), (cx + 64 * s, cy - 62 * s), (cx + 86 * s, cy - 58 * s),
    (cx + 88 * s, cy - 34 * s)), u, stroke: stroke, color: ink, fill: rgb("#d0d0d0"), closed: true)
  // 眼、鼻、须
  circ(cx + 112 * s, cy - 12 * s, 3.4 * s, u, stroke: 0pt, fill: ink)
  circ(cx + 136 * s, cy - 2 * s, 2.6 * s, u, stroke: 0pt, fill: ink)
  for i in range(0, 3) {
    ln((cx + 124 * s, cy + 2 * s + i * 3 * s), (cx + 154 * s, cy + (i - 1) * 5 * s), u,
      stroke: 0.45pt, color: ink)
  }
  // 四肢
  for dx in (-62, -46, 34, 58) {
    pline(((cx + dx * s, cy + 26 * s), (cx + (dx - 2) * s, cy + 44 * s),
      (cx + (dx + 12) * s, cy + 46 * s)), u, stroke: 1.8pt, color: ink)
  }
  // 尾巴
  curve(((cx - 98 * s, cy + 14 * s), (cx - 134 * s, cy + 26 * s), (cx - 158 * s, cy + 46 * s)), u,
    stroke: 2.2pt, color: rgb("#444444"))
}

// 扬声器图标（朝右，灰色号角）
#let speaker(cx, cy, s, u) = {
  curve(((cx - 40 * s, cy - 14 * s), (cx - 20 * s, cy - 20 * s), (cx + 2 * s, cy - 36 * s),
    (cx + 22 * s, cy - 32 * s), (cx + 22 * s, cy + 32 * s), (cx + 2 * s, cy + 36 * s),
    (cx - 20 * s, cy + 20 * s), (cx - 40 * s, cy + 14 * s)), u,
    stroke: 1.1pt, color: ink, fill: rgb("#c9c9c9"), closed: true)
  for r in (24, 42, 58) {
    curve(((cx + (18 + r * 0.4) * s, cy - r * 0.6 * s), (cx + (18 + r) * s, cy),
      (cx + (18 + r * 0.4) * s, cy + r * 0.6 * s)), u, stroke: 1.4pt, color: rgb("#555555"))
  }
}
