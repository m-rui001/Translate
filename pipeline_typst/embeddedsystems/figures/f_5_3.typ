// 图 5.3 多维性能雷达图（可靠性、时延、功耗、温度等）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 560 / 1009, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1009, 560, wcm: 14)
  bg()
  let cx = 500
  let cy = 280
  // 八个方向轴标签
  let axes = (
    (90, "cost"),
    (45, "average response time"),
    (0, "worst case execution time"),
    (-45, "1/quality of results"),
    (-90, "1/battery lifetime"),
    (-135, "maximum temperature"),
    (180, "security vulnerabilities"),
    (135, "failure rate"),
  )
  for a in axes {
    let ang = a.at(0) * PI / 180
    let x2 = cx + 170 * calc.cos(ang)
    let y2 = cy - 170 * calc.sin(ang)
    ln(cx, cy, x2, y2, lw: 0.8)
    let lx = cx + 215 * calc.cos(ang)
    let ly = cy - 215 * calc.sin(ang) + (if ang < 0 { 12 } else { -8 })
    txt(lx, ly, a.at(1), px: 19)
  }
  // 同心网格
  for r in (55, 110, 165) {
    let pts = ()
    for i in range(8) {
      let ang = i * PI / 4
      pts.push((cx + r * calc.cos(ang), cy - r * calc.sin(ang)))
    }
    pl(pts, close: true, stroke: rgb("#cccccc"), lw: 0.6)
  }
  // 两个方案的多边形
  let poly(vals, col) = {
    let pts = ()
    for i in range(8) {
      let ang = i * PI / 4
      pts.push((cx + vals.at(i) * calc.cos(ang), cy - vals.at(i) * calc.sin(ang)))
    }
    pl(pts, close: true, stroke: col, lw: 1.0)
  }
  poly((110, 80, 130, 70, 100, 125, 95, 140), rgb("#2b5fb0"))
  poly((150, 120, 70, 140, 150, 70, 130, 60), red)
})
