// 图 2.48：60 in³ GI 气枪源谱特征
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 321
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 源谱：频率 10–1000 Hz，两条曲线（注入器开/关）
  sp-panel(P, 75, 45, 530, 260, xmin: 10, xmax: 1000, ymin: 130, ymax: 200, xlog: true, xt: (10, 100, 1000), xl: ("10", "100", "1000"), yt: (130, 150, 170, 190), yl: ("130", "150", "170", "190"), xlab: "频率 (Hz)", ylab: "声源谱 (dB re 1 μPa²s/Hz @ 1 m)", gray: false)
  curve(P, ((80, 220), (110, 130), (150, 150), (220, 175), (320, 190), (450, 230), (525, 250)), n: 8, paint: org, thick: 1.3pt)
  curve(P, ((80, 235), (120, 140), (170, 145), (240, 165), (340, 180), (460, 225), (525, 248)), n: 8, paint: blu, thick: 1.3pt)
  ln(P, ((380, 70), (410, 70)), paint: org, thick: 1.2pt)
  tx(P, 416, 70, "GI 停用", size: 7pt, anchor: "west")
  ln(P, ((380, 92), (410, 92)), paint: blu, thick: 1.2pt)
  tx(P, 416, 92, "GI 启用", size: 7pt, anchor: "west")
})
