// 图 12.10：真空衰变与蒸发分支比作为种子质量函数（左：变 lambda_*；右：变 b）
#set page(width: 15cm, height: (15 * 516 / 1165) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1165
#let H = 516
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for ci in range(0, 2) {
    let ox = 70 + ci * 560
    let oy = 40
    let w = 450
    let h = 400
    let Xp = (v) => ox + (v - 1) / (if ci == 0 { 8 } else { 7 }) * w
    let Yp = (v) => oy + (16 - v) / 16 * h
    axis-box(P, ox, oy, ox + w, oy + h, (1, 2, 3, 4, 5, 6, 7, 8), (0, 4, 8, 12, 16), xfmt: v => $10^#v$, yfmt: v => $10^#v$, fs: 7pt)
    draw.content(P(ox + w / 2, oy + h + 34), text(size: 8pt)[seed mass $M_+ slash M_p$])
    draw.content(P(ox - 44, oy + h / 2), text(size: 8pt, rotate(-90deg, reflow: true)[$Gamma_D slash Gamma_H$]))
    if ci == 0 {
      // 五种 lambda_* 曲线
      let curves = (
        (rgb("#3a4a9a"), "dashed", 6.0, 13.0, ((1, 0.7), (2, 3.2), (3, 6.0), (4, 8.6), (5, 11.0), (6, 14.1), (6.5, 15.2), (6.8, 16.0), (7.0, 15.9), (7.4, 14.4), (7.8, 10.2), (8.2, 4.0), (8.6, 0))),
        (red, "solid", 0, 0, ((1, 0.6), (2, 2.5), (3, 5.0), (4, 7.6), (5, 10.2), (6, 13.0), (6.5, 13.7), (6.9, 13.8), (7.23, 13.6), (7.6, 12.0), (8.0, 6.0), (8.4, 0))),
        (rgb("#2e6da4"), "dashed", 0, 0, ((1, 0.5), (2, 2.4), (3, 4.8), (4, 7.3), (5, 9.6), (5.8, 11.5), (6.3, 12.45), (6.56, 12.7), (6.8, 12.2), (7.1, 10.0), (7.4, 4.0), (7.6, 0))),
        (pink, "dotted", 0, 0, ((1, 1.8), (2, 4.0), (3, 6.4), (4, 8.6), (5, 10.0), (5.6, 10.4), (6, 10.3), (6.6, 8.5), (7, 3.5), (7.2, 0))),
        (purple, "dash-dotted", 0, 0, ((1, 1.0), (2, 3.0), (3, 5.4), (4, 8.0), (5, 9.4), (5.6, 9.0), (6, 7.6), (6.4, 4.0), (6.7, 0)))
      )
      for (col, dsh, a, b2, pts) in curves {
        plot-line(Xp, Yp, P, pts, col, smooth: true, w: 1.1pt, dash: if dsh == "solid" { none } else { dsh })
      }
      // 图例
      draw.rect(P(ox + 30, oy + 20), P(ox + 190, oy + 185), fill: white, stroke: 0.8pt + ink)
      let leg = (($lambda_* = -0.02$, rgb("#3a4a9a"), "dashed"), ($lambda_* = -0.013$, red, "solid"), ($lambda_* = -0.01$, rgb("#2e6da4"), "dashed"), ($lambda_* = -0.007$, pink, "dotted"), ($lambda_* = -0.005$, purple, "dash-dotted"))
      for (i, e) in leg.enumerate() {
        draw.line(P(ox + 40, oy + 42 + i * 28), P(ox + 80, oy + 42 + i * 28), stroke: (paint: e.at(1), thickness: 1pt, dash: if e.at(2) == "solid" { none } else { e.at(2) }))
        draw.content(P(ox + 86, oy + 42 + i * 28), anchor: "west", text(size: 7.5pt, e.at(0)))
      }
    } else {
      let curves = (
        (rgb("#2e4a9a"), "dashed", ((1, 1.4), (2, 4.2), (3, 6.9), (4, 9.4), (5, 11.6), (6, 13.1), (6.45, 13.6), (6.9, 14.1), (7.2, 14.25), (7.5, 13.6), (7.8, 10.0), (8.1, 4.0), (8.35, 0))),
        (red, "solid", ((1, 1.4), (2, 4.0), (3, 6.6), (4, 9.2), (5, 11.3), (6, 12.8), (6.4, 13.25), (6.8, 13.65), (7.2, 13.8), (7.5, 13.2), (7.8, 9.0), (8.1, 3.0), (8.3, 0))),
        (purple, "dash-dotted", ((1, 1.4), (2, 4.1), (3, 6.7), (4, 9.2), (5, 11.1), (6, 12.6), (6.3, 13.0), (6.7, 13.0), (7.0, 12.4), (7.2, 8.0), (7.35, 2.0), (7.45, 0)))
      )
      for (col, dsh, pts) in curves {
        plot-line(Xp, Yp, P, pts, col, smooth: true, w: 1.2pt, dash: if dsh == "solid" { none } else { dsh })
      }
      draw.rect(P(ox + 40, oy + 20), P(ox + 200, oy + 125), fill: white, stroke: 0.8pt + ink)
      let leg = (($b = 1 times 10^(-5)$, rgb("#2e4a9a"), "dashed"), ($b = 1.5 times 10^(-5)$, red, "solid"), ($b = 2 times 10^(-5)$, purple, "dash-dotted"))
      for (i, e) in leg.enumerate() {
        draw.line(P(ox + 50, oy + 42 + i * 28), P(ox + 90, oy + 42 + i * 28), stroke: (paint: e.at(1), thickness: 1pt, dash: if e.at(2) == "solid" { none } else { e.at(2) }))
        draw.content(P(ox + 96, oy + 42 + i * 28), anchor: "west", text(size: 7.5pt, e.at(0)))
      }
    }
  }
})
