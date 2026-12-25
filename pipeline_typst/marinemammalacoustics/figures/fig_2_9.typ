// 图 2.9：热带水域环境噪声谱密度级与动物合唱
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 746
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 对数频率轴 10–10⁴ Hz，纵轴谱密度级
  sp-panel(P, 100, 50, 815, 655, xmin: 10, xmax: 10000, ymin: 40, ymax: 100, xlog: true, xt: (10, 100, 1000, 10000), xl: ("10", "100", "1000", "10000"), yt: (40, 50, 60, 70, 80, 90, 100), yl: ("40", "50", "60", "70", "80", "90", "100"), xlab: "频率 (Hz)", ylab: "声压级 (dB re 1 μPa²/Hz)", gray: false)
  // 阴影：主要噪声范围
  box(P, 100, 380, 260, 655, fill: luma(210).transparentize(35%), stroke: none)
  box(P, 420, 250, 600, 420, fill: luma(210).transparentize(35%), stroke: none)
  // 几条合唱曲线
  curve(P, ((105, 590), (150, 500), (220, 430), (320, 420), (450, 470), (600, 540), (760, 610), (810, 630)), n: 10, paint: ink, thick: 1.5pt)
  curve(P, ((105, 470), (150, 380), (250, 330), (400, 360), (560, 440), (700, 520), (810, 570)), n: 10, paint: blu, thick: 1.2pt)
  curve(P, ((105, 620), (200, 610), (350, 560), (500, 500), (650, 450), (810, 430)), n: 10, paint: red, thick: 1pt)
  // 声源标注
  tx(P, 160, 330, "鱼类合唱", size: 7.5pt)
  tx(P, 500, 235, "鼓虾", size: 7.5pt)
  tx(P, 600, 400, "海洋哺乳动物", size: 7.5pt)
  tx(P, 180, 690, "风与海浪", size: 7.5pt)
})
