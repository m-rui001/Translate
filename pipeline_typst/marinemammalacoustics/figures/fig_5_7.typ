// 图 5.7：雄性、雌性与幼崽鳍脚类叫声特征比较
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 561
#let H = 594
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 四联箱线图：Fpeak / Fmin / Fmax / BW，M vs F
  let titles = ("峰值频率 (kHz)", "最小频率 (kHz)", "最大频率 (kHz)", "带宽 (kHz)")
  for (k, t) in titles.enumerate() {
    let x0 = 55 + k * 125
    sp-panel(P, x0, 55, x0 + 105, 460, xmin: 0, xmax: 1, ymin: 0, ymax: 100, xt: (), yt: (), xlab: none, ylab: none, gray: false, fs: 5pt)
    tx(P, x0 + 52, 35, t, size: 7pt)
    for j in range(0, 5) {
      let yy = 450 - j * 95
      ln(P, ((x0, yy), (x0 + 105, yy)), paint: luma(220), thick: 0.4pt)
    }
    let vals = if k == 0 { ((0.8, 0.45, 1.4, 0.1, 12), (0.7, 0.4, 1.2, 0.1, 10)) } else if k == 1 { ((0.35, 0.12, 0.8, 0.003, 9), (0.4, 0.15, 0.85, 0.004, 8)) } else if k == 2 { ((2.0, 0.6, 5, 0.1, 18), (1.6, 0.5, 4, 0.08, 15)) } else { ((0.8, 0.3, 1.7, 0.04, 9), (0.7, 0.25, 1.5, 0.04, 8)) }
    for (g, (med, q1, q3, lo, hi)) in vals.enumerate() {
      let xc = x0 + 30 + g * 48
      let sc = if k == 0 { 1.0 } else if k == 1 { 10 } else if k == 2 { 1.0 } else { 5.0 }
      let yy(v) = 450 - calc.log(calc.max(v, 0.005) * sc, base: 10) / 3.5 * 370
      let col = if g == 0 { rgb("#2b5fa0") } else { rgb("#c0392b") }
      ln(P, ((xc, yy(lo)), (xc, yy(hi))), paint: ink, thick: 0.7pt)
      ln(P, ((xc - 8, yy(hi)), (xc + 8, yy(hi))), paint: ink, thick: 0.7pt)
      ln(P, ((xc - 8, yy(lo)), (xc + 8, yy(lo))), paint: ink, thick: 0.7pt)
      box(P, xc - 15, yy(q3), xc + 15, yy(q1), fill: white, stroke: col, sw: 1pt)
      ln(P, ((xc - 15, yy(med)), (xc + 15, yy(med))), paint: col, thick: 1.2pt)
    }
    tx(P, x0 + 30, 480, "M", size: 7pt)
    tx(P, x0 + 78, 480, "F", size: 7pt)
  }
  tx(P, 280, 530, "M = 雄性，F = 雌性（或幼体）", size: 7pt)
})
