// 表 19.3：中心性指标估计（bootnet centralTable 输出前 3 行与末尾 3 行）
// 原图 943×284 px；索引列 + Graph/Type/Node/Measure/Value。
#let W = 943
#let H = 284
#let u = 13.6cm / W
#set page(width: W * u, height: H * u, margin: 0pt, fill: white)
#set text(font: "Arial", size: 7.6pt, fill: rgb("#1a1a1a"))
#let ROWS = (
  ("1", "Graph 1", "NA", "Relatedness", "Betweenness", "-0.6172134"),
  ("2", "Graph 1", "NA", "Competence", "Betweenness", "0.7715167"),
  ("3", "Graph 1", "NA", "Autonomy", "Betweenness", "1.6973368"),
  ("4..21", "", "", "", "", ""),
  ("22", "Graph 1", "NA", "Emotion", "ExpectedInfluence", "-0.3710702"),
  ("23", "Graph 1", "NA", "Motivation", "ExpectedInfluence", "0.7079431"),
  ("24", "Graph 1", "NA", "SRL", "ExpectedInfluence", "-1.2029339"),
)
#place(top + left, dx: 0.30cm, dy: 0.28cm, table(
  columns: (1.05cm, 1.75cm, 1.05cm, 2.15cm, 3.35cm, 3.25cm),
  stroke: 0.35pt + rgb("#c8c8c8"),
  inset: (x: 4pt, y: 3.2pt),
  align: (left, left, left, left, left, right),
  table.header(..("", "Graph", "Type", "Node", "Measure", "Value").map(c => text(c))),
  ..ROWS.flatten().map(c => text(c)),
))
