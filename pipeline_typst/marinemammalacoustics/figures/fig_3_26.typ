// 图 3.26：莱斯鲸叫声频谱图（短下扫与长呻吟）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 784
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 5 个面板 (a)–(e)
  let tags = ("(a)", "(b)", "(c)", "(d)", "(e)")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 3)
    let row = calc.floor(k / 3)
    let x0 = 92 + col * 348
    let y0 = 45 + row * 370
    sp-panel(P, x0, y0, x0 + 300, y0 + 280, xmin: 0, xmax: 10, ymin: 0, ymax: 0.5, xt: (0, 5, 10), xl: ("0", "5", "10"), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5), yl: ("0", "0.1", "0.2", "0.3", "0.4", "0.5"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: tag, streak: 14)
    if k == 0 { curve(P, ((x0 + 20, y0 + 60), (x0 + 90, y0 + 80), (x0 + 160, y0 + 140), (x0 + 220, y0 + 210)), n: 8, paint: luma(55), thick: 6pt) }
    else if k == 1 { curve(P, ((x0 + 20, y0 + 60), (x0 + 100, y0 + 70), (x0 + 170, y0 + 120), (x0 + 260, y0 + 200)), n: 8, paint: luma(55), thick: 5pt) }
    else if k == 2 { curve(P, ((x0 + 20, y0 + 100), (x0 + 100, y0 + 110), (x0 + 200, y0 + 150), (x0 + 270, y0 + 200)), n: 8, paint: luma(55), thick: 5pt) }
    else if k == 3 { curve(P, ((x0 + 20, y0 + 150), (x0 + 70, y0 + 110), (x0 + 150, y0 + 100), (x0 + 220, y0 + 130), (x0 + 270, y0 + 170)), n: 8, paint: luma(55), thick: 5pt) }
    else { curve(P, ((x0 + 20, y0 + 120), (x0 + 80, y0 + 130), (x0 + 140, y0 + 160), (x0 + 220, y0 + 200), (x0 + 280, y0 + 220)), n: 8, paint: luma(55), thick: 5pt) }
  }
})
