// =====================================================================
// 图 11.12  每次通过弯曲平面时自旋旋转扩散（不累积）σ_φ 随 aγ 的变化
// 原图：fig_11_11.png（886×603 px）
// 绿色虚线+加号为理论，蓝色虚线+空心圆为归一化数值结果；上轴能量 E。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(886, 603, wcm: 13)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "en")

#let cross(cx, cy, r, col) = {
  ln((cx - r, cy), (cx + r, cy), stroke: st(col, 0.9pt))
  ln((cx, cy - r), (cx, cy + r), stroke: st(col, 0.9pt))
}

#context canvas({
  rect(0, 0, 886, 603, fill: white, stroke: none)
  let x0 = 108
  let x1 = 820
  let y0 = 79
  let y1 = 511
  let ag = 17.0
  let bg = 48.2
  let X(a) = x0 + (a - ag) / (bg - ag) * (x1 - x0)
  let Y(v) = y1 - v / 12.6 * (y1 - y0)

  // 刻度
  for v in (0, 2, 4, 6, 8, 10, 12) {
    let yy = Y(v)
    ln((x0, yy), (x0 + 10, yy), stroke: 1pt)
    ln((x1, yy), (x1 - 10, yy), stroke: 1pt)
    txt(x0 - 12, yy, str(v), size: 11pt, anchor: "right")
    txt(x1 + 12, yy, str(v), size: 11pt, anchor: "left")
  }
  for i in range(0, 6) {
    let a = 20 + i * 5
    ln((X(a), y1), (X(a), y1 + 10), stroke: 1pt)
    txt(X(a), y1 + 26, str(a), size: 10pt)
  }
  for i in range(0, 7) {
    let e = 8 + i * 2
    let a = e / 0.4405
    if a < bg {
      ln((X(a), y0), (X(a), y0 - 10), stroke: 1pt)
      txt(X(a), y0 - 28, str(e), size: 10pt)
    }
  }

  // 数据点（aγ, σφ）
  let data = ((18.0, 0.3), (21.0, 0.6), (24.0, 1.08), (27.0, 1.9), (30.0, 2.8), (33.0, 3.8), (36.0, 4.9), (39.0, 6.4), (42.0, 7.75), (45.0, 9.45), (48.0, 11.5))
  let pts = data.map(p => (X(p.at(0)), Y(p.at(1))))
  // Theory：绿色虚线 + 十字
  curve(pts, stroke: st(rgb("#2e9a44"), 1.1pt, dash: "dashed"))
  for p in pts { cross(p.at(0), p.at(1), 6, rgb("#2e9a44")) }
  // 归一化数值：蓝色虚线 + 空心圆
  curve(pts, stroke: st(rgb("#2a3fd0"), 1.1pt, dash: "dashed"))
  for p in pts { circle(p.at(0), p.at(1), 6, fill: white, stroke: st(rgb("#2a3fd0"), 1.0pt)) }

  // 图例
  txt(340, 44, [束流能量], size: 9.6pt)
  txt(295, 72, [理论], size: 9.6pt)
  ln((343, 72), (386, 72), stroke: st(rgb("#2e9a44"), 1.0pt, dash: "dashed"))
  cross(365, 72, 6, rgb("#2e9a44"))
  txt(292, 100, [$sigma_phi (epsilon_x=0)$, 归一化], size: 9.6pt)
  ln((343, 100), (386, 100), stroke: st(rgb("#2a3fd0"), 1.0pt, dash: "dashed"))
  circle(365, 100, 6, fill: white, stroke: st(rgb("#2a3fd0"), 1.0pt))

  // 轴框与标题
  rect(x0, y0, x1, y1, fill: none, stroke: 1.2pt)
  txt((x0 + x1) / 2, 24, [能量 [GeV]], size: 14pt)
  txt((x0 + x1) / 2, 566, [aγ], size: 13pt)
  txt(36, (y0 + y1) / 2, [σ_φ [deg.]], size: 11pt, angle: -90deg)
})
