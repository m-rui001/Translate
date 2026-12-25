// 图 4.44：虎鲸同一声类型在不同 pod 中的变体频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 1100
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 5 个面板：Pod A1, Pods B,D, Pods C,D, Pod H, Pod A4
  let pods = ("A1 群", "B、D 群", "C、D 群", "H 群", "A4 群")
  for (k, pod) in pods.enumerate() {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 70 + col * 410
    let y0 = 55 + row * 300
    if k == 4 { let x0 = 70; let y0 = 55 + 2 * 300 }
    sp-panel(P, x0, y0, x0 + 360, y0 + 210, xmin: 0, xmax: 1.4, ymin: 0, ymax: 9, xt: (0, 0.5, 1.0), xl: ("0", "0.5", "1.0"), yt: (4, 8), yl: ("4", "8"), xlab: "时间 (s)", ylab: "kHz", title: pod, streak: 18)
    // 谐波频谱带（叫声）
    for h in range(0, 4) {
      let f = 2.6 + h * 1.8
      curve(P, ((x0 + 30, y0 + 200 - f / 9 * 200), (x0 + 90, y0 + 185 - f / 9 * 200), (x0 + 150, y0 + 170 - f / 9 * 200), (x0 + 220, y0 + 160 - f / 9 * 200), (x0 + 300, y0 + 180 - f / 9 * 200)), n: 8, paint: luma(60), thick: 2.6pt)
    }
    // 分段标记
    ln(P, ((x0 + 20, y0 - 6), (x0 + 300, y0 - 6)), paint: ink, thick: 0.6pt)
    tx(P, x0 + 40, y0 + 8, "1  2", size: 6pt)
    tx(P, x0 + 200, y0 + 8, "3", size: 6pt)
  }
})
