// 图 2.47：待布放的两支气枪与 GI 气枪模型波形
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1138
#let H = 395
#let u = 0.01072
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 左侧：两支气枪（示意照片）；右侧：无/有注入器波形
  box(P, 25, 25, 300, 360, fill: rgb("#d9dde0"), stroke: luma(90), sw: 0.7pt)
  // 气枪示意（两个圆柱体）
  for (cx, cy) in ((100, 200), (220, 180)) {
    box(P, cx - 40, cy - 18, cx + 40, cy + 18, fill: luma(150), stroke: ink, sw: 0.7pt)
    circ(P, cx + 42, cy, 14, fill: luma(90), stroke: ink, sw: 0.7pt)
    ln(P, ((cx - 30, cy - 18), (cx - 30, cy + 50)), paint: ink, thick: 0.8pt)
    circ(P, cx - 30, cy + 52, 6, fill: luma(120), stroke: ink, sw: 0.6pt)
  }
  tx(P, 162, 50, "两支 60 in³ GI 枪", size: 8pt)
  // 右侧：波形 (GI inactive / active)
  sp-panel(P, 360, 35, 1100, 185, xmin: 0, xmax: 100, ymin: -1, ymax: 1, xt: (0, 20, 40, 60, 80, 100), xl: ("0", "20", "40", "60", "80", "100"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "相对振幅", gray: false, title: "GI（停用注入器）")
  sp-panel(P, 360, 225, 1100, 375, xmin: 0, xmax: 100, ymin: -1, ymax: 1, xt: (0, 20, 40, 60, 80, 100), xl: ("0", "20", "40", "60", "80", "100"), yt: (-1, 0, 1), yl: ("−1", "0", "1"), xlab: "时间 (ms)", ylab: "相对振幅", gray: false, title: "GI（启用注入器）")
  let w1 = ((365, 110), (376, 80), (382, 140), (390, 95), (400, 120), (414, 105), (460, 112), (560, 108), (780, 112), (1090, 110))
  curve(P, w1, n: 4, paint: ink, thick: 1pt)
  let w2 = ((365, 300), (376, 270), (382, 330), (390, 285), (400, 310), (414, 295), (440, 292), (462, 330), (474, 300), (500, 305), (560, 300), (780, 302), (1090, 300))
  curve(P, w2, n: 4, paint: ink, thick: 1pt)
})
