// 图 19.5：若干估计选项的相关网络（Correlation / EBICglasso / ggmModSelect / Relative importance 四联图）
// 原图 879×358 px；四面板共用同一布局，节点半径为 17.5 px；面板 1 为全连接相关网络，
// 面板 2–3 为正则化偏相关（EBICglasso / ggmModSelect），面板 4 为有向相对重要性网络。
#import "/figures/ch1922_util.typ": *
#let W = 879
#let H = 358
#let u = 13.6cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 5pt, fill: INK)
#let R0 = 17.5

// 单面板节点（按面板起点 ox 平移）
#let pnodes(ox) = (
  "Relatedness": (ox + 105, 44),
  "Emotion": (ox + 25, 213),
  "Competence": (ox + 70, 245),
  "Autonomy": (ox + 125, 220),
  "SRL": (ox + 196, 290),
  "Motivation": (ox + 105, 333),
)

#let panel-title(ox, txt) = {
  T(P, ox + 8, 15, txt, size: 4.6pt, anchor: "west")
}

// 无向边集与标签：w 为权重，lab 为显示文字（null 表示不标）
#let draw-panel(ox, edges, maxw: 0.6, lbl-fs: 3.4pt) = {
  let nodes = pnodes(ox)
  for e in edges {
    let (a, b, w, lab) = e
    QEDGE(P, u, nodes.at(a), nodes.at(b), R0, w, maxw: maxw)
  }
  for (name, xy) in nodes {
    QNODE(P, u, xy.at(0), xy.at(1), R0, name, fs: 2.8pt, stroke: 0.7pt + INK)
  }
  for e in edges {
    if e.at(3) != none {
      let (a, b, w, lab) = e
      let pa = nodes.at(a)
      let pb = nodes.at(b)
      let mx = (pa.at(0) + pb.at(0)) / 2
      let my = (pa.at(1) + pb.at(1)) / 2
      T(P, mx, my, lab, size: lbl-fs, fill: POS)
    }
  }
}

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // --- 面板 1：Correlation（全连接，15 条边）---
  panel-title(0, "Correlation")
  draw-panel(0, (
    ("Emotion", "Relatedness", 0.37, "0.37"),
    ("Competence", "Relatedness", 0.35, "0.35"),
    ("Autonomy", "Relatedness", 0.32, "0.32"),
    ("Motivation", "Relatedness", 0.47, "0.47"),
    ("SRL", "Relatedness", 0.15, "0.15"),
    ("Emotion", "Competence", 0.54, "0.54"),
    ("Emotion", "Autonomy", 0.51, "0.51"),
    ("Emotion", "Motivation", 0.44, "0.44"),
    ("Emotion", "SRL", 0.18, "0.18"),
    ("Competence", "Autonomy", 0.47, "0.47"),
    ("Competence", "Motivation", 0.41, "0.41"),
    ("Competence", "SRL", 0.15, "0.15"),
    ("Autonomy", "Motivation", 0.57, "0.57"),
    ("Autonomy", "SRL", 0.31, "0.31"),
    ("Motivation", "SRL", 0.21, "0.21"),
  ), maxw: 0.6)
  // --- 面板 2：EBICglasso（10 条偏相关边）---
  panel-title(221, "EBICglasso")
  draw-panel(221, (
    ("Emotion", "Relatedness", 0.11, "0.11"),
    ("Relatedness", "Competence", 0.08, "0.08"),
    ("Relatedness", "Autonomy", 0.13, "0.13"),
    ("Emotion", "Competence", 0.32, "0.32"),
    ("Competence", "Autonomy", 0.31, "0.31"),
    ("Emotion", "Motivation", 0.15, "0.15"),
    ("Competence", "Motivation", 0.30, "0.3"),
    ("Autonomy", "Motivation", 0.29, "0.29"),
    ("Autonomy", "SRL", 0.14, "0.14"),
    ("Motivation", "SRL", 0.13, "0.13"),
  ), maxw: 0.6)
  // --- 面板 3：ggmModSelect（10 条偏相关边，权重略有差异）---
  panel-title(442, "ggmModSelect")
  draw-panel(442, (
    ("Emotion", "Relatedness", 0.11, "0.11"),
    ("Relatedness", "Competence", 0.08, "0.08"),
    ("Relatedness", "Autonomy", 0.13, "0.13"),
    ("Emotion", "Competence", 0.32, "0.32"),
    ("Competence", "Autonomy", 0.32, "0.32"),
    ("Emotion", "Motivation", 0.14, "0.14"),
    ("Competence", "Motivation", 0.30, "0.3"),
    ("Autonomy", "Motivation", 0.29, "0.29"),
    ("Autonomy", "SRL", 0.15, "0.15"),
    ("Motivation", "SRL", 0.13, "0.13"),
  ), maxw: 0.6)
  // --- 面板 4：Relative importance（有向网络，箭头指向被预测节点）---
  panel-title(663, "Relative importance")
  let ox = 663
  let nodes = pnodes(ox)
  let dirs = (
    ("Emotion", "Relatedness", 0.06, "0.06"),
    ("Competence", "Relatedness", 0.11, "0.11"),
    ("Autonomy", "Relatedness", 0.31, "0.31"),
    ("Motivation", "Relatedness", 0.09, "0.09"),
    ("SRL", "Relatedness", 0.09, "0.09"),
    ("Relatedness", "Emotion", 0.69, "0.69"),
    ("Competence", "Emotion", 0.29, "0.29"),
    ("Autonomy", "Emotion", 0.14, "0.14"),
    ("Motivation", "Emotion", 0.22, "0.22"),
    ("Relatedness", "Competence", 0.51, "0.51"),
    ("Emotion", "Competence", 0.10, "0.10"),
    ("Autonomy", "Competence", 0.22, "0.22"),
    ("Motivation", "Competence", 0.25, "0.25"),
    ("SRL", "Competence", 0.12, "0.12"),
    ("Relatedness", "Autonomy", 0.17, "0.17"),
    ("Emotion", "Autonomy", 0.28, "0.28"),
    ("Competence", "Autonomy", 0.19, "0.19"),
    ("Motivation", "Autonomy", 0.25, "0.25"),
    ("SRL", "Autonomy", 0.06, "0.06"),
    ("Relatedness", "Motivation", 0.68, "0.68"),
    ("Emotion", "Motivation", 0.16, "0.16"),
    ("Competence", "Motivation", 0.13, "0.13"),
    ("Autonomy", "Motivation", 0.42, "0.42"),
    ("SRL", "Motivation", 0.05, "0.05"),
    ("Relatedness", "SRL", 0.14, "0.14"),
    ("Emotion", "SRL", 0.02, "0.02"),
    ("Competence", "SRL", 0.09, "0.09"),
    ("Autonomy", "SRL", 0.29, "0.29"),
    ("Motivation", "SRL", 0.24, "0.24"),
  )
  for e in dirs {
    let (a, b, w, lab) = e
    QARROW(P, u, nodes.at(a), nodes.at(b), R0, w, maxw: 1.7)
  }
  for (name, xy) in nodes {
    QNODE(P, u, xy.at(0), xy.at(1), R0, name, fs: 2.8pt, stroke: 0.7pt + INK)
  }
  for e in dirs {
    let (a, b, w, lab) = e
    let pa = nodes.at(a)
    let pb = nodes.at(b)
    let mx = (pa.at(0) + pb.at(0)) / 2
    let my = (pa.at(1) + pb.at(1)) / 2
    T(P, mx + 2, my - 2, lab, size: 2.3pt, fill: POS)
  }
})
