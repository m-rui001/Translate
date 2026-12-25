// ============================================================
// 图 16.11：48 小时储能减少可调度机组与新增需求（削峰填谷）
// 原图 878×562 px；面积图 + 新需求虚线 + 红色椭圆注释
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 10.24cm, margin: 0pt)
#set text(font: font, size: 7.8pt)
#let W = 878
#let H = 562

#canvas(length: 16cm / 878, {
  rect(0, 0, W, H, fill: white)
  let x0 = 105.0
  let x1 = 858.0
  let y0 = 430.0
  let y1 = 30.0
  let ky = (y0 - y1) / 120.0
  let X(h) = x0 + h * (x1 - x0) / 48.0
  let Y(v) = y0 - v * ky
  for v in (0, 20, 40, 60, 80, 100, 120) {
    let y = Y(v)
    seg(x0, y, x1, y, col: rgb("#e8e8e8"), w: 0.5pt)
    txt(x0 - 10, y, str(v), size: 7.8pt, fill: ink, anchor: "east")
  }
  rtxt(36, 230, "吉瓦", size: 10pt, fill: ink)
  seg(x0, y0, x1, y0, col: rgb("#bfbfbf"), w: 0.8pt)
  for h in (0, 8, 16, 24, 32, 40, 48) { txt(X(h), y0 + 18, str(h) + "h", size: 8.5pt, fill: ink) }
  seg(X(24), y1, X(24), y0, col: rgb("#8c8c8c"), w: 0.9pt)

  let dpts = (43, 41, 39, 39, 44, 40, 38, 40, 38, 28, 25, 26, 30, 38, 46, 55, 64, 67, 60, 55, 50, 44, 41, 41, 41, 41, 42, 42, 44, 46, 45, 37, 32, 28, 27, 26, 30, 38, 45, 52, 62, 64, 60, 58, 52, 44)
  let npts = (82, 80, 76, 76, 78, 85, 92, 100, 108, 108, 102, 96, 93, 90, 90, 95, 96, 91, 86, 84, 82, 80, 79, 80, 82, 82, 85, 88, 92, 94, 96, 92, 90, 91, 93, 96, 99, 96, 92, 88, 86, 92, 98, 99, 94, 88, 86, 85, 84)
  let tpts = (82, 80, 77, 76, 78, 84, 91, 96, 94, 90, 88, 88, 90, 93, 95, 92, 88, 86, 83, 81, 80, 79, 80, 82, 82, 81, 80, 83, 88, 92, 94, 91, 88, 88, 90, 93, 96, 98, 94, 89, 86, 90, 96, 99, 94, 88, 86, 85, 84)
  let area_poly(hi, lo, col) = {
    let pts = ()
    for i in range(hi.len()) { pts.push((X(i * 48.0 / (hi.len() - 1)), Y(hi.at(i)))) }
    if lo != none {
      for j in range(lo.len()) { let i = lo.len() - 1 - j; pts.push((X(i * 48.0 / (lo.len() - 1)), Y(lo.at(i)))) }
    } else { pts.push((X(48), Y(0))); pts.push((X(0), Y(0))) }
    let c = pts.map(p => (p.at(0), -p.at(1)))
    draw.line(..c, close: true, fill: col, stroke: (paint: rgb("#3a3a3a"), thickness: 0.4pt))
  }
  area_poly(dpts, none, rgb("#e0e0e0"))
  area_poly(npts, dpts, rgb("#00a651"))

  // 减少的可调度机组（浅灰斜线块，约 27–40h）
  let rpts = ()
  for i in range(14) { rpts.push((X(27 + i * 0.95), Y(78 + calc.sin(i * 0.4) * 3))) }
  for i in range(14) { let j = 13 - i; rpts.push((X(27 + j * 0.95), Y(40 + calc.sin(j * 0.5) * 4))) }
  let rc = rpts.map(p => (p.at(0), -p.at(1)))
  draw.line(..rc, close: true, fill: rgb("#e0e0e0"), stroke: none)
  for k in range(0, 16) {
    let xx = X(27.2 + k * 0.8)
    seg(xx, Y(54), xx + 20, Y(72), col: white, w: 2.4pt)
  }
  // 弃电点阵（约 10–16h）
  let cpts = ()
  for i in range(10) { cpts.push((X(9 + i * 0.65), Y(108 + calc.sin(i * 0.4) * 3))) }
  for i in range(10) { let j = 9 - i; cpts.push((X(9 + j * 0.65), Y(84 + calc.sin(j * 0.4) * 3))) }
  let cc = cpts.map(p => (p.at(0), -p.at(1)))
  draw.line(..cc, close: true, fill: rgb("#0b7a3b"), stroke: none)
  for k in range(0, 40) { circ(X(9.3 + calc.rem(k, 20) * 0.31), Y(88 + calc.div-euclid(k, 20) * 8 + calc.rem(k, 2) * 2), 1.7, fill: white) }

  // 总需求实线
  let tp = ()
  for i in range(tpts.len()) { tp.push((X(i * 48.0 / (tpts.len() - 1)), Y(tpts.at(i)))) }
  pline(tp, col: rgb("#1f3864"), w: 2.8pt)
  // 新需求虚线（与总需求接近，晚间略低）
  let nd = ()
  for i in range(tpts.len()) { nd.push((X(i * 48.0 / (tpts.len() - 1)), Y(tpts.at(i) - (if i > 24 and i < 40 { 4 } else { 1 })))) }
  pline(nd, col: rgb("#1f3864"), w: 2.2pt, dash: "dashed")

  // 红色椭圆与箭头注释
  let red = rgb("#b01c1c")
  let ell_outline(cx, cy, rx, ry) = {
    let pts = ()
    for i in range(0, 72) {
      let a = i * 360deg / 72
      pts.push((cx + rx * calc.cos(a), -(cy + ry * calc.sin(a))))
    }
    draw.line(..pts, close: true, stroke: (paint: red, thickness: 2.4pt), fill: none)
  }
  ell_outline(608, 155, 38, 70)
  ell_outline(678, 195, 46, 62)
  ell_outline(758, 180, 40, 68)
  draw.line((430, -90), (560, -78), (600, -108), (640, -128), (680, -118), (730, -112), (770, -128), (810, -104), stroke: (paint: red, thickness: 2.2pt), mark: (end: "stealth", scale: 0.45, fill: red))

  // 图例（两列）
  rect(95, 486, 30, 11, fill: rgb("#e0e0e0"))
  txt(132, 492, "新增可调度机组", size: 8pt, fill: ink, anchor: "west")
  rect(95, 512, 30, 11, fill: rgb("#e0e0e0"))
  for k in range(0, 5) { seg(97 + k * 6, 523, 103 + k * 6, 512, col: white, w: 1.5pt) }
  txt(132, 518, "减少可调度机组", size: 8pt, fill: ink, anchor: "west")
  seg(95, 538, 125, 538, col: rgb("#1f3864"), w: 2.8pt)
  txt(132, 538, "总需求", size: 8pt, fill: ink, anchor: "west")
  rect(446, 486, 30, 11, fill: rgb("#00a651"))
  txt(486, 492, "不可调度可再生能源", size: 8pt, fill: ink, anchor: "west")
  rect(446, 512, 30, 11, fill: rgb("#0b7a3b"))
  for k in range(0, 8) { circ(450 + calc.rem(k, 4) * 6, 514 + calc.div-euclid(k, 4) * 5, 1.5, fill: white) }
  txt(486, 518, "不可调度机组弃电", size: 8pt, fill: ink, anchor: "west")
  seg(446, 538, 476, 538, col: rgb("#1f3864"), w: 2.2pt, dash: "dashed")
  txt(486, 538, "新增需求", size: 8pt, fill: ink, anchor: "west")
})
