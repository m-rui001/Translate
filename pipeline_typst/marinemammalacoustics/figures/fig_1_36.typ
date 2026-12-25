// 图 1.36：高斯脉冲的声源波形与功率谱
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 557
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 左面板：时域高斯脉冲
  box(P, 64, 14, 430, 500, fill: none, stroke: luma(50), sw: 0.7pt)
  for (k, v) in enumerate(("0", "0.5", "1", "1.5", "2")) {
    let yy = 500 - k / 4 * 486
    ln(P, ((64, yy), (55, yy)), thick: 0.7pt)
    tx(P, 50, yy, v, size: 9pt, anchor: "east")
  }
  for (k, v) in enumerate(("0", "0.2", "0.4")) {
    let xx = 64 + (k * 0.2) / 0.5 * 366
    ln(P, ((xx, 500), (xx, 509)), thick: 0.7pt)
    tx(P, xx, 525, v, size: 9pt)
  }
  tx(P, 247, 550, "时间 (s)", size: 10pt)
  tx(P, 32, 258, "s(t)", size: 10pt, rot: -90deg)
  // 高斯波形：峰值 2，中心 0.055 s，约 0.11 s 回到 0
  let g = ()
  for i in range(0, 100) {
    let t = i / 99 * 0.5
    let v = 2 * calc.exp(-calc.pow((t - 0.055) / 0.022, 2))
    g = g + ((64 + t / 0.5 * 366, 500 - v / 2 * 486),)
  }
  ln(P, g, paint: rgb("#0072bd"), thick: 1.6pt)
  // 右面板：幅度谱
  box(P, 496, 14, 840, 500, fill: none, stroke: luma(50), sw: 0.7pt)
  for (k, v) in enumerate(("0", "5", "10", "15")) {
    let yy = 500 - k / 3 * 486
    ln(P, ((496, yy), (487, yy)), thick: 0.7pt)
    tx(P, 482, yy, v, size: 9pt, anchor: "east")
  }
  for (k, v) in enumerate(("0", "100", "200")) {
    let xx = 496 + k / 2 * 344
    ln(P, ((xx, 500), (xx, 509)), thick: 0.7pt)
    tx(P, xx, 525, v, size: 9pt)
  }
  tx(P, 668, 550, "频率 (Hz)", size: 10pt)
  tx(P, 462, 258, "|S(f)|", size: 10pt, rot: -90deg)
  let sp = ()
  for i in range(0, 120) {
    let f = i / 119 * 200
    let v = 15 * calc.exp(-f / 14) * (1 + 0.04 * calc.sin(f * 0.35))
    sp = sp + ((496 + f / 200 * 344, 500 - v / 15 * 486),)
  }
  curve(P, sp, n: 3, paint: rgb("#0072bd"), thick: 1.6pt)
})
