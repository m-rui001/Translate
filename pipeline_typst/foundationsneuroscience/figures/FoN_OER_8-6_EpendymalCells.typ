// ============================================================
//  图：衬覆于脑室表面的室管膜细胞（FoN_OER_8-6_EpendymalCells，1281x401）
//  室管膜细胞在脑组织与脑脊液之间形成连续的一层；
//  顶端朝向脑脊液，伸出的纤毛帮助脑脊液在脑室系统中循环。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 401 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 室管膜细胞配色（原图采样）
#let CELL = rgb("#92899b")
#let NUC6 = rgb("#5a5560")
#let INK6 = rgb("#1e1a1c")
// 一根纤毛（细长波状贝塞尔线）
#let cilium(u, pts, w: 1.5pt) = {
  let P(x, y) = (x * u, -y * u)
  draw.bezier(P(pts.at(0).at(0), pts.at(0).at(1)), P(pts.at(3).at(0), pts.at(3).at(1)),
              P(pts.at(1).at(0), pts.at(1).at(1)), P(pts.at(2).at(0), pts.at(2).at(1)), stroke: w + INK6)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 401), fill: white, stroke: none)

  // ---------- 脑脊液腔与脑组织标注 ----------
  T(P(660, 40), [脑脊液 (脑脊液)], size: 11pt)

  // ---------- 室管膜细胞单层（8 个细胞，边界取自原图）----------
  // 各细胞左右边界 x（窄间隙共享壁）
  let bounds = (450, 497, 552, 596, 647, 708, 752, 806, 861)
  // 各细胞核中心（原图测量值）
  let nucs = ((473, 234), (522, 231), (574, 237), (623, 240), (677, 231), (729, 229), (783, 225), (831, 237))
  for i in range(8) {
    let x0 = bounds.at(i) + 1
    let x1 = bounds.at(i + 1) - 1
    // 细胞体：竖向胶囊（顶端圆隆、底端圆钝）
    draw.rect(P(x0, 150), P(x1, 300), radius: 0.15, fill: CELL, stroke: 1.8pt + INK6)
    // 细胞核：深色小椭圆 + 浅色核仁亮点
    let nc = nucs.at(i)
    draw.circle(P(nc.at(0), nc.at(1)), radius: (10 * u, 9 * u), fill: NUC6, stroke: 1.2pt + INK6)
    draw.circle(P(nc.at(0) + 2, nc.at(1) - 2), radius: 0.020, fill: rgb("#b7afc0"), stroke: none)
  }

  // ---------- 顶端纤毛（成束向脑脊液伸出，S 形波状，带分叉）----------
  // 每个细胞顶端 4 根主纤毛（自左至右），部分末端再分叉并带小膨大
  let specs = (
    ((-13, 150), (-25, 128), (-3, 108), (-15, 86)),
    ((-4, 150), (-17, 126), (9, 104), (-5, 78)),
    ((4, 150), (19, 128), (-9, 106), (7, 82)),
    ((13, 150), (27, 126), (5, 104), (19, 84)),
  )
  for i in range(8) {
    let cx = (bounds.at(i) + bounds.at(i + 1)) / 2
    for k in range(4) {
      let sp = specs.at(k)
      let q0 = (cx + sp.at(0).at(0), sp.at(0).at(1))
      let q1 = (cx + sp.at(1).at(0), sp.at(1).at(1))
      let q2 = (cx + sp.at(2).at(0), sp.at(2).at(1))
      let q3 = (cx + sp.at(3).at(0), sp.at(3).at(1))
      draw.bezier(P(q0.at(0), q0.at(1)), P(q3.at(0), q3.at(1)), P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), stroke: 1.5pt + INK6)
      // 末梢分叉：向外上方伸出一支细丝（偶数位带小膨大）
      let sgn = if k < 2 { -1 } else { 1 }
      let f1 = (q3.at(0) + sgn * 9, q3.at(1) - 15)
      let f2 = (q3.at(0) + sgn * 20, q3.at(1) - 30)
      draw.bezier(P(q3.at(0), q3.at(1)), P(f2.at(0), f2.at(1)), P(f1.at(0), f1.at(1) + 4), P(f1.at(0) + sgn * 6, f1.at(1) - 4), stroke: 1.3pt + INK6)
      if calc.even(i + k) {
        draw.circle(P(f2.at(0), f2.at(1)), radius: 0.024, fill: white, stroke: 1.4pt + INK6)
      }
    }
    // 相邻细胞间的横向细突起（交错成网）
    if i < 7 {
      let hx0 = cx + 16
      let hy0 = 104 + calc.rem(i * 7, 14)
      draw.bezier(P(hx0, hy0), P(hx0 + 42, hy0 - 4), P(hx0 + 14, hy0 - 10), P(hx0 + 30, hy0 - 12), stroke: 1.2pt + INK6)
    }
  }
  // 左、右边缘外伸的短纤毛
  draw.bezier(P(454, 150), P(420, 100), P(440, 128), P(430, 112), stroke: 1.4pt + INK6)
  draw.bezier(P(856, 150), P(888, 104), P(870, 130), P(880, 116), stroke: 1.4pt + INK6)
  draw.circle(P(420, 100), radius: 0.026, fill: white, stroke: 1.4pt + INK6)
  draw.circle(P(888, 104), radius: 0.026, fill: white, stroke: 1.4pt + INK6)

  // ---------- 脑组织标注 ----------
  T(P(635, 355), [大脑组织], size: 11pt)
})
