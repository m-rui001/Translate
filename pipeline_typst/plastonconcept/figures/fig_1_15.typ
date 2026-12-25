// =====================================================================
// 图 1.15 —— 不同晶粒尺寸试样单位面积形变孪晶数量随工程应变的演化
// 原图：figures/fig_1_15.png（670×519）
// 纵轴为对数坐标（10^8–10^14 m^-2）；三条曲线：d=15.4、4.5、0.79 µm
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 670
#let H = 519
#let wcm = 11.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 9pt, lang: "en")

// 坐标框（像素）：左 130、右 642、上 24.5、下 437
// 横轴：0.0–0.5，1024 px/单位；纵轴：10^8（y=437）到 10^14（y=24.5），68.83 px/十倍程
#let x0 = 130
#let x1 = 642
#let ytop = 24.5
#let ybot = 437
#let X(e) = 130 + e * 1024
#let Y(v) = 437 - (calc.log(v) / calc.log(10) - 8) * 68.83

#let c-blue = rgb("#2f42b5")
#let c-green = rgb("#2f8f2f")
#let c-red = rgb("#e02020")

#let tick(xa, ya, xb, yb) = draw.line(P(xa, ya), P(xb, yb), stroke: black + 0.9pt)

// 数据系列：折线 + 空心标记
#let series(pts, col, shape: "square") = {
  let q = pts.map(p => (X(p.at(0)), Y(p.at(1))))
  draw.line(..q.map(p => P(p.at(0), p.at(1))), stroke: col + 1.25pt)
  for p in q {
    if shape == "square" {
      rect(p.at(0) - 5.2, p.at(1) - 5.2, p.at(0) + 5.2, p.at(1) + 5.2,
           fill: white, stroke: col + 1.2pt)
    } else if shape == "circle" {
      circ(p.at(0), p.at(1), 5.6, fill: white, stroke: col + 1.2pt)
    } else {
      ln(((p.at(0), p.at(1) - 6.5), (p.at(0) - 6.2, p.at(1) + 5.2), (p.at(0) + 6.2, p.at(1) + 5.2)),
         close: true, fill: white, stroke: col + 1.2pt)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标框与刻度 ----------
  rect(x0, ytop, x1, ybot, fill: none, stroke: black + 1.2pt)
  for (k, lab) in ((0, "0.0"), (1, "0.1"), (2, "0.2"), (3, "0.3"), (4, "0.4"), (5, "0.5")) {
    let xx = X(k * 0.1)
    tick(xx, ybot, xx, ybot - 8)
    tick(xx, ytop, xx, ytop + 8)
    txt(xx, ybot + 20, lab, size: 11pt)
  }
  for k in (1, 3, 5, 7, 9) {
    let xx = X(k * 0.05)
    tick(xx, ybot, xx, ybot - 5)
  }
  // 纵轴主刻度（10^8..10^14）与次刻度（2–9 倍）
  for k in range(0, 7) {
    let yy = Y(calc.pow(10, 8 + k))
    tick(x0, yy, x0 + 9, yy)
    tick(x1, yy, x1 - 9, yy)
    txt(x0 - 9, yy, box(baseline: 2pt)[#text(size: 10pt)[10]#super[#str(8 + k)]],
        size: 11pt, anchor: "east")
  }
  for k in range(0, 6) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let yy = Y(m * calc.pow(10, 8 + k))
      tick(x0, yy, x0 + 4.5, yy)
      tick(x1, yy, x1 - 4.5, yy)
    }
  }

  // 轴标题
  txt((x0 + x1) / 2, 497, [工程应变，$e$], size: 11pt)
  txt(36, (ytop + ybot) / 2, [单位面积形变孪晶数，\
      $N_("DT")$（个 / m#super[2]）], size: 10pt, rot: -90deg)

  // ---------- 数据折线 ----------
  // d = 15.4 µm（蓝色方块）
  series(((0.05, 8.8e8), (0.10, 1.3e10), (0.20, 1.1e10), (0.40, 2.7e10)), c-blue, shape: "square")
  // d = 4.5 µm（绿色圆圈）
  series(((0.05, 1.7e10), (0.10, 1.4e10), (0.20, 5.1e10), (0.40, 2.3e11)), c-green, shape: "circle")
  // d = 0.79 µm（红色三角）
  series(((0.05, 5.7e11), (0.10, 1.25e12), (0.20, 1.93e12), (0.40, 3.1e12)), c-red, shape: "tri")

  // ---------- 图例 ----------
  rect(152, 38, 425, 133, fill: white, stroke: black + 1.0pt)
  // 方块
  rect(160, 45, 171, 56, fill: white, stroke: c-blue + 1.2pt)
  draw.line(P(171, 50.5), P(196, 50.5), stroke: c-blue + 1.25pt)
  txt(196, 51, [d = 15.4 µm], size: 10.5pt, anchor: "west")
  // 圆圈
  circ(165.5, 82, 5.6, fill: white, stroke: c-green + 1.2pt)
  draw.line(P(171, 82), P(196, 82), stroke: c-green + 1.25pt)
  txt(196, 82, [d = 4.5 µm], size: 10.5pt, anchor: "west")
  // 三角
  ln(((165.5, 106), (159.5, 117.5), (171.5, 117.5)), close: true, fill: white, stroke: c-red + 1.2pt)
  draw.line(P(171, 112), P(196, 112), stroke: c-red + 1.25pt)
  txt(196, 112, [d = 0.79 µm], size: 10.5pt, anchor: "west")
})
