// 图 2.51：Applied Acoustics S-Boom 源特征（300–700 J）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 876
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 三个面板：(a) 波形 (b) PSD (c) 指向性
  sp-panel(P, 85, 35, 800, 285, xmin: 0, xmax: 5, ymin: -1, ymax: 1, xt: (0, 1, 2, 3, 4, 5), xl: ("0", "1", "2", "3", "4", "5"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "声压（相对）", gray: false, title: "(a) 声源波形")
  sp-panel(P, 85, 345, 800, 585, xmin: 0, xmax: 10000, ymin: 130, ymax: 200, xt: (0, 2000, 4000, 6000, 8000, 10000), xl: ("0", "2", "4", "6", "8", "10"), yt: (140, 160, 180, 200), yl: ("140", "160", "180", "200"), xlab: "频率 (kHz)", ylab: "功率谱密度 (dB)", gray: false, title: "(b) 功率谱密度")
  // 波形：不同能量叠加
  for (k, amp) in ((0, 0.35), (1, 0.5), (2, 0.65), (3, 0.8), (4, 0.95)) {
    let pts = ()
    for i in range(0, 60) {
      let t = i / 59 * 5
      let v = amp * calc.exp(-t / 1.0) * calc.sin(t * 7 + 0.4)
      pts = pts + ((85 + t / 5 * 715, 160 - v * 115),)
    }
    ln(P, pts, paint: luma(45 + k * 34), thick: 0.9pt)
  }
  // PSD 曲线
  for (k, base) in ((0, 170), (1, 174), (2, 178), (3, 182), (4, 186)) {
    curve(P, ((90, base + 25), (150, base + 8), (260, base), (400, base + 4), (600, base + 12), (795, base + 22)), n: 8, paint: luma(45 + k * 34), thick: 0.9pt)
  }
  // (c) 极性指向性图
  let cx = 440
  let cy = 760
  for (k, rad) in ((0, 70), (1, 110), (2, 150)) {
    circ(P, cx, cy, rad, fill: none, stroke: luma(170), sw: 0.6pt)
  }
  for k in range(0, 12) {
    let ang = k * 30 * calc.pi / 180
    ln(P, ((cx, cy), (cx + 150 * calc.cos(ang), cy - 150 * calc.sin(ang))), paint: luma(190), thick: 0.5pt)
  }
  for (k, amp) in ((0, 0.3), (1, 0.55), (2, 0.8), (3, 1), (4, 1.1)) {
    let pts = ()
    for i in range(0, 120) {
      let ang = i / 120 * 2 * calc.pi
      let r = 60 + 85 * amp * calc.pow(calc.abs(calc.cos(ang / 2)), 1.6)
      pts = pts + ((cx + r * calc.cos(ang), cy - r * calc.sin(ang)),)
    }
    ln(P, pts, paint: luma(45 + k * 34), thick: 0.9pt)
  }
  tx(P, cx, 890, "(c) 指向性图", size: 8pt)
  tx(P, 110, 635, "300 J", size: 7pt)
  tx(P, 200, 635, "700 J", size: 7pt)
})
