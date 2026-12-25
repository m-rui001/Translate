// ============================================================
// 图 16.10：48 小时储能参与电力平衡（弃电入储、替代可调度机组）
// 原图 877×551 px；面积图 + 斜线/点阵填充块 + 红色椭圆注释
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 10.05cm, margin: 0pt)
#set text(font: font, size: 7.8pt)
#let W = 877
#let H = 551

#canvas(length: 16cm / 877, {
  rect(0, 0, W, H, fill: white)
  let x0 = 110.0
  let x1 = 836.0
  let y0 = 425.0
  let y1 = 38.0
  let ky = (y0 - y1) / 120.0
  let X(h) = x0 + h * (x1 - x0) / 48.0
  let Y(v) = y0 - v * ky
  for v in (0, 20, 40, 60, 80, 100, 120) {
    let y = Y(v)
    seg(x0, y, x1, y, col: rgb("#e8e8e8"), w: 0.5pt)
    txt(x0 - 10, y, str(v), size: 7.8pt, fill: ink, anchor: "east")
  }
  rtxt(42, 230, "吉瓦", size: 10pt, fill: ink)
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

  // 弃电入储（深绿斜线条带，约 10–14h，位于非可调度曲线之上）
  let spts = ()
  for i in range(7) { spts.push((X(8 + i), Y(84 + calc.sin(i * 0.5) * 8 + i * 4))) }
  for i in range(7) { spts.push((X(14 - i), Y(84 + calc.sin(i * 0.5) * 4))) }
  let sc = spts.map(p => (p.at(0), -p.at(1)))
  draw.line(..sc, close: true, fill: rgb("#0b7a3b"), stroke: none)
  for k in range(0, 14) {
    let xx = X(8.5 + k * 0.38)
    seg(xx, Y(84), xx + 14, Y(94), col: white, w: 1.6pt)
  }
  // 替代可调度机组（浅灰斜线块，约 20–30h）
  let rpts = ()
  for i in range(15) { rpts.push((X(19 + i * 0.7), Y(42 + calc.sin(i * 0.35) * 5 + (if i < 4 { 8 } else { 0 })))) }
  for i in range(15) { let j = 14 - i; rpts.push((X(19 + j * 0.7), Y(28 + calc.sin(j * 0.4) * 3))) }
  let rc = rpts.map(p => (p.at(0), -p.at(1)))
  draw.line(..rc, close: true, fill: rgb("#d0d0d0"), stroke: none)
  for k in range(0, 14) {
    let xx = X(19.2 + k * 0.72)
    seg(xx, Y(32), xx + 22, Y(40), col: white, w: 2.4pt)
  }
  // 弃电（点阵，约 36–40h）
  let cpts = ()
  for i in range(8) { cpts.push((X(35 + i * 0.7), Y(92 + calc.sin(i * 0.5) * 4))) }
  for i in range(8) { let j = 7 - i; cpts.push((X(35 + j * 0.7), Y(86))) }
  let cc = cpts.map(p => (p.at(0), -p.at(1)))
  draw.line(..cc, close: true, fill: rgb("#0b7a3b"), stroke: none)
  for k in range(0, 20) { circ(X(35.4 + k * 0.28), Y(89 + calc.rem(k, 2) * 2), 1.8, fill: white) }

  // 总需求曲线
  let tp = ()
  for i in range(tpts.len()) { tp.push((X(i * 48.0 / (tpts.len() - 1)), Y(tpts.at(i)))) }
  pline(tp, col: rgb("#1f3864"), w: 2.8pt)

  // 红色椭圆注释
  let red = rgb("#b01c1c")
  ellipse(212, 140, 108, 54, fill: none, stroke: rgb("#f5f5f5"), sw: 0.2pt)
  // 用 draw.line 画椭圆边（避免辅助库 stroke 元组问题）
  let ell_outline(cx, cy, rx, ry) = {
    let pts = ()
    for i in range(0, 72) {
      let a = i * 360deg / 72
      pts.push((cx + rx * calc.cos(a), -(cy + ry * calc.sin(a))))
    }
    draw.line(..pts, close: true, stroke: (paint: red, thickness: 2.4pt), fill: none)
  }
  ell_outline(480, 285, 110, 58)
  // 红色箭头连接两处
  arrow(300, 112, 430, 150, col: red, w: 2.2pt, markscale: 0.38)
  arrow(430, 150, 480, 232, col: red, w: 2.2pt, markscale: 0.38)

  // 图例
  rect(70, 480, 24, 12, fill: rgb("#0b7a3b"))
  for k in range(0, 5) { circ(74 + k * 4, 486, 1.6, fill: white) }
  txt(100, 486, "不可调度机组弃电", size: 7.8pt, fill: ink, anchor: "west")
  rect(70, 506, 24, 12, fill: rgb("#0b7a3b"))
  for k in range(0, 5) { seg(72 + k * 5, 518, 78 + k * 5, 506, col: white, w: 1.4pt) }
  txt(100, 512, "不可调度弃电存入储能", size: 7.8pt, fill: ink, anchor: "west")
  rect(70, 532, 24, 12, fill: rgb("#00a651"))
  txt(100, 538, "不可调度可再生能源", size: 7.8pt, fill: ink, anchor: "west")
  rect(70, 554, 24, 12, fill: rgb("#e0e0e0"))
  txt(100, 560, "新增可调度机组", size: 7.8pt, fill: ink, anchor: "west")
  rect(460, 480, 24, 12, fill: rgb("#d0d0d0"))
  for k in range(0, 5) { seg(462 + k * 5, 492, 468 + k * 5, 480, col: white, w: 1.4pt) }
  txt(490, 486, "储能替代可调度机组", size: 7.8pt, fill: ink, anchor: "west")
  seg(460, 512, 484, 512, col: rgb("#1f3864"), w: 2.8pt)
  txt(490, 512, "总需求", size: 7.8pt, fill: ink, anchor: "west")
})
