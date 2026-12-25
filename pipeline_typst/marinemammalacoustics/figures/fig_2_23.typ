// 图 2.23：RHIB 单极子源谱与纯音随 rpm 的变化
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 557
#let H = 466
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上图：3000 rpm 单极子源谱，标注 P、E 及其泛音
  sp-panel(P, 70, 35, 520, 225, xmin: 0, xmax: 1000, ymin: 60, ymax: 120, xt: (0, 200, 400, 600, 800, 1000), xl: ("0", "200", "400", "600", "800", "1000"), yt: (60, 70, 80, 90, 100, 110, 120), yl: ("60", "70", "80", "90", "100", "110", "120"), xlab: "频率 (Hz)", ylab: "声压级 (dB)", gray: false, title: "单极子声源谱 (3000 rpm)")
  // 宽带底 + 离散峰 P、E
  curve(P, ((75, 165), (150, 155), (250, 158), (400, 165), (515, 172)), n: 8, paint: luma(170), thick: 1pt)
  let peaks = ((120, 80, "P"), (180, 105, "2P"), (240, 88, "3P"), (300, 110, "E"), (360, 116, "2E"), (420, 108, "3E"))
  for (xx, yy, lab) in peaks {
    curve(P, ((xx - 8, 170), (xx, yy), (xx + 8, 168)), n: 4, paint: ink, thick: 1pt)
    tx(P, xx, yy - 12, lab, size: 7pt)
  }
  // 下图：纯音级随 rpm 增加
  sp-panel(P, 70, 275, 520, 420, xmin: 1000, xmax: 4000, ymin: 60, ymax: 120, xt: (1000, 2000, 3000, 4000), xl: ("1000", "2000", "3000", "4000"), yt: (60, 80, 100, 120), yl: ("60", "80", "100", "120"), xlab: "rpm", ylab: "单音级 (dB)", gray: false)
  for (k, base) in ((0, 78), (1, 88), (2, 97), (3, 103)) {
    curve(P, ((80, 410 - k * 20), (160, 390 - k * 26), (260, 365 - k * 30), (360, 350 - k * 28), (430, 345 - k * 26), (510, 335 - k * 24)), n: 8, paint: luma(50 + k * 35), thick: 1.1pt)
  }
})
