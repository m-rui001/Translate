// 图 19.6：国家网络及比较（Finland / Austria / Difference 三联图）
// 边权重表示相关大小，颜色表示符号：蓝色为正，红色为负。原图 906×281 px。
#import "/figures/ch1922_util.typ": *
#let W = 906
#let H = 281
#let u = 13.8cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 4pt, fill: INK)
#let R0 = 15

#let pnodes(ox) = (
  "Relatedness": (ox + 135, 44),
  "Emotion": (ox + 38, 161),
  "Competence": (ox + 101, 185),
  "Autonomy": (ox + 187, 161),
  "SRL": (ox + 268, 211),
  "Motivation": (ox + 134, 252),
)

// 单面板：边（a,b,w,pos）+ 标签文字 + 节点 + 标题
#let cmp-panel(ox, title, edges, maxw: 0.52) = {
  let nodes = pnodes(ox)
  for e in edges {
    let (a, b, w, pos, ..) = e
    QEDGE(P, u, nodes.at(a), nodes.at(b), R0, w, pos: pos, maxw: maxw)
  }
  for (name, xy) in nodes {
    QNODE(P, u, xy.at(0), xy.at(1), R0, name, fs: 2.3pt, stroke: 0.8pt + INK)
  }
  for e in edges {
    if e.len() >= 5 {
      let (a, b, w, pos, lab) = e
      let pa = nodes.at(a)
      let pb = nodes.at(b)
      let mx = (pa.at(0) + pb.at(0)) / 2
      let my = (pa.at(1) + pb.at(1)) / 2
      T(P, mx, my, lab, size: 2.0pt, fill: if pos { POS } else { NEG })
    }
  }
  T(P, ox + 8, 15, title, size: 4.8pt, anchor: "west")
}

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // --- Finland ---
  cmp-panel(0, "芬兰", (
    ("Emotion", "Relatedness", 0.15, true, "0.15"),
    ("Relatedness", "Competence", 0.13, true, "0.13"),
    ("Relatedness", "Autonomy", 0.14, true, "0.14"),
    ("Motivation", "Relatedness", 0.10, true, "0.10"),
    ("SRL", "Relatedness", 0.05, true, "0.05"),
    ("Emotion", "Competence", 0.31, true, "0.31"),
    ("Emotion", "Autonomy", 0.18, true, "0.18"),
    ("Emotion", "Motivation", 0.15, true, "0.15"),
    ("Competence", "Autonomy", 0.32, true, "0.32"),
    ("Competence", "Motivation", 0.30, true, "0.30"),
    ("Competence", "SRL", 0.15, true, "0.15"),
    ("Autonomy", "Motivation", 0.29, true, "0.29"),
    ("Autonomy", "SRL", 0.14, true, "0.14"),
    ("Motivation", "SRL", 0.13, true, "0.13"),
  ))
  // --- Austria ---
  cmp-panel(318, "奥地利", (
    ("Emotion", "Relatedness", 0.11, true, "0.11"),
    ("Relatedness", "Competence", 0.08, true, "0.08"),
    ("Relatedness", "Autonomy", 0.32, true, "0.32"),
    ("Emotion", "Competence", 0.31, true, "0.31"),
    ("Emotion", "Motivation", 0.15, true, "0.15"),
    ("Competence", "Autonomy", 0.31, true, "0.31"),
    ("Competence", "Motivation", 0.30, true, "0.30"),
    ("Autonomy", "Motivation", 0.29, true, "0.29"),
    ("Autonomy", "SRL", 0.14, true, "0.14"),
    ("Motivation", "SRL", 0.13, true, "0.13"),
  ))
  // --- Difference：蓝正红负 ---
  cmp-panel(624, "Difference", (
    ("Emotion", "Relatedness", 0.04, true, "0.04"),
    ("Relatedness", "Competence", 0.07, true, "0.07"),
    ("Relatedness", "Autonomy", 0.07, true, "0.07"),
    ("Motivation", "Relatedness", 0.04, true, "0.04"),
    ("SRL", "Relatedness", -0.04, false, "-0.04"),
    ("Emotion", "Competence", 0.06, true, "0.06"),
    ("Emotion", "Autonomy", 0.05, true, "0.05"),
    ("Emotion", "Motivation", 0.10, true, "0.10"),
    ("Competence", "Autonomy", 0.02, true, "0.02"),
    ("Competence", "Motivation", -0.02, false, "-0.02"),
    ("Competence", "SRL", 0.13, true, "0.13"),
    ("Autonomy", "Motivation", -0.09, false, "-0.09"),
    ("Autonomy", "SRL", 0.13, true, "0.13"),
    ("Motivation", "SRL", 0.07, true, "0.07"),
    ("Emotion", "SRL", -0.25, false, "-0.25"),
  ))
})
