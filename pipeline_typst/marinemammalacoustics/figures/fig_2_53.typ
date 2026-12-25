// 图 2.53：EdgeTech SB-424 浅地层剖面仪波形、谱与波束图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 842
#let H = 1400
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // (a) 波形 (b) 谱 (c) 波束图
  sp-panel(P, 85, 35, 800, 390, xmin: 0, xmax: 10, ymin: -1, ymax: 1, xt: (0, 2, 4, 6, 8, 10), xl: ("0", "2", "4", "6", "8", "10"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "声压（相对）", gray: false, title: "(a) 线性调频波形")
  let wf = ()
  for i in range(0, 400) {
    let t = i / 399 * 3
    let v = calc.exp(-calc.pow((t - 1.4) / 0.9, 2)) * calc.sin(2 * calc.pi * (8 * t + 12 * t * t))
    wf = wf + ((85 + t / 10 * 715, 210 - v * 120),)
  }
  ln(P, wf, paint: ink, thick: 0.7pt)
  sp-panel(P, 85, 460, 800, 820, xmin: 0, xmax: 20, ymin: 130, ymax: 210, xt: (0, 5, 10, 15, 20), xl: ("0", "5", "10", "15", "20"), yt: (140, 160, 180, 200), yl: ("140", "160", "180", "200"), xlab: "频率 (kHz)", ylab: "级 (dB)", gray: false, title: "(b) 频谱")
  curve(P, ((90, 780), (180, 680), (260, 600), (340, 540), (420, 520), (520, 560), (620, 650), (720, 730), (795, 780)), n: 10, paint: ink, thick: 1.3pt)
  // (c) 波束图（极坐标）
  let cx = 440
  let cy = 1130
  for (k, rad) in ((0, 60), (1, 100), (2, 140)) {
    circ(P, cx, cy, rad, fill: none, stroke: luma(170), sw: 0.6pt)
  }
  poly(P, ((cx, cy), (cx - 20, cy - 140), (cx + 20, cy - 140)), fill: rgb("#9fc5e8").transparentize(45%), stroke: blu, sw: 0.9pt)
  // 旁瓣
  for (ang, rad) in ((-55, 80), (-40, 60), (40, 60), (55, 80), (-25, 45), (25, 45)) {
    let a = ang * calc.pi / 180
    ln(P, ((cx, cy), (cx + rad * calc.sin(a), cy - rad * calc.cos(a))), paint: luma(120), thick: 0.6pt)
  }
  tx(P, cx, 1320, "(c) 波束图", size: 8pt)
  tx(P, cx, 1350, "EdgeTech SB-424", size: 8pt)
})
