// 图 2.40：振动打桩记录谱：单频与谐波
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 851
#let H = 649
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 频谱图：频率 0–100 Hz，时间 0–40 s，多个谐波水平亮线
  sp-panel(P, 95, 35, 815, 570, xmin: 0, xmax: 40, ymin: 0, ymax: 100, xt: (0, 5, 10, 15, 20, 25, 30, 35, 40), xl: ("0", "5", "10", "15", "20", "25", "30", "35", "40"), yt: (0, 20, 40, 60, 80, 100), yl: ("0", "20", "40", "60", "80", "100"), xlab: "时间 (s)", ylab: "频率 (Hz)", title: "振动打桩频谱（1 Hz 分辨率，5 min）")
  for (k, f) in ((0, 18), (1, 36), (2, 54), (3, 72), (4, 90)) {
    let yy = 570 - f / 100 * 535
    for j in range(0, 25) {
      let xx = 110 + j * 28
      curve(P, ((xx, yy), (xx + 9, yy - 2), (xx + 18, yy)), n: 4, paint: luma(55), thick: 2.6pt)
    }
    tx(P, 900, yy, str(f) + " Hz", size: 7pt)
  }
  // 时间刻度说明
  tx(P, 450, 610, "记录时间 (s)", size: 8pt)
})
