// 图 4.8：抹香鲸多脉冲 click 与头内反射示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 572
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 上图：多脉冲波形；下图：抹香鲸头部声线反射
  sp-panel(P, 80, 35, 810, 235, xmin: 0, xmax: 10, ymin: -1, ymax: 1, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "振幅", gray: false, title: "多脉冲咔嗒声")
  for k in range(0, 8) {
    let xx = 100 + k * 14
    ln(P, ((xx, 180), (xx + 3, 80), (xx + 6, 180)), paint: ink, thick: 1.2pt)
  }
  // 鲸头轮廓（蓝灰）
  curve(P, ((180, 420), (260, 330), (380, 300), (520, 310), (620, 370), (640, 430), (560, 470), (420, 480), (290, 475), (200, 455)), n: 12, paint: ink, thick: 1pt)
  poly(P, ((180, 420), (260, 330), (380, 300), (520, 310), (620, 370), (640, 430), (560, 470), (420, 480), (290, 475), (200, 455)), fill: rgb("#9fb4c7"), stroke: ink, sw: 0.9pt)
  // 声器官（黄色/橙色）
  ell(P, 360, 370, 42, 28, fill: rgb("#f2d16b"), stroke: ink, sw: 0.7pt)
  tx(P, 360, 370, "spermaceti", size: 6.5pt)
  ell(P, 290, 430, 20, 14, fill: rgb("#e07b39"), stroke: ink, sw: 0.7pt)
  tx(P, 240, 490, "junk", size: 7pt)
  ell(P, 230, 390, 12, 20, fill: rgb("#d94f3d"), stroke: ink, sw: 0.7pt)
  tx(P, 190, 360, "额囊", size: 6.5pt)
  // 声线：直达与头内反射
  arr(P, 300, 430, 520, 360, paint: red, thick: 1pt)
  arr(P, 300, 430, 460, 440, paint: red, thick: 1pt)
  arr(P, 460, 440, 540, 380, paint: red, thick: 1pt)
  // 反射脉冲说明
  tx(P, 610, 520, "多次内部反射 → 脉冲序列", size: 8pt)
})
