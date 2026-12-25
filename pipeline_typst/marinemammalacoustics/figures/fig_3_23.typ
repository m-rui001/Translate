// 图 3.23：印度洋蓝鲸歌曲类型比较
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1043
#let H = 1400
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 3 幅频谱图 A/B/C
  let tags = ("A", "B", "C")
  for (k, tag) in tags.enumerate() {
    let y0 = 40 + k * 440
    sp-panel(P, 100, y0, 1000, y0 + 360, xmin: 0, xmax: 120, ymin: 0, ymax: 0.5, xt: (0, 30, 60, 90, 120), xl: ("0", "30", "60", "90", "120"), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5), yl: ("0", "0.1", "0.2", "0.3", "0.4", "0.5"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: "Type " + tag, streak: 30)
    for j in range(0, 6) {
      let xb = 120 + j * 140
      curve(P, ((xb, y0 + 320 - k * 10), (xb + 25, y0 + 240), (xb + 55, y0 + 160), (xb + 85, y0 + 140 + k * 20), (xb + 110, y0 + 300)), n: 8, paint: luma(55), thick: 6pt)
    }
  }
})
