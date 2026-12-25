// =====================================================================
// 图 13.19  沿参考轴与沿 Z=2 cm 出射轨迹的 B_Z(s)：
//            BEND 与 DIPOLE 两磁铁的曲线在该尺度下重合（入口 EFB 有超调）
// 原图：fig_13_31.png（213×145 px，zpop 输出）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 145, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 145, fill: white, stroke: none)
  let x0 = 28
  let x1 = 208
  let y0 = 12
  let y1 = 122
  let X(s) = x0 + s / 3.2 * (x1 - x0)
  let Y(b) = y1 - b / 1.8 * (y1 - y0)
  // BEND 与 DIPOLE 的 B_Z(s)：平顶 + 入口/出口边缘场，参考轴和 Z=2cm 轨迹
  let prof = ((0.0, 0), (0.08, 0.02), (0.16, 0.28), (0.24, 1.18), (0.32, 1.05), (0.40, 0.98), (0.42, 1.42),
              (0.52, 1.38), (0.80, 1.36), (1.10, 1.38), (1.35, 1.40), (1.48, 1.36), (1.56, 0.86),
              (1.60, 0.30), (1.64, 0.05), (1.80, 0.0), (2.4, 0.0), (3.2, 0.0))
  curve(prof.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#c02020"), 0.9pt))
  let prof2 = ((0.0, 0), (0.10, 0.01), (0.18, 0.22), (0.26, 1.22), (0.34, 1.06), (0.42, 0.99), (0.44, 1.40),
               (0.54, 1.37), (0.82, 1.35), (1.12, 1.37), (1.37, 1.39), (1.50, 1.35), (1.58, 0.88),
               (1.62, 0.30), (1.66, 0.04), (1.82, 0.0), (2.4, 0.0), (3.2, 0.0))
  curve(prof2.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#1f4fa8"), 0.6pt, dash: "dashed"))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (s, l) in ((0, [0]), (0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5]), (2.0, [2.0]), (2.5, [2.5]), (3.0, [3.0])) {
    ln((X(s), y1), (X(s), y1 - 4), stroke: 0.5pt)
    txt(X(s), y1 + 9, l, size: 4.8pt)
  }
  for (b, l) in ((0, [0]), (0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5])) {
    ln((x0, Y(b)), (x0 + 4, Y(b)), stroke: 0.5pt)
    txt(x0 - 3, Y(b), l, size: 4.8pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 140, [s (m)], size: 5.5pt)
  txt(8, 67, [B_Z (T)], size: 5pt, angle: -90deg)
  txt(X(0.95), y0 + 16, [偏转磁铁 / 二极磁铁], size: 5.5pt)
  txt(X(0.42), y0 + 5, [Z = 2 cm], size: 4.8pt)
})
