// 图 3.19：南极小须鲸叫声、觅食潜水与环境关系的示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 835
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 圆形关系图：中央小须鲸、四周声型与昼夜/潜水图标
  circ(P, 568, 420, 300, fill: rgb("#eef5fa"), stroke: luma(80), sw: 1pt)
  circ(P, 568, 420, 150, fill: rgb("#d8ebf3"), stroke: luma(90), sw: 0.8pt)
  // 鲸体示意（简化）
  curve(P, ((450, 430), (480, 365), (560, 330), (650, 350), (700, 410), (680, 470), (600, 500), (510, 490), (460, 470)), n: 12, paint: ink, thick: 1.2pt)
  poly(P, ((450, 430), (480, 365), (560, 330), (650, 350), (700, 410), (680, 470), (600, 500), (510, 490), (460, 470)), fill: rgb("#8fa9bd"), stroke: ink, sw: 0.8pt)
  // 尾鳍
  poly(P, ((680, 440), (740, 400), (750, 470), (700, 465)), fill: rgb("#8fa9bd"), stroke: ink, sw: 0.8pt)
  // 四个声型分区与谱线
  tx(P, 568, 150, "轰鸣", size: 10pt, weight: "bold")
  curve(P, ((470, 190), (520, 170), (570, 190), (620, 170), (670, 190)), n: 8, paint: blu, thick: 3pt)
  tx(P, 568, 690, "下扫", size: 10pt, weight: "bold")
  curve(P, ((470, 650), (520, 660), (570, 675), (620, 690), (670, 700)), n: 8, paint: blu, thick: 3pt)
  tx(P, 220, 420, "隆隆声", size: 10pt, weight: "bold")
  curve(P, ((120, 380), (160, 400), (200, 420), (250, 430), (290, 440)), n: 8, paint: blu, thick: 3pt)
  tx(P, 920, 420, "低吼", size: 10pt, weight: "bold")
  curve(P, ((850, 400), (890, 420), (930, 440), (980, 450), (1020, 450)), n: 8, paint: blu, thick: 3pt)
  // 昼夜与潜水图标
  circ(P, 568, 80, 22, fill: rgb("#f2d16b"), stroke: ink, sw: 0.8pt)
  tx(P, 568, 115, "白天", size: 8pt)
  circ(P, 568, 760, 22, fill: rgb("#cfd5e6"), stroke: ink, sw: 0.8pt)
  tx(P, 568, 795, "夜间", size: 8pt)
  // 箭头：觅食潜水
  arr(P, 330, 590, 420, 680, paint: red, thick: 1.2pt)
  tx(P, 300, 640, "觅食潜水", size: 8pt, fill: red)
  arr(P, 800, 590, 720, 680, paint: red, thick: 1.2pt)
  // 环境曲线（下降/上升的深度曲线）
  curve(P, ((140, 520), (240, 560), (340, 600), (420, 650)), n: 8, paint: rgb("#2a7fb5"), thick: 1.5pt, dash: "dashed")
  curve(P, ((1000, 520), (900, 560), (800, 600), (720, 650)), n: 8, paint: rgb("#2a7fb5"), thick: 1.5pt, dash: "dashed")
})
