// =====================================================================
// 图 4.16 —— 完全点阵结构（整块板由点阵单胞构成）
// 原图：figures/fig4.16.jpg（510×519）
// 结构：轴测视角的方形板，整体由灰色点阵杆件构成（正面和侧面均可见
//       密集的菱形/星形单胞）；右侧与左下各有一个带孔的连接耳。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 519
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let lc1 = rgb("#8a8a8a")
#let lc2 = rgb("#5a5a5a")
#let lc3 = rgb("#b8b8b8")
#let lc4 = rgb("#d0d0d0")

// 单个点阵单胞（小菱形网格）
#let cell(cx, cy, s, col: lc2) = {
  // 外菱形
  pl(((cx, cy - s), (cx + s, cy), (cx, cy + s), (cx - s, cy)), close: true, fill: rgb("#a0a0a0"), stroke: st(col, 0.5pt))
  // 内部十字杆（浅色）
  ln((cx - s * 0.7, cy), (cx + s * 0.7, cy), stroke: st(lc4, 0.7pt))
  ln((cx, cy - s * 0.7), (cx, cy + s * 0.7), stroke: st(lc4, 0.7pt))
  // 中心小孔
  circle(cx, cy, s * 0.22, fill: rgb("#4a4a4a"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 右下连接耳（带孔）=================
  // 齿轮状圆耳（右侧）
  ell(424, 106, 58, 62, fill: lc1, stroke: 0.7pt + lc2)
  for k in range(0, 12) {
    let a = k * 30deg
    circle(424 + 58 * calc.cos(a), 106 + 62 * calc.sin(a), 6, fill: lc1, stroke: 0.5pt + lc2)
  }
  ell(424, 106, 30, 32, fill: white, stroke: 0.7pt + lc2)
  ell(424, 106, 22, 24, fill: rgb("#e8e8e8"), stroke: 0.5pt + lc2)

  // ================= 左下连接耳 =================
  ell(102, 396, 56, 60, fill: lc1, stroke: 0.7pt + lc2)
  for k in range(0, 12) {
    let a = k * 30deg
    circle(102 + 56 * calc.cos(a), 396 + 60 * calc.sin(a), 6, fill: lc1, stroke: 0.5pt + lc2)
  }
  ell(102, 396, 30, 32, fill: white, stroke: 0.7pt + lc2)
  ell(102, 396, 22, 24, fill: rgb("#e8e8e8"), stroke: 0.5pt + lc2)

  // ================= 主体板（轴测）：顶面 =================
  let top = ((40, 218), (272, 24), (472, 178), (240, 370))
  // 先填灰底
  pl(top, close: true, fill: rgb("#9a9a9a"), stroke: 0.8pt + lc2)
  // 顶面点阵（按网格参数化四边形）
  let n = 9
  for i in range(n) {
    for j in range(n) {
      let uu = (i + 0.5) / n
      let vv = (j + 0.5) / n
      // 双线性插值
      let x = (1 - uu) * (1 - vv) * 40 + uu * (1 - vv) * 272 + uu * vv * 472 + (1 - uu) * vv * 240
      let y = (1 - uu) * (1 - vv) * 218 + uu * (1 - vv) * 24 + uu * vv * 178 + (1 - uu) * vv * 370
      cell(x, y, 11.5)
    }
  }
  // 侧边（左前厚度）点阵
  let side = ((40, 218), (240, 370), (240, 432), (40, 280))
  pl(side, close: true, fill: rgb("#7a7a7a"), stroke: 0.8pt + lc2)
  for i in range(7) {
    for j in range(3) {
      let uu = (i + 0.5) / 7
      let vv = (j + 0.5) / 3
      let x = (1 - uu) * (1 - vv) * 40 + uu * (1 - vv) * 240 + uu * vv * 240 + (1 - uu) * vv * 40
      let y = (1 - uu) * (1 - vv) * 218 + uu * (1 - vv) * 370 + uu * vv * 432 + (1 - uu) * vv * 280
      cell(x, y, 10, col: lc2)
    }
  }
  // 右侧厚度面
  let side2 = ((240, 370), (472, 178), (472, 236), (240, 432))
  pl(side2, close: true, fill: rgb("#8a8a8a"), stroke: 0.8pt + lc2)
  for i in range(8) {
    for j in range(2) {
      let uu = (i + 0.5) / 8
      let vv = (j + 0.5) / 2
      let x = (1 - uu) * (1 - vv) * 240 + uu * (1 - vv) * 472 + uu * vv * 472 + (1 - uu) * vv * 240
      let y = (1 - uu) * (1 - vv) * 370 + uu * (1 - vv) * 178 + uu * vv * 236 + (1 - uu) * vv * 432
      cell(x, y, 10, col: lc2)
    }
  }
})
