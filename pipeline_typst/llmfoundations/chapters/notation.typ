#import "../template.typ": *

#heading(level: 1, numbering: none)[符号说明]

#set par(first-line-indent: 0pt)
#show table.cell: set par(first-line-indent: 0pt)
#figure(
  kind: table,
  supplement: none,
  caption: none,
  table(
    columns: (auto, 1fr),
    align: (right, left),
    column-gutter: 1.4em,
    row-gutter: 0.9em,
    stroke: none,
    $a$ , [变量],
    $bold(a)$ , [行向量或矩阵],
    $bold(a)^top$ , [向量或矩阵 $bold(a)$ 的转置],
    $f(a)$ , [关于 $a$ 的函数],
    $max f(a)$ , [$f(a)$ 的最大值],
    $op("argmax")_a f(a)$ , [使 $f(a)$ 最大的 $a$ 值],
    $bold(x)$ , [模型的输入词元序列],
    $x_j$ , [位置 $j$ 处的输入词元],
    $bold(y)$ , [模型生成的输出词元序列],
    $y_i$ , [位置 $i$ 处的输出词元],
    [$|bold(x)|$（或 $|bold(y)|$）], [序列 $bold(x)$（或 $bold(y)$）的长度],
    $V$ , [词表],
    $theta$ , [模型参数],
    $op("Pr")(a)$ , [$a$ 的概率],
    $op("Pr")(a|b)$ , [给定 $b$ 时 $a$ 的条件概率],
    $op("Pr")(dot.op|b)$ , [给定 $b$ 时某变量的概率分布],
    $op("Pr")_theta (a)$ , [由 $theta$ 参数化的 $a$ 的概率],
    $bb(E)_(a tilde.op op("Pr")(a)) [f(a)]$ , [当 $a$ 服从分布 $op("Pr")(a)$ 时 $f(a)$ 的期望值],
    $bold(h)_t$ , [序列模型时间步 $t$ 处的隐藏状态],
    $bold(H)$ , [序列中所有隐藏状态按时间排列的矩阵],
    [$bold(Q)$、$bold(K)$、$bold(V)$], [注意力机制中的查询、键和值矩阵],
    $op("Softmax")(bold(A))$ , [将输入向量或矩阵 $bold(A)$ 归一化的 Softmax 函数],
    $cal(L)$ , [损失函数],
    $cal(D)$ , [用于训练或微调模型的数据集],
    $frac(partial cal(L), partial theta)$ , [损失函数 $cal(L)$ 关于参数 $theta$ 的梯度],
    $D_(upright("KL")) (p thin||thin q)$ , [分布 $p$ 与 $q$ 之间的 KL 散度],
  ),
)
