// =====================================================================
// 图 16.3 —— 总稳定同位素分析（BSIA）与氨基酸化合物特异性
//            同位素分析（CSIA）的营养级分馏对比示意
// 原图：figures/fig16_3.png（1670 × 730 px），左右双面板：
//   左：BSIA —— 单个生物整体 δ¹⁵N/δ¹³C 随营养级 (1→3) 的线性富集，
//       每升一个营养级 δ¹⁵N +3.4‰、δ¹³C +0.4‰；红色大括号标出两段
//       各 +3.4‰，青色水平箭头标出两段各 +0.4‰。
//   右：CSIA for amino acids —— 谷氨酸（Glutamic acid）随营养级
//       每级 δ¹⁵N +7.6‰、δ¹³C +0.4‰；苯丙氨酸（Phenylalanine）
//       保持不变（δ¹⁵N 仅 +3.4‰ 残差，黑色小括号），以此双化合物
//       组合同时估计营养级与基线。
// 两面板均含 δ¹⁵N‰ 纵轴、δ¹³C[‰] 横轴、Trophic level 副轴（1–3）、
// Primary Producer 与 Top Predator 两端标签。全部为 CeTZ 手工坐标绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 730
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(30), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(30), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 竖置大括号（d 向左凸出；从上端 (x,y0) 到下端 (x,y1)）
#let brace-v(x, y0, y1, col, th: 6) = {
  let ym = (y0 + y1) / 2
  draw.svg-path(
    ("M", P(x, y0)),
    ("C", P(x - 14, y0 + 8), P(x - 4, ym - 14), P(x - 16, ym)),
    ("C", P(x - 4, ym + 14), P(x - 14, y1 - 8), P(x, y1)),
    stroke: (paint: col, thickness: S(th)), fill: none)
}
// 横向小括号（向右凸出；从 (x0,y) 到 (x1,y)，用于黑色 +3.4‰ 标记）
#let brace-h(x0, x1, y, col, th: 5) = {
  let xm = (x0 + x1) / 2
  draw.svg-path(
    ("M", P(x0, y - 18)),
    ("C", P(x0 + 8, y - 5), P(xm - 8, y - 2), P(xm + 6, y)),
    ("C", P(xm - 8, y + 2), P(x0 + 8, y + 5), P(x0, y + 18)),
    stroke: (paint: col, thickness: S(th)), fill: none)
}
// 开放式三角箭头（坐标按原图）
#let arrow-head(x, y, dir, col: black) = {
  if dir == "up" {
    draw.line(P(x, y - 26), P(x - 13, y + 6), P(x + 13, y + 6), close: true, fill: white, stroke: (paint: col, thickness: S(4)))
  } else {
    draw.line(P(x + 26, y), P(x - 6, y - 13), P(x - 6, y + 13), close: true, fill: white, stroke: (paint: col, thickness: S(4)))
  }
}

// 单个面板：BSIA（side: 0）或 CSIA（side: 1）
// 手绘虚线（由于 SVG 渲染器对 stroke-dasharray 支持不稳定，直接分段绘制）
#let dashline(x0, y0, x1, y1, th: 4, col: black, on: 22, off: 12) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let t = 0
  while t < L {
    let t2 = calc.min(t + on, L)
    draw.line(P(x0 + ux * t, y0 + uy * t), P(x0 + ux * t2, y0 + uy * t2),
              stroke: (paint: col, thickness: S(th)))
    t += on + off
  }
}


#let panel(xoff, csia: false) = {
  let xa = 70 + xoff                 // 纵轴 x
  let ya = 590                       // 横轴 y
  let x1 = 205 + xoff                // 营养级 1
  let x2 = 405 + xoff                // 营养级 2
  let x3 = 612 + xoff                // 营养级 3
  let ytop = 76
  let ymid = 287
  let ybot = 510
  let redc = rgb("#d05a5a")
  let darkc = rgb("#33475a")
  let bluec = rgb("#4a6a8a")
  let tealc = rgb("#3aa8a0")

  // 坐标轴与箭头
  draw.line(P(xa, ya), P(xa, 26), stroke: (paint: black, thickness: S(6)))
  arrow-head(xa, 24, "up")
  draw.line(P(xa, ya), P(xa + 648, ya), stroke: (paint: black, thickness: S(6)))
  arrow-head(xa + 672, ya, "right")
  T(xa - 46, 312, [δ¹⁵N ‰], size: S(34), ang: -90deg, weight: "bold")
  T(x2 - 5, if csia { 562 } else { 549 }, [δ¹³C [‰]], size: S(30), weight: "bold")

  // 蓝色对角富集线
  draw.line(P(x1, ybot), P(x3, ytop), stroke: (paint: bluec, thickness: S(12), cap: "round"))

  // 红色大括号与水平虚线（两段各 +3.4‰ 或 +7.6‰）
  let lab = if csia { "+7.6 ‰" } else { "+3.4 ‰" }
  let brace_x = x1
  brace-v(brace_x, ytop, ymid, redc)
  brace-v(brace_x, ymid, ybot, redc)
  T(x1 - 62, (ytop + ymid) / 2, lab, size: S(30), fill: redc)
  T(x1 - 62, (ymid + ybot) / 2, lab, size: S(30), fill: redc)
  dashline(x1, ytop, x3, ytop, th: 4.2, col: redc, on: 20, off: 11)
  dashline(x1, ymid, x2, ymid, th: 4.2, col: redc, on: 20, off: 11)

  // 三条纵向虚线（对应营养级 2、3 与起点）
  dashline(x1, ybot, x1, ya, th: 3.6, col: darkc, on: 20, off: 10)
  dashline(x2, ymid, x2, ya, th: 3.6, col: darkc, on: 20, off: 10)
  dashline(x3, ytop, x3, ya, th: 3.6, col: darkc, on: 20, off: 10)

  // 青色水平箭头（δ¹³C 每级 +0.4‰）
  let ycy = if csia { 517 } else { 490 }
  draw.line(P(x1, ycy), P(x3 - 14, ycy), stroke: (paint: tealc, thickness: S(6)))
  draw.line(P(x3 + 8, ycy), P(x3 - 20, ycy - 11), P(x3 - 20, ycy + 11), close: true, fill: white, stroke: (paint: tealc, thickness: S(4)))
  T((x1 + x2) / 2 + 8, ycy + 22, [+0.4 ‰], size: S(30), fill: tealc)
  T((x2 + x3) / 2 + 6, ycy + 22, [+0.4 ‰], size: S(30), fill: tealc)

  // 底部营养级刻度与标签
  T(x1, 648, [1], size: S(34), weight: "bold")
  T(x2, 648, [2], size: S(34), weight: "bold")
  T(x3, 648, [3], size: S(34), weight: "bold")
  T(x1 + 4, 614, [初级生产者], size: S(30))
  T(x3 + 52, 614, [顶级捕食者], size: S(30))
  T(xa + 328, 686, [营养级], size: S(42), weight: "bold")

  if csia {
    // 谷氨酸与苯丙氨酸标注 + 黑色 +3.4‰ 小括号
    T(x3 + 40, 60, [谷氨酸], size: S(32), fill: rgb("#3a6a9a"), anchor: "west")
    T(x3 + 68, 521, [苯丙氨酸], size: S(32), fill: rgb("#3a8a9a"), anchor: "west")
    brace-h(x1 - 22, x1 - 8, ycy - 6, black)
    T(x1 - 132, 490, [+3.4 ‰], size: S(32))
  }
}


#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左面板：BSIA
  T(390, 22, [BSIA], size: S(38), weight: "bold")
  panel(0)
  // 右面板：CSIA for amino acids
  T(1180, 22, [氨基酸 CSIA], size: S(38), weight: "bold")
  panel(790, csia: true)
})
