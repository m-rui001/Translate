// 图 4.3：宽吻海豚回声定位 click 的时域与频域测量定义
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 561
#let H = 838
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 三个面板：时域包络、波形、频域谱与带宽定义
  sp-panel(P, 65, 35, 530, 250, xmin: -30, xmax: 30, ymin: -1, ymax: 1, xt: (-30, 0, 30), xl: ("−30", "0", "30"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (μs)", ylab: "振幅", gray: false, title: "咔嗒声波形（时域）", fs: 6pt)
  let wf = ()
  for i in range(0, 200) {
    let t = i / 199 * 60 - 30
    let v = calc.exp(-calc.pow((t - 2) / 8, 2)) * calc.cos(t / 30 * 2 * calc.pi * 4.8)
    wf = wf + ((65 + (t + 30) / 60 * 465, 142 - v * 80),)
  }
  ln(P, wf, paint: ink, thick: 0.9pt)
  // 包络
  curve(P, ((65, 142), (180, 90), (240, 55), (280, 90), (330, 125), (400, 142), (530, 142)), n: 8, paint: red, thick: 0.8pt)
  // 时间定义标注
  ln(P, ((240, 290), (240, 520)), paint: luma(150), thick: 0.6pt, dash: "dashed")
  ln(P, ((65, 520), (530, 520)), paint: luma(150), thick: 0.6pt, dash: "dashed")
  arr(P, 240, 370, 330, 370, paint: red, thick: 0.9pt)
  tx(P, 285, 355, "duration", size: 7pt, fill: red)
  // 频域
  sp-panel(P, 65, 330, 530, 540, xmin: 0, xmax: 200, ymin: 0, ymax: 80, xt: (0, 50, 100, 150, 200), xl: ("0", "50", "100", "150", "200"), yt: (0, 20, 40, 60, 80), yl: ("0", "20", "40", "60", "80"), xlab: "频率 (kHz)", ylab: "振幅 (dB)", gray: false, title: "咔嗒声频谱（频域）", fs: 6pt)
  curve(P, ((70, 480), (150, 450), (210, 380), (260, 320), (300, 330), (350, 400), (430, 470), (525, 500)), n: 8, paint: ink, thick: 1.2pt)
  // 频率定义标注
  arr(P, 260, 575, 430, 575, paint: red, thick: 0.9pt)
  tx(P, 345, 595, "−10 dB 带宽", size: 7pt, fill: red)
  ln(P, ((300, 575), (300, 365)), paint: luma(150), thick: 0.6pt, dash: "dashed")
  ln(P, ((430, 575), (430, 430)), paint: luma(150), thick: 0.6pt, dash: "dashed")
  tx(P, 300, 620, "峰值频率", size: 7pt, fill: blue)
  // 底部说明（示意图）
  box(P, 65, 650, 530, 800, fill: rgb("#f7f7f7"), stroke: luma(120), sw: 0.6pt)
  tx(P, 100, 690, "齿鲸咔嗒声参数的 ICES/ASA 定义", size: 8pt, anchor: "west")
  tx(P, 100, 720, "Source level = 20 log₁₀(P_peak) + 20 log₁₀(R) + 1 μPa", size: 8pt, anchor: "west")
  tx(P, 100, 750, "经波束模式校正的轴向视在声源级", size: 8pt, anchor: "west")
})
