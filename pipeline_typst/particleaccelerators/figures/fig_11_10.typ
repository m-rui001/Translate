// =====================================================================
// 图 11.11  平均能量损失（左轴）与能量扩散（右轴）随 aγ 的变化
// 原图：fig_11_10.png（1063×490 px）
// 实线：式 (11.6)/(11.7) 理论；倒三角：Monte Carlo SR 跟踪。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1063, 490, wcm: 15)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let tri(cx, cy, r, col) = {
  pl(((cx - r, cy - r * 0.8), (cx + r, cy - r * 0.8), (cx, cy + r * 0.9)), stroke: st(col, 0.9pt), close: true)
}

#context canvas({
  rect(0, 0, 1063, 490, fill: white, stroke: none)
  let x0 = 102
  let x1 = 958
  let y0 = 82
  let y1 = 396
  let ag = 17.5
  let bg = 48.0
  let X(a) = x0 + (a - ag) / (bg - ag) * (x1 - x0)
  let YL(v) = y1 - v / 105 * (y1 - y0)
  let YR(v) = y1 - v / 6.0 * (y1 - y0)

  // 左轴刻度（ΔE_av [MeV]，0–100）
  for i in range(0, 6) {
    let v = i * 20
    ln((x0, YL(v)), (x0 + 10, YL(v)), stroke: 1pt)
    txt(x0 - 12, YL(v), str(v), size: 12pt, anchor: "right")
  }
  // 右轴刻度（σ_E [MeV]，0–6）
  for i in range(0, 7) {
    let v = i
    ln((x1, YR(v)), (x1 - 10, YR(v)), stroke: 1pt)
    txt(x1 + 12, YR(v), str(v), size: 12pt, anchor: "left")
  }
  // 下轴 aγ
  for i in range(0, 6) {
    let a = 20 + i * 5
    ln((X(a), y1), (X(a), y1 + 9), stroke: 1pt)
    txt(X(a), y1 + 25, str(a), size: 11pt)
  }
  // 上轴 E [GeV]（aγ = E / 0.4405）
  for i in range(0, 8) {
    let e = 8 + i * 2
    let a = e / 0.4405
    if a < bg {
      ln((X(a), y0), (X(a), y0 - 9), stroke: 1pt)
      txt(X(a), y0 - 24, str(e), size: 10pt)
    }
  }

  // 红色理论实线（式 11.6）
  curve((
    (X(18), YL(12)), (X(21), YL(16.5)), (X(24), YL(19.5)), (X(27), YL(21)),
    (X(30), YL(22)), (X(33), YL(22.2)), (X(36), YL(23)), (X(39), YL(27)),
    (X(42), YL(36)), (X(45), YL(58)), (X(48), YL(98)),
  ), stroke: st(rgb("#d0342c"), 1.3pt))
  // 红色 Ray-tracing 倒三角
  for (a, v) in ((18, 13), (21, 17), (24, 20), (27, 21), (30, 22), (33, 22), (36, 23), (39, 25), (42, 36), (45, 60), (48, 100)) {
    tri(X(a), YL(v), 7, rgb("#d0342c"))
  }

  // 蓝色理论实线（式 11.7）
  curve((
    (X(18), YR(0.45)), (X(21), YR(0.72)), (X(24), YR(0.95)), (X(27), YR(1.10)),
    (X(30), YR(1.20)), (X(33), YR(1.22)), (X(36), YR(1.20)), (X(39), YR(1.35)),
    (X(42), YR(2.0)), (X(45), YR(3.0)), (X(48), YR(4.6)),
  ), stroke: st(rgb("#2a4da8"), 1.3pt))
  // 蓝色 Ray-tracing 倒三角
  for (a, v) in ((18, 0.0), (21, 0.3), (24, 0.6), (27, 0.85), (30, 1.05), (33, 1.08), (36, 1.0), (39, 1.08), (42, 1.75), (45, 2.7), (48, 4.1)) {
    tri(X(a), YR(v), 7, rgb("#2a4da8"))
  }

  // 图例
  ln((X(28.5), YL(97)), (X(31.8), YL(97)), stroke: st(rgb("#d0342c"), 1.3pt))
  txt(X(32.2), YL(97), [ΔE, theor.], size: 11pt, anchor: "left")
  tri(X(30.1), YL(86), 7, rgb("#d0342c"))
  txt(X(32.2), YL(86), [射线追踪], size: 11pt, anchor: "left")
  ln((X(28.5), YL(74)), (X(31.8), YL(74)), stroke: st(rgb("#2a4da8"), 1.3pt))
  txt(X(32.2), YL(74), [σ_E, theor.], size: 11pt, anchor: "left")
  tri(X(30.1), YL(63), 7, rgb("#2a4da8"))
  txt(X(32.2), YL(63), [射线追踪], size: 11pt, anchor: "left")

  // 轴框与标题
  rect(x0, y0, x1, y1, fill: none, stroke: 1.1pt)
  txt((x0 + x1) / 2, 28, [E [GeV]], size: 13pt)
  txt((x0 + x1) / 2, 452, [aγ], size: 15pt)
  txt(22, (y0 + y1) / 2, [ΔE_av . [MeV]], size: 13pt, angle: -90deg)
  txt(1036, (y0 + y1) / 2, [σ_E [MeV]], size: 13pt, angle: -90deg)
})
