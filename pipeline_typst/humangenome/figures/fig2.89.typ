// 图 2.89 —— 人类 SNP 的衍生等位基因计数谱：非同义(深灰)、同义(中灰)、非编码(浅灰)
// 原图 755×385
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 755
#let H = 385
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let ox = 170
  let oy = 320
  let pw = 560
  let ph = 275
  rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1.2pt))
  for (i, lab) in ("0", "10", "20", "30").enumerate() {
    let x = ox + (if i == 0 { 0 } else { (i * 10) / 38.5 }) * pw
    ln((x, oy), (x, oy + 6), stroke: st(o, 1pt))
    txt(x, oy + 24, lab, size: 9.2pt)
  }
  for (i, lab) in ("0", "0.1", "0.2", "0.3", "0.4").enumerate() {
    let y = oy - i / 0.4 * ph
    ln((ox, y), (ox - 6, y), stroke: st(o, 1pt))
    txt(ox - 20, y, lab, size: 9.2pt, anchor: "east", angle: 90deg)
  }
  txt(30, oy - ph / 2, "Proportion of SNPs", size: 10pt, angle: 90deg)
  txt(ox + pw / 2, oy + 48, "Derived allele count", size: 10pt)
  // 三种类型的柱
  let cols = (rgb("#404040"), rgb("#8a8a8a"), rgb("#d0d0d0"))
  let base(kind) = {
    if kind == 0 { 0.038 * calc.pow(1 / 1, 1.0) }
  }
  for x in range(1, 39) {
    let wbar = pw / 39 * 0.8
    let px = ox + (x - 1) * pw / 39
    let spike = if x >= 37 { 0.03 * (x - 35) } else { 0 }
    for (j, col) in cols.enumerate() {
      let scale = (1.35, 1.0, 0.85).at(j)
      let h0 = 0.47 * calc.pow(1 / x, 0.95) * scale
      // 单例的尖峰（x=1 附近）
      let sp = if x == 1 { 0.62 } else { 0 }
      let hh = calc.clamp(h0 + spike * (0.6 + 0.4 * j) + sp * (1.0 - 0.1 * j), 0, 0.98)
      let bw = (pw / 39 - 1.2) / 3
      let bx = px + j * bw
      rect(bx, oy - hh * ph, bx + bw, oy, fill: col, stroke: st(o, 0.3pt))
    }
  }
  // 图例指示线
  let lx1 = ox + 0.2 * pw
  ln((ox + 0.07 * pw, oy - 0.505 * ph), (ox + 0.38 * pw, oy - 0.505 * ph), stroke: st(o, 1pt))
  txt(ox + 0.40 * pw, oy - 0.505 * ph, "nonsynonymous", size: 9.2pt, anchor: "west")
  ln((ox + 0.07 * pw, oy - 0.375 * ph), (ox + 0.14 * pw, oy - 0.375 * ph), stroke: st(o, 1pt))
  txt(ox + 0.15 * pw, oy - 0.375 * ph, "synonymous", size: 9.2pt, anchor: "west")
  ln((ox + 0.07 * pw, oy - 0.345 * ph), (ox + 0.11 * pw, oy - 0.345 * ph), stroke: st(o, 1pt))
  txt(ox + 0.12 * pw, oy - 0.345 * ph, "noncoding", size: 9.2pt, anchor: "west")
})
