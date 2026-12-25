// 图 15.2 滤波器基本激励信号：(左) 冲激 δ(t)；(右) 阶跃 u(t)
#import "./_kit.typ": *
#fig(690, 108, 12.0, u => {
  let bc = rgb("#1f4e9c")
  // 左：δ(t)
  let ax = 70.0
  let ay = 82.0
  arr(u, (ax, ay), (300, ay), t: 0.9pt)
  arr(u, (ax, ay), (ax, 24), t: 0.9pt)
  txt(u, ax, 14, "$v(t)$ [V]", size: 8pt)
  txt(u, 306, ay, "$t$ [秒]", size: 8pt, anchor: "left")
  txt(u, ax - 12, 30, "1", size: 7pt)
  arr(u, (ax, ay), (ax, 30), col: bc, t: 1.6pt, scale: 0.5)
  txt(u, ax + 12, 36, "$delta(t)$", size: 8pt, fill: bc, anchor: "left")
  // 右：u(t)
  let bx = 420.0
  arr(u, (bx, ay), (660, ay), t: 0.9pt)
  arr(u, (bx, ay), (bx, 24), t: 0.9pt)
  txt(u, bx, 14, "$v(t)$ [V]", size: 8pt)
  txt(u, 666, ay, "$t$ [秒]", size: 8pt, anchor: "left")
  txt(u, bx - 12, 40, "1", size: 7pt)
  pl(u, ((bx, ay), (bx, 44), (652, 44)), stroke: 1.6pt + bc)
  txt(u, 600, 34, "$u(t)$", size: 8pt, fill: bc)
})
