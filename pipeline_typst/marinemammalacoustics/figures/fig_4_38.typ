// 图 4.38：重复签名哨叫的频谱图示例（含加花变化）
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
  // 频谱图：重复的 U 形签名哨叫，含变体
  sp-panel(P, 90, 55, 820, 520, xmin: 0, xmax: 8, ymin: 2, ymax: 18, xt: (0, 1, 2, 3, 4, 5, 6, 7, 8), xl: ("0", "1", "2", "3", "4", "5", "6", "7", "8"), yt: (2, 4, 6, 8, 10, 12, 14, 16, 18), yl: ("2", "4", "6", "8", "10", "12", "14", "16", "18"), xlab: "时间 (s)", ylab: "频率 (kHz)", streak: 55)
  // 签名哨叫轮廓（每 1 s 左右重复，含修饰）
  for k in range(0, 7) {
    let t0 = 0.35 + k * 1.05
    let x0 = 90 + t0 / 8 * 730
    let x1 = x0 + 60 + calc.rem(k, 2) * 10
    curve(P, ((x0, 400), (x0 + 15, 260), (x0 + 35, 160), (x0 + 50, 150), (x1, 260), (x1 + 15, 400)), n: 8, paint: luma(45), thick: 6pt)
    if k == 2 or k == 4 {
      curve(P, ((x1 - 5, 230), (x1 + 15, 180), (x1 + 30, 240)), n: 6, paint: luma(60), thick: 4pt)
    }
  }
})
