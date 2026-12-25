// =====================================================================
// 插图 ur3e_collision_geo —— UR3e 机械臂碰撞几何体可视化（3D 场景渲染）
// 原图：figures/ur3e_collision_geo.png（1236×1096 px）
// 语义：透视网格地面之上，粉灰色机械臂各连杆外包半透明红色碰撞
//   圆柱/胶囊体；底座在左，大臂上举后向前伸展，末端腕部位于右侧；
//   左下有黑色线缆，左侧竖立一条蓝色基准线。简化 3D 示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1236
#let H = 1096
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#3a3a3e")
#let gridc = rgb("#8a8a8e")
#let red = rgb("#e23a2e")
#let robot = rgb("#b87f86")
#let robot-l = rgb("#d5a7ac")
#let robot-d = rgb("#8e5c63")

#let ln(a, b, s: (paint: gridc, thickness: 0.8pt)) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)
#let ell(cx, cy, rx, ry, fill: none, stroke: none, t: 1.2pt) = {
  let pts = ()
  for k in range(36) {
    let a = k * 360deg / 36
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: t) })
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 透视地面网格 ----------
  // 灭点附近（右上）发散的射线 + 水平线
  let vp = (1180, 500)
  for i in range(12) {
    let xb = -200 + i * 150
    ln((xb, 1080), (vp.at(0), vp.at(1)), s: (paint: gridc, thickness: 0.7pt))
  }
  for yy in (505, 520, 540, 565, 600, 645, 700, 770, 860, 970, 1080) {
    ln((20, yy), (1230, yy), s: (paint: gridc, thickness: 0.7pt))
  }

  // ---------- 蓝色竖直基准线 ----------
  ln((282, 28), (282, 560), s: (paint: rgb("#2a5ad8"), thickness: 1.6pt))

  // ---------- 黑色线缆（左下） ----------
  draw.catmull(P(145, 1040), P(160, 990), P(190, 965), P(235, 960), P(290, 970), stroke: (paint: rgb("#1a1a1c"), thickness: 7pt))
  draw.catmull(P(150, 1050), P(175, 1015), P(215, 1000), P(265, 1005), stroke: (paint: rgb("#444"), thickness: 3pt))

  // ---------- 碰撞体（红色半透明胶囊）与机械臂连杆 ----------
  // 辅助：粗线胶囊（外层红色半透明，内层机器人色）
  let link(pts, w: 110, redw: 150) = {
    // 红色碰撞外壳
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: red.transparentize(52%), thickness: redw * u * 1cm))
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: red, thickness: redw * u * 1cm + 1.2pt))
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: red.transparentize(52%), thickness: redw * u * 1cm))
    // 机器人本体
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: w * u * 1cm + 1.6pt))
    draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: robot, thickness: w * u * 1cm))
    // 高光
    draw.catmull(..pts.map(p => P(p.at(0) - 12, p.at(1) - 16)), stroke: (paint: robot-l, thickness: w * u * 1cm * 0.32))
    draw.catmull(..pts.map(p => P(p.at(0) + 12, p.at(1) + 18)), stroke: (paint: robot-d, thickness: w * u * 1cm * 0.22))
  }

  // 底座（立柱 + 底部红色包围）
  ell(268, 980, 105, 34, fill: red.transparentize(58%), stroke: red, t: 1.4pt)
  link(((268, 930), (268, 760)), w: 100, redw: 135)
  // 肩部短横段
  link(((268, 780), (350, 760)), w: 95, redw: 125)
  // 竖直大臂
  link(((350, 760), (400, 560), (430, 400)), w: 92, redw: 120)
  // 上臂（斜向右上）
  link(((430, 380), (520, 420), (610, 490)), w: 96, redw: 125)
  // 前臂（近水平向右）
  link(((610, 490), (730, 470), (870, 440)), w: 92, redw: 120)
  // 腕部与末端连杆（右下）
  link(((870, 450), (910, 520), (935, 590)), w: 100, redw: 132)

  // ---------- 关节红色半球/圆柱端盖 ----------
  let joint(cx, cy, r) = {
    draw.circle(P(cx, cy), radius: r * u, fill: red.transparentize(55%), stroke: red, t: 1.4pt)
    draw.circle(P(cx, cy), radius: r * 0.78 * u, fill: red.transparentize(68%), stroke: none)
    draw.circle(P(cx, cy), radius: r * 0.50 * u, fill: robot, stroke: (paint: ink, thickness: 1.2pt))
    draw.circle(P(cx - r * 0.14, cy - r * 0.14), radius: r * 0.22 * u, fill: robot-l, stroke: none)
  }
  joint(430, 405, 80)
  joint(610, 492, 76)
  joint(870, 444, 68)
  joint(350, 760, 66)
  // 底座顶部关节
  joint(268, 760, 66)
})
