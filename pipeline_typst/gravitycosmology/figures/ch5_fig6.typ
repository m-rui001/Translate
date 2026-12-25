// 图 5.6：Copenhagen 系统（mu1=mu2=0.05）部分平衡点位置（epsilon=0,0.3,0.7,1）
#set page(width: 14cm, height: (14 * 1113 / 1079) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1079
#let H = 1113
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let eps-list = (0.0, 0.3, 0.7, 1.0)
  for ri in range(0, 2) {
    for ci in range(0, 2) {
      let eps = eps-list.at(ri * 2 + ci)
      let ox = 90 + ci * 530
      let oy = 50 + ri * 520
      let w = 420
      let h = 420
      let cx = ox + w / 2
      let cy = oy + h / 2
      let Xp = (v) => cx + v / 1.5 * (w / 2)
      let Yp = (v) => cy - v / 1.5 * (h / 2)
      axis-box(P, ox, oy, ox + w, oy + h, (-1.5, -1, -0.5, 0, 0.5, 1, 1.5), (-1.5, -1, -0.5, 0, 0.5, 1, 1.5), xlab: $x$, ylab: $y$, fs: 7pt)
      draw.content(P(cx, oy - 14), text(size: 10pt)[$epsilon = #eps$])
      // x 轴上的主天体（右侧小圆与原点），水平实线 y=0
      draw.line(P(Xp(-1.5), Yp(0)), P(Xp(1.5), Yp(0)), stroke: 0.8pt + ink)
      draw.circle(P(Xp(-1.0), Yp(0)), radius: 2.6 * u, fill: ink)
      draw.circle(P(Xp(0.0), Yp(0)), radius: 2.6 * u, fill: ink)
      draw.circle(P(Xp(1.0), Yp(0)), radius: 2.6 * u, fill: ink)
      draw.circle(P(Xp(1.0), Yp(0)), radius: 10 * u, stroke: 0.6pt + ink)
      draw.line(P(Xp(0), Yp(-1.5)), P(Xp(0), Yp(1.5)), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
      // 闭合曲线：实线零速度曲线与虚线势能等值线
      if eps == 0.0 {
        // 圆形主允许边界
        draw.circle(P(cx, cy), radius: 1.0 * (w / 3) * u, stroke: 1pt + ink)
        draw.catmull(P(Xp(0.85), Yp(0.2)), P(Xp(1.1), Yp(0.3)), P(Xp(1.18), Yp(0)), P(Xp(1.1), Yp(-0.3)), P(Xp(0.85), Yp(-0.2)), stroke: 1pt + ink)
        for p in ((0.55, 0.88), (-0.55, 0.88), (0.55, -0.88), (-0.55, -0.88), (-1.0, 0.0), (0.0, 0.0)) {
          draw.rect(P(Xp(p.at(0)) - 3, Yp(p.at(1)) + 3), P(Xp(p.at(0)) + 3, Yp(p.at(1)) - 3), fill: rgb("#666666"), stroke: none)
        }
      } else if eps == 0.3 {
        draw.catmull(P(Xp(0.0), Yp(0.9)), P(Xp(-0.45), Yp(0.99)), P(Xp(-0.9), Yp(0.8)), P(Xp(-1.0), Yp(0.3)), P(Xp(-0.8), Yp(-0.4)), P(Xp(-0.5), Yp(-0.9)), P(Xp(0.0), Yp(-1.0)), P(Xp(0.2), Yp(-0.6)), P(Xp(0.15), Yp(0.3)), P(Xp(0.3), Yp(0.65)), P(Xp(0.55), Yp(0.82)), P(Xp(0.45), Yp(0.5)), P(Xp(0.1), Yp(0.2)), P(Xp(0.0), Yp(0.9)), stroke: 1pt + ink, close: true)
        draw.catmull(P(Xp(-0.35), Yp(0.7)), P(Xp(-0.65), Yp(0.55)), P(Xp(-0.7), Yp(0.2)), P(Xp(-0.55), Yp(-0.3)), P(Xp(-0.3), Yp(-0.6)), P(Xp(0.05), Yp(-0.55)), P(Xp(0.05), Yp(0.4)), P(Xp(-0.35), Yp(0.7)), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"), close: true)
        draw.circle(P(Xp(-0.35), Yp(0)), radius: 0.16 * (w / 3) * u, stroke: 0.9pt + ink)
        draw.catmull(P(Xp(0.25), Yp(1.5)), P(Xp(0.65), Yp(0.8)), P(Xp(0.4), Yp(0.4)), P(Xp(0.35), Yp(0.0)), P(Xp(0.5), Yp(-0.4)), P(Xp(0.75), Yp(-0.75)), P(Xp(0.2), Yp(-1.5)), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
        draw.rect(P(Xp(-0.4) - 3, Yp(0.6) + 3), P(Xp(-0.4) + 3, Yp(0.6) - 3), fill: rgb("#666666"), stroke: none)
        draw.rect(P(Xp(-0.38) - 3, Yp(0.0) + 3), P(Xp(-0.38) + 3, Yp(0.0) - 3), fill: rgb("#666666"), stroke: none)
      } else {
        let s = if eps == 0.7 { 0.95 } else { 0.9 }
        // 四瓣/两瓣实线闭合区
        let lobes = if eps == 0.7 { ((0.38, 0.78), (-0.38, 0.78), (0.38, -0.78), (-0.38, -0.78)) } else { ((0.42, 0.42), (-0.42, 0.42), (0.42, -0.42), (-0.42, -0.42)) }
        for p in lobes {
          let (lx, ly) = p
          draw.catmull(P(Xp(0.0), Yp(0.0)), P(Xp(lx * 0.5), Yp(ly * 0.35)), P(Xp(lx * 1.0), Yp(ly * 0.9)), P(Xp(lx * 1.4), Yp(ly * 1.05)), P(Xp(lx * 1.25), Yp(ly * 1.2)), P(Xp(lx * 0.7), Yp(ly * 1.15)), P(Xp(lx * 0.2), Yp(ly * 0.85)), P(Xp(0.0), Yp(0.0)), stroke: 1pt + ink, close: true)
        }
        // 虚线势能等值线（四叶草状）
        draw.catmull(P(Xp(0.0), Yp(1.5)), P(Xp(0.55), Yp(0.9)), P(Xp(0.35), Yp(0.35)), P(Xp(0.0), Yp(0.0)), P(Xp(-0.35), Yp(0.35)), P(Xp(-0.55), Yp(0.9)), P(Xp(0.0), Yp(1.5)), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"), close: true)
        draw.catmull(P(Xp(0.0), Yp(-1.5)), P(Xp(0.55), Yp(-0.9)), P(Xp(0.35), Yp(-0.35)), P(Xp(0.0), Yp(0.0)), P(Xp(-0.35), Yp(-0.35)), P(Xp(-0.55), Yp(-0.9)), P(Xp(0.0), Yp(-1.5)), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"), close: true)
        for p in lobes {
          if eps == 1.0 {
            let (lx, ly) = p
            draw.rect(P(Xp(lx * 1.5) - 3, Yp(ly * 1.0) + 3), P(Xp(lx * 1.5) + 3, Yp(ly * 1.0) - 3), fill: rgb("#666666"), stroke: none)
            draw.circle(P(Xp(lx * 1.5), Yp(ly * 1.0)), radius: 5 * u, stroke: 0.8pt + ink)
          }
        }
      }
    }
  }
})
