// 图 6.17 加载装置示意图（单位：cm）：分配梁、荷载传感器、支座与沿梁长测点
#set page(width: 15cm, height: 3.9cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.9)
  // 梁体（自左端 0 至右端 380 cm）
  let X = 0.9
  let W = 13.2
  let total = 380.0
  let Y = 1.35
  let H = 0.55
  let px(pos) = X + pos / total * W
  rect((X, Y), (X + W, Y + H), fill: luma(248), stroke: 0.8pt + ink)
  // 沿梁长的分段刻度与位置编号（cm）
  for pos in (15, 50, 85, 120, 155, 190, 225, 260, 295, 330, 365) {
    let xx = px(pos)
    line((xx, Y), (xx, Y + H), stroke: 0.35pt + luma(150))
    if pos in (15, 155, 225, 365) {
      content((xx + 0.11, Y + H + 0.28), anchor: "west", text(size: 5.4pt, str(pos)))
    } else {
      lbl(xx, Y + H + 0.28, str(pos), size: 5.4pt)
    }
  }
  // 支座：左端固定铰支座、右端滚动支座
  let xs = px(15)
  poly(((xs - 0.3, Y - 0.34), (xs + 0.3, Y - 0.34), (xs, Y)), fill: white, col: ink, th: 0.7pt, close: true)
  line((xs - 0.36, Y - 0.34), (xs + 0.36, Y - 0.34), stroke: 0.7pt + ink)
  let xr = px(365)
  circle((xr, Y - 0.22), radius: 0.12, fill: white, stroke: 0.7pt + ink)
  line((xr - 0.3, Y - 0.34), (xr + 0.3, Y - 0.34), stroke: 0.7pt + ink)

  // 分配梁（覆盖 120~260 cm 区段）
  let xa = px(120)
  let xb = px(260)
  let yb = Y + H
  rect((xa, yb + 0.45), (xb, yb + 0.62), fill: luma(226), stroke: 0.65pt + ink)
  for fr in (0.0, 0.35, 0.65, 1.0) {
    line((xa + fr * (xb - xa), yb + 0.45), (xa + fr * (xb - xa), yb + 0.62), stroke: 0.55pt + ink)
  }
  // 分配梁下的两个加载点（155 与 225 cm）
  for pos in (155, 225) {
    let xx = px(pos)
    arrow((xx, yb + 0.45), (xx, yb), th: 0.65pt)
    rect((xx - 0.12, yb), (xx + 0.12, yb + 0.08), fill: ink, stroke: none)
  }
  // 荷载传感器（190 cm 处）
  let xc = px(190)
  rect((xc - 0.3, yb + 0.62), (xc + 0.3, yb + 0.92), fill: white, stroke: 0.7pt + ink)
  rect((xc - 0.18, yb + 0.92), (xc + 0.18, yb + 1.12), fill: white, stroke: 0.7pt + ink)
  lbl(xc, yb + 1.42, [荷载传感器], size: 6.6pt)
  // 梁端与加载点的位移计符号
  for pos in (15, 155, 190, 225, 365) {
    let xx = px(pos)
    let yy = if pos == 15 or pos == 365 { yb + 0.50 } else { Y - 0.32 }
    circle((xx, yy), radius: 0.11, fill: white, stroke: 0.55pt + ink)
    if pos == 15 or pos == 365 {
      line((xx, yy - 0.11), (xx, yb), stroke: 0.45pt + ink)
    } else {
      line((xx, yy + 0.11), (xx, Y), stroke: 0.45pt + ink)
    }
  }
})
