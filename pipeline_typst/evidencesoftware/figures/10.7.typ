// =====================================================================
// 图 10.7 —— Cohen's d 的可视化
// 原图：figures/10.7.png（1405×687，裁去上方正文，只保留四幅正态曲线）
// 四幅并排：左二组均值不同、标准差相同（d=0.5 与 d=1）；右二组均值
// 与标准差均不同（d=0.5 与 d=1）。红线为总体 1，青线为总体 2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 1405
#let H = 452
#let oy = 232
#let wcm = 16.4
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(20), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00e8f0")
  let axis-gray = rgb("#999999")
  // 单幅：xmin..xmax，轴范围 [xl, xr] 像素，刻度值列表，两正态参数
  let panel(xl, xr, xmin, xmax, ticks, mu1, s1, mu2, s2, dlabel, dpos) = {
    let X(v) = xl + (v - xmin) / (xmax - xmin) * (xr - xl)
    let base = 400
    let top = 36
    // 轴与刻度
    draw.line(P(xl, base), P(xr, base), stroke: st(c: axis-gray, w: 2.0))
    for tk in ticks {
      let xp = X(tk)
      draw.line(P(xp, base), P(xp, base + 8), stroke: st(c: axis-gray, w: 2.0))
      txt(xp, base + 26, str(tk), px: 22, c: axis-gray)
    }
    // 正态曲线
    let pts1 = ()
    let pts2 = ()
    for i in range(121) {
      let v = xmin + i / 120 * (xmax - xmin)
      let y1 = base - 320 * calc.exp(-0.5 * calc.pow((v - mu1) / s1, 2))
      let y2 = base - 320 * calc.exp(-0.5 * calc.pow((v - mu2) / s2, 2))
      pts1.push((X(v), y1))
      pts2.push((X(v), y2))
    }
    line(pts1, c: red, w: 2.4)
    line(pts2, c: cyan, w: 2.4)
    txt(dpos, 362, dlabel, px: 34)
  }

  panel(22, 340, 0, 5, (0, 1, 2, 3, 4, 5), 2.38, 0.62, 2.82, 0.62, [d=0.5], 145)
  panel(385, 688, 0, 6, (0, 1, 2, 3, 4, 5, 6), 2.20, 0.66, 3.05, 0.66, [d=1], 500)
  panel(745, 1050, 0, 5, (0, 1, 2, 3, 4, 5), 2.18, 0.75, 2.72, 0.48, [d=0.5], 905)
  panel(1100, 1398, 0, 6, (0, 1, 2, 3, 4, 5, 6), 2.12, 0.42, 3.55, 0.62, [d=1], 1210)
})
