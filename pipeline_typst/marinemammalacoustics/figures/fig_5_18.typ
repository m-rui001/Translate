// 图 5.18：亚南极海狗幼崽叫声随年龄变化的频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 641
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 6 个面板：1d,7d,15d,1m,3m,7m
  let ages = ("1d", "7d", "15d", "1m", "3m", "7m")
  for (k, age) in ages.enumerate() {
    let col = calc.rem(k, 3)
    let row = calc.floor(k / 3)
    let x0 = 95 + col * 345
    let y0 = 45 + row * 285
    sp-panel(P, x0, y0, x0 + 285, y0 + 210, xmin: 0, xmax: 1, ymin: 0, ymax: 7, xt: (), yt: (0, 3.5, 7), yl: ("0", "3.5", "7"), xlab: none, ylab: "频率 (kHz)", gray: false, fs: 6pt)
    tx(P, x0 + 260, y0 + 24, age, size: 9pt, anchor: "east")
    for j in range(0, 4) {
      let fy = 2.0 + j * 1.5
      curve(P, ((x0 + 35, y0 + 180 - fy / 7 * 180), (x0 + 100, y0 + 160 - fy / 7 * 180), (x0 + 170, y0 + 170 - fy / 7 * 180), (x0 + 240, y0 + 185 - fy / 7 * 180)), n: 8, paint: luma(70 + j * 20), thick: 2.4pt)
    }
  }
  tx(P, 420, 610, "比例尺：300 ms", size: 8pt)
})
