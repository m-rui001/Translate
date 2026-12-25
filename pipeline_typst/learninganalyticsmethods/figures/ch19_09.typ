// 图 19.9：性别网络及比较（Male / Female / Difference 三联图）
// 原图 896×271 px；布局与图 19.6 相同，Difference 面板正边浅蓝、负边浅红。
#import "/figures/ch1922_util.typ": *
#let W = 896
#let H = 271
#let u = 13.8cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 4pt, fill: INK)
#let R0 = 15

#let pnodes(ox) = (
  "Relatedness": (ox + 144, 40),
  "Emotion": (ox + 45, 159),
  "Competence": (ox + 105, 185),
  "Autonomy": (ox + 183, 161),
  "SRL": (ox + 264, 210),
  "Motivation": (ox + 131, 253),
)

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
  // --- Male ---
  cmp-panel(0, "Male", (
    ("Emotion", "Relatedness", 0.11, true, "0.11"),
    ("Relatedness", "Competence", 0.08, true, "0.08"),
    ("Relatedness", "Autonomy", 0.41, true, "0.41"),
    ("SRL", "Relatedness", 0.04, true, "0.04"),
    ("Emotion", "Competence", 0.32, true, "0.32"),
    ("Emotion", "Autonomy", 0.20, true, "0.20"),
    ("Emotion", "Motivation", 0.15, true, "0.15"),
    ("Competence", "Autonomy", 0.31, true, "0.31"),
    ("Competence", "Motivation", 0.30, true, "0.30"),
    ("Competence", "SRL", 0.12, true, "0.12"),
    ("Autonomy", "Motivation", 0.29, true, "0.29"),
    ("Autonomy", "SRL", 0.14, true, "0.14"),
    ("Motivation", "SRL", 0.13, true, "0.13"),
  ))
  // --- Female ---
  cmp-panel(304, "Female", (
    ("Emotion", "Relatedness", 0.18, true, "0.18"),
    ("Relatedness", "Competence", 0.04, true, "0.04"),
    ("Relatedness", "Autonomy", 0.32, true, "0.32"),
    ("Emotion", "Competence", 0.32, true, "0.32"),
    ("Emotion", "Motivation", 0.15, true, "0.15"),
    ("Competence", "Autonomy", 0.31, true, "0.31"),
    ("Competence", "Motivation", 0.30, true, "0.30"),
    ("Autonomy", "Motivation", 0.29, true, "0.29"),
    ("Autonomy", "SRL", 0.14, true, "0.14"),
    ("Motivation", "SRL", 0.13, true, "0.13"),
  ))
  // --- Difference：边权差异很小，颜色很浅 ---
  cmp-panel(606, "Difference", (
    ("Emotion", "Relatedness", 0.04, true, "0.04"),
    ("Relatedness", "Competence", 0.04, true, "0.04"),
    ("Relatedness", "Autonomy", -0.04, false, "-0.04"),
    ("Emotion", "Competence", 0.02, true, "0.02"),
    ("Emotion", "Autonomy", 0.03, true, "0.03"),
    ("Emotion", "Motivation", 0.02, true, "0.02"),
    ("Competence", "Autonomy", 0.01, true, "0.01"),
    ("Competence", "Motivation", 0.01, true, "0.01"),
    ("Autonomy", "Motivation", 0.01, true, "0.01"),
    ("Autonomy", "SRL", 0.01, true, "0.01"),
    ("Motivation", "SRL", 0.01, true, "0.01"),
  ), maxw: 0.12)
})
