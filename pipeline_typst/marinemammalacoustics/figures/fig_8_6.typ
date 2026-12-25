// 图 8.6：齿鲸类行为听力图综合比较
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1137
#let H = 788
#let u = 0.01073
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 2×2 组合：四个面板展示不同齿鲸类水下行为听力图，右下角附原图说明文字
  let P4 = ((70, 55, 480, 330), (590, 55, 1050, 330), (70, 410, 480, 690), (590, 410, 1050, 690))
  for (i, (x0, y0, x1, y1)) in P4.enumerate() {
    sp-panel(P, x0, y0, x1, y1, xmin: 0.01, xmax: 200, ymin: 40, ymax: 150, xt: (0.01, 0.1, 1, 10, 100), xl: ("0.01", "0.1", "1", "10", "100"), yt: (40, 60, 80, 100, 120, 140), yl: ("40", "60", "80", "100", "120", "140"), xlab: "频率 (kHz)", ylab: "阈值 (dB re 1 μPa)", gray: false, xlog: true, fs: 5pt)
  }
  for (k, (x0, y0, x1, y1)) in P4.enumerate() {
    let base = ((0.5, 105), (1, 78), (3, 64), (10, 56), (25, 52), (55, 55), (95, 66), (140, 85))
    ln(P, base.map(((f, d)) => (x0 + (calc.log(f, base: 10) - calc.log(0.01, base: 10)) / (calc.log(200, base: 10) - calc.log(0.01, base: 10)) * (x1 - x0), y1 - (d - 40) / 110 * (y1 - y0))), paint: ink, thick: 0.8pt)
    let b2 = ((0.2, 110), (0.8, 85), (2.5, 68), (8, 60), (20, 57), (45, 62), (80, 78), (110, 100))
    ln(P, b2.map(((f, d)) => (x0 + (calc.log(f, base: 10) - calc.log(0.01, base: 10)) / (calc.log(200, base: 10) - calc.log(0.01, base: 10)) * (x1 - x0), y1 - (d - 40) / 110 * (y1 - y0))), paint: luma(90), thick: 0.7pt, dash: "dashed")
  }
  // 原图右下角说明文字
  tx(P, 600, 720, "图 8.7  淡水鲸类水下行为听力图。(a) 白鱀豚；", size: 5.5pt, anchor: "west")
  tx(P, 600, 738, "(b) 亚马逊河豚；(c) 港湾鼠海豚；(d) 宽吻海豚；(e) 白鲸。", size: 5.5pt, anchor: "west")
})
