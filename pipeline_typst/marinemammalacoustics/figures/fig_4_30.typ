// 图 4.30：伪虎鲸 click 串至哨叫过渡示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1133
#let H = 439
#let u = 0.01077
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 左：长时频谱图；右：短时频谱图与波形
  sp-panel(P, 95, 35, 620, 390, xmin: 0, xmax: 1200, ymin: 0, ymax: 22, xt: (0, 200, 400, 600, 800, 1000, 1200), xl: ("0", "200", "400", "600", "800", "1000", "1200"), yt: (0, 5, 10, 15, 20), yl: ("0", "5", "10", "15", "20"), xlab: "时间 (ms)", ylab: "频率 (kHz)", title: "咔嗒声串转为哨声", streak: 32)
  for j in range(0, 70) {
    let xx = 100 + j * 7.4
    ln(P, ((xx, 388), (xx, 80 + calc.rem(j * 17, 60))), paint: luma(60), thick: 1pt)
  }
  curve(P, ((540, 330), (555, 200), (575, 130), (600, 210), (615, 330)), n: 8, paint: luma(45), thick: 4pt)
  sp-panel(P, 700, 35, 1100, 180, xmin: 0, xmax: 60, ymin: 0, ymax: 20, xt: (0, 20, 40, 60), xl: ("0", "20", "40", "60"), yt: (0, 10, 20), yl: ("0", "10", "20"), xlab: "时间 (ms)", ylab: "频率 (kHz)", title: "过渡", streak: 20)
  curve(P, ((720, 150), (800, 110), (900, 80), (1000, 95), (1080, 130)), n: 8, paint: luma(50), thick: 5pt)
  sp-panel(P, 700, 255, 1100, 390, xmin: 6, xmax: 18, ymin: -1, ymax: 1, xt: (6, 10, 14, 18), xl: ("6", "10", "14", "18"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "相对振幅", gray: false)
  let wf = ()
  for i in range(0, 180) {
    let t = i / 179 * 12 + 6
    let v = 0.5 * calc.sin(t * 6) * calc.exp(-calc.pow((t - 12) / 2.5, 2))
    wf = wf + ((700 + (t - 6) / 12 * 400, 320 - v * 50),)
  }
  ln(P, wf, paint: ink, thick: 0.9pt)
})
