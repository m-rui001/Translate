// 图 4.26：宽吻海豚爆发脉冲声随方位变化的频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 1193
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 顶部：PSD 色标；下方 5 个方位的频谱图
  box(P, 300, 25, 760, 90, fill: luma(240), stroke: luma(80), sw: 0.6pt)
  tx(P, 300, 18, "功率谱密度 (dB re 1 μPa²/Hz)", size: 7pt, anchor: "west")
  for k in range(0, 10) {
    let xx = 310 + k * 44
    box(P, xx, 35, xx + 44, 72, fill: luma(230 - k * 22), stroke: none)
    tx(P, xx, 82, str(80 + k * 5), size: 6pt)
  }
  let angles = ("0°", "45°", "90°", "135°", "180°")
  for (k, ang) in angles.enumerate() {
    let y0 = 115 + k * 210
    sp-panel(P, 120, y0, 830, y0 + 165, xmin: 0, xmax: 150, ymin: 0, ymax: 150, xt: (0, 50, 100, 150), xl: ("0", "50", "100", "150"), yt: (50, 100, 150), yl: ("50", "100", "150"), xlab: if k == 4 { "时间 (ms)" } else { none }, ylab: "频率 (kHz)", gray: true, fs: 6pt)
    // 强能量块：随方位变化的频谱形状
    let x1 = 300 + k * 45
    box(P, 160, y0 + 25 + k * 6, x1 + 260, y0 + 130 - k * 4, fill: luma(80).transparentize(35%), stroke: none)
    tx(P, 810, y0 + 20, ang, size: 8pt, anchor: "east")
  }
})
