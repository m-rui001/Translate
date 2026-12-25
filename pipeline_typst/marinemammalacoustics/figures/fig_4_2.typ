// 图 4.2：Gabor click 的波形与谱
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 365
#let H = 348
#let u = 0.01589
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // (a) 波形 (b) 谱
  sp-panel(P, 65, 35, 340, 150, xmin: 0, xmax: 0.2, ymin: -1, ymax: 1, xt: (0, 0.1, 0.2), xl: ("0", "0.1", "0.2"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "振幅", gray: false, title: "(a)", fs: 6pt)
  let wf = ()
  for i in range(0, 120) {
    let t = i / 119 * 0.2
    let v = calc.exp(-calc.pow((t - 0.05) / 0.018, 2)) * calc.sin(t / 0.2 * 2 * calc.pi * 5)
    wf = wf + ((65 + t / 0.2 * 275, 92 - v * 45),)
  }
  ln(P, wf, paint: ink, thick: 1pt)
  sp-panel(P, 65, 205, 340, 315, xmin: 0, xmax: 120, ymin: 0, ymax: 60, xt: (0, 50, 100), xl: ("0", "50", "100"), yt: (0, 20, 40, 60), yl: ("0", "20", "40", "60"), xlab: "频率 (kHz)", ylab: "|S(f)| (dB)", gray: false, title: "(b)", fs: 6pt)
  curve(P, ((68, 180), (120, 180), (170, 120), (210, 60), (260, 150), (300, 180), (335, 190)), n: 8, paint: ink, thick: 1.2pt)
})
