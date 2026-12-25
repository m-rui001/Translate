// Calder 悬挂雕塑（mobile）：树状分支可绕悬挂点自由旋转（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12cm, height: 9.6cm, margin: 0pt)
#let u = 12.0 / 2000
#let red = rgb("#9A4C3C")
#let grey = rgb("#8C8C8C")
#let leaf(u, cx, cy, w, h, ang) = {
  let pts = ()
  for k in range(0, 31) {
    let a = 2 * calc.pi * k / 30
    let ex = w * calc.cos(a); let ey = h * calc.sin(a) * (0.8 + 0.2 * calc.cos(a))
    pts.push((cx + ex * calc.cos(ang) - ey * calc.sin(ang), cy + ex * calc.sin(ang) + ey * calc.cos(ang)))
  }
  draw.line(..pts.map(p => P(u, p.at(0), p.at(1))), close: true, fill: grey, stroke: none)
}
#context canvas({
  bg(u, 2000, 1600)
  // 顶部悬杆
  pl(u, ((1380, 0), (1380, 520), (1360, 560)), stroke: 4pt + red)
  // 主梁向右延伸至右侧悬挂点
  pl(u, ((1380, 560), (760, 560)), stroke: 4pt + red)
  pl(u, ((900, 560), (1760, 560)), stroke: 4pt + red)
  pl(u, ((1760, 560), (1760, 880)), stroke: 4pt + red)
  // 左侧主分支：多级弧线，近似 Calder 的层叠悬臂
  pl(u, ((760, 560), (760, 760)), stroke: 4pt + red)
  pl(u, ((760, 760), (180, 760)), stroke: 4pt + red)
  pl(u, ((640, 760), (640, 900)), stroke: 4pt + red)
  pl(u, ((640, 900), (300, 900)), stroke: 4pt + red)
  pl(u, ((520, 900), (520, 1030)), stroke: 4pt + red)
  pl(u, ((520, 1030), (260, 1030)), stroke: 4pt + red)
  pl(u, ((420, 1030), (420, 1140)), stroke: 4pt + red)
  pl(u, ((420, 1140), (230, 1140)), stroke: 4pt + red)
  pl(u, ((360, 760), (360, 880)), stroke: 4pt + red)
  pl(u, ((360, 880), (120, 880)), stroke: 4pt + red)
  pl(u, ((240, 760), (240, 850)), stroke: 4pt + red)
  // 右侧悬挂件
  draw.circle(P(u, 1760, 940), radius: 78 * u, fill: grey, stroke: none)
  draw.circle(P(u, 1880, 1060), radius: 66 * u, fill: grey, stroke: none)
  // 各末端灰色叶片
  leaf(u, 180, 800, 105, 46, 12deg)
  leaf(u, 300, 950, 115, 48, -8deg)
  leaf(u, 260, 1085, 100, 44, 6deg)
  leaf(u, 230, 1190, 95, 42, -14deg)
  leaf(u, 120, 930, 100, 44, 8deg)
  leaf(u, 240, 900, 80, 38, -6deg)
  leaf(u, 90, 1150, 100, 46, 10deg)
  leaf(u, 330, 1170, 95, 40, -5deg)
  leaf(u, 150, 1190, 90, 40, 4deg)
})
