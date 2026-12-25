// ============================================================
//  foundationsrobotics 插图 CeTZ 重绘公用工具
//  坐标沿用原图像素（左上原点、y 向下），u = wcm / 原图宽。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let gray = rgb("#777777")
#let lgray = rgb("#bdbdbd")
#let gridc = rgb("#d9d9d9")
#let blue = rgb("#1f6fb2")
#let lblue = rgb("#dbe9f5")
#let red = rgb("#d62728")
#let green = rgb("#2ca02c")
#let orange = rgb("#ff7f0e")
#let purple = rgb("#7b5ea7")

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

// 按像素工具箱建立页面与 canvas；body 接收工具字典 h。
// 每张图先铺满幅白色底板固定包围盒。
#let fig(wpx, hpx, wcm: 14.0, body, bg: white) = {
  let u = wcm / wpx
  let P(x, y) = (x * u, -y * u)
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }
  let circle(x, y, r, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  let ellipse(x, y, rx, ry, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
  }
  // 线段 a→b（像素坐标）
  let ln(a, b, stroke: none, mark: none, dash: none) = {
    if stroke == none { stroke = st(ink, 0.7pt, dash: dash) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: mark)
  }
  // 箭头 a→b
  let arr(a, b, col: ink, t: 0.8pt, scale: 0.5, both: false, dash: none, fill: none) = {
    let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
  }
  // 折线/多边形
  let pl(pts, stroke: none, fill: none, close: false, dash: none) = {
    if stroke == none { stroke = st(ink, 0.8pt, dash: dash) }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
  }
  // 平滑曲线（Catmull-Rom）
  let curve(pts, stroke: none, fill: none, close: false, dash: none, mark: none) = {
    if stroke == none { stroke = st(ink, 0.9pt, dash: dash) }
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close, mark: mark)
  }
  // 弧：圆心 (x,y)、半径 r，屏幕坐标角度 a0→a1（0=右，90=下），用折线采样（20 段）
  let arc(x, y, r, a0, a1, stroke: none) = {
    if stroke == none { stroke = st(ink, 0.8pt) }
    let n = 24
    let pts = ()
    for i in range(0, n + 1) {
      let ang = (a0 + (a1 - a0) * i / n) * 1deg
      pts.push((x + r * calc.cos(ang), y + r * calc.sin(ang)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
  let txt(x, y, body, size: 9pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg, font: none) = {
    let c = if font == none { text(size: size, fill: fill, weight: weight, style: style, body) } else { text(size: size, fill: fill, weight: weight, style: style, font: font, body) }
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  // 带换行文本，lh 为行距像素
  let lines(x, y, rows, size: 9pt, lh: 20, fill: ink, anchor: "west", weight: "regular") = {
    let c = block({
      set par(leading: 0.55em, spacing: 0pt)
      set align(if anchor == "center" { center } else if anchor == "east" { right } else { left })
      let body = []
      for (i, l) in rows.enumerate() {
        if i > 0 { body += linebreak() }
        body += l
      }
      text(size: size, fill: fill, weight: weight, body)
    })
    draw.content(P(x, y), anchor: if anchor == "center" { "north" } else if anchor == "west" { "north-west" } else { "north-east" }, c)
  }
  let u = u
  set page(width: wcm * 1cm, height: hpx * u * 1cm, margin: 0pt)
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
  context canvas({
    draw.rect((0pt, 0pt), (wcm * 1cm, -hpx * u * 1cm), fill: bg, stroke: none)
    body((P: P, rect: rect, circle: circle, ellipse: ellipse, ln: ln, arr: arr, pl: pl, curve: curve, arc: arc, txt: txt, lines: lines, u: u))
  })
}

// 胶囊/圆角矩形（像素坐标），用于流程图起止框
#let draw-oval(h, x0, y0, x1, y1, stroke: none) = {
  let (P, rect) = (h.P, h.rect)
  let r = (y1 - y0) / 2
  let rr = (y1 - y0) / 2.4
  if stroke == none { stroke = st(ink, 1pt) }
  // 左半圆 + 右半圆用椭圆近似（上下各一个扁椭圆），中间矩形
  draw.circle(P(x0 + (x1 - x0) * 0.18, (y0 + y1) / 2), radius: ((x1 - x0) * 0.18 * h.u, (y1 - y0) / 2 * h.u), fill: white, stroke: stroke)
  draw.circle(P(x0 + (x1 - x0) * 0.82, (y0 + y1) / 2), radius: ((x1 - x0) * 0.18 * h.u, (y1 - y0) / 2 * h.u), fill: white, stroke: stroke)
  rect(x0 + (x1 - x0) * 0.18, y0, x0 + (x1 - x0) * 0.82, y1, fill: white, stroke: none)
  h.at("ln")((x0 + (x1 - x0) * 0.18, y0), (x0 + (x1 - x0) * 0.82, y0), stroke: stroke)
  h.at("ln")((x0 + (x1 - x0) * 0.18, y1), (x0 + (x1 - x0) * 0.82, y1), stroke: stroke)
}

// 圆角矩形（像素坐标）
#let draw-rounded(h, x0, y0, x1, y1, radius: 10, fill: none, stroke: none) = {
  let r = radius * h.u
  h.at("rect")(x0, y0, x1, y1, fill: fill, stroke: stroke, radius: r)
}
