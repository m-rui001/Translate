// 图 4.24：抹香鲸爆发脉冲声频谱图示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 984
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 6 个面板 (A)–(F)，3 行 × 2 列
  let tags = ("A", "B", "C", "D", "E", "F")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 90 + col * 425
    let y0 = 45 + row * 320
    sp-panel(P, x0, y0, x0 + 320, y0 + 220, xmin: 0, xmax: 3, ymin: 0, ymax: 15, xt: (0, 1, 2, 3), xl: ("0", "1", "2", "3"), yt: (0, 5, 10, 15), yl: ("0", "5", "10", "15"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: tag, streak: 16)
    // 脉冲列在不同面板的频率/时间分布
    for j in range(0, 8) {
      let xx = x0 + 30 + j * (28 + calc.rem(k * 7 + j, 5) * 4)
      let f = 3 + calc.rem(j + k, 4) * 2.5
      let yy = y0 + 220 - f / 15 * 220
      if xx < x0 + 300 {
        ln(P, ((xx, y0 + 220 - f / 15 * 220), (xx + 5, yy - 35)), paint: luma(55), thick: 2.4pt)
      }
    }
  }
})
