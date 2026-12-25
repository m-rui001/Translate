// ============================================================
//  convexoptimizationml 矢量重绘公共样式与绘图辅助
//  说明：所有重绘图统一采用「原图像素坐标（左上原点、y 向下）」，
//  由各图文件设置单位 u = 画布宽 / 原图宽，画布内用 P(x, y) = (x, -y)
//  把屏幕坐标换算到 CeTZ 坐标；白底满幅矩形用于固定包围盒。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let gray = rgb("#777777")
#let lgray = rgb("#b8b8b8")
#let blue = rgb("#1f6fa8")
#let lblue = rgb("#d6ecf7")
#let dblue = rgb("#0b4f7a")
#let red = rgb("#c0392b")
#let lred = rgb("#fbe3e3")
#let green = rgb("#1d7a5f")
#let lgreen = rgb("#def0e2")
#let orange = rgb("#c07a1a")
#let lorange = rgb("#fdf1df")
#let purple = rgb("#7b4fa0")

// 中文字体栈（西文优先，避免弯引号/间距异常）
#let cfont = ("Times New Roman", "Noto Serif SC")
#let sfont = ("Noto Sans SC", "Times New Roman")

// 屏幕坐标 → CeTZ 坐标（y 轴翻转）
#let P(x, y) = (x, -y)

// 常用文字标签（屏幕坐标）；rot 为旋转角，reflow 防止包围盒越界
#let lbl(x, y, body, size: 9pt, fill: ink, anchor: "center", weight: "regular", font: cfont, rot: 0deg) = {
  let content = text(font: font, size: size, fill: fill, weight: weight, lang: "zh", region: "cn", body)
  if rot != 0deg {
    content = rotate(rot, reflow: true, content)
  }
  draw.content(P(x, y), content, anchor: anchor)
}

// 带箭头的直线（屏幕坐标）
#let arr(x1, y1, x2, y2, color: ink, thick: 0.9pt, dash: none, scale: 0.34) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: thick, dash: dash), mark: (end: "stealth", scale: scale, fill: color))
}

// 普通直线（屏幕坐标）
#let seg(x1, y1, x2, y2, color: ink, thick: 0.9pt, dash: none) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: thick, dash: dash))
}

// 矩形（屏幕坐标，左上角 (x0,y0)、宽 w 高 h）
#let box-rect(x0, y0, w, h, fill: white, stroke-color: ink, thick: 0.9pt, radius: 0) = {
  let st = if stroke-color == none { none } else { (paint: stroke-color, thickness: thick) }
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: fill, stroke: st, radius: radius)
}

// 圆（屏幕坐标）
#let circ(cx, cy, r, fill: white, stroke-color: ink, thick: 0.9pt) = {
  let st = if stroke-color == none { none } else { (paint: stroke-color, thickness: thick) }
  draw.circle(P(cx, cy), radius: r, fill: fill, stroke: st)
}

// 梯形/任意多边形（屏幕坐标，点列表 ((x,y),...)）
#let poly(pts, fill: white, stroke-color: ink, thick: 0.9pt, close: true, dash: none) = {
  let pp = ()
  for p in pts { pp.push(P(p.at(0), p.at(1))) }
  let st = if stroke-color == none { none } else { (paint: stroke-color, thickness: thick, dash: dash) }
  draw.line(..pp, fill: if close { fill } else { none }, stroke: st, close: close)
}

// 椭圆（屏幕坐标）
#let oval(cx, cy, rx, ry, fill: white, stroke-color: ink, thick: 0.9pt) = {
  let st = if stroke-color == none { none } else { (paint: stroke-color, thickness: thick) }
  draw.circle(P(cx, cy), radius: (rx, ry), fill: fill, stroke: st)
}

// 虚线圆/椭圆
#let oval-dash(cx, cy, rx, ry, color: lgray, thick: 0.6pt, dash: "dashed") = {
  draw.circle(P(cx, cy), radius: (rx, ry), fill: none, stroke: (paint: color, thickness: thick, dash: dash))
}

// 折线（屏幕坐标）
#let pline(pts, color: ink, thick: 1pt, close: false) = {
  let pp = ()
  for p in pts { pp.push(P(p.at(0), p.at(1))) }
  draw.line(..pp, stroke: (paint: color, thickness: thick), close: close)
}
