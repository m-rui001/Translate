// 图 3.25：长须鲸声音：20 Hz 歌曲、backbeat 与 40 Hz 下扫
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
  // 3 幅频谱图：(a) 20 Hz song (b) backbeat (c) 40 Hz downsweep
  let tags = (("(a) 20 Hz 鸣唱", 0, 0.05), ("(b) 反拍", 0, 0.05), ("(c) 40 Hz 下扫", 0, 0.06))
  for (k, (tag, f0, f1)) in tags.enumerate() {
    let y0 = 35 + k * 320
    sp-panel(P, 80, y0, 520, y0 + 250, xmin: 0, xmax: 20, ymin: f0, ymax: f1, xt: (0, 5, 10, 15, 20), xl: ("0", "5", "10", "15", "20"), yt: (f0, f1), yl: ("0", if k == 2 { "0.06" } else { "0.05" }), xlab: "时间 (s)", ylab: "频率 (kHz)", title: tag, streak: 16)
    if k == 0 {
      curve(P, ((100, y0 + 210), (140, y0 + 60), (180, y0 + 45), (220, y0 + 55), (230, y0 + 200)), n: 8, paint: luma(50), thick: 7pt)
      curve(P, ((330, y0 + 210), (370, y0 + 60), (410, y0 + 45), (450, y0 + 55), (460, y0 + 200)), n: 8, paint: luma(50), thick: 7pt)
    } else if k == 1 {
      curve(P, ((110, y0 + 60), (160, y0 + 50), (210, y0 + 60), (260, y0 + 90)), n: 8, paint: luma(50), thick: 6pt)
      curve(P, ((300, y0 + 200), (350, y0 + 80), (400, y0 + 70), (460, y0 + 200)), n: 8, paint: luma(50), thick: 6pt)
    } else {
      curve(P, ((100, y0 + 50), (140, y0 + 50), (200, y0 + 80), (260, y0 + 140), (320, y0 + 190), (420, y0 + 220)), n: 8, paint: luma(50), thick: 7pt)
    }
  }
})
