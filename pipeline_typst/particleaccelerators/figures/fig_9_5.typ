// 图 9.6  离子快速循环医疗同步加速器（iRCMS）三维布局示意（矢量简化近似）
// 主环为黄橙色磁铁环，4 段长直线节；左下方为注入束线（4 个模块），顶部红色为 RF 段
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 6.15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#let W = 886
#let H = 389
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
// 局部小方块（立体磁铁块近似）
#let block(cx, cy, w, h, ang: 0deg, fill: rgb("#f2c53d")) = {
  let c = (cx, cy)
  rrect(cx, cy, w, h, ang: ang, fill: fill, stroke: (paint: rgb("#9a7b17"), thickness: 0.4pt))
}
// 旋转矩形（中心 cx,cy，宽 w、高 h，旋转角 ang）
#let rrect(cx, cy, w, h, ang: 0deg, fill: black, stroke: none) = {
  let cs = calc.cos(ang); let sn = calc.sin(ang)
  let pts = ((-w/2, -h/2), (w/2, -h/2), (w/2, h/2), (-w/2, h/2))
  draw.line(..pts.map(p => P(cx + p.at(0) * cs - p.at(1) * sn, cy + p.at(0) * sn + p.at(1) * cs)), close: true, fill: fill, stroke: stroke)
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 磁铁环（倾斜椭圆近似）
  let cx = 470
  let cy = 196
  let rx = 360
  let ry = 142
  // 环上黄橙色磁铁弧段（分段粗线）
  let segs = (
    (10, 62), (76, 112), (150, 168), (330, 372), (392, 430), (455, 500),
    (566, 610), (704, 744), (762, 800), (820, 862), (880, 920), (952, 990),
  )
  for (a, b) in segs {
    let pts = ()
    for k in range(0, 13) {
      let t = (a + (b - a) * k / 12) * 1deg
      pts.push(P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
    }
    let p = if a < 180 or a > 500 { rgb("#f4c63f") } else { rgb("#e8b731") }
    draw.line(..pts, stroke: (paint: p, thickness: 9pt, cap: "butt"))
    draw.line(..pts, stroke: (paint: rgb("#b98a12"), thickness: 0.5pt))
  }
  // 直线节（浅黄细线连接弧段）
  draw.line(P(40, 146), P(330, 120), stroke: (paint: rgb("#e6c86a"), thickness: 5pt))
  draw.line(P(500, 340), P(760, 250), stroke: (paint: rgb("#e6c86a"), thickness: 5pt))
  draw.line(P(200, 330), P(440, 330), stroke: (paint: rgb("#e6c86a"), thickness: 5pt))
  // 顶部红色 RF 腔（两段）
  draw.line(P(392, 62), P(455, 66), stroke: (paint: rgb("#d94336"), thickness: 13pt, cap: "round"))
  draw.line(P(470, 68), P(545, 72), stroke: (paint: rgb("#d94336"), thickness: 13pt, cap: "round"))
  // 各弧段支撑腿
  for (x, y) in ((60, 240), (150, 300), (300, 335), (600, 330), (800, 260), (840, 160), (700, 80), (330, 80)) {
    draw.line(P(x, y), P(x, y + 22), stroke: (paint: rgb("#7a7a7a"), thickness: 1.2pt))
    draw.rect(P(x - 8, y + 22), P(x + 8, y + 28), fill: rgb("#9a9a9a"), stroke: none)
  }
  // 左下方注入束线：水平排列的 4 个磁铁/聚束模块
  for i in range(4) {
    let bx = 150 + i * 84
    let by = 306 - i * 4
    draw.rect(P(bx - 28, by - 18), P(bx + 28, by + 18), fill: rgb("#f5f0d8"), stroke: (paint: rgb("#8c8c8c"), thickness: 0.5pt))
    draw.circle(P(bx, by), radius: 12 * u, fill: rgb("#f2c53d"), stroke: (paint: rgb("#8a6a10"), thickness: 0.5pt))
    // 支撑架
    draw.line(P(bx - 18, by + 18), P(bx - 18, by + 34), stroke: 0.7pt)
    draw.line(P(bx + 18, by + 18), P(bx + 18, by + 34), stroke: 0.7pt)
    draw.line(P(bx - 24, by + 34), P(bx + 24, by + 34), stroke: 0.7pt)
  }
  // 注入束线到环的连接管
  draw.line(P(472, 300), P(600, 262), stroke: (paint: rgb("#d9b84a"), thickness: 3pt))
  draw.line(P(86, 312), P(120, 310), stroke: (paint: rgb("#d9b84a"), thickness: 3pt))
})
