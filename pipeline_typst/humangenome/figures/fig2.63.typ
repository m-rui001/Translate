// 图 2.63 —— 100 个 SNP 在 26 个人群中的次要等位基因频率热图（行按全球 MAF 排序）
// 原图 515×704
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 515
#let H = 704
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(290, 25, "Example: 100 variants", size: 11pt)
  txt(290, 42, "(rows sorted by global minor allele frequency)", size: 8pt)
  let ox = 82
  let oy = 58
  let cw = 17.0
  let ch = 5.9
  let nr = 100
  let nc = 26
  // 色阶
  let ramp = (rgb("#ffffff"), rgb("#e8f2fa"), rgb("#cfe4f4"), rgb("#a8d0ea"), rgb("#6fb0dc"), rgb("#3b86c8"), rgb("#1f5fa8"), rgb("#163d7a"), rgb("#0a1f4a"), rgb("#0a0a0a"))
  // 每个群体列的色调偏移
  let colshift = (0, 1, 0, 1, 2, 0, 2, 1, 0, 1, 2, 0, 1, 0, 2, 1, 0, 1, 2, 0, 1, 0, 2, 1, 0, 1)
  for r in range(nr) {
    // 行内基础频率：顶部高、底部低
    let base = calc.pow(1 - r / nr, 2.2) * 9
    for c in range(nc) {
      let h = calc.rem(r * 37 + c * 91 + colshift.at(c) * 509, 997) / 997
      let v = base * (0.4 + 1.2 * h) + calc.rem(r * 13 + c * 29, 7) / 7 * (if r < 30 { 2.5 } else { 0.8 })
      let idx = calc.clamp(int(v), 0, 9)
      rect(ox + c * cw, oy + r * ch, ox + (c + 1) * cw, oy + (r + 1) * ch, fill: ramp.at(idx), stroke: st(rgb("#d0d0d0"), 0.2pt))
    }
  }
  pl(((ox, oy), (ox + nc * cw, oy), (ox + nc * cw, oy + nr * ch), (ox, oy + nr * ch)), stroke: st(ink, 0.8pt), close: true)
  // 区域分隔线
  for x in (4, 9, 16, 20) {
    ln((ox + x * cw, oy), (ox + x * cw, oy + nr * ch), stroke: st(ink, 0.7pt))
  }
  // 群体标签
  let pops = ("YRI", "LWK", "GWD", "MSL", "ESN", "TSI", "FIN", "GBR", "IBS", "CEU", "GIH", "PJL", "BEB", "STU", "ITU", "CHB", "JPT", "CHS", "CDX", "KHV", "CEU", "ASW", "ACB", "MXL", "PUR", "CLM", "PEL")
  for c in range(nc) {
    let x = ox + c * cw + cw / 2
    txt(x, oy + nr * ch + 5, pops.at(c), size: 5pt, angle: 90deg)
  }
  for (c, lab) in ((2, "AFR"), (16, "EUR"), (9, "SAS"), (16, "EAS"), (22, "AMR")).enumerate() {
    // 区域大标签单独处理
  }
  txt(ox + 2 * cw, oy + nr * ch + 136, "AFR", size: 9pt)
  txt(ox + 6.5 * cw, oy + nr * ch + 136, "EUR", size: 9pt)
  txt(ox + 12.5 * cw, oy + nr * ch + 136, "SAS", size: 9pt)
  txt(ox + 18 * cw, oy + nr * ch + 136, "EAS", size: 9pt)
  txt(ox + 23.5 * cw, oy + nr * ch + 136, "AMR", size: 9pt)
  // 左侧纵轴标题
  txt(20, 300, "Single nucleotide variants (1 per row)", size: 11pt, angle: 90deg)
  // 色条
  let bx = 476
  let by = 145
  let bh = 44
  for (i, col) in (rgb("#0a0a0a"), rgb("#0a1f4a"), rgb("#163d7a"), rgb("#1f5fa8"), rgb("#3b86c8"), rgb("#6fb0dc"), rgb("#a8d0ea"), rgb("#cfe4f4"), rgb("#e8f2fa"), rgb("#ffffff")).enumerate() {
    rect(bx, by + i * bh, bx + 14, by + (i + 1) * bh, fill: col, stroke: st(ink, 0.4pt))
  }
  rect(bx, by, bx + 14, by + 10 * bh, stroke: st(ink, 0.6pt))
  for (i, lab) in ("1.0", "0.75", "0.5", "0.25", "0.05", "0.01", "0.001", "0").enumerate() {
    let yy = by + (i + 1) * 10 * bh / 9
    txt(bx + 18, yy, lab, size: 5.5pt, anchor: "west")
  }
})
