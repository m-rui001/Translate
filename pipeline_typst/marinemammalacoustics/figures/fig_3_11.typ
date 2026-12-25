// 图 3.11：简单与较复杂弓头鲸歌曲示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 948
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 6 幅频谱图 (a)-(f)，2 列 × 3 行
  let tags = ("(a)", "(b)", "(c)", "(d)", "(e)", "(f)")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 95 + col * 520
    let y0 = 50 + row * 295
    sp-panel(P, x0, y0, x0 + 450, y0 + 215, xmin: 0, xmax: 60, ymin: 0, ymax: 2, xt: (0, 20, 40, 60), xl: ("0", "20", "40", "60"), yt: (0, 0.5, 1, 1.5, 2), yl: ("0", "0.5", "1.0", "1.5", "2.0"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: tag, streak: 18)
    if k == 0 {
      // 简单：单一下扫音
      curve(P, ((x0 + 40, y0 + 60), (x0 + 140, y0 + 90), (x0 + 220, y0 + 160), (x0 + 250, y0 + 200)), n: 8, paint: luma(50), thick: 6pt)
    } else if k == 1 {
      // 两段式
      curve(P, ((x0 + 30, y0 + 70), (x0 + 110, y0 + 65), (x0 + 150, y0 + 100)), n: 8, paint: luma(50), thick: 5pt)
      curve(P, ((x0 + 180, y0 + 70), (x0 + 250, y0 + 70), (x0 + 300, y0 + 120), (x0 + 320, y0 + 190)), n: 8, paint: luma(50), thick: 5pt)
    } else if k == 2 {
      for j in range(0, 4) {
        curve(P, ((x0 + 30, y0 + 50 + j * 35), (x0 + 120, y0 + 55 + j * 35), (x0 + 200, y0 + 100 + j * 35)), n: 8, paint: luma(55), thick: 4pt)
      }
    } else if k == 3 {
      for j in range(0, 6) {
        let xx = x0 + 30 + j * 65
        curve(P, ((xx, y0 + 50), (xx + 12, y0 + 110), (xx + 24, y0 + 170), (xx + 36, y0 + 50)), n: 6, paint: luma(55), thick: 5pt)
      }
    } else if k == 4 {
      curve(P, ((x0 + 25, y0 + 170), (x0 + 110, y0 + 150), (x0 + 180, y0 + 80), (x0 + 260, y0 + 60)), n: 8, paint: luma(50), thick: 5pt)
      curve(P, ((x0 + 290, y0 + 170), (x0 + 360, y0 + 140), (x0 + 420, y0 + 70)), n: 8, paint: luma(50), thick: 5pt)
    } else {
      for j in range(0, 3) {
        curve(P, ((x0 + 30, y0 + 60 + j * 50), (x0 + 150, y0 + 80 + j * 50), (x0 + 260, y0 + 60 + j * 50), (x0 + 420, y0 + 100 + j * 50)), n: 8, paint: luma(55), thick: 4pt)
      }
    }
  }
})
