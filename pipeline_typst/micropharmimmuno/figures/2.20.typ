// ============================================================
// 图 2.20：蜡样芽孢杆菌（Bacillus cereus）鞭毛染色示意插图
// 原图 2.20.png（720×386）：浅桃色背景上有两株粉红色杆菌，
// 周生长而弯曲的鞭毛，并散布粉红色小点与两个小圆环。
// 插画类图像，以矢量曲线与色块作示意近似（保留两株菌的相对位置、
// 倾斜方向、鞭毛分布与背景散点）。
// ============================================================
#set page(width: 720pt, height: 386pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 平滑曲线
#let curve(pts, paint, w, cap: "round") = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.catmull(..q, stroke: (paint: paint, thickness: w, cap: cap))
}

// 一株杆菌：中心 (cx,cy)，长 body-len、宽 body-w，倾角 ang（度）；
// 两端伸出若干波浪状鞭毛。seed 控制每根鞭毛的弯曲变化。
#let bacterium(cx, cy, body-len, body-w, ang, flagella, seed) = {
  let a = ang * calc.pi / 180
  let ux = calc.cos(a)
  let uy = calc.sin(a)
  let vx = -uy
  let vy = ux
  let p0 = (cx - ux * body-len / 2, cy - uy * body-len / 2)
  let p1 = (cx + ux * body-len / 2, cy + uy * body-len / 2)

  // 鞭毛：从菌体两端及侧边发出，均先沿外法向伸出一段再作波浪弯曲
  for k in range(flagella) {
    let t = k / (flagella - 1) // 0..1 沿菌体轴向分布
    let side = if calc.rem(k, 2) == 0 { 1 } else { -1 }
    let bx = p0.at(0) + (p1.at(0) - p0.at(0)) * t + vx * side * body-w * 0.35
    let by = p0.at(1) + (p1.at(1) - p0.at(1)) * t + vy * side * body-w * 0.35
    let phase = seed + k * 1.7
    let out = 16 + 12 * calc.sin(phase * 2.1)
    // 起点在菌体边缘附近，方向取侧法向 + 少量轴向
    let sx = bx + vx * side * out * 0.35 + ux * (t - 0.5) * 24
    let sy = by + vy * side * out * 0.35 + uy * (t - 0.5) * 24
    // 生成 6 个控制点的波浪
    let pts = ((bx, by), (sx, sy))
    let len = 66 + 30 * calc.abs(calc.sin(phase * 1.3))
    let dir = calc.atan2(sy - by, sx - bx)
    let cur = (sx, sy)
    for j in range(1, 5) {
      let step = len / 4
      let wob = 14 * calc.sin(phase + j * 2.4)
      let nx = cur.at(0) + calc.cos(dir) * step - calc.sin(dir) * wob
      let ny = cur.at(1) + calc.sin(dir) * step + calc.cos(dir) * wob
      pts += ((nx, ny),)
      cur = (nx, ny)
    }
    curve(pts, rgb(196, 88, 116), 2.2pt)
  }

  // 菌体：外层浅粉晕、主体、内部高光与深色边缘
  draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)),
    stroke: (paint: rgb(214, 132, 154), thickness: (body-w + 3) * 1pt, cap: "round"))
  draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)),
    stroke: (paint: rgb(224, 58, 98), thickness: body-w * 1pt, cap: "round"))
  // 内部纵向高光（偏一侧）
  let hx = vx * body-w * 0.18
  let hy = vy * body-w * 0.18
  draw.line(P(p0.at(0) + hx + ux * body-len * 0.12, p0.at(1) + hy + uy * body-len * 0.12),
    P(p1.at(0) + hx - ux * body-len * 0.12, p1.at(1) + hy - uy * body-len * 0.12),
    stroke: (paint: rgb(240, 96, 126), thickness: body-w * 0.34 * 1pt, cap: "round"))
  // 两端端帽略深
  for e in (p0, p1) {
    draw.circle(P(e.at(0), e.at(1)), radius: body-w * 0.48,
      fill: rgb(214, 52, 92), stroke: none)
  }
}

#context canvas(length: 1pt, {
  // 浅桃色背景
  draw.rect(P(0, 0), P(720, 386), fill: rgb(254, 231, 215), stroke: none)
  // 背景上极淡的云雾状深浅
  for b in (
    (120, 80, 110, 60, rgb(254, 238, 224)), (520, 120, 120, 70, rgb(254, 238, 224)),
    (260, 300, 110, 55, rgb(254, 238, 224)), (620, 300, 90, 55, rgb(254, 238, 224)),
    (380, 190, 90, 60, rgb(250, 226, 208)),
  ) {
    let pts = ()
    for i in range(24) {
      let t = i / 24 * 2 * calc.pi
      pts += (P(b.at(0) + b.at(2) * calc.cos(t), b.at(1) + b.at(3) * calc.sin(t)),)
    }
    draw.line(..pts, close: true, fill: color.mix((b.at(4), 55%), (rgb(254, 231, 215), 45%)), stroke: none)
  }

  // 背景散点：粉红/紫红色小圆点（确定性分布，避免每次编译不同）
  for i in range(96) {
    let fx = calc.rem(i * 0.6180339887, 1)
    let fy = calc.rem(i * 0.7548776662 + 0.17, 1)
    let x = 8 + fx * 704
    let y = 8 + fy * 370
    let r = 1.2 + 2.2 * (0.5 + 0.5 * calc.sin(i * 2.7))
    let col = if calc.rem(i, 3) == 0 { rgb(214, 92, 130) } else { rgb(226, 130, 156) }
    draw.circle(P(x, y), radius: r, fill: col, stroke: none)
  }
  // 两个小圆环（中上与中下）
  for c in ((398, 122, 8.5), (398, 322, 8.5)) {
    draw.circle(P(c.at(0), c.at(1)), radius: c.at(2),
      fill: rgb(232, 150, 170), stroke: 1.8pt + rgb(176, 62, 100))
  }
  // 左上角的小椭圆菌体
  draw.line(P(46, 10), P(52, 18),
    stroke: (paint: rgb(224, 58, 98), thickness: 6pt, cap: "round"))

  // 左上方的较大杆菌（倾角约 38°，向右上倾斜；原图从左上到右下）
  bacterium(186, 128, 92, 22, 47, 18, 1.3)
  // 右下方的较小杆菌（倾角约 62°）
  bacterium(543, 252, 60, 14, 60, 12, 4.1)
})
