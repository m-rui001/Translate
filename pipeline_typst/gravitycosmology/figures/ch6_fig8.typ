// 图 6.8：SLy EOS 在 GR 与若干 STT 下 l=0 F 模实频率随质量的变化
#set page(width: 14cm, height: (14 * 689 / 892) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 892
#let H = 689
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ox = 80
  let oy = 40
  let w = 760
  let h = 540
  let Xp = (v) => ox + (v - 1.0) / 1.35 * w
  let Yp = (v) => oy + (3.7 - v) / 3.7 * h
  axis-box(P, ox, oy, ox + w, oy + h, (1.1, 1.4, 1.7, 2.0, 2.3), (0, 1, 2, 3), fs: 8pt)
  draw.content(P(ox + w / 2, oy + h + 34), text(size: 9pt)[$M (M_⊙)$])
  draw.content(P(ox - 46, oy + h / 2), text(size: 9pt, rotate(-90deg, reflow: true)[$omega_R ("kHz")$]))
  // 五条曲线：GR 黑实线，标量场质量紫、蓝、绿、橙，m_phi=0 红虚线
  let curves = (
    (ink, none, ((1.05, 3.12), (1.25, 3.1), (1.45, 3.0), (1.65, 2.82), (1.8, 2.55), (1.92, 2.05), (2.0, 1.25), (2.04, 0.0))),
    (purple, "dashed", ((1.05, 3.45), (1.3, 3.38), (1.6, 3.15), (1.85, 2.75), (2.02, 2.1), (2.12, 1.2), (2.16, 0.0))),
    (blue, "dotted", ((1.05, 3.42), (1.4, 3.22), (1.75, 2.85), (1.98, 2.35), (2.12, 1.6), (2.21, 0.0))),
    (green, "dash-dotted", ((1.05, 1.25), (1.7, 1.25), (2.1, 1.24), (2.19, 1.2), (2.22, 0.52), (2.24, 0.0))),
    (rgb("#e67e22"), "dash-dotted", ((1.05, 0.34), (1.8, 0.33), (2.22, 0.32), (2.26, 0.3), (2.27, 0.0))),
    (red, "dashed", ((1.05, 3.6), (1.5, 3.35), (1.95, 2.85), (2.18, 2.3), (2.24, 1.7), (2.255, 0.0)))
  )
  for (col, dsh, pts) in curves {
    plot-line(Xp, Yp, P, pts, col, smooth: false, w: 1.2pt, dash: if dsh == none { none } else { dsh })
  }
  // 图例
  let leg = (("GR", ink, "solid"), ($m_phi = 0.108 "neV"$, blue, "dotted"), ($m_phi = 0.034 "neV"$, green, "dash-dotted"), ($m_phi = 0.011 "neV"$, rgb("#e67e22"), "dash-dotted"), ($m_phi = 0$, red, "dashed"))
  for (i, e) in leg.enumerate() {
    let (lab, col, dsh) = e
    draw.line(P(280, 70 + i * 22), P(320, 70 + i * 22), stroke: (paint: col, thickness: 1.1pt, dash: if dsh == "solid" { none } else { dsh }))
    draw.content(P(330, 70 + i * 22), anchor: "west", text(size: 8pt, lab))
  }
})
