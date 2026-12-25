// 图 2.59：Mk64（上）与 Mk82（下）SUS 装药压力信号
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 686
#let H = 920
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 两幅压力-时间曲线，红线为海面反射
  sp-panel(P, 90, 45, 640, 430, xmin: 0, xmax: 100, ymin: -1, ymax: 1, xt: (0, 20, 40, 60, 80, 100), xl: ("0", "20", "40", "60", "80", "100"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "声压（相对）", gray: false, title: "Mk64")
  sp-panel(P, 90, 500, 640, 885, xmin: 0, xmax: 100, ymin: -1, ymax: 1, xt: (0, 20, 40, 60, 80, 100), xl: ("0", "20", "40", "60", "80", "100"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "声压（相对）", gray: false, title: "Mk82")
  // Mk64 波形
  curve(P, ((95, 240), (108, 105), (112, 330), (122, 180), (140, 260), (165, 230), (200, 250), (280, 238), (400, 240), (630, 240)), n: 5, paint: ink, thick: 1pt)
  // 海面反射红线
  curve(P, ((130, 240), (145, 160), (158, 300), (172, 215), (190, 250), (230, 240)), n: 5, paint: red, thick: 1pt)
  // Mk82 波形
  curve(P, ((95, 695), (118, 560), (124, 780), (138, 620), (160, 710), (195, 670), (240, 690), (300, 700), (420, 690), (630, 695)), n: 5, paint: ink, thick: 1pt)
  curve(P, ((150, 690), (165, 610), (180, 750), (195, 660), (215, 700), (250, 690)), n: 5, paint: red, thick: 1pt)
  tx(P, 400, 60, "黑色：直达信号   红色：海面反射", size: 7pt)
})
