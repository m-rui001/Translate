// 图 8.10  工作点图（tune diagram）：共振线网格、三个工作区 (A)(B)(C) 与 AG/分离作用聚焦区
// 原图 886×906 px，黑白像素图；坐标 νx, νy ∈ [0, 2]
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 13.3cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt)
#let W = 886
#let H = 906
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#1b2f8a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 绘图区：左 58，右 876，上 8，下 846
  let x0 = 58
  let x1 = 876
  let y0 = 8
  let y1 = 846
  let xm(v) = x0 + v / 2 * (x1 - x0)
  let ym(v) = y1 - v / 2 * (y1 - y0)
  // 细刻度（每 0.05）
  for i in range(0, 41) {
    let v = i / 20
    draw.line(P(xm(v), y1), P(xm(v), y1 + 8), stroke: (paint: blk, thickness: 1.0pt))
    draw.line(P(x0 - 8, ym(v)), P(x0, ym(v)), stroke: (paint: blk, thickness: 1.0pt))
  }
  // 主刻度与轴标签
  for v in (0.0, 0.5, 1.0, 1.5, 2.0) {
    draw.line(P(xm(v), y1), P(xm(v), y1 + 14), stroke: (paint: blk, thickness: 1.4pt))
    draw.content(P(xm(v), y1 + 34), anchor: "center", text(size: 9.1pt)[#(if v == 0.0 { "0.0" } else if v == 1.0 { "1." } else if v == 2.0 { "2" } else { str(v) })])
    draw.line(P(x0 - 14, ym(v)), P(x0, ym(v)), stroke: (paint: blk, thickness: 1.4pt))
    draw.content(P(x0 - 22, ym(v)), anchor: "east", text(size: 9.1pt)[#(if v == 0.0 { "0" } else if v == 1.0 { "1" } else if v == 2.0 { "2." } else { str(v) })])
  }
  // 共振线：m νx + n νy = k
  let pairs = ((1, 0), (0, 1), (1, 1), (1, -1), (2, 1), (2, -1), (1, 2), (1, -2), (3, 1), (1, 3), (3, -1))
  for (m, n) in pairs {
    for k in range(-6, 8) {
      // 取两点求与方框的交点（参数化裁剪）
      let pts = ()
      if n != 0 {
        for xv in (0.0, 2.0) {
          let yv = (k - m * xv) / n
          if yv >= 0 and yv <= 2 { pts.push((xv, yv)) }
        }
      }
      if m != 0 {
        for yv in (0.0, 2.0) {
          let xv = (k - n * yv) / m
          if xv >= 0 and xv <= 2 { pts.push((xv, yv)) }
        }
      }
      if pts.len() >= 2 {
        // 去重并取最远两点
        let p1 = pts.at(0)
        let p2 = pts.at(1)
        if calc.abs(p1.at(0) - p2.at(0)) + calc.abs(p1.at(1) - p2.at(1)) > 0.01 {
          draw.line(P(xm(p1.at(0)), ym(p1.at(1))), P(xm(p2.at(0)), ym(p2.at(1))), stroke: (paint: blk, thickness: 1.1pt))
        }
      }
    }
  }
  // 方框边界
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 2.0pt), fill: none)
  // 振荡曲线 (A)：靠近 (1,0)
  let curveA = range(0, 120).map(i => {
    let xv = 0.055 + i / 119 * 0.93
    let yv = calc.sqrt(calc.max(0, 1 - xv * xv))
    P(xm(xv), ym(yv))
  })
  draw.line(..curveA, stroke: (paint: blk, thickness: 1.3pt))
  // 曲线末端的细密竖线（由点阵构成的临界线）
  for i in range(0, 25) {
    let xv = 0.92 + i / 24 * 0.075
    let yv = calc.sqrt(calc.max(0, 1 - xv * xv))
    draw.line(P(xm(xv), ym(yv)), P(xm(xv), ym(yv) + 10 * u), stroke: (paint: blk, thickness: 0.8pt))
  }
  // 蓝色点列 (B)：从 (0.53,1.0) 到 (0.79,0.81)
  for i in range(0, 22) {
    let t = i / 21
    let xv = 0.525 + t * 0.27
    let yv = 1.005 - t * 0.20 - 0.02 * calc.sin(t * 3.14)
    draw.circle(P(xm(xv), ym(yv)), radius: 2.2 * u, fill: blue, stroke: none)
  }
  // 文字标注
  draw.content(P(x0 + 20, 90), anchor: "west", text(size: 14pt)[$nu_y$])
  draw.content(P(730, 812), anchor: "center", text(size: 14pt)[$nu_x$])
  draw.content(P(600, 118), anchor: "center", text(size: 9.1pt)[(C) AG or separated])
  draw.content(P(600, 176), anchor: "center", text(size: 9.1pt)[function 聚焦])
  draw.content(P(410, 416), anchor: "center", text(size: 9.1pt, fill: blue)[(B) 扇形 磁场])
  draw.content(P(490, 484), anchor: "center", text(size: 9.1pt, fill: blue)[+ 漂移段])
  draw.content(P(520, 640), anchor: "center", text(size: 9.1pt)[(A) 回旋])
  draw.content(P(520, 700), anchor: "center", text(size: 9.1pt)[symmetry])
})
