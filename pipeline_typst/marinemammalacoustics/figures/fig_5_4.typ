// 图 5.4：海豹科与海狮科叫声特征比较（峰值/最小/最大频率、带宽与时长）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 586
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 四联箱线图：Fpeak / Fmin / Fmax / BW，P（海豹科）vs O（海狮科）
  let titles = ("峰值频率 (kHz)", "最小频率 (kHz)", "最大频率 (kHz)", "带宽 (kHz)")
  for (k, t) in titles.enumerate() {
    let x0 = 90 + k * 185
    sp-panel(P, x0, 70, x0 + 150, 500, xmin: 0, xmax: 1, ymin: 0, ymax: 100, xt: (), yt: (), xlab: none, ylab: none, gray: false, fs: 6pt)
    tx(P, x0 + 75, 48, t, size: 8pt)
    // 对数刻度线
    for j in range(0, 5) {
      let yy = 490 - j * 100
      ln(P, ((x0, yy), (x0 + 150, yy)), paint: luma(220), thick: 0.4pt)
    }
    // P / O 两组箱线
    let q = if k == 0 { ((1.0, 0.7, 2.2, 0.15, 14), (1.1, 0.65, 2.0, 0.15, 12)) } else if k == 1 { ((0.4, 0.15, 0.9, 0.005, 8), (0.5, 0.2, 1.0, 0.01, 7)) } else if k == 2 { ((2.5, 1.0, 6, 0.1, 20), (2.5, 0.9, 6, 0.08, 18)) } else { ((1.0, 0.4, 2.0, 0.05, 10), (0.9, 0.3, 1.8, 0.06, 9)) }
    let ymap(v, base) = 500 - calc.log(v + 0.001, base: 10) / calc.log(base, base: 10) * 420
    for (g, (med, q1, q3, lo, hi)) in q.enumerate() {
      let xc = x0 + 40 + g * 70
      let sc = if k == 0 { 10 } else if k == 1 { 100 } else if k == 2 { 10 } else { 10 }
      let col = if g == 0 { rgb("#2b5fa0") } else { rgb("#c0392b") }
      let yy(v) = 500 - calc.log(calc.max(v, 0.01) * sc, base: 10) / 3.5 * 410
      ln(P, ((xc, yy(lo)), (xc, yy(hi))), paint: ink, thick: 0.7pt)
      ln(P, ((xc - 10, yy(hi)), (xc + 10, yy(hi))), paint: ink, thick: 0.7pt)
      ln(P, ((xc - 10, yy(lo)), (xc + 10, yy(lo))), paint: ink, thick: 0.7pt)
      box(P, xc - 20, yy(q3), xc + 20, yy(q1), fill: white, stroke: col, sw: 1pt)
      ln(P, ((xc - 20, yy(med)), (xc + 20, yy(med))), paint: col, thick: 1.2pt)
    }
    tx(P, x0 + 40, 524, "P", size: 8pt)
    tx(P, x0 + 110, 524, "O", size: 8pt)
  }
  tx(P, 450, 565, "P = 海豹科（真海豹），O = 海狮科（有耳海豹）", size: 8pt)
})
