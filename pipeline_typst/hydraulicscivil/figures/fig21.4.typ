// =====================================================================
// 图 21.4 —— 沿程能量高度、比能、水位、水深与河床剖面
// 原图：figures/fig21.4.png（1240×369）
// 灰字=energy height，红点划线=specific energy，蓝线=water level，
// 绿竖线=flow depth，黑折线+剖面线=bed，另标 412.xx / 408.xx / 406.40 等高程。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1240
#let H = 369
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, curve, u) = (k.P, k.txt, k.curve, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#e31e23")
#let blue = rgb("#0089ce")
#let green = rgb("#009745")
#let gray = rgb("#9c9d9d")

// 河床剖面线（黑折线）
#let bed = ((20, 232), (130, 232), (140, 178), (185, 178), (220, 218),
  (300, 238), (400, 262), (500, 292), (555, 225), (590, 168), (690, 168),
  (760, 222), (850, 222), (955, 292), (1090, 315), (1210, 328), (1240, 330))

// 在河床下方画 V 形剖面符号
#let hatch-bed(pts, step: 13) = {
  for i in range(pts.len() - 1) {
    let (x0, y0) = (pts.at(i).at(0), pts.at(i).at(1))
    let (x1, y1) = (pts.at(i + 1).at(0), pts.at(i + 1).at(1))
    let d = calc.sqrt(calc.pow(x1 - x0, 2) + calc.pow(y1 - y0, 2))
    let n = int(d / step)
    for j in range(n + 1) {
      let t = if n == 0 { 0.5 } else { j / n }
      let x = x0 + (x1 - x0) * t
      let y = y0 + (y1 - y0) * t
      draw.line(P(x - 5, y + 3), P(x, y + 14), P(x + 5, y + 3), stroke: st(ink, 1.0pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 竖向虚线（断面位置） ============
  for (x, yb) in ((105, 260), (215, 240), (500, 300), (565, 240), (710, 220), (845, 235), (945, 300), (1205, 335)) {
    draw.line(P(x, 22), P(x, yb), stroke: st(ink, 1.1pt, dash: (5pt, 4pt)))
  }

  // ============ 河床剖面 ============
  hatch-bed(bed)
  draw.line(..bed.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.2pt))

  // ============ 水位线（蓝） ============
  draw.line(P(20, 75), P(100, 76), stroke: st(blue, 1.8pt))
  draw.line(P(100, 76), P(135, 104), stroke: st(blue, 1.8pt))
  draw.line(P(135, 104), P(160, 108), stroke: st(blue, 1.8pt))
  draw.line(P(160, 108), P(500, 123), stroke: st(blue, 1.8pt))
  draw.line(P(500, 123), P(540, 129), stroke: st(blue, 1.8pt))
  draw.line(P(540, 129), P(570, 133), stroke: st(blue, 1.8pt))
  draw.line(P(570, 133), P(800, 135), stroke: st(blue, 1.8pt))
  draw.line(P(800, 135), P(860, 133), stroke: st(blue, 1.8pt))
  draw.line(P(860, 133), P(900, 132), stroke: st(blue, 1.8pt))
  draw.line(P(900, 132), P(1150, 132), stroke: st(blue, 1.8pt))
  draw.line(P(1150, 132), P(1215, 136), stroke: st(blue, 1.8pt))

  // 局部水跃/跌落短线权重（蓝色小竖段与​屋面线）
  draw.line(P(110, 75), P(110, 112), stroke: st(blue, 1.6pt))

  // ============ 能量坡度线（红色点划线） ============
  draw.line(P(20, 75), P(700, 88), stroke: st(red, 1.8pt, dash: (8pt, 4pt, 1.5pt, 4pt)))
  draw.line(P(700, 88), P(700, 94), stroke: st(red, 1.4pt, dash: (6pt, 4pt)))
  draw.line(P(700, 94), P(950, 100), stroke: st(red, 1.8pt, dash: (8pt, 4pt, 1.5pt, 4pt)))
  draw.line(P(950, 100), P(1215, 103), stroke: st(red, 1.8pt, dash: (8pt, 4pt, 1.5pt, 4pt)))

  // ============ 水深竖线（绿） ============
  for (x, ytop, ybot) in ((137, 105, 178), (216, 109, 218), (505, 124, 292),
      (565, 132, 225), (945, 132, 292), (1205, 135, 328)) {
    draw.line(P(x, ytop), P(x, ybot), stroke: st(green, 1.8pt))
  }

  // ============ 顶部灰色高程数字 ============
  txt(145, 38, [412.28], size: 5.5pt, fill: gray)
  txt(262, 38, [412.28], size: 5.5pt, fill: gray)
  txt(532, 38, [412.17], size: 5.5pt, fill: gray)
  txt(592, 38, [412.17], size: 5.5pt, fill: gray)
  txt(980, 38, [412.05], size: 5.5pt, fill: gray)
  txt(1170, 38, [412.03], size: 5.5pt, fill: gray)

  // ============ 红色比能标注 ============
  txt(183, 62, [Δe=0], size: 5.5pt, fill: red)
  txt(245, 62, [4.28], size: 5.5pt, fill: red)
  txt(330, 60, [J#sub[E]\< J#sub[B]], size: 5.5pt, fill: red)
  txt(536, 68, [Δe=0], size: 5.5pt, fill: red)
  txt(594, 64, [13.47], size: 5.5pt, fill: red)
  txt(748, 66, [Δe=v#sub[sill]#super[2]/(2g)-v#sub[downstream]#super[2]/(2g)], size: 5pt, fill: red)
  txt(975, 82, [17.95], size: 5.5pt, fill: red)
  txt(1072, 72, [J#sub[E]\< J#sub[B]], size: 5.5pt, fill: red)
  txt(1165, 72, [8.03], size: 5.5pt, fill: red)

  // ============ 蓝色水位标注 ============
  txt(165, 98, [412.20], size: 5.5pt, fill: blue)
  txt(262, 98, [412.24], size: 5.5pt, fill: blue)
  txt(534, 112, [412.16], size: 5.5pt, fill: blue)
  txt(602, 112, [412.05], size: 5.5pt, fill: blue)
  txt(980, 122, [412.05], size: 5.5pt, fill: blue)
  txt(1170, 124, [412.00], size: 5.5pt, fill: blue)

  // ============ 绿色水深标注 ============
  txt(156, 126, [1.53], size: 5.5pt, fill: green)
  txt(258, 126, [4.24], size: 5.5pt, fill: green)
  txt(522, 142, [5.76], size: 5.5pt, fill: green)
  txt(586, 136, [3.35], size: 5.5pt, fill: green)
  txt(975, 146, [7.95], size: 5.5pt, fill: green)
  txt(1175, 148, [8.00], size: 5.5pt, fill: green)

  // ============ 黑色河床高程标注 ============
  txt(170, 162, [410.67], size: 5.5pt)
  txt(270, 192, [408.00], size: 5.5pt)
  txt(450, 262, [406.40], size: 5.5pt)
  txt(602, 157, [408.70], size: 5.5pt)
  txt(790, 208, [407.30], size: 5.5pt)
  txt(982, 278, [404.10], size: 5.5pt)
  txt(1160, 305, [404.00], size: 5.5pt)
  txt(42, 210, [伊萨尔], size: 5.5pt)

  // ============ 底部图例 ============
  txt(22, 337, [能量高度 [m.a.s.l.]], size: 7pt, fill: gray, anchor: "west")
  txt(240, 337, [比能 [m]], size: 7pt, fill: red, anchor: "west")
  txt(445, 337, [水位 [m.a.s.l.]], size: 7pt, fill: blue, anchor: "west")
  txt(665, 337, [水深 [m]], size: 7pt, fill: green, anchor: "west")
  txt(820, 337, [河床 [m.a.s.l.]], size: 7pt, anchor: "west")
})
