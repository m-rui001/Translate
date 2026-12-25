// 图 11.16 深海声道声线轨迹（Snell 定律数值积分）与右侧声速剖面
#set page(width: 14cm, height: 7.84cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1118
#let H = 626
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 声速剖面 c(z)，单位 ft/s，深度 z 单位 fathoms（0..2400）
// 声道轴位于 600 英寻（c = 4850 ft/s），向上/向下均增大
#let cprof(z) = {
  if z < 600 { 4850 + 200 * ((600 - z) / 600) * ((600 - z) / 600) }
  else { 4850 + 250 * (z - 600) / 1800 }
}

// 坐标映射：range 0..42 miles → x 78..975；depth 0..2500 fathoms → y 62..570
#let gx(r) = 78 + (975 - 78) * r / 42
#let gy(d) = 62 + (570 - 62) * d / 2500

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 网格（每 1 mile, 每 250 英寻）
  for k in range(1, 42) {
    draw.line(P(gx(k), 62), P(gx(k), 570), stroke: 0.3pt + luma(150))
  }
  for k in range(1, 10) {
    draw.line(P(78, gy(k * 250)), P(975, gy(k * 250)), stroke: 0.3pt + luma(150))
  }
  // 边框
  draw.rect(P(78, 62), P(975, 570), stroke: 1.1pt + ink)
  // 顶部距离刻度 0..40 步长 5
  for k in range(9) {
    let r = k * 5
    draw.line(P(gx(r), 62), P(gx(r), 54), stroke: 0.9pt + ink)
    draw.content(P(gx(r), 46), anchor: "center", text(size: 8pt)[#r])
  }
  draw.content(P(526, 28), anchor: "center", text(size: 8.5pt)[距离（英里）])
  // 左侧深度刻度
  for (d, lab) in ((0, "0"), (1000, "1,000"), (2000, "2,000")) {
    draw.line(P(78, gy(d)), P(70, gy(d)), stroke: 0.9pt + ink)
    draw.content(P(66, gy(d)), anchor: "east", text(size: 8pt)[#lab])
  }
  draw.content(P(22, 316), anchor: "center", rotate(-90deg, reflow: true, text(size: 8.5pt)[深度（英寻）]))
  // 声道轴
  draw.line(P(78, gy(600)), P(975, gy(600)), stroke: 0.7pt + ink, dash: "dashed")
  draw.content(P(900, gy(600) + 14), anchor: "center", text(size: 7pt)[声道])
  draw.content(P(900, gy(600) + 24), anchor: "center", text(size: 7pt)[轴])
  // 从声道轴声源 (0, 600) 出发的声线族：±2..12.2° 与 ±15.19°
  let angles = (2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12.2, 15.19)
  let c0 = cprof(600)
  for ang in angles {
    for sgn in (-1, 1) {
      let theta0 = sgn * ang * 1deg
      let p = calc.cos(theta0) / c0
      let z = 600
      let dir = if ang == 0 { 0 } else { calc.tan(theta0) }
      let sign = if theta0 >= 0deg { 1 } else { -1 }
      let pts = (P(gx(0), gy(z)),)
      let x = 0
      for step in range(700) {
        // 步长随距离变化：小角度时小步，保证平滑
        let dx = 0.06
        x += dx
        if x > 42 { break }
        let cval = cprof(z)
        let arg = p * cval
        if arg > 1 { arg = 1 }
        let slope = sign * calc.sqrt(1 - arg * arg) / arg
        z += slope * dx * 880
        // 上下边界反射
        if z < 0 { z = -z; sign = -sign }
        if z > 2350 { z = 4700 - z; sign = -sign }
        if calc.rem(step, 2) == 0 { pts.push(P(gx(x), gy(z))) }
      }
      draw.line(..pts, stroke: 0.55pt + ink)
    }
  }
  // 角度标注（与原图对应的代表性标注）
  let labs = ((4.5, 8.0, "12.2°"), (10.5, 6.0, "12.2°"), (13.0, 5.5, "10°"), (11.5, 10.0, "15.19°"), (21.0, 13.0, "4°"), (10.5, 31.0, "12.2°"))
  for (r, d, s) in labs {
    draw.content(P(gx(r), gy(d)), anchor: "center", text(size: 6.5pt)[#s])
  }
  // ===== 右侧声速剖面 =====
  draw.rect(P(985, 62), P(1075, 570), stroke: 1.1pt + ink)
  // 顶部速度刻度 4850..5100
  for k in range(6) {
    let v = 4850 + k * 50
    let x = 985 + (1075 - 985) * (v - 4850) / 250
    draw.line(P(x, 62), P(x, 54), stroke: 0.9pt + ink)
    draw.content(P(x, 40), anchor: "center", rotate(90deg, reflow: true, text(size: 7pt)[#v]))
  }
  draw.content(P(1050, 16), anchor: "center", text(size: 8pt)[速度（ft/s）])
  // 剖面曲线
  let pc = range(60).map(i => {
    let d = 2400 * i / 59
    let v = cprof(d)
    let x = 985 + (1075 - 985) * (v - 4850) / 250
    P(x, gy(d))
  })
  draw.line(..pc, stroke: 1.3pt + ink)
  // 右侧深度标注
  draw.content(P(1105, 316), anchor: "center", rotate(-90deg, reflow: true, text(size: 8.5pt)[深度（英寻）]))
  for (d, lab) in ((1000, "1,000"), (2000, "2,000")) {
    draw.content(P(1088, gy(d)), anchor: "west", text(size: 8pt)[#lab])
  }
})
