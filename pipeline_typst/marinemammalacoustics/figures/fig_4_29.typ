// 图 4.29：伪虎鲸渐变声频谱图与波形示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1131
#let H = 859
#let u = 0.01079
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 左侧：突发脉冲串频谱/波形；右侧：渐变声频谱与波形
  sp-panel(P, 100, 45, 760, 300, xmin: 0, xmax: 1200, ymin: 0, ymax: 22, xt: (0, 200, 400, 600, 800, 1000, 1200), xl: ("0", "200", "400", "600", "800", "1000", "1200"), yt: (0, 5, 10, 15, 20), yl: ("0", "5", "10", "15", "20"), xlab: "时间 (ms)", ylab: "频率 (kHz)", title: "爆发脉冲串", streak: 35)
  for j in range(0, 60) {
    let xx = 105 + j * 11
    ln(P, ((xx, 300), (xx, 90 + calc.rem(j * 13, 40))), paint: luma(55), thick: 1.4pt)
  }
  sp-panel(P, 100, 380, 760, 600, xmin: 0, xmax: 1200, ymin: 0, ymax: 5, xt: (0, 400, 800, 1200), xl: ("0", "400", "800", "1200"), yt: (0, 2.5, 5), yl: ("0", "2.5", "5.0"), xlab: "时间 (ms)", ylab: "频率 (kHz)", title: "类哨声扫频", streak: 25)
  curve(P, ((105, 520), (250, 500), (400, 460), (550, 430), (700, 450), (750, 480)), n: 10, paint: luma(50), thick: 5pt)
  // 右侧：不同时间窗波形
  sp-panel(P, 800, 45, 1100, 230, xmin: 0, xmax: 60, ymin: 0, ymax: 20, xt: (0, 20, 40, 60), xl: ("0", "20", "40", "60"), yt: (0, 10, 20), yl: ("0", "10", "20"), xlab: "时间 (ms)", ylab: "频率 (kHz)", title: "谱图", streak: 20)
  curve(P, ((820, 200), (880, 130), (950, 80), (1020, 70), (1080, 120)), n: 8, paint: luma(55), thick: 5pt)
  sp-panel(P, 800, 280, 1100, 420, xmin: 6, xmax: 18, ymin: -1, ymax: 1, xt: (6, 10, 14, 18), xl: ("6", "10", "14", "18"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "相对振幅", gray: false)
  let wf = ()
  for i in range(0, 200) {
    let t = i / 199 * 12 + 6
    let v = 0.55 * calc.sin(t * 5.5) * calc.exp(-calc.pow((t - 11) / 3.0, 2))
    wf = wf + ((800 + (t - 6) / 12 * 300, 350 - v * 55),)
  }
  ln(P, wf, paint: ink, thick: 0.9pt)
  // 底部时间窗波形
  for item in ((0, 885), (1, 995), (2, 1085)) {
    let (k, t0) = item
    let x0 = 100 + k * 250
    sp-panel(P, x0, 480, x0 + 220, 560, xmin: t0, xmax: t0 + 15, ymin: -1, ymax: 1, xt: (), yt: (), xlab: none, ylab: none, gray: false, fs: 5pt)
    let w = ()
    for i in range(0, 80) {
      let t = t0 + i / 79 * 15
      let v = 0.7 * calc.sin(t * 2.4) * calc.exp(-calc.pow((t - t0 - 8) / 1.2, 2))
      w = w + ((x0 + i / 79 * 220, 520 - v * 30),)
    }
    ln(P, w, paint: ink, thick: 0.8pt)
    tx(P, x0 + 110, 575, str(t0) + " ms", size: 6pt)
  }
})
