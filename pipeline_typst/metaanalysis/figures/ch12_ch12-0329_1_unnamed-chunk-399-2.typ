// ============================================================
// 图 12.16（b）MCMC 后验密度图：d.ind.wlc 的 4 条长链迹线（10 万次迭代）
// 原图：ch12_ch12-0329_1_unnamed-chunk-399-2.png（1920×768）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 627
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453)) * 2 - 1

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(740, 68, [Trace of d.ind.wlc (mcmc2)], size: 16pt, weight: "bold")
  draw.rect(P(128, 128), P(1503, 467), fill: none, stroke: st(ink, 1.1pt))

  // 4 条链：x = 2000..105000，y 在 1.0 附近随机波动（0.62–1.38）
  for ci in range(4) {
    let pts = ()
    for i in range(0, 720) {
      let it = 2000 + i * 143
      let x = 170 + (it - 2000) / (105000 - 2000) * 1285
      // 近似正态：两个均匀随机数之和
      let n1 = rnd(i * 3 + ci * 1000 + 1, ci + 1)
      let n2 = rnd(i * 3 + ci * 1000 + 2, ci + 5)
      let v = 1.0 + 0.12 * (n1 + n2)
      let y = 290 - v * 110
      pts.push((x, y))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(rgb("#555555"), 0.35pt))
  }

  for (it, lab) in ((20000, "20000"), (40000, "40000"), (60000, "60000"), (80000, "80000"), (100000, "100000")) {
    let x = 170 + (it - 2000) / (105000 - 2000) * 1285
    ln((x, 467), (x, 478), stroke: st(ink, 1.0pt))
    txt(x, 516, lab, size: 12pt)
  }
  for (v, lab) in ((0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0"), (1.2, "1.2"), (1.4, "1.4")) {
    let y = 290 - v * 110
    ln((117, y), (128, y), stroke: st(ink, 1.0pt))
    txt(98, y, lab, size: 12pt, angle: -90deg)
  }
  txt(740, 590, [Iterations], size: 14pt)
})
