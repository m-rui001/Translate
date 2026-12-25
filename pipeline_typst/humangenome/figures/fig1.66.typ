// 图 1.66 —— 不同癌症类型每兆碱基的体细胞突变率（对数纵轴，红线为中位数）
// 原图 2194×888
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2194
#let H = 888
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ox = 150
  let oy = 780
  let plotw = 2000
  let ploth = 660
  let cats = ("Pilocytic astrocytoma", "ALL", "Medulloblastoma", "AML", "Kidney chromophobe", "Thyroid", "CLL", "Neuroblastoma", "Glioblastoma", "Pancreas", "Breast", "Glioma low grade", "Lymphoma B cell", "Myeloma", "Prostate", "Ovary", "Kidney papillary", "Kidney clear cell", "Liver", "Uterus", "Stomach", "Head and neck", "Cervix", "Colorectum", "Esophagus", "Lung small cell", "Bladder", "Lung adenocarcinoma", "Lung squamous", "Melanoma")
  let n = cats.len()
  let cw = plotw / n
  // 背景条纹
  for i in range(n) {
    let c = if calc.rem(i, 2) == 0 { rgb("#f2f2f2") } else { rgb("#ffffff") }
    rect(ox + i * cw, oy - ploth, ox + (i + 1) * cw, oy, fill: c, stroke: none)
  }
  // 坐标轴
  ln((ox, oy), (ox + plotw, oy), stroke: st(ink, 1pt))
  ln((ox, oy), (ox, oy - ploth), stroke: st(ink, 1pt))
  ln((ox + plotw, oy), (ox + plotw, oy - ploth), stroke: st(ink, 1pt))
  ln((ox, oy - ploth), (ox + plotw, oy - ploth), stroke: st(ink, 1pt))
  let yval(y) = oy - ploth + (3 - y) / 6 * ploth
  for (y, lab) in ((0, "1,000"), (1, "100"), (2, "10"), (3, "1.0"), (4, "0.1"), (5, "0.01"), (6, "0.001")) {
    let yy = yval(y)
    ln((ox - 6, yy), (ox, yy), stroke: st(ink, 0.8pt))
    txt(ox - 12, yy, lab, size: 7pt, anchor: "east")
    ln((ox, yy), (ox + plotw, yy), stroke: st(rgb("#bbbbbb"), 0.5pt, dash: "dotted"))
  }
  // 纵轴标题（旋转）
  txt(70, 470, "Somatic mutation prevalence", size: 8pt, angle: 90deg)
  txt(105, 500, "(number mutations per megabase)", size: 8pt, angle: 90deg)
  // 类别标签（旋转）
  for (i, c) in cats.enumerate() {
    let xx = ox + (i + 0.5) * cw
    txt(xx + 10, oy - ploth - 16, c, size: 7pt, anchor: "west", angle: -52deg)
  }
  // 各癌种分布（log 值范围）
  let lows = (-2.7, -1.7, -1.85, -1.6, -0.9, -0.85, -0.6, -0.65, -0.7, -0.45, -0.05, 0.0, -0.2, 0.05, 0.0, 0.1, 0.05, 0.25, 0.05, -0.05, 0.25, 0.3, 0.15, 0.45, 0.5, 0.45, 0.6, 0.75, 0.6, 0.95)
  let highs = (-0.5, 0.6, 0.65, 0.95, 1.65, 1.75, 2.0, 1.85, 2.15, 2.0, 2.6, 2.45, 2.3, 2.65, 2.7, 2.65, 2.8, 2.9, 2.6, 2.55, 2.9, 2.95, 2.75, 3.05, 3.0, 3.7, 3.1, 3.35, 3.3, 3.35)
  let meds = (-2.0, -0.75, -0.8, -0.6, 0.15, 0.1, 0.45, 0.35, 0.25, 0.85, 0.75, 0.8, 0.9, 1.05, 1.15, 1.1, 1.3, 1.4, 1.2, 1.35, 1.55, 1.6, 1.35, 1.72, 1.75, 1.75, 1.82, 1.95, 1.85, 2.05)
  for i in range(n) {
    let cx = ox + (i + 0.5) * cw
    let lo = lows.at(i)
    let hi = highs.at(i)
    // 抖动点云
    for j in range(46) {
      let t = j / 45.0
      let val = lo + (hi - lo) * t
      let spread = (cw * 0.30) * (0.3 + 0.7 * calc.sin(j * 2.7))
      let xx = cx + spread * calc.sin(j * 5.3 + i)
      let yy = oy - ploth + (3 - val) / 6 * ploth
      circle(xx, yy, 0.9, fill: rgb("#222222"))
    }
    // 红色中位数短线
    let ym = oy - ploth + (3 - meds.at(i)) / 6 * ploth
    ln((cx - cw * 0.32, ym), (cx + cw * 0.32, ym), stroke: st(rgb("#d9382b"), 2.4pt))
  }
})
