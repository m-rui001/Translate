// 图 4.23：哨叫随记录方位变化的频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 877
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 顶部小频谱图 + 5 个方位的 PSD 曲线
  sp-panel(P, 110, 35, 1070, 190, xmin: 0, xmax: 180, ymin: 0, ymax: 70, xt: (0, 50, 100, 150), xl: ("0", "50", "100", "150"), yt: (0, 20, 40, 60, 70), yl: ("0", "20", "40", "60", "70"), xlab: "时间 (ms)", ylab: "频率 (kHz)", title: "哨声谱图", streak: 25)
  curve(P, ((150, 170), (240, 120), (330, 100), (420, 90), (520, 120), (620, 150), (660, 175)), n: 8, paint: luma(50), thick: 5pt)
  for item in ((0, "0°"), (1, "45°"), (2, "90°"), (3, "135°"), (4, "180°")) {
    let (k, ang) = item
    let x0 = 110 + calc.rem(k, 2) * 490
    let row = calc.floor(k / 2)
    let y0 = 240 + row * 130
    sp-panel(P, x0, y0, x0 + 440, y0 + 105, xmin: 0, xmax: 70, ymin: 60, ymax: 120, xt: (0, 20, 40, 60), xl: ("0", "20", "40", "60"), yt: (60, 80, 100, 120), yl: ("60", "80", "100", "120"), xlab: if k == 4 { "频率 (kHz)" } else { none }, ylab: if calc.rem(k, 2) == 0 { "功率谱密度 (dB re 1 μPa²/Hz)" } else { none }, gray: false, fs: 6pt)
    curve(P, ((x0 + 8, y0 + 80), (x0 + 30, y0 + 60), (x0 + 60, y0 + 40), (x0 + 95, y0 + 35), (x0 + 130, y0 + 55), (x0 + 180, y0 + 70), (x0 + 260, y0 + 85), (x0 + 430, y0 + 95)), n: 8, paint: ink, thick: 1.1pt)
    tx(P, x0 + 420, y0 + 18, ang, size: 8pt, anchor: "east")
  }
})
