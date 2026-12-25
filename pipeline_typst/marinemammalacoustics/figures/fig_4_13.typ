// 图 4.13：波束指向性与头周长/波长关系比较
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 849
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 散点图：head circumference / wavelength vs directivity
  sp-panel(P, 95, 55, 800, 720, xmin: 0, xmax: 20, ymin: 0, ymax: 40, xt: (0, 5, 10, 15, 20), xl: ("0", "5", "10", "15", "20"), yt: (0, 10, 20, 30, 40), yl: ("0", "10", "20", "30", "40"), xlab: "头围/波长", ylab: "指向性指数 (dB)", gray: false)
  for i in range(0, 40) {
    let xv = 2 + 15 * (calc.rem(i * 29, 100) / 100)
    let yv = 4 + 2.0 * xv + 3 * calc.sin(i * 1.7)
    circ(P, 95 + xv / 20 * 705, 720 - yv / 40 * 665, 4, fill: blu.transparentize(35%), stroke: none)
  }
  curve(P, ((95 + 2 / 20 * 705, 720 - 8 / 40 * 665), (95 + 10 / 20 * 705, 720 - 24 / 40 * 665), (95 + 18 / 20 * 705, 720 - 34 / 40 * 665)), n: 4, paint: ink, thick: 1.6pt)
  // 物种标注
  let sp = (("dolphin", 6, 18), ("喙鲸", 12, 30), ("抹香鲸", 17, 34), ("porpoise", 4, 14))
  for (lab, x, y) in sp { tx(P, 95 + x / 20 * 705, 720 - y / 40 * 665 - 14, lab, size: 7pt) }
})
