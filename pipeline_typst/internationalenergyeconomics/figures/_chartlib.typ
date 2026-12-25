// ============================================================
// 国际能源经济学（International Energy Economics）重绘通用辅助库
// 坐标约定：所有 helper 接收「原图像素坐标」（左上原点、y 向下），
// 内部统一换算为 CeTZ 的 y 向上坐标；画布 length 由各图按比例设定。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---- 常用配色（取自原图风格） ----
#let ink = rgb("#1a1a1a")
#let navy = rgb("#1f3864")
#let dblue = rgb("#203864")
#let blue = rgb("#2e75b6")
#let mblue = rgb("#4472c4")
#let lblue = rgb("#5b9bd5")
#let sky = rgb("#9dc3e6")
#let teal = rgb("#4bacc6")
#let lteal = rgb("#8fd3dc")
#let green = rgb("#70ad47")
#let dgreen = rgb("#2e7d32")
#let lgreen = rgb("#a9d18e")
#let orange = rgb("#ed7d31")
#let lorange = rgb("#f4b183")
#let brown = rgb("#843c0c")
#let yellow = rgb("#ffc000")
#let lyellow = rgb("#ffe699")
#let grey = rgb("#a6a6a6")
#let dgrey = rgb("#7f7f7f")
#let lgrey = rgb("#d9d9d9")
#let red = rgb("#c00000")
#let dred = rgb("#8b1a1a")
#let purple = rgb("#7030a0")
#let font = ("Arial", "Noto Sans SC")

// ---- 文字 ----
#let txt(x, y, body, size: 8pt, fill: ink, anchor: "center", weight: "regular", style: "normal") = {
  draw.content((x, -y), text(font: font, size: size, fill: fill, weight: weight, style: style, body), anchor: anchor)
}
// 旋转文字（angle 为 Typst 角度，如 -90deg；reflow 防止 bbox 溢出页面）
#let rtxt(x, y, body, size: 8pt, fill: ink, angle: -90deg, weight: "regular", style: "normal") = {
  draw.content((x, -y), text(font: font, size: size, fill: fill, weight: weight, style: style, rotate(angle, reflow: true, body)), anchor: "center")
}
// 带上下标的文本（用 Typst math 语法）
#let mtxt(x, y, body, size: 8pt, fill: ink, anchor: "center") = {
  draw.content((x, -y), text(font: font, size: size, fill: fill, body), anchor: anchor)
}

// ---- 基本几何 ----
#let rect(x, y, w, h, fill: none, stroke: none, radius: 0pt) = {
  draw.rect((x, -y), (x + w, -(y + h)), fill: fill, stroke: stroke, radius: radius)
}
// 柱：以 (x, ybase) 为左下角，向上画到 ytop（ytop < ybase）
#let bar(x, ytop, ybase, w, fill: navy, stroke: none) = {
  draw.rect((x, -ybase), (x + w, -ytop), fill: fill, stroke: stroke)
}
// 线
#let seg(x1, y1, x2, y2, col: ink, w: 0.8pt, dash: none, mark: none) = {
  draw.line((x1, -y1), (x2, -y2), stroke: (paint: col, thickness: w, dash: dash), mark: mark)
}
#let pline(pts, col: navy, w: 1.5pt, dash: none, mark: none) = {
  let c = pts.map(p => (p.at(0), -p.at(1)))
  draw.line(..c, stroke: (paint: col, thickness: w, dash: dash), mark: mark)
}
#let rectline(x, y, w, h, stroke: ink, sw: 0.8pt, fill: none) = {
  draw.rect((x, -y), (x + w, -(y + h)), stroke: (paint: stroke, thickness: sw), fill: fill)
}
// 带箭头的连接线
#let arrow(x1, y1, x2, y2, col: ink, w: 1pt, dash: none, markscale: 0.35) = {
  draw.line((x1, -y1), (x2, -y2), stroke: (paint: col, thickness: w, dash: dash), mark: (end: "stealth", scale: markscale, fill: col))
}
// 圆形/椭圆
#let circ(x, y, r, fill: none, stroke: none, sw: 0.8pt) = {
  draw.circle((x, -y), radius: r, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: sw) })
}
#let ellipse(x, y, rx, ry, fill: none, stroke: none, sw: 0.8pt) = {
  let pts = ()
  for i in range(0, 64) {
    let a = i * 360deg / 64
    pts.push((x + rx * calc.cos(a), -(y + ry * calc.sin(a))))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: sw) })
}

// ---- 饼图扇形（角度：0° = 正右，顺时针增加，单位度） ----
#let wedge(cx, cy, r, a0, a1, fill, stroke: white, sw: 1.2pt) = {
  let pts = ((cx, -cy),)
  let span = a1 - a0
  let n = calc.max(3, calc.ceil(calc.abs(span) / 3.0))
  for i in range(n + 1) {
    let a = (a0 + span * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), -(cy + r * calc.sin(a))))
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: stroke, thickness: sw))
}

// ---- 坐标轴/刻度 ----
#let tick-y(x, y, len: 5, label: none, size: 7pt, fill: ink) = {
  seg(x - len, y, x, y, col: ink, w: 0.6pt)
  if label != none {
    txt(x - len - 3, y, label, size: size, fill: fill, anchor: "east")
  }
}
#let tick-x(x, y, len: 5, label: none, size: 7pt, fill: ink, rot: none) = {
  seg(x, y, x, y + len, col: ink, w: 0.6pt)
  if label != none {
    if rot == none {
      txt(x, y + len + 3, label, size: size, fill: fill, anchor: "north")
    } else {
      rtxt(x + 2, y + len + 4, label, size: size, fill: fill, angle: rot)
    }
  }
}
// 横向网格线
#let hgrid(x0, x1, ys, col: rgb("#d9d9d9"), w: 0.5pt, dash: none) = {
  for y in ys { seg(x0, y, x1, y, col: col, w: w, dash: dash) }
}
// 纵向网格线
#let vgrid(xs, y0, y1, col: rgb("#d9d9d9"), w: 0.5pt, dash: none) = {
  for x in xs { seg(x, y0, x, y1, col: col, w: w, dash: dash) }
}

// ============================================================
// 三栏技术参数卡片（图 4.3/4.4/4.6/4.7 共用）
// 坐标仍为原图像素（左上原点），x 为卡片左边界
// ============================================================
#let card(x, title, r1, r2, trl, adv, dis, proj, h1: "当前", h2: "未来", w: 267) = {
  let nv = rgb("#1f3864")
  let gy = rgb("#d9d9d9")
  // 外框
  draw.rect((x, -8), (x + w, -510), stroke: (paint: nv, thickness: 1.6pt), fill: white)
  // 顶部标题带：深蓝底 + 中间白底标题
  rect(x, 8, w, 47, fill: nv)
  rect(x + 34, 8, w - 68, 47, fill: white)
  txt(x + w / 2, 31, title, size: 10.5pt, fill: nv, weight: "bold")
  // 表头
  rect(x, 55, w, 32, fill: nv)
  txt(x + 55, 71, "属性", size: 9.5pt, fill: white, weight: "bold")
  txt(x + 165, 71, h1, size: 9.5pt, fill: white, weight: "bold")
  txt(x + 228, 71, h2, size: 9.5pt, fill: white, weight: "bold")
  // 第一行（灰底）
  rect(x, 87, w, 30, fill: gy)
  txt(x + 7, 102, r1.at(0), size: 7.8pt, fill: ink, anchor: "west")
  txt(x + 165, 102, r1.at(1), size: 8.4pt, fill: ink)
  txt(x + 228, 102, r1.at(2), size: 8.4pt, fill: ink)
  // 第二行（白底）
  txt(x + 7, 132, r2.at(0), size: 7.8pt, fill: ink, anchor: "west")
  txt(x + 165, 132, r2.at(1), size: 8.4pt, fill: ink)
  txt(x + 228, 132, r2.at(2), size: 8.4pt, fill: ink)
  // 表格网格线
  seg(x + 112, 55, x + 112, 147, col: white, w: 0.8pt)
  seg(x + 192, 55, x + 192, 147, col: white, w: 0.8pt)
  seg(x, 87, x + w, 87, col: white, w: 0.8pt)
  seg(x, 117, x + w, 117, col: white, w: 0.8pt)
  seg(x, 147, x + w, 147, col: white, w: 0.8pt)
  // 正文
  txt(x + 6, 170, trl, size: 8.6pt, fill: ink, weight: "bold", anchor: "west")
  txt(x + 6, 206, "优势：", size: 8.8pt, fill: ink, weight: "bold", anchor: "west")
  for (i, s) in adv.enumerate() { txt(x + 6, 232 + i * 25, s, size: 8.6pt, fill: ink, anchor: "west") }
  txt(x + 6, 326, "劣势：", size: 8.8pt, fill: ink, weight: "bold", anchor: "west")
  for (i, s) in dis.enumerate() { txt(x + 6, 352 + i * 25, s, size: 8.6pt, fill: ink, anchor: "west") }
  txt(x + 6, 420, "示范项目：", size: 8.8pt, fill: ink, weight: "bold", anchor: "west")
  for (i, s) in proj.enumerate() { txt(x + 6, 446 + i * 25, s, size: 8.6pt, fill: ink, anchor: "west") }
}
