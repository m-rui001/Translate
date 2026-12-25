// 图 19.2：使用自定义设置的网络（标题、vsize=9、显示边权、cut=0.10、minimum=0.05）
// 原图 736×486 px；节点位置与边权标签按原图逐项量取。
#import "/figures/ch1922_util.typ": *
#let W = 736
#let H = 486
#let u = 12.6cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 8.5pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  let nodes = (
    "Relatedness": (368, 73),
    "Emotion": (83, 271),
    "Competence": (255, 307),
    "Autonomy": (466, 278),
    "SRL": (695, 378),
    "Motivation": (369, 433),
  )
  let edges = (
    ("Emotion", "Relatedness", 0.11),
    ("Relatedness", "Competence", 0.08),
    ("Relatedness", "Autonomy", 0.13),
    ("Emotion", "Competence", 0.32),
    ("Competence", "Autonomy", 0.31),
    ("Emotion", "Motivation", 0.15),
    ("Competence", "Motivation", 0.30),
    ("Autonomy", "Motivation", 0.29),
    ("Autonomy", "SRL", 0.14),
    ("Motivation", "SRL", 0.13),
  )
  QNET(P, u, nodes, edges, r: 31, fs: 5.0pt, maxw: 0.32)
  // 边权标签（沿用原图绝对坐标）
  T(P, 222, 197, "0.11")
  T(P, 311, 216, "0.08")
  T(P, 419, 195, "0.13")
  T(P, 156, 318, "0.32")
  T(P, 338, 339, "0.31")
  T(P, 225, 391, "0.15")
  T(P, 316, 411, "0.3")
  T(P, 407, 406, "0.29")
  T(P, 587, 341, "0.14")
  T(P, 547, 405, "0.13")
  T(P, 368, 22, "两国合并", size: 8.8pt)
})
