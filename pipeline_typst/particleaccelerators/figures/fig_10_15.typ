// 图 10.16  KEK 150 MeV FFAG 环（12 单元 DFD 三重态）几何与闭合轨道（X,Y 平面，Bz 色标）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 13.50cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.3pt)
#let W = 1063
#let H = 957
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 430
  let cy = 456
  let x0 = 152
  let x1 = 900
  let y0 = 55
  let y1 = 858
  let X(v) = x0 + (v + 600) / 1200 * (x1 - x0)
  let Y(v) = y1 - (v + 600) / 1200 * (y1 - y0)
  // 外框与网格
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 1pt), fill: none)
  for k in range(-400, 401).filter(q => calc.rem(q - (-400), 200) == 0) {
    draw.line(P(X(k), y0), P(X(k), y1), stroke: (paint: black, thickness: 0.45pt, dash: "dotted"))
    draw.line(P(x0, Y(k)), P(x1, Y(k)), stroke: (paint: black, thickness: 0.45pt, dash: "dotted"))
  }
  // 刻度
  for k in range(-600, 601).filter(q => calc.rem(q - (-600), 200) == 0) {
    draw.line(P(X(k), y1), P(X(k), y1 - 10), stroke: 0.8pt)
    draw.line(P(x0, Y(k)), P(x0 + 10, Y(k)), stroke: 0.8pt)
    draw.content(P(X(k), y1 + 22), anchor: "center", text(8.5pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })])
    draw.content(P(x0 - 12, Y(k)), anchor: "east", text(8.5pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })])
  }
  draw.content(P((x0 + x1) / 2, y1 + 58), anchor: "center", text(10.5pt)[X (cm)])
  draw.content(P(34, (y0 + y1) / 2), anchor: "center", text(10.5pt, rotate(-90deg)[Y (cm)]))
  // ============ 12 个 DFD 单元磁铁（红/蓝块，形成 12 边环） ============
  let C = (X(0), Y(0))
  // 坐标转换：数据坐标 → 像素
  let px(xv) = x0 + (xv + 600) / 1200 * (x1 - x0)
  let py(yv) = y1 - (yv + 600) / 1200 * (y1 - y0)
  // 12 重对称：每 30° 一组。红色 = 主偏转（F/D 偶极，半径 ~490），蓝色 = 三重态侧磁铁（半径 ~530 外侧及 ~440 内侧）
  let red = rgb("#e04a3a")
  let blue = rgb("#3a55c0")
  let rr(cx2, cy2, w, h, ang, col, op: 0.75) = {
    // 简易旋转矩形（用折线）
    let cs = calc.cos(ang); let sn = calc.sin(ang)
    let p = ((-w/2, -h/2), (w/2, -h/2), (w/2, h/2), (-w/2, h/2))
    draw.line(..p.map(q => P(px(cx2 + q.at(0) * cs - q.at(1) * sn), py(cy2 + q.at(0) * sn + q.at(1) * cs))),
      close: true, fill: col, stroke: (paint: rgb("#222"), thickness: 0.4pt))
  }
  for k in range(12) {
    let th = k * 30deg + 15deg
    // 红色 F/D 偶极块（半径 505，宽 100 切向、厚 115 径向）
    let rx = 505 * calc.cos(th)
    let ry = 505 * calc.sin(th)
    rr(rx, ry, 122, 110, -th + 90deg, red)
    // 蓝色外侧块（半径 548）
    let bx = 552 * calc.cos(th + 9deg)
    let by = 552 * calc.sin(th + 9deg)
    rr(bx, by, 60, 34, -(th + 9deg) + 90deg, blue)
    let bx2 = 552 * calc.cos(th - 9deg)
    let by2 = 552 * calc.sin(th - 9deg)
    rr(bx2, by2, 60, 34, -(th - 9deg) + 90deg, blue)
    // 蓝色内侧块（半径 415）
    let cx2 = 400 * calc.cos(th + 10deg)
    let cy2 = 400 * calc.sin(th + 10deg)
    rr(cx2, cy2, 44, 28, -(th + 10deg) + 90deg, blue)
    let cx3 = 400 * calc.cos(th - 10deg)
    let cy3 = 400 * calc.sin(th - 10deg)
    rr(cx3, cy3, 44, 28, -(th - 10deg) + 90deg, blue)
    // 相邻磁铁之间的较小蓝块（半径 470，±13°）
    let s1 = 468 * calc.cos(th + 13.5deg)
    let t1 = 468 * calc.sin(th + 13.5deg)
    rr(s1, t1, 36, 26, -(th + 13.5deg) + 90deg, red, op: 0.55)
    let s2 = 468 * calc.cos(th - 13.5deg)
    let t2 = 468 * calc.sin(th - 13.5deg)
    rr(s2, t2, 36, 26, -(th - 13.5deg) + 90deg, red, op: 0.55)
  }
  // ============ 5 条闭合轨道（黑色 12 边形圆角近圆环） ============
  for R in (468, 483, 498, 514, 530) {
    let pts = ()
    for k in range(0, 241) {
      let th = k / 240 * 2 * calc.pi
      // 12 次谐波调制（随单元起伏，且不同半径相位/幅度不同）
      let mod = 1 + 0.035 * calc.cos(12 * th) + 0.025 * calc.cos(24 * th + 0.4) + 0.02 * (R - 498) / 30 * calc.cos(12 * th + 1.2)
      let xv = R * mod * calc.cos(th)
      let yv = R * mod * calc.sin(th)
      pts.push(P(px(xv), py(yv)))
    }
    draw.line(..pts, close: true, stroke: (paint: black, thickness: 1.1pt))
  }
  // 中心十字点线
  draw.line(P(px(0), py(0) - 8), P(px(0), py(0) + 8), stroke: 1pt)
  draw.line(P(px(0) - 8, py(0)), P(px(0) + 8, py(0)), stroke: 1pt)
  // ============ 色标 Bz (kG) ============
  let cb_x0 = 950
  let cb_x1 = 1004
  let cb_y0 = 60
  let cb_y1 = 830
  draw.content(P((cb_x0 + cb_x1) / 2, 38), anchor: "center", text(9pt)[Bz (kG)])
  // 20 级从红到白到蓝的渐变条
  for k in range(0, 40) {
    let t = k / 39
    let yy1 = cb_y0 + (cb_y1 - cb_y0) * k / 40
    let yy2 = cb_y0 + (cb_y1 - cb_y0) * (k + 1) / 40
    let col = if t < 0.5 { color.mix((rgb("#e03a3a"), (1 - (t * 2)) * 100%), (rgb("#ffffff"), (t * 2) * 100%)) } else { color.mix((rgb("#ffffff"), (1 - ((t - 0.5) * 2)) * 100%), (rgb("#2a48b0"), ((t - 0.5) * 2) * 100%)) }
    draw.rect(P(cb_x0, yy1), P(cb_x1, yy2), fill: col, stroke: none)
  }
  draw.rect(P(cb_x0, cb_y0), P(cb_x1, cb_y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  for (v, lab) in ((20, [20]), (15, [15]), (10, [10]), (5, [5]), (0, [0]), (-5, [−5]), (-10, [−10]), (-15, [−15]), (-20, [−20]), (-25, [−25])) {
    let yv = cb_y1 - (v + 25) / 45 * (cb_y1 - cb_y0)
    draw.line(P(cb_x0 - 6, yv), P(cb_x0, yv), stroke: 0.8pt)
    draw.line(P(cb_x1, yv), P(cb_x1 + 6, yv), stroke: 0.8pt)
    draw.content(P(cb_x1 + 10, yv), anchor: "west", text(8pt)[#lab])
  }
})
