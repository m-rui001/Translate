// 图 5.19：澳洲海狮叫声在沙地、灌木与草本植被中的传播距离示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 561
#let H = 812
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 频谱图：1, 8, 16, 32 m 衰减
  sp-panel(P, 80, 55, 530, 520, xmin: 0, xmax: 16, ymin: 0, ymax: 10, xt: (0, 2, 4, 6, 8), xl: ("0", "2", "4", "6", "8"), yt: (0, 2, 4, 6, 8, 10), yl: ("0", "2", "4", "6", "8", "10"), xlab: "时间 (s)", ylab: "频率 (kHz)", streak: 26)
  let tops = (("1 m", 80, 1.0), ("8 m", 240, 0.62), ("16 m", 360, 0.36), ("32 m", 440, 0.22))
  for (lab, x0, amp) in tops {
    tx(P, x0 + 60, 75, lab, size: 8pt, weight: "bold")
    for j in range(0, 5) {
      let fy = 1.0 + j * 1.1
      let yy = 520 - fy / 10 * 465
      curve(P, ((x0, 520), (x0 + 10, yy + 30), (x0 + 25, yy), (x0 + 60, yy + 10), (x0 + 100, yy + 35)), n: 6, paint: luma(55), thick: 5pt * amp)
    }
  }
  tx(P, 500, 45, "MB", size: 8pt)
})
