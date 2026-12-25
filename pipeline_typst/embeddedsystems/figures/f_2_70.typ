// 图 2.70 事件驱动仿真中的脉冲（5 ns）时序图
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 460 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 460, wcm: 14)
  bg()
  // 坐标映射：t=0..85 映射 x=105..650
  let X(t) = 105 + t * 6.4
  let wave(y, segs) = {
    let pts = ()
    for s in segs {
      let (t0, t1, hi) = s
      let yy = if hi { y - 26 } else { y }
      if pts.len() > 0 { pts.push((X(t0), yy)) } else { pts.push((X(t0), yy)) }
      pts.push((X(t1), yy))
    }
    pl(pts, lw: 0.9)
  }
  let hdots(t) = ln(X(t), 70, X(t), 200, stroke: rgb("#c8c8c8"), lw: 0.5, dash: (3pt, 3pt))
  // —— 上图：c 单信号 ——
  txt(45, 118, [c], px: 22, style: "italic")
  // c 波形：低到 25，高 25-30，低至 65，高 65-70，低
  wave(150, ((0, 25, false), (25, 30, true), (30, 65, false), (65, 70, true), (70, 85, false)))
  pl(((X(25), 138), (X(30), 138)), lw: 0.7)
  arr(400, 110, 380, 140, lw: 0.7, scale: 0.3, dash: (2pt, 2pt))
  txt(520, 98, [Pulse of 5 ns], px: 19)
  ln(75, 164, 662, 164, lw: 0.8)
  arr(660, 164, 676, 164, lw: 0.8, scale: 0.3)
  txt(665, 186, [t [ns]], px: 19, style: "italic")
  for t in range(10, 90, step: 10) {
    ln(X(t), 160, X(t), 172, lw: 0.7)
    txt(X(t), 190, str(t), px: 18)
  }
  // —— 下图：a、b、c 三个信号 ——
  txt(45, 278, [a], px: 22, style: "italic")
  txt(45, 338, [b], px: 22, style: "italic")
  txt(45, 398, [c], px: 22, style: "italic")
  // 竖向时间网格
  for t in range(10, 90, step: 10) {
    ln(X(t), 240, X(t), 432, stroke: rgb("#c8c8c8"), lw: 0.5, dash: (3pt, 3pt))
  }
  wave(290, ((0, 20, true), (20, 65, false), (65, 85, true)))
  wave(350, ((0, 15, true), (15, 30, false), (30, 70, true), (70, 85, false)))
  wave(410, ((0, 20, false), (20, 65, true), (65, 85, false)))
  // "No pulse of 5 ns" 标注
  txt(520, 380, [No pulse of 5 ns], px: 19)
  pl(((X(32), 382), (X(40), 396)), lw: 0.7, dash: (2pt, 2pt))
  // 时间轴
  ln(75, 438, 662, 438, lw: 0.8)
  arr(660, 438, 676, 438, lw: 0.8, scale: 0.3)
  txt(665, 456, [t [ns]], px: 19, style: "italic")
  for t in range(10, 90, step: 10) {
    ln(X(t), 434, X(t), 446, lw: 0.7)
    txt(X(t), 458, str(t), px: 18)
  }
})
