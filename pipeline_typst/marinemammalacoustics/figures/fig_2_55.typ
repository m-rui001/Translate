// 图 2.55：SeaBat T20-P 多波束测深仪横向与沿航迹波束图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 914
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // (a) 横向 150° 宽波束 (b) 沿航迹 1.9° 窄波束
  sp-panel(P, 75, 35, 800, 430, xmin: -90, xmax: 90, ymin: 140, ymax: 220, xt: (-60, -30, 0, 30, 60), xl: ("−60°", "−30°", "0°", "30°", "60°"), yt: (140, 160, 180, 200, 220), yl: ("−40", "−20", "0", "20", "40"), xlab: "跨航迹角", ylab: "波束级 (dB)", gray: false, title: "(a) 跨航迹波束图（150° 扫幅）")
  curve(P, ((80, 410), (150, 400), (250, 360), (350, 280), (437, 200), (520, 280), (620, 360), (720, 400), (795, 410)), n: 10, paint: ink, thick: 1.3pt)
  for (a, lvl) in ((-60, 20), (-45, 30), (-30, 40), (30, 40), (45, 30), (60, 20)) {
    let xx = 437 + a / 90 * 357
    ln(P, ((437, 410), (xx, 410 - lvl * 4.2)), paint: luma(140), thick: 0.6pt)
  }
  sp-panel(P, 75, 500, 800, 870, xmin: -5, xmax: 5, ymin: 140, ymax: 220, xt: (-4, -2, 0, 2, 4), xl: ("−4°", "−2°", "0°", "2°", "4°"), yt: (140, 160, 180, 200, 220), yl: ("−40", "−20", "0", "20", "40"), xlab: "沿航迹角", ylab: "波束级 (dB)", gray: false, title: "(b) 沿航迹波束图（1.9°）")
  curve(P, ((80, 850), (300, 840), (410, 700), (437, 540), (465, 700), (570, 840), (795, 850)), n: 10, paint: ink, thick: 1.3pt)
})
