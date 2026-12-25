// 图 10.6：dl 算法的验证损失随函数评估次数的变化（灰色尖峰 + 基线散点 + 阈值虚线）
// 尖峰位置与高度按原图像素量取。
#set page(width: 14cm, height: 14cm * 1126 / 1134, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *
#import "fig-10-6-data.typ": spikes, dots

#let W = 1134
#let H = 1126
#let u = 14cm / W

// 确定性伪随机，用于补充基线上的密集小点
#let rnd(i) = calc.rem(calc.abs(calc.sin(i * 12.9898 + 4.1414) * 43758.5453), 1.0)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 顶部灰色分面标题条
  rect(u, 137.5, 29, 1105, 79, fill: rgb("#D9D9D9"), color: rgb("#4D4D4D"), thick: 1.1pt)
  lbl(u, 621, 55, [dl], size: 11.5pt)

  // 网格
  for x in (179.5, 300, 420.5, 541.5, 662.5, 783, 903.5, 1024) {
    seg(u, x, 79, x, 996.5, color: rgb("#EBEBEB"), thick: 0.6pt)
  }
  for y in (292, 575.5, 858.5) { seg(u, 137.5, y, 1104.5, y, color: rgb("#EBEBEB"), thick: 0.6pt) }

  // 灰色尖峰（从基线 y≈949 向上）
  for (x, ty) in spikes { seg(u, x, ty, x, 949, color: rgb("#B4B4B4"), thick: 1.3pt) }
  // 基线：灰色连接线与小散点
  seg(u, 170, 949, 1050, 949, color: rgb("#9E9E9E"), thick: 0.7pt)
  for i in range(0, 420) {
    let x = 175 + i * 2.08
    let yj = 949 - rnd(i) * 5
    circ(u, x, yj, 1.7, fill: luma(60), color: none)
  }
  for (x, y) in dots { circ(u, x, y, 1.9, fill: luma(45), color: none) }

  // 红/蓝水平阈值虚线
  seg(u, 160, 947, 1080, 947, color: rgb("#E4341E"), thick: 1.4pt, dash: (4pt, 3pt))
  seg(u, 160, 951.5, 1080, 951.5, color: rgb("#2E4FC4"), thick: 1.4pt, dash: (4pt, 3pt))

  // 竖直点线（停止准则处）
  seg(u, 222, 92, 222, 989, color: ink, thick: 1.3pt, dash: (1.2pt, 2.6pt))

  // 面板边框
  rect(u, 137.5, 79, 1104.5, 996.5, fill: none, color: rgb("#4D4D4D"), thick: 1.1pt)

  // 坐标轴刻度
  for (v, x) in ((0, 179.5), (250, 420.5), (500, 662.5), (750, 903.5)) {
    seg(u, x, 996.5, x, 1008, color: ink, thick: 1.1pt)
    lbl(u, x, 1035, v, size: 10.5pt)
  }
  for (v, y) in (("1.5", 292), ("1.0", 575.5), ("0.5", 858.5)) {
    seg(u, 128, y, 137.5, y, color: ink, thick: 1.1pt)
    lbl(u, 122, y + 1, v, size: 10.5pt, anchor: "east")
  }
  lbl(u, 45, 545, [验证损失], size: 12pt, rot: -90deg)
  lbl(u, 620, 1086, [函数评估次数], size: 12pt)
})
