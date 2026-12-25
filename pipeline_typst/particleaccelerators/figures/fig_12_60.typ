// =====================================================================
// 图 12.61  π 与 μ 沿收集通道的水平/垂直轨迹（撞击真空管或衰变时终止）
// 原图：fig_12_60.png（326×151 px，上下两面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 151, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.8pt, lang: "en")

#let panel(y0, y1, label, vert) = {
  let x0 = 20
  let x1 = 320
  let cy = (y0 + y1) / 2
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  ln((x0, cy), (x1, cy), stroke: st(ink, 0.4pt, dash: "dashed"))
  // 孔径：前 9 m 0.3 m，后 32 m 0.5 m
  let X(s) = x0 + s / 41 * (x1 - x0)
  curve(((X(0), cy - 8), (X(9), cy - 8), (X(12), cy - 14), (X(41), cy - 14)), stroke: st(ink, 0.6pt))
  curve(((X(0), cy + 8), (X(9), cy + 8), (X(12), cy + 14), (X(41), cy + 14)), stroke: st(ink, 0.6pt))
  // 红色 π 轨迹（较早终止）与蓝色 μ 轨迹
  for i in range(0, 14) {
    let col = if calc.even(i) { rgb("#c02020") } else { rgb("#1f4fa8") }
    let amp = (calc.rem(i, 7) - 3) * 1.6
    let s_end = if calc.even(i) { 10 + calc.rem(i * 3, 20) } else { 41 }
    let pts = ()
    for j in range(0, 30) {
      let s = s_end * j / 29
      let y = cy + amp * (if vert { calc.sin(s * 0.55) } else { calc.cos(s * 0.5) }) * 0.75 + 0.6 * amp * s / 41
      pts.push((X(s), y))
    }
    curve(pts, stroke: st(col, 0.45pt))
  }
  txt(x0 + 3, y0 + 8, label, size: 5pt, anchor: "left")
}

#context canvas({
  rect(0, 0, 326, 151, fill: white, stroke: none)
  panel(10, 70, [水平], false)
  panel(82, 142, [垂直], true)
  txt(8, 44, [Y (m)], size: 4.8pt, angle: -90deg)
  txt(8, 116, [Z (m)], size: 4.8pt, angle: -90deg)
  txt(170, 148, [s (m)], size: 5.2pt)
})
