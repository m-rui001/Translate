// =====================================================================
//  图 ch02_fig15 —— 器件涨落对识别率的影响：(a) 器件间变异性；(b) 每次迭代变异性；
//  (c) 归一化总电导随脉冲数增长（±40%/±80%/±100%）与数据点
//  原图：figures/ch02_fig15.png（685×839），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 839, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 839 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let red = rgb("#d02020")
#let blue = rgb("#1f4ea8")

#context canvas({
  draw.rect(P(0, 0), P(W, 839), fill: white, stroke: none)

  // ================= (a) =================
  txt(10, 22, [(a)], size: 12pt)
  let ax0 = 66
  let ax1 = 330
  let ay0 = 30
  let ay1 = 196
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.0pt))
  let Xa(v) = ax0 + (ax1 - ax0) * v / 100
  let Ya(v) = ay1 - (ay1 - ay0) * v / 72
  for v in (0, 10, 20, 30, 40, 50, 60, 70) {
    ln((ax0 - 6, Ya(v)), (ax0, Ya(v)), stroke: st(ink, 0.9pt))
    if calc.rem(v, 20) == 0 or v in (10, 30, 50, 70) { txt(ax0 - 14, Ya(v), str(v), size: 8pt) }
  }
  for v in (0, 20, 40, 60, 80, 100) {
    ln((Xa(v), ay1), (Xa(v), ay1 + 6), stroke: st(ink, 0.9pt))
    txt(Xa(v), ay1 + 18, str(v), size: 8.5pt)
  }
  txt(24, (ay0 + ay1) / 2, [识别率（%）], size: 10pt, angle: 90deg)
  txt((ax0 + ax1) / 2, ay1 + 42, [器件间变异性（%）], size: 10pt)
  // 黑色三角数据点与连线
  let da = ((0, 64), (20, 64), (40, 64), (60, 61), (80, 60), (100, 56))
  draw.line(..da.map(p => P(Xa(p.at(0)), Ya(p.at(1)))), stroke: st(ink, 1.2pt))
  for (v, r) in da {
    let x = Xa(v)
    let y = Ya(r)
    pl(((x, y - 5), (x - 5, y + 4), (x + 5, y + 4)), close: true, fill: ink, stroke: none)
  }
  // 插图：φ(β) 三条曲线
  let ix0 = 104
  let ix1 = 304
  let iy0 = 118
  let iy1 = 194
  rect(ix0, iy0, ix1, iy1, stroke: st(ink, 0.8pt), fill: white)
  let Xb(b) = ix0 + 14 + (ix1 - ix0 - 24) * (b + 3) / 6
  let Yb(p) = iy1 - 8 - (iy1 - iy0 - 18) * p / 1.1
  txt(ix0 + 10, iy1 - 30, [0], size: 7pt, anchor: "east")
  txt(ix0 + 10, Yb(1) + 2, [1], size: 7pt, anchor: "east")
  txt(ix0 + 8, iy0 + 40, [φ(β)], size: 8pt, angle: 90deg)
  for b in (-2, 0, 2) { ln((Xb(b), iy1), (Xb(b), iy1 - 4), stroke: st(ink, 0.8pt)); txt(Xb(b), iy1 + 8, str(b), size: 7pt) }
  txt((ix0 + ix1) / 2, iy1 + 14, [β], size: 8pt)
  for (sig, pk, col) in ((0.45, 1.0, red), (0.8, 0.5, blue), (1.05, 0.45, rgb("#888888"))) {
    let pts = ()
    for k in range(41) {
      let b = -3 + 6 * k / 40
      let p = pk * calc.exp(-b * b / (2 * sig * sig))
      pts.push((Xb(b), Yb(p)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(col, 1.8pt))
  }
  txt(226, 134, [40%], size: 8pt, fill: red)
  txt(242, 152, [80%], size: 8pt, fill: blue)
  txt(256, 170, [100%], size: 8pt, fill: rgb("#888888"))

  // ================= (b) =================
  txt(358, 22, [(b)], size: 12pt)
  let bx0 = 400
  let bx1 = 672
  let by0 = 30
  let by1 = 196
  rect(bx0, by0, bx1, by1, stroke: st(ink, 1.0pt))
  let Xb2(v) = bx0 + (bx1 - bx0) * v / 500
  let Yb2(v) = by1 - (by1 - by0) * v / 72
  for v in (0, 10, 20, 30, 40, 50, 60, 70) {
    ln((bx0 - 6, Yb2(v)), (bx0, Yb2(v)), stroke: st(ink, 0.9pt))
    if calc.rem(v, 20) == 0 or v in (10, 30, 50, 70) { txt(bx0 - 14, Yb2(v), str(v), size: 8pt) }
  }
  for v in (0, 100, 200, 300, 400, 500) {
    ln((Xb2(v), by1), (Xb2(v), by1 + 6), stroke: st(ink, 0.9pt))
    txt(Xb2(v), by1 + 18, str(v), size: 8.5pt)
  }
  txt(358, (by0 + by1) / 2, [识别率（%）], size: 10pt, angle: 90deg)
  txt((bx0 + bx1) / 2, by1 + 42, [每次迭代的变异性（%）], size: 10pt)
  // 三条折线
  let s0 = ((0, 64), (100, 64), (200, 65), (300, 57.5), (400, 50), (500, 52))
  let s40 = ((0, 64.5), (100, 62), (200, 59.5), (300, 57), (400, 53.5), (500, 54.5))
  let s80 = ((0, 60), (100, 64), (200, 58), (300, 57), (400, 56), (500, 56))
  draw.line(..s0.map(p => P(Xb2(p.at(0)), Yb2(p.at(1)))), stroke: st(ink, 1.8pt))
  for p in s0 { circle(Xb2(p.at(0)), Yb2(p.at(1)), 3.4, fill: ink, stroke: none) }
  draw.line(..s40.map(p => P(Xb2(p.at(0)), Yb2(p.at(1)))), stroke: st(red, 1.8pt))
  for p in s40 { circle(Xb2(p.at(0)), Yb2(p.at(1)), 4.2, fill: red, stroke: none) }
  draw.line(..s80.map(p => P(Xb2(p.at(0)), Yb2(p.at(1)))), stroke: st(blue, 1.8pt))
  for p in s80 { circle(Xb2(p.at(0)), Yb2(p.at(1)), 3.6, fill: blue, stroke: none) }
  // 图例
  txt(446, 104, [器件间], size: 10pt, anchor: "west")
  txt(446, 118, [变异性：], size: 10pt, anchor: "west")
  let lg(y, col, lab) = {
    draw.line(P(446, y), P(474, y), stroke: st(col, 1.8pt))
    circle(460, y, 4, fill: col, stroke: none)
    txt(484, y, lab, size: 10pt, anchor: "west")
  }
  lg(140, ink, [0%])
  lg(160, red, [40%])
  lg(180, blue, [80%])

  // ================= (c) =================
  txt(206, 340, [(c)], size: 12pt)
  let cx0 = 266
  let cx1 = 526
  let cy0 = 360
  let cy1 = 676
  rect(cx0, cy0, cx1, cy1, stroke: st(ink, 1.0pt))
  let Xc(v) = cx0 + (cx1 - cx0) * v / 1000
  let Yc(v) = cy1 - (cy1 - cy0) * v / 1.05
  for k in range(6) {
    let v = k / 100
    ln((cx0 - 6, Yc(v)), (cx0, Yc(v)), stroke: st(ink, 0.9pt))
    txt(cx0 - 16, Yc(v), if k == 0 { "0.0" } else { str(v) }, size: 8.5pt)
  }
  for v in (0, 500, 1000) {
    ln((Xc(v), cy1), (Xc(v), cy1 + 6), stroke: st(ink, 0.9pt))
    txt(Xc(v), cy1 + 18, str(v), size: 8.5pt)
  }
  txt(cx0 - 44, (cy0 + cy1) / 2, [$G/G_"total max"$], size: 10pt, angle: 90deg)
  txt((cx0 + cx1) / 2, cy1 + 44, [脉冲数], size: 11pt)

  // 三条理论曲线
  let c-red = ()
  let c-blue = ()
  let c-gray = ()
  for k in range(41) {
    let t = k / 40 * 1.0   // 0..1 归一化脉冲数
    let n = t * 1000
    let g-red = 1 / (1 + calc.exp(-(n - 350) / 105))
    let g-blue = 1 / (1 + calc.exp(-(n - 560) / 190))
    let g-gray = 0.47 * (1 - calc.exp(-n / 620))
    c-red.push((Xc(n), Yc(g-red)))
    c-blue.push((Xc(n), Yc(g-blue)))
    c-gray.push((Xc(n), Yc(g-gray)))
  }
  draw.line(..c-gray.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#9a9a9a"), 2.2pt))
  draw.line(..c-blue.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 2.4pt))
  draw.line(..c-red.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.4pt))
  // 数据点与误差棒
  let pts-c = ((60, 0.06, 0.05), (120, 0.16, 0.12), (200, 0.38, 0.15), (300, 0.45, 0.16), (400, 0.50, 0.17),
    (500, 0.55, 0.16), (600, 0.62, 0.16), (700, 0.67, 0.14), (800, 0.68, 0.15), (1000, 0.78, 0.11))
  for (n, g, d) in pts-c {
    draw.line(P(Xc(n), Yc(g - d)), P(Xc(n), Yc(g + d)), stroke: st(rgb("#666666"), 1.4pt))
    ln((Xc(n) - 7, Yc(g - d)), (Xc(n) + 7, Yc(g - d)), stroke: st(rgb("#666666"), 1.4pt))
    ln((Xc(n) - 7, Yc(g + d)), (Xc(n) + 7, Yc(g + d)), stroke: st(rgb("#666666"), 1.4pt))
    circle(Xc(n), Yc(g), 5, fill: ink, stroke: none)
  }
  // 图例
  let lg2(y, col, lab) = {
    draw.line(P(388, y), P(424, y), stroke: st(col, 2.2pt))
    txt(432, y, lab, size: 10pt, anchor: "west")
  }
  lg2(570, red, [±40 %])
  lg2(596, blue, [±80 %])
  lg2(622, rgb("#9a9a9a"), [±100 %])
})
