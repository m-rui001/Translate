// 图 3.55 不同重建滤波器的连续输出与采样阶梯对比
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 552 / 695, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(695, 552, wcm: 14)
  bg()
  let x0 = 60
  let x1 = 650
  let y0 = 30
  let y1 = 510
  let X(t) = x0 + t / 8 * (x1 - x0)
  let Y(v) = y0 + (1.5 - v) / 3 * (y1 - y0)
  for k in range(9) {
    ln(X(k), y0, X(k), y1, stroke: rgb("#dddddd"), lw: 0.6)
    txt(X(k), y1 + 22, str(k), px: 17)
  }
  for k in range(7) {
    let v = -1.5 + k * 0.5
    ln(x0, Y(v), x1, Y(v), stroke: rgb("#dddddd"), lw: 0.6)
    txt(x0 - 20, Y(v), if k == 0 or k == 6 { str(v) } else { "" }, px: 15)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: ink, lw: 0.8)
  // 红色阶梯
  let i = 0
  while i < 16 {
    let t0 = i * 0.5
    let t1 = calc.min(8, t0 + 0.5)
    let v = 1.3 * calc.sin(t0 * PI / 4.1)
    pl(((X(t0), Y(v)), (X(t1), Y(v))), stroke: red, lw: 0.9)
    if i > 0 {
      let vp = 1.3 * calc.sin((t0 - 0.5) * PI / 4.1)
      ln(X(t0), Y(vp), X(t0), Y(v), stroke: red, lw: 0.9)
    }
    i += 1
  }
  // 三条平滑重建曲线：绿色、青色、蓝色
  for (col, amp, ph) in ((rgb("#2ca02c"), 0.12, 1.0), (rgb("#17a2b8"), 0.18, 2.0), (rgb("#2b5fb0"), 0.08, 0.5)) {
    let pts = ()
    for j in range(81) {
      let t = j / 80 * 8
      let v = 1.28 * calc.sin(t * PI / 4.1) + amp * calc.sin(t * 3.5 + ph)
      pts.push((X(t), Y(v)))
    }
    curve(pts, stroke: col, lw: 0.85)
  }
})
