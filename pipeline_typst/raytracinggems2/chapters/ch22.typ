// 第 22 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(22, [加权蓄水池采样：对数据流随机采样])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Chris Wyman　NVIDIA
]
#heading(level: 2)[摘要]
蓄水池采样（reservoir sampling）是一族算法：给定含 N 个元素的流，可单趟随机选出 K 个元素的子集。通常 K 是较小常数，而 N 不必预先知道。

#heading(level: 2)[22.1　引言]
我们介绍加权蓄水池采样——一种已被充分研究 \[2, 8\] 但图形学界大多不了解的算法，它能高效地从数据流中随机采样元素。随着实时光线追踪普及，GPU 可能从处理光线或三角形流转向处理随机样本、路径或其他随机数据流，此时加权蓄水池采样成为关键工具。经过数十年研究，已有多种蓄水池采样变体，分别优化不同（有时冲突）的性质：输入元素可带均匀或非均匀权重；输出可有放回或无放回（即允许重复）；在各种假设下可快进数据流实现次线性运行时间、最小化所需随机熵、以超过 100% 的概率选择元素，或达到 O(K + K log(N\/K)) 的最优运行时间。复杂变体超出本章范围，但应认识到蓄水池采样提供了一份灵活的选择菜单，取决于所需性质。这一丰富历史源于许多领域都处理流数据：例如管理现代互联网流量，多数参与者没有资源存储哪怕流中极小比例；再如更早的 1980 年代，输入数据常从开盘磁带机顺序流式读取。

#fig([图 22-1], [加权蓄水池采样处理元素 Ei 的流，并按给定权重 wi 的比例增量选取子集。算法变体可以……], image("../figures/ch22_fig01.png", width: 11.98cm))
EN　Ei+1　Ei　Ei–1　E2　E1

#align(center, image("../figures/ch22_eq02.png", width: 10.93cm))
#note([随机熵,甚至可跳过处理全部 N 个元素。])
#heading(level: 2)[22.2　在计算机图形学中的应用]
蓄水池采样在实时图形学中被反复重新发现。例如它是随机透明度 \[5, 10\] 单趟变体的基础——对半透明三角形流随机选取片元子集；Lin 与 Yuksel \[6\] 用简单变体按所需分布追踪阴影光线；Bitterli 等人 \[1\] 用蓄水池采样为时空重要性重采样流传统计量。

#heading(level: 2)[22.3　问题描述]
设想元素流 Ei（1 ≤ i ≤ N），如图 22-1。流算法在给定时刻处理元素 i：j \< i 的元素已处理过，除非复制到局部临时变量，否则不再驻留内存；j ；i 的元素尚未到达处理器。加权蓄水池采样增量构建蓄水池 R，它是已见元素（E1 到 Ei–1）中随机选出的 K 元子集。对每个流元素，Ei 要么被丢弃，要么插入 R（可能替换已有条目）；被替换的样本即被遗忘，如同从未进入过蓄水池。一般地，若 Ej 的选取权重为 wj，则（对 j \< i）Ej ∈ R 的概率与其相对权重 $"wj" / Σ_(k<i) "wk"$ 成比例。处理完总权重 $W = Σ_(k ≤ N) "wk"$ 的流后，Ej ∈ R 的概率与 wj\/W 成比例；若 K = 1，概率恰为 wj\/W。

#heading(level: 2)[22.4　有放回与无放回蓄水池采样]
渲染中通常希望独立同分布（i.i.d.）样本以保证无偏性。在蓄水池采样中，这意味着选中 Et 的概率不能因 Es 是否被选而改变；若强制 s ≠ t，它们可能不再独立。用蓄水池采样术语说，有放回采样显然给出独立性，因为任一输入可在蓄水池中出现多次。幸运的是，有放回蓄水池采样更容易。理论文献中多数论文优化的是无放回蓄水池采样，感兴趣的读者可自行查阅。先聚焦蓄水池大小 K = 1 时理解有放回算法：有放回样本是 i.i.d.，因此以 K = 1 运行算法三次所得样本，与以 K = 3 运行一次所得样本同分布。

22.5　有放回采样的简单算法

#heading(level: 2)[22.5　有放回采样的简单算法]
对 K = 1，蓄水池是元组 R = {R, ws}，含当前选中元素 R 与已见元素权重和 $"ws" = Σ_(k<i) "wk"$，处理流前初始化为 {∅, 0}。之后对每个权重 wi ≥ 0 的流元素 Ei，给定均匀随机变量 ξ，蓄水池更新如下：

```
    update(Ei,wi)
```
#align(center, image("../figures/ch22_eq03.png", width: 3.00cm))
当 wi = 0 时应保持蓄水池不变。由于 IEEE-754 NaN（非数）行为这会自然发生，但对不符合规范的硬件上 w1 = 0 的情形可能需要显式检查以保证该行为。用归纳法易证，处理 N 个元素后该更新算法以概率 $"wi" / Σ_(k ≤ N) "wk"$ 选择 Ei：N = 1 时以概率 w1\/w1 = 1 选中 E1（若 w1 = 0 则概率为 0）。处理第 i 步元素 Ei 前，假定蓄水池含 ${"Ej", Σ_(k<i) "wk"}$，其中 Ej 以概率 $"wj" / Σ_(k<i) "wk"$ 被选中；按设计，update() 以概率 $"wi" / Σ_(k<i) "wk" + "wi" / Σ_(k<i) "wk" = "wi" / Σ_(k ≤ i) "wk"$ 选择 Ei。　(22.1)

或者它以概率 $1 – "wi"/Σ_(k<i) "wk" + (Σ_(k ≤ i) "wk" – "wi")/Σ_(k<i) "wk" = (Σ_(k<i) "wk")/Σ_(k ≤ i) "wk"$ 把先前选中的 Ej 留在蓄水池中。　(22.2)　由于 Ej 先前以概率 $"wj"/Σ_(k<i) "wk"$ 被选中，其最终权重为 $("wj"/Σ_(k<i) "wk") · (Σ_(k<i) "wk"/Σ_(k ≤ i) "wk") = "wj"/Σ_(k ≤ i) "wk"$。　(22.3)　于是蓄水池中以所需概率保留 Ei 或 Ej。

#heading(level: 2)[22.6　K \> 1 的加权蓄水池采样]
把上节算法扩展到蓄水池多于一个条目（有放回）很直接：蓄水池为 {{R1, …, RK}, ws}，初始化为 {{∅, …, ∅}, 0}，流更新变为：

```
  update(Ei,wi)
```
#align(center, image("../figures/ch22_eq04.png", width: 3.09cm))
#heading(level: 2)[22.7　一个有趣性质]
蓄水池采样的一个关键性质是：可在不重新处理输入流的情况下合并多个独立蓄水池。这在某些无法重放数据流的流式场景中至关重要。合并两个蓄水池 {R1, w1} 与 {R2, w2} 得 {R, w1 + w2}，其中以概率 w1\/(w1 + w2) 取 R = R1，否则 R = R2。

#heading(level: 2)[22.8　延伸阅读]
维基百科的蓄水池采样页面 \[9\] 是很好的延伸阅读起点。这里给出的算法是维基百科中简化的“A-Chao”\[2\]。其他变体避免存储权重和 ws，但不够直观；由于渲染器常需权重和归一化，存储该和看起来很有用。不过指数化随机变量的变体对体积传输可能有用。蓄水池采样的大量早期研究出现在生物统计学中（如 Chao \[2\]），常被付费墙阻隔且含领域专门术语。Tillé \[7\] 是涵盖蓄水池采样的优秀统计学参考；强烈推荐 Efraimidis 与 Spirakis 的工作，其中包含多种蓄水池变体的比较与综述 \[3, 4\]，且对非统计学家大体可读。

领域术语;Tillé \[7\] 是涵盖蓄水池采样的良好统计参考。

#heading(level: 2)[参考文献]
#refentry("[1]", [Bitterli, B., Wyman, C., Pharr, M., Shirley, P., Lefohn, A., and Jarosz, W. Spatiotemporal reservoir resampling for real-time ray tracing with dynamic direct lighting. ACM Transactions on Graphics, 39(4):148:1–148:17, 2020. DOI: 10.1145\/3386569.3392481.])
#refentry("[2]", [Chao, M. T. A general purpose unequal probability sampling plan. Biometrika, 69(3):653–656, 1982. DOI: 10.2307\/2336002.])
#refentry("[3]", [Efraimidis, P. Weighted random sampling over data streams. Computing Research Repository (CoRR), arXiv, https:\/\/arxiv.org\/abs\/1012.0256, 2010.])
#refentry("[4]", [Efraimidis, P. and Spirakis, P. Weighted random sampling with a reservoir. Information Processing Letters, 97(3):181–185, 2006. DOI: 10.1016\/j.ipl.2005.11.003.])
#refentry("[5]", [Enderton, E., Sintorn, E., Shirley, P., and Lubke, D. Stochastic transparency. In Symposium on Interactive 3D Graphics and Games, pages 157–164, 2010. DOI: 10.1145\/1730804.1730830.])
#refentry("[6]", [Lin, D. and Yuksel, C. Real-time rendering with lighting grid hierarchy. In Symposium on Interactive 3D Graphics and Games, 8:1–8:10, 2019. DOI: 10.1145\/3321361.])
#refentry("[7]", [Tillé, Y. Sampling Algorithms. Springer-Verlog, 2006. DOI: 10.1007\/0-387-34240-0.])
#refentry("[8]", [Vitter, J. Random sampling with a reservoir. ACM Transactions on Mathematical Software, 11(1):37–57, 1985. DOI: 10.1145\/3147.3165.])
#refentry("[9]", [Wikipedia. Reservoir sampling. https:\/\/en.wikipedia.org\/wiki\/Reservoir\_sampling. Accessed January 6, 2021.])
#refentry("[10]", [Wyman, C. Exploring and expanding the continuum of oit algorithms. In High Performance Graphics, pages 1–11, 2016. DOI: 10.2312\/hpg.20161187.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
