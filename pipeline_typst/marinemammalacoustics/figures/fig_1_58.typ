// 图 1.58：理想化压力–时间曲线（SUS 波形定义）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 485
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 冲击波、气泡脉冲与时间常数示意
  ln(P, ((40, 350), (800, 350)), paint: luma(80), thick: 0.8pt)
  ln(P, ((40, 350), (40, 40)), paint: luma(80), thick: 0.8pt)
  // 冲击段：指数衰减
  let pw = ((55, 75), (65, 350), (75, 220), (95, 255), (125, 300), (170, 330), (230, 345))
  // 第一气泡：最小值→最大值
  let b1 = ((230, 345), (260, 320), (290, 260), (330, 180), (370, 120), (395, 135), (420, 190), (450, 280), (480, 335), (510, 345))
  // 第二气泡
  let b2 = ((510, 345), (540, 320), (580, 275), (620, 240), (660, 255), (700, 300), (740, 340), (780, 350))
  curve(P, pw, n: 6, paint: ink, thick: 1.8pt)
  curve(P, b1, n: 8, paint: ink, thick: 1.8pt)
  curve(P, b2, n: 8, paint: ink, thick: 1.8pt)
  // 垂直虚线：特征时刻
  for (xx, yy1, yy2) in ((65, 75, 350), (395, 120, 350), (620, 240, 350)) {
    ln(P, ((xx, yy1), (xx, 350)), paint: luma(120), thick: 0.7pt, dash: "dashed")
  }
  // 峰值与时间常数标注
  tx(P, 85, 60, "P_p", size: 9pt, anchor: "west")
  tx(P, 190, 80, "τ_pp", size: 9pt, anchor: "west")
  tx(P, 265, 260, "P_min", size: 8.5pt, anchor: "east")
  tx(P, 400, 95, "P_B", size: 9pt, anchor: "west")
  tx(P, 470, 330, "τ_BRT", size: 8.5pt, anchor: "west")
  tx(P, 530, 290, "B_pp", size: 8.5pt, anchor: "west")
  // 底部标注
  tx(P, 110, 385, "炸药装药", size: 8pt)
  tx(P, 395, 385, "首次气泡最大", size: 8pt)
  tx(P, 405, 415, "首次气泡最小", size: 8pt)
  tx(P, 620, 385, "二次气泡最大", size: 8pt)
  tx(P, 700, 455, "时间", size: 9pt)
  // 气泡形状示意
  for (cx, cy, r) in ((115, 450, 10), (330, 450, 18), (460, 450, 14), (620, 450, 16), (745, 450, 11)) {
    circ(P, cx, cy, r, fill: rgb("#dff0f8"), stroke: rgb("#2a7fb0"), sw: 0.8pt)
  }
})
