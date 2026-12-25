// 图 3.21：布氏鲸 Be1–Be6 等叫声频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 970
#let H = 1400
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 7 个频谱图面板：Be1–Be6 与 G
  let tags = ("Be1", "Be2", "Be3", "Be4", "Be5", "Be6", "G")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 95 + col * 450
    let y0 = 42 + row * 190
    if k == 6 { let x0 = 95; let y0 = 42 + 3 * 190 }
    sp-panel(P, x0, y0, x0 + 390, y0 + 140, xmin: 0, xmax: 10, ymin: 0, ymax: 2, xt: (0, 5, 10), xl: ("0", "5", "10"), yt: (0, 1, 2), yl: ("0", "1", "2"), xlab: none, ylab: none, title: tag, streak: 14, fs: 6pt)
    if k == 0 { curve(P, ((x0 + 20, y0 + 120), (x0 + 100, y0 + 60), (x0 + 200, y0 + 40), (x0 + 300, y0 + 70), (x0 + 370, y0 + 110)), n: 8, paint: luma(55), thick: 5pt) }
    else if k == 1 { curve(P, ((x0 + 20, y0 + 80), (x0 + 120, y0 + 60), (x0 + 230, y0 + 90), (x0 + 360, y0 + 70)), n: 8, paint: luma(55), thick: 5pt) }
    else if k == 2 { for j in range(0, 3) { curve(P, ((x0 + 20 + j * 100, y0 + 110), (x0 + 60 + j * 100, y0 + 40), (x0 + 100 + j * 100, y0 + 110)), n: 5, paint: luma(55), thick: 4pt) } }
    else if k == 3 { curve(P, ((x0 + 20, y0 + 40), (x0 + 150, y0 + 70), (x0 + 300, y0 + 110), (x0 + 370, y0 + 120)), n: 8, paint: luma(55), thick: 5pt) }
    else if k == 4 { curve(P, ((x0 + 20, y0 + 100), (x0 + 80, y0 + 55), (x0 + 140, y0 + 100), (x0 + 220, y0 + 55), (x0 + 300, y0 + 100), (x0 + 370, y0 + 70)), n: 8, paint: luma(55), thick: 5pt) }
    else if k == 5 { for j in range(0, 5) { let xx = x0 + 30 + j * 62; curve(P, ((xx, y0 + 115), (xx + 15, y0 + 45), (xx + 30, y0 + 115)), n: 5, paint: luma(55), thick: 4pt) } }
    else { curve(P, ((x0 + 20, y0 + 80), (x0 + 120, y0 + 60), (x0 + 250, y0 + 90), (x0 + 370, y0 + 100)), n: 8, paint: luma(55), thick: 5pt) }
  }
})
