// 图 3.52 连续正弦信号与采样保持阶梯波形
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 547 / 689, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(689, 547, wcm: 14)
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
    txt(x0 - 20, Y(v), if k == 0 or k == 6 { str(v) } else { "" }, px: 15)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: ink, lw: 0.8)
  // 蓝色平滑曲线
  let pts = ()
  for i in range(101) {
    let t = i / 100 * 8
    let v = 1.3 * calc.sin(t * PI / 4.1)
    pts.push((X(t), Y(v)))
  }
  curve(pts, stroke: rgb("#2b5fb0"), lw: 1.1)
  // 红色采样保持阶梯（每 0.5 采样）
  let i = 0
  while i < 17 {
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
