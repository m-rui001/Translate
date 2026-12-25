// =====================================================================
// 图 10.22 —— 二氧化碳的总发射率 ε 随温度 T 的变化（不同 pL 值）
// 原图：figures/fig10-22-zh.png（1497×1256）
// 说明：双对数纵轴（0.003–0.4）、线性横轴（300–3000 K），
//       曲线族按 pL（bar·cm）标值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1497
#let H = 1256
#let wcm = 12.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let blue = rgb("#1f2e9c")
#let X0 = 140.0
#let X1 = 1390.0
#let Y0 = 55.0
#let Y1 = 1090.0
#let px(T) = X0 + (T - 300) / 2700 * (X1 - X0)
#let py(v) = Y1 - (calc.log(v, base: 10) - calc.log(0.003, base: 10)) / (calc.log(0.4, base: 10) - calc.log(0.003, base: 10)) * (Y1 - Y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框
  rect(X0, Y0, X1, Y1, stroke: st(ink, 1.2pt))
  // 横轴刻度
  for (T, lab) in ((500, [500]), (1000, [1000]), (1500, [1500]), (2000, [2000]), (2500, [2500]), (3000, [3000])) {
    pl(((px(T), Y1), (px(T), Y1 + 14)), stroke: st(ink, 1.0pt))
    txt(px(T), Y1 + 34, lab, size: 7.2pt)
  }
  // 纵轴刻度（对数）
  for (v, lab) in ((0.003, [0.003]), (0.004, [0.004]), (0.005, [0.005]), (0.007, [0.007]),
    (0.01, [0.01]), (0.02, [0.02]), (0.03, [0.03]), (0.04, [0.04]), (0.05, [0.05]),
    (0.07, [0.07]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4])) {
    let y = py(v)
    pl(((X0, y), (X0 + 14, y)), stroke: st(ink, 1.0pt))
    txt(X0 - 12, y, lab, size: 7.0pt, anchor: "east")
  }
  txt(45, (Y0 + Y1) / 2, rotate(-90deg, reflow: true)[总发射率，$epsilon$], size: 7.8pt)
  txt((X0 + X1) / 2, 1190, [温度 T（K）], size: 8.2pt)

  // 曲线族：pL 从 1000 到 0.05 bar·cm
  let pls = (1000, 423, 133, 58, 30, 15, 7.7, 3.9, 2.0, 1.0, 0.52, 0.32, 0.19, 0.12, 0.070, 0.05)
  for (i, plv) in pls.enumerate() {
    let top = 0.31 * calc.pow(plv / 1000, 0.24)
    let pts = ()
    for j in range(0, 40) {
      let T = 300 + j * 70
      // 曲线形态：先微升至 ~900K 峰，再随 T 幂律下降
      let hump = 1 + 0.12 * calc.exp(-((T - 900) / 500) * ((T - 900) / 500))
      let f = top * hump * calc.pow(T / 300, -0.82)
      let vv = calc.min(calc.max(f, 0.003), 0.39)
      pts.push((px(T), py(vv)))
    }
    curve(pts, stroke: st(blue, 0.95pt))
  }
  // 参数标注（沿曲线中后段斜向排列）
  let labels = (([1000 bar·cm], 1030, 1150), ([423], 1100, 190), ([133], 1150, 245),
    ([58], 1190, 305), ([30], 1210, 365), ([15], 1230, 420), ([7.7], 1250, 480),
    ([3.9], 1265, 535), ([2.0], 1255, 590), ([1.0], 1210, 650), ([0.52], 1180, 700),
    ([0.32], 1140, 750), ([0.19], 1080, 790), ([0.12], 1000, 830), ([0.070], 900, 870),
    ([0.05 bar·cm], 700, 920))
  for (lab, xx, yy) in labels {
    txt(xx, yy, lab, size: 6.4pt, angle: -22deg)
  }

  // 标题框
  rect(1090, 85, 1350, 160, fill: white, stroke: st(ink, 1.0pt))
  txt(1220, 122, [二氧化碳], size: 8.6pt)
})
