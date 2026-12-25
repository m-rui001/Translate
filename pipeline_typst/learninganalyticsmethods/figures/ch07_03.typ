// ch07_03：二分类混淆矩阵（Predicted/Actual values × High/Low，含 TN/FP/FN/TP）
// 原图 410×306 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 410
#let H = 306
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  T(P, 302, 16, "预测", size: 14.25pt, weight: "bold")
  T(P, 302, 47, "值", size: 14.25pt, weight: "bold")
  T(P, 254, 102, "高", size: 13.33pt)
  T(P, 351, 102, "低", size: 13.33pt)
  T(P, 155, 168, "高", size: 13.33pt)
  T(P, 158, 255, "低", size: 13.33pt)
  T(P, 46, 197, "实际", size: 13.79pt, weight: "bold")
  T(P, 46, 228, "值", size: 13.79pt, weight: "bold")
  R(P, 205, 125, 402, 298, fill: none, stroke: 1.6pt + rgb("#7F7F7F"))
  L(P, 303, 125, 303, 298, stroke: 1.6pt + rgb("#7F7F7F"))
  L(P, 205, 212, 402, 212, stroke: 1.6pt + rgb("#7F7F7F"))
  T(P, 254, 169, "TN", size: 14.71pt, weight: "bold")
  T(P, 352, 169, "FP", size: 14.71pt, weight: "bold")
  T(P, 254, 255, "FN", size: 14.71pt, weight: "bold")
  T(P, 352, 255, "TP", size: 14.71pt, weight: "bold")
})
