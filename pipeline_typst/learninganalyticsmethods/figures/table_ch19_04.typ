// 表 19.4：6 个节点的中心性指标表（Degree / Strength / Betweenness / Closeness / Eigenvector / Leverage）
// 原图 937×250 px。
#let W = 937
#let H = 250
#let u = 13.6cm / W
#set page(width: W * u, height: H * u, margin: 0pt, fill: white)
#set text(font: "Arial", size: 7.6pt, fill: rgb("#1a1a1a"))
#let ROWS = (
  ("Relatedness", "5.00", "0.40", "0.00", "1.89", "0.22", "-3.43"),
  ("Competence", "5.00", "1.07", "6.00", "3.27", "0.55", "1.35"),
  ("Autonomy", "5.00", "0.90", "10.00", "3.63", "0.47", "1.07"),
  ("Emotion", "5.00", "0.62", "0.00", "2.58", "0.36", "-0.42"),
  ("Motivation", "5.00", "0.91", "0.00", "3.16", "0.49", "1.11"),
  ("SRL", "5.00", "0.37", "0.00", "1.88", "0.21", "-5.38"),
)
#place(top + left, dx: 0.30cm, dy: 0.28cm, table(
  columns: (2.25cm, 1.55cm, 1.55cm, 2.05cm, 1.75cm, 1.95cm, 1.55cm),
  stroke: 0.35pt + rgb("#c8c8c8"),
  inset: (x: 4pt, y: 3.2pt),
  align: (left, right, right, right, right, right, right),
  table.header(..("Var", "Degree", "Strength", "Betweenness", "Closeness", "Eigenvector", "Leverage").map(c => text(c))),
  ..ROWS.flatten().map(c => text(c)),
))
