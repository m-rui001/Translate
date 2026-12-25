// ============================================================
// 图 16.7：48 小时电力调度平衡示意（可调度、可再生能源、弃电与总需求）
// 原图 877×551 px；面积图 + 虚线弃电区 + 总需求曲线
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 10.05cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 877
#let H = 551

#canvas(length: 16cm / 877, {
  rect(0, 0, W, H, fill: white)
  let x0 = 110.0
  let x1 = 836.0
  let y0 = 430.0
  let y1 = 38.0
  let ky = (y0 - y1) / 120.0
  let X(h) = x0 + h * (x1 - x0) / 48.0
  let Y(v) = y0 - v * ky
  // y 轴 0–120，每 20
  for v in (0, 20, 40, 60, 80, 100, 120) {
    let y = Y(v)
    seg(x0, y, x1, y, col: rgb("#e8e8e8"), w: 0.5pt)
    txt(x0 - 10, y, str(v), size: 7.8pt, fill: ink, anchor: "east")
  }
  rtxt(42, 230, "吉瓦", size: 10pt, fill: ink)
  seg(x0, y0, x1, y0, col: rgb("#bfbfbf"), w: 0.8pt)
  for h in (0, 8, 16, 24, 32, 40, 48) {
    txt(X(h), y0 + 18, str(h) + "h", size: 8.5pt, fill: ink)
  }
  // 24h 分隔线
  seg(X(24), y1, X(24), y0, col: rgb("#8c8c8c"), w: 0.9pt)

  // 关键曲线（每 2 小时一采样点）
  let dpts = (43, 41, 39, 39, 44, 40, 38, 40, 38, 28, 25, 26, 30, 38, 46, 55, 64, 67, 60, 55, 50, 44, 41, 41, 41, 41, 42, 42, 44, 46, 45, 37, 32, 28, 27, 26, 30, 38, 45, 52, 62, 64, 60, 58, 52, 44)
  let npts = (82, 80, 76, 76, 78, 85, 92, 100, 108, 108, 102, 96, 93, 90, 90, 95, 96, 91, 86, 84, 82, 80, 79, 80, 82, 82, 85, 88, 92, 94, 96, 92, 90, 91, 93, 96, 99, 96, 92, 88, 86, 92, 98, 99, 94, 88, 86, 85, 84)
  let capts = (82, 80, 76, 76, 78, 85, 92, 103, 110, 110, 104, 98, 95, 92, 92, 96, 97, 92, 87, 85, 83, 81, 80, 81, 82, 82, 86, 90, 94, 97, 99, 95, 93, 95, 98, 100, 101, 97, 93, 89, 87, 92, 98, 99, 94, 88, 86, 85, 84)
  let tpts = (82, 80, 77, 76, 78, 84, 91, 96, 94, 90, 88, 88, 90, 93, 95, 92, 88, 86, 83, 81, 80, 79, 80, 82, 82, 81, 80, 83, 88, 92, 94, 91, 88, 88, 90, 93, 96, 98, 94, 89, 86, 90, 96, 99, 94, 88, 86, 85, 84)

  let area_poly(hi, lo, col) = {
    let pts = ()
    for i in range(hi.len()) { pts.push((X(i * 48.0 / (hi.len() - 1)), Y(hi.at(i)))) }
    if lo != none {
      for j in range(lo.len()) { let i = lo.len() - 1 - j; pts.push((X(i * 48.0 / (lo.len() - 1)), Y(lo.at(i)))) }
    } else {
      pts.push((X(48), Y(0)))
      pts.push((X(0), Y(0)))
    }
    let c = pts.map(p => (p.at(0), -p.at(1)))
    draw.line(..c, close: true, fill: col, stroke: (paint: rgb("#3a3a3a"), thickness: 0.5pt))
  }
  // 可调度（浅灰，底部）
  area_poly(dpts, none, rgb("#e0e0e0"))
  // 非可调度可再生（绿色，叠加在可调度之上）
  area_poly(npts, dpts, rgb("#00a651"))
  // 弃电（绿色点阵，叠加在上边界之上）
  area_poly(capts, npts, rgb("#26b46a"))
  for i in (0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 32, 34, 36, 38, 40, 42, 44, 46, 48) {
    let x = X(i)
    let ylo = Y(npts.at(i))
    let yhi = Y(capts.at(i))
    if yhi < ylo - 2 {
      for k in range(0, 8) {
        let xx = X(i) + (calc.rem(k, 2)) * 6
        let yy = yhi + 4 + k * (ylo - yhi - 6) / 7.0
        if yy > yhi and yy < ylo { circ(xx, yy, 2.2, fill: white) }
      }
    }
  }
  // 总需求曲线（深蓝粗线）
  let tp = ()
  for i in range(tpts.len()) { tp.push((X(i * 48.0 / (tpts.len() - 1)), Y(tpts.at(i)))) }
  pline(tp, col: rgb("#1f3864"), w: 2.6pt)

  // 图例（两行）
  rect(118, 488, 22, 12, fill: rgb("#e0e0e0"))
  txt(146, 494, "可调度机组", size: 8pt, fill: ink, anchor: "west")
  rect(446, 488, 22, 12, fill: rgb("#00a651"))
  txt(474, 494, "不可调度可再生能源", size: 8pt, fill: ink, anchor: "west")
  rect(118, 516, 22, 12, fill: rgb("#26b46a"))
  for k in range(0, 4) { circ(121 + k * 5, 522, 1.8, fill: white) }
  txt(146, 522, "不可调度机组弃电", size: 8pt, fill: ink, anchor: "west")
  seg(446, 522, 470, 522, col: rgb("#1f3864"), w: 2.6pt)
  txt(474, 522, "总需求", size: 8pt, fill: ink, anchor: "west")
})
