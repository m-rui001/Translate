#text-box("1.1", "阳性预测值", [
Ioannidis 引入了阳性预测值（Positive Predictive Value，PPV），即：如果一项研究显示出统计显著的结果，其背后确实存在真实效应的条件概率。换句话说，它衡量的是显著阳性结果实际上为真阳性的频率。这一比例受四个因素影响：

#v(0.2em)
#let factorlist = (
  [a.　*研究前先验概率*（R）：即使在检验之前，被检验关系为真的概率；],
  [b.　*统计功效*（1 − β）：如果所假设的关系为真，找到支持性证据的概率；],
  [c.　*第一类错误率*（α）：如果所假设的关系为假，仍找到支持性证据的概率；],
  [d.　*偏倚率*（u）：结果被偏向阳性的程度，或通过发表偏倚，或通过主动操纵。],
)
#grid(columns: (1fr,), row-gutter: 0.45em, ..factorlist)

#v(0.3em)
无偏倚时，PPV 等于：

$ "PPV" = ((1 - beta) R) / ((1 - beta) R + alpha) $

然而，偏倚会增加阳性观察的总数，因此 PPV 为：

$ "PPV" = ((1 - beta) R + u beta R) / ((1 - beta) R + u beta R + alpha (1 - u) + u) $

下表给出正文所述不同情景下的 PPV。

#v(0.3em)
#align(center, text(size: 9pt)[
  #table(
    columns: (1.1fr, 1.1fr, 1.1fr, 0.9fr, 0.9fr),
    stroke: (x, y) => if y == 0 { (top: 0.7pt + luma(70), bottom: 0.6pt + luma(70)) } else { (bottom: 0.35pt + luma(200)) },
    inset: 3.5pt,
    align: center + horizon,
    fill: (x, y) => if y == 0 { rgb("#efe9e1") } else { white },
    table.header([*统计功效*], [*研究前先验*], [*第一类错误率*], [*偏倚*], [*PPV*]),
    [60%], [50% (1:1)], [0.05], [0], [0.92],
    [60%], [10% (1:9)], [0.05], [0], [0.57],
    [60%], [10% (1:9)], [0.05], [30%], [0.19],
  )
])
])
