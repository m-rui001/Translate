// 图 19.8：边权重网络（图中直接标出每条边的正则化偏相关大小）
// 原图 698×473 px；6 个节点、15 条边（含极弱边），边标签置于两节点连线中点。
#import "/figures/ch1922_util.typ": *
#let W = 698
#let H = 473
#let u = 12.6cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  let nodes = (
    "Relatedness": (333, 42),
    "Emotion": (44, 268),
    "Competence": (218, 303),
    "Autonomy": (432, 267),
    "SRL": (652, 372),
    "Motivation": (324, 426),
  )
  let edges = (
    ("Emotion", "Relatedness", 0.03, "0.03"),
    ("Relatedness", "Competence", 0.05, "0.05"),
    ("Relatedness", "Autonomy", 0.07, "0.07"),
    ("Relatedness", "Motivation", 0.10, "0.1"),
    ("Relatedness", "SRL", 0.03, "0.03"),
    ("Emotion", "Competence", 0.12, "0.12"),
    ("Emotion", "Autonomy", 0.05, "0.05"),
    ("Emotion", "Motivation", 0.09, "0.09"),
    ("Emotion", "SRL", 0.04, "0.04"),
    ("Competence", "Autonomy", 0.10, "0.1"),
    ("Competence", "Motivation", 0.11, "0.11"),
    ("Competence", "SRL", 0.09, "0.09"),
    ("Autonomy", "Motivation", 0.06, "0.06"),
    ("Autonomy", "SRL", 0.02, "0.02"),
    ("Motivation", "SRL", 0.02, "0.02"),
  )
  for e in edges {
    let (a, b, w, lab) = e
    QEDGE(P, u, nodes.at(a), nodes.at(b), 29, w, maxw: 0.24)
  }
  for (name, xy) in nodes {
    QNODE(P, u, xy.at(0), xy.at(1), 29, name, fs: 5.0pt)
  }
  for e in edges {
    let (a, b, w, lab) = e
    let pa = nodes.at(a)
    let pb = nodes.at(b)
    let mx = (pa.at(0) + pb.at(0)) / 2
    let my = (pa.at(1) + pb.at(1)) / 2
    T(P, mx, my, lab, size: 5.0pt)
  }
})
