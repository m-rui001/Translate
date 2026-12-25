// ============================================================
// 图 5.6 GOSH 诊断图：效应量与异质性组合（三种聚类算法对比）
// 原图：ch05_ch05-0279_0_gosh1_col_sep.png（1060×236）
// 左：K-means；中：DBSCAN；右：Gaussian Mixture Model。
// 每组左为 效应量–I² 散点（按簇着色），右为两幅簇影响折线图。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gridc

#let W = 1060
#let H = 236
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.4pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))
#let gauss4(i, s) = rnd(i, s) + rnd(i + 17, s + 3) + rnd(i + 41, s + 7) + rnd(i + 73, s + 11) - 2

// 生成一个 GOSH 点云（x 效应量，y 为 I²）
#let cloud(n, ox, oy, sx, sy, seed) = {
  let out = ()
  for i in range(n) {
    let y = 100 * calc.pow(rnd(i + seed, 1), 0.85)
    let xc = 0.50 + 0.0008 * y + 0.000012 * y * y
    let sp = 0.03 + 0.0008 * y + 0.00001 * y * y
    let x = xc + sp * gauss4(i + seed, 2)
    out.push((ox + x * sx, oy + (100 - y) * sy, x, y))
  }
  out
}

// 画一组的散点 + 两幅影响折线图
#let section(ox, title, kind, l1, l2, l3) = {
  // 标题
  txt(ox + 46, 7, title, size: 3.8pt, anchor: "west")
  // 散点轴
  let sx = 88
  let sy = 1.72
  ln((ox + 4, 20), (ox + 4, 205), stroke: st(ink, 0.35pt))
  ln((ox + 4, 205), (ox + 112, 205), stroke: st(ink, 0.35pt))
  txt(ox + 58, 220, [Effect Size (y-axis)], size: 3.4pt)
  txt(ox - 2, 112, [$I^2$], size: 3.6pt, angle: -90deg)
  for (i, q) in cloud(240, ox + 6, 22, sx, sy, 11 + ox).enumerate() {
    let col = if kind == 0 {
      if q.at(3) < 40 { rgb("#f04a5a") } else if q.at(3) > 62 { rgb("#3ac4d6") } else { rgb("#c94ac9") }
    } else if kind == 1 {
      if q.at(1) < 80 { rgb("#d8e83a") } else { rgb("#111111") }
    } else {
      if q.at(3) > 78 { rgb("#f0c020") } else if q.at(3) > 40 { rgb("#3ab4e0") } else { rgb("#f070b0") }
    }
    dot(q.at(0), q.at(1), 0.85, fill: col)
  }
  // 右侧两幅折线图
  let lx0 = ox + 118
  let lw = 95
  for row in range(2) {
    let y0 = 24 + row * 95
    let y1 = y0 + 78
    ln((lx0, y0), (lx0, y1), stroke: st(ink, 0.3pt))
    ln((lx0, y1), (lx0 + lw, y1), stroke: st(ink, 0.3pt))
    for s in range(8) {
      let xx = lx0 + (s + 0.5) * lw / 8
      txt(xx, y1 + 2.2, str(s + 1), size: 3pt)
      if row == 1 { txt(xx, y1 + 6, str(s + 1), size: 3pt) }
    }
    txt(lx0 + lw / 2, y0 - 3, if row == 0 { [Cluster influence (dfbetas)] } else { [Cluster influence (Cook's Distance)] }, size: 3.2pt)
    if row == 1 { txt(lx0 + lw / 2, y1 + 11, [Study], size: 3.2pt) }
    // 三条数据折线
    let colors = (rgb("#e02020"), rgb("#20a020"), rgb("#2040e0"))
    let arrs = if row == 0 { (l1, l2, l3) } else { (l1, l2, l3) }
    for ci in range(3) {
      let vals = arrs.at(ci)
      let pts = range(8).map(s => (lx0 + (s + 0.5) * lw / 8, y1 - vals.at(s) * (y1 - y0)))
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(colors.at(ci), 0.3pt))
    }
    // 图例
    txt(lx0 + lw + 2, y0 + 8, [Cluster], size: 3pt, anchor: "west")
    for ci in range(3) {
      ln((lx0 + lw + 2, y0 + 14 + ci * 5), (lx0 + lw + 7, y0 + 14 + ci * 5), stroke: st(colors.at(ci), 0.4pt))
      txt(lx0 + lw + 9, y0 + 14 + ci * 5, str(ci + 1), size: 3pt, anchor: "west")
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // K-means
  section(5, [K-means Algorithm], 0,
    (0.1, 0.35, 0.1, 0.25, 0.2, 0.35, 0.15, 0.3),
    (0.2, 0.15, 0.3, 0.2, 0.15, 0.4, 0.25, 0.15),
    (0.4, 0.2, 0.35, 0.3, 0.25, 0.45, 0.2, 0.3))
  // DBSCAN
  section(352, [DBSCAN Algorithm (black dots are outliers)], 1,
    (0.95, 0.1, 0.05, 0.2, 0.1, 0.25, 0.15, 0.35),
    (0.15, 0.3, 0.2, 0.1, 0.25, 0.15, 0.3, 0.2),
    (0.08, 0.12, 0.1, 0.15, 0.1, 0.12, 0.08, 0.12))
  // GMM
  section(702, [Gaussian Mixture Model], 2,
    (0.1, 0.45, 0.3, 0.15, 0.25, 0.95, 0.1, 0.2),
    (0.3, 0.2, 0.4, 0.25, 0.15, 0.3, 0.2, 0.35),
    (0.2, 0.35, 0.15, 0.3, 0.2, 0.3, 0.25, 0.2))
})
