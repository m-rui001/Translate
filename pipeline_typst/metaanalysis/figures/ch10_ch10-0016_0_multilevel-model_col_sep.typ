// ============================================================
// 图 10.1 传统随机效应模型的多级结构（Level 2 研究 / Level 1 被试）
// 原图：ch10_ch10-0016_0_multilevel-model_col_sep.png（2502×816）
// 顶部总体分布 → 6 项研究的绿色分布（ζ）→ 每项研究内 3 名被试（ε）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 511
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let ggreen = rgb("#2e7d32")
#let gfill = rgb("#8fcf8f")
#let bblue = rgb("#2f56c8")
#let bfill = rgb("#4060d8")

// 小分布：中心 cx、基线 by、峰值 top、标准差 sd、颜色
#let dist(cx, by, top, sd, col, bars: 9) = {
  let pts = range(0, 80).map(i => {
    let x = cx - 3.0 * sd + i * 6.0 * sd / 79
    (x, by - (by - top) * calc.exp(-((x - cx) * (x - cx)) / (2 * sd * sd)))
  })
  // 内部直方柱（空心描边）
  for j in range(bars) {
    let xa = cx - 2.2 * sd + j * 4.4 * sd / bars
    let xc = xa + 2.2 * sd / bars
    let h = (by - top) * 0.72 * calc.exp(-((xc - cx) * (xc - cx)) / (2 * sd * sd))
    if h > 4 {
      draw.rect(P(xc - 4, by - h), P(xc + 4, by), fill: white, stroke: st(col, 0.8pt))
    }
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(col, 1.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部总体分布（绿色） ----
  dist(820, 137, 15, 78, ggreen, bars: 13)

  // ---- 树状连接线（绿） ----
  let links = (
    (700, 165, 268), (742, 195, 488), (784, 220, 708),
    (856, 230, 925), (870, 215, 1145), (902, 165, 1365),
  )
  for (x0, ym, xc) in links {
    draw.line(P(x0, 137), P(x0, ym), P(xc, ym), P(xc, 256), stroke: st(ggreen, 1.0pt))
  }

  // ---- Level 2 研究节点（绿色圆） ----
  for xc in (268, 488, 708, 925, 1145, 1365) {
    dot(xc, 280, 25, fill: gfill, stroke: st(ggreen, 1.6pt))
    txt(xc, 280, [$hat(theta)$], size: 13pt, fill: white, weight: "bold")
  }

  // ---- Level 1 被试分布（蓝色）与 3 名被试三角形 ----
  for xc in (268, 488, 708, 925, 1145, 1365) {
    ln((xc, 305), (xc, 355), stroke: st(bblue, 0.8pt))
    dist(xc, 400, 352, 36, bblue, bars: 7)
    for off in (-44, 0, 44) {
      ln((xc + off, 400), (xc + off, 428), stroke: st(bblue, 0.8pt))
      draw.line(P(xc + off, 428), P(xc + off - 18, 460), P(xc + off + 18, 460), close: true,
        fill: bfill, stroke: st(bblue, 0.8pt))
    }
  }

  // ---- 右侧大括号与 ζ / ε ----
  // 上层花括号（y 127..328）
  draw.catmull(P(1462, 127), P(1482, 130), P(1486, 150), P(1488, 190), P(1488, 225),
    P(1498, 228), P(1488, 232), P(1488, 265), P(1486, 305), P(1482, 324), P(1462, 328),
    stroke: st(ink, 1.8pt))
  txt(1538, 225, [$zeta$], size: 18pt, weight: "bold")
  // 下层花括号（y 340..465）
  draw.catmull(P(1462, 340), P(1482, 343), P(1484, 358), P(1486, 388), P(1486, 402),
    P(1496, 405), P(1486, 408), P(1486, 425), P(1484, 450), P(1482, 462), P(1462, 465),
    stroke: st(ink, 1.8pt))
  txt(1538, 442, [$epsilon$], size: 18pt, weight: "bold")

  // ---- 左侧层级标签 ----
  txt(18, 186, [Level 2\ studies], size: 13pt, fill: ggreen, weight: "bold", anchor: "west")
  txt(18, 372, [Level 1\ participants], size: 13pt, fill: bblue, weight: "bold", anchor: "west")
})
