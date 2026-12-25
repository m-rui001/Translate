// 图 6.3：水獭噪声/无调呼气声频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 518
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 左：Blow – L. canadensis；右：Hah – P. brasiliensis
  sp-panel(P, 95, 45, 555, 450, xmin: 0, xmax: 300, ymin: 0, ymax: 18, xt: (0, 100, 200, 300), xl: ("0", "100", "200", "300"), yt: (0, 4, 8, 12, 16), yl: ("0", "4", "8", "12", "16"), xlab: "s", ylab: "kHz", gray: true, streak: 30)
  tx(P, 220, 70, "喷气——L. canadensis", size: 10pt, fill: white)
  sp-panel(P, 590, 45, 1030, 450, xmin: 300, xmax: 650, ymin: 0, ymax: 18, xt: (300, 400, 500, 600), xl: ("300", "400", "500", "600"), yt: (0, 4, 8, 12, 16), yl: ("0", "4", "8", "12", "16"), xlab: "s", ylab: "kHz", gray: true, streak: 30)
  tx(P, 790, 45, "哈哈声——P. brasiliensis", size: 10pt)
  // 噪声宽带块
  for j in range(0, 12) {
    let x0 = 110 + j * 32
    box(P, x0, 80 + calc.rem(j * 7, 30), x0 + 26, 420, fill: luma(120).transparentize(60%), stroke: none)
  }
  for j in range(0, 14) {
    let x0 = 610 + j * 29
    box(P, x0, 70 + calc.rem(j * 5, 50), x0 + 24, 430, fill: luma(110).transparentize(55%), stroke: none)
  }
})
