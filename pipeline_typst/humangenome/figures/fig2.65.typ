// 图 2.65 —— 群体分裂后的等位基因频率漂移：3000 代前分裂出的红/蓝两条轨迹
// 原图 764×348
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 764
#let H = 348
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(382, 22, "Allele frequency drift following a population split.", size: 11pt, weight: "bold")
  let ox = 75
  let oy = 300
  let pw = 650
  let ph = 240
  rect(ox, 60, ox + pw, oy, stroke: st(ink, 1pt))
  let ty(v) = oy - v * ph
  let tx(g) = ox + g / 6000 * pw
  for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
    let y = ty(i * 0.2)
    ln((ox - 6, y), (ox, y), stroke: st(ink, 0.8pt))
    txt(ox - 10, y, lab, size: 9pt, anchor: "east", angle: 90deg)
  }
  for (i, lab) in ("0", "1000", "2000", "3000", "4000", "5000", "6000").enumerate() {
    let x = tx(i * 1000)
    ln((x, oy), (x, oy + 6), stroke: st(ink, 0.8pt))
    txt(x, oy + 18, lab, size: 9pt)
  }
  txt(ox + 240, 85, "Ancestral population", size: 10pt)
  txt(ox + 420, 85, "Independent drift in Pop1, Pop2", size: 10pt)
  ln((tx(3000), 60), (tx(3000), oy), stroke: st(ink, 0.8pt))
  // 伪随机漂移(正弦叠加,确定且相似于原图走势)
  let n(t, seed) = 0.6 * calc.sin(t * 0.7 + seed) + 0.6 * calc.sin(t * 1.9 + seed * 2) + 0.35 * calc.sin(t * 4.1 + seed * 3)
  let pts1 = ()
  let pts2 = ()
  let pts3 = ()
  for i in range(0, 301) {
    let gen = i * 20
    if gen <= 3000 {
      let v = 0.5 + 0.045 * n(gen / 180, 1) + 0.02 * n(gen / 40, 4)
      pts1.push((tx(gen), ty(calc.clamp(v, 0.05, 0.95))))
    }
    if gen >= 3000 {
      let base = 0.5 + 0.045 * n(3000 / 180, 1) + 0.02 * n(3000 / 40, 4)
      let drift1 = 0.06 * n((gen - 3000) / 200, 2)
      let drift2 = 0.07 * n((gen - 3000) / 220, 7)
      pts2.push((tx(gen), ty(calc.clamp(0.28 + drift1 + (gen - 3000) / 3000 * 0.02, 0.05, 0.95))))
      pts3.push((tx(gen), ty(calc.clamp(0.34 + drift2 - (gen - 3000) / 3000 * 0.04, 0.05, 0.95))))
    }
  }
  curve(pts1, stroke: st(ink, 1.2pt))
  curve(pts2, stroke: st(rgb("#1f4fd8"), 1.2pt), fill: none)
  curve(pts3, stroke: st(rgb("#e03a2a"), 1.2pt), fill: none)
})
