// 第 9 章  Support Vector Machines and Support Vector Regression
// 自动生成，请勿手改；修改 translated/ch09_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 9 章　支持向量机与支持向量回归

== 9.1　支持向量机简介

支持向量机(SVM)是最流行且高效的监督统计机器学习算法之一,由 Vapnik(1995)于 20 世纪 90 年代向计算机科学界提出,主要用于分类问题。它的多功能性在于它可以学习非线性决策曲面,并且在预测变量数量很多时即使案例数量很少也能表现良好。这使得 SVM 对处理广泛问题非常有吸引力,例如语音识别、文本分类、图像识别、人脸检测、故障卡检测、垃圾邮件分类、信用评级分析、癌症和糖尿病分类等(Attewell et al. 2015; Byun and Lee 2002)。SVM 的大部分基础工作由 Vladimir Vapnik 在 20 世纪 60 年代于苏联攻读博士论文期间奠定。随后 Vapnik 于 1990 年移居美国与 AT&T 合作。1992 年,Bernhard E. Boser、Isabelle M. Guyon 和 Vladimir N. Vapnik 建议将核技巧应用于最大间隔超平面,以捕获分类问题中的非线性。最后,Cortes 和 Vapnik(1995)以更高效的模式向世界介绍了 SVM,自 20 世纪 90 年代中期以来,SVM 一直是统计机器学习中非常流行的主题。

SVM 方法通过将观测(数据)表示为空间中的点来工作:将不同类别(类别)的原始观测映射,使它们被尽可能宽的明显间隔分开。新观测的预测通过将这些观测映射到同一空间来完成,并根据它们落入间隔的哪一侧分配到某个类别。

SVM 方法在分类非线性可分模式方面非常高效,部分原因在于利用了上一章解释的核技巧:通过使用预测变量的函数扩大特征空间,将原始输入信息变换到高维特征空间;这使得可以容纳类别之间的非线性边界,而不会显著增加计算成本。

如上所述,SVM 是一种监督学习方法,这意味着当数据没有因变量或输出变量 $(y)$ 时无法实施。此外,需要指出的是,SVM 背后的数学已经存在很长时间且相当复杂,但该方法的流行是非常近期的。该方法流行的原因主要有三个:(a) 计算能力的提高;(b) 大量证据表明该方法具有高预测性能;(c) 许多语言中可用的用户友好库能够实现 SVM 方法。因此,SVM 已应用于从社会科学到自然科学的许多领域,因为它不仅用于预测分类变量的任务,也用于预测连续输出。

SVM 的数学最初是为分类二元输出而发展的,因此这种应用更流行、更容易理解。然而,也有证据表明 SVM 在预测连续输出和新颖性检测方面表现良好。SVM 的能力可归因于以下事实:(a) 它是一种基于核的算法,具有稀疏解,因为新输入的预测是通过在训练数据点的子集上求核函数值来完成的;(b) 模型参数估计对应于凸优化问题,这意味着它们总是提供全局最优(Bishop 2006)。

首先,我们将研究用于分类的 SVM,然后研究用于预测连续输出的 SVM。为了更好地理解 SVM,理解其前身很重要,即最大间隔分类器和支持向量分类器。最大间隔分类器是一种简单而优雅的二元输出分类方法,它假设类别可由线性边界分开。然而,该方法无法应用于许多数据集,因为它需要类别可由线性边界分开的强假设。支持向量分类器是最大间隔分类器的扩展,它允许错误分类部分训练数据,从而创建具有合理宽度(间隔)的可分线性边界,对过拟合更鲁棒。最后,支持向量机是支持向量分类器的推广,它借助核扩大特征空间,使用非线性边界对观测分类(James et al. 2013)。

== 9.2　超平面

超平面是维数(基数)比其原始空间少 1 的子空间。这意味着 $p$ 维空间的超平面具有 $p - 1$ 维子空间。在图 9.1(左)中,我们可以看到二维空间,其超平面是一条直线,即平坦的一维子空间;而在图 9.1(右)中是三维空间,其超平面是一个平面,即平坦的二维子空间。尽管当原始空间维数为四或更高时难以可视化超平面,但它仍然适用于 $(p - 1)$ 维平坦子空间(James et al. 2013)。在更高维中,将超平面视为 $(p - 1)$ 维子空间的仿射族的一个成员是有用的(仿射空间的外观和行为与线性空间非常相似,但不要求包含原点),使得整个空间被划分为这些族子空间。

#figx("figures/ch09_9_Fig1.png", "9.1", [二维(左)和三维(右)中的超平面], width: 16.30cm)

从数学角度看,超平面定义为(James et al. 2013)

#eqn("9.1")[$ beta_0 + beta_1 X_1 + beta_2 X_2 + beta_3 X_3 = 0 $]

其中参数为 $beta_0$、$beta_1$、$beta_2$ 和 $beta_3$。(9.1)"定义"了一个超平面,因为任何满足(9.1)的 $bold(X) = (X_1, X_2, X_3)^T$ 都是超平面中的一个点。式(9.1)是一个平面的方程,因为在三维中,如前所述,超平面是一个平面,如图 9.1(右)所示。

对于 $p$ 维空间,生成的超平面维数为 $p - 1$,它只是(9.1)的扩展:

#eqn("9.2")[$ beta_0 + beta_1 X_1 + beta_2 X_2 + dots.h + beta_p X_p = 0 $]

同样,满足(9.2)的 $p$ 维空间中的任何点 $bold(X) = (X_1, X_2, dots, X_p)^T$ 都定义一个 $(p - 1)$ 维超平面,这意味着超平面由满足(9.2)的那些 $bold(X)$ 点构成(James et al. 2013)。而那些不满足(9.2)的 $bold(X)$ 点,例如

#eqn("9.3")[$ beta_0 + beta_1 X_1 + beta_2 X_2 + dots.h + beta_p X_p < 0 $]

满足(9.3)的点位于超平面的一侧。类似地,对应于

#eqn("9.4")[$ beta_0 + beta_1 X_1 + beta_2 X_2 + dots.h + beta_p X_p > 0 $]

的 $bold(X)$ 点将位于超平面的另一侧。这意味着我们可以将超平面视为一种将 $p$ 维空间分成两半的机制。只需计算(9.2)左端的符号,就可以确定一个点位于超平面的哪一侧(James et al. 2013)。图 9.2 显示了二维空间中的超平面。

#figx("figures/ch09_9_Fig2.png", "9.2", [显示超平面 $1 + 2 X_1 + 3 X_2 = 0$。蓝色区域是满足 $1 + 2 X_1 + 3 X_2 > 0$ 的点集,红色区域是满足 $1 + 2 X_1 + 3 X_2 < 0$ 的点集(James et al. 2013)], width: 12.06cm)

== 9.3　最大间隔分类器

假设我们测量了一个训练样本,配对为 $(y_i, bold(x)_i^T)$,$i = 1, 2, dots, n$,其中 $y_i$ 是样本 $i$ 的响应变量(输出),$bold(x)_i^T = (x_(i 1), dots, x_(i p))$ 是在样本 $i$ 中测量的 $p$ 维预测变量(输入)向量。我们还假设响应变量是二元的(两类),编码为 1 代表类别 1,−1 代表类别 2。形式为

#eqn("9.5")[$ f (bold(x)_i) = beta_0 + bold(x)_i^("T") bold(beta) $]

的拟合函数可用于基于训练数据集构建分类器,其中 $beta_0$ 是截距项,$bold(beta)^T = (beta_1, dots, beta_p)$ 是构建所需分类器需要估计的 beta 系数(权重)。一旦估计出 beta 系数 $(hat(beta)_0, hat(bold(beta)))$,就可以用它们预测包含 $bold(x)_(i *)^T = (x_(i 1 *), dots, x_(i p *))$ 作为预测变量的测试观测的输出。这个新测试观测的预测标记为 1,如果 $hat(f)(bold(x)_(i *)) = hat(beta)_0 + bold(x)_(i *)^T hat(bold(beta))$ 为正;标记为 −1,如果 $hat(f)(bold(x)_(i *))$ 为负。$hat(f)(bold(x)_(i *))$ 用 beta 系数的估计计算。在估计所需 beta 系数之前,我们暂时假设训练数据集在预测变量空间中线性可分,这意味着至少存在一组 beta 系数参数 $(beta_0, bold(beta))$,使得使用(9.5)中的函数,对于 $y_i = -1$ 的观测有 $f(bold(x)_i) < 0$,对于 $y_i = 1$ 的观测有 $f(bold(x)_i) > 0$,从而对所有训练观测有 $y_i f(bold(x)_i) > 0$(Bishop 2006)。

假设评估了 40 个玉米杂交种是否具有某种病害(存在为 1,不存在为 −1),并且除了感兴趣的产量外,还在每个杂交种中测量了两个预测变量 $(x_1, x_2)$,它们可能是与该病害相关的标记。图 9.3 显示这 40 个观测可以被一条直线分为两类,即可以构造一个能够完美分类训练数据集两类的超平面。从图 9.3 可以看出,1(绿色点)和 −1(蓝色点)各自位于由两个预测变量定义的二维空间中相当不同的区域。因此,可以用一条位于 1(绿色点)和 −1(蓝色点)之间的分界线完美分离训练数据。然而,图 9.3 中使用了三条可能的分界线(两条虚线和一条连续线)来完美分离两类,当然,可以用无限多条分界线进行分离。因此,感兴趣的问题是:如何选择分界线,使我们能够完美分离训练样本,并且还能以低误分类率分类新样本?这个问题的答案并不难,但也并不简单,因为当数据模式与图 9.3 相似时,存在许多可能的分界线。

#figx("figures/ch09_9_Fig3.png", "9.3", [具有超平面 $1.3467 + 0.9927 x_1 - 1.9779 x_2 = 0$ 的合成线性可分数据集。蓝点对应于响应为 −1 的个体,绿点对应于响应等于 1 的个体。注意黑色虚线是正确分类两类的许多可能线性超平面中的两个。黑色连续线对应于最优超平面;红色虚线对应于最大间隔边界,相对于其余线,它们在预测新点时起最大作用], width: 13.59cm)

用方程表示,该超平面具有以下性质:

#eqn(none)[$ beta_0 + bold(x)_i^("T") bold(beta) < 0 med "if" med y_i = - 1 \, $]

以及

#eqn(none)[$ beta_0 + bold(x)_i^("T") bold(beta) > 0 med "if" med y_i = 1 . $]

在其等价表述中,超平面可以表达为

#eqn(none)[$ y_i (beta_0 + bold(x)_i^("T") bold(beta)) > 0 $]

对所有 $i = 1, 2, dots, n$。找到这个分离超平面后,就构建了一个自然的分类器,测试观测根据它们位于超平面的哪一侧进行分类;如上所述,测试观测 $bold(x)_(i *)$ 用于计算 $hat(f)(bold(x)_(i *)) = hat(beta)_0 + bold(x)_(i *)^T hat(bold(beta))$:如果 $hat(f)(bold(x)_(i *))$ 为负,则分类为类别 −1;如果为正,则分类为类别 1。$hat(f)(bold(x)_(i *))$ 的大正值(或负值)表明我们可以对 $bold(x)_(i *)$ 的类别分配更有信心,而接近零的值表明我们应对 $bold(x)_(i *)$ 的类别分配不那么确定。因此,基于分离超平面的分类器需要定义线性决策边界(James et al. 2013)。

对于具有类似图 9.3 模式的数据,最大间隔分类器通过在决策边界两侧各建立一条平行线且与决策边界等距来解决寻找"最佳"决策边界的问题。这两条线应尽可能远离,同时注意任何观测都位于它们之间的空间内。两条线之间的空间称为间隔,它是一种"缓冲区",也常称为街道宽度。更可取的术语是最大间隔或最大街道宽度,因为直观上它似乎会提高正确分类甚至未用于训练的新观测的机会。换句话说,策略是找到将数据分成两组的"街道",使街道尽可能宽,并找出对应于该街道"中位线"的方程。我们的决策根据点相对于这条中位线的位置作出。

图 9.4a、b 显示了间隔 $(M)$,即任意点到超平面的距离,而整个街道宽度为 $2 M$。接触该边界的点是支持向量(在图 9.4a 中,所示圆和三角形是支持向量;在图 9.4b 中,它们是绿色和蓝色点),每个类别必须至少有一个支持向量。这里,实线使距离最大化,因此它是最好的。仅用支持向量就可以定义最大间隔超平面,因此它们提供了一种非常紧凑的存储分类模型的方式,即使预测变量数量非常大。

#figx("figures/ch09_9_Fig4.png", "9.4", [存在两个可分类别时的最大间隔超平面。最大间隔超平面显示为虚线。间隔是从虚线到实线上任意点的距离。支持向量是每个类别中接触最大间隔超平面的点,每个类别必须至少有一个支持向量。在 (a) 中两类是圆和三角形,在 (b) 中两类是绿色和蓝色点], width: 16.30cm)

用于寻找正确支持向量的算法依赖于向量几何,并涉及下面将要解释的新颖数学。

=== 9.3.1　最大间隔分类器的推导

假设训练样本线性可分,即存在一个超平面能够将训练样本完美分成两个总体,可标记为 1 和 −1,或白色和黑色,或任何其他两种标记方式。然而,如前所述,这样的分离超平面有无限多个;因此,为了选择一个合理的超平面,我们将选择具有最大间隔 $(M)$ 的超平面。图 9.4 中的连续线说明了最佳选择。因此,假设我们有一个具有输入信息 $bold(x)_i^T = (x_1, dots, x_p)$ 和输出信息 $y_i in (-1, 1)(i = 1, dots, n)$ 的训练集。下面推导最大间隔超平面,它是以下优化问题的解(James et al. 2013):

#eqn("9.6")[$ underbrace("maximize" med, beta_0 \, beta_1 \, beta_2 \, dots.h \, beta_p) M $]

#eqn(none)[$ "subject" med "to" med sum_(j = 1)^p beta_j^2 = 1 \, $]

#eqn(none)[$ y_i (beta_0 + bold(x)_i^("T") bold(beta)) gt.eq M \, thin i = 1 \, dots.h \, n $]

该优化问题(9.6)约束中的项 $y_i (beta_0 + bold(x)_i^T bold(beta))$ 是第 $i$ 个观测与决策边界之间的距离,对于正确识别位于间隔边界上或之外的分类观测至关重要(给定 $M$ 为正)。$2 M$ 是整个间隔或街道宽度(见图 9.4b),因为 $M$(街道半宽)是以决策边界为中心、从决策边界到间隔边界的距离。需要指出的是,(9.4)和(9.5)中给出的约束保证每个观测都落在超平面的正确一侧,且距超平面至少为 $M$。由于(9.6)的最后一个约束适用于所有观测 $(i = 1, dots, n)$,这意味着没有观测位于街道(整个间隔)或围栏内部。因此,最大间隔超平面的目标是找到 beta 系数 $beta_0, beta_1, beta_2, dots, beta_p$ 的值,使间隔 $(M)$ 最大化,同时避免某些观测位于围栏(街道)内部。

为了获得点到超平面的距离,考虑图 9.5 中的点 $bold(x)$。注意,对于位于超平面 $H$ 上的任意两点 $bold(x)_1$ 和 $bold(x)_2$,有 $beta_0 + bold(x)_1^T bold(beta) = 0$ 和 $beta_0 + bold(x)_2^T bold(beta) = 0$,这意味着 $(bold(x)_1 - bold(x)_2)^T bold(beta) = 0$。但由于 $bold(x)_1 - bold(x)_2$ 是 $H$ 中的向量,因此 $bold(beta)$ 正交于 $H$,从而也正交于归一化 beta 向量 $bold(beta)^(*) = bold(beta) \/ ||bold(beta)||$(见图 9.5)。为了解决优化问题(9.6),确定点 $bold(x)$ 到超平面 $H$ 的距离(间隔 $M$)非常重要,它由 $bold(x) - bold(x)_i$ 在向量 $bold(beta)^(*)$ 上投影向量的范数给出,其中 $bold(x)_i$ 是由向量 $bold(beta)^(*)$ 与超平面的交点构成的向量。回忆 $bold(a)$ 在 $bold(b)$ 上的投影等于 $P_b (bold(a)) = (frac(bold(a)^T bold(b), ||bold(b)||)) (bold(b) \/ ||bold(b)||)$。因此,$P_(bold(beta)^(*))(bold(x) - bold(x)_i) = (frac((bold(x) - bold(x)_i)^T bold(beta)^(*), ||bold(beta)^(*)||^2)) bold(beta)^(*)$;但由于 $||bold(beta)^(*)|| = 1$,于是 $P_(bold(beta)^(*))(bold(x) - bold(x)_i) = ((bold(x) - bold(x)_i)^T bold(beta)^(*)) bold(beta)^(*) = frac((bold(x)^T bold(beta) + beta_0) bold(beta)^(*), ||bold(beta)||)$。因此,$P_(bold(beta)^(*))(bold(x) - bold(x)_i)$ 的范数等于超平面与任意支持向量之间的间隔 $(M)$,即等于

#eqn(none)[$ bold(M) = frac(lr(|beta_0 + bold(x)_i^("T") med bold(beta)|) lr(bar.v.double med bold(beta)^(*) bar.v.double), lr(bar.v.double med bold(beta) bar.v.double)) = frac(lr(|beta_0 + bold(x)_i^("T") med bold(beta)|) 1, lr(bar.v.double med bold(beta) bar.v.double)) = 1 \/ lr(bar.v.double bold(beta) bar.v.double) $]

#figx("figures/ch09_9_Fig5.png", "9.5", [从点 $(bold(x))$ 到超平面中一点 $(bold(x)_i)$ 的距离 $(beta_0 + beta_1 x_1 + beta_2 x_2 = 0)$], width: 11.17cm)

这个距离等于从超平面 $(h_0 = beta_0 + bold(x)_i^T bold(beta) = 0)$ 到超平面 $(h_1 = beta_0 + bold(x)_i^T bold(beta) = 1)$ 的距离(间隔 $M$)。这意味着总距离等于 $2 M = 2 / ||bold(beta)||$。这意味着在(9.6)的约束下最大化 $M = 1 / ||bold(beta)||$,等价于相同约束下最小化 $||bold(beta)||$。

由于 $||bold(beta)||$ 自然非负,且 $||bold(beta)||^2 / 2$ 在 $||bold(beta)|| >= 0$ 上单调递增,我们现在可以将(9.6)中的优化问题重新表述为

#eqn("9.7")[$ underbrace("minimize", beta_0 \, beta_1 \, beta_2 \, dots.h \, beta_p) med 1 / 2 lr(bar.v.double bold(beta) bar.v.double)^2 $]

#eqn("9.8")[$ y_i (beta_0 + bold(x)_i^("T") bold(beta)) gt.eq 1 \, thin i = 1 \, dots.h \, n $]

为了能够求解该优化问题,理解下面解释的 Wolfe 对偶结果很重要。同时记住 $1 / 2 ||bold(beta)||^2 = 1 / 2 bold(beta)^T bold(beta)$。

=== 9.3.2　Wolfe 对偶

假设我们有以下一般优化问题:

#eqn("9.9")[$ underbrace("minimize" med, x) f \( x \) quad x in upright(bold(R))^n $]

#eqn("9.10")[$ "subject" med "to" med h_i \( x \) = 0 thin i = 1 \, dots.h \, n $]

#eqn("9.11")[$ g_i \( x \) gt.eq 0 \, thin i = 1 \, dots.h \, p $]

假设我们在 $n$ 维空间中寻找 $f(bold(x))$ 的最小值,具有 $m$ 个等式约束和 $p$ 个不等式约束。该优化问题的 Wolfe 对偶为

#eqn("9.12")[$ underbrace("maximize" med, x \, lambda \, mu) f \( x \) - sum_(i = 1)^m lambda_i h_i \( x \) - sum_(i = 1)^p alpha_i g_i \( x \) $]

#eqn("9.13")[$ "subject" med "to" thin nabla f \( x \) - sum_(i = 1)^m lambda_i nabla h_i \( x \) - sum_(i = 1)^p alpha_i nabla g_i \( x \) = 0 $]

#eqn("9.14")[$ alpha_i gt.eq 0 \, thin i = 1 \, dots.h \, p $]

这将搜索空间变为 $(n + m + p)$ 维空间 $bold(x), bold(lambda), bold(alpha)$,具有 $p + 1$ 个约束。Wolfe 对偶是一种 Lagrange 对偶问题。需要指出的是,等式约束的符号无关紧要,我们可以根据需要将其定义为加或减。然而,不等式约束的符号至关重要,对最小化应为负,对最大化应为正。

=== 说明性示例 9.1

#eqn("9.15")[$ underbrace("minimize" med, x) x^2 $]

#eqn("9.16")[$ "subject" med "to" thin x gt.eq 1 $]

按照 Wolfe 的对偶版本等于

#eqn("9.17")[$ underbrace("maximize" med, x \, alpha) f (x \, alpha) = x^2 - 2 alpha (x - 1) $]

#eqn(none)[$ "subject" med "to" thin frac(partial f (x \, alpha), partial x) = 2 x - 2 alpha = 0 $]

#eqn("9.18")[$ "and" med alpha gt.eq 0 $]

于是 Wolfe 对偶的最后版本可以简化为

#eqn("9.19")[$ underbrace("maximize" med, alpha) L (lambda) = - alpha^2 + 2 alpha $]

#eqn("9.20")[$ "subject" med "to" med alpha gt.eq 0 $]

利用 Wolfe 对偶的这个最后版本,我们得到了原优化问题的解,即 $x = 1$ 和 $alpha = 1$。

=== 说明性示例 9.2

#eqn("9.21")[$ underbrace("minimize" med, x \, y) x^2 + y^2 $]

#eqn("9.22")[$ s u b j e c t med t o #h(2em) x + y gt.eq 2 $]

按照 Wolfe 的对偶版本等于

#eqn("9.23")[$ underbrace("maximize" med, x \, y \, alpha med) f (x \, y \, alpha) = x^2 + y^2 - 2 alpha (x + y - 2) $]

#eqn(none)[$ "subject" med "to" quad frac(partial f (x \, y \, alpha), partial x) = 2 x - 2 alpha = 0 $]

#eqn("9.24")[$ frac(partial f (x \, y \, alpha), partial y) = 2 y - 2 alpha = 0 $]

#eqn(none)[$ "and" med alpha gt.eq 0 $]

Wolfe 对偶的最后版本可以通过在对偶版本中替换 $x = y = alpha$ 来简化,我们得到:

#eqn("9.25")[$ underbrace("maximize" med, alpha) L (alpha) = - 2 alpha^2 + 4 alpha $]

#eqn("9.26")[$ "subject" med "to" thin alpha gt.eq 0 $]

利用 Wolfe 对偶的这个最后版本,我们得到了原优化问题的解,即 $x = y = 1$ 和 $alpha = 1$。

现在我们已经理解了 Wolfe 对偶结果以及如何用它从优化问题获得最优值,我们将求解(9.7)和(9.8)中给出的优化问题。首先,我们给出其 Wolfe 对偶版本(最大化问题),它等于

#eqn("9.27")[$ L (bold(beta) \, beta_0 \, bold(alpha)) = 1 / 2 lr(bar.v.double bold(beta) bar.v.double)^2 - sum_(i = 1)^n alpha_i [y_i (beta_0 + bold(x)_i^("T") bold(beta)) - 1] \, $]

其中 $bold(alpha) = (alpha_1, dots, alpha_n)^T$,辅助非负变量 $alpha_i(i = 1, 2, dots, n)$ 称为 Lagrange 乘子。令 $L(bold(beta), beta_0, bold(alpha))$ 关于 $bold(beta)$ 和 $beta_0$ 的导数等于零,得到以下条件:

#eqn("9.28")[$ frac(partial L (bold(beta) \, beta_0 \, bold(alpha)), partial bold(beta)) = bold(beta) - sum_(i = 1)^n alpha_i y_i bold(x)_i = 0 upright(bold(arrow.r.double)) thin bold(beta) = sum_(i = 1)^n alpha_i y_i bold(x)_i $]

#eqn("9.29")[$ frac(partial L (bold(beta) \, beta_0 \, bold(alpha)), partial beta_0) = sum_(i = 1)^n alpha_i y_i = 0 upright(bold(arrow.r.double)) thin sum_(i = 1)^n alpha_i y_i = 0 $]

#eqn("9.30")[$ alpha_i [y_i (beta_0 + bold(x)_i^("T") bold(beta)) - 1] = 0 thin "for" thin i = 1 \, dots.h \, n thin upright(bold(arrow.r.double)) thin alpha_i = 0 thin "and" thin y_i (beta_0 + bold(x)_i^("T") bold(beta)) = 1 $]

解必须满足的条件称为 Karush–Kuhn–Tucker 条件。需要它们来确保函数是凸的,以保证非线性规划问题的局部最优。

从(9.30)我们可以看出

#listblock(
  [(a)], [((a)) 如果 $alpha_i > 0$,则 $y_i (beta_0 + bold(x)_i^T bold(beta)) = 1$,换句话说,$bold(x)_i$ 位于带状区域的边界上。],
  [(b)], [((b)) 如果 $y_i (beta_0 + bold(x)_i^T bold(beta)) > 1$,则 $bold(x)_i$ 不在带状区域的边界上,且 $alpha_i = 0$。],
)

从(9.28)可以看出,最大间隔超平面问题的 beta 系数(截距除外)是训练向量 $bold(x)_1, dots, bold(x)_n$ 的线性组合。向量 $bold(x)_i$ 属于该展开当且仅当 $alpha_i != 0$,这些向量称为支持向量。由条件(9.30),如果 $alpha_i != 0$,则 $y_i (beta_0 + bold(x)_i^T bold(beta)) = 1$。因此,支持向量位于边缘超平面 $y_i (beta_0 + bold(x)_i^T bold(beta)) = plus.minus 1$ 上。

最大间隔超平面完全由支持向量定义。不位于边缘超平面上的向量不影响这些超平面的定义,因为在它们不存在时,最大间隔超平面的解保持不变。

将解(9.28)和(9.29)代回 $L(bold(beta), beta_0, bold(alpha))$,得到优化问题的 Wolfe 对偶简化版本(最大化):

#eqn("9.31")[$ L (bold(alpha)) = underbrace(1 / 2 lr(bar.v.double sum_(i = 1)^n alpha_i y_i bold(x)_i bar.v.double)^(upright(bold(2))) - sum_(i = 1)^n alpha_i alpha_j y_i y_j (bold(x)_i . bold(x)_j), - 0.5 times sum_(i = 1)^n alpha_i alpha_j y_i y_j (bold(x)_i . bold(x)_j)) - sum_(i = 1)^n alpha_i y_i beta_0 + sum_(i = 1)^n alpha_i $]

简化(9.31)得到最大间隔分类器的对偶优化问题

#eqn("9.32")[$ underbrace("maximize" med, bold(alpha)) L (bold(alpha)) = sum_(i = 1)^n alpha_i - 1 / 2 sum_(i = 1)^n alpha_i alpha_j y_i y_j (bold(x)_i . bold(x)_j) $]

#eqn("9.33")[$ "subject" med "to" : alpha_i gt.eq 0 med "and" thin sum_(i = 1)^n alpha_i y_i = 0 med "for" thin i = 1 \, dots.h \, n $]

(9.32)和(9.33)中要为最大间隔分类器最大化的对偶问题完全用训练数据表述,并且只依赖于数据向量 $bold(x)_i$、$bold(x)_j$ 的点(内)积,而不依赖于向量本身。运算 $bold(x)_i dot bold(x)_j$ 表示向量 $bold(x)_i$ 和 $bold(x)_j$ 的点积。这意味着我们并不真正需要精确的数据点,而只需要它们的内积来计算决策边界。其含义是,如果我们想将现有数据变换到更高维的数据,这在许多情况下有助于更好地分类,我们不需要计算数据的确切变换,只需要数据在那个更高维空间中的内积。

需要指出的是,(9.33)中的约束是仿射且凸的。此外,(9.32)是无限可微的,其 Hessian 是半正定的,这意味着(9.32)和(9.33)中的最大化问题等价于凸优化问题。因此,最大间隔超平面为分离超平面问题提供了唯一解,并且由于两类之间间隔的最大化是最优的,它总体上能很好地分类测试数据。因此,对偶优化问题有以下两个优点:(a) 不需要访问原始数据,只需要点积;(b) 自由参数的数量受支持向量数量而非变量数量约束(对高维问题有利)。

由于 $L(bold(alpha))$ 是 $bold(alpha)$ 的二次函数,该对偶优化问题是二次问题,可以使用标准二次规划求解器获得最大间隔分类器的最优解。一旦求解优化问题并找到 $bold(alpha)$ 的值,我们就得到 $hat(bold(beta)) = sum_(i = 1)^n alpha_i y_i bold(x)_i$。然后利用任何支持向量 $bold(x)_i$ 满足 $y_i (beta_0 + bold(x)_i^T bold(beta)) = 1$ 这一事实获得截距 $beta_0$ 的值,即

#eqn(none)[$ y_i (beta_0 + bold(x)_i^("T") bold(beta)) = y_i (beta_0 + sum_(j in S) alpha_j y_j (bold(x)_i . bold(x)_j)) = 1 \, $]

其中支持向量的索引集合记为 $S$。虽然我们可以使用任意选择的支持向量 $bold(x)_i$ 求解截距 $beta_0$ 的方程,但更数值稳定的解是:首先利用 $y_i^2 = 1$ 乘以 $y_i$,然后对所有支持向量平均该方程并求解 $beta_0$,得到

#eqn(none)[$ beta_0 = 1 / N_S sum_(i in S) (y_i - sum_(j in S) alpha_j y_j (bold(x)_i . bold(x)_j) med) \, $]

其中 $N_S$ 是支持向量总数。最大间隔分类器产生一个函数 $hat(f)(bold(x)_i) = hat(beta)_0 + bold(x)_i^T hat(bold(beta))$,可以用来分类训练和测试观测:

#eqn(none)[$ hat(y)_i = italic("sign") [hat(f) (bold(x)_i)] $]

由于该方法的构造,没有任何训练观测落在间隔中,但对测试观测这并不保证。期望训练数据中的间隔越大,测试观测的分类越好。该方法对测试观测的误分类相当鲁棒,因为其构造只关注起作用的点(支持点)的比例,即那些 $alpha_i > 0(i = 1, dots, n)$ 的点;当然,找到这些支持点需要使用所有训练数据。

=== 示例 9.1:最大间隔分类器的手算

设数据点和标签如下:

#eqn(none)[$ bold(X) = mat(delim: "[", 0.5, 1;  - 0.5, 1;  - 0.5, - 1) \, thin bold(y) = mat(delim: "[", - 1;  - 1;  1) \, thin bold(Q) = mat(delim: "[", - 0.5, - 1;  thin 0.5, - 1;  - 0.5, - 1) $]

右侧的矩阵 $bold(Q)$ 纳入了类别标签,即各行是 $bold(x)_i y_i$。于是

#eqn(none)[$ bold(Q) bold(Q)^("T") = mat(delim: "[", 1.25, 0.75, 1.25;  0.75, 1.25, 0.75;  1.25, 0.75, 1.25) $]

因此对偶优化问题是

#eqn(none)[$ underbrace("maximize" med, bold(alpha)) L (bold(alpha)) = alpha_1 + alpha_2 + alpha_3 - 1 / 2 \(1.25 alpha_1^2 + 0.75 alpha_1 alpha_2 + 1.25 alpha_1 alpha_3 + 0.75 alpha_2 alpha_1\
 + 1.25 alpha_2^2 + 0.75 alpha_2 alpha_3 + 1.25 alpha_3 alpha_1 + 0.75 alpha_3 alpha_2 + 1.25 alpha_3^2\) $]

#eqn(none)[$ underbrace("maximize" med, bold(alpha)) L (bold(alpha)) = alpha_1 + alpha_2 + alpha_3 - 1 / 2 (1.25 alpha_1^2 + 1.5 alpha_1 alpha_2 + 2.5 alpha_1 alpha_3 + 1.25 alpha_2^2 + 1.5 alpha_2 alpha_3 + 1.25 alpha_3^2) $]

约束为 $alpha_1 >= 0$、$alpha_2 >= 0$、$alpha_3 >= 0$,并且由于 $sum_(i = 1)^3 alpha_i y_i = 0$,则 $-alpha_1 - alpha_2 + alpha_3 = 0$,等价于 $alpha_3 = alpha_1 + alpha_2$。虽然实践中这类问题由精细的二次优化求解器求解,这里我们展示如何手工求解这个玩具问题。

利用等式约束,我们可以消去一个变量,例如 $alpha_3$,并将目标函数简化为

#eqn(none)[$ underbrace("maximize" med, bold(alpha)) L (bold(alpha)) = - 1 / 2 (1.25 alpha_1^2 + 1.5 alpha_1 alpha_2 + 2.5 alpha_1 (alpha_1 + alpha_2) + 1.25 alpha_2^2 + 1.5 alpha_2 (alpha_1 + alpha_2) + 1.25 (alpha_1 + alpha_2)^2) \
  + 2 alpha_1 + 2 alpha_2 $]

#eqn(none)[$ underbrace("maximize" med, bold(alpha)) L (bold(alpha)) = - 1 / 2 (5 alpha_1^2 + 8 alpha_1 alpha_2 + 4 alpha_2^2) + 2 alpha_1 + 2 alpha_2 $]

令偏导数为 0,我们得到 $-5 alpha_1 - 4 alpha_2 + 2 = 0$ 和 $-4 alpha_1 - 4 alpha_2 + 2 = 0$(注意,因为目标函数是二次的,这些方程保证是线性的)。因此得到解 $alpha_1 = 0$,$alpha_2 = alpha_3 = 0.5$。回忆 $hat(bold(beta)) = sum_(i = 1)^n alpha_i y_i bold(x)_i = bold(X)^T bold(Z)$,其中 $bold(Z)^T = (bold(alpha) compose bold(y))^T = [-1, -1, 1] compose [0, 0.5, 0.5] = [0, -0.5, 0.5]$,符号 $compose$ 表示矩阵或向量之间的逐单元乘积。

因此,

#eqn(none)[$ hat(bold(beta)) = bold(X)^(upright(bold(T))) bold(Z) = mat(delim: "[", 0.5, - 0.5, - 0.5;  1, 1, - 1) mat(delim: "[", 0;  - 0.5;  0.5) = mat(delim: "[", 0;  - 1) $]

接下来我们计算截距 $beta_0 = 1 / N_S sum_(i in S) (y_i - sum_(j in S) alpha_j y_j (bold(x)_i dot bold(x)_j))$,但首先计算

#eqn(none)[$ bold(y)^(*) - bold(X)^(*) bold(X)^(* upright(bold(T))) bold(Z)^(*) = mat(delim: "[", - 1;  1) - mat(delim: "[", - 0.5, 1;  - 0.5, - 1) mat(delim: "[", - 0.5, - 0.5;  1, - 1) mat(delim: "[", - 0.5;  0.5) \
  = mat(delim: "[", - 1;  1) - mat(delim: "[", 1.25, - 0.75;  - 0.75, 1.25) mat(delim: "[", - 0.5;  0.5) \
  = mat(delim: "[", - 1;  1) - mat(delim: "[", - 1;  1) = mat(delim: "[", 0;  0) $]

$bold(y)^(*)$ 等于 $bold(y)$ 但去掉那些 Lagrange 乘子 $(alpha_i)$ 等于零的行。$bold(X)^(*)$ 等于 $bold(X)$ 但去掉那些 $alpha_i$ 等于零的行,$bold(Z)^(*)$ 等于 $bold(Z)$ 但去掉那些 $alpha_i$ 等于零的行。$N_S = 2$,因为只有一个 $alpha_i$ 等于零,这就是观测 1。因此,$beta_0$ 为

#eqn(none)[$ beta_0 = 1 / 2 (0 + 0) = 0 $]

接下来计算 $hat(f)(bold(x)_i)$ 值

#eqn(none)[$ mat(delim: "[", hat(f) (bold(x)_1);  hat(f) (bold(x)_2);  hat(f) (bold(x)_3)) = mat(delim: "[", 0.5, 1;  - 0.5, 1;  - 0.5, - 1) mat(delim: "[", 0;  - 1) + mat(delim: "[", 0;  0;  0) = mat(delim: "[", - 1;  - 1;  1) $]

最后,我们使用 $hat(y)_i = "sign"[hat(f)(bold(x)_i)]$ 计算预测值,于是

#eqn(none)[$ mat(delim: "[", hat(y)_1;  hat(y)_2;  hat(y)_3) = mat(delim: "[", "sign" [hat(f) (bold(x)_1)];  "sign" [hat(f) (bold(x)_2)];  "sign" [hat(f) (bold(x)_3)]) = mat(delim: "[", "sign" (- 1);  "sign" (- 1);  "sign" \( 1 \)) = mat(delim: "[", - 1;  - 1;  1) . $]

```
#####Calculations of the hard margin classifier with library e1071####
rm(list=ls())
library(BMTME)
library(e1071)
library(caret)
#########Input data
X1=data.frame(matrix(c(0.5,-0.5,-0.5,1,1,-1), ncol=2))
y1=c(1,1,-1)
dat=data.frame(y=as.factor(y1),x1=X1[,1],x2=X1[,2])
####### Fitting the SVM model with library e1071 ######################
fm1=svm(y=as.factor(y1), x=X1, kernel="linear", scale =F)
ypred=predict(fm1,X1)
Predicted=ypred
####Useful information that we can extract###########
head(fm1$fitted) ######predicted values of the training data
head(fm1$index) #######index of support vectors
head(fm1$SV,5) ###design matrix of X of support vectors
head(c(fm1$coefs)) ####Coefs=Support vectors*y_i
fm1$rho ##### Extracting the negative value of b (intercept)
Beta=t(fm1$coefs)%*%fm1$SV ###Option 1 for computation of beta coefficients (weights)
Beta
#####Option 2 for computing beta coefficients
Beta_Coef=t(fm1$coefs)%*%as.matrix(X1)[fm1$index,]
head(Beta_Coef)
Alphas=c(fm1$coefs)*y1[fm1$index] ### Lagrange multiplier’s coefficients
Alphas
> ####Output of implementing the svm in library e1071############################
> head(fm1$fitted) ######predicted values of the training data
1 1 -1
> head(fm1$index)#######index of support vectors
[1] 2 3
> head(c(fm1$coefs)) ####Coefs=Support vectors*y_i
[1] 0.5 -0.5
> fm1$rho #####Extracting the negative value of b (intercept)
[1] 0
> #Find value of Beta coefficients=weights
> Beta=t(fm1$coefs)%*%fm1$SV ## Option 1 for computation of beta coefficients (weights)
> Beta
 X1 X2
[1,] 0 1
> #####Option 2 of beta coefficients calculation
> Beta_Coef=t(fm1$coefs)%*%as.matrix(X1)[fm1$index,]
> head(Beta_Coef)
 X1 X2
[1,] 0 1
> ####### Lagrange multiplier alpha coefficients ############
> Alphas=c(fm1$coefs)*y1[fm1$index]
> Alphas
[1] 0.5 0.5
```

从 e1071 库中 `svm()` 函数的输出可以看到,`fm1$fitted` 产生的预测与手工计算得到的完全相同。同样,手工计算和 `svm()` 函数输出的索引 `fm1$index` 一致表明支持向量的索引是观测 2 和 3,因为观测 1 对应值为零。由 Lagrange 乘子与响应变量乘积得到的系数 $alpha_j y_j$ 也一致。此外,手工计算得到的截距与从 e1071 库 `svm()` 函数拟合模型中提取的截距相同。我们发现手工计算与 e1071 库关于 Lagrange 乘子的结果一致。

== 9.4　支持向量分类器的推导

刚刚研究的方法在数据线性可分时表现良好,但当数据线性不可分时该怎么办?解决方案是创建一个软间隔分类器,通过使用松弛变量 $(zeta_i)$ 允许某些点落在间隔的错误一侧。向优化问题添加松弛变量允许某些点位于间隔的错误一侧,从而被错误分类(James et al. 2013)。在图 9.6 中,有两个点落在边界线的错误一侧,其相应松弛项记为 $zeta_i$(James et al. 2013)。

#figx("figures/ch09_9_Fig6.png", "9.6", [不可分数据训练中的软间隔支持向量机。满足 $0 <= zeta_i <= 1$ 或未标记的点被正确分类,而 $zeta_i > 1$ 的点位于决策边界的错误一侧并被错误分类], width: 13.24cm)

称为松弛变量的 $zeta_i$ 在优化问题中用于定义某些约束的松弛版本。松弛变量 $zeta_i$ 衡量向量 $bold(x)_i$ 违反既定不等式 $y_i (beta_0 + bold(x)_i^T bold(beta)) >= 1$ 的距离。对于超平面 $y_i (beta_0 + bold(x)_i^T bold(beta)) = 0$,具有 $zeta_i > 0$ 的 $bold(x)_i$ 向量可以视为离群值。每个 $bold(x)_i$ 必须位于相应边缘超平面的正确一侧,才不被视为离群值。这意味着落在 $0 < y_i (beta_0 + bold(x)_i^T bold(beta)) < 1$ 之间的向量被超平面 $y_i (beta_0 + bold(x)_i^T bold(beta)) = 0$ 正确分类,不再视为离群值。通过省略离群观测,训练数据可以被间隔 $M = ||bold(beta)||^(-1)$ 的超平面 $y_i (beta_0 + bold(x)_i^T bold(beta)) = 0$ 正确分类,这称为软间隔,与称为硬间隔分类器的可分情形相对。因此,软间隔分类器对单个观测更鲁棒,对训练和测试观测的分类效果更好。然而,该方法并不保证每个观测都在间隔和超平面的正确一侧,因为它允许某些观测位于间隔或超平面的错误一侧。正是由于这一性质,该方法得名,因为间隔是软的,即它可以被某些训练观测违反。如上所述,观测不仅可以在超平面的错误一侧,也可以在间隔的错误一侧。

那么感兴趣的问题是:在不可分情形下如何选择超平面?一种选择是选择具有最小经验误差的超平面。然而,这种选择并不保证能找到大间隔,为了选择正确的超平面,我们需要找到:(a) 由离群值造成的总松弛量限制(以 $sum_(i = 1)^n zeta_i$ 衡量)与 (b) 具有大间隔的超平面之间的平衡;但间隔越大,可能的离群值越多,这意味着更大的松弛量。现在的优化问题由寻找一个能够分类两类中大多数训练观测的超平面组成;这可以通过求解以下优化问题来完成:

#eqn("9.34")[$ underbrace("maximize" med, beta_0 \, beta_1 \, beta_2 \, dots.h \, thin beta_p \, zeta_1 \, dots.h \, zeta_n) M $]

#eqn("9.35")[$ "subject" med "to" med sum_(j = 1)^p beta_j^2 = 1 \, $]

#eqn("9.36")[$ y_i (beta_0 + sum_(j = 1)^p med beta_(j 1) x_(i j)) gt.eq M (1 - zeta_i) \, $]

#eqn("9.37")[$ zeta_i gt.eq 0 \, sum_(i = 1)^n zeta_i lt.eq T \, $]

其中 $beta_0, beta_1, beta_2, dots, beta_p$ 是最大间隔超平面的系数。$T$ 是非负调优参数,决定我们将容忍的间隔(以及超平面)违反的数量和严重程度;它被视为允许的总误差量,因为它是 $zeta_i$ 之和的上界。$T$ 就像 $n$ 个观测可以违反间隔的预算。当 $T$ 接近零时,软间隔 SVM 允许非常小的误差,类似于硬间隔分类器(James et al. 2013)。$T$ 越大,允许的误差越多,进而允许更宽的间隔。这些参数在控制该统计学习方法的偏差—方差权衡方面起关键作用。实践中,$T$ 是一个需要调优的超参数,例如通过交叉验证。$M$ 是间隔宽度,我们寻求使该量尽可能大。在(9.37)中,$zeta_1, dots, zeta_n$ 是松弛(误差)变量,允许单个观测位于间隔或超平面的错误一侧。松弛变量 $zeta_i$ 告诉我们第 $i$ 个观测相对于超平面和间隔的位置。如果 $zeta_i = 0$,则第 $i$ 个观测位于间隔的正确一侧。如果 $zeta_i > 0$,则第 $i$ 个观测位于间隔的错误一侧,这意味着第 $i$ 个观测违反了间隔。如果 $zeta_i > 1$,则它位于超平面的错误一侧。如果 $T = 0$,这意味着没有可用于违反间隔的预算,必须有 $zeta_1 = dots = zeta_n = 0$,此时优化问题等同于最大间隔超平面的优化问题。预算 $T$ 越大,间隔越宽,支持向量数量越多,这意味着我们对间隔违反越宽容。相反,$T$ 越小,间隔越窄,选出的支持向量越少,意味着对间隔违反的容忍度越低。与最大间隔分类器类似,只有支持向量(位于间隔上的观测)和违反间隔的观测影响超平面和所得分类器。然而,所有严格位于间隔正确一侧的观测都不影响支持向量分类器。

由于该方法只基于训练观测的一小部分(支持向量),它对远离超平面的新观测的分类相当鲁棒。一旦求解(9.34)–(9.37),我们通过简单地确定测试观测 $bold(x)^(*)$ 位于超平面的哪一侧来分类它。也就是说,我们根据 $f(bold(x)^(*)) = hat(beta)_0 + hat(beta)_1 x_1^(*) + hat(beta)_2 x_2^(*) + dots + hat(beta)_p x_p^(*)$ 的符号分类训练/测试集中的测试观测:如果 $f(bold(x)^(*)) < 0$,则观测分配到对应于 −1 的类别;如果 $f(bold(x)^(*)) > 0$,则分配到对应于 1 的类别(James et al. 2013),这与前面描述的硬间隔分类方法完全相同。

下面给出支持向量分类器的 Wolfe 原始版本(用于最小化),它等于

#eqn("9.38")[$ L (bold(beta) \, beta_0 \, bold(epsilon.alt) \, bold(alpha) \, bold(delta)) = 1 / 2 lr(bar.v.double bold(beta) bar.v.double)^2 - T sum_(i = 1)^n zeta_i - sum_(i = 1)^n alpha_i [y_i (beta_0 + bold(x)_i^("T") bold(beta)) - 1 + zeta_i] + sum_(i = 1)^n delta_i zeta_i \, $]

其中 $bold(zeta) = (zeta_1, dots, zeta_n)^T$,$bold(alpha) = (alpha_1, dots, alpha_n)^T$,$delta_i > 0 (i = 1, dots, n)$ 与松弛变量的非负约束相关联,$bold(delta) = (delta_1, dots, delta_n)^T$。令 $L = L(bold(beta), beta_0, bold(zeta), bold(alpha), bold(delta))$ 关于 $bold(beta)$、$beta_0$ 和 $bold(zeta)$ 的导数等于零,得到以下条件:

#eqn("9.39")[$ frac(partial L, partial bold(beta)) = bold(beta) - sum_(i = 1)^n alpha_i y_i bold(x)_i = 0 thin upright(bold(arrow.r.double)) thin bold(beta) = sum_(i = 1)^n alpha_i y_i bold(x)_i $]

#eqn("9.40")[$ frac(partial L, partial beta_0) = - sum_(i = 1)^n alpha_i y_i = 0 upright(bold(arrow.r.double)) thin sum_(i = 1)^n alpha_i y_i = 0 $]

#eqn("9.41")[$ frac(partial L, partial epsilon.alt_i) = T - alpha_i - delta_i = 0 upright(bold(arrow.r.double)) thin alpha_i + delta_i = T $]

#eqn("9.42")[$ alpha_i [y_i (beta_0 + bold(x)_i^("T") bold(beta)) - 1 + zeta_i] = 0 med "for" med i = 1 \, dots.h \, n upright(bold(arrow.r.double)) alpha_i = 0 med "and" med y_i (beta_0 + bold(x)_i^("T") bold(beta)) = 1 - zeta_i $]

#eqn("9.43")[$ delta_i zeta_i = 0 med "for" med i = 1 \, dots.h \, n upright(bold(arrow.r.double)) delta_i = 0 med "and" med zeta_i = 0 $]

将解(9.39)–(9.43)代回 $L = L(bold(beta), beta_0, bold(zeta), bold(alpha), bold(delta))$,得到优化问题的 Wolfe 对偶版本(最大化问题)

#eqn("9.44")[$ underbrace("maximize" med, bold(alpha)) L (bold(alpha)) = sum_(i = 1)^n alpha_i - 1 / 2 sum_(i = 1)^n alpha_i alpha_j y_i y_j (bold(x)_i . bold(x)_j) $]

#eqn("9.45")[$ "subject" med "to" : thin 0 lt.eq alpha_i lt.eq T med "and" med sum_(i = 1)^n alpha_i y_i = 0 med "for" med i = 1 \, dots.h \, n $]

这个问题与上一节的问题非常相似,而且同样是一个凸二次规划问题,由于目标函数是凹的且无限可微,可以用常规二次规划软件求解。

同样,(9.44)中的 $bold(alpha)$ 解可用于按如下方式进行预测:

#eqn(none)[$ hat(y)_i = "sign" (sum_(i = 1)^(N_S) hat(alpha)_j y_j (bold(x)_j . bold(x)) + hat(beta)_0) \, $]

其中 $N_S$ 是位于边缘超平面上的支持向量总数,即那些 $0 <= alpha_i <= T$ 的向量 $bold(x)_i$,且 $hat(beta)_0 = 1 / N_S sum_(i in S) (y_i - sum_(j in S) hat(alpha)_j y_j (bold(x)_i dot bold(x)_j))$。

预测值只依赖于向量之间的内积,而不直接依赖于向量本身;这一事实是扩展该方法以定义非线性决策边界的关键。

== 9.5　支持向量机

当数据在低维空间中线性不可分时,可以在更高维空间中分离它们。例如,当二维空间中一个圆内的所有数据点属于一类,圆外的点属于另一类时,不可能用直线分离两类,但增加两个特征 $x_1^2$、$x_2^2$ 就可以做到,如图 9.7 所示。

#figx("figures/ch09_9_Fig7.png", "9.7", [将非线性问题变换为线性问题], width: 16.30cm)

图 9.8 给出了另一个非线性问题的例子,可以通过对输入数据使用非线性变换 $phi$ 映射为线性问题。

#figx("figures/ch09_9_Fig8.png", "9.8", [将复杂非线性问题变换为线性问题], width: 16.30cm)

为了更好地看到如何实施变换以扩展原始输入特征,假设我们处理二维数据(即在 $RR^2$ 中),并使用多项式核 $(bold(x)_i dot bold(x)_j + 1)^3$ 扩展输入数据。下面的插图说明该核如何映射数据。

#figx("figures/ch09_9_Figa.png", "9.a", [], width: 16.30cm)

这意味着如果这样的线性决策曲面确实存在,数据被映射到高得多的维空间("特征空间")中,在那里找到分离决策曲面,而特征空间是通过非常巧妙的统计投影("核技巧")构造的,上一章已详细研究。

这意味着高维空间的构造一般表示为

#eqn(none)[$ bold(x) arrow.r phi (bold(x)) . $]

也就是说,训练输入样本使用非线性函数 $phi(dot)$ 变换到特征空间。

=== 核函数

我们定义核函数为两个自变量的实值函数 $K(bold(x), bold(x)') in RR$,其中 $bold(x), bold(x)' in RR$。该函数通常是对称的(即 $K(bold(x), bold(x)') = K(bold(x)', bold(x))$)且非负(即 $K(bold(x), bold(x)') >= 0$),因此可以解释为相似性度量,但这不是必需的。

通过作以下替换,我们可以在新空间中构建优化问题:

#eqn(none)[$ bold(x)_i^("T") bold(x)_j arrow.r phi (bold(x)_i)^("T") phi (bold(x)_j) . $]

这意味着只要内积 $phi(bold(x)_i)^T phi(bold(x)_j)$ 已知,非线性支持向量机(SVM)就可以用该内积训练,也就是说,$phi(bold(x)_i)$ 是否已知并不重要。通过使用核函数,核技巧直接指定内积:

#eqn(none)[$ phi (bold(x)_i)^("T") phi (bold(x)_j) arrow.r K (bold(x)_i \, bold(x)_j) $]

由于核技巧,SVM 训练的计算成本与特征空间的维数无关。上一章描述了一些最流行的核:线性、多项式、sigmoid、高斯(径向)、指数以及具有不同隐藏层数的反余弦(AK)核。

如上所述,SVM 核只需要核值 $K(bold(x)_i, bold(x)_j)$ 的信息(假设它已按上一章示例定义)。因此,可以处理非向量模式 $bold(x)$,例如序列、树和图。需要指出的是,核技巧可应用于无监督方法(如聚类分析)和降维方法(如主成分分析、独立成分分析等)。

SVM 是支持向量分类器在使用核扩大特征空间时的扩展(James et al. 2013)。这之所以可能,是因为支持向量分类器对偶优化问题的解不直接依赖于输入向量,而只依赖于内积。由于正定对称(PDS)核隐式定义了内积,我们可以扩展支持向量分类器并将其与任意 PDS 核 $K$ 结合,只需将每个内积 $bold(x)_i dot bold(x)_j$ 的实例替换为 $K(bold(x)_i, bold(x)_j)$。这导致支持向量分类器的一般形式,称为 SVM,它是以下优化问题的解:

#eqn("9.46")[$ underbrace("maximize" med, bold(alpha)) L (bold(alpha)) = sum_(i = 1)^n alpha_i - 1 / 2 sum_(i = 1)^n alpha_i alpha_j y_i y_j K (bold(x)_i \, bold(x)_j) $]

#eqn("9.47")[$ "subject" med "to" : thin 0 lt.eq alpha_i lt.eq T med "and" med sum_(i = 1)^n alpha_i y_i = 0 med "for" med i = 1 \, dots.h \, n $]

再次,我们根据 $f(bold(x)) = sum_(i = 1)^(N_S) hat(alpha)_i y_i K(bold(x)_i, bold(x)) + hat(beta)_0 = (hat(bold(alpha)) compose bold(y))^T bold(K)(bold(x)_i, bold(x)) + hat(beta)_0$ 的符号分类训练/测试集中的测试观测:如果 $f(bold(x)) < 0$,则观测分配到对应于 −1 的类别;如果 $f(bold(x)) > 0$,则分配到对应于 1 的类别(James et al. 2013)。此外,$hat(beta)_0 = 1 / N_S sum_(i in S) (y_i - sum_(j in S) hat(alpha)_j y_j K(bold(x)_i, bold(x)_j))$,其中 $N_S$ 是位于边缘超平面上的支持向量总数,且 $sum_(j in S) hat(alpha)_j y_j K(bold(x)_i, bold(x)_j) = (hat(bold(alpha)) compose bold(y))^T bold(K) bold(e)_i$,其中 $bold(e)_i$ 是第 $i$ 个单位向量,因此 $phi(bold(x)_i) = bold(K) bold(e)_i$,即 $phi(bold(x)_i)$ 是 $bold(K)$ 的第 $i$ 列,$i = 1, 2, dots, n$。我们选择 $f(bold(x))$ 作为 $bold(x)$ 的非线性函数,可能的核是上面解释的那些:线性、多项式、高斯或 sigmoid。除线性核外,所有这些核都是 $bold(x)$ 的非线性函数,但参数比 $bold(x)$ 的二次、三次或更高阶展开更少。

SVM 可以用 R 统计软件中的 e1071 包实现(R Core Team 2018),支持线性、多项式、高斯和 sigmoid 核。该软件还允许在以下两种方法下用有序数据实现 SVM 方法:

=== 9.5.1　一对一分类

当我们有超过两个类别的分类(多类)数据时,在一对一分类方法下,我们构造 $K(K - 1) \/ 2$ 个二元 SVM,每个比较一对类别。每个 SVM 将第 $k$ 类(编码为 +1)与第 $k'$ 类(编码为 −1)比较。在预测时应用投票方案:将全部 $K(K - 1) \/ 2$ 个二元 SVM 应用于未见样本,获得最多"+1"预测的类别由组合分类器预测(James et al. 2013)。

=== 9.5.2　一对全分类

当类别多于两个 $(K > 2)$ 时,一对全方法是另一种选择,它包括拟合 $K$ 个 SVM,每次将 $K$ 个类别中的一个与剩余 $K - 1$ 个类别比较,即在训练第 $k$ 个分类器时,把所有不在类别 $k$ 中的点归在一起作为单个非 $k$ 类。为了学习这两个类别的分类器,我们临时为 $n$ 个训练点分配标签:类别 $k$ 中的观测和非 $k$ 中的观测分别分配临时标签 +1 和 −1。对所有 $K$ 个类别完成此操作后,我们通过取

#eqn(none)[$ hat(y)_i = "argmax" [f (bold(x))_k] thin "for" thin k = 1 \, 2 \, dots.h \, K \, $]

来预测输入 $bold(x)$ 的 $y_i$ 值,其中 $f(bold(x))_k = sum_(j = 1)^(N_S) hat(alpha)_(j k) y_j K_k (bold(x)_j, bold(x)) + hat(beta)_(0 k)$。也就是说,对于输入 $bold(x)$,我们将第 $i$ 个观测分类到 $f(bold(x))_k(k = 1, 2, dots, K)$ 最大的类别,即使该评估为负,因为这表明我们对测试观测属于第 $k$ 类而非其他任何类别具有最高置信度。一般而言,当你拥有大量特征(自变量)时,SVM 非常有竞争力,例如在基因组选择和文本分类中。具有非线性核的 SVM 在大多数情况下表现相当好,并且通常与随机森林不相上下,即有时随机森林略好,有时 SVM 胜出。当自变量数量大于观测数量时它很有效。然而,天下没有免费的午餐,SVM 也有其困难。它们有时计算代价昂贵。SVM 在噪声数据集上表现不佳。话虽如此,在选择 SVM 作为解决手头问题的分类器时应当谨慎。

=== 二元数据的示例 9.1

本例使用 EYT Toy 数据集,由 40 个品系、四个环境(Bed5IR、EHT、Flat5IR 和 LHT)以及四个响应变量 DTHD、DTMT、GY 和 Height 组成。`G_Toy_EYT` 是 $40 times 40$ 维的基因组关系矩阵。前两个变量是有三个类别的有序变量,第三个是连续变量(GY = 籽粒产量),最后一个是二元变量(Height)。本例只使用二元响应变量(Height)。

首先用以下代码通过 `load("Data_Toy_EYT.RData")` 加载数据:

```
rm(list=ls())
library(BMTME)
library(e1071)
library(caret)
load("Data_Toy_EYT.RData")
ls()
Gg=data.matrix(G_Toy_EYT)
G=Gg
```

这部分代码输出为

```
> load("Data_Toy_EYT.RData")
> ls()
[1] "G_Toy_EYT" "Pheno_Toy_EYT"
```

这里可以看到两个文件:第一个是 GRM,第二个是表型信息。然后使用 `data.matrix(G_Toy_EYT)`,将 GRM 作为矩阵放入 `Gg` 对象。

```
> Gg=data.matrix(G_Toy_EYT)
```

用下面的 R 代码为表型信息命名;其顺序为

```
Data.Final=Pheno_Toy_EYT
Data.Final=Data.Final[order(Data.Final$Env,Data.Final$GID),]
head(Data.Final)
```

该表型信息的前六个观测为

```
> head(Data.Final)
 GID Env DTHD DTMT GY Height
1 GID6569128 Bed5IR 1 1 6.119272 0
2 GID6688880 Bed5IR 2 2 5.855879 0
3 GID6688916 Bed5IR 2 2 6.434748 0
4 GID6688933 Bed5IR 2 2 6.350670 0
5 GID6688934 Bed5IR 1 2 6.523289 0
6 GID6688949 Bed5IR 1 2 5.984599 0
```

用以下代码创建设计矩阵

```
########Creating the design matrix of lines ##################
Z1G=model.matrix(~0+as.factor(Data.Final$GID))
L=t(chol(Gg))
Z1G=Z1G%*%L
ZT=model.matrix(~0+as.factor(Data.Final$Env))
Z2TG=model.matrix(~0+Z1G:as.factor(Data.Final$Env))
```

然后用代码的下一部分准备信息,以创建用于实施五折 CV 策略的折。

```
##########Preparation for building the five-fold CV######
Data.Final_1=Data.Final[,c(1:3)]
colnames(Data.Final_1)=c("Line","Env","Response")
Env=unique(Data.Final_1$Env)
nI=length(unique(Data.Final$Env))
nCV=5
```

利用后一信息,使用 BMTME 包的 `CV.KFold` 函数创建五折:

```
#############Training-testing partitions#####################
CrossV<-CV.KFold(Data.Final_1, K =nCV, set_seed=123)
```

然后用下一段代码选择 Height 作为响应变量,同时还获得数据集中的行数

```
##########Selecting the Height, binary output######
y1=Data.Final$Height+1
y2=y1
n=dim(Data.Final)[1]
```

接下来,我们构建实施 SVM 方法的输入数据。为此使用以下代码,只使用环境和品系基因型信息;`PCCC_Part = c()` 用于保存每个测试折的输出。

```
##########Concatenating the information for input information####
X1=as.data.frame(cbind(ZT,Z1G))
dim(X1)
PCCC_Part=c()
```

下面的代码实施五折:

```
for(r in 1:nCV) {
###### a) input, output, and testing set###################
X2=X1
y1=as.factor(y2)
positionTST=c(CrossV$CrossValidation_list[[r]])
###### b) Training and testing sets#######################
X_tr=droplevels(X2[-positionTST,])
X_ts=droplevels(X2[positionTST,])
y_tr=y1[-positionTST] ###Training
y_ts=y1[positionTST] ###Testing
####### c) Deleting columns with no variance##############
var_x=apply(X_tr,2,var)
length(var_x)
pos_var0=which(var_x>0)
length(pos_var0)
X_tr_New=X_tr[,pos_var0]
X_ts_New=X_ts[,pos_var0]
####### d) Fitting the model with SVM######################
fm1=svm(y=y_tr,x=X_tr_New)
ypred=predict(fm1,X_ts_New)
Predicted=ypred
Observed=y_ts
xtab <- table(Observed, Predicted)
Conf_Matrix=confusionMatrix(xtab)
####### e) Calculating the accuracy in terms of PCCC#########
PCCC=Conf_Matrix$overall[1]
PCCC_Part=c(PCCC_Part,PCCC)
}
PCCC_Part
mean(PCCC_Part)
```

在代码的 a) 部分,每个折中更新输入信息(X 矩阵)、输出信息(y1)和该折的测试集。需要指出的是,当输出变量(y1)是二元或有序时,SVM 方法要求将其定义为因子。每个折的输出和输入在代码的 b) 部分获得。在代码的 c) 部分,删除输入信息中方差为零的列,因为如果不删除,SVM 无法收敛。在代码的 d) 部分拟合 SVM,其中只提供输入和输出信息的训练集。默认情况下,SVM 实施径向基函数(高斯核),并且默认情况下通过 SVM 函数在内部缩放输入。此外,在代码的 d) 部分获得每个折测试集的相应预测。在代码的 e) 部分,借助 caret 包为每个折计算指标 PCCC 并保存在 `PCCC_Part` 中。

最后,用 `PCCC_Part` 获得每个折以 PCCC 表示的输出,并用 `mean(PCCC_Part)` 获得五折以 PCCC 表示的平均值。实施输出如下。

```
> PCCC_Part
Accuracy Accuracy Accuracy Accuracy Accuracy
 0.68750 0.78125 0.84375 0.71875 0.68750
> mean(PCCC_Part)
[1] 0.74375
```

我们可以看到最高预测在折 3 中获得,PCCC = 0.84375,而最低在折 1 和 5 中观察到,PCCC = 0.68750。最后,五折平均值等于 PCCC = 0.74375,这意味着测试集中 74.375% 的病例被正确分类。需要指出的是,该结果是在不考虑基因型 × 环境互作的情况下获得的。同一代码可以通过仅替换

#eqn(none)[$ "X" 1 = "as" . "data" . "frame" ("cbind" ("ZT" \, "Z" 1 "G")) $]

为考虑 G × E,使用

#eqn(none)[$ "X" 1 = "as" . "data" . "frame" ("cbind" ("ZT" \, "Z" 1 "G" \, "Z" 2 "TG")) $]

来考虑 G × E。考虑 G × E 时,平均 PCCC = 0.5375,比忽略 G × E 项时低 20.625%。需要指出的是,为了用 `svm()` 函数拟合不含 G × E 项的模型,我们不仅可以实施高斯核(径向),还可以实施线性、多项式和 sigmoid 核,只需在 `svm(y = y_tr, x = X_tr_New, kernel = "linear")` 中指定所需核为 linear、polynomial 或 sigmoid。使用四种可用核的输出如下:

```
  > results
  Type PCCC
  1 radial 0.74375
  2 linear 0.74375
  3 polynomial 0.71250
  4 sigmoid 0.74375
```

这里可以看到径向、线性和 sigmoid 的 PCCC 为 0.74375,最低的 PCCC 是多项式核,值为 0.71250;而带 G × E 互作项时 PCCC 为

```
  > results
  Type PCCC
  1 radial 0.53750
  2 linear 0.55625
  3 polynomial 0.51250
  4 sigmoid 0.56875
```

下面给出在不考虑 G × E 互作项的情况下调优 SVM 方法超参数的 R 代码。该代码应在上述代码循环内的 `###c) 删除没有方差的列 ###` 部分之后使用,采用五折,但只使用 `fold = 2` 的信息。`tune` 函数需要指定要调优的方法(本例中为 SVM 方法),然后提供训练集和测试集。接着需要指定核的类型,本例为线性核,并在 `tune` 函数的 `ranges` 中指定 cost 的取值网格。对于线性核,只需调优 cost 参数;但对于径向核,还应调优 gamma 参数。

```
############Tuning process#####################
obj <- tune(svm, train.y=y_tr,train.x=X_tr_New,kernel="linear",ranges = list(cost =seq(0.001,0.5,0.005)))
summary(obj)
plot(obj)
Par_cost=as.numeric(obj$best.parameters[1])
Par_cost
bestmod=obj$best.model
bestmod
#########Predictions for the testing set######################
ypred=predict(bestmod,X_ts_New)
Predicted=ypred
Observed=y_ts
xtab <- table(Observed, Predicted)
Conf_Matrix=confusionMatrix(xtab)
PCCC=Conf_Matrix$overall[1]
PCCC
```

该代码的部分输出如下。

```
> summary(obj)
Parameter tuning of ‘svm’:
- sampling method: 10-fold cross validation
- best parameters:
 cost
 0.061
- best performance: 0.2423077
- Detailed performance results:
 cost error dispersion
1 0.001 0.5698718 0.1057401
2 0.031 0.2653846 0.1101288
3 0.061 0.2423077 0.1124914
4 0.091 0.2576923 0.1033534
5 0.121 0.2980769 0.1116542
6 0.151 0.3057692 0.1029218
7 0.181 0.2903846 0.1245948
8 0.211 0.3057692 0.1259071
9 0.241 0.3057692 0.1259071
10 0.271 0.3134615 0.1333871
11 0.301 0.3134615 0.1333871
12 0.331 0.3134615 0.1333871
13 0.361 0.3134615 0.1333871
14 0.391 0.3134615 0.1333871
15 0.421 0.3134615 0.1333871
16 0.451 0.3134615 0.1333871
17 0.481 0.3217949 0.1373119
```

这里可以看到,当 cost = 0.061 时获得较低误差。需要指出的是,这些误差是使用外部折 2 的训练集做十折交叉验证集计算的。调优过程得到的 `plot(obj)` 如下。

在图 9.9 中,我们再次看到最小平均验证误差对应于 cost 值 0.061,通过 R 代码 `as.numeric(obj$best.parameters[1])` 提取。然后使用 `bestmod = obj$best.model` 提取最佳模型,它对应于验证集中误差较小的 cost = 0.061 的模型。最后,用 `ypred = predict(bestmod, X_ts_New)` 获得外部测试集的预测,其中预测使用网格的最佳模型(本例 cost = 0.061)进行。以 PCCC 表示的预测结果为 0.71875。

#figx("figures/ch09_9_Fig9.png", "9.9", [cost 值网格的十折交叉验证平均验证误差], width: 16.30cm)

需要指出的是,对于非线性超平面,还需要调优 gamma 参数。预期 gamma 值越高,对训练数据集的拟合越好;因此,增加 gamma 参数常常导致过拟合。现在我们通过调优非线性核的 gamma 值和 cost,以及线性超平面的仅 cost 来实施 SVM(所用代码见附录 1),同样忽略 G × E 互作项。各类核获得的结果如下。

```
  > results
 Type MSE
  1 linear 0.74375
  2 radial 0.74375
  3 polynomial 0.74375
  4 sigmoid 0.71875
```

我们可以看到,调优参数并没有比使用这些超参数的默认值带来更好的预测性能。这意味着很多时候默认值表现良好,而为调优过程选择合适的值具有挑战性。

=== 有序数据的示例 9.2

我们再一次使用 EYT Toy 数据集,由 40 个品系、四个环境(Bed5IR、EHT、Flat5IR 和 LHT)以及四个响应变量 DTHD、DTMT、GY 和 Height 组成;但现在使用具有三个响应选项的有序响应变量(DTHD)。

由于数据集相同,实施所用代码相同,但现在使用 DTHD 分类变量。这意味着关键修改是现在使用 DTHD 作为响应变量,通过以下代码选择:

```
##########Selecting the DTHD, ordinal output######
y1=Data.Final$DTHD
y2=y1
n=dim(Data.Final)[1]
```

另外,通过采用五折且不调优、忽略 G × E 互作项,针对四种核类型得到以下结果:

```
 > results
  Type PCCC
 1 radial  0.76875
 2 linear  0.65625
 3 polynomial 0.76250
 4 sigmoid 0.73125
```

这里最佳预测在高斯(径向)核下获得,PCCC = 0.76875;最差在线性核下获得,PCCC = 0.65625。重现这些结果的完整代码见附录 2。下面我们还给出采用五折交叉验证,但对非线性核调优 gamma 和 cost、对线性核仅调优 cost 的性能。

```
 > results
  Type PCCC
 1 linear  0.65625
 2 radial  0.76875
 3 polynomial 0.76250
 4 sigmoid 0.74375
```

再次,最佳预测在高斯核下观察到,最差在线性核下;然而,使用默认的 gamma 和 cost 值时没有改善。在本例中,我们看到用 e1071 库对二元或有序数据实施 SVM 方法是相同的,只需注意将响应变量定义为因子。然而,该库默认用于二元数据,因为 SVM 的机制(上面推导的)是为二元数据设计的。对于有序数据(多类分类),e1071 库默认实施上面解释的"一对一"方法,训练 $k(k - 1) \/ 2$ 个二元分类器,并通过投票方案找到合适的类别。

== 9.6　支持向量回归

支持向量回归(SVR)受用于二元响应变量的支持向量机算法启发。该算法的主要思想是只使用绝对值小于某个常数(称为 ε-敏感度)的残差,即对数据拟合宽度为 ε 的管道,如图 9.10 所示。

#figx("figures/ch09_9_Fig10.png", "9.10", [ε-不敏感回归带。蓝色实线表示估计的回归曲线 $f(bold(x))$], width: 15.03cm)

与二元分类类似,定义两组点:落在管道内的点,它们与预测函数的距离为 ε 且因此不受惩罚;以及落在管道外的点,它们根据与预测函数的距离受到惩罚,其方式类似于 SVM 在分类中使用的惩罚。由于支持向量回归(SVR)背后的思想与 SVM 非常相似,即寻找一个在核诱导特征空间中拟合良好的超平面,利用原始特征获得良好的泛化性能。因此,本书不详细介绍 SVR 理论,感兴趣的读者可参阅以下文献:Burges(1998); Awad and Khanna(2015)。此外,对于预测连续结局,SVR 的性能是否优于任何类型的回归机器尚无共识。因此,下面我们说明 e1071 库中 SVR 的实现。

=== 连续数据的示例 9.3

我们再次使用 EYT Toy 数据集,由 40 个品系、四个环境(Bed5IR、EHT、Flat5IR 和 LHT)和四个响应变量 DTHD、DTMT、GY 和 Height 组成,但现在使用连续变量 GY。

由于数据集相同,实施所用全部代码相同,但现在使用连续变量 GY。该连续响应变量通过以下代码选择:

```
##########Selecting the GY, continuous response variable######
y1=Data.Final$GY
y2=y1
n=dim(Data.Final)[1]
```

需要指出的是,实施 SVR 的代码与实施 SVM 的代码完全相同,不同之处在于这里不需要把响应变量(结局)设为因子,因为现在响应变量是连续的。现在不使用 G × E 互作的代码见附录 3,该代码与附录 2 中代码的唯一区别如下:

```
X2=X1
actual_CV=r
y1=y2
positionTST=c(CrossV$CrossValidation_list[[r]])
```

通过采用五折且不调优、忽略 G × E 互作项,针对五种核类型得到以下结果:

```
  > results
  Type  MSE
  1 linear 0.3403227
  2 radial 1.0868555
  3 polynomial 2.8076426
  4 sigmoid 0.4211818
```

这里我们看到最佳预测由线性核获得,次佳为 sigmoid 核,最差为多项式核。当考虑 G × E 互作项时,以 MSE 衡量的预测性能等于

```
  > results
  Type MSE
  1 linear  1.366566e+01
  2 radial  2.052131e+00
  3 polynomial 6.675209e+06
  4 sigmoid 2.296421e+00
```

一般而言,考虑 G × E 互作项产生了更差的预测性能。但现在最佳预测在径向核下获得,最差在多项式核下获得。这些结果同样使用附录 3 得到,但令 `X1 = as.data.frame(cbind(ZT, Z1G, Z2TG))`。

最后,本章提供了支持向量机的基本原理,对其进行了相当详细的研究,使用户理解这一强大方法的基础。我们提供了许多应用于基因组预测的示例,说明了如何对有或无基因型 × 环境互作的二元、有序和连续结局拟合 SVM 方法。我们还提供了手工构建某些核所需的组成部分,这是捕获输入数据非线性特征的关键。

=== 附录 1

忽略 G × E 互作项、响应变量为二分类变量 Height 时,不同类型核的调优过程。

```
rm(list=ls())
library(BMTME)
library(plyr)
library(tidyr)
library(dplyr)
library(e1071)
library(caret)
#################Loading the data###############################
load("Data_Toy_EYT.RData")
ls()
Gg=data.matrix(G_Toy_EYT)
Data.Final=Pheno_Toy_EYT
##########Ordering the data####################################
Data.Final=Data.Final[order(Data.Final$Env,Data.Final$GID),]
########Creating the design matrix of lines ##################
Z1G=model.matrix(~0+as.factor(Data.Final$GID))
L=t(chol(Gg))
Z1G=Z1G%*%L
ZT=model.matrix(~0+as.factor(Data.Final$Env))
Z2TG=model.matrix(~0+Z1G:as.factor(Data.Final$Env))
############Preparation for training-testing sets############
Data.Final_1=Data.Final[,c(1:3)]
colnames(Data.Final_1)=c("Line","Env","Response")
Env=unique(Data.Final_1$Env)
nI=length(unique(Data.Final$Env))
#############Training-testing partitions#####################
nCV=5
CrossV<-CV.KFold(Data.Final_1, K =nCV, set_seed=123)
Y=Data.Final[,3:ncol(Data.Final)]
y1=Y$Height+1
y2=y1
n=dim(Y)[1]
##########Concatenating the information for input information####
X1=as.data.frame(cbind(ZT,Z1G))
dim(X1)
Pred_all_traits<-data.frame()
results<-data.frame() #save cross-validation results
Type=list("linear","radial","polynomial","sigmoid")
for (i in 1:4){
PCCC_Part=c()
for(r in 1:nCV) {
 ##### a) input, output, and testing set###################
X2=X1
actual_CV=r
y1=as.factor(y2)
positionTST=c(CrossV$CrossValidation_list[[r]])
###### b) Training and testing sets#######################
X_tr=droplevels(X2[-positionTST,])
X_ts=droplevels(X2[positionTST,])
y_tr=y1[-positionTST] ###Training
y_ts=y1[positionTST]
####### c) Deleting columns with no variance##############
var_x=apply(X_tr,2,var)
length(var_x)
pos_var0=which(var_x>0)
length(pos_var0)
X_tr_New=X_tr[,pos_var0]
X_ts_New=X_ts[,pos_var0]
####### d) Grid and tuning process#############################
Nobs=nrow(X_tr_New)
Ncols=ncol(X_tr_New)
Ncols_2=Ncols-10
gamma_values=seq(1/(Ncols-3),1/(Ncols-20),1/(10*Ncols))
obj<-tune(svm,train.y=y_tr,train.x=X_tr_New, kernel=Type[[i]],ranges=list(gamma=gamma_values, cost =seq(1.3, 2, 0.05)),tunecontrol = tune.control(sampling = "fix"))
Par_gamma=as.numeric(obj$best.parameters[1])
Par_cost=as.numeric(obj$best.parameters[2])
Best.model=obj$best.model
#########e) predictions with the best model######################
ypred=predict(Best.model,X_ts_New)
Predicted=ypred
Observed=y_ts
xtab <- table(Observed, Predicted)
Conf_Matrix=confusionMatrix(xtab)
#######Calculating the accuracy in terms of PCCC#########
PCCC=Conf_Matrix$overall[1]
PCCC_Part=c(PCCC_Part,PCCC)
}
PCCC_Part
results=rbind(results,data.frame(Type=Type[[i]], PCCC=mean(PCCC_Part)))
}
results
```

=== 附录 2

忽略 G × E 互作项、不调优时,使用三类别有序响应变量 DTHD 对不同类型核训练 SVM 模型。

```
rm(list=ls())
library(BMTME)
library(plyr)
library(tidyr)
library(dplyr)
library(e1071)
library(caret)
########Loading the data#######################################
load("Data_Toy_EYT.RData")
ls()
Gg=data.matrix(G_Toy_EYT)
Data.Final=Pheno_Toy_EYT
########Ordering the data#####################################
Data.Final=Data.Final[order(Data.Final$Env,Data.Final$GID),]
########Creating the design matrix of Lines ##################
Z1G=model.matrix(~0+as.factor(Data.Final$GID))
L=t(chol(Gg))
Z1G=Z1G%*%L
ZT=model.matrix(~0+as.factor(Data.Final$Env))
Z2TG=model.matrix(~0+Z1G:as.factor(Data.Final$Env))
######Preparation for building training-testing sets###########
Data.Final_1=Data.Final[,c(1:3)]
colnames(Data.Final_1)=c("Line","Env","Response")
Env=unique(Data.Final_1$Env)
nI=length(unique(Data.Final$Env))
#############Training-testing partitions#####################
nCV=5
CrossV<-CV.KFold(Data.Final_1, K =nCV, set_seed=123)
##########Selecting the DTHD, ordinal output######
Y=Data.Final[,3:ncol(Data.Final)]
y1=Y$DTHD
y1
y2=y1
n=dim(Y)[1]
##########Concatenating the information for input information####
X1=as.data.frame(cbind(ZT,Z1G))
dim(X1)
Pred_all_traits<-data.frame()
results<-data.frame() #save cross-validation results
Type=list("radial","linear","polynomial","sigmoid")
for (i in 1:4){
 PCCC_Part=c()
for(r in 1:nCV) {
###### a) input, output, and testing set###################
X2=X1
actual_CV=r
y1=as.factor(y2)
positionTST=c(CrossV$CrossValidation_list[[r]])
###### b) Training and testing sets#######################
X_tr=droplevels(X2[-positionTST,])
X_ts=droplevels(X2[positionTST,])
y_tr=y1[-positionTST] ###Training
y_ts=y1[positionTST]
####### c) Deleting columns with no variance##############
var_x=apply(X_tr,2,var)
length(var_x)
pos_var0=which(var_x>0)
length(pos_var0)
X_tr_New=X_tr[,pos_var0]
X_ts_New=X_ts[,pos_var0]
####### d) Fitting the model with SVM######################
fm1=svm(y=y_tr,x=X_tr_New,kernel=Type[[i]])
ypred=predict(fm1,X_ts_New)
Predicted=ypred
Observed=y_ts
xtab <- table(Observed, Predicted)
Conf_Matrix=confusionMatrix(xtab)
####### e) Calculating the accuracy in terms of PCCC#########
PCCC=Conf_Matrix$overall[1]
PCCC_Part=c(PCCC_Part,PCCC)
}
PCCC_Part
results=rbind(results,data.frame(Type=Type[[i]], PCCC=mean(PCCC_Part)))
}
results
```

=== 附录 3

忽略 G × E 互作项、不调优时,使用连续响应变量 GY 对不同类型核训练 SVR 模型。

```
rm(list=ls())
library(BMTME)
library(plyr)
library(tidyr)
library(dplyr)
library(e1071)
load("Data_Toy_EYT.RData")
ls()
Gg=data.matrix(G_Toy_EYT)
G=Gg
Data.Final=Pheno_Toy_EYT
Data.Final=Data.Final[order(Data.Final$Env,Data.Final$GID),]
########Creating the design matrix of lines ##################
Z1G=model.matrix(~0+as.factor(Data.Final$GID))
L=t(chol(Gg))
Z1G=Z1G%*%L
ZT=model.matrix(~0+as.factor(Data.Final$Env))
Z2TG=model.matrix(~0+Z1G:as.factor(Data.Final$Env))
nCV=5
Data.Final_1=Data.Final[,c(1:3)]
colnames(Data.Final_1)=c("Line","Env","Response")
Env=unique(Data.Final_1$Env)
nI=length(unique(Data.Final$Env))
#############Training-testing partitions#####################
CrossV<-CV.KFold(Data.Final_1, K =nCV, set_seed=123)
Y=Data.Final[,3:ncol(Data.Final)]
head(Y)
y1=Y$GY
y2=y1
n=dim(Y)[1]
##########Joining the information for input information####
X1=as.data.frame(cbind(ZT,Z1G))
dim(X1)
Pred_all_traits<-data.frame()
results<-data.frame() #save cross-validation results
Type=list("linear","radial","polynomial","sigmoid")
for (i in 1:4){
MSE_Part=c()
for(r in 1:nCV) {
#r=1
X2=X1
actual_CV=r
y1=y2
#y1=as.factor(y2)
positionTST=c(CrossV$CrossValidation_list[[r]])
##############Training and testing sets################
X_tr=droplevels(X2[-positionTST,])
X_ts=droplevels(X2[positionTST,])
y_tr=y1[-positionTST] ###Training
y_ts=y1[positionTST]
##########Deleting columns with no variance##############
var_x=apply(X_tr,2,var)
length(var_x)
pos_var0=which(var_x>0)
length(pos_var0)
X_tr_New=X_tr[,pos_var0]
X_ts_New=X_ts[,pos_var0]
#########Fitting the model with SVM######################
fm1=svm(y=y_tr,x=X_tr_New,kernel=Type[[i]])
ypred=predict(fm1,X_ts_New)
Predicted=as.numeric(ypred)
Observed=as.numeric(y_ts)
MSE=mean((Predicted-Observed)^2)
MSE_Part=c(MSE_Part,MSE)
}
MSE_Part
mean(MSE_Part)
results=rbind(results,data.frame(Type=Type[[i]], MSE=mean(MSE_Part)))
}
results
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Attewell P, Monaghan DB, Kwong D (2015) Data mining for the social sciences: an introduction. University of California Press, Oakland],
  [\[2\]], [Awad M, Khanna R (2015) Efficient learning machines—theories, concepts, and applications for engineers and system designers. Apress Open],
  [\[3\]], [Bishop CM (2006) Pattern recognition and machine learning. Springer Science + Business Media, LCC, New York],
  [\[4\]], [Burges CJ (1998) A tutorial on support vector machines for pattern recognition. Data Min Knowl Disc 2(2):121–167],
  [\[5\]], [Byun H, Lee SW (2002) Applications of support vector machines for pattern recognition: a survey. In: SVM ‘02 proceedings of the first international workshop on pattern recognition with support vector machines. Springer, London, pp 213–236],
  [\[6\]], [Cortes C, Vapnik V (1995) Support-vector network. Mach Learn 20:125],
  [\[7\]], [James G, Witten D, Hastie T, Tibshirani R (2013) An introduction to statistical learning: with applications in R. Springer, New York],
  [\[8\]], [R Core Team (2018) R: a language and environment for statistical computing. R Foundation for Statistical Computing, Vienna. ISBN 3-900051-07-0. http://www.R-project.org/],
  [\[9\]], [Vapnik V (1995) The nature of statistical learning theory. Springer, New York],
)

