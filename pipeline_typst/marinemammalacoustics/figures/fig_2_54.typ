// 图 2.54：Teledyne RESON SeaBat T20-P 的 CW 波形与谱
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 953
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // (a) 波形 (b) 谱，200 kHz，脉冲宽度 300 μs，源级 220 dB
  sp-panel(P, 90, 45, 805, 420, xmin: 0, xmax: 1000, ymin: -1, ymax: 1, xt: (0, 200, 400, 600, 800, 1000), xl: ("0", "200", "400", "600", "800", "1000"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (μs)", ylab: "声压（相对）", gray: false, title: "(a) 连续波波形")
  let wf = ()
  for i in range(0, 600) {
    let t = i / 599 * 1000
    let env = if t > 250 and t < 550 { 1 } else { 0.0 }
    let v = env * calc.sin(t / 1000 * 2 * calc.pi * 28)
    wf = wf + ((90 + t / 1000 * 715, 232 - v * 150),)
  }
  ln(P, wf, paint: ink, thick: 0.6pt)
  sp-panel(P, 90, 495, 805, 840, xmin: 180, xmax: 220, ymin: 150, ymax: 220, xt: (180, 190, 200, 210, 220), xl: ("180", "190", "200", "210", "220"), yt: (160, 180, 200, 220), yl: ("160", "180", "200", "220"), xlab: "频率 (kHz)", ylab: "级 (dB)", gray: false, title: "(b) 频谱")
  curve(P, ((95, 790), (200, 780), (290, 730), (330, 650), (350, 520), (365, 500), (385, 640), (430, 740), (500, 790), (795, 790)), n: 8, paint: ink, thick: 1.3pt)
})
