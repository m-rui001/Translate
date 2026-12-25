// =====================================================================
// 图 12.81  3 段维恩滤波器出口：水平相空间（上）与自旋角直方图（中、下），
//            6D 束，βγε_Y=βγε_Z=10π μm，高斯横向密度
// 原图：fig_12_78.png（213×438 px，上下三个面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 438, wcm: 8.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 438, fill: white, stroke: none)
  // ---- 上：水平相空间散点 ----
  let x0 = 30
  let x1 = 206
  let y0 = 18
  let y1 = 148
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  ln((cx, y0), (cx, y1), stroke: st(ink, 0.3pt, dash: "dashed"))
  ln((x0, cy), (x1, cy), stroke: st(ink, 0.3pt, dash: "dashed"))
  for i in range(0, 600) {
    let a = i * 2.399963
    let r = calc.sqrt((i + 0.5) / 600)
    let px = cx + 68 * r * calc.cos(a)
    let py = cy - 48 * r * calc.sin(a) - 0.35 * 68 * r * calc.cos(a)
    circle(px, py, 0.8, fill: rgb("#333333"), stroke: none)
  }
  txt(cx, 10, [水平相空间], size: 6pt)

  // ---- 中：自旋角直方图（高斯，中心 30°）----
  let mx0 = 30
  let mx1 = 206
  let my0 = 176
  let my1 = 300
  let MX(a) = mx0 + (a - 20) / 20 * (mx1 - mx0)
  let MY(v) = my1 - v * (my1 - my0)
  rect(mx0, my0, mx1, my1, fill: none, stroke: 0.6pt)
  let g = ()
  for i in range(0, 41) {
    let a = 20 + i * 20 / 40
    let val = 0.85 * calc.exp(-((a - 30) * (a - 30)) / (2 * 1.25 * 1.25))
    g.push((MX(a), MY(val)))
  }
  curve(g, stroke: st(rgb("#c02020"), 0.9pt))
  txt((mx0 + mx1) / 2, 168, [自旋角 (deg.)], size: 6pt)
  for (a, l) in ((20, [20]), (30, [30]), (40, [40])) {
    txt(MX(a), my1 + 9, l, size: 5pt)
  }

  // ---- 下：自旋角直方图（较宽/平顶）----
  let bx0 = 30
  let bx1 = 206
  let by0 = 332
  let by1 = 420
  let BX(a) = bx0 + (a - 20) / 20 * (bx1 - bx0)
  let BY(v) = by1 - v * (by1 - by0)
  rect(bx0, by0, bx1, by1, fill: none, stroke: 0.6pt)
  let g2 = ()
  for i in range(0, 41) {
    let a = 20 + i * 20 / 40
    let val = 0.55 * calc.exp(-((a - 30) * (a - 30)) / (2 * 2.6 * 2.6))
    g2.push((BX(a), BY(val)))
  }
  curve(g2, stroke: st(rgb("#1f4fa8"), 0.9pt))
  txt((bx0 + bx1) / 2, 324, [自旋角 (deg.)], size: 6pt)
  for (a, l) in ((20, [20]), (30, [30]), (40, [40])) {
    txt(BX(a), by1 + 9, l, size: 5pt)
  }
})
