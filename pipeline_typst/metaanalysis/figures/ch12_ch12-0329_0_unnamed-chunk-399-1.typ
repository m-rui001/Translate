// ============================================================
// 图 12.16（a）MCMC 后验密度图：d.ind.wlc 的 4 条链迹线
// 原图：ch12_ch12-0329_0_unnamed-chunk-399-1.png（1920×768）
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

// 映射：x 100→225，每 200 迭代 250px；y 0.9→340，每 0.2 为 107px
#let px(it) = 225 + (it - 100) * 1.25
#let py(v) = 340 - (v - 0.9) * 535
#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453)) * 2 - 1

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(740, 68, [Trace of d.ind.wlc (mcmc1)], size: 16pt, weight: "bold")

  // ---- 绘图框 ----
  draw.rect(P(128, 128), P(1503, 467), fill: none, stroke: st(ink, 1.1pt))

  // ---- 4 条链 ----
  let styles = (
    (rgb("#111111"), 0.7pt, none),
    (rgb("#555555"), 0.7pt, none),
    (rgb("#333333"), 0.8pt, (4pt, 3pt)),
    (rgb("#111111"), 0.7pt, (1.2pt, 2.2pt)),
  )
  for ci in range(4) {
    let (col, w, dsh) = styles.at(ci)
    let pts = ()
    let prev = 0.05 * rnd(ci, 1)
    for i in range(0, 96) {
      let it = 100 + i * 10
      let noise = 0.09 * (rnd(i * 7 + ci * 31 + 1, ci + 2))
      prev = 0.55 * prev + noise
      let v = 0.995 + prev
      v = calc.max(0.745, calc.min(1.21, v))
      pts.push((px(it), py(v)))
    }
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(col, w, dash: dsh))
  }
  // ---- 均值参考线 ----
  ln((171, py(1.02)), (1460, py(1.02)), stroke: st(rgb("#888888"), 0.9pt))
  ln((171, py(0.995)), (1460, py(0.995)), stroke: st(rgb("#333333"), 1.1pt))
  ln((171, py(0.975)), (1460, py(0.975)), stroke: st(rgb("#888888"), 0.9pt, dash: (4pt, 3pt)))

  // ---- 刻度 ----
  for (it, lab) in ((200, "200"), (400, "400"), (600, "600"), (800, "800"), (1000, "1000")) {
    ln((px(it), 467), (px(it), 478), stroke: st(ink, 1.0pt))
    txt(px(it), 516, lab, size: 12pt)
  }
  for (v, lab) in ((0.7, "0.7"), (0.9, "0.9"), (1.1, "1.1")) {
    ln((117, py(v)), (128, py(v)), stroke: st(ink, 1.0pt))
    txt(98, py(v), lab, size: 12pt, angle: -90deg)
  }
  txt(740, 590, [Iterations], size: 14pt)
})
