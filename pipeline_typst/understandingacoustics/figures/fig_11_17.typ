// 图 11.17 声速随深度增加介质中的声线轨迹：表面反射与深部回转（含右侧声速剖面）
#set page(width: 14cm, height: 7.22cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1117
#let H = 576
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 线性声速剖面 c(z)=4710+180*z/7200（ft/s，z 为英尺）
#let cprof(z) = 4710 + 180 * z / 7200

// 坐标映射：range 0..40 kyd → x 72..930；depth 0..7200 ft → y 48..495
#let gx(r) = 72 + (930 - 72) * r / 40
#let gy(d) = 48 + (495 - 48) * d / 7200

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 边框与刻度
  draw.rect(P(72, 48), P(930, 495), stroke: 1.1pt + ink)
  for k in range(9).map(k => k * 5) {
    draw.line(P(gx(k), 48), P(gx(k), 40), stroke: 0.9pt + ink)
    draw.content(P(gx(k), 512), anchor: "center", text(size: 8pt)[#k])
  }
  draw.content(P(500, 540), anchor: "center", text(size: 8.5pt)[距离（千码）])
  for (d, lab) in ((0, "0"), (1800, "1,800"), (3600, "3,600"), (5400, "5,400"), (7200, "7,200")) {
    draw.line(P(72, gy(d)), P(64, gy(d)), stroke: 0.9pt + ink)
    draw.content(P(60, gy(d)), anchor: "east", text(size: 8pt)[#lab])
  }
  // 声源（深度约 1200 ft）
  let z0 = 1200
  let c0 = cprof(z0)
  draw.circle(P(gx(0), gy(z0)), radius: 3.5 * u, fill: ink, stroke: none)
  draw.content(P(gx(0) - 6, gy(0) - 10), anchor: "east", text(size: 8pt)[$10 degree$])
  // 声线族：向上浅角（表面反射后回转）与向下深角
  let angles = (-12.7, -11, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
  for ang in angles {
    let theta0 = ang * 1deg
    let p = calc.cos(theta0) / c0
    let z = z0
    let sign = if ang >= 0 { -1 } else { 1 } // 屏幕 y 向下：向下声线 sign 为正
    let pts = (P(gx(0), gy(z)),)
    let x = 0
    for step in range(1200) {
      let dx = 0.04
      x += dx
      if x > 40 { break }
      let cval = cprof(z)
      let arg = p * cval
      if arg > 1 { arg = 1 }
      let slope = calc.sqrt(1 - arg * arg) / arg * (if ang >= 0 { -1 } else { 1 })
      z += slope * dx * 1000 * 3 // 1 kyd = 3000 ft
      // 海面反射
      if z < 0 { z = -z }
      if calc.rem(step, 2) == 0 { pts.push(P(gx(x), gy(z))) }
    }
    draw.line(..pts, stroke: 0.45pt + ink)
  }
  // 角度标注
  for (ang, r, d, lab) in ((-9, 5.2, 2300, "−9°"), (-10, 7.5, 4200, "−10°"), (-11, 8.2, 4700, "−11°"), (-12.7, 7.8, 6000, "−12.7°")) {
    draw.content(P(gx(r), gy(d)), anchor: "center", text(size: 8pt)[#lab])
  }
  // ===== 右侧声速剖面 =====
  draw.rect(P(955, 48), P(1075, 495), stroke: 1.1pt + ink)
  // 顶部速度刻度 4710, 4800, 4890
  for (v, lab) in ((4710, "4,710"), (4800, "4,800"), (4890, "4,890")) {
    let x = 955 + (1075 - 955) * (v - 4710) / 180
    draw.line(P(x, 48), P(x, 40), stroke: 0.9pt + ink)
    draw.content(P(x, 30), anchor: "center", text(size: 7.5pt)[#lab])
  }
  draw.content(P(1015, 12), anchor: "center", text(size: 8pt)[声速（ft/s）])
  let pc = range(50).map(i => {
    let d = 7200 * i / 49
    let v = cprof(d)
    P(955 + (1075 - 955) * (v - 4710) / 180, gy(d))
  })
  draw.line(..pc, stroke: 1.4pt + ink)
  // 底部刻度
  for k in range(5) {
    let x = 955 + 24 * k
    draw.line(P(x, 495), P(x, 503), stroke: 0.9pt + ink)
  }
})
