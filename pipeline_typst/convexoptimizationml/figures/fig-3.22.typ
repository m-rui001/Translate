// 图 3.22 DNN 优化中的目标函数景观（平滑曲线）
#set page(width: 14.07cm, height: 7.21cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 953
#let Hpx = 469
#let u = 14cm / Wpx

// Catmull-Rom 样条：使分段控制点连成平滑曲线
#let smooth(pts, n: 10) = {
  let out = ()
  for i in range(0, pts.len() - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, pts.len() - 1))
    for j in range(0, n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(pts.len() - 1))
  out
}

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 坐标轴
  arr(15, 452, 938, 452, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(928, 476, [$w$], size: 18pt)
  lbl(790, 35, [$J(w)$], size: 18pt)

  // 损失景观控制点：左局部极小（鞍点）+ 右全局极小
  let ctrl = ((5, 35), (40, 75), (85, 90), (125, 78), (175, 135), (215, 200),
              (260, 235), (310, 228), (355, 300), (400, 365), (455, 432),
              (505, 390), (560, 340), (630, 255), (710, 175), (790, 105), (850, 60), (910, 120))
  let sm = smooth(ctrl, n: 8)
  let pp = ()
  for p in sm { pp.push(P(p.at(0), p.at(1))) }
  draw.line(..pp, stroke: (paint: ink, thickness: 2.6pt))

  // 局部鞍点
  draw.circle(P(85, 90), radius: 13, fill: rgb("#2f8f3f"), stroke: none)
  lbl(85, 42, [鞍点], size: 18pt)
  // 全局极小
  draw.circle(P(455, 432), radius: 13, fill: rgb("#2f3f9f"), stroke: none)
  lbl(535, 438, [全局极小], size: 18pt, anchor: "west")
})
