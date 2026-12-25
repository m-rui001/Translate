// 图 4.15：对称十字形 9 阵元水听器阵列记录的轴上与离轴 click 波形
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 840
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 顶部：十字阵列示意；下方：多个通道波形
  // 十字阵列（9 个阵元）
  ln(P, ((220, 80), (580, 80)), paint: ink, thick: 2pt)
  ln(P, ((400, 30), (400, 145)), paint: ink, thick: 2pt)
  for (x, y) in ((230, 80), (285, 80), (340, 80), (400, 80), (460, 80), (515, 80), (570, 80), (400, 40), (400, 130)) {
    circ(P, x, y, 9, fill: white, stroke: red, sw: 1pt)
  }
  tx(P, 600, 70, "9 元十字阵", size: 8pt, anchor: "west")
  tx(P, 400, 160, "轴向", size: 7pt)
  // 多通道波形（上下两排）
  for item in ((0, "0°"), (1, "10°"), (2, "20°"), (3, "30°")) {
    let (k, lab) = item
    let x0 = 90 + k * 185
    sp-panel(P, x0, 250, x0 + 165, 470, xmin: -10, xmax: 10, ymin: -1, ymax: 1, xt: (-10, 0, 10), xl: ("−10", "0", "10"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (μs)", ylab: "振幅", gray: false, title: lab, fs: 6pt)
    let wf = ()
    for i in range(0, 120) {
      let t = i / 119 * 20 - 10
      let v = calc.exp(-calc.pow((t - 0.5 * k) / 2.2, 2)) * calc.cos(t / 10 * 2 * calc.pi * 4.6)
      wf = wf + ((x0 + (t + 10) / 20 * 165, 360 - v * 80),)
    }
    ln(P, wf, paint: ink, thick: 0.9pt)
  }
  for item in ((0, "通道 1"), (1, "通道 2"), (2, "通道 3"), (3, "通道 4")) {
    let (k, lab) = item
    let x0 = 90 + k * 185
    sp-panel(P, x0, 520, x0 + 165, 690, xmin: -10, xmax: 10, ymin: -1, ymax: 1, xt: (), yt: (), xlab: "时间 (μs)", ylab: "振幅", gray: false, title: lab, fs: 6pt)
    ln(P, ((x0 + 10, 610), (x0 + 55, 550 + k * 10), (x0 + 80, 650), (x0 + 105, 590), (x0 + 155, 610)), paint: ink, thick: 0.9pt)
  }
  tx(P, 430, 760, "阵列各通道的离轴咔嗒声波形", size: 9pt)
})
