// =====================================================================
// 图 11.18  Beta functions 与 dispersion functions 沿束流线（s 从 0 到 0.4）
//           曲线：βx（红）、βy（蓝）、Dx（黑），右侧纵轴为色散 Dx（m）
// 原图：fig_11_17.png（256×177 px，gnuplot 输出）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 177, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 177, fill: white, stroke: none)
  let x0 = 28
  let x1 = 228
  let y0 = 26
  let y1 = 154
  let X(s) = x0 + s / 0.4 * (x1 - x0)
  let Y(v) = y1 - v / 0.9 * (y1 - y0)
  txt(128, 6, [β 函数与色散函数], size: 5.5pt)
  txt(128, 15, [- tra?t 束流线 -], size: 4.5pt)
  // 三条函数曲线
  let bx = ()
  let by = ()
  let dx = ()
  for i in range(0, 81) {
    let s = i * 0.4 / 80
    let g1 = calc.exp(-((s - 0.265) * (s - 0.265)) / (2 * 0.062 * 0.062))
    let g2 = calc.exp(-((s - 0.118) * (s - 0.118)) / (2 * 0.05 * 0.05))
    let vx = 0.24 + 0.14 * (s / 0.4) + 0.58 * g1 - 0.17 * g2
    let vy = 0.36 - 0.18 * (s / 0.4) + 0.33 * g2 - 0.18 * g1
    let vdx = 0.08 + 0.78 * g1 - 0.01 * g2
    bx.push((X(s), Y(vx)))
    by.push((X(s), Y(vy)))
  }
  // 去掉 dx.at(0) 的临时写法：重新逐点绘制
  let dxpts = ()
  for i in range(0, 81) {
    let s = i * 0.4 / 80
    let g1 = calc.exp(-((s - 0.265) * (s - 0.265)) / (2 * 0.062 * 0.062))
    let g2 = calc.exp(-((s - 0.118) * (s - 0.118)) / (2 * 0.05 * 0.05))
    dxpts.push((X(s), Y(0.08 + 0.78 * g1 - 0.30 * g2)))
  }
  curve(bx, stroke: st(rgb("#c02020"), 0.8pt))
  curve(by, stroke: st(rgb("#1f4fa8"), 0.8pt))
  curve(dxpts, stroke: st(rgb("#111111"), 0.8pt))
  // 水平青色谱线（参考线）
  ln((x0, Y(0.62)), (x1, Y(0.62)), stroke: st(rgb("#40b0a8"), 0.5pt, dash: "dashed"))
  // 框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for s in range(0, 9) {
    let sv = s * 0.05
    ln((X(sv), y1), (X(sv), y1 - 3), stroke: 0.5pt)
    txt(X(sv), y1 + 8, if s == 8 { [0.4] } else { str(calc.round(sv, digits: 2)) }, size: 4.5pt)
  }
  for i in range(0, 10) {
    let v = i * 0.1
    ln((x0, Y(v)), (x0 + 3, Y(v)), stroke: 0.5pt)
    txt(x0 - 2, Y(v), str(calc.round(v, digits: 1)), size: 4.2pt, anchor: "right")
  }
  // 右侧色散轴（0.01 到 -0.012）
  for i in range(0, 12) {
    let dv = 0.01 - i * 0.002
    let ty = y0 + i * (y1 - y0) / 11
    ln((x1, ty), (x1 + 3, ty), stroke: 0.5pt)
    txt(x1 + 5, ty, str(dv), size: 4pt, anchor: "left")
  }
  txt((x0 + x1) / 2, 172, [s (m)], size: 5.5pt)
  txt(8, 90, [βx, βy (m)], size: 4.8pt, angle: -90deg)
  txt(248, 90, [Dx (m)], size: 4.8pt, angle: -90deg)
  // 图例
  txt(x0 + 14, y0 + 9, [βx], size: 4.8pt, fill: rgb("#c02020"), anchor: "left")
  txt(x0 + 14, y0 + 20, [βy], size: 4.8pt, fill: rgb("#1f4fa8"), anchor: "left")
  txt(x0 + 14, y0 + 31, [Dx], size: 4.8pt, fill: rgb("#111111"), anchor: "left")
})
