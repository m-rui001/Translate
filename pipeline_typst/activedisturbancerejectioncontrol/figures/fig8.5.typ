// =====================================================================
// 图 8.5 —— 连续时间与离散时间控制器增益 k^CT / k^DT 之比随 ω_CL·T_s 的变化
// 原图：figures/fig8.5.png（1244×690）
// 三条曲线：N=2 的 k1（深蓝实线）、N=2 的 k2（浅蓝实线）、N=1 的 k1（绿虚线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1244
#let kit = kit(1244, 690, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 690 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgrid = rgb("#9a9a9a")
#let cgrid2 = rgb("#c8c8c8")
#let cdark = rgb("#1f4e9c")
#let clight = rgb("#7fb3d9")
#let cgreen = rgb("#2e8b3a")

// 对数横坐标：指数 e ∈ [-3,0] -> 像素
#let X(e) = 65 + (e + 3) * 378.3
// 纵坐标：1..2 -> 560..40（520 px/单位）
#let Y(v) = 560 - (v - 1) * 520

#context canvas({
  draw.rect(P(0, 0), P(W, 690), fill: white, stroke: none)

  // 网格：横向 1.0..2.0（0.2 间隔）
  for k in range(6) {
    let yy = Y(1 + 0.2 * k)
    ln((65, yy), (1200, yy), stroke: st(cgrid2, 0.8pt))
  }
  // 网格：纵向主刻度与次刻度（对数）
  for e in range(-3, 1) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let ee = e + calc.log(m, base: 10)
      if ee <= 0.0001 {
        let xg = X(ee)
        ln((xg, 40), (xg, 560), stroke: st(if m == 1 { cgrid } else { cgrid2 }, if m == 1 { 0.9pt } else { 0.7pt }))
      }
    }
  }
  // 轴
  ln((65, 15), (65, 560), stroke: st(caxis, 0.9pt))
  ln((65, 560), (1200, 560), stroke: st(caxis, 0.9pt))
  // x 轴刻度标签
  for e in range(-3, 1) {
    draw.content(P(X(e), 585), text(size: 10pt, fill: ink)[10#super[#e]])
  }
  // y 轴刻度标签
  let ylabs = ("1", "1.2", "1.4", "1.6", "1.8", "2")
  for k in range(6) {
    let yy = Y(1 + 0.2 * k)
    ln((65, yy), (56, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(52, yy + 1), anchor: "east", text(size: 10pt, fill: ink, ylabs.at(k)))
  }
  txt(630, 645, [$ω_("CL") dot T_("S")$], size: 11pt)

  // 三条曲线：u = 10^e ∈ [1e-3, 1]
  let curves = (
    (cdark, 1.73, 1.46), // N=2, k1
    (clight, 1.42, 1.40), // N=2, k2
  )
  for (col, a, p) in curves {
    let pts = ()
    for m in range(0, 121) {
      let e = -3 + m * 3 / 120
      let uu = calc.pow(10, e)
      let v = 1 + a * calc.pow(uu, p)
      if v <= 2.02 { pts.push((X(e), Y(calc.min(v, 2.02)))) }
    }
    pl(pts, stroke: st(col, 2.2pt))
  }
  // 绿色虚线：N=1, k1
  let gp = ()
  for m in range(0, 121) {
    let e = -3 + m * 3 / 120
    let uu = calc.pow(10, e)
    let v = 1 + 0.63 * calc.pow(uu, 1.32)
    if v <= 2.02 { gp.push((X(e), Y(v))) }
  }
  pl(gp, stroke: st(cgreen, 2.2pt, dash: (5pt, 3.5pt)))

  // 图例（左上）
  ln((125, 80), (222, 80), stroke: st(cdark, 2.2pt))
  draw.content(P(238, 80), anchor: "west", text(size: 11pt, fill: ink)[$N = 2: k_1^"CT" slash k_1^"DT"$])
  ln((125, 150), (222, 150), stroke: st(clight, 2.2pt))
  draw.content(P(238, 150), anchor: "west", text(size: 11pt, fill: ink)[$N = 2: k_2^"CT" slash k_2^"DT"$])
  ln((125, 222), (222, 222), stroke: st(cgreen, 2.2pt, dash: (5pt, 3.5pt)))
  draw.content(P(238, 222), anchor: "west", text(size: 11pt, fill: ink)[$N = 1: k_1^"CT" slash k_1^"DT"$])
})
