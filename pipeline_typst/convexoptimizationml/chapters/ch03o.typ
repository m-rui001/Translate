#import "../template.typ": *

#sec("3.13", "公平分类器及其与 GAN 的联系")

#lead("回顾")[上一节中，我们介绍了最后一个机器学习应用：公平分类器。作为公平分类器的一个例子，我们考虑了再犯预测器，其任务是预测有先前犯罪记录的感兴趣个体是否会在两年内再犯；见图 3.47。]

为避免差别对待（一个著名的公平概念），我们让敏感属性不作为输入的一部分。为解决另一个公平概念（差别影响，简称 DI），我们在常规优化（只考虑预测准确率）中引入正则项，从而得到：

#eqn("3.270", $ min_w 1/m sum_(i=1)^m ell_"CE"(y^((i)), hat(y)^((i))) + lambda dot I(Z; hat(Y)) $)

#pit([], [其中 $lambda >= 0$ 是平衡预测准确率（体现在交叉熵损失中）与量化公平约束（体现在 $I(Z; hat(Y))$ 中）的正则化因子。记住 $I(Z; hat(Y)) = 0$ 是确保 $"DI" = 1$ 的充分条件。在上一节末尾，我们声称可以用优化参数 $w$ 表达互信息 $I(Z; hat(Y))$，从而使我们能够训练由 $w$ 参数化的模型。我们还提到，将构造的可表达优化与 GAN 有密切联系。])

#fig("3.47", [简单再犯预测器：从 $x = (x_1, x_2)$ 预测再犯分数 $hat(y)$。这里 $x_1$ 表示先前犯罪记录数；$x_2$ 表示犯罪类型（轻罪或重罪）；$z$ 是白人（$z = 0$）与黑人（$z = 1$）之间的种族类型。], image("../figures/fig-3.47.png", width: 55%))

#lead("内容提要")[本节将支持这一论断。具体而言，将涵盖以下四方面内容：首先探索互信息与我们在题 8.4 引入的著名散度度量——Kullback-Leibler（KL）散度——之间的有趣联系；在此基础上，应用凸优化的最优性条件（由 KKT 条件完整刻画），证明 $I(Z; hat(Y))$ 可以用模型参数 $w$ 表达；接着把可表达的优化转化为可实现形式，从而给出求解优化的具体方式；最后与 GAN 作类比。]

#lead2([互信息与 KL 散度的联系])[互信息的定义有两种版本。第一种基于我们在 3.2 节提到的香农熵；第二种用 KL 散度表示。这里采用第二种版本来探索互信息与 KL 散度的联系（Cover, 1999）：]

#eqn("3.271", $ I(Z; hat(Y)) := "KLD"(P_(hat(Y), Z), P_(hat(Y)) P_Z). $)

#pit([], [仔细想想，这个定义有直观意义。注意 $Z$ 与 $hat(Y)$ 的独立蕴涵 $P_(hat(Y), Z) = P_(hat(Y)) P_Z$，进而导致 $"KLD"(P_(hat(Y), Z), P_(hat(Y)) P_Z) = 0$，从而 $I(Z; hat(Y)) = 0$。])

#lead2([对 (3.271) 的处理])[从 (3.271) 出发，可以将互信息表达为：]

#eqn("3.272", $ mat(delim: "(", I(Z; hat(Y)) &= "KLD"(P_(hat(Y), Z), P_(hat(Y)) P_Z); &= sum_(hat(y) in hat(cal(Y)), z in cal(Z)) P_(hat(Y), Z)(hat(y), z) log(P_(hat(Y), Z)(hat(y), z))/(P_(hat(Y))(hat(y)) P_Z(z)); &= sum_(hat(y) in hat(cal(Y)), z in cal(Z)) P_(hat(Y), Z)(hat(y), z) log(P_(hat(Y), Z)(hat(y), z))/(P_(hat(Y))(hat(y))) + sum_(z in cal(Z)) P_Z(z) log(1/(P_Z(z))); &= sum_(hat(y) in hat(cal(Y)), z in cal(Z)) P_(hat(Y), Z)(hat(y), z) log(P_(hat(Y), Z)(hat(y), z))/(P_(hat(Y))(hat(y))) + H(Z) ) $)

#pit([], [其中等号 (a) 来自 KL 散度的定义；(b) 来自全概率公式；(c) 来自香农熵的定义。])

现在定义最后一行中蓝色标出的项为：

#eqn("3.273", $ D^*(hat(y), z) := (P_(hat(Y), Z)(hat(y), z))/(P_(hat(Y))(hat(y))). $)

由于全概率公式，$D^*(hat(y), z)$ 关于 $z$ 应满足和为一约束：

#eqn("3.274", $ sum_z D^*(hat(y), z) = 1 quad forall hat(y). $)

#lead2([通过函数优化表示互信息])[除了 $D^*(hat(y), z)$ 之外，可以考虑另一个只满足和为一约束 (3.274) 的函数，比如 $D(hat(y), z)$。事实证明，在最大化下式的意义下，$D^*(hat(y), z)$ 是这样的 $D(hat(y), z)$ 中的最优选择：]

#eqn("3.275", $ sum_(hat(y), z) P_(hat(Y), Z)(hat(y), z) log D(hat(y), z), $)

#pit([], [这为用 $w$ 表达 $I(Z; hat(Y))$ 提供了洞见。为看清这一点，用如下定理正式陈述 $D^*(hat(y), z)$ 确实是最优选择。])

#nicebox("定理")[互信息 $I(Z; hat(Y))$（体现在 (3.272) 最后一行）可以表示为如下函数优化：]
#eqs("3.276", $ I(Z; hat(Y)) = H(Z) + max_(D(hat(y), z) : sum_z D(hat(y), z) = 1) sum_(hat(y), z) P_(hat(Y), Z)(hat(y), z) log D(hat(y), z). $)
#pit([证明：], [证明依赖我们在第二部分学习的内容：凸优化的最优性条件。注意优化 (3.276) 关于 $D(dot, dot)$ 是凸的，因为对数函数是凹的且凸性在加性下保持。因此，通过检查 KKT 条件（凸优化的最优性条件），可以证明最优的 $D(dot, dot)$ 确实满足 (3.273) 和 (3.274)。考虑拉格朗日函数：])
#eqs("3.277", $ L(D(hat(y), z), nu(hat(y))) = sum_(hat(y), z) P_(hat(Y), Z)(hat(y), z) log D(hat(y), z) + sum_(hat(y)) nu(hat(y))(1 - sum_z D(hat(y), z)) $)
#pit([], [其中 $nu(hat(y))$ 表示关于等式约束的拉格朗日乘子。考虑 KKT 条件：])
#eqs("3.278", $ (d L(D(hat(y), z), nu(hat(y))))/(d D(hat(y), z)) |_(D = D_"opt", nu = nu_"opt") = (P_(hat(Y), Z)(hat(y), z))/(D_"opt"(hat(y), z)) - nu_"opt"(hat(y)) = 0; $)
#eqs("3.279", $ sum_z D_"opt"(hat(y), z) = 1. $)
#pit([], [因此得到 $D_"opt"(hat(y), z) = (P_(hat(Y), Z)(hat(y), z))/(nu_"opt"(hat(y)))$。将其代入 (3.279)，得到：])
#eqs("3.280", $ sum_z D_"opt"(hat(y), z) = (sum_z P_(hat(Y), Z)(hat(y), z))/(nu_"opt"(hat(y))) = 1, $)
#pit([], [进而得到：])
#eqs("3.281", $ nu_"opt"(hat(y)) = sum_z P_(hat(Y), Z)(hat(y), z) = P_(hat(Y))(hat(y)). $)
#pit([], [结合 (3.278)，得到：])
#eqs("3.282", $ D_"opt"(hat(y), z) = (P_(hat(Y), Z)(hat(y), z))/(nu_"opt"(hat(y))) = (P_(hat(Y), Z)(hat(y), z))/(P_(hat(Y))(hat(y))) = D^*(hat(y), z). $)
#pit([], [这就完成了定理的证明。 #h(1fr) ∎])

#lead2([如何用 $w$ 表达 $I(Z; hat(Y))$？])[我们已经完成用 $w$ 表达 $I(Z; hat(Y))$ 了吗？还没有。这是因为 (3.276) 中出现的 $P_(hat(Y), Z)(hat(y), z)$ 不可获得。为解决该问题，我们依赖经验分布：]

#eq([$ Q_(hat(Y), Z)(hat(y)^((i)), z^((i))) = 1/m quad forall i in \{1, ..., m\}. $])

#pit([], [实践中经验分布很可能是均匀的，因为 $hat(y)^((i))$ 是实值的，因此 $(hat(y)^((i)), z^((i)))$ 对以高概率唯一。通过用另一个参数，比如 $theta$，参数化函数 $D(dot, dot)$，可以将 $I(Z; hat(Y))$ 近似为：])

#eqn("3.283", $ I(Z; hat(Y)) approx H(Z) + max_(theta : sum_z D_theta(hat(y), z) = 1) sum_(i=1)^m 1/m log D_theta(hat(y)^((i)), z^((i))). $)

#pit([], [基于函数优化 (3.276) 的上述参数化，现在可以近似地用 $w$ 和 $theta$ 表达 $I(Z; hat(Y))$。])

#lead2([可实现优化（Cho et al., 2020）])[注意 (3.283) 中 $H(Z)$ 与引入的优化变量 $(w, theta)$ 无关。因此，我们出发的基于互信息（MI）的优化 (3.270) 可以（近似地）转化为：]

#eqn("3.284", $ min_w max_(theta : sum_z D_theta(hat(y), z) = 1) 1/m (sum_(i=1)^m ell_"CE"(y^((i)), hat(y)^((i))) + lambda sum_(i=1)^m log D_theta(hat(y)^((i)), z^((i)))). $)

#pit([], [目标函数是 $(w, theta)$ 的函数，因此是可实现的，例如通过著名神经网络实现。由于是“min max”，可以应用我们在 2.2 节学习的梯度下降变体，即交替梯度下降：给定 $w$，通过内层优化更新 $theta$；然后给定更新后的 $theta$，通过外层优化重新更新 $w$；如此迭代直到收敛。])

#lead2([公平分类器的架构])[可实现优化 (3.284) 的架构如图 3.48 所示。在分类器之上，引入一个新实体，称为判别器，它对应内层优化。在判别器中，希望找到使 $1/m sum_(i=1)^m log D_theta(hat(y)^((i)), z^((i)))$ 最大的 $theta^*$。另一方面，分类器希望最小化该项。因此 $D_theta(hat(y), z)$ 可以看作从预测 $hat(y)$ 中弄清 $z$ 的能力。注意分类器为了公平希望最小化该能力，而判别器目标相反。因此对 $D_theta(hat(y), z)$ 可作的一个自然解释是：它捕获在给定 $hat(y)$ 时 $z$ 确实是真实敏感属性的概率。这里应用 softmax 函数确保和为一约束。]

#fig("3.48", [基于 MI 的公平分类器架构。预测输出 $hat(y)$ 被送入判别器，目标是弄清敏感属性 $z$。判别器输出 $D_theta(hat(y), z)$ 可解释为 $hat(y)$ 属于属性 $z$ 的概率。这里应用 softmax 函数确保和为一约束。], image("../figures/fig-3.48.png", width: 60%))

#lead2([与 GAN 的类比])[由于分类器和判别器相互竞争，可以与 Goodfellow 的 GAN 作类比，其中生成器和判别器也像两人博弈一样竞争。虽然公平分类器和 GAN 在性质上高度相似，但二者角色不同。详细区别见图 3.49。]

#fig("3.49", [基于 MI 的公平分类器 vs. GAN：二者在结构上相似（如图 3.48 所示），但角色不同。], image("../figures/fig-3.49.png", width: 65%))

#lead("展望")[现在完成了公平分类器的优化表述。下一节将研究如何求解优化 (3.284)，以及如何通过 TensorFlow 实现。]
