// 图 2.71 三信号（a、b、c）的 5 ns 脉冲时序
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 307 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 307, wcm: 14)
  bg()
  let X(t) = 105 + t * 6.4
  let wave(y, segs) = {
    let pts = ()
    for s in segs {
      let (t0, t1, hi) = s
      let yy = if hi { y - 26 } else { y }
      pts.push((X(t0), yy))
      pts.push((X(t1), yy))
    }
    pl(pts, lw: 0.9)
  }
  for t in range(10, 90, step: 10) {
    ln(X(t), 30, X(t), 250, stroke: rgb("#c8c8c8"), lw: 0.5, dash: (3pt, 3pt))
  }
  txt(45, 58, [a], px: 22, style: "italic")
  txt(45, 120, [b], px: 22, style: "italic")
  txt(45, 182, [c], px: 22, style: "italic")
  wave(70, ((0, 20, true), (20, 65, false), (65, 85, true)))
  wave(132, ((0, 15, true), (15, 30, false), (30, 70, true), (70, 85, false)))
  wave(194, ((0, 20, false), (20, 65, true), (65, 85, false)))
  txt(430, 140, [Pulse of 5 ns], px: 19)
  pl(((X(30), 150), (X(35), 122)), lw: 0.7, dash: (2pt, 2pt))
  arr(X(35), 126, X(36), 118, lw: 0.7, scale: 0.3)
  // 时间轴
  ln(75, 244, 662, 244, lw: 0.8)
  arr(660, 244, 676, 244, lw: 0.8, scale: 0.3)
  txt(665, 270, [t [ns]], px: 19, style: "italic")
  for t in range(10, 90, step: 10) {
    ln(X(t), 240, X(t), 252, lw: 0.7)
    txt(X(t), 272, str(t), px: 18)
  }
})
