// =====================================================================
// p057_0 —— 不同品种断奶羔羊各月平均毛利润（$/ha）折线图
// 原图：p057_0.jpg（960×659）
// 布局：左上 "First-cross lambs (store)"、右上 "First-cross lambs (44 kg)"、
//       下方居中 "Second-cross lambs (53 kg)"；横轴 4–10 月，纵轴 300–800。
// 系列：Mortlake（蓝 ×）、Rutherglen（绿 ●）、Naracoorte（灰 ▲）、Cowra（红 ■）。
// 说明：坐标按原图像素量取，各月数值由原图彩色像素按颜色分离追踪。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 960
#let H = 659
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "DejaVu Sans", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")

#let axis-col = rgb("#b0b0b0")
#let c-blue = rgb("#3f78b8")
#let c-green = rgb("#3aa63a")
#let c-gray = rgb("#8a8a8a")
#let c-red = rgb("#d01f28")

// 各系列月度数据（单位 $/ha；月份顺序：4、5、6、7、8、9、10 月）
#let months = ([4 月], [5 月], [6 月], [7 月], [8 月], [9 月], [10 月])
#let data-blue = (none, none, 505, 523, 552, 555, 528)
#let data-green = (295, 350, 436, 499, 530, 488, 426)
#let data-gray = (265, 330, 444, 493, 533, 513, 444)
#let data-red = (327, 382, 466, 513, 517, 466, 389)

// 上右面板数据
#let t-blue = (445, 488, 586, 590, 598, 590, 570)
#let t-green = (449, 478, 581, 587, 580, 557, 505)
#let t-gray = (414, 470, 578, 582, 587, 567, 520)
#let t-red = (367, 414, 478, 491, 478, 434, 406)

// 下方面板数据（灰/绿/红高度接近、部分重叠）
#let b-blue = (475, 550, 700, 775, 775, 695, 600)
#let b-green = (395, 515, 590, 605, 610, 600, 520)
#let b-gray = (385, 505, 585, 610, 612, 598, 515)
#let b-red = (420, 535, 600, 618, 600, 580, 505)

// 面板定义：xs = 7 个月的像素 x；y0 = 300 的像素 y；y1 = 800 的像素 y；
//           ax = y 轴像素 x；base = x 轴像素 y
#let panels = (
  (
    title: [杂交一代羔羊（架子羊）], tx: 258, ty: 33,
    xs: (88, 143, 200, 257, 315, 372, 429), ax: 88, base: 257, y1: 55,
    series: ((c-blue, data-blue), (c-gray, data-gray), (c-green, data-green), (c-red, data-red)),
    lab-y: 281,
  ),
  (
    title: [杂交一代羔羊（44 kg）], tx: 720, ty: 33,
    xs: (559, 616, 673, 730, 787, 844, 899), ax: 559, base: 257, y1: 55,
    series: ((c-blue, t-blue), (c-gray, t-gray), (c-green, t-green), (c-red, t-red)),
    lab-y: 281,
  ),
  (
    title: [杂交二代羔羊（53 kg）], tx: 495, ty: 366,
    xs: (325, 383, 440, 497, 554, 611, 668), ax: 325, base: 583, y1: 391,
    series: ((c-blue, b-blue), (c-gray, b-gray), (c-green, b-green), (c-red, b-red)),
    lab-y: 607,
  ),
)

// 标记绘制：x、y 为像素坐标，kind = cross / square / circle / triangle
#let marker(x, y, col, kind) = {
  let r = if kind == "cross" or kind == "triangle" { 4.2 } else { 4.2 }
  if kind == "cross" {
    // × 号
    draw.line(P(x - r, y - r), P(x + r, y + r), stroke: st(col, 1.2pt))
    draw.line(P(x - r, y + r), P(x + r, y - r), stroke: st(col, 1.2pt))
  } else if kind == "square" {
    rect(x - r, y - r, x + r, y + r, fill: col, stroke: st(col, 0.6pt))
  } else if kind == "circle" {
    draw.circle(P(x, y), radius: r * u, fill: col, stroke: st(col, 0.6pt))
  } else {
    // 实心三角形（灰线系列）
    draw.line(P(x, y - r - 1), P(x - r, y + r), P(x + r, y + r), close: true, fill: col, stroke: st(col, 0.6pt))
  }
}

// 面板绘制
#let draw-panel(p) = {
  // 坐标换算
  let Y(v) = p.base - (v - 300) * (p.base - p.y1) / 500
  // 标题
  txt(p.tx, p.ty, p.title, size: 8.2pt)
  // 坐标轴
  draw.line(P(p.ax, p.base), P(p.xs.at(6) + 14, p.base), stroke: st(axis-col, 0.55pt))
  draw.line(P(p.ax, p.base), P(p.ax, Y(800) - 8), stroke: st(axis-col, 0.55pt))
  // y 刻度：300–800 每 50 一格、每 50 标数值
  for i in range(0, 11) {
    let v = 300 + i * 50
    let y = Y(v)
    draw.line(P(p.ax - 5, y), P(p.ax, y), stroke: st(axis-col, 0.55pt))
    if v != 300 { txt(p.ax - 9, y, str(v), size: 5.3pt, anchor: "east") }
  }
  txt(p.ax - 9, p.base, [300], size: 5.8pt, anchor: "east")
  // x 轴刻度与月份标签
  for i in range(0, 7) {
    draw.line(P(p.xs.at(i), p.base), P(p.xs.at(i), p.base + 4), stroke: st(axis-col, 0.55pt))
    txt(p.xs.at(i), p.lab-y, months.at(i), size: 5.2pt)
  }
  // y 轴标题
  txt(p.ax - 62, (Y(300) + Y(800)) / 2, [平均毛利（\$/ha）], size: 6.2pt, angle: -90deg)
  // 折线与标记（先画灰、绿、红，最后画蓝，避免蓝被遮）
  let kinds = ("cross", "triangle", "circle", "square")
  for si in range(0, 4) {
    let col = p.series.at(si).at(0)
    let vals = p.series.at(si).at(1)
    let pts = ()
    for i in range(0, 7) {
      if vals.at(i) != none { pts.push((p.xs.at(i), Y(vals.at(i)))) }
    }
    pl(pts, stroke: st(col, 1.5pt))
    for pt in pts { marker(pt.at(0), pt.at(1), col, kinds.at(si)) }
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for p in panels { draw-panel(p) }

  // ---------------- 底部共享图例 ----------------
  let ly = 628
  let items = ((c-blue, "Mortlake", "cross"), (c-green, "Rutherglen", "circle"), (c-gray, "Naracoorte", "triangle"), (c-red, "Cowra", "square"))
  let lx = 300
  for it in items {
    draw.line(P(lx, ly), P(lx + 26, ly), stroke: st(it.at(0), 1.5pt))
    marker(lx + 13, ly, it.at(0), it.at(2))
    txt(lx + 34, ly, it.at(1), size: 5.8pt, anchor: "west")
    lx = lx + 100
  }
})
