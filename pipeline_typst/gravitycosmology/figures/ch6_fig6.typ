// 图 6.6：六种 EOS 在 GR 与无质量 STT 下 l=2 phi 模阻尼时间随质量的变化
#set page(width: 15cm, height: (15 * 692 / 1030) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1030
#let H = 692
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let eos = ("APR4", "H4", "ALF2", "SLy", "GNH3", "WSPHS3")
  let mlim = (2.18, 2.05, 1.98, 2.05, 2.0, 2.2)
  let cols = (ink, purple, blue, green, rgb("#e67e22"))
  let dash = (none, "dashed", "dotted", "dash-dotted", "dash-dotted")
  for ri in range(0, 2) {
    for ci in range(0, 3) {
      let idx = ri * 3 + ci
      let ox = 60 + ci * 265
      let oy = 40 + ri * 320
      let w = 220
      let h = 285
      let Xp = (v) => ox + (v - 1.1) / 1.5 * w
      let Yp = (v) => oy + (2.55 - v) / 1.05 * h
      axis-box(P, ox, oy, ox + w, oy + h, (1.5, 2.0, 2.5), (1.5, 2.0, 2.5), fs: 7pt)
      for kk in range(0, 5) {
        let dM = -kk * 0.08
        let pts = ()
        for k in range(0, 20) {
          let M = 1.25 + k / 19 * (mlim.at(idx) + dM - 1.25)
          let t = (M - 1.25) / (mlim.at(idx) + dM - 1.25)
          let y = if "damp" == "freq" {
            1.75 + 0.45 * t + 0.35 * t * t * t + kk * 0.03
          } else if "damp" == "damp" {
            0.1 + 0.35 * t + 0.6 * t * t * t * t + kk * 0.05
          } else {
            1.9 + 0.15 * t + 0.25 * t * t * t + kk * 0.02
          }
          pts.push((M, y))
        }
        plot-line(Xp, Yp, P, pts, cols.at(kk), smooth: true, w: 1pt, dash: dash.at(kk))
      }
      draw.content(P(ox + 100, oy + 40), text(size: 10pt, eos.at(idx)))
    }
  }
  // 图例放在右下角面板
  draw.rect(P(760, 390), P(1040, 590), fill: white, stroke: none)
  draw.line(P(850, 410), P(885, 410), stroke: 1pt + ink)
  draw.content(P(890, 410), anchor: "west", text(size: 8pt)[GR])
  let leg = (($m_phi = 0.343 "neV"$, purple, "dashed"), ($m_phi = 0.108 "neV"$, blue, "dotted"), ($m_phi = 0.034 "neV"$, green, "dash-dotted"), ($m_phi = 0.011 "neV"$, rgb("#e67e22"), "dash-dotted"))
  for (i, e) in leg.enumerate() {
    let (lab, col, dsh) = e
    draw.line(P(770, 440 + i * 24), P(805, 440 + i * 24), stroke: (paint: col, thickness: 1pt, dash: dsh))
    draw.content(P(810, 440 + i * 24), anchor: "west", text(size: 7.5pt, lab))
  }
  // 轴标题
  draw.content(P(540, 685), text(size: 8pt)[$M (M_⊙)$])
  draw.content(P(25, 350), text(size: 8pt, rotate(-90deg, reflow: true)[$omega_R ("kHz")$]))
})
