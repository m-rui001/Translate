// 第 21 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(21, [离散分布采样的别名方法])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Chris Wyman　NVIDIA
]
#heading(level: 2)[摘要]
别名法（alias method）是一种众所周知的算法，可借助简单预计算查找表从任意离散概率分布以常数时间采样。我们发现许多人从未学过这一方法，因此简要介绍其概念，并说明这种查找表很容易生成。

#heading(level: 2)[21.1　引言]
渲染时我们常需对离散概率分布采样，例如按入射强度比例从任意环境贴图采样。一种广泛使用的技术是反转累积分布函数 \[2\]：对可解析求逆的函数很理想，但对表列分布（如环境贴图）需要 O(log N) 二分查找。若可以承受预计算查找表，别名法 \[5\] 提供一种简单、常数时间的任意离散分布采样算法。不过预计算使其在只从分布中取少量样本或分布不断变化时不那么理想。

#heading(level: 2)[21.2　基本直觉]
先回顾不用别名法时通常如何生成样本。设想图 21-1 的离散分布：各箱具有任意实数值权重，我们要按相对权重随机采样。使用传统累积分布函数（CDF）反转，先建立离散 CDF（图 21-1），取均匀随机数……

#fig([图 21-1], [左：简单离散分布。中：其离散累积分布函数。右：该分布的别名表。], image("../figures/ch21_fig01.svg", width: 11.98cm))
ξ ∈ \[0, 1)，放在 y 轴上，选择它落入的第一个箱（从左到右）。示例权重和为 16，故 ξ ≤ 5\/16 选黑箱，5\/16 \< ξ ≤ 1\/2 选浅灰箱，等等。此例找到 ξ 对应箱很直接，最多三次比较；但若从光探针采样，线性搜索每个箱代价很高，即便快速二分查找也要数十次比较且内存访问不连贯。表反转本质上是取随机值后在表列 CDF 中逐项问“你对应我的样本吗？”，优化在于设计好的查找。而别名法问：“权重均匀时不就容易了？”均匀权重下可无须查找直接随机选箱。显然我们权重不等，但可想象按均匀权重（如平均权重）采样：低于平均权重的会被过采样，高于平均的会被欠采样。能否在选择后修正该误差？若选中了过采样箱，有时可切换到欠采样箱。这看似可行：按平均权重采样时，欠采样与过采样量相等。图 21-1 还展示把分布权重重组为等大箱的表，我们称其为别名表（尽管该术语略有歧义）。采样时先均匀选一个箱，用随机 ξ ∈ \[0, 1) 按阈值 τ 检查是否因过采样而切换：若 ξ ≥ τ，切换到另一个箱。

#heading(level: 2)[21.3　别名方法]
21.3　别名法

#heading(level: 2)[21.4　别名表构建]
21.4　别名表构建

#fig([图 21-2], [从左上离散分布构建别名表的步骤。蓝线为平均权重。], image("../figures/ch21_fig02.svg", width: 11.98cm))
由于已排序，最大权重样本 j 高于平均权重（ωj ≥ ⟨ω⟩），最小权重样本 i 满足 ωi ≤ ⟨ω⟩，这保证 τ ≤ 1，且只需两个样本即可填满元组（因 ωi + ωj ≥ ⟨ω⟩）；也保证创建 {τ, i, j} 后样本 i 的全部权重已在表中完全计入，而 j 的权重因部分进入新元组而减少。为何每元组只需两个样本？注意步骤 4 可能把 ωj 降到 ⟨ω⟩ 以下——换言之，我们并非像挖掘机搬土那样把高权重样本的“多余”概率刮到低权重样本，而是主动确保合并两个样本就形成完整元组，即使原最高权重样本被留成低于平均权重。图 21-2 展示由稍复杂分布构建别名表的过程：每步恰好创建一个别名表元组，N 个离散值需 N 步；最后一步只剩一个样本，十分平凡。

#heading(level: 2)[21.5　延伸阅读与资源]
别名法是著名算法，许多资源都有讨论。许多入门统计学教材与维基百科是很好的起点。Walker 的原论文 \[5\] 相当易读；Vose \[4\] 给出 O(N) 建表方法，指出无需任何排序即可提供 21.4 节的保证；Devroye \[1\] 给出清晰而更理论化的讨论；Schwarz \[3\] 有一个出色的网页，含清晰伪代码与插图，详述别名法、Vose 的 O(N) 构建以及数值稳定性讨论。

O(N) 建表,观察到无需额外条件即可满足 21.4 节保证。

#heading(level: 2)[参考文献]
#refentry("[1]", [Devroye, L. Non-Uniform Random Variate Generation. Springer-Verlag, 1986. http:\/\/luc.devroye.org\/rnbookindex.html.])
#refentry("[2]", [Pharr, M., Jacob, W., and Humphreys, G. Physically Based Rendering: From Theory to Practice. Morgan Kaufmann, 3rd edition, 2016. http:\/\/www.pbr-book.org\/.])
#refentry("[3]", [Schwarz, K. Darts, dice, and coins: Sampling from a discrete distribution. https:\/\/www.keithschwarz.com\/darts-dice-coins\/, 2011. Accessed January 6, 2021.])
#refentry("[4]", [Vose, M. A linear algorithm for generating random numbers with a given distribution. IEEE Transactions on Software Engineering, 17(9):972–975, 1991. DOI: 10.1109\/32.92917.])
#refentry("[5]", [Walker, A. J. An efficient method for generating discrete random variables with general distributions. ACM Transactions on Mathematical Software, 3(3):253–256, 1977. DOI: 10.1145\/355744.355749.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
