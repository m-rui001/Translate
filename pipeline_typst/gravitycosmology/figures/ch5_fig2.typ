// 图 5.2：mu1=mu2=0.001、C_j=4.0 时 Hill 曲线随 epsilon 的演化
#set page(width: 15cm, height: (15 * 600 / 1215) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1215
#let H = 600
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for ri in range(0, 2) {
    for ci in range(0, 5) {
      let eps = (ri * 5 + ci) * 0.1
      let ox = 60 + ci * 235
      let oy = 30 + ri * 285
      let w = 190
      let h = 210
      let cx = ox + w / 2
      let cy = oy + h / 2
      draw.rect(P(ox, oy), P(ox + w, oy + h), stroke: 0.5pt + ink)
      // 能量不允许的点状区域（外圈灰色）与允许的白色区域
      draw.circle(P(cx, cy), radius: 72 * u, fill: rgb("#d9d9d9"), stroke: 0.6pt + ink)
      // 粒子质量：左侧大黑点 M1，右侧小黑点 M2
      draw.circle(P(cx - 24, cy), radius: 3.2 * u, fill: ink)
      draw.circle(P(cx + 18, cy), radius: 1.8 * u, fill: ink)
      // 随 eps 增大的白色允许区（两瓣）
      let frac = 0.18 + eps * 0.55
      let r1 = 72 * (1 - frac * 0.65)
      draw.circle(P(cx - 18, cy), radius: r1 * u, fill: white, stroke: 0.5pt + ink)
      draw.circle(P(cx + 14, cy), radius: r1 * 0.72 * u, fill: white, stroke: 0.5pt + ink)
      if eps > 0.5 {
        draw.circle(P(cx, cy + r1 * 0.55), radius: r1 * 0.4 * u, fill: white, stroke: 0.5pt + ink)
        draw.circle(P(cx, cy - r1 * 0.55), radius: r1 * 0.4 * u, fill: white, stroke: 0.5pt + ink)
      }
      draw.content(P(cx, oy - 12), text(size: 6.5pt)[$epsilon = #(calc.round(eps, digits: 1))$])
      draw.content(P(cx, oy + h + 14), text(size: 6pt)[$X$])
      draw.content(P(ox - 20, cy), text(size: 6pt, rotate(-90deg, reflow: true)[$Y$]))
    }
  }
})
