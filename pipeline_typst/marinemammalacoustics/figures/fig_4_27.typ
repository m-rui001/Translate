// 图 4.27：哨叫与 click 同时发出的频谱图示例
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 701
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 左侧：哨叫功率谱 0°/45°；右侧：click 频谱与波形
  box(P, 180, 30, 720, 55, fill: luma(240), stroke: luma(80), sw: 0.6pt)
  tx(P, 180, 22, "功率谱密度 (dB re 1 μPa²/Hz)", size: 7pt, anchor: "west")
  for k in range(0, 10) {
    let xx = 200 + k * 50
    box(P, xx, 32, xx + 50, 53, fill: luma(235 - k * 23), stroke: none)
    tx(P, xx, 65, str(80 + k * 5), size: 6pt)
  }
  sp-panel(P, 180, 95, 720, 190, xmin: 0, xmax: 150, ymin: 0, ymax: 150, xt: (), yt: (50, 100, 150), yl: ("50", "100", "150"), xlab: none, ylab: "频率 (kHz)", gray: true, fs: 5pt)
  box(P, 300, 110, 650, 175, fill: luma(60).transparentize(30%), stroke: none)
  sp-panel(P, 180, 260, 720, 355, xmin: 0, xmax: 150, ymin: 0, ymax: 150, xt: (0, 50, 100), xl: ("0", "50", "100"), yt: (50, 100, 150), yl: ("50", "100", "150"), xlab: "时间 (ms)", ylab: "频率 (kHz)", gray: true, fs: 5pt)
  box(P, 300, 275, 650, 340, fill: luma(120).transparentize(40%), stroke: none)
  tx(P, 715, 115, "0°", size: 8pt, anchor: "east")
  tx(P, 715, 280, "45°", size: 8pt, anchor: "east")
  // 右侧：click 频谱图 + 波形
  sp-panel(P, 800, 95, 1080, 190, xmin: 0, xmax: 700, ymin: 0, ymax: 20, xt: (0, 200, 400, 600), xl: ("0", "200", "400", "600"), yt: (0, 5, 10, 15, 20), yl: ("0", "5", "10", "15", "20"), xlab: "时间 (ms)", ylab: "频率 (kHz)", gray: true, fs: 5pt)
  for j in range(0, 12) {
    ln(P, ((820 + j * 20, 160), (820 + j * 20, 115)), paint: luma(60), thick: 2pt)
  }
  sp-panel(P, 800, 260, 1080, 355, xmin: 295, xmax: 305, ymin: -1, ymax: 1, xt: (295, 305), xl: ("295", "305"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "相对振幅", gray: false, fs: 5pt)
  let wf = ()
  for i in range(0, 150) {
    let t = i / 149 * 10 + 295
    let v = 0.22 * calc.sin(t * 14) + 0.75 * calc.exp(-calc.pow((t - 300) / 0.7, 2)) * calc.sin(t * 32)
    wf = wf + ((800 + (t - 295) / 10 * 280, 307 - v * 40),)
  }
  ln(P, wf, paint: ink, thick: 0.8pt)
})
