// 图 3.8：珀斯峡谷不同生物声源的频谱划分
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 556
#let H = 567
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 频谱划分图：多条彩色声源谱线与图例
  sp-panel(P, 75, 35, 530, 480, xmin: 10, xmax: 3000, ymin: 60, ymax: 125, xlog: true, xt: (10, 100, 1000), xl: ("10¹", "10²", "10³"), yt: (60, 70, 80, 90, 100, 110, 120), yl: ("60", "70", "80", "90", "100", "110", "120"), xlab: "频率 (Hz)", ylab: "功率谱密度 (dB re 1 μPa²/Hz)", gray: false)
  // 各生物声源谱线
  curve(P, ((80, 120), (105, 90), (130, 78), (160, 90), (200, 100), (260, 85), (320, 100), (420, 118), (520, 122)), n: 8, paint: ink, thick: 1.2pt)
  curve(P, ((115, 100), (135, 112), (155, 100), (175, 92), (210, 86), (250, 80), (290, 88), (330, 98)), n: 8, paint: blu, thick: 1.2pt)
  curve(P, ((165, 118), (180, 40), (195, 105), (220, 75), (255, 72), (300, 88)), n: 8, paint: red, thick: 1.2pt)
  curve(P, ((240, 108), (270, 95), (300, 82), (340, 78), (390, 86), (450, 95), (520, 112)), n: 8, paint: rgb("#b45fb0"), thick: 1.2pt)
  curve(P, ((330, 100), (370, 70), (410, 66), (450, 82), (490, 95)), n: 8, paint: rgb("#5bbf5b"), thick: 1.2pt)
  // 图例框
  box(P, 300, 55, 525, 190, fill: white, stroke: luma(40), sw: 0.7pt)
  let leg = (("长须鲸", ink), ("侏儒蓝鲸", blu), ("点状叫声", red), ("座头鲸", rgb("#b45fb0")), ("南极小须鲸", rgb("#5bbf5b")), ("鱼类合唱", ink))
  for (i, (lab, col)) in leg.enumerate() {
    let yy = 70 + i * 19
    ln(P, ((308, yy), (345, yy)), paint: col, thick: 1.1pt, dash: if i == 5 { "dashed" } else { none })
    tx(P, 352, yy, lab, size: 6.5pt, anchor: "west")
  }
})
