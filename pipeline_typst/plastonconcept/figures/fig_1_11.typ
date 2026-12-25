// =====================================================================
// 图 1.11 —— ZKX600 镁合金形变孪晶面积分数随名义应变的变化
// 原图：figures/fig_1_11.png（670×509）
// 两条折线：d=23.3 µm（粗晶，高孪晶分数）与 d=0.98 µm（超细晶，受抑制）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 670
#let H = 509
#let wcm = 11.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 9pt, lang: "en")

// 坐标框（像素）：左 100、右 632.5、上 39.5、下 431
// 横轴 0.00 在 x=125.5，每 0.02 占 50.7 px；纵轴 0.00 在 y=412.5，每 0.05 占 93.25 px
#let x0 = 100
#let x1 = 632.5
#let ytop = 39.5
#let ybot = 431
#let X(e) = 125.5 + e * 2535
#let Y(v) = 412.5 - v * 1865

#let c-line = rgb("#4d4d4d")
#let c-mark = rgb("#808080")
#let c-arrow = rgb("#dcdcdc")

#let tick(xa, ya, xb, yb) = draw.line(P(xa, ya), P(xb, yb), stroke: black + 1.0pt)

// 折线 + 实心圆点
#let series(pts) = {
  let q = pts.map(p => (X(p.at(0)), Y(p.at(1))))
  draw.line(..q.map(p => P(p.at(0), p.at(1))), stroke: c-line + 1.3pt)
  for p in pts {
    circ(X(p.at(0)), Y(p.at(1)), 6.2, fill: c-mark, stroke: rgb("#606060") + 0.8pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 标题 ----------
  txt(412, 20, [Mg-Zn-Zr-Ca (ZKX600)], size: 10.5pt)

  // ---------- 坐标框与刻度 ----------
  rect(x0, ytop, x1, ybot, fill: none, stroke: black + 1.2pt)
  for (k, lab) in ((0, "0.00"), (1, "0.05"), (2, "0.10"), (3, "0.15"), (4, "0.20")) {
    let xx = X(k * 0.05)
    tick(xx, ybot, xx, ybot - 8)
    tick(xx, ytop, xx, ytop + 8)
    txt(xx, ybot + 22, lab, size: 9.5pt)
  }
  for (k, lab) in ((0, "0.00"), (1, "0.05"), (2, "0.10"), (3, "0.15"), (4, "0.20")) {
    let yy = Y(k * 0.05)
    tick(x0, yy, x0 + 9, yy)
    tick(x1, yy, x1 - 9, yy)
    txt(x0 - 8, yy, lab, size: 9.5pt, anchor: "east")
  }
  // 纵轴次刻度（每 0.025 一格）
  for k in (1, 3, 5, 7) {
    let yy = Y(k * 0.025)
    tick(x0, yy, x0 + 5, yy)
    tick(x1, yy, x1 - 5, yy)
  }

  // 轴标题
  txt((x0 + x1) / 2, 486, [名义应变，$epsilon$], size: 10.5pt)
  txt(24, (ytop + ybot) / 2, [孪晶区], size: 10.5pt, rot: -90deg)

  // ---------- 数据折线 ----------
  // d = 23.3 µm：高孪晶分数
  series(((0.0, 0.0), (0.030, 0.087), (0.080, 0.164), (0.148, 0.186)))
  // d = 0.98 µm：晶粒细化后孪晶受抑制
  series(((0.0, 0.0), (0.040, 0.003), (0.090, 0.011), (0.145, 0.015)))

  // ---------- 向下大箭头 ----------
  let ax0 = 352
  let ax1 = 420
  let ay0 = 168
  let ay1 = 300
  let ah = 332
  // 箭身
  rect(ax0, ay0, ax1, ay1, fill: c-arrow, stroke: rgb("#9a9a9a") + 0.9pt)
  // 箭头三角
  ln(((ax0 - 14, ay1), (ax1 + 14, ay1), ((ax0 + ax1) / 2, ah)), fill: c-arrow, stroke: rgb("#9a9a9a") + 0.9pt)

  // ---------- 说明文字与晶粒尺寸标注 ----------
  txt(438, 180, [晶粒细化], size: 9.5pt, anchor: "west")
  txt(438, 205, [抑制形变], size: 9.5pt, anchor: "west")
  txt(438, 230, [孪生], size: 9.5pt, anchor: "west")
  txt(438, 255, [], size: 9.5pt, anchor: "west")

  txt(514, 63, [d=23.3 µm], size: 9.5pt, anchor: "west")
  txt(522, 372, [d=0.98 µm], size: 9.5pt, anchor: "west")
})
