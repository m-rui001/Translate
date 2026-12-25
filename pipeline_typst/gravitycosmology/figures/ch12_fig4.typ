// 图 12.4：左 Lorentz 与 Euclidean de Sitter 空间；右瞬子用平面替代球面帽
#set page(width: 15cm, height: (15 * 561 / 1215) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1215
#let H = 561
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：Lorentz 号差 de Sitter 双曲面（蓝网格）与赤道圆（红）
  let cx = 170
  let cy = 250
  // 网格（双曲线族与椭圆族）
  for k in range(0, 9) {
    let yy = 70 + k * 42
    let ww = 45 + k * 13
    let pts = ()
    for j in range(0, 25) {
      let th = j / 24 * calc.pi
      pts.push((cx + (ww * calc.cos(th)) * (0.5 + 0.5 * calc.sin(th)), yy - 28 * calc.sin(th) * calc.cos(th)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.6pt + rgb("#3b78b8"))
    let pts2 = ()
    for j in range(0, 25) {
      let th = j / 24 * calc.pi
      pts2.push((cx - (ww * calc.cos(th)) * (0.5 + 0.5 * calc.sin(th)), yy - 28 * calc.sin(th) * calc.cos(th)))
    }
    draw.line(..pts2.map(p => P(p.at(0), p.at(1))), stroke: 0.6pt + rgb("#3b78b8"))
  }
  for k in range(0, 15) {
    let th = k / 14 * calc.pi * 2
    let pts = ()
    for j in range(0, 25) {
      let yy = 60 + j / 24 * 330
      let ww = 40 + (yy - 60) * 0.32
      pts.push((cx + ww * calc.cos(th), yy - 25 * calc.sin(th)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.5pt + rgb("#3b78b8"))
  }
  // 红色赤道圆与亮线
  draw.catmull(P(30, 255), P(100, 270), P(170, 275), P(240, 270), P(315, 255), stroke: 2.4pt + red)
  draw.line(P(170, 60), P(170, 430), stroke: 0.8pt + rgb("#e67e22"), mark: (end: (symbol: ">", fill: rgb("#e67e22"))))
  draw.content(P(180, 45), anchor: "west", text(size: 11pt)[$t$])
  draw.content(P(320, 250), anchor: "west", text(size: 11pt)[$t = 0$])
  draw.content(P(150, 20), text(size: 11pt, weight: "bold")[Lorentzian dS])
  // 右：Euclidean 球面
  let sx = 650
  let sy = 250
  draw.circle(P(sx, sy), radius: 165 * u, fill: rgb("#f7d9c9"), stroke: 1.1pt + ink)
  // 纬线圆（立体感）
  for k in range(0, 8) {
    let yy = sy - 120 + k * 34
    let ww = calc.sqrt(calc.max(0, 165 * 165 - (yy - sy) * (yy - sy)))
    let pts = ()
    for j in range(0, 25) {
      let th = j / 24 * calc.pi
      pts.push((sx + ww * calc.cos(th), yy + 16 * calc.sin(th) * calc.cos(th)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 0.6pt + rgb("#c0392b"))
  }
  // 顶部球冠（平面替代）
  let capy = sy - 110
  draw.line(P(sx - 130, capy), P(sx + 130, capy), stroke: 1.4pt + ink)
  draw.catmull(P(sx - 130, capy), P(sx - 90, capy - 55), P(sx, capy - 75), P(sx + 90, capy - 55), P(sx + 130, capy), stroke: 1.4pt + ink)
  draw.catmull(P(sx - 130, capy), P(sx - 90, capy + 40), P(sx, capy + 55), P(sx + 90, capy + 40), P(sx + 130, capy), stroke: (paint: ink, thickness: 1pt, dash: "dashed"))
  // 气泡壁（界面折角）
  draw.catmull(P(sx - 165, sy + 20), P(sx - 100, capy - 40), P(sx, capy - 75), P(sx + 100, capy - 40), P(sx + 165, sy + 20), stroke: 1.2pt + rgb("#2e6da4"))
  draw.content(P(sx, 20), text(size: 11pt, weight: "bold")[Euclidean dS])
  draw.content(P(sx + 180, capy - 20), anchor: "west", text(size: 10pt)[sphere cap])
  draw.content(P(sx + 180, capy + 15), anchor: "west", text(size: 10pt)[bubble wall])
  // 箭头联系
  draw.catmull(P(330, 250), P(380, 230), P(420, 225), stroke: 1.2pt + ink, mark: (end: (symbol: ">", fill: ink)))
})
