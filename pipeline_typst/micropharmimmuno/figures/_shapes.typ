// =====================================================================
//  微生物形态图标专用辅助（表 2.1 / 2.2 / 2.5 等）
//  约定：函数接收像素坐标（左上原点、y 向下）与像素尺寸。
// =====================================================================
#import "@preview/cetz:0.5.3": draw

#let gold = rgb("#f0c878")
#let gold-d = rgb("#d9a04a")
#let gold-l = rgb("#fbe7bd")

// 金色球菌：外圈 + 高光偏心圆
#let coccus(P, circle, x, y, r, fill: gold, edge: gold-d) = {
  circle(x, y, r, fill: fill, stroke: edge + 1.4pt)
  circle(x - r * 0.28, y - r * 0.30, r * 0.48, fill: rgb("#fbe7bd"), stroke: none)
}

// 椭圆（32 点闭合样条）
#let oval(P, curve, cx, cy, rx, ry, fill: gold, edge: gold-d, sw: 1.4pt, ang: 0deg) = {
  let a = ang / 1rad
  let pts = range(32).map(i => {
    let t = i / 32 * 2 * calc.pi
    let lx = rx * calc.cos(t)
    let ly = ry * calc.sin(t)
    (cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a))
  })
  curve(pts, fill: fill, stroke: edge + sw, close: true)
}

// 沿中心线绘制等宽圆头条带（弯曲杆菌 / 螺旋体 / 链杆菌）
// 用圆头描边叠加实现：外层深色描边 → 内层金色填充 → 浅色高光
#let ribbon(P, pl, pts, hw, u, fill: gold, edge: gold-d) = {
  let to_cm = 1cm * u
  let draw_path = body => {
    if pts.len() == 2 {
      pl(pts, stroke: body)
    } else {
      draw.catmull(..pts.map(q => P(q.at(0), q.at(1))),
        stroke: body, fill: none, close: false)
    }
  }
  draw_path((paint: edge, thickness: 2.0 * hw * to_cm, cap: "round", join: "round"))
  draw_path((paint: fill, thickness: 1.62 * hw * to_cm, cap: "round", join: "round"))
  draw_path((paint: rgb("#fbe7bd"), thickness: 0.36 * hw * to_cm, cap: "round", join: "round"))
}
