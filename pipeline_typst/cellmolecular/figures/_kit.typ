// 细胞分子生物学（cellmolecular）图册公共绘图工具（CeTZ 0.5.3）
// 所有图以原图像素坐标（左上原点、y 向下）为基准，u = 画布宽(cm)/原图宽(px)。
#import "@preview/cetz:0.5.3": canvas, draw

#let WCM = 11.5

// 颜色
#let black = rgb(0, 0, 0)
#let white = rgb(255, 255, 255)
#let grey = rgb(128, 128, 128)
#let lgrey = rgb(200, 200, 200)
#let dgrey = rgb(80, 80, 80)
#let red = rgb(220, 30, 30)
#let blue = rgb(20, 40, 220)
#let dblue = rgb(0, 60, 140)
#let lblue = rgb(120, 180, 240)
#let green = rgb(30, 150, 40)
#let lgreen = rgb(120, 210, 130)
#let teal = rgb(0, 140, 140)
#let magenta = rgb(210, 40, 140)
#let purple = rgb(120, 60, 180)
#let orange = rgb(240, 150, 30)
#let brown = rgb(140, 90, 50)
#let yellow = rgb(250, 220, 40)
#let cyan = rgb(100, 210, 230)

// 单幅图页面：白底满幅矩形固定 bbox；body 接收 (u, P)
// 坐标系以原图像素为单位（canvas length = u*1cm），故 P(x,y)=(x,-y) 即可。
#let fig(wpx, hpx, body, wcm: WCM) = {
  let w = wcm
  let h = wcm * hpx / wpx
  let u = wcm / wpx
  let p = (x, y) => (x, -y)
  set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
  set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn", hyphenate: false)
  canvas(length: u * 1cm, {
    draw.rect((0, 0), (wpx, -hpx), fill: white, stroke: none)
    body(u, p)
  })
}

// 字号码：px 为原图字高像素（约 0.75*字号 pt 的换算近似）
#let fpt(px, u) = px * u * 28.3465pt

// 文本（支持锚点与旋转）；pt 为已换算的点
#let txt(pt, body, size: 7pt, anchor: "center", fill: black, weight: "regular", rot: 0deg, font: none, style: "normal") = {
  let t = if font == none {
    text(size: size, fill: fill, weight: weight, style: style, body)
  } else {
    text(size: size, fill: fill, weight: weight, style: style, font: font, body)
  }
  let a = if anchor == "center" { "center" } else if anchor == "left" { "west" } else if anchor == "right" { "east" } else { anchor }
  let c = if rot == 0deg { t } else { rotate(rot, reflow: true, t) }
  draw.content(pt, anchor: a, c)
}

// 多行文本；lines 为字符串/内容数组，lh 行距倍数，anchor 可为 top/left/right
#let txtl(pt, lines, size: 7pt, lh: 1.25, anchor: "top", fill: black, weight: "regular", rot: 0deg, style: "normal") = {
  let arr = if type(lines) == array { lines } else { lines.children }
  let body = none
  for i in range(arr.len()) {
    let item = arr.at(i)
    body = if body == none { item } else { body + linebreak() + item }
  }
  let halign = if anchor.contains("left") { left } else if anchor.contains("right") { right } else { center }
  let va = if anchor.contains("bottom") { bottom } else { top }
  let a = if halign == left { "north-west" } else if halign == right { "north-east" } else { "north" }
  let c = text(size: size, fill: fill, weight: weight, style: style, align(halign + va, body))
  let cc = if rot == 0deg { c } else { rotate(rot, reflow: true, c) }
  draw.content(pt, anchor: a, cc)
}

// 线段（参数为已换算点）
#let seg(a, b, lw: 0.6pt, color: black, dash: none) = {
  draw.line(a, b, stroke: (paint: color, thickness: lw, dash: dash))
}

// 折线/闭合多边形
#let poly(pts, lw: 0.6pt, color: black, fill: none, close: false, dash: none) = {
  if close {
    draw.line(..pts, close: true, fill: fill, stroke: (paint: color, thickness: lw, dash: dash))
  } else {
    draw.line(..pts, stroke: (paint: color, thickness: lw, dash: dash))
  }
}

// 圆
#let circ(pt, r, fill: black, stroke: none) = {
  draw.circle(pt, radius: r, fill: fill, stroke: stroke)
}

// 椭圆
#let oval(pt, rx, ry, fill: none, color: black, lw: 0.6pt, dash: none) = {
  let q = ()
  for k in range(0, 72) {
    let a = k * 5deg
    q.push((pt.at(0) + rx * calc.cos(a), pt.at(1) + ry * calc.sin(a)))
  }
  draw.line(..q, close: true, fill: fill, stroke: (paint: color, thickness: lw, dash: dash))
}

// 矩形（参数为左上、右下点）
#let rect(a, b, fill: none, color: black, lw: 0.6pt, dash: none, r: 0pt) = {
  draw.rect(a, b, fill: fill, radius: r, stroke: (paint: color, thickness: lw, dash: dash))
}

// 箭头（a、b 为已换算点）
#let arrow(a, b, lw: 0.8pt, color: black, head: 8, dash: none, both: false) = {
  let ax = a.at(0); let ay = a.at(1); let bx = b.at(0); let by = b.at(1)
  let dx = bx - ax; let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  if len == 0 { return }
  let ux = dx / len; let uy = dy / len
  let h = head
  let w = h * 0.45
  let bx2 = bx - ux * h; let by2 = by - uy * h
  seg((ax + ux * h * 0.5, ay + uy * h * 0.5), (bx - ux * h * 0.85, by - uy * h * 0.85), lw: lw, color: color, dash: dash)
  poly(((bx, by), (bx2 - uy * w, by2 + ux * w), (bx2 + uy * w, by2 - ux * w)), fill: color, close: true, color: color, lw: 0.1pt)
  if both {
    let ax2 = ax + ux * h; let ay2 = ay + uy * h
    seg((ax + ux * h * 0.85, ay + uy * h * 0.85), (ax + ux * h * 0.5, ay + uy * h * 0.5), lw: lw, color: color, dash: dash)
    poly(((ax, ay), (ax2 - uy * w, ay2 + ux * w), (ax2 + uy * w, ay2 - ux * w)), fill: color, close: true, color: color, lw: 0.1pt)
  }
}

// 贝塞尔曲线（已换算点）
#let bez(pts, lw: 0.8pt, color: black, fill: none, close: false, dash: none) = {
  if fill == none {
    draw.bezier(..pts, stroke: (paint: color, thickness: lw, dash: dash))
  } else {
    draw.bezier(..pts, fill: fill, stroke: (paint: color, thickness: lw, dash: dash), close: close)
  }
}

// 椭圆上的彩色弧段（质粒标记基因示意）
#let arc_col(pt, rx, ry, a0, a1, col, lw: 3pt) = {
  let q = ()
  let (cx, cy) = pt
  let n = 12
  for k in range(n + 1) {
    let a = (a0 + (a1 - a0) * k / n) * 1deg
    q.push((cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  draw.line(..q, stroke: (paint: col, thickness: lw))
}

// 椭圆弧：pt 为圆心已换算点，rx/ry 像素半径，角度为度（屏幕坐标 y 向下，正角顺时针）
#let arc(pt, rx, ry, a0, a1, lw: 0.8pt, color: black, dash: none) = {
  let (cx, cy) = pt
  let q = ()
  let n = int(calc.max(8, calc.abs(a1 - a0) / 4))
  for k in range(n + 1) {
    let a = (a0 + (a1 - a0) * k / n) * 1deg
    q.push((cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  draw.line(..q, stroke: (paint: color, thickness: lw, dash: dash))
}
