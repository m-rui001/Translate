// =====================================================================
// 图 10.25 —— 水蒸气的压力修正因子 C 随 p_H2O·L 的变化（四个温度面板）
// 原图：figures/fig10-25-zh.png（1278×2011）
// 说明：横轴为对数刻度 p_H2O·L（10^-2–10^3 bar·cm），纵轴 C（0.5–2.0）；
//       面板分别为 500 K、1000 K、1500 K、2000 K，曲线族按 p_H2O 标值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1278
#let H = 2011
#let wcm = 10.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 12.15cm, height: 16.63cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.8pt, lang: "zh", region: "cn")

#let X0 = 120.0
#let X1 = 1230.0
#let lx(v) = X0 + (calc.log(v, base: 10) + 2) / 5 * (X1 - X0)

// 面板：y0..y1，温度标签，曲线族峰高参数
#let panel(y0, y1, tlab, p200, p60, p20, p10, p5, p2) = {
  rect(X0, y0, X1, y1, stroke: st(ink, 1.2pt))
  let py(v) = y1 - (v - 0.5) / 1.5 * (y1 - y0)
  for (v, lab) in ((0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5]), (2.0, [2.0])) {
    pl(((X0, py(v)), (X0 + 14, py(v))), stroke: st(ink, 1.0pt))
    txt(X0 - 10, py(v), lab, size: 5.8pt, anchor: "east")
  }
  // 对数次刻度
  for i in range(-2, 4) {
    for kf in (2, 3, 4, 5, 6, 7, 8, 9) {
      let xx = lx(kf * calc.pow(10, i))
      pl(((xx, y1), (xx, y1 - 7)), stroke: st(ink, 0.7pt))
    }
    let xx = lx(calc.pow(10, i))
    pl(((xx, y1), (xx, y1 - 12)), stroke: st(ink, 1.0pt))
  }
  // 温度框
  rect(X0 + 40, y0 + 20, X0 + 230, y0 + 78, fill: white, stroke: st(ink, 1.2pt), radius: 6pt)
  txt(X0 + 135, y0 + 50, tlab, size: 6.6pt)
  // 曲线族：按 p 值依次绘制
  let curves = ((200, p200, [p(H#sub[2]O) = 200 bar]), (60, p60, [60 bar]), (20, p20, [20 bar]),
    (10, p10, [10 bar]), (5, p5, [5 bar]), (2, p2, [2 bar]), (1.5, 1.15, [1.5 bar]),
    (1.0, 1.05, [1 bar]), (0.5, 0.95, [0.5 bar]), (0.3, 0.88, [0.3 bar]),
    (0.1, 0.80, [0.1 bar]), (0.05, 0.74, [0.05 bar]))
  for (i, (pv, peak, lab)) in curves.enumerate() {
    let pts = ()
    for j in range(0, 48) {
      let xlog = -2 + j * 0.13
      let xv = calc.pow(10, xlog)
      let amp = (peak - 1.0) * calc.exp(-((xlog - 0.9) * (xlog - 0.9)) / 1.6)
      let f = 1.0 + amp * (if peak < 1.0 { -1 } else { 1 }) * calc.min(1, calc.pow(xv / 0.01, 0.25))
      pts.push((lx(xv), py(calc.min(calc.max(f, 0.5), 2.0))))
    }
    curve(pts, stroke: st(ink, 0.85pt))
    // 标注位置
    if pv >= 10 {
      txt(lx(if pv == 200 { 0.15 } else { 12 }), py(1.0 + (peak - 1.0) * 0.7) - 8, lab, size: 5.2pt)
    } else if pv == 5 {
      txt(lx(8), py(1.0 + (peak - 1.0) * 0.8) - 8, lab, size: 5.2pt)
    } else if pv == 2 {
      txt(lx(12), py(1.0 + (peak - 1.0) * 0.8) - 8, lab, size: 5.2pt)
    } else if pv == 1.5 {
      txt(lx(110), py(1.0 + (peak - 1.0) * 0.5) - 25, lab, size: 5.2pt)
    } else if pv == 1.0 {
      txt(lx(400), py(1.0 + (peak - 1.0) * 0.2) - 22, lab, size: 5.2pt)
    } else if pv == 0.5 {
      txt(lx(150), py(0.93), lab, size: 5.2pt)
    } else if pv == 0.3 {
      txt(lx(120), py(0.86) + 10, lab, size: 5.2pt)
    } else if pv == 0.1 {
      txt(lx(90), py(0.78) + 16, lab, size: 5.2pt)
    } else if pv == 0.05 {
      txt(lx(2.0), py(0.70) + 10, lab, size: 5.2pt)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四个温度面板
  panel(30, 470, [500 K], 1.78, 1.55, 1.38, 1.28, 1.18, 1.10)
  panel(520, 980, [1000 K], 1.55, 1.42, 1.32, 1.24, 1.17, 1.10)
  panel(1040, 1500, [1500 K], 1.30, 1.26, 1.21, 1.17, 1.13, 1.08)
  panel(1560, 1960, [2000 K], 1.20, 1.18, 1.15, 1.13, 1.10, 1.07)

  // 纵轴总标签
  txt(30, 1000, rotate(-90deg, reflow: true)[压力修正因子 C], size: 6.8pt)

  // 横轴刻度与标签
  for (v, lab) in ((0.01, [10⁻²]), (0.1, [10⁻¹]), (1, [10⁰]), (10, [10¹]),
    (100, [10²]), (1000, [10³])) {
    txt(lx(v), 1990, lab, size: 6.2pt)
  }
  txt(680, 2005, [压力程长 p(H#sub[2]O)·L，单位 bar·cm], size: 6.8pt)
})
