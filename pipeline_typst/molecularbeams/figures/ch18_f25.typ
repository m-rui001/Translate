// 图 18.25　He 双激发态布居分布（直方图）与平滑分辨函数曲线
// 上横轴：p_PII/p_P（10⁻⁷）；下横轴：p_ell + p_RII（a.u.，−1…1）；
// 纵轴：counts（0…约 290）。直方图为逐 bin 统计，平滑曲线在 0 附近有极窄峰。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 719
#let H = 614
#let w-cm = 11
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  // 白色满幅底板，固定坐标包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")

  // 绘图区：左 147.5，右 712，上 106.5，下 496.5
  let L = 147.5
  let R = 712
  let T = 106.5
  let B = 496.5
  // 下横轴：−1…1（0 在 448，1 a.u. = 264 px）
  let XB(x) = 448 + 264 * x
  // 上横轴：−8…8（0 在 432，1 单位 = 31.1 px）
  let XT(x) = 432 - 31.1 * x
  // 纵轴：0…300（0 在 494.5，100 counts = 132 px）
  let Y(v) = 494.5 - 1.32 * v

  // 外框
  draw.rect(P(L, T), P(R, B), stroke: 1.5pt + ink, fill: none)

  // ── 上横轴刻度（主刻度 ±0、±4、±8，标注 8、4、0、−4、−8）──
  for t in (8, 4, 0, -4, -8) {
    let x = XT(t)
    draw.line(P(x, T), P(x, T + 10), stroke: 1.1pt + ink)
    draw.content(P(x, 82), text(size: 15pt)[#t])
  }
  // 上轴标题：p_PII/p_P ( 10⁻⁷ )
  draw.content(P(430, 22), text(size: 19pt)[p#sub[PII]/p#sub[P] #h(4pt) ( 10#super[−7] )])

  // ── 下横轴刻度（主刻度 −1、0、1；次刻度 ±0.5）──
  for t in (-1, 0, 1) {
    let x = XB(t)
    draw.line(P(x, B), P(x, B - 10), stroke: 1.1pt + ink)
  }
  // 下轴数字与原图一致，位置略偏于刻度左侧
  draw.content(P(180, 530), text(size: 15pt)[−1])
  draw.content(P(430, 530), text(size: 15pt)[0])
  draw.content(P(678, 532), text(size: 15pt)[1])
  for t in (-0.5, 0.5) {
    let x = XB(t)
    draw.line(P(x, B), P(x, B - 6), stroke: 0.9pt + ink)
  }
  // 下轴标题
  draw.content(P(432, 588), text(size: 19pt)[p#sub[ell] + p#sub[RII] #h(8pt) (a.u.)])

  // ── 纵轴刻度（每 50 一格，标注 0、100、200）──
  for k in range(0, 6) {
    let v = k * 50
    let len = if calc.rem(k, 2) == 0 { 10 } else { 6 }
    draw.line(P(L, Y(v)), P(L - len, Y(v)), stroke: 1.0pt + ink)
    if calc.rem(k, 2) == 0 {
      draw.content(P(125, Y(v)), text(size: 15pt)[#v], anchor: "east")
    }
  }
  // 纵轴标题（旋转）
  draw.content(P(23, 298), text(size: 19pt, rotate(-90deg, reflow: true)[计数]))

  // ── 直方图阶梯（按原图逐 bin 量取的 bin 边界与计数高度）──
  // (x_left, x_right, top_y)
  let bins = (
    (360, 386, 488), (386, 398, 472), (398, 410, 462), (410, 426, 352),
    (426, 438, 294), (438, 450, 176), (450, 458, 130), (458, 468, 140),
    (468, 478, 214), (478, 486, 276), (486, 494, 360), (494, 504, 401),
    (504, 512, 443), (512, 522, 449), (522, 540, 474), (540, 554, 486),
    (554, 572, 489), (572, 584, 490), (584, 600, 491),
  )
  for (x0, x1, ty) in bins {
    draw.line(P(x0, 494.5), P(x0, ty), P(x1, ty), P(x1, 494.5), stroke: 1.0pt + ink)
  }

  // ── 平滑分辨函数曲线：左侧近乎垂直陡升，右侧指数拖尾 ──
  let curve = (
    (444, 492), (447, 420), (448.5, 320), (449.5, 230), (450.5, 130),
    (452, 168), (454, 208), (456, 262), (458, 302), (460, 339),
    (462, 366), (464, 390), (466, 408), (468, 421), (470, 434),
    (472, 443), (474, 451), (476, 457), (478, 462), (480, 466),
    (484, 472), (488, 476), (492, 479), (496, 482), (504, 486),
    (512, 488), (522, 490), (540, 491), (560, 491.5),
  )
  draw.line(..curve.map(p => P(p.at(0), p.at(1))), stroke: 1.4pt + ink)

  // ── FWHM 双向箭头与标注：左箭头尖 423，右箭头尖 484，水平线 y≈305 ──
  let ay = 305.5
  // 左箭头（自左向右）
  draw.line(P(324, ay), P(423, ay), stroke: 1.0pt + ink)
  draw.line(P(423, ay), P(405, ay - 7), stroke: 1.0pt + ink)
  draw.line(P(423, ay), P(405, ay + 7), stroke: 1.0pt + ink)
  // 右箭头（自右向左）
  draw.line(P(586, ay), P(484, ay), stroke: 1.0pt + ink)
  draw.line(P(484, ay), P(502, ay - 7), stroke: 1.0pt + ink)
  draw.line(P(484, ay), P(502, ay + 7), stroke: 1.0pt + ink)
  // 文字
  draw.content(P(205, 288), text(size: 15pt)[0.22 a.u.], anchor: "west")
  draw.content(P(205, 332), text(size: 15pt)[FWHM], anchor: "west")
})
