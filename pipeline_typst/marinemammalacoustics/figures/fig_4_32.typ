// 图 4.32：franciscana 海豚哨叫频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 1024
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 9 个窄面板 (a)-(i)，展示不同类型与参数
  let tags = ("(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 3)
    let row = calc.floor(k / 3)
    let x0 = 70 + col * 165
    let y0 = 40 + row * 320
    sp-panel(P, x0, y0, x0 + 120, y0 + 230, xmin: 0, xmax: 1, ymin: 0, ymax: 100, xt: (), yt: (25, 50, 75), yl: ("25", "50", "75"), xlab: none, ylab: "kHz", title: tag, streak: 10, fs: 6pt)
    if k == 0 { curve(P, ((x0 + 25, y0 + 200), (x0 + 25, y0 + 100), (x0 + 45, y0 + 85), (x0 + 70, y0 + 120), (x0 + 70, y0 + 200)), n: 8, paint: luma(50), thick: 6pt) }
    else if k == 1 { curve(P, ((x0 + 30, y0 + 200), (x0 + 30, y0 + 110), (x0 + 60, y0 + 90), (x0 + 70, y0 + 200)), n: 8, paint: luma(50), thick: 5pt) }
    else if k == 2 { curve(P, ((x0 + 25, y0 + 50), (x0 + 55, y0 + 70), (x0 + 65, y0 + 150), (x0 + 50, y0 + 200), (x0 + 25, y0 + 200)), n: 8, paint: luma(50), thick: 5pt) }
    else if k == 3 { curve(P, ((x0 + 25, y0 + 180), (x0 + 40, y0 + 80), (x0 + 65, y0 + 65), (x0 + 80, y0 + 180)), n: 8, paint: luma(50), thick: 5pt) }
    else if k == 4 { for j in range(0, 3) { curve(P, ((x0 + 20 + j * 28, y0 + 190), (x0 + 32 + j * 28, y0 + 100), (x0 + 44 + j * 28, y0 + 190)), n: 6, paint: luma(50), thick: 4pt) } }
    else if k == 5 { curve(P, ((x0 + 20, y0 + 180), (x0 + 45, y0 + 110), (x0 + 65, y0 + 130), (x0 + 75, y0 + 210)), n: 8, paint: luma(50), thick: 5pt) }
    else if k == 6 { for j in range(0, 4) { curve(P, ((x0 + 18 + j * 22, y0 + 200), (x0 + 28 + j * 22, y0 + 130), (x0 + 38 + j * 22, y0 + 200)), n: 5, paint: luma(50), thick: 4pt) } }
    else if k == 7 { curve(P, ((x0 + 20, y0 + 50), (x0 + 45, y0 + 30), (x0 + 65, y0 + 60), (x0 + 75, y0 + 100)), n: 6, paint: luma(50), thick: 4pt) }
    else { curve(P, ((x0 + 20, y0 + 190), (x0 + 35, y0 + 120), (x0 + 55, y0 + 80), (x0 + 75, y0 + 60), (x0 + 95, y0 + 90), (x0 + 90, y0 + 180)), n: 10, paint: luma(50), thick: 4pt) }
  }
})
