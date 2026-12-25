// 图 6.1：GR 与若干 STT 下六种 EOS 的中子星质量-半径关系
#set page(width: 15cm, height: (15 * 720 / 1088) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1088
#let H = 720
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let eos = ("APR4", "H4", "ALF2", "SLy", "GNH3", "WSPHS3")
  let rmax = (11.8, 14.1, 13.4, 12.0, 14.3, 13.9)
  let mmax = (2.18, 2.05, 1.98, 2.05, 2.0, 2.2)
  for ri in range(0, 2) {
    for ci in range(0, 3) {
      let idx = ri * 3 + ci
      let ox = 60 + ci * 265
      let oy = 40 + ri * 320
      let w = 220
      let h = 285
      let Xp = (v) => ox + (v - 10) / 5 * w
      let Yp = (v) => oy + (2.55 - v) / 1.3 * h
      axis-box(P, ox, oy, ox + w, oy + h, (10, 11, 12, 13, 14), (1.0, 1.5, 2.0, 2.5), fs: 7pt)
      let R0 = rmax.at(idx)
      let M0 = mmax.at(idx)
      // 五条曲线：GR（黑实）与四个标量场质量
      let curves = (
        (ink, "solid", 0.0, 0.0),
        (purple, "dashed", 0.35, 0.06),
        (blue, "dotted", 0.55, 0.12),
        (green, "dash-dotted", 0.75, 0.18),
        (rgb("#e67e22"), "dash-dotted", 0.95, 0.22)
      )
      for (col, dsh, dR, dM) in curves {
        let pts = ()
        for k in range(0, 25) {
          let M = 0.8 + k / 24 * (M0 + dM - 0.8)
          let t = (M - 0.8) / (M0 + dM - 0.8)
          let R = (R0 + dR) * (0.38 + 0.62 * calc.sqrt(1 - t * t * t))
          pts.push((R, M))
        }
        plot-line(Xp, Yp, P, pts, col, smooth: true, w: 1pt, dash: if dsh == "solid" { none } else { dsh })
      }
      draw.content(P(ox + 108, oy + 60), text(size: 11pt, eos.at(idx)))
    }
  }
  // 中央图例（覆盖在中间两个面板之间）
  draw.rect(P(390, 150), P(555, 285), fill: white, stroke: none)
  draw.line(P(468, 165), P(500, 165), stroke: 1pt + ink)
  draw.content(P(505, 165), anchor: "west", text(size: 8pt)[GR])
  let leg = (($m_phi = 0.343 "neV"$, purple, "dashed"), ($m_phi = 0.108 "neV"$, blue, "dotted"), ($m_phi = 0.034 "neV"$, green, "dash-dotted"), ($m_phi = 0 "neV"$, red, "dashed"))
  for (i, e) in leg.enumerate() {
    let (lab, col, dsh) = e
    draw.line(P(400, 190 + i * 20), P(430, 190 + i * 20), stroke: (paint: col, thickness: 1pt, dash: dsh))
    draw.content(P(435, 190 + i * 20), anchor: "west", text(size: 7.5pt, lab))
  }
  draw.content(P(490, 470), text(size: 8pt)[$R ("km")$])
  draw.content(P(60, 380), text(size: 8pt, rotate(-90deg, reflow: true)[$M (M_⊙)$]))
})
