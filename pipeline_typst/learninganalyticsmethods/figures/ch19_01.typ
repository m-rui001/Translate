// 图 19.1：使用默认设置的网络（qgraph 默认色盲主题，边宽正比于正则化偏相关）
// 原图 693×469 px；6 个节点、10 条正相关边，节点位置与边宽按原图量取。
#import "/figures/ch1922_util.typ": *
#let W = 693
#let H = 469
#let u = 12.6cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 8.5pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  let nodes = (
    "Relatedness": (329, 48),
    "Emotion": (79, 267),
    "Competence": (215, 307),
    "Autonomy": (421, 268),
    "SRL": (651, 355),
    "Motivation": (318, 413),
  )
  // 边：名称、权重（正则化偏相关，取图 19.2 标注值）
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
  QNET(P, u, nodes, edges, r: 27, fs: 5.0pt, maxw: 0.32)
})
