// =====================================================================
// 图 12.50  点物体像的四个连续视图：从 E=0 最大尺寸压缩到最小消色差像
//            快照取自 30 帧动画（表 12.20）
// 原图：fig_12_49.png（326×288 px，2×2 四个面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 288, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#let panel(x0, y0, x1, y1, title, r, eclabels) = {
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  ln((cx, y0 + 4), (cx, y1 - 4), stroke: st(ink, 0.3pt, dash: "dashed"))
  ln((x0 + 4, cy), (x1 - 4, cy), stroke: st(ink, 0.3pt, dash: "dashed"))
  // 弥散斑点（随 E 增大而变小，色散弧形）
  for i in range(0, 220) {
    let a = i * 2.399963
    let rr = calc.sqrt((i + 0.5) / 220)
    let px = cx + r * rr * calc.cos(a) * 1.0
    let py = cy + r * rr * calc.sin(a) * 0.55 + r * 0.35 * (rr * rr) * 0.4
    circle(px, py, 0.8, fill: rgb("#333333"), stroke: none)
  }
  txt(cx, y0 - 5, title, size: 5.5pt)
  txt(x0 + 4, y0 + 10, eclabels, size: 5pt, anchor: "left")
}

#context canvas({
  rect(0, 0, 326, 288, fill: white, stroke: none)
  panel(14, 24, 158, 134, [(a) E = 0], 42, [largest])
  panel(174, 24, 318, 134, [(b)], 30, [E ≠ 0])
  panel(14, 164, 158, 274, [(c)], 18, [E, B 优化后])
  panel(174, 164, 318, 274, [(d) 极小值], 7, [消色差])
})
