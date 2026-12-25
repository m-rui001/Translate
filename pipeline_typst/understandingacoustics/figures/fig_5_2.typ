// =====================================================================
// 图 5.2 —— 薄膜-圆盘耦合系统的色散关系：tan(k_nL) 与质量加载项交点
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_2.png（744×705 px）
// 上半：tan(k_nL)（实线）与 (M_film/M_disk)*(k_nL)（虚线）随 k_nL 变化，
// 竖直虚线与 Δ 标出相邻两根的间隔；下半：正文式 (5.19)、(5.20) 及说明文字
// （原图为页面截图片段，左侧与底部有裁切，按原样保留可见内容）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 744
#let Hp = 705
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let ink = luma(15)
#let ax = 1.3pt + ink
// 数据 → 像素：x 0..4 → 109..670（140 px/单位）
#let X(x) = 109 + x * 140
// 纵轴按原图刻度位置分段映射（原扫描中 0 附近与远端间距不完全均匀）
#let Y(v) = {
  if v >= 1 { 209 - (v - 1) * 99 }
  else if v >= 0 { 259 - v * 50 }
  else if v >= -1 { 259 - v * 49 }
  else { 308 - (v + 1) * 100 }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(109, 8), P(109, 412), stroke: ax)
  draw.line(P(109, 259), P(676, 259), stroke: 1.1pt + ink)

  // 纵轴刻度 + 数字 3,2,1,0,-1,-2
  for (v, yy) in ((3, 11), (2, 110), (1, 209), (0, 259), (-1, 308), (-2, 408)) {
    draw.line(P(109, yy), P(121, yy), stroke: 1.1pt + ink)
    draw.content(P(102, yy), anchor: "east", text(size: 10.5pt)[#v])
  }
  // 横轴刻度 + 数字 1.0～4.0
  for i in range(1, 5) {
    let xx = X(i)
    draw.line(P(xx, 259), P(xx, 247), stroke: 1.1pt + ink)
    draw.content(P(xx, 266), anchor: "north", text(size: 10pt)[#(i * 1.0)])
  }

  // ---------- 实线：tan 型色散曲线（两支） ----------
  let b1 = ()
  for i in range(0, 101) {
    let xv = i / 100 * 1.02
    let yv = 0.5 + 0.83 * calc.tan(1.25 * xv)
    if yv < 3.25 { b1.push(P(X(xv), Y(yv))) }
  }
  draw.line(..b1, stroke: 1.9pt + ink)

  // 第二支：从 -2 经 (π,0) 上升
  let b2ctrl = ((2.2, -2.0), (2.4, -1.45), (2.6, -1.0), (2.8, -0.65), (3.0, -0.33), (3.1416, 0), (3.3, 0.2), (3.5, 0.55), (3.7, 0.95), (3.9, 1.35), (4.0, 1.6))
  let interp(ctrl, xv) = {
    let res = ctrl.first().at(1)
    for i in range(0, ctrl.len() - 1) {
      let (x0, y0) = ctrl.at(i)
      let (x1, y1) = ctrl.at(i + 1)
      if xv >= x0 and xv <= x1 { res = y0 + (y1 - y0) * (xv - x0) / (x1 - x0) }
    }
    res
  }
  let b2 = ()
  for i in range(0, 91) {
    let xv = 2.2 + i / 90 * 1.8
    b2.push(P(X(xv), Y(interp(b2ctrl, xv))))
  }
  draw.line(..b2, stroke: 1.9pt + ink, smooth: true)

  // ---------- 虚线：质量加载项 M_film/M_disk * (k_nL)，近似直线 ----------
  draw.line(P(X(0), Y(0.5)), P(X(4), Y(-0.27)), stroke: (paint: ink, thickness: 1.7pt, dash: (7pt, 4pt)))

  // ---------- 竖直虚线：π 与左邻根 ----------
  draw.line(P(X(3.1416), 14), P(X(3.1416), 410), stroke: (paint: ink, thickness: 1.1pt, dash: (4pt, 3pt)))
  draw.line(P(X(2.93), 282), P(X(2.93), 410), stroke: (paint: ink, thickness: 1.1pt, dash: (4pt, 3pt)))

  // Δ 双箭头
  draw.line(P(X(2.65), 386), P(X(2.90), 386), stroke: 1.1pt + ink, mark: (end: "stealth", scale: 0.55))
  draw.line(P(X(3.30), 386), P(X(3.17), 386), stroke: 1.1pt + ink, mark: (end: "stealth", scale: 0.55))
  draw.content(P(X(2.95), 390), anchor: "center", text(size: 11pt)[Δ])
  draw.content(P(X(3.1416), 416), anchor: "north", text(size: 11pt)[π])

  // ---------- 纵轴标题（旋转，分两行避免旋转文字包围盒超出左边界） ----------
  draw.content(P(26, 215), anchor: "center", {
    text(size: 10pt, rotate(-90deg, reflow: true)[$tan (k_n L)$ or])
  })
  draw.content(P(50, 215), anchor: "center", {
    text(size: 10pt, rotate(-90deg, reflow: true)[$(M_("film")\/M_("disk"))^(*) (k_n L)$])
  })

  // ---------- 图下方正文与公式（照原截图片段） ----------
  // 式 (5.19)
  draw.content(P(425, 512), anchor: "center", text(size: 12pt)[$C_n cos (k_n L) e^(j omega_n t) = D S_x k_n C_n sin (k_n L) e^(j omega_n t)$])
  draw.content(P(716, 512), anchor: "east", text(size: 10pt)[(5.19)])
  // 说明文字（左侧被裁：原图行首残缺）
  draw.content(P(20, 556), anchor: "west", text(size: 9.2pt)[$D\/rho$, Eq. (5.19) can be written in a form similar to the quantization])
  draw.content(P(20, 590), anchor: "west", text(size: 9.2pt)[n, of a fixed, mass-loaded string that was given in Eq. (3.68).])
  // 式 (5.20)（底部被裁）
  draw.content(P(340, 670), anchor: "center", text(size: 9.2pt)[$= (-omega^2 M_("film")) \/ (D S_x L) = - (k_n^2 M_("film") D) \/ (D S_x L) dot L = - M_("film") \/ M_("disk") (k_n L)$])
  draw.content(P(716, 664), anchor: "east", text(size: 10pt)[(5.20)])
})
