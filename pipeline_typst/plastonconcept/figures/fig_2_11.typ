// =====================================================================
// 图 2.11 —— Fe 与 Ta 纳米压痕形核路径的势能曲线与叠加应力张量
// 原图：figures/fig_2_11.png（995×1068）
// (a) Fe：势垒 78.1 eV，叠加应力张量 [-3.9 -2.2 0.2; -2.2 -4.0 0.05; 0.2 0.05 -1.5] GPa
// (b) Ta：势垒 78.2 eV，叠加应力张量 [-4.8 -2.9 0.8; -2.9 -5.2 0.8; 0.8 0.8 -2.2] GPa
// 右侧 2×2 原子位错环构型（a–d）为矢量近似。
// 坐标按原图像素量取：绘图框 x 126–575；Fe y 104–418，Ta y 643–958。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 995
#let H = 1068
#let wcm = 14.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 9pt, lang: "en")

#let c-purp = rgb("#8a3fa0")
#let c-blue = rgb("#4a72b8")

// 绘图框通用横坐标：0.0–1.0 对应像素 126–576
#let X(e) = 126 + e * 450
// 纵坐标：-60–100 eV，底/顶由调用方给出
#let Yfe(v) = 418 - (v + 60) * 1.9625
#let Yta(v) = 958 - (v + 60) * 1.96875

// 势能曲线：紫色折线 + 方点；关键点 a–d 用黑边紫心圆
#let energy-curve(Y, pts, key-pts) = {
  let q = pts.map(p => (X(p.at(0)), Y(p.at(1))))
  draw.line(..q.map(p => P(p.at(0), p.at(1))), stroke: c-purp + 1.2pt)
  for p in q {
    rect(p.at(0) - 3.6, p.at(1) - 3.6, p.at(0) + 3.6, p.at(1) + 3.6, fill: c-purp, stroke: none)
  }
  for p in key-pts {
    let cx = X(p.at(0))
    let cy = Y(p.at(1))
    circ(cx, cy, 9.5, fill: white, stroke: black + 2.2pt)
    circ(cx, cy, 5.0, fill: c-purp, stroke: none)
  }
}

// 3×3 应力张量（带方括号）：列中心间距 56 px、行距 23 px，与原文对齐
#let tensor(cx, cy, vals, row-gap: 23, col-gap: 56) = {
  // 左、右方括号
  ln(((cx - 85, cy - 30), (cx - 76, cy - 30), (cx - 76, cy + 31), (cx - 85, cy + 31)), stroke: black + 1.0pt)
  ln(((cx + 85, cy - 30), (cx + 76, cy - 30), (cx + 76, cy + 31), (cx + 85, cy + 31)), stroke: black + 1.0pt)
  for r in range(0, 3) {
    for c in range(0, 3) {
      txt(cx + (c - 1) * col-gap, cy + (r - 1) * row-gap, vals.at(r * 3 + c), size: 7.2pt)
    }
  }
}

// 单个原子位错环（空心彩色点环，椭圆）
#let loop(cx, cy, rx, ry, n: 42) = {
  let cols = (rgb("#4048a8"), rgb("#6a64b8"), rgb("#4c9a58"), rgb("#d65060"), rgb("#4a9aa8"))
  for k in range(0, 3) {
    let a = rx - k * 2.2
    let b = ry - k * 1.6
    for i in range(0, n) {
      let ang = 2 * 3.1416 * i / n
      let wob = 1 + 0.06 * calc.sin(3 * ang + k)
      let x = cx + a * wob * calc.cos(ang)
      let y = cy + b * wob * calc.sin(ang)
      let col = cols.at(calc.rem(i + k * 2, cols.len()))
      circ(x, y, 1.7, fill: col, stroke: none)
    }
  }
}

// 方形原子快照框
#let frame(x0, y0, x1, y1, loops: ()) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 3pt, fill: rgb("#f6f6f6"), stroke: rgb("#b8b8b8") + 1.4pt)
  // 底部浅阴影
  rect(x0 + 8, y1 - 10, x1 - 8, y1 - 3, fill: rgb("#ececec"), stroke: none)
  for l in loops {
    loop(x0 + l.at(0), y0 + l.at(1), l.at(2), l.at(3))
  }
}

// 坐标三轴（原图右上角小坐标）：原点 (ox, oy)，向上 z、向右 x，并带 y 标签
#let mini-tripod(ox, oy, xlab) = {
  circ(ox, oy, 5.5, fill: white, stroke: black + 1.4pt)
  draw.line(P(ox - 3.2, oy - 3.2), P(ox + 3.2, oy + 3.2), stroke: black + 1.2pt)
  draw.line(P(ox + 3.2, oy - 3.2), P(ox - 3.2, oy + 3.2), stroke: black + 1.2pt)
  arrow((ox, oy - 5), (ox, oy - 40), stroke: black + 1.2pt, fill: black, head: 8, wing: 3.2)
  arrow((ox + 5, oy), (ox + 42, oy), stroke: black + 1.2pt, fill: black, head: 8, wing: 3.2)
  txt(ox - 30, oy - 50, [$z$:[$overline(1)overline(1)2$]], size: 9pt)
  txt(ox - 32, oy + 16, [$y$:[110]], size: 9pt)
  txt(ox + 53, oy + 16, xlab, size: 9pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a) Fe ===================
  txt(10, 30, [(a) Fe], size: 12pt, anchor: "west")
  rect(126, 104, 575, 418, fill: none, stroke: black + 1.2pt)
  for (k, lab) in ((0, "0.0"), (1, "0.2"), (2, "0.4"), (3, "0.6"), (4, "0.8"), (5, "1.0")) {
    let xx = X(k * 0.2)
    draw.line(P(xx, 418), P(xx, 410), stroke: black + 1.0pt)
    draw.line(P(xx, 104), P(xx, 112), stroke: black + 1.0pt)
    txt(xx, 440, lab, size: 8.5pt)
  }
  for (v, lab) in ((-60, "-60"), (-40, "-40"), (-20, "-20"), (0, "0"), (20, "20"), (40, "40"),
                   (60, "60"), (80, "80"), (100, "100")) {
    let yy = Yfe(v)
    draw.line(P(126, yy), P(134, yy), stroke: black + 1.0pt)
    draw.line(P(575, yy), P(567, yy), stroke: black + 1.0pt)
    txt(116, yy, lab, size: 8.5pt, anchor: "east")
  }
  txt(62, 261, [势能（eV）], size: 9pt, rot: -90deg)
  txt(351, 470, [反应坐标], size: 9pt)
  // 曲线与关键点
  let fe-pts = ((0, 0), (0.02, 0), (0.09, 1), (0.15, 2), (0.21, 15), (0.29, 48), (0.37, 62),
                (0.45, 72), (0.52, 76), (0.58, 78), (0.72, 78), (0.82, 77), (0.93, 69), (1.0, 65))
  energy-curve(Yfe, fe-pts, ((0.01, 0), (0.29, 48), (0.75, 78), (1.0, 65)))
  // 活化能蓝色竖线与基线（峰顶到 0 eV 的单向向下箭头）
  let ax-fe = X(0.745)
  draw.line(P(126, Yfe(0)), P(ax-fe, Yfe(0)), stroke: c-blue + 1.4pt)
  draw.line(P(ax-fe, Yfe(78)), P(ax-fe, Yfe(0) + 8), stroke: c-blue + 1.8pt)
  ln(((ax-fe, Yfe(0)), (ax-fe - 6, Yfe(0) + 12), (ax-fe + 6, Yfe(0) + 12)), fill: c-blue, stroke: none)
  txt(380, 280, [激活能 78.1 eV], size: 9pt)
  // a,b,c,d 标注
  txt(148, 322, [a], size: 10pt)
  txt(245, 181, [b], size: 10pt)
  txt(462, 122, [c], size: 10pt)
  txt(548, 202, [d], size: 10pt)
  // 叠加应力张量
  txt(315, 329, [叠加应力张量：], size: 9pt)
  txt(237, 376, [$sigma$ =], size: 9.5pt)
  tensor(347.5, 376, ("−3.9", "−2.2", "0.2", "−2.2", "−4.0", "0.05", "0.2", "0.05", "−1.5"))
  txt(478, 376, [GPa], size: 8.5pt, anchor: "west")

  // Fe 右侧快照（2×2 方框，x 659–789 / 846–981）
  frame(659, 102, 789, 249)
  frame(846, 102, 981, 249, loops: ((44, 38, 15, 7),))
  frame(659, 330, 789, 478, loops: ((42, 82, 29, 13),))
  frame(846, 330, 981, 478, loops: ((45, 88, 40, 17),))
  // 尺寸标注
  draw.line(P(659, 86), P(789, 86), stroke: black + 1.0pt)
  ln(((659, 86), (669, 82), (669, 90)), fill: black, stroke: none)
  ln(((789, 86), (779, 82), (779, 90)), fill: black, stroke: none)
  txt(724, 72, [24.5 nm], size: 9pt)
  draw.line(P(648, 102), P(648, 249), stroke: black + 1.0pt)
  ln(((648, 102), (644, 112), (652, 112)), fill: black, stroke: none)
  ln(((648, 249), (644, 239), (652, 239)), fill: black, stroke: none)
  txt(632, 175, [28.1 nm], size: 9pt, rot: -90deg)
  txt(724, 274, [深度：9.95 nm], size: 9pt)
  txt(724, 298, [a], size: 10pt)
  txt(914, 298, [b], size: 10pt)
  txt(724, 524, [c], size: 10pt)
  txt(914, 524, [d], size: 10pt)
  mini-tripod(900, 70, [$x$:[$overline(1)$11]])

  // =================== (b) Ta ===================
  txt(10, 576, [(b) Ta], size: 12pt, anchor: "west")
  rect(126, 643, 575, 958, fill: none, stroke: black + 1.2pt)
  for (k, lab) in ((0, "0.0"), (1, "0.2"), (2, "0.4"), (3, "0.6"), (4, "0.8"), (5, "1.0")) {
    let xx = X(k * 0.2)
    draw.line(P(xx, 958), P(xx, 950), stroke: black + 1.0pt)
    draw.line(P(xx, 643), P(xx, 651), stroke: black + 1.0pt)
    txt(xx, 980, lab, size: 8.5pt)
  }
  for (v, lab) in ((-60, "-60"), (-40, "-40"), (-20, "-20"), (0, "0"), (20, "20"), (40, "40"),
                   (60, "60"), (80, "80"), (100, "100")) {
    let yy = Yta(v)
    draw.line(P(126, yy), P(134, yy), stroke: black + 1.0pt)
    draw.line(P(575, yy), P(567, yy), stroke: black + 1.0pt)
    txt(116, yy, lab, size: 8.5pt, anchor: "east")
  }
  txt(62, 800, [势能（eV）], size: 9pt, rot: -90deg)
  txt(351, 1010, [反应坐标], size: 9pt)
  let ta-pts = ((0.0, 0), (0.07, 0), (0.13, 1), (0.21, 16), (0.29, 69), (0.365, 79), (0.45, 77),
                (0.53, 70), (0.61, 57), (0.70, 45), (0.80, 20), (0.90, -7), (0.99, -23))
  energy-curve(Yta, ta-pts, ((0.01, 0), (0.365, 79), (0.71, 45), (1.0, -23)))
  let ax-ta = X(0.365)
  draw.line(P(126, Yta(0)), P(ax-ta, Yta(0)), stroke: c-blue + 1.4pt)
  draw.line(P(ax-ta, Yta(79)), P(ax-ta, Yta(0) + 8), stroke: c-blue + 1.8pt)
  ln(((ax-ta, Yta(0)), (ax-ta - 6, Yta(0) + 12), (ax-ta + 6, Yta(0) + 12)), fill: c-blue, stroke: none)
  txt(315, 820, [激活能 78.2 eV], size: 9pt)
  txt(133, 870, [a], size: 10pt)
  txt(230, 668, [b], size: 10pt)
  txt(413, 735, [c], size: 10pt)
  txt(495, 848, [d], size: 10pt)
  txt(325, 868, [叠加应力张量：], size: 9pt)
  txt(287, 916, [$sigma$ =], size: 9.5pt)
  tensor(350, 916, ("−4.8", "−2.9", "0.8", "−2.9", "−5.2", "0.8", "0.8", "0.8", "−2.2"), row-gap: 22, col-gap: 56)
  txt(480, 916, [GPa], size: 8.5pt, anchor: "west")

  // Ta 右侧快照
  frame(659, 640, 789, 790)
  frame(846, 640, 981, 790, loops: ((52, 45, 19, 8),))
  frame(659, 866, 789, 1016, loops: ((50, 78, 40, 16),))
  frame(846, 866, 981, 1016, loops: ((50, 80, 48, 23),))
  draw.line(P(659, 618), P(789, 618), stroke: black + 1.0pt)
  ln(((659, 618), (669, 614), (669, 622)), fill: black, stroke: none)
  ln(((789, 618), (779, 614), (779, 622)), fill: black, stroke: none)
  txt(724, 604, [28.3 nm], size: 9pt)
  draw.line(P(648, 640), P(648, 790), stroke: black + 1.0pt)
  ln(((648, 640), (644, 650), (652, 650)), fill: black, stroke: none)
  ln(((648, 790), (644, 780), (652, 780)), fill: black, stroke: none)
  txt(632, 715, [32.3 nm], size: 9pt, rot: -90deg)
  txt(724, 808, [深度：11.5 nm], size: 9pt)
  txt(724, 832, [a], size: 10pt)
  txt(914, 832, [b], size: 10pt)
  txt(724, 1042, [c], size: 10pt)
  txt(914, 1042, [d], size: 10pt)
  mini-tripod(900, 610, [$x$:[$overline(1)$11]])
})
