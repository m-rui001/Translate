// 图 7.12：佛罗里达海牛叫声类型频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 1200
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 10 个面板 A–J：3 行（4/4/2）
  let tags = ("(A)", "(B)", "(C)", "(D)", "(E)", "(F)", "(G)", "(H)", "(I)", "(J)")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 4)
    let row = calc.floor(k / 4)
    let x0 = 80 + col * 195
    let y0 = 40 + row * 380
    sp-panel(P, x0, y0, x0 + 165, y0 + 300, xmin: 0, xmax: 0.5, ymin: 0, ymax: 25, xt: (0, 250, 500), xl: ("0", "250", "500"), yt: (0, 5, 10, 15, 20), yl: ("0", "5", "10", "15", "20"), xlab: if row == 2 { "时间 (ms)" } else { none }, ylab: if col == 0 { "频率 (kHz)" } else { none }, gray: true, streak: 12, fs: 5pt)
    tx(P, x0 + 5, y0 - 6, tag, size: 7pt, anchor: "west", weight: "bold")
    let nh = 3 + calc.rem(k, 4)
    for h in range(0, nh) {
      let f = 2.0 + h * 2.6 + calc.floor(k / 4) * 0.8
      curve(P, ((x0 + 10, y0 + 290 - f / 25 * 290), (x0 + 70, y0 + 260 - (f + 1.2) / 25 * 290), (x0 + 120, y0 + 270 - (f + 0.8) / 25 * 290), (x0 + 155, y0 + 290 - (f + 0.2) / 25 * 290)), n: 8, paint: luma(65), thick: 2.6pt)
    }
    if k == 7 { box(P, x0 + 20, y0 + 120, x0 + 150, y0 + 180, fill: luma(110).transparentize(40%), stroke: none) }
  }
})
