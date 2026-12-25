// =====================================================================
// 图 12.58  沿 μ 子收集通道的光学函数（参考刚度 833.91 kG·cm，
//            300 MeV/c π），gnuplot_OPTICS.gnu 输出
// 原图：fig_12_57.png（256×159 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 159, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 159, fill: white, stroke: none)
  let x0 = 24
  let x1 = 250
  let y0 = 12
  let y1 = 128
  let SX(s) = x0 + s / 50 * (x1 - x0)
  let BY(b) = y1 - b / 120 * (y1 - y0)

  // 磁铁布局条带（底部）
  for i in range(0, 16) {
    let xa = SX(2 + i * 3)
    if calc.even(i) {
      rect(xa, y1 + 4, xa + 8, y1 + 14, fill: rgb("#c8c8c8"), stroke: st(ink, 0.5pt))
    } else {
      rect(xa, y1 - 10, xa + 8, y1, fill: rgb("#d8d8d8"), stroke: st(ink, 0.5pt))
    }
  }
  ln((x0, y1 + 18), (x1, y1 + 18), stroke: 0.5pt)

  // βx（蓝）、βy（红）、Dx（绿虚线）沿通道的周期振荡
  let bx = ((0, 20), (5, 35), (10, 28), (15, 45), (20, 38), (25, 56), (30, 42), (35, 60), (40, 48), (45, 64), (50, 52))
  let by = ((0, 30), (5, 22), (10, 40), (15, 30), (20, 48), (25, 36), (30, 58), (35, 42), (40, 66), (45, 50), (50, 70))
  let dx = ((0, 10), (5, 22), (10, 18), (15, 30), (20, 25), (25, 38), (30, 30), (35, 44), (40, 36), (45, 48), (50, 40))
  curve(bx.map(p => (SX(p.at(0)), BY(p.at(1)))), stroke: st(rgb("#1f4fa8"), 0.9pt))
  curve(by.map(p => (SX(p.at(0)), BY(p.at(1)))), stroke: st(rgb("#c02020"), 0.9pt))
  curve(dx.map(p => (SX(p.at(0)), BY(p.at(1)))), stroke: st(rgb("#2a8a3a"), 0.8pt, dash: "dashed"))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40]), (50, [50])) {
    ln((SX(s), y1), (SX(s), y1 - 4), stroke: 0.5pt)
    txt(SX(s), y1 - 13, l, size: 4.5pt)
  }
  for (b, l) in ((0, [0]), (40, [40]), (80, [80]), (120, [120])) {
    ln((x0, BY(b)), (x0 + 4, BY(b)), stroke: 0.5pt)
    txt(x0 - 3, BY(b), l, size: 4.5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 154, [s (m)], size: 5.5pt)
  txt(8, 70, [β (m), Dx], size: 5pt, angle: -90deg)
  txt(x0 + 3, y0 + 8, [Bρ = 833.91 kG·cm], size: 4.6pt, anchor: "left")
})
