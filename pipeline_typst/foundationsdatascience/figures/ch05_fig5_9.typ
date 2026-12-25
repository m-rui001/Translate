// 图 5.9：Boosting 算法伪代码（纯文字与公式）
#set page(width: 15cm, height: 9.42cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1534.0
#let PH = 964.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  draw.content(P(20, 25), anchor: "north-west", text(size: 14pt)[*Boosting 算法*])

  draw.content(P(125, 105), anchor: "north-west", text(size: 11pt)[
    给定由 $n$ 个带标签样本组成的样本集 $S$，将每个样本 $bold(x)_i$ 的权重\
    初始化为 $w_i = 1$。令 $bold(w) = (w_1, ..., w_n)$。
  ])
  draw.content(P(125, 290), anchor: "north-west", text(size: 11pt)[
    对 $t = 1, 2, ..., t_0$ 执行
  ])
  draw.content(P(240, 365), anchor: "north-west", text(size: 11pt)[
    在加权样本 $(S, bold(w))$ 上调用弱学习器，得到假设 $h_t$。
  ])
  draw.content(P(240, 490), anchor: "north-west", text(size: 11pt)[
    将 $h_t$ 误分类的每个样本的权重乘以 $alpha = frac(frac(1, 2) + gamma, frac(1, 2) - gamma)$，\
    其余权重保持不变。
  ])
  draw.content(P(125, 670), anchor: "north-west", text(size: 11pt)[结束])
  draw.content(P(125, 775), anchor: "north-west", text(size: 11pt)[
    输出分类器 $"MAJ"(h_1, ..., h_(t_0))$，它对弱学习器返回的假设进行多数投票。\
    假设 $t_0$ 为奇数，因此不会出现平票。
  ])
})
