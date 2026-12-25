// 图 2.60：声学威慑装置（ADD）类型示例频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 1111
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 6 幅频谱图（2 列 × 3 行），各代表一种 ADD
  let tags = ("(a) Lofitech", "(b) AquaMark", "(c) AHD", "(d) 驱避装置", "(e) 脉冲", "(f) 扫频")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 100 + col * 500
    let y0 = 55 + row * 335
    sp-panel(P, x0, y0, x0 + 430, y0 + 250, xmin: 0, xmax: 10, ymin: 0, ymax: 40, xt: (0, 5, 10), xl: ("0", "5", "10"), yt: (0, 20, 40), yl: ("0", "20", "40"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: tag, streak: 20)
    // 不同装置的代表性谱带
    if k == 0 {
      for j in range(0, 8) {
        let yy = 225 - j * 18
        curve(P, ((x0 + 15, yy), (x0 + 150, yy - 4), (x0 + 300, yy - 2), (x0 + 420, yy - 6)), n: 6, paint: luma(60), thick: 2pt)
      }
    } else if k == 1 {
      for j in range(0, 12) {
        let xx = x0 + 30 + j * 33
        curve(P, ((xx, 250), (xx + 8, 120), (xx + 16, 250)), n: 6, paint: luma(70), thick: 2.5pt)
      }
    } else if k == 2 {
      curve(P, ((x0 + 20, 200), (x0 + 140, 150), (x0 + 260, 120), (x0 + 420, 110)), n: 8, paint: luma(55), thick: 5pt)
      curve(P, ((x0 + 20, 215), (x0 + 160, 170), (x0 + 300, 150), (x0 + 420, 140)), n: 8, paint: luma(90), thick: 3pt)
    } else if k == 3 {
      for j in range(0, 5) {
        let xx = x0 + 50 + j * 85
        curve(P, ((xx, 230), (xx + 20, 100), (xx + 40, 230)), n: 5, paint: luma(60), thick: 4pt)
      }
    } else if k == 4 {
      for j in range(0, 40) {
        let xx = x0 + 20 + j * 10
        let h = 50 + 100 * calc.abs(calc.sin(j * 0.7))
        ln(P, ((xx, 230), (xx, 230 - h)), paint: luma(75), thick: 2pt)
      }
    } else {
      for j in range(0, 4) {
        let x0b = x0 + 30 + j * 100
        curve(P, ((x0b, 230), (x0b + 40, 90), (x0b + 80, 220)), n: 8, paint: luma(60), thick: 3.5pt)
      }
    }
  }
  tx(P, 568, 1085, "FFT 1024 点，50% 重叠，96 kHz 采样率", size: 8pt)
})
