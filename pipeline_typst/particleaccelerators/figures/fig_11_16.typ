// =====================================================================
// 图 11.15  边缘场模型中沿闭合轨道的场 BZ(T) vs. S(m)（10–20 MeV）
// 原图：fig_11_16.png（213×149 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 149, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 149, fill: white, stroke: none)
  let x0 = 16
  let x1 = 208
  let y0 = 10
  let y1 = 141
  let X(s) = x0 + (s - 0.05) / 0.37 * (x1 - x0)
  let Y(b) = y1 - (b + 3.0) / 5.0 * (y1 - y0)

  // 5 个能量的场曲线（10 MeV 正向峰最大，20 MeV 负向谷最深）
  for j in range(0, 5) {
    let kk = 0.72 + 0.07 * j
    let amp = 2.1 / kk
    let pos_pts = ((0.06, 0.0), (0.08, 0.25), (0.10, 1.0), (0.115, amp * 0.88), (0.13, amp),
                   (0.145, amp * 0.94), (0.16, amp * 0.72), (0.18, 0.8), (0.195, 0.05), (0.21, -0.2),
                   (0.23, -0.55), (0.25, -1.2), (0.27, -amp * 0.78), (0.29, -amp), (0.31, -amp * 0.88),
                   (0.33, -amp * 0.6), (0.35, -0.8), (0.37, -0.05), (0.40, 0.0))
    curve(pos_pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(ink, 0.55pt))
  }
  // 少数虚线对比
  let d_pts = ((0.06, 0.0), (0.10, 0.7), (0.13, 1.3), (0.16, 0.8), (0.19, 0.0), (0.23, -0.5), (0.28, -1.8),
               (0.31, -2.0), (0.35, -0.8), (0.40, 0.0))
  curve(d_pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(ink, 0.5pt, dash: "dashed"))
  let d_pts2 = ((0.06, 0.0), (0.10, 0.5), (0.13, 0.9), (0.16, 0.6), (0.19, 0.0), (0.23, -0.3), (0.28, -1.2),
                (0.31, -1.3), (0.35, -0.5), (0.40, 0.0))
  curve(d_pts2.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(ink, 0.5pt, dash: "dashed"))

  // 零线
  ln((x0, Y(0)), (x1, Y(0)), stroke: st(rgb("#666666"), 0.5pt))
  // 轴框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 0.7pt)
  for (s, l) in ((0.1, [0.1]), (0.15, [0.15]), (0.2, [0.2]), (0.25, [0.25]), (0.3, [0.3]), (0.35, [0.35])) {
    ln((X(s), y1), (X(s), y1 - 4), stroke: 0.5pt)
    txt(X(s), y1 + 9, l, size: 5pt)
  }
  for b in (-3, -2, -1, 0, 1, 2) {
    ln((x0, Y(b)), (x0 + 4, Y(b)), stroke: 0.5pt)
    txt(x0 - 2, Y(b), str(b), size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 6, [BZ (T) 随 S (m) 变化], size: 5.5pt)
  txt(X(0.115), Y(1.2), [10 MeV], size: 5.5pt)
  txt(X(0.27), Y(-1.6), [20 MeV], size: 5.5pt)
  txt(11, (y0 + y1) / 2, [BZ (T)], size: 5pt, angle: -90deg)
})
