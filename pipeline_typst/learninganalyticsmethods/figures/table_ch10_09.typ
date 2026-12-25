// 原图：tables/ch10_09.png（933×1396px）。表 9：划分质量度量；底部保留被截入的下一行代码片段。
#set page(width: 335.88pt, height: 502.56pt, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en")
#place(top + left, dx: 1pt, dy: 1pt)[
  #table(
    columns: (1.35fr, 0.62fr, 0.72fr, 0.78fr, 2.9fr),
    align: (x, y) => if y == 0 { center + horizon } else if x <= 3 { left + horizon } else { left + horizon },
    stroke: (x, y) => if y == 0 {
      (top: 1.1pt + luma(70), bottom: 0.8pt + luma(70), left: 0.35pt + luma(150), right: 0.35pt + luma(150))
    } else {
      (top: 0.35pt + luma(150), bottom: 0.35pt + luma(150), left: 0.35pt + luma(150), right: 0.35pt + luma(150))
    },
    inset: (x: 3.2pt, y: 3.0pt),
    fill: (x, y) => if y == 0 { rgb("#e8eef7") } else { white },
    table.header([Name], [Abrv.], [Range], [Min/Max], [Interpretation]),
    [Point Biserial Correlation], [PBC], [[−1;1]], [Max], [Measure of the capacity of the clustering to reproduce the distances],
    [Hubert’s Gamma], [HG], [[−1;1]], [Max], [Measure of the capacity of the clustering to reproduce the distances (order of magnitude)],
    [Hubert’s Somers’ D], [HGSD], [[−1;1]], [Max], [Measure of the capacity of the clustering to reproduce the distances (order of magnitude) taking into account ties in distances],
    [Hubert’s C], [HC], [[0;1]], [Min], [Gap between the partition obtained and the best partition theoretically possible with this number of groups and these distances],
    [Average Silhouette Width], [ASW], [[−1;1]], [Max], [Coherence of assignments. High coherence indicates high between-group distances and strong within-group homogeneity],
    [Average Silhouette Width (weighted)], [ASWw], [[−1;1]], [Max], [As previous, for floating point weights],
    [Calinski-Harabasz index], [CH], [[0; +∞]], [Max], [Pseudo F computed from the distances],
    [Calinski-Harabasz index], [CHsq], [[0; +∞]], [Max], [As previous, but using squared distances],
    [Pseudo R2], [R2], [[0;1]], [Max], [Share of the discrepancy explained by the clustering solution (only to compare partitions with identical number of groups)],
    [Pseudo R2], [R2sq], [[0;1]], [Max], [As previous, but using squared distances],
  )
]
// 底部被截入的下一行代码（原文图如此）：5, legend.prop = 0.2, ylim = c(0, 10))
#place(top + left, dx: 96pt, dy: 480pt)[
  #set text(font: "DejaVu Sans Mono", size: 8.2pt)
  #text(fill: rgb("#ac0000"), "5")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "legend.prop")#text(fill: rgb("#667320"), " = ")#text(fill: rgb("#ac0000"), "0.2")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#667320"), "ylim")#text(fill: rgb("#667320"), " = ")#text(fill: rgb("#4658ab"), "c")#text(fill: rgb("#003a4f"), "(")#text(fill: rgb("#ac0000"), "0")#text(fill: rgb("#003a4f"), ", ")#text(fill: rgb("#ac0000"), "10")#text(fill: rgb("#003a4f"), "))")
]
