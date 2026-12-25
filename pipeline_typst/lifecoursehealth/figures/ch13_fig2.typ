// ============================================================
//  图 13.2（原 ch13_fig2.png） 不同年龄和种族群体每 10 万人口腔癌
//  病例发生率（NIDCR 2009）。9 个年龄组 × 6 个种族/族裔系列。
//  原图 1254×576；柱高按原图逐组量取，纵轴无数字标签、仅有水平网格线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1254
#let H = 576
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // 6 个种族的颜色（与原图图例一致）
  let cols = (
    rgb("#5292ca"), rgb("#b2b2b2"), rgb("#f9bd04"),
    rgb("#3f69af"), rgb("#69a749"), rgb("#9e4b10"),
  )
  let names = ("全部种族", "黑人", "AI/AN", "API", "西班牙裔", "非西班牙裔白人")
  let ages = ("全部年龄", "0–19", "20–29", "30–39", "40–49", "50–59", "60–69", "70–79", "80+")

  // 各组数值（每 10 万人口病例数，由原图柱高量取）
  let data = (
    (21.0, 21.2, 14.8, 15.7, 12.2, 22.5),
    (0.4, 0.4, 0.1, 0.4, 0.4, 0.4),
    (1.5, 1.7, 1.1, 2.6, 1.1, 1.7),
    (4.8, 4.6, 4.1, 7.4, 2.6, 4.8),
    (17.5, 20.3, 13.3, 16.2, 8.7, 18.8),
    (43.4, 51.5, 34.9, 29.9, 22.7, 46.9),
    (67.7, 71.4, 57.9, 46.7, 40.2, 73.6),
    (80.3, 73.8, 45.2, 50.2, 50.7, 87.1),
    (79.9, 55.0, 33.2, 62.2, 55.5, 84.5),
  )

  let base = 466
  let top = 8
  let y(v) = base - v * (base - top) / 100

  // ---------- 水平网格线（每 10/10 万一条） ----------
  for v in (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100) {
    ln((20, y(v)), (1240, y(v)), stroke: st(if v == 0 { luma(150) } else { luma(228) }, if v == 0 { 1.0pt } else { 0.8pt }))
  }

  // ---------- 柱形 ----------
  let bw = 13.5
  for (gi, vals) in data.enumerate() {
    let g0 = 25 + gi * 137.5
    for (si, v) in vals.enumerate() {
      let xa = g0 + si * 18
      rect(xa, y(v), xa + bw, base, fill: cols.at(si), stroke: none)
    }
    txt(g0 + 51.5, 494, ages.at(gi), size: 9.6pt)
  }

  // ---------- 图例 ----------
  let lx = (155, 300, 390, 480, 600, 745)
  for (i, lab) in names.enumerate() {
    rect(lx.at(i), 548, lx.at(i) + 16, 564, fill: cols.at(i), stroke: none)
    txt(lx.at(i) + 22, 556, lab, size: 8.8pt, anchor: "west")
  }
}, length: 1cm))
