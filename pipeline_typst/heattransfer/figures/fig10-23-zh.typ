// =====================================================================
// 图 10.23 —— 水蒸气的总发射率 ε 随温度 T 的变化（不同 pL 值）
// 原图：figures/fig10-23-zh.png（1400×2074）
// 说明：纵轴为对数刻度（约 0.001–1），横轴 500–3000 K；曲线族按
//       pL（bar·cm，0.01–3000）标值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1400
#let H = 2074
#let wcm = 11.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let blue = rgb("#1f2e9c")
#let X0 = 135.0
#let X1 = 1330.0
#let Y0 = 50.0
#let Y1 = 1780.0
#let px(T) = X0 + (T - 500) / 2500 * (X1 - X0)
#let py(v) = Y1 - (calc.log(v, base: 10) - calc.log(0.0008, base: 10)) / (calc.log(1.0, base: 10) - calc.log(0.0008, base: 10)) * (Y1 - Y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  rect(X0, Y0, X1, Y1, stroke: st(ink, 1.2pt))
  for (T, lab) in ((500, [500]), (1000, [1000]), (1500, [1500]), (2000, [2000]), (2500, [2500]), (3000, [3000])) {
    pl(((px(T), Y1), (px(T), Y1 + 14)), stroke: st(ink, 1.0pt))
    txt(px(T), Y1 + 34, lab, size: 6.8pt)
  }
  for (v, lab) in ((0.001, [0.001]), (0.002, [0.002]), (0.005, [0.005]), (0.01, [0.01]),
    (0.02, [0.02]), (0.05, [0.05]), (0.1, [0.1]), (0.2, [0.2]), (0.5, [0.5]), (1.0, [1])) {
    let y = py(v)
    pl(((X0, y), (X0 + 14, y)), stroke: st(ink, 1.0pt))
    txt(X0 - 12, y, lab, size: 6.6pt, anchor: "east")
  }
  txt(40, (Y0 + Y1) / 2, rotate(-90deg, reflow: true)[总发射率，$epsilon$], size: 7.8pt)
  txt((X0 + X1) / 2, 1900, [温度 T（K）], size: 8.2pt)

  // 曲线族：30 条曲线，pL 由 3000 到 0.01 bar·cm
  let vals = (3000, 1137, 596, 312, 163, 118, 85.6, 61.9, 44.8, 32.4, 23.5, 17.0, 12.3,
    8.90, 6.44, 4.66, 3.37, 2.44, 1.77, 1.28, 0.925, 0.669, 0.485, 0.351, 0.254,
    0.184, 0.133, 0.0962, 0.0696, 0.0504, 0.0365, 0.0264, 0.0191, 0.0138, 0.01)
  for (i, pv) in vals.enumerate() {
    let top = calc.min(1.0, 0.0023 * calc.pow(pv / 0.01, 0.42))
    let pts = ()
    for j in range(0, 42) {
      let T = 500 + j * 61
      let f = top * (1 - 0.85 * calc.exp(-(T - 500) / 450)) * calc.pow(T / 500, -0.55)
      let vv = calc.min(calc.max(f, 0.0007), 0.98)
      pts.push((px(T), py(vv)))
    }
    curve(pts, stroke: st(blue, 0.9pt))
  }
  // 参数标注（从右上向左下斜排）
  let labs = ([3000 bar·cm], [1137], [596], [312], [163], [118], [85.6], [61.9], [44.8],
    [32.4], [23.5], [17.0], [12.3], [8.90], [6.44], [4.66], [3.37], [2.44], [1.77],
    [1.28], [0.925], [0.669], [0.485], [0.351], [0.254], [0.184], [0.133], [0.0962],
    [0.0696], [0.0504], [0.0365], [0.0264], [0.0191], [0.0138], [0.01 bar·cm])
  for (i, lab) in labs.enumerate() {
    let yy = 95 + i * 48
    let xx = 1255 - i * 17
    txt(xx, yy, lab, size: 5.6pt, anchor: "east")
  }

  // 名称框
  rect(120, 1600, 430, 1700, fill: white, stroke: st(ink, 1.0pt))
  txt(275, 1650, [水蒸气], size: 9pt)
})
