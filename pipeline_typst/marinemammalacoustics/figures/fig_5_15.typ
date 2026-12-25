// 图 5.15：雄性澳洲海狗 bark 序列频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 685
#let H = 531
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 频谱图：bark series，0–10 s，0–10 kHz
  sp-panel(P, 95, 45, 640, 430, xmin: 0, xmax: 11, ymin: 0, ymax: 10, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (0, 5, 10), yl: ("0", "5", "10"), xlab: "时间 (s)", ylab: "频率 (kHz)", streak: 30)
  // 一系列 bark 单元
  for j in range(0, 20) {
    let xx = 110 + j * 26
    if xx < 560 {
      ln(P, ((xx, 380), (xx + 2, 300 + calc.rem(j, 3) * 10), (xx + 5, 380)), paint: luma(55), thick: 2.4pt)
    }
  }
  // Bark Series 括号
  ln(P, ((420, 70), (420, 120), (610, 120), (610, 70)), paint: ink, thick: 0.8pt)
  tx(P, 515, 55, "吠声序列", size: 8pt)
  // 放大框
  box(P, 510, 290, 555, 420, fill: none, stroke: ink, sw: 0.9pt)
  tx(P, 585, 320, "吠声单元", size: 7pt)
  tx(P, 585, 350, "单元间时长 (<353 ms)", size: 7pt)
  tx(P, 240, 490, "序列间间隔 (>353 ms)", size: 7pt)
})
