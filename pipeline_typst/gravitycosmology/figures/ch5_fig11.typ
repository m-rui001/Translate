// 图 5.11：Copenhagen 系统在 epsilon=0.1,0.5,1 下的 Poincaré 映射（左 Schwarzschild，右 Kerr）
#set page(width: 13cm, height: (13 * 1377 / 1016) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1016
#let H = 1377
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let eps-list = (0.1, 0.5, 1.0)
  for ri in range(0, 3) {
    for ci in range(0, 2) {
      let eps = eps-list.at(ri)
      let ox = 90 + ci * 510
      let oy = 40 + ri * 450
      let w = 360
      let h = 320
      let Xp = (v) => ox + (v - 2) / 4.8 * w
      let Yp = (v) => oy + (0.25 - v) / 0.5 * h
      axis-box(P, ox, oy, ox + w, oy + h, (2, 4, 6), (-0.2, -0.1, 0, 0.1, 0.2), xlab: $x$, ylab: $dot(x)$, fs: 7pt)
      draw.content(P(ox + w / 2, oy - 12), text(size: 10pt)[$epsilon = #eps$])
      if ci == 0 {
        // Schwarzschild 型：大量嵌套的 KAM 环
        for k in range(1, 24) {
          let sc = 1 - k * 0.032
          let pts = ()
          for j in range(0, 37) {
            let th = j / 36 * 2 * calc.pi
            let xx = 4.0 + (1.35 * calc.cos(th) + 0.25) * sc * (1 + 0.16 * (1 - calc.cos(th)) / 2)
            let yy = 0.22 * sc * calc.sin(th) * (1 + 0.16 * calc.cos(th)) * 0.75
            pts.push(P(Xp(xx), Yp(yy)))
          }
          draw.line(..pts, stroke: 0.55pt + ink, close: true)
        }
        for k in range(0, 10) {
          let th = k / 10 * 2 * calc.pi
          draw.circle(P(Xp(3.35 + 0.9 * calc.cos(th)), Yp(0.11 * calc.sin(th))), radius: 8 * u, stroke: 0.6pt + ink)
        }
      } else {
        // Kerr 型：混沌点海 + 岛链 + 中心核
        let n = 420
        for k in range(0, n) {
          let t1 = k * 2.399963
          let rr = 0.5 + 0.5 * calc.sin(k * 1.7)
          let xx = 3.9 + 2.5 * calc.cos(t1) * rr * 1.1
          let yy = 0.24 * calc.sin(t1 * 2.1) * (0.55 + 0.45 * rr)
          if calc.abs(yy) < 0.23 and xx > 2.3 and xx < 6.2 {
            draw.circle(P(Xp(xx), Yp(yy)), radius: 0.85 * u, fill: ink)
          }
        }
        for k in range(1, 6) {
          let sc = 0.95 - k * 0.15
          let pts = ()
          for j in range(0, 37) {
            let th = j / 36 * 2 * calc.pi
            pts.push(P(Xp(4.0 + 0.8 * sc * calc.cos(th) * (1 + 0.1 * calc.cos(2 * th))), Yp(0.10 * sc * calc.sin(th))))
          }
          draw.line(..pts, stroke: 0.8pt + ink, close: true)
        }
        draw.circle(P(Xp(4.0), Yp(0)), radius: 4 * u, stroke: 0.7pt + ink)
        for k in range(0, 5) {
          let th = k / 5 * 2 * calc.pi + 0.3
          draw.circle(P(Xp(4.0 + 0.6 * calc.cos(th)), Yp(0.12 * calc.sin(th))), radius: 7 * u, stroke: 0.7pt + ink)
        }
      }
    }
  }
})
