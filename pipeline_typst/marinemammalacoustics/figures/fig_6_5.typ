// 图 6.5：水獭低频噪声与脉冲 growl 频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 510
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // Growl – L. longicaudis（左）与 Growl – P. brasiliensis（右）
  sp-panel(P, 95, 45, 425, 450, xmin: 0.2, xmax: 1.25, ymin: 0, ymax: 5, xt: (0.4, 0.6, 0.8, 1.0), xl: ("0.4", "0.6", "0.8", "1.0"), yt: (0, 1, 2, 3, 4, 5), yl: ("0", "1", "2", "3", "4", "5"), xlab: "s", ylab: "kHz", gray: true, streak: 20)
  tx(P, 250, 100, "低吼——L. longicaudis", size: 10pt)
  for k in range(0, 6) {
    let yy = 430 - k * 28
    ln(P, ((150, yy), (330, yy - 5)), paint: luma(80), thick: 3pt)
  }
  sp-panel(P, 450, 45, 1080, 450, xmin: 1.2, xmax: 6.3, ymin: 0, ymax: 5.5, xt: (2, 3, 4, 5, 6), xl: ("2", "3", "4", "5", "6"), yt: (0, 1, 2, 3, 4, 5), yl: ("0", "1", "2", "3", "4", "5"), xlab: "s", ylab: "kHz", gray: true, streak: 35)
  tx(P, 760, 55, "低吼——P. brasiliensis", size: 10pt)
  for (yy0, amp) in ((420, 1), (360, 1.3), (280, 1.5), (210, 1.4), (150, 1.2)) {
    curve(P, ((480, yy0), (700, yy0 - 15 * amp), (900, yy0 - 10 * amp), (1060, yy0 - 20 * amp)), n: 10, paint: luma(75), thick: 10pt)
  }
})
