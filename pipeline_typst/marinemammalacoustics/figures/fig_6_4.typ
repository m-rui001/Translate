// 图 6.4：水獭近距离接触叫频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 540
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // Coo – P. brasiliensis（左）与 Chuckle – L. longicaudis（右）
  sp-panel(P, 95, 45, 555, 450, xmin: 0, xmax: 750, ymin: 0, ymax: 7, xt: (0, 100, 200, 300, 400, 500, 600, 700), xl: ("s", "100", "200", "300", "400", "500", "600", "700"), yt: (0, 1, 2, 3, 4, 5, 6, 7), yl: ("0", "1", "2", "3", "4", "5", "6", "7"), xlab: "时间 (ms)", ylab: "kHz", gray: true, streak: 30)
  tx(P, 210, 40, "咕咕声——P. brasiliensis", size: 10pt)
  // coo 谐波段（100–140 ms 与 430–480 ms）
  for (k, f) in ((0, 0.4), (1, 1.0), (2, 2.0), (3, 3.4), (4, 4.6)) {
    ln(P, ((170, 440 - f / 7 * 395), (250, 430 - (f + 0.2) / 7 * 395)), paint: luma(55), thick: 4pt)
    ln(P, ((400, 440 - f / 7 * 395), (470, 430 - (f + 0.2) / 7 * 395)), paint: luma(55), thick: 4pt)
  }
  sp-panel(P, 590, 45, 1050, 450, xmin: 450, xmax: 800, ymin: 0, ymax: 7, xt: (500, 600, 700), xl: ("500", "600", "700"), yt: (0, 1, 2, 3, 4, 5, 6, 7), yl: ("0", "1", "2", "3", "4", "5", "6", "7"), xlab: "时间 (ms)", ylab: "kHz", gray: true, streak: 30)
  tx(P, 800, 40, "轻笑——L. longicaudis", size: 10pt)
  for j in range(0, 5) {
    let x0 = 630 + j * 55
    box(P, x0, 380, x0 + 32, 425, fill: luma(100).transparentize(40%), stroke: none)
    box(P, x0 + 5, 330, x0 + 28, 370, fill: luma(130).transparentize(50%), stroke: none)
  }
})
