// =====================================================================
// 图 21.3 —— 渠道纵断面（longitudinal section）与平面图（top view）
// 原图：figures/fig21.3.png（1135×643）
// 纵断面展示 406.40 / 408.70 / 407.30 / 404.10 四级渠底高程；
// 平面图展示梯形—矩形—梯形三段渠道及 1:1.5 边坡、4.0m/12.0m/13.2m 断面尺寸。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1135
#let H = 643
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, curve, u) = (k.P, k.txt, k.curve, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dotline = (2pt, 3.5pt)
#let dashl = (8pt, 5pt)

// 纵断面地表折线（x, y）
#let surf = ((25, 185), (205, 185), (345, 68), (525, 68), (595, 125),
  (735, 125), (900, 235), (1125, 235))

// 沿折线画斜向剖面线（示意土层剖面线）
#let hatch(pts, gap: 20, len: 14, dy: 15) = {
  // 总弧长
  let segs = ()
  let total = 0.0
  for i in range(pts.len() - 1) {
    let (x0, y0) = (pts.at(i).at(0), pts.at(i).at(1))
    let (x1, y1) = (pts.at(i + 1).at(0), pts.at(i + 1).at(1))
    let d = calc.sqrt(calc.pow(x1 - x0, 2) + calc.pow(y1 - y0, 2))
    segs.push((x0, y0, x1, y1, d))
    total += d
  }
  // 沿弧长均匀取样，向下方画斜线
  let s = 0.0
  let idx = 0
  let rem = 0.0
  while s < total {
    let t = s
    while idx < segs.len() - 1 and t > rem + segs.at(idx).at(4) {
      rem += segs.at(idx).at(4)
      idx += 1
    }
    let g = segs.at(idx)
    let frac = (t - rem) / g.at(4)
    let x = g.at(0) + (g.at(2) - g.at(0)) * frac
    let y = g.at(1) + (g.at(3) - g.at(1)) * frac
    draw.line(P(x - 8, y + 2), P(x - 22, y + dy + 2), stroke: st(ink, 0.9pt))
    s += gap
  }
  for i in range(pts.len() - 1) {
    let (x0, y0) = (pts.at(i).at(0), pts.at(i).at(1))
    let (x1, y1) = (pts.at(i + 1).at(0), pts.at(i + 1).at(1))
    let d = calc.sqrt(calc.pow(x1 - x0, 2) + calc.pow(y1 - y0, 2))
    let n = int(d / gap)
    for j in range(n) {
      let t = (j + 0.5) / n
      let x = x0 + (x1 - x0) * t
      let y = y0 + (y1 - y0) * t
      draw.line(P(x, y), P(x, y + 16), stroke: st(ink, 0.8pt))
    }
  }
}

// 高程标注：数字 + 倒三角
#let elev(x, y, label) = {
  txt(x, y, label, size: 12pt)
  let tw = 70
  draw.line(P(x + 30, y + 14), P(x + 56, y + 14), P(x + 43, y + 28), close: true,
    fill: none, stroke: st(ink, 1.2pt))
}

// 尺寸线（两端斜短线）
#let dim(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: st(ink, 1.2pt))
  for yy in (y0, y1) {
    draw.line(P(x - 8, yy + 8), P(x + 8, yy - 8), stroke: st(ink, 1.4pt))
  }
}
// 尺寸线（两端箭头）
#let dimarr(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: st(ink, 1.2pt),
    mark: (start: "stealth", end: "stealth", scale: 0.75, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上部：纵断面 =================
  txt(35, 38, [纵断面], size: 13pt, anchor: "west")
  txt(35, 80, [[m.a.s.l.]], size: 13pt, anchor: "west")
  draw.line(..surf.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.7pt))
  hatch(surf)

  elev(160, 162, [406.40])
  elev(470, 48, [408.70])
  elev(710, 102, [407.30])
  elev(1020, 220, [404.10])

  // 竖向投影虚线（断面位置）
  draw.line(P(237, 190), P(237, 380), stroke: st(ink, 0.9pt, dash: dotline))
  draw.line(P(345, 70), P(345, 380), stroke: st(ink, 0.9pt, dash: dotline))
  draw.line(P(785, 130), P(785, 380), stroke: st(ink, 0.9pt, dash: dotline))
  draw.line(P(900, 240), P(900, 380), stroke: st(ink, 0.9pt, dash: dotline))

  // ================= 下部：平面图 =================
  txt(22, 312, [俯视图], size: 11pt)
  // 外缘虚线（左/右梯形段）
  curve(((25, 345), (170, 345), (250, 345), (295, 352), (335, 372)), stroke: st(ink, 1.3pt, dash: dashl))
  curve(((25, 518), (170, 518), (250, 518), (295, 511), (335, 488)), stroke: st(ink, 1.3pt, dash: dashl))
  curve(((705, 380), (760, 368), (810, 345), (880, 345), (1125, 345)), stroke: st(ink, 1.3pt, dash: dashl))
  curve(((705, 480), (760, 492), (810, 518), (880, 518), (1125, 518)), stroke: st(ink, 1.3pt, dash: dashl))
  // 中部矩形段实线
  draw.line(P(335, 380), P(705, 380), stroke: st(ink, 1.5pt))
  draw.line(P(335, 480), P(705, 480), stroke: st(ink, 1.5pt))
  draw.line(P(345, 372), P(345, 380), stroke: st(ink, 1.2pt))
  draw.line(P(345, 480), P(345, 488), stroke: st(ink, 1.2pt))

  // 左侧 12.0m + 1:1.5
  dim(130, 348, 515)
  txt(150, 356, [1:1.5], size: 12pt, anchor: "west")
  txt(150, 538, [1:1.5], size: 12pt, anchor: "west")
  txt(145, 455, [12.0m], size: 12pt, anchor: "west")
  // 中部 13.2m
  dim(455, 382, 478)
  txt(470, 452, [13.2m], size: 12pt, anchor: "west")
  // 4.0m 三道尺寸（右侧闸门/渡槽位置）
  for (ya, yb, ly) in ((382, 412, 400), (415, 446, 444), (449, 478, 488)) {
    draw.line(P(695, ya), P(695, yb), stroke: st(ink, 1.3pt))
    draw.line(P(687, ya + 8), P(703, ya - 8), stroke: st(ink, 1.4pt))
    draw.line(P(687, yb + 8), P(703, yb - 8), stroke: st(ink, 1.4pt))
    txt(718, ly, [4.0m], size: 12pt, anchor: "west")
  }
  // 两个椭圆符号（闸门/隧洞）
  for yc in (425, 462) {
    draw.line(P(678, yc), P(712, yc), stroke: st(ink, 1.4pt))
    // 扁椭圆（阀门符号）
    draw.line(..range(97).map(i => {
      let a = i * 360deg / 96
      P(695 + 17 * calc.cos(a), yc + 6 * calc.sin(a))
    }), close: true, stroke: st(ink, 1.4pt))
  }
  // 右侧 12.0m + 1:1.5
  dim(1000, 348, 515)
  txt(1055, 356, [1:1.5], size: 10pt, anchor: "west")
  txt(1055, 538, [1:1.5], size: 10pt, anchor: "west")
  txt(1030, 452, [12.0m], size: 10pt, anchor: "west")

  // 底部三段范围箭头与标注
  dimarr(28, 340, 606)
  dimarr(350, 780, 606)
  dimarr(790, 1105, 606)
  txt(180, 586, [梯形], size: 12pt)
  txt(565, 586, [矩形], size: 12pt)
  txt(950, 586, [梯形], size: 12pt)
})
