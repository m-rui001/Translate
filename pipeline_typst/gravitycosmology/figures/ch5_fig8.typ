// 图 5.8：Copenhagen 系统（mu1=mu2=0.5）轨道 Poincaré 映射（epsilon=0,0.4,0.8,1）
#set page(width: 14cm, height: (14 * 954 / 1053) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1053
#let H = 954
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let eps-list = (0.0, 0.4, 0.8, 1.0)
  for ri in range(0, 2) {
    for ci in range(0, 2) {
      let eps = eps-list.at(ri * 2 + ci)
      let ox = 90 + ci * 530
      let oy = 40 + ri * 470
      let w = 420
      let h = 360
      let Xp = (v) => ox + (v - 2) / 4 * w
      let Yp = (v) => oy + (0.25 - v) / 0.5 * h
      axis-box(P, ox, oy, ox + w, oy + h, (2, 4, 6), (-0.2, -0.1, 0, 0.1, 0.2), xlab: $x$, ylab: $dot(x)$, fs: 7pt)
      draw.content(P(ox + w / 2, oy - 12), text(size: 10pt)[$epsilon = #eps$])
      // 嵌套的 KAM 不变曲线（左列）或退化后的岛链（右列）
      if true {
        if eps == 0.0 {
          for k in range(1, 12) {
            let sc = 1 - k * 0.07
            let pts = ()
            for j in range(0, 37) {
              let th = j / 36 * 2 * calc.pi
              let rr = 1 + 0.16 * calc.cos(th) + 0.05 * calc.cos(2 * th)
              let xx = 4 + 1.35 * sc * calc.cos(th) * (1 + 0.16 * (1 - calc.cos(th)) / 2)
              let yy = 0.22 * sc * calc.sin(th) * rr
              pts.push(P(Xp(xx), Yp(yy)))
            }
            draw.line(..pts, stroke: 0.8pt + ink, close: true)
          }
          draw.circle(P(Xp(3.55), Yp(0)), radius: 6 * u, stroke: 0.8pt + ink)
        } else {
          // 混沌海点集 + 中心岛
          let n = if eps == 0.4 { 350 } else { 220 }
          for k in range(0, n) {
            let t1 = k * 1.6180339887
            let rad = 2.7 + 1.9 * (0.5 + 0.5 * calc.sin(k * 2.399963))
            let xx = 3.6 + rad * calc.cos(t1) * 0.5
            let yy = 0.25 * calc.sin(t1 * 1.7) * (1.5 - 0.3 * rad)
            if calc.abs(yy) < 0.22 and xx > 2.2 and xx < 5.8 {
              draw.circle(P(Xp(xx), Yp(yy * 0.8)), radius: 0.9 * u, fill: ink)
            }
          }
          for k in range(1, 6) {
            let sc = 0.9 - k * 0.12
            let pts = ()
            for j in range(0, 37) {
              let th = j / 36 * 2 * calc.pi
              let xx = 3.9 + 0.75 * sc * calc.cos(th)
              let yy = 0.11 * sc * calc.sin(th)
              pts.push(P(Xp(xx), Yp(yy)))
            }
            draw.line(..pts, stroke: 0.9pt + ink, close: true)
          }
          draw.circle(P(Xp(4.0), Yp(0)), radius: 5 * u, stroke: 0.8pt + ink)
          for k in range(0, 5) {
            let th = k / 5 * 2 * calc.pi
            draw.circle(P(Xp(4.0 + 0.55 * calc.cos(th)), Yp(0.12 * calc.sin(th))), radius: 8 * u, stroke: 0.8pt + ink)
          }
        }
      } else {
        if eps == 0.0 {
          for k in range(1, 14) {
            let sc = 1 - k * 0.065
            let pts = ()
            for j in range(0, 37) {
              let th = j / 36 * 2 * calc.pi
              let xx = 4 + 1.35 * sc * calc.cos(th) * (1 + 0.16 * (1 - calc.cos(th)) / 2)
              let yy = 0.22 * sc * calc.sin(th) * (1 + 0.16 * calc.cos(th)) * 0.55
              pts.push(P(Xp(xx), Yp(yy)))
            }
            draw.line(..pts, stroke: 0.8pt + ink, close: true)
          }
          draw.circle(P(Xp(3.55), Yp(0)), radius: 6 * u, stroke: 0.8pt + ink)
        } else {
          let n = 260
          for k in range(0, n) {
            let t1 = k * 2.399963
            let xx = 4.0 + 2.2 * calc.cos(t1) * (0.3 + 0.7 * (k / n))
            let yy = 0.25 * calc.sin(t1 * 1.3) * (0.4 + 0.6 * (k / n))
            if calc.abs(yy) < 0.22 and xx > 2.4 and xx < 5.8 {
              draw.circle(P(Xp(xx), Yp(yy * 0.7)), radius: 0.9 * u, fill: ink)
            }
          }
          for k in range(1, 5) {
            let sc = 0.85 - k * 0.14
            let pts = ()
            for j in range(0, 37) {
              let th = j / 36 * 2 * calc.pi
              pts.push(P(Xp(4.0 + 0.85 * sc * calc.cos(th) * (1 + 0.12 * calc.cos(state: th))), Yp(0.11 * sc * calc.sin(th))))
            }
            draw.line(..pts, stroke: 0.9pt + ink, close: true)
          }
          draw.circle(P(Xp(4.0), Yp(0)), radius: 4 * u, stroke: 0.8pt + ink)
        }
      }
    }
  }
})
