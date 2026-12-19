#heading(level: 1, numbering: none)[符号说明] <chap:notation>

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 0.1* #h(0.4em) 命名约定]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([记号], [说明],),
    table.hline(),
    [$cal(X) subset.eq bb(R)^D$], [输入空间（例如特征）],
    [$cal(Y) subset.eq bb(R)^M$], [输出空间（例如类别）],
    [$cal(S)_k subset.eq bb(R)^(D_k)$], [第 $k$ 层或第 $k$ 个状态的输出空间],
    [$cal(W) subset.eq bb(R)^P$], [权重空间],
    [$Lambda subset.eq bb(R)^Q$], [超参数空间],
    [$Theta subset.eq bb(R)^R$], [分布参数空间，logit 空间],
    [$N$], [训练样本数量],
    [$T$], [优化迭代次数],
    [$bold(x) in cal(X)$], [输入向量],
    [$bold(y) in cal(Y)$], [目标向量],
    [$bold(s)_k in cal(S)_k$], [第 $k$ 个状态向量],
    [$bold(w) in cal(W)$], [网络（模型）权重],
    [$bold(lambda) in Lambda$], [超参数],
    [$bold(theta) in Theta$], [分布参数，logits],
    [$pi in \[ 0 \, 1 \]$], [概率值],
    [$bold(pi) in triangle.stroked.t^M$], [概率向量],
  )]]
] 

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 0.2* #h(0.4em) 命名约定（续）]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 2,
    align: (left,left,),
    table.header([记号], [说明],),
    table.hline(),
    [$f$], [网络函数],
    [$f \( dot.op \; bold(x) \)$], [固定 $bold(x)$ 后的网络函数],
    [$L$], [目标函数],
    [$ell$], [损失函数],
    [$kappa$], [核函数],
    [$phi.alt$], [输出嵌入，充分统计量],
    [$upright(s t e p)$], [Heaviside 阶跃函数],
    [$upright(l o g i s t i c)_sigma$], [温度为 $sigma$ 的 logistic 函数],
    [$upright(l o g i s t i c)$], [$upright(l o g i s t i c)_1$ 的简写],
    [$p_(bold(theta))$], [参数为 $bold(theta)$ 的模型分布],
    [$rho$], [$cal(X) times cal(Y)$ 上的数据分布],
    [$rho_(cal(X))$], [$cal(X)$ 上的数据分布],
    [$bold(mu) \, sigma^2$], [均值与方差],
    [$Z$], [随机噪声变量],
  )]]
]
