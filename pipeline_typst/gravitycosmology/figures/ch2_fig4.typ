// 图 2.4：赤道面上 log p 与 log e 的径向图（beta_m,c=10^3）
#set page(width: 15cm, height: (15 * 601 / 1174) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1174
#let H = 601
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let m2s = (0, 0.001, 0.01)
  let cols = (0, 1, 2)
  let rowy = (60, 330)
  for (ri, ry) in ((0, rowy.at(0)), (1, rowy.at(1))) {
    for ci in range(0, 3) {
      let ox = 70 + ci * 365
      let w = 295
      let h = 180
      let X(v) = ox + v / 12 * w
      let Y(v) = ry + (0 + ri * 6 - v) / 12 * h
      draw.rect(P(ox, ry), P(ox + w, ry + h), stroke: 0.6pt + ink)
      // 三行纵向标记线：r_cusp（虚线）与 r_cen（点线）
      let rc = 5.0 + ci * 0.6
      let rcen = 6.5 + ci * 0.2
      draw.line(P(X(rc), ry), P(X(rc), ry + h), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
      draw.line(P(X(rcen), ry), P(X(rcen), ry + h), stroke: (paint: ink, thickness: 0.6pt, dash: "dotted"))
      if ri == 0 {
        // 上排：log p^(0)（黑）与 log |p^(1)|（蓝）
        plot-line(X, Y, P, ((4, 0.3), (4.6, 0.0), (5.2, -0.3), (6, -0.7), (7, -1.2), (8, -1.7), (10, -2.5)), ink, smooth: true)
        plot-line(X, Y, P, ((4, -1.0), (4.6, -1.3), (5.0, -1.0), (5.5, -1.4), (6.2, -2.2), (7, -3.0), (8, -3.8), (10, -5.0)), red, smooth: true)
        draw.content(P(ox - 34, ry + 10), anchor: "north-east", text(size: 6pt)[$m_2 = #m2s.at(ci)$])
      } else {
        // 下排：log e^(0)（黑）与 log |e^(1)|（蓝）
        plot-line(X, Y, P, ((4, 0.4), (4.6, 0.1), (5.2, -0.2), (6, -0.6), (7, -1.1), (8, -1.6), (10, -2.4)), ink, smooth: true)
        plot-line(X, Y, P, ((4, -0.9), (4.6, -1.2), (5.0, -0.9), (5.5, -1.3), (6.2, -2.1), (7, -2.9), (8, -3.7), (10, -4.9)), blue, smooth: true)
        draw.content(P(ox - 34, ry + 10), anchor: "north-east", text(size: 6pt)[$m_2 = #m2s.at(ci)$])
      }
      draw.content(P(ox + w / 2, ry + h + 16), text(size: 6.5pt)[$r sin theta$])
      if ci == 0 {
        draw.content(P(ox + 14, ry + h / 2), text(size: 6.5pt, rotate(-90deg, reflow: true)[$(log frac(p, p_((0), "cusp")) )$]))
      }
      for v in (4, 6, 8, 10) { draw.content(P(X(v), ry + h + 5), text(size: 5.5pt, str(v))) }
      for v in (0, -2, -4, -6) {
        let yy = ry + (0 + ri * 6 - v) / 12 * h
        if yy >= ry and yy <= ry + h { draw.content(P(ox - 5, yy), anchor: "east", text(size: 5.5pt, str(v))) }
      }
    }
  }
  draw.content(P(580, 25), text(size: 8pt)[$beta_(m,c) = #beta$　$W_s = -0.039$　$s_1 = 0.05$])
})
