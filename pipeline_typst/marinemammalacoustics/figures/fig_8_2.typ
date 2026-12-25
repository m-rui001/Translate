// 图 8.2：声刺激与听觉诱发电位（AEP）记录示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 786
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 四联图：(a) 脉冲声压波形；(b) AEP 电压波形；(c) 连续纯音声压；(d) 连续纯音 AEP
  // (a)
  sp-panel(P, 110, 55, 510, 330, xmin: 0, xmax: 1, ymin: -2, ymax: 2, xt: (0, 0.2, 0.4, 0.6, 0.8, 1), xl: ("0", "0.2", "0.4", "0.6", "0.8", "1.0"), yt: (-2, -1, 0, 1, 2), yl: ("−2", "−1", "0", "1", "2"), xlab: "时间 (ms)", ylab: "声压 (Pa)", gray: false, fs: 6pt)
  for i in range(0, 80) {
    let t = i / 79
    let yy = 192.5 - 70 * calc.sin(t * 2 * calc.pi * 16) * calc.exp(-4 * t)
    // 以密集点连线近似脉冲衰减振荡
  }
  let pts = ()
  for i in range(0, 70) {
    let t = i / 69
    let yy = 192.5 - 62 * calc.sin(t * 2 * calc.pi * 18) * calc.exp(-4.5 * t)
    pts.push((110 + 400 * t, yy))
  }
  ln(P, pts, paint: blu, thick: 0.8pt)
  tx(P, 70, 45, "(a)", size: 8pt, anchor: "west", weight: "bold")
  // (b)
  sp-panel(P, 110, 410, 510, 690, xmin: 0, xmax: 10, ymin: -10, ymax: 5, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (-10, -5, 0, 5), yl: ("−10", "−5", "0", "5"), xlab: "时间 (ms)", ylab: "振幅 (μV)", gray: false, fs: 6pt)
  let ep = ()
  for i in range(0, 90) {
    let t = i / 89
    let yy = 500 - 85 * (calc.sin(t * 2 * calc.pi * 3.2) * calc.exp(-2.2 * t) + 0.25 * calc.sin(t * 2 * calc.pi * 8) * calc.exp(-1.5 * t))
    ep.push((110 + 400 * t, yy))
  }
  ln(P, ep, paint: ink, thick: 0.8pt)
  tx(P, 70, 405, "(b)", size: 8pt, anchor: "west", weight: "bold")
  // (c)
  sp-panel(P, 610, 55, 1040, 330, xmin: 0, xmax: 30, ymin: -1, ymax: 1, xt: (0, 5, 10, 15, 20, 25, 30), xl: ("0", "5", "10", "15", "20", "25", "30"), yt: (-1, -0.5, 0, 0.5, 1), yl: ("−1", "−0.5", "0", "0.5", "1"), xlab: "时间 (ms)", ylab: "声压 (Pa)", gray: false, fs: 6pt)
  let cp = ()
  for i in range(0, 110) {
    let t = i / 109
    let env = calc.min(1, t * 8) * calc.min(1, (1 - t) * 8)
    let yy = 192.5 - 80 * env * calc.sin(t * 2 * calc.pi * 28)
    cp.push((610 + 430 * t, yy))
  }
  ln(P, cp, paint: blu, thick: 0.7pt)
  tx(P, 570, 45, "(c)", size: 8pt, anchor: "west", weight: "bold")
  // (d)
  sp-panel(P, 610, 410, 1040, 690, xmin: 0, xmax: 30, ymin: -10, ymax: 10, xt: (0, 5, 10, 15, 20, 25, 30), xl: ("0", "5", "10", "15", "20", "25", "30"), yt: (-10, -5, 0, 5, 10), yl: ("−10", "−5", "0", "5", "10"), xlab: "时间 (ms)", ylab: "振幅 (μV)", gray: false, fs: 6pt)
  let ep2 = ()
  for i in range(0, 90) {
    let t = i / 89
    let yy = 490 - 75 * (calc.sin(t * 2 * calc.pi * 2.2) * calc.exp(-1.3 * t) - 0.3 * calc.sin(t * 2 * calc.pi * 6) * calc.exp(-1.8 * t))
    ep2.push((610 + 430 * t, yy))
  }
  ln(P, ep2, paint: ink, thick: 0.8pt)
  tx(P, 570, 405, "(d)", size: 8pt, anchor: "west", weight: "bold")
})
