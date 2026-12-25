// =====================================================================
// 图 12.32  沿扩展器线的光学函数（目标处 β_Z=100、300、500、700 m），
//            由 ZGOUBI.plt 逐步射线追踪数据的束流矩阵传输计算
// 原图：fig_12_31.png（326×228 px，2×2 四面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 228, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, lang: "en")

#let panel(x0, y0, x1, y1, bz, scale) = {
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  let X(d) = x0 + d / 700 * (x1 - x0)
  let Y(b) = y1 - b / (80 + bz * 0.09) * (y1 - y0)
  let pts = ()
  for i in range(0, 25) {
    let d = i / 24 * 700
    let b = (8 + 30 * (d / 700) * (1 + 0.4 * calc.sin(d * 0.02))) * (bz / 100) * 0.5 + 15
    pts.push((X(d), Y(b)))
  }
  curve(pts, stroke: st(rgb("#c02020"), 0.7pt))
  curve(pts.map(p => (X((p.at(0) - x0) / (x1 - x0) * 700), Y(10 + (p.at(1) - y0) / (y1 - y0) * 20))),
        stroke: st(rgb("#1f4fa8"), 0.6pt))
  txt((x0 + x1) / 2, y0 - 6, [β_Z = #bz m], size: 5pt)
  for (d, l) in ((0, [0]), (350, [350]), (700, [700])) {
    txt(X(d), y1 + 8, l, size: 4pt)
  }
}

#context canvas({
  rect(0, 0, 326, 228, fill: white, stroke: none)
  panel(24, 22, 152, 100, 100, 1.0)
  panel(192, 22, 320, 100, 300, 1.4)
  panel(24, 128, 152, 206, 500, 1.8)
  panel(192, 128, 320, 206, 700, 2.2)
  txt(8, 113, [β (m)], size: 5pt, angle: -90deg)
  txt(160, 222, [距离 (m)], size: 5pt)
})
