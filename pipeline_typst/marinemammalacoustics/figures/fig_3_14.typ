// 图 3.14：北太平洋露脊鲸歌曲频谱图示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1079
#let H = 1400
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 4 个面板 (A)–(D)，每个含 song / MP / TP 标记
  let tags = ("(A)", "(B)", "(C)", "(D)")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 95 + col * 500
    let y0 = 45 + row * 340
    sp-panel(P, x0, y0, x0 + 430, y0 + 280, xmin: 0, xmax: 40, ymin: 0, ymax: 0.5, xt: (0, 10, 20, 30, 40), xl: ("0", "10", "20", "30", "40"), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5), yl: ("0", "0.1", "0.2", "0.3", "0.4", "0.5"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: tag, streak: 24)
    // 多个重复上扬音型
    for j in range(0, 4) {
      let xb = x0 + 20 + j * 100
      curve(P, ((xb, y0 + 220), (xb + 20, y0 + 180), (xb + 45, y0 + 100), (xb + 65, y0 + 70), (xb + 85, y0 + 220)), n: 8, paint: luma(55), thick: 5pt)
    }
    tx(P, x0 + 90, y0 + 260, "MP", size: 7pt, fill: red)
    tx(P, x0 + 260, y0 + 260, "TP", size: 7pt, fill: red)
    box(P, x0 + 70, y0 + 40, x0 + 130, y0 + 90, fill: none, stroke: red, sw: 0.7pt)
    box(P, x0 + 250, y0 + 40, x0 + 310, y0 + 90, fill: none, stroke: red, sw: 0.7pt)
  }
})
