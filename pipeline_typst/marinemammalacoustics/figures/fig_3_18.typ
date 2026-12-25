// 图 3.18：南极半岛西部 bioduck 变体频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 774
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 6 个面板 (a)–(f)
  let tags = ("(a)", "(b)", "(c)", "(d)", "(e)", "(f)")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 3)
    let row = calc.floor(k / 3)
    let x0 = 90 + col * 345
    let y0 = 45 + row * 375
    sp-panel(P, x0, y0, x0 + 290, y0 + 270, xmin: 0, xmax: 15, ymin: 0, ymax: 2, xt: (0, 5, 10, 15), xl: ("0", "5", "10", "15"), yt: (0, 0.5, 1, 1.5, 2), yl: ("0", "0.5", "1.0", "1.5", "2.0"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: tag, streak: 16)
    if k == 0 { curve(P, ((x0 + 20, y0 + 220), (x0 + 80, y0 + 150), (x0 + 150, y0 + 110), (x0 + 220, y0 + 90), (x0 + 270, y0 + 100)), n: 8, paint: luma(55), thick: 5pt) }
    else if k == 1 { curve(P, ((x0 + 25, y0 + 90), (x0 + 80, y0 + 130), (x0 + 150, y0 + 90), (x0 + 220, y0 + 140), (x0 + 270, y0 + 120)), n: 8, paint: luma(55), thick: 5pt) }
    else if k == 2 { curve(P, ((x0 + 25, y0 + 200), (x0 + 100, y0 + 130), (x0 + 170, y0 + 60), (x0 + 240, y0 + 90), (x0 + 270, y0 + 190)), n: 8, paint: luma(55), thick: 5pt) }
    else if k == 3 { for j in range(0, 4) { curve(P, ((x0 + 20 + j * 65, y0 + 210), (x0 + 45 + j * 65, y0 + 100), (x0 + 70 + j * 65, y0 + 210)), n: 5, paint: luma(55), thick: 4pt) } }
    else if k == 4 { curve(P, ((x0 + 20, y0 + 170), (x0 + 120, y0 + 150), (x0 + 160, y0 + 70), (x0 + 250, y0 + 60)), n: 8, paint: luma(55), thick: 5pt) }
    else { for j in range(0, 3) { curve(P, ((x0 + 25 + j * 85, y0 + 220), (x0 + 60 + j * 85, y0 + 120), (x0 + 95 + j * 85, y0 + 60)), n: 6, paint: luma(55), thick: 4pt) } }
  }
})
