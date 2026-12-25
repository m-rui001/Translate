// =====================================================================
// 图 10.9 —— 典型几何角系数图线（表 10.3 情况 1–4，原书旋转 90° 排布）
// 原图：figures/fig10-09-zh.png（1676×2346）
// 说明：按原图 2×2 四幅图排布，分别绘制相交矩形、相距矩形、同轴圆盘、
//       平行矩形等角系数曲线族（曲线为按原图走势的参数化近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1676
#let H = 2346
#let wcm = 10.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 10.54cm, height: 14.72cm, margin: (left: 0.03cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.4pt, lang: "zh", region: "cn")

// 一个图框与坐标标签
#let panel(x0, y0, x1, y1, title, xlab, ylab) = {
  rect(x0, y0, x1, y1, stroke: st(ink, 1.1pt))
  // 内部网格
  for i in range(1, 5) {
    let xx = x0 + (x1 - x0) * i / 5
    pl(((xx, y0), (xx, y1)), stroke: st(ink, 0.4pt, dash: (3pt, 3pt)))
  }
  txt((x0 + x1) / 2, y1 + 26, xlab, size: 5.2pt)
  txt(x1 + 34, (y0 + y1) / 2, rotate(-90deg, reflow: true)[#title], size: 5.0pt)
  txt(x0 - 34, (y0 + y1) / 2, rotate(-90deg, reflow: true)[#ylab], size: 5.0pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：相交矩形（表 10.3 情况 2） =================
  panel(45, 30, 755, 990, [相交矩形：表 10.3 情况 2], [$F_(1-2)$], [左纵坐标 $phi = 90 degree$])
  // 曲线族（随 h/l 增大，F 增大）
  for i in range(0, 9) {
    let f0 = 0.06 + i * 0.105
    let pts = ()
    for j in range(0, 30) {
      let xx = 60 + j * 23
      let yy = 990 - (f0 + 0.02 * calc.sin(j * 0.4 + i)) * 900
      pts.push((xx, calc.max(yy, 40)))
    }
    pl(pts, stroke: st(ink, if calc.rem(i, 2) == 0 { 0.8pt } else { 0.5pt }, dash: if calc.rem(i, 3) == 0 { (4pt, 3pt) } else { none }))
  }
  // 曲线族参数标注
  for (i, lab) in ((0, [0.1]), (2, [0.3]), (4, [0.6]), (6, [1.0]), (8, [2.0])) {
    txt(160 + i * 70, 140 + i * 22, lab, size: 4.2pt)
  }
  txt(740, 400, [$h \/ l$], size: 5.2pt, angle: 90deg)
  txt(400, 130, [$2$], size: 4.6pt)

  // ================= 右上：同轴圆盘（表 10.3 情况 3） =================
  panel(860, 30, 1600, 990, [同轴圆盘：表 10.3 情况 3], [$F_(1-2)$], [$phi = 90 degree$])
  for i in range(0, 8) {
    let f0 = 0.05 + i * 0.115
    let pts = ()
    for j in range(0, 34) {
      let xx = 880 + j * 21
      let yy = 985 - f0 * 900 * (1 - 0.35 * calc.sin(j * 0.22 + i * 0.4)) 
      pts.push((xx, calc.max(yy, 50)))
    }
    pl(pts, stroke: st(ink, 0.75pt))
  }
  for (i, lab) in ((0, [1.0]), (2, [1.5]), (4, [2]), (6, [3])) {
    txt(980 + i * 80, 200 + i * 26, lab, size: 4.2pt)
  }
  txt(1570, 420, [$h \/ r_1$], size: 5.2pt, angle: 90deg)

  // ================= 左下：相距矩形（表 10.3 情况 1） =================
  panel(45, 1150, 755, 2140, [相距矩形：表 10.3 情况 1], [$F_(1-2)$], [左纵坐标 $phi = 30 degree$])
  for i in range(0, 9) {
    let f0 = 0.04 + i * 0.10
    let pts = ()
    for j in range(0, 30) {
      let xx = 60 + j * 23
      let yy = 2140 - f0 * 960 * (1 - 0.3 * calc.exp(-j * 0.2))
      pts.push((xx, calc.max(yy, 1160)))
    }
    pl(pts, stroke: st(ink, if calc.rem(i, 2) == 0 { 0.8pt } else { 0.5pt }, dash: if i < 3 { (4pt, 3pt) } else { none }))
  }
  txt(400, 1250, [$w \/ l = 20$], size: 4.4pt)
  for (i, lab) in ((0, [0.2]), (2, [0.5]), (4, [1.0]), (6, [2.0]), (8, [4.0])) {
    txt(140 + i * 65, 1320 + i * 26, lab, size: 4.2pt)
  }
  txt(740, 1520, [$h \/ l$], size: 5.2pt, angle: 90deg)

  // ================= 右下：平行矩形（表 10.3 情况 4） =================
  panel(860, 1150, 1600, 2140, [平行矩形：表 10.3 情况 4], [$F_(1-2)$], [左纵坐标 $phi = 90 degree$])
  for i in range(0, 8) {
    let f0 = 0.1 + i * 0.1
    let pts = ()
    for j in range(0, 30) {
      let xx = 880 + j * 23
      let yy = 2135 - f0 * 940 * (1 - 0.5 * (j / 30))
      pts.push((xx, calc.max(yy, 1170)))
    }
    pl(pts, stroke: st(ink, 0.75pt))
  }
  txt(1570, 1500, [$h \/ r_1$], size: 5.2pt, angle: 90deg)
})
