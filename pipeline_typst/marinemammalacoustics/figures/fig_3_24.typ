// 图 3.24：大村鲸歌曲单元 (a–d) 与歌曲结构示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 946
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上排：4 个单元 A–D 的波形与频谱；下排：长记录 E–H
  let units = ("A", "B", "C", "D")
  for (k, lab) in units.enumerate() {
    let x0 = 80 + k * 255
    // 波形
    sp-panel(P, x0, 35, x0 + 225, 105, xmin: 0, xmax: 5, ymin: -1, ymax: 1, xt: (), yt: (), xlab: none, ylab: none, gray: false, title: lab, fs: 6pt)
    let wf = ()
    for i in range(0, 80) {
      let t = i / 79 * 5
      let v = calc.exp(-calc.pow((t - 2.4) / 1.0, 2)) * calc.sin(t * (4 + k) + k)
      wf = wf + ((x0 + t / 5 * 225, 70 - v * 26),)
    }
    ln(P, wf, paint: ink, thick: 0.7pt)
    // 频谱
    sp-panel(P, x0, 135, x0 + 225, 260, xmin: 0, xmax: 5, ymin: 0, ymax: 2, xt: (0, 5), xl: ("0", "5"), yt: (0, 1, 2), yl: ("0", "1", "2"), xlab: none, ylab: none, title: none, streak: 10, fs: 6pt)
    curve(P, ((x0 + 20, 240 - k * 20), (x0 + 80, 200 - k * 10), (x0 + 150, 220 - k * 20), (x0 + 200, 240)), n: 8, paint: luma(55), thick: 4pt)
  }
  // 下排：4 幅长记录 (E–H)
  let tags2 = ("(e)", "(f)", "(g)", "(h)")
  for (k, tag) in tags2.enumerate() {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 95 + col * 510
    let y0 = 330 + row * 290
    sp-panel(P, x0, y0, x0 + 460, y0 + 220, xmin: 0, xmax: 60, ymin: 0, ymax: 0.5, xt: (0, 20, 40, 60), xl: ("0", "20", "40", "60"), yt: (0, 0.2, 0.4), yl: ("0", "0.2", "0.4"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: tag, streak: 18)
    for j in range(0, 5) {
      let xb = x0 + 20 + j * 85
      curve(P, ((xb, y0 + 200), (xb + 15, y0 + 120), (xb + 35, y0 + 80 + k * 8), (xb + 55, y0 + 160), (xb + 75, y0 + 200)), n: 8, paint: luma(55), thick: 4.5pt)
    }
  }
})
