// ============================================================
// 图 5.2 —— 人机交互模型的三维立方体分类空间：
// 认知编码（Cognitive Coding：Spatial/Verbal）、
// 知觉模态（Perceptual Modality：Visual/Auditory）、
// 处理阶段（Processing Stage：Perception/Cognition/Responding：Manual/Vocal）
// 原图：figures/fig_5_2.png（1173×804 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1173
#let H = 804
#let wcm = 13
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")
#let st = (paint: ink, thickness: 3.2pt, join: "round")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 10pt)

// 线段
#let ln(a, b, t: 3.2pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: ink, thickness: t, join: "round"))
}
// 文字
#let tx(x, y, body, size: 10pt, weight: "regular") = {
  draw.content(P(x, y), anchor: "center", text(size: size, weight: weight, fill: ink)[#body])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 前表面（2×2） =================
  ln((357, 276), (667, 276))
  ln((357, 570), (667, 570))
  ln((357, 276), (357, 570))
  ln((667, 276), (667, 570))
  ln((512, 276), (512, 570)) // 竖直中线
  ln((357, 423), (667, 423)) // 水平中线

  // ================= 顶面（透视，2×2） =================
  ln((357, 276), (540, 12))
  ln((667, 276), (932, 12))
  ln((540, 12), (932, 12))
  ln((512, 276), (736, 12))   // 顶面竖向分隔
  ln((448, 144), (800, 144))  // 顶面横向分隔

  // ================= 右表面（透视，2×2） =================
  ln((932, 12), (932, 408))
  ln((932, 408), (667, 570))
  ln((795, 144), (795, 488))  // 右面竖向分隔（按上下边缘插值）
  ln((667, 423), (932, 210))  // 右面横向分隔

  // ================= 面内文字 =================
  tx(432, 348, [环境])
  tx(440, 496, [焦点])

  // ================= 坐标轴标签 =================
  // 左：Cognitive Coding
  ln((190, 306), (190, 592))
  draw.line(P(190, 296), P(178, 322), P(202, 322), fill: ink, stroke: none, close: true)
  draw.line(P(190, 604), P(178, 578), P(202, 578), fill: ink, stroke: none, close: true)
  tx(78, 432, [认知], weight: "bold")
  tx(78, 470, [编码], weight: "bold")
  tx(270, 362, [空间])
  tx(270, 506, [言语])

  // 下：Perceptual Modality
  ln((358, 678), (669, 678))
  draw.line(P(348, 678), P(374, 666), P(374, 690), fill: ink, stroke: none, close: true)
  draw.line(P(679, 678), P(653, 666), P(653, 690), fill: ink, stroke: none, close: true)
  tx(452, 620, [视觉])
  tx(590, 620, [听觉])
  tx(496, 732, [知觉], weight: "bold")
  tx(496, 770, [通道], weight: "bold")

  // 右：Processing Stage（沿深度方向的斜双箭头）
  ln((858, 606), (1082, 392))
  draw.line(P(852, 614), P(864, 580), P(886, 602), fill: ink, stroke: none, close: true)
  draw.line(P(1088, 384), P(1054, 396), P(1076, 418), fill: ink, stroke: none, close: true)
  tx(795, 556, [知觉])
  tx(895, 478, [认知])
  tx(1052, 360, [反应])
  tx(1085, 532, [加工], weight: "bold")
  tx(1085, 570, [阶段], weight: "bold")
  tx(1046, 112, [手动])
  tx(1046, 236, [发声])
}, length: 1cm)
