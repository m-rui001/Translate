// 图 3.56 平滑重建与采样保持输出对比
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 683 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 683, wcm: 14)
  bg()
  let x0 = 60
  let x1 = 650
  let y0 = 30
  let y1 = 500
  let X(t) = x0 + t / 8 * (x1 - x0)
  let Y(v) = y0 + (1.5 - v) / 3 * (y1 - y0)
  for k in range(9) {
    ln(X(k), y0, X(k), y1, stroke: rgb("#dddddd"), lw: 0.6)
    txt(X(k), y1 + 22, str(k), px: 17)
  }
  for k in range(7) {
    let v = -1.5 + k * 0.5
    ln(x0, Y(v), x1, Y(v), stroke: rgb("#dddddd"), lw: 0.6)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: ink, lw: 0.8)
  // 蓝色平滑曲线
  let pts = ()
  for j in range(101) {
    let t = j / 100 * 8
    let v = 1.3 * calc.sin(t * PI / 4.1)
    pts.push((X(t), Y(v)))
  }
  curve(pts, stroke: rgb("#2b5fb0"), lw: 1.1)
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
})
