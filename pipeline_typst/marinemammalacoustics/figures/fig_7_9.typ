// 图 7.9：西印度海牛代表性叫声及非线性现象频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 1252
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 4 个面板 (A)–(D)：(A)(C) 简单谐波，(B)(D) 含混沌/边带
  let tags = ("(A)", "(B)", "(C)", "(D)")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 95 + col * 510
    let y0 = 55 + row * 570
    sp-panel(P, x0, y0, x0 + 440, y0 + 440, xmin: 0, xmax: 0.4, ymin: 0, ymax: 22000, xt: (0, 0.1, 0.2, 0.3, 0.4), xl: ("0", "0.1", "0.2", "0.3", "0.4"), yt: (0, 5000, 10000, 15000, 20000), yl: ("0", "5000", "10000", "15000", "20000"), xlab: "时间 (s)", ylab: "频率 (Hz)", title: tag, streak: 28)
    if k == 0 or k == 2 {
      for h in range(0, 5) {
        let f = 3500 + h * 2200
        ln(P, ((x0 + 25, y0 + 430 - f / 22000 * 430), (x0 + 250 + h * 20, y0 + 430 - f / 22000 * 430)), paint: luma(50), thick: 4.5pt - h * 0.5pt)
      }
    } else {
      for h in range(0, 6) {
        let f = 2500 + h * 1500
        curve(P, ((x0 + 15, y0 + 400 - f / 22000 * 430), (x0 + 80, y0 + 340 - f / 22000 * 430), (x0 + 160, y0 + 320 - f / 22000 * 430), (x0 + 250, y0 + 350 - f / 22000 * 430), (x0 + 430, y0 + 380 - f / 22000 * 430)), n: 10, paint: luma(55), thick: 4pt)
      }
      for j in range(0, 12) {
        let yy = y0 + 80 + j * 13
        ln(P, ((x0 + 180, yy), (x0 + 430, yy)), paint: luma(100), thick: 1pt)
      }
    }
  }
})
