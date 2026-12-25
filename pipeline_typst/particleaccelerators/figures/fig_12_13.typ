// =====================================================================
// 图 12.14  多靶 π/μ 收集通道上游漏斗部分示意
// 原图：fig_12_13.png（326×252 px）：顶部为束线概要（框=四极，跨轴框=偶极），
// 下方为漏斗段到 FODO 的锥形孔径与中心轴。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 252, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 252, fill: white, stroke: none)
  // ---- 顶部概要图 ----
  let cy = 48
  ln((8, cy), (318, cy), stroke: st(ink, 0.7pt, dash: "dashed"))
  // 靶（左端红条）
  rect(10, cy - 12, 18, cy + 12, fill: rgb("#c04040"), stroke: st(ink, 0.6pt))
  txt(4, 18, [靶], size: 5pt, anchor: "left")
  // 漏斗段：上下对称的四极框（轴上方/下方）与跨轴偶极框
  let quads = ((42, 52, 1), (58, 70, -1), (76, 86, 1), (92, 104, -1), (112, 122, 1))
  for (xa, xb, sgn) in quads {
    if sgn > 0 {
      rect(xa, cy - 22, xb, cy - 10, fill: rgb("#d8d8d8"), stroke: st(ink, 0.8pt))
      rect(xa, cy + 10, xb, cy + 22, fill: rgb("#d8d8d8"), stroke: st(ink, 0.8pt))
    } else {
      rect(xa, cy - 22, xb, cy - 10, fill: rgb("#c8d8f0"), stroke: st(ink, 0.8pt))
      rect(xa, cy + 10, xb, cy + 22, fill: rgb("#c8d8f0"), stroke: st(ink, 0.8pt))
    }
  }
  // 跨轴偶极子
  for (xa, xb) in ((132, 152), (168, 188), (206, 226)) {
    rect(xa, cy - 16, xb, cy + 16, fill: rgb("#f0e0b0"), stroke: st(ink, 0.8pt))
  }
  // 下游 FODO 四极（小框）
  for i in range(0, 5) {
    let xa = 240 + i * 16
    rect(xa, cy - (if calc.even(i) { 14 } else { 10 }), xa + 8, cy + (if calc.even(i) { 14 } else { 10 }), fill: rgb("#d8d8d8"), stroke: st(ink, 0.8pt))
  }
  txt(258, 18, [FODO], size: 5.5pt)
  txt(72, 84, [漏斗], size: 5.5pt)
  // 标题与标签
  txt(16, 8, [多靶 π 介子与 μ 子收集通道], size: 5.5pt, anchor: "left")
  txt(160, cy + 36, [上游 漏斗 截面], size: 5pt)
  txt(160, cy + 94, [s (m)], size: 5.5pt)

  // ---- 下部：x(s) 锥形孔径与参考轨迹 ----
  let y0 = 160
  let y1 = 238
  let X(s) = 24 + s / 50 * 292
  let Y(v) = (y0 + y1) / 2 - v * 180
  ln((24, Y(0)), (316, Y(0)), stroke: st(ink, 0.6pt, dash: "dashed"))
  // 孔径轮廓：漏斗段 0.3 m，FODO 段 0.5 m
  let ap = ((0, 0.0), (2, 0.12), (6, 0.22), (9, 0.30), (30, 0.30), (34, 0.42), (40, 0.50), (50, 0.50))
  curve(ap.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(ink, 0.8pt))
  curve(ap.map(p => (X(p.at(0)), Y(-p.at(1)))), stroke: st(ink, 0.8pt))
  // 若干红色轨迹
  for j in range(0, 8) {
    let ang = -0.2 + j * 0.055
    let pts = ()
    for i in range(0, 20) {
      let s = i * 2.6
      let y = ang * s * 0.55 + 0.05 * calc.sin(s * 0.4 + j)
      pts.push((X(s), Y(y)))
    }
    curve(pts, stroke: st(rgb("#c03020"), 0.45pt))
  }
  ln((24, y0), (24, y1), stroke: 0.6pt)
  ln((24, y1), (316, y1), stroke: 0.6pt)
  for (s, l) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40]), (50, [50])) {
    ln((X(s), y1), (X(s), y1 + 5), stroke: 0.5pt)
    txt(X(s), y1 + 13, l, size: 4.5pt)
  }
  txt(170, 249, [s (m)], size: 5.5pt)
  txt(8, 200, [x (m)], size: 5pt, angle: -90deg)
})
