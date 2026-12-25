// 图 5.17：四头雌性亚南极海狗空气中叫声频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 618
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 6 个面板：A–D 四头雌性
  let tags = ("A", "A", "A", "B", "C", "D")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 3)
    let row = calc.floor(k / 3)
    let x0 = 85 + col * 350
    let y0 = 45 + row * 270
    sp-panel(P, x0, y0, x0 + 290, y0 + 200, xmin: 0, xmax: 2, ymin: 0, ymax: 7, xt: (0, 1, 2), xl: ("0", "1", "2"), yt: (0, 3.5, 7), yl: ("0", "3.5", "7"), xlab: "时间 (s)", ylab: "频率 (kHz)", gray: false, fs: 6pt)
    tx(P, x0 + 250, y0 + 30, tag, size: 9pt)
    for j in range(0, 5) {
      let fy = 1.2 + j * 1.1
      curve(P, ((x0 + 25, y0 + 170 - fy / 7 * 170), (x0 + 100, y0 + 150 - fy / 7 * 170), (x0 + 180, y0 + 160 - fy / 7 * 170), (x0 + 250, y0 + 175 - fy / 7 * 170)), n: 8, paint: luma(55), thick: 2.6pt)
    }
  }
})
