// =====================================================================
// 图 12.11  左：g_{pμ|pπ}(pμ)（pπ=100, 300, 500 MeV/c）；
//            右：变量变换后的 g_{θ*}(θ*)
// 原图：fig_12_10.png（326×117 px，左右两个小面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 117, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, lang: "en")

// 左面板：μ 子动量密度
#let p1 = (20, 8, 150, 100, 300)
// 复用：画两面板
#context canvas({
  rect(0, 0, 326, 117, fill: white, stroke: none)
  // ---- 左 ----
  let x0 = 22
  let x1 = 162
  let y0 = 8
  let y1 = 100
  let X(p) = x0 + p / 520 * (x1 - x0)
  let Y(v) = y1 - v / 1.05 * (y1 - y0)
  // 三个 pπ 的分布（峰值在 0.5 pπ 附近向高动量拖尾）
  for (j, ppi) in ((0, 100), (1, 300), (2, 500)) {
    let pts = ()
    for i in range(0, 25) {
      let p = i / 24 * 500
      let peak = 0.48 * ppi
      let val = 0.0
      if p <= ppi {
        val = 0.85 * calc.exp(-((p - peak) * (p - peak)) / (2 * (0.22 * ppi) * (0.22 * ppi))) * (if j == 0 { 1.0 } else if j == 1 { 0.95 } else { 0.9 })
      }
      pts.push((X(p), Y(val)))
    }
    curve(pts, stroke: st(ink, 0.7pt))
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  for (p, l) in ((0, [0]), (100, [100]), (300, [300]), (500, [500])) {
    ln((X(p), y1), (X(p), y1 - 4), stroke: 0.4pt)
    txt(X(p), y1 + 9, l, size: 4.2pt)
  }
  txt((x0 + x1) / 2, 114, [pμ (MeV/c)], size: 4.8pt)
  txt(4, 50, [g(pμ|pπ)], size: 4.4pt, angle: -90deg)
  txt(x1 - 3, y0 + 14, [500], size: 4.2pt, anchor: "right")
  txt(x1 - 3, y0 + 26, [300], size: 4.2pt, anchor: "right")
  txt(x1 - 3, y0 + 38, [100], size: 4.2pt, anchor: "right")

  // ---- 右 ----
  let rx0 = 188
  let rx1 = 322
  let ry0 = 8
  let ry1 = 100
  let TX(t) = rx0 + (t + 0.5) / 1.0 * (rx1 - rx0)
  let TY(v) = ry1 - v / 1.05 * (ry1 - ry0)
  for (j, ppi) in ((0, 100), (1, 300), (2, 500)) {
    let pts = ()
    for i in range(0, 25) {
      let t = -0.5 + i / 24
      let sig = 0.18 + 0.10 * j
      let val = 0.85 * calc.exp(-(t * t) / (2 * sig * sig)) * (1 - 0.12 * j)
      pts.push((TX(t), TY(val)))
    }
    curve(pts, stroke: st(ink, 0.7pt))
  }
  rect(rx0, ry0, rx1, ry1, fill: none, stroke: 0.5pt)
  for (t, l) in ((-0.5, [-0.5]), (0, [0]), (0.5, [0.5])) {
    ln((TX(t), ry1), (TX(t), ry1 - 4), stroke: 0.4pt)
    txt(TX(t), ry1 + 9, l, size: 4.2pt)
  }
  txt((rx0 + rx1) / 2, 114, [$theta^*$ (rad)], size: 4.8pt)
  txt(rx0 - 12, 50, [$g(theta^*)$], size: 4.4pt, angle: -90deg)
})
