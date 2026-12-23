// 第 8 章  Reproducing Kernel Hilbert Spaces Regression and Classification Methods
// 自动生成，请勿手改；修改 translated/ch08_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 8 章　再生核希尔伯特空间回归与分类方法

== 8.1　再生核希尔伯特空间(RKHS)

遗传研究的主要目标之一是准确的表型预测。对于具有少量风险变异的孟德尔疾病,这一目标已基本实现(Schrodi et al. 2014)。然而,许多性状(如籽粒产量)具有尚未被很好理解的复杂遗传结构(Golan and Rosset 2014),这类性状的表型预测仍是一个重大挑战。复杂表型预测的一个关键挑战是准确建模遗传互作,通常称为上位效应(Cordell 2002)。近年来,越来越多的证据表明上位互作在整个生物学中普遍存在(Moore and Williams 2009; Lehner 2011; Hemani et al. 2014; Buil et al. 2015)。人们普遍接受:一方面上位互作在生物学上是合理的(Zuk et al. 2012),另一方面它们难以检测(Cordell 2009),这表明它们可能对我们在建模复杂可遗传性状方面的有限成功有很大影响。

再生核希尔伯特空间(RKHS)回归是最早被建议用于植物和动物育种中预测复杂性状的统计机器学习方法之一(Gianola et al. 2006; Gianola and van Kaam 2008)。RKHS 是函数构成的 Hilbert 空间,其中所有求值泛函都是有界线性泛函。RKHS 方法的基本思想是将包含在有限维向量空间中的给定原始输入数据投影到无限维 Hilbert 空间。核方法包括使用核函数变换数据,然后对变换后的数据应用常规统计机器学习技术,以期获得更好的结果。基于隐式变换的方法(RKHS 方法)在分析来自各个研究领域的数据集中的非线性模式方面已变得非常流行。此外,核函数的引入已成为获得没有天然向量表示的对象之间相似性度量的有效替代。尽管核方法最著名的应用是支持向量机(SVM,将在下一章研究),但最近表明,任何基于对象间距离的学习算法都可以用核函数来表述,即应用所谓的"核技巧"。然而,RKHS 方法并不局限于回归;它们在分类和数据压缩问题上也非常强大,并且在理论上适合处理一般的非线性现象。因此,它们获得了广泛的实际应用,从生物信息学到文本分类,从图像分析到网络检索,从三维重建到手写识别,从地统计学到化学信息学。基于核的方法日益流行也部分归因于它们提供了一种丰富的方式来捕获数据中的非线性模式,而这些模式是常规线性统计学习方法无法捕获的。在基因组选择中,RKHS 方法的应用持续增加,例如,Long 等(2010)发现 RKHS 方法在肉鸡体重方面优于线性模型。Crossa 等(2010)比较了 RKHS 与贝叶斯 Lasso,发现 RKHS 在小麦数据集中优于贝叶斯 Lasso,但在玉米数据集中观察到两种方法性能相似。Cuevas 等(2016, 2017, 2018)发现,在玉米和小麦数据上使用高斯核的 RKHS 方法优于线性模型。Cuevas 等(2019)还发现,当使用系谱、标记和近红外光谱(NIR)数据(一种廉价且无损的高通量表型技术,用于预测植物育种试验中未观测品系的表现)时,核方法(高斯核和反余弦核)在预测性能方面优于线性模型。然而,其他作者发现 RKHS 方法与线性模型之间差异很小,例如 Tusell 等(2013)对猪产仔数的研究,Long 等(2010)和 Morota 等(2013)对奶牛种公牛后裔测定的研究,以及 Morota 等(2014)对奶牛表型的研究。这些出版物经验性地表明,RKHS 方法具有等于或优于线性模型的预测能力。因此,核方法在基因组选择中的应用预计将继续增加,因为它们可以在当前的基因组预测软件中实现,并且它们(a)非常灵活;(b)易于解释;(c)在纳入隐含形式的基因作用方面理论上具有吸引力(Gianola et al. 2006; Gianola and van Kaam 2008);(d)这些方法可用于几乎任何类型的信息(例如协变量、字符串、图像和图)(de los Campos et al. 2010);(e)即使原始输入信息的列数 $(p)$ 多于观测数 $(n)$,计算也在 $n$ 维空间中执行,从而避免了 $p >> n$ 问题(de los Campos et al. 2010);(f)它们提供了一个新的视角,其全部潜力仍远未被理解;(g)由于计算效率、鲁棒性和稳定性,它们非常有吸引力。

本章的目标是向用户(学生或科学家)提供基于核的回归和分类方法的友好介绍。我们还涵盖核方法的要点,并通过示例向用户展示如何为基因组选择背景下的应用手工构造核算法。

== 8.2　广义核模型

与任何回归问题一样,广义核模型假设我们有配对 $(y_i, bold(x)_i)$,$i = 1, dots, n$,其中 $y_i$ 和 $bold(x)_i$ 是在个体 $i$ 中测量的响应变量和自变量(系谱或标记数据)向量,且 $y_i$ 与 $bold(x)_i$ 之间的关系由下式给出

#eqn(none)[$ "Distribution" : y_i tilde.op p (y_i \| mu_i) $]

#eqn(none)[$ "Linear" med "predictor" : eta_i = f (bold(x)_i) = eta_0 + bold(k)_i^("T") bold(beta) $]

#eqn(none)[$ "Link" med "function" : eta_i = g (mu_i) $]

其中 $g(dot)$ 是已知的链接函数,$mu_i = h(eta_i)$,$h(dot)$ 表示逆链接函数,$f(bold(x)_i) = eta_0 + bold(k)_i^T bold(beta)$,$eta_0$ 是截距项,$bold(k)_i = [K(bold(x)_i, bold(x)_1), dots, K(bold(x)_i, bold(x)_n)]^T$,$K(dot, dot)$ 是核函数,$bold(beta) = (beta_1, dots, beta_n)^T$ 是 $n times 1$ 系数向量。这个广义核模型为基于核的分析提供了一个统一框架,可处理连续、二元、分类和计数数据,因为不同的 $p(y_i | mu_i)$ 和 $g(dot)$ 产生不同的模型。非常有趣的是,在核框架下,问题被简化为寻找 $n$ 个回归系数而不是像常规回归模型中的 $p$ 个,从而避免了求解 $p >> n$ 回归问题。此外,当基因型和表型的联系方式不能被数量遗传学中标准的线性加性模型很好地处理时,核方法非常有用。

=== 8.2.1　频率学派范式下的参数估计

推断 $f$ 需要定义一个函数集合(或空间),将通过某个准则从中选择一个元素 $hat(f)$。具体而言,在 RKHS 中,估计通过求解以下优化问题获得:

#eqn("8.1")[$ underbrace(min, f in H med) {1 / n sum_(i = 1)^n L (y_i \, f (bold(x)_i)) + lambda lr(bar.v.double f bar.v.double)_H^2} \, $]

这意味着优化问题在函数空间 $H$(一个 RKHS)内进行,$f in H$,且 $||f||_H$ 表示 $f$ 在 Hilbert 空间 $H$ 中的范数;$L(y_i, f(bold(x)_i))$ 是某种拟合优度度量,即视为负条件对数似然的损失函数,应根据响应变量类型选择。例如,对于连续结局,应按高斯分布构造;响应变量为二元时按 Bernoulli 分布构造;响应为计数时按 Poisson 或负二项分布构造;为分类时按多项分布构造。$lambda$ 是平滑(或正则化)参数,应为正值并控制模型拟合优度与复杂度之间的权衡;$||f||_H^2$ 是 $f(bold(x)_i)$ 在 $H$ 上范数的平方,是模型复杂度的一个度量(de los Campos et al. 2010)。Hilbert 空间是完备线性空间,其范数为空间中内积的平方根。与我们讨论相关的 Hilbert 空间是实值函数的 RKHS,这里记为 $H$。对实函数 RKHS 更多技术细节感兴趣的读者可阅读 Wahba(1990)。根据表示定理(Wahba 1990),它告诉我们高维或无限维空间中某些正则化泛函的解落在有限维空间中,因此(8.1)的解具有线性表示

#eqn("8.2")[$ f (bold(x)_i) = eta_0 + sum_(j = 1)^n beta_j K (bold(x)_i \, bold(x)_j) = eta_0 + bold(k)_i^("T") bold(beta) \, $]

其中 $eta_0$ 是截距项,$K(dot, dot)$ 是核函数,$bold(k)_i = [K(bold(x)_i, bold(x)_1), dots, K(bold(x)_i, bold(x)_n)]^T$ 如前定义,$beta_j$ 是 beta 系数。注意 $||f||_H^2 = sum_(l, j = 1)^n beta_l beta_j K(bold(x)_l, bold(x)_j)$,并且通过将(8.2)代入(8.1),我们得到频率学派框架下关于 $eta_0$ 和 $bold(beta)$ 的最小化问题,如同 Gianola 等(2006)和 Zhang 等(2011)所做的那样:

#eqn("8.3")[$ underbrace(min, eta_0 \, bold(beta) med) {1 / n sum_(i = 1)^n L (y_i \, eta_0 + bold(k)_i^("T") bold(beta)) + lambda / 2 bold(beta)^("T") bold(K) bold(beta)} \, $]

其中 $bold(K) = [bold(k)_1, dots, bold(k)_n]$ 是以 $bold(k)_i$ 如上定义的 $n times n$ 核矩阵。由于 $bold(K)$ 需要是对称半正定的,项 $bold(beta)^T bold(K) bold(beta)$ 是关于训练数据的经验 RKHS 范数;$lambda$ 是平滑(或正则化)参数,应为正值并控制模型拟合优度与复杂度之间的权衡;因子 $1 / 2$ 是为方便而引入的。(8.3)的第二项作为惩罚项加到负对数似然上。目标是寻找 $eta_0$ 和 $bold(beta)$,等价于寻找使(8.3)最小化的 $f(bold(x)_i) = eta_0 + bold(k)_i^T bold(beta)$。$f(bold(x)_i)$ 基于核函数的基展开,关系 $f(bold(x)_i) = eta_0 + bold(k)_i^T bold(beta)$ 来自表示定理(Wahba 1990)。因此,广义 RKHS 方法下的模型设定取决于损失函数 $L(dot, dot)$ 的选择、用于构建 $bold(K)$ 的 Hilbert 空间 $H$ 以及平滑参数 $lambda$。平滑参数 $lambda$ 可以在频率学派框架下通过交叉验证或广义交叉验证选择,也可以在贝叶斯框架下通过为 beta 系数指定先验分布来选择(Gianola and van Kaam 2008)。需要指出的是,当响应变量编码为 $y_i in {-1, 1}$ 且使用 hinge 函数作为损失函数时,要求解的问题就是标准支持向量机(Vapnik 1998),将在下一章研究。

=== 8.2.2　核函数

核函数将一对对象的信息转换为表示其相似性的定量度量,要求该函数应用于任何对象子集时必须产生对称半正定(psd)矩阵。psd 要求确保了在惩罚回归模型中使用核的统计基础。从统计角度看,核矩阵可以看作协方差矩阵,我们稍后将说明这如何有助于核的构造。核用于将输入数据 $bold(x)_1, dots, bold(x)_n in X$ 非线性变换到高维特征空间。下面我们给出核函数的定义。

核函数。核函数 $K$ 是一个"相似性"函数,它对应于某个扩展特征空间中的内积,对所有 $bold(x)_i, bold(x)_j in X$ 满足

#eqn(none)[$ K (bold(x)_i \, bold(x)_j) = phi (bold(x)_i)^("T") phi (bold(x)_j) \, $]

其中 $phi$ 是从 $X$ 到(内积)特征空间 $F$ 的映射(变换),$phi: bold(x) -> phi(bold(x))$。由该定义,我们可以看到核具有以下性质:

#listblock(
  [1.], [(1.) 它是其参数的对称函数,因此 $K(bold(x)_i, bold(x)_j) = K(bold(x)_j, bold(x)_i)$。],
  [2.], [(2.) 函数 $K(bold(x)_i, bold(x)_j)$ 是有效核的一个充分必要条件是(Shawe-Taylor and Cristianini 2004):Gram 矩阵(也称为核矩阵 $bold(K)$),其元素由 $K(bold(x)_i, bold(x)_j)$ 给出,对所有可能的 $bold(x)_1, dots, bold(x)_n in X$ 选择都应为半正定的。],
  [3.], [(3.) 核就是所有满足 Mercer 定理的函数 $K(bold(u), bold(v))$,即对所有平方可积函数 $g(dot)$ 满足下列条件的函数:
#eqn(none)[$ integral_(bold(u) \, bold(v)) K (bold(u) \, bold(v)) g (bold(u)) g (bold(v)) d bold(u) d bold(v) > 0 $]],
)

Mercer 定理是向量空间有限正半定性性质的等价表述。有限正半定性性质表明,核矩阵构成了核方法技术的核心数据结构。通过操纵核矩阵,可以调节数据在核定义的特征空间中的相应嵌入。

下面给出一个核函数效用的例子并说明其如何工作。假设我们测量了一个含 $n$ 株植物的样本,具有两个自变量 $(x_1, x_2)$ 和一个二元因变量 $(y)$,即 $(x_(1 1), x_(2 1), y_1), dots, (x_(1 n), x_(2 n), y_n)$。然后把观测数据绘制在图 8.1(左面板)中,由于响应变量是二元的,我们用三角形表示患病植物、叉号表示未患病植物。目标是用图 8.1 给出的数据作为训练集为未见数据构建分类器。由于真实决策边界在预测变量空间中是一个椭圆(图 8.1 左面板),不可能创建线性决策边界来分离两类植物(患病与未患病)。核的作用是:首先通过非线性映射函数将输入信息(预测变量)变换(映射)到特征映射中,使问题可以简化为估计患病与未患病植物之间的超平面(线性边界),从而估计该边界。我们用以下非线性映射 $phi(bold(x)) = (z_1 = x_1^2, z_2 = x_2^2, z_3 = sqrt(2) x_1 x_2)$ 将输入信息(图 8.1 左面板)映射到特征空间(图 8.1 右面板),椭圆变成平行于 $z_3$ 轴的超平面,这意味着所有点都绘制在 $(z_1, z_2)$ 平面上。因此,在特征空间中,问题简化为从映射后的数据点估计超平面。

#figx("figures/ch08_8_Fig1.png", "8.1", [将具有二元因变量 $(y$;叉号 $= 1$,三角形 $= 0)$、真实决策边界在预测变量空间中为椭圆(左面板)的两个预测变量 $(x_1, x_2)$ 问题,通过非线性映射 $phi(bold(x))$ 映射到特征映射:输入空间(左面板)与特征空间(右面板)], width: 16.30cm)

因此,在广义核模型中,核函数 $(H)$ 的选择至关重要,因为它定义了在其中搜索 $f$ 的函数空间,并且 Hilbert 空间是赋范空间(Akhiezer and Glazman 1963)。如上所述,通过选择 $H$ 就自动定义了再生核 $(K)$,它至少应该是 psd 矩阵(de los Campos et al. 2010)。核函数的成功实现需要两个主要性质:首先,它应尽可能精确地捕获特定任务和领域的相似性度量;其次,其构造所需的计算资源应显著少于显式求值相应特征映射 $phi$ 所需的资源。

我们将原始输入信息 $(bold(X))$ 称为输入空间。然后,用核方法,我们为此空间 $X$ 中的每一对元素(列)定义一个对应于实值的函数。用核函数变换后的特征信息称为映射特征空间。

=== 8.2.3　核技巧

核技巧是指使用核函数在高维空间(隐式特征空间)中操作,而从不计算数据在该空间中的坐标,只需计算特征空间中所有数据对图像之间的内积。这种操作在计算上通常比显式计算坐标更便宜。这意味着核技巧允许在变换后的数据空间中高效地进行代数运算,而无需知道变换 $phi$。因此,核技巧是一种以低成本计算高维空间中内积的计算技巧。原则上,任何针对 $X subset RR^n$ 中数据、能够在计算算法中用点积表述的统计机器学习技术,都可以利用核技巧推广到变换后的数据。核函数已被引入用于序列数据、图、文本、图像以及向量。

为了更好地理解核技巧,我们给出一个例子。假设我们测量了四个个体的两个自变量 $(x_1, x_2)$。用矩阵记号表示,自变量(输入信息)的信息等于

#eqn(none)[$ bold(X) = mat(delim: "[", x_11, x_12; x_21, x_22; x_31, x_32; x_41, x_42) $]

并假设我们将构建一个 2 次多项式核,其中

#eqn(none)[$ phi (upright(bold(x))_i)^("T") = (z_1 = x_1^2 \, z_2 = x_2^2 \, z_3 = sqrt(2) x_1 x_2) . $]

因此,为了构建 Gram 矩阵(核矩阵),我们需要计算

#eqn(none)[$ bold(K) = mat(delim: "[", phi (upright(bold(x))_1)^("T") phi (upright(bold(x))_1), phi (upright(bold(x))_1)^("T") phi (upright(bold(x))_2), phi (upright(bold(x))_1)^("T") phi (upright(bold(x))_3), phi (upright(bold(x))_1)^("T") phi (upright(bold(x))_4); phi (upright(bold(x))_2)^("T") phi (upright(bold(x))_1), phi (upright(bold(x))_2)^("T") phi (upright(bold(x))_2), phi (upright(bold(x))_2)^("T") phi (upright(bold(x))_3), phi (upright(bold(x))_2)^("T") phi (upright(bold(x))_4); phi (upright(bold(x))_3)^("T") phi (upright(bold(x))_1), phi (upright(bold(x))_3)^("T") phi (upright(bold(x))_2), phi (upright(bold(x))_3)^("T") phi (upright(bold(x))_3), phi (upright(bold(x))_3)^("T") phi (upright(bold(x))_4); phi (upright(bold(x))_4)^("T") phi (upright(bold(x))_1), phi (upright(bold(x))_4)^("T") phi (upright(bold(x))_2), phi (upright(bold(x))_4)^("T") phi (upright(bold(x))_3), phi (upright(bold(x))_4)^("T") phi (upright(bold(x))_4)) $]

这意味着我们需要用 $phi(bold(x)_i)^T phi(bold(x)_j)$ 计算每个坐标($bold(K)$ 的单元格),其中 $i, j = 1, 2, 3, 4$。注意

#eqn(none)[$ phi (upright(bold(x))_i)^("T") phi (upright(bold(x))_j) = (x_(i 1)^2 \, x_(i 2)^2 \, sqrt(2) x_(i 1) x_(i 2)) mat(delim: "[", x_(j 1)^2;  x_(j 2)^2;  sqrt(2) x_(j 1) x_(j 2)) = x_(i 1)^2 x_(j 1)^2 + 2 x_(i 1) x_(i 2) x_(j 1) x_(j 2) + x_(i 2)^2 x_(j 2)^2 $]

#eqn(none)[$ = (x_(i 1) x_(j 1) + x_(i 2) x_(j 2))^2 . $]

因此,

#eqn(none)[$ bold(K) = mat(delim: "[", (x_11 x_11 + x_12 x_12)^2, (x_11 x_21 + x_12 x_22)^2, (x_11 x_31 + x_12 x_32)^2, (x_11 x_41 + x_12 x_42)^2; (x_21 x_11 + x_22 x_12)^2, (x_21 x_21 + x_22 x_22)^2, (x_21 x_31 + x_22 x_32)^2, (x_21 x_41 + x_22 x_42)^2; (x_31 x_11 + x_32 x_12)^2, (x_31 x_21 + x_32 x_22)^2, (x_31 x_31 + x_32 x_32)^2, (x_31 x_41 + x_32 x_42)^2; (x_41 x_11 + x_42 x_12)^2, (x_41 x_21 + x_42 x_22)^2, (x_41 x_31 + x_42 x_32)^2, (x_41 x_41 + x_42 x_42)^2) $]

为了计算 $bold(K)$,我们使用 $phi(bold(x)_i)^T phi(bold(x)_j)$ 计算了每个坐标。然而,注意

#eqn(none)[$ phi (upright(bold(x))_i)^("T") phi (upright(bold(x))_j) = (x_(i 1) x_(j 1) + x_(i 2) x_(j 2))^2 = (bold(x)_i^("T") bold(x)_j + 0)^2 \, $]

其中 $bold(x)_i^T = [x_(i 1), x_(i 2)]$,且 $bold(x)_j = mat(delim: "[", x_(j 1); x_(j 2))$。

因此,函数

#eqn(none)[$ K (upright(bold(x))_j \, upright(bold(x))_j) = (bold(x)_i^("T") bold(x)_j + 0)^2 $]

对应于 $d = 2$、常数 $a = 0$ 的多项式核,其特征空间为 $F$。这意味着我们可以在不显式求值坐标的情况下计算两个点在特征空间中投影的内积。换句话说,核技巧意味着我们可以在不知道 $phi(bold(x)_i)$ 真实性质的情况下计算核矩阵 $bold(K)$ 的每个元素(坐标);我们只需要知道核函数 $K(bold(x)_i, bold(x)_j)$。这意味着核函数是在统计机器学习中实现核方法的关键要素。

下面再给出另一个简单例子,也使用 2 次多项式核,具有相同的两个自变量 $(x_1, x_2)$,但常数 $a = 1$,即 $K(bold(x)_i, bold(x)_j) = (bold(x)_i^T bold(x)_j + 1)^2$。根据核技巧,这意味着我们不需要知道 $phi(bold(x)_i)$ 来计算核矩阵 $bold(K)$ 的所有坐标,因为每个坐标将取值

#eqn(none)[$ K (upright(bold(x))_j \, upright(bold(x))_j) = (bold(x)_i^("T") bold(x)_j + 1)^2 = (x_(i 1) x_(j 1) + x_(i 2) x_(j 2) + 1)^2\
 = (x_(i 1) x_(j 1) + x_(i 2) x_(j 2))^2 + 2 (x_(i 1) x_(j 1) + x_(i 2) x_(j 2)) + 1\
 = x_(i 1)^2 x_(j 1)^2 + 2 x_(i 1) x_(i 2) x_(j 1) x_(j 2) + x_(i 2)^2 x_(j 2)^2 + 2 (x_(i 1) x_(j 1) + x_(i 2) x_(j 2)) + 1 . $]

因此,$bold(K)$ 矩阵为

#eqn(none)[$ = mat(delim: "[", (x_11 x_11 + x_12 x_12 + 1)^2, (x_11 x_21 + x_12 x_22 + 1)^2, (x_11 x_31 + x_12 x_32 + 1)^2, (x_11 x_41 + x_12 x_42 + 1)^2; (x_21 x_11 + x_22 x_12 + 1)^2, (x_21 x_21 + x_22 x_22 + 1)^2, (x_21 x_31 + x_22 x_32 + 1)^2, (x_21 x_41 + x_22 x_42 + 1)^2; (x_31 x_11 + x_32 x_12 + 1)^2, (x_31 x_21 + x_32 x_22 + 1)^2, (x_31 x_31 + x_32 x_32 + 1)^2, (x_31 x_41 + x_32 x_42 + 1)^2; (x_41 x_11 + x_42 x_12 + 1)^2, (x_41 x_21 + x_42 x_22 + 1)^2, (x_41 x_31 + x_42 x_32 + 1)^2, (x_41 x_41 + x_42 x_42 + 1)^2) $]

这意味着我们在没有先计算 $phi(bold(x)_i)$ 的情况下计算了 $bold(K)$ 的每个坐标。这个技巧非常有用,因为在这个例子中计算 $bold(K)$ 的每个坐标时,我们只对原始维数中的大小为 2 的向量进行点积,而不是对维数为 $mat(delim: "(", 2 + 2, 2) = 6$ 的向量进行点积,这个 6 是本例中 $phi(bold(x)_i)^T = [x_(i 1)^2, sqrt(2) x_(i 1), sqrt(2) x_(i 1) x_(i 2), sqrt(2) x_(i 2), x_(i 2)^2, 1]$ 的维数。因此,该技巧由于所需计算资源更少而便于计算 $bold(K)$。其效用在大型维数设置下更能体现。例如,假设每个个体的输入信息 $(bold(x)_i)$ 包含 784 个自变量;这意味着计算矩阵 $bold(K)$ 时,对每个坐标只需要进行维数为 784 的向量的点积,而不是维数为 $mat(delim: "(", 784 + 2, 2) = 308 505$ 的点积,后者是同一 2 次多项式核的 $phi(bold(x)_i)^T$ 的维数。因此,核方法非常适合处理海量信息,因为计算负担可以与数据点数量成正比,而不是与预测变量数量(例如基因组预测背景下的标记数)成正比。如果为每个标记分配相同权重,这一点尤其成立(Morota et al. 2013)。

简单来说,核技巧使得可以从输入数据空间变换到更高维的特征空间,在特征空间中可以用常规线性模型分析变换后的数据,从而问题变得可处理。然而,结果高度依赖于所考虑的变换。如果核函数不适合该问题,或者核参数设置不当,拟合模型的质量可能很差。因此,在选择核函数和核参数时必须特别注意,以获得良好结果。

核技巧允许在更高维空间中进行高效搜索,而相关估计问题通常被表述为凸优化问题,可以用许多成熟算法和软件包求解。核方法可应用于所有输入可以用点积表述的数据分析算法。如果原始空间中的数据不能令人满意地用常规统计机器学习技术分析,那么用核方法将其扩展到非线性模型的策略基于一个看似悖论的想法:通过非线性函数将数据变换到一个维数高于数据所在空间的空间,并对变换后的数据应用任何统计机器学习算法。

因此,一般而言,算法的核化包括对其重新表述,使得数据中模式或线性规律性的确定可以仅从空间中所有对象对的标量积信息中完成。核函数的特征性质是所有有限核矩阵都是半正定的。

=== 8.2.4　常用核函数

下面列出最流行的核方法。

=== 线性核

该核定义为 $K(bold(x)_i, bold(x)_j) = bold(x)_i^T bold(x)_j$。例如,

#eqn(none)[$ K (bold(x) \, bold(z)) = (x_1 \, x_2) vec(z_1,  z_2) = x_1 z_1 + x_2 z_2 = phi (bold(x))^("T") phi (bold(z)) . $]

下面给出计算该核的 R 函数,它既可用于单属性值向量,也可用于整个数据集:

```
 K.linear=function(x1, x2=x1) {as.matrix(x1)%*%t(as.matrix(x2)) }
```

接下来我们模拟一个矩阵数据集:

```
 set.seed(3)
 X=matrix(round(rnorm(16,2,0.2),2),ncol=8)
 X
```

其输出为:

```
 > set.seed(3)
 > X=matrix(round(rnorm(16,2,0.2),2),ncol=8)
 > X
 [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
 [1,] 1.81 2.05 2.04 2.02 1.76 1.85 1.86 2.03
 [2,] 1.94 1.77 2.01 2.22 2.25 1.77 2.05 1.94
```

对于个体对之间的单个特征,该函数用法为

```
 > K.linear(X[1,1:4],X[2,1:4])
 [,1] [,2] [,3] [,4]
 [1,] 3.5114 3.2037 3.6381 4.0182
 [2,] 3.9770 3.6285 4.1205 4.5510
 [3,] 3.9576 3.6108 4.1004 4.5288
 [4,] 3.9188 3.5754 4.0602 4.4844
```

而对于完整特征集,可按如下方式使用:

```
  > K.linear(X)
  [,1] [,2]
  [1,] 29.8212 30.7104
  [2,] 30.7104 32.0265
```

该核无法以任何方式克服线性分类和线性回归模型的线性限制,因为它保持原始表示不变。需要指出的是,线性核(如线性回归、线性支持向量机和线性支持向量回归算法)是更复杂核算法的特例。

=== 多项式核

如上所述,该核定义为 $K(bold(x)_i, bold(x)_j) = (gamma bold(x)_i^T bold(x)_j + a)^d$,其中 $a$ 是实标量,$d$ 是正整数,且 $gamma > 0$、$a >= 0$、$d > 0$ 是参数。这个核族可以很容易地通过调节 $d$ 参数控制增强表示的规模和柔性程度。正的 $a$ 可以调节所得多项式表示中高阶项和低阶项的相对影响。例如,当 $gamma = 1$、$a = 0$、$d = 2$ 时,我们有

#eqn(none)[$ K (bold(x) \, bold(z)) = ((x_1 \, x_2) vec(z_1,  z_2))^2 = (x_1 z_1 + x_2 z_2)^2 = $]

#eqn(none)[$ x_1^2 z_1^2 + 2 x_1 z_1 x_2 z_2 + x_2^2 z_2^2 = [x_1^2 \, sqrt(2) x_1 x_2 \, x_2^2] mat(delim: "[", z_1^2;  sqrt(2) z_1 z_2;  z_2^2) = phi (bold(x))^("T") phi (bold(z)) . $]

然而,当 $gamma = 1$、$a = 1$、$d = 2$ 时,我们有

#eqn(none)[$ K (bold(x) \, bold(z)) = ((x_1 \, x_2) vec(z_1,  z_2) + 1)^2 = (x_1 z_1 + x_2 z_2 + 1)^2 = $]

#eqn(none)[$ 1 + 2 x_1 z_1 + 2 x_2 z_2 + x_1^2 z_1^2 + x_2^2 z_2^2 + 2 x_1 z_1 x_2 z_2 = [1, sqrt(2) x_1, sqrt(2) x_2, x_1^2, sqrt(2) x_1 x_2, x_2^2] mat(delim: "[", 1; sqrt(2) z_1; sqrt(2) z_2; z_1^2; sqrt(2) z_1 z_2; z_2^2) = phi (bold(x))^("T") phi (bold(z)) . $]

这表明增大 $a$ 会增加低阶项的系数。多项式核的特征空间维数等于 $mat(delim: "(", p + d, d)$。例如,对于维数 $p = 10$ 的输入向量和 $d = 3$ 次多项式,该多项式核的维数为 $mat(delim: "(", 10 + 3, 3) = 286$;而当 $p = 1000$、$d = 3$ 时,该多项式核的维数为 $mat(delim: "(", 1000 + 3, 3) = 167 668 501$。尽管多项式核族便于控制和易于理解,但可能不足以充分表示更复杂的关系。

下面给出计算该核的 R 代码:

```
 K.polynomial=function(x1, x2=x1, gamma=1, b=0, d=3){
 (gamma*(as.matrix(x1)%*%t(x2))+b)^d}
```

现在该函数可以像下面这样使用:

```
 > K.polynomial(X[1,1:4],X[2,1:4])
  [,1] [,2] [,3] [,4]
 [1,] 43.29532 32.88180 48.15306 64.87758
 [2,] 62.90234 47.77288 69.95999 94.25850
 [3,] 61.98630 47.07716 68.94117 92.88582
 [4,] 60.18099 45.70607 66.93331 90.18058
```

但对于完整特征集,可按如下方式使用:

```
 > K.polynomial(X)
  [,1] [,2]
 [1,] 26520.11 28963.86
 [2,] 28963.86 32849.48
```

=== Sigmoid 核

该核定义为 $K(bold(x)_i, bold(x)_j) = tan h(gamma bold(x)_i^T bold(x)_j + b)$,其中 $tan h$ 是双曲正切,$tan h(z) = sin h(z) \/ cos h(z) = frac(exp(z) - exp(-z), exp(z) + exp(-z))$。该函数广泛用作人工神经网络和深度学习模型的激活函数,因此在核方法中也变得流行。若与适当调整的参数一起使用,它可以表示复杂的非线性关系。在某些参数设置下,它实际上与下面描述的径向核相似(Lin and Lin 2003)。然而,对于某些参数,sigmoid 函数可能不是正定的,因此可能不代表有效核(Lin and Lin 2003)。

下面给出计算该核的 R 代码:

```
 K.sigmoid=function(x1,x2=x1, gamma=0.1, b=0)
 { tanh(gamma*(as.matrix(x1)%*%t(x2))+b) }
```

该函数用法为

```
 > K.sigmoid(X[1,1:4],X[2,1:4])
  [,1]  [,2]  [,3] [,4]
 [1,] 0.3373862 0.3098414 0.3485656 0.3815051
 [2,] 0.3779793 0.3477219 0.3902119 0.4260822
 [3,] 0.3763152 0.3461650 0.3885066 0.4242635
 [4,] 0.3729798 0.3430454 0.3850881 0.4206158
```

对于完整特征集,其用法为

```
 > K.sigmoid(X)
  [,1] [,2]
 [1,] 0.9948752 0.9957083
 [2,] 0.9957083 0.9966999
```

=== 高斯核

该核也称为径向基函数核,它依赖于原始属性值向量之间的欧氏距离(即其差的欧氏范数),而不是它们的点积,$K(bold(x)_i, bold(x)_j) = exp(- gamma ||bold(x)_i - bold(x)_j||^2) = exp(- gamma [bold(x)_i^T bold(x)_i - 2 bold(x)_i^T bold(x)_j + bold(x)_j^T bold(x)_j])$,其中 $gamma$ 是正实标量。已知对应于高斯核的特征向量 $phi$ 实际上是无限维的(Lin and Lin 2003)。因此,如果没有核技巧,解无法显式计算。这种类型的核往往特别流行,但对 $gamma$ 参数的选择敏感,并且可能容易过拟合。

下面给出计算该核的 R 代码:

```
 l2norm=function(x){sqrt(sum(x^2))}
 K.radial=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
 Vectorize(function(i, j) l2norm(x1[i,]-x2[,j]) ^2)))}
```

该函数用法为

```
 > K.radial(X[1,1:4],X[2,1:4])
  [,1]  [,2] [,3] [,4]
 [1,] 0.9832420 0.9984013 0.9607894 0.8452693
 [2,] 0.9879729 0.9245945 0.9984013 0.9715136
 [3,] 0.9900498 0.9296938 0.9991004 0.9681193
 [4,] 0.9936204 0.9394131 0.9999000 0.9607894
```

而对于完整特征集,可按如下方式使用:

```
 > K.radial(X)
  [,1] [,2]
 [1,] 1.0000000 0.6525288
 [2,] 0.6525288 1.0000000
```

参数 $gamma$ 以类似于多项式核中 $d$ 的方式控制高斯核的柔性。大的 $gamma$ 值对应于大的 $d$ 值,因为例如它们允许分类器拟合任何标签,从而有过度拟合的风险。在这种情况下,核矩阵变得接近单位矩阵。另一方面,小的 $gamma$ 值逐渐将核降为常数函数,使得无法学习任何非平凡分类器。对于每个 $gamma$ 值,特征空间都是无限维的,但对于大值,权重在高阶特征上衰减得非常快。换句话说,虽然核矩阵的秩是满的,但在所有实际用途中,点位于特征空间的低维子空间中。

=== 指数核

该核定义为 $K(bold(x)_i, bold(x)_j) = exp(- gamma ||bold(x)_i - bold(x)_j||)$,它与高斯核函数非常相似。

下面给出 R 代码:

```
K.exponential=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j]))))}
```

对于个体对之间的单个特征,它可如下使用:

```
 > K.exponential(X[1,1:4],X[2,1:4])
  [,1] [,2] [,3] [,4]
 [1,] 0.8780954 0.9607894 0.8187308 0.6636503
 [2,] 0.8958341 0.7557837 0.9607894 0.8436648
 [3,] 0.9048374 0.7633795 0.9704455 0.8352702
 [4,] 0.9231163 0.7788008 0.9900498 0.8187308
```

而对于完整特征集,它可如下使用:

```
 > K.exponential(X)
  [,1] [,2]
 [1,] 1.0000000 0.5202864
 [2,] 0.5202864 1.0000000
```

=== 反余弦核(AK)

对于 AK,一个重要组成部分是由输入 $bold(x)_i, bold(x)_j$ 计算的两个向量之间的夹角

#eqn(none)[$ thin theta_(i \, j) = cos^(- 1) (frac(bold(x)_i^("T") bold(x)_j, lr(bar.v.double bold(x)_i bar.v.double) lr(bar.v.double bold(x)_j bar.v.double))) \, $]

其中 $||bold(x)_i||$ 是观测 $i$ 的范数。以下核是半正定的,并与具有单个隐藏层和斜坡激活函数的 ANN 相关(Cho and Saul 2009)。

#eqn("8.4")[$ "A" "K"^1 (bold(x)_i \, bold(x)_j) = 1 / pi lr(bar.v.double bold(x)_i bar.v.double) lr(bar.v.double bold(x)_j bar.v.double) med J med (theta_(i \, j)) \, $]

其中 $pi$ 是圆周率常数,$J(theta_(i j)) = [sin(theta_(i j)) + (pi - theta_(i j)) cos(theta_(i j))]$。式(8.4)给出一个对称半正定矩阵 $(bold(A) bold(K)^1)$,它保持元素的范数,使得 $bold(A) bold(K)(bold(x)_i, bold(x)_i) = ||bold(x)_i||^2$ 且 $bold(A) bold(K)(bold(x)_i, - bold(x)_i) = 0$,并对非线性关系建模。

注意,AK 矩阵的对角线不是齐次的,表示遗传值 $bold(u)$ 的异质方差;这与高斯核矩阵不同,后者的对角线表示齐次方差。当建模个体之间的相互关系时,这一性质可能是 AK 的理论优势。

为了模拟具有多于一个隐藏层 $(l)$ 的 ANN 的性能,Cho 和 Saul(2009)提出了一种递归关系,将内积重复 $l$ 次:

#eqn("8.5")[$ "AK"^((l + 1)) (bold(x)_i \, bold(x)_j) = 1 / pi ["AK"^(\( l \)) (bold(x)_i \, bold(x)_i) "AK"^(\( l \)) (bold(x)_j \, bold(x)_j)]^(1 / 2) med J (theta_(i \, j)^(\( l \))) \, $]

其中 $theta_(i j)^((l)) = cos^(- 1) {"AK"^((l))(bold(x)_i, bold(x)_j) ["AK"^((l))(bold(x)_i, bold(x)_i) "AK"^((l))(bold(x)_j, bold(x)_j)]^(- 1 / 2)}$。

因此,在第 $l + 1$ 层(水平)计算 $"AK"^(l + 1)$ 是由前一层 $"AK"^l$ 完成的。不需要计算带宽(控制输出方差和偏差的平滑参数,例如高斯核中的 $gamma$ 参数),唯一需要的计算工作是计算隐藏层数。Cuevas 等(2019)描述了一种最大边缘似然方法,用于为 AK 核选择隐藏层数 $(l)$。需要指出的是,该核方法就像深度神经网络,因为它允许使用多于一个隐藏层。

下面给出具有一个隐藏层的 AK 核的 R 代码:

```
K.AK1_Final<-function(x1,x2){
 n1<-nrow(x1)
 n2<-nrow(x2)
 x1tx2<-x1%*%t(x2)
 norm1<-sqrt(apply(x1,1,function(x) crossprod(x)))
 norm2<-sqrt(apply(x2,1,function(x) crossprod(x)))
 costheta = diag(1/norm1)%*%x1tx2%*%diag(1/norm2)
 costheta[which(abs(costheta)>1,arr.ind = TRUE)] = 1
 theta<-acos(costheta)
 normx1x2<-norm1%*%t(norm2)
 J = (sin(theta)+(pi-theta)*cos(theta))
 AK1 = 1/pi*normx1x2*J
 AK1<-AK1/median(AK1)
 colnames(AK1)<-rownames(x2)
 rownames(AK1)<-rownames(x1)
 return(AK1)
}
```

对于完整特征集,可如下使用:

```
 > K.AK1_Final(x1=X,x2=X)
  [,1] [,2]
 [1,] 0.9709 1.000000
 [2,] 1.0000 1.042699
```

由于 `K.AK1_Final()` 核函数只对一个隐藏层有用,因此代码的下一部分将其扩展到多于一个隐藏层。

```
####Kernel Arc-Cosine with deep=4#####
diagAK_f<-function(dAK1)
{
 AKAK = dAK1^2
 costheta = dAK1*AKAK^(-1/2)
 costheta[which(costheta>1,arr.ind = TRUE)] = 1
 theta = acos(costheta)
 AKl = (1/pi)*(AKAK^(1/2))*(sin(theta)+(pi-theta)*cos(theta))
 AKl
 AKl<-AKl/median(AKl)
}
AK_L_Final<-function(AK1,dAK1,nl){
 n1<-nrow(AK1)
 n2<-ncol(AK1)
 AKl1 = AK1
 for ( l in 1:nl){
 AKAK<-tcrossprod(dAK1,diag(AKl1))
 costheta<-AKl1*(AKAK^(-1/2))
 costheta[which(costheta>1,arr.ind = TRUE)] = 1
 theta <-acos(costheta)
 AKl<-(1/pi)*(AKAK^(1/2))*(sin(theta)+(pi-theta)*cos(theta))
 dAKl = diagAK_f(dAK1)
 AKl1 = AKl
 dAK1 = dAKl
 }
 AKl<-AKl/median(AKl)
 rownames(AKl)<-rownames(AK1)
 colnames(AKl)<-colnames(AK1)
 return(AKl)
}
```

下面说明如何将该核函数用于具有四个隐藏层的 AK 核:

```
 > AK1=K.AK1_Final(x1=X,x2=X)
 > AK_L_Final(AK1= AK1,dAK1=diag(AK1),nl=4)
 [,1] [,2]
 [1,] 0.9649746 1.000000
 [2,] 1.0000000 1.036335
```

=== 混合核

当两个或多个核组合在一起时,我们称之为混合核,因为通过组合更简单核的简单运算(乘法、加法等)可以创建复杂核。混合核的一个例子可以通过将多项式核与高斯核相乘得到。该核定义为 $(bold(x)_i^T bold(x)_j + a)^d exp(- gamma ||bold(x)_i - bold(x)_j||)$。然而,其他类型的核也可以以相同方式或其他基本运算组合,例如下面解释的核平均。

=== 核平均

平均是创建混合核的另一种方式,因为核方法并不排除同时使用多个核(de los Campos et al. 2010)。为了说明这些核的构造,假设我们有三个彼此不同的核 $bold(K)_1$、$bold(K)_2$ 和 $bold(K)_3$。在这种方法中,三个核被"平均"以形成新核 $bold(K) = bold(K)_1 sigma_(K_1)^2 \/ sigma_K^2 + bold(K)_2 sigma_(K_2)^2 \/ sigma_K^2 + bold(K)_3 sigma_(K_3)^2 \/ sigma_K^2$,其中 $sigma_(K_1)^2$、$sigma_(K_2)^2$、$sigma_(K_3)^2$ 是分别附加到核 $bold(K)_1$、$bold(K)_2$ 和 $bold(K)_3$ 的方差分量,$sigma_K^2$ 是三个方差之和。三个方差分量的比率相当于各核的相对贡献。例如,所用核可以是三个具有不同带宽参数值的高斯核,如 Tusell 等(2013)所采用,或者联合拟合若干参数核,例如加性(G)、显性(D)以及加性×显性(G\#D)核,如 Morota 等(2014)那样。虽然核的选择有很多种可能,但核函数可以通过最大似然并借助 Matérn 协方差函数族来估计(例如 Ober et al. 2011),或者通过多核学习同时拟合若干候选核。

混合核说明了如何以多种不同方式由简单核创建更复杂核的一般原则。甚至只要在核求值中付出少量额外运算的代价,就可以构造对应于无限维特征空间的核,例如最常足够好的高斯核(Ober et al. 2011)。还有许多其他核,然而上面提到的核是最流行的。例如,Morota 等(2013)评估了用于动物和植物数据的离散输入扩散核,并将其与高斯核比较。预测能力的差异很小,这很幸运,因为计算扩散核很耗时。

带宽参数可以基于以下方法选择:(1)交叉验证程序;(2)限制最大似然(Endelman 2011);(3)经验贝叶斯方法,例如 Pérez-Elizalde 等(2015)提出的方法。带宽参数的最优值预计会随许多因素而变化,例如:(a)距离函数;(b)标记数、等位基因频率和标记编码,所有标记都会影响观测距离的分布;(c)性状的遗传结构,该因素影响遗传值的期望先验相关(de los Campos et al. 2010)。

如上所述,核方法只需要核函数 $K(bold(x)_i, bold(x)_j)$ 的信息(假设它已定义)。因此,可以处理非向量模式 $bold(x)$,例如序列、树和图。也就是说,核函数不局限于向量输入:核可以为字符串、图、文本文档、集合和图节点等多样对象与结构设计。需要指出的是,核技巧可应用于无监督方法,如聚类分析,以及降维方法,如主成分分析、独立成分分析等。

=== 8.2.5　构建核机器的两阶段独立过程

本节旨在强调核机器的构建过程由两个一般独立步骤组成。第一步仅使用自变量(输入)的信息计算 Gram 矩阵(核矩阵 $bold(K)$)。这意味着在此过程中,用户需要定义所使用的核函数类型,以捕获输入数据中假设的非线性模式。然后在第二步,核准备好后,我们选择将用于训练模型的统计机器学习算法,使用因变量、第一步构建的核以及其他可用协变量。这两个用于构建预测核方法的独立步骤意味着我们可以使用常规线性统计机器学习算法来适配特定类型的核函数。选择核时唯一重要的考虑是它应适合手头的数据。但是,一旦构建了核,你可以用许多其他统计机器学习方法评估该核的性能。这说明了使用核方法训练预测机器的两个独立步骤,其中任何统计机器学习方法都可以与任何核函数结合。需要指出的是,由于许多机器学习方法只能处理线性模式,使用核技巧可以构建线性算法的非线性版本,而无需修改原始机器学习算法。以下各节说明核技巧在一些标准统计机器学习模型中如何工作。

== 8.3　高斯响应变量的核方法

当响应变量为高斯时,用于最小化表达式(8.3)的负对数似然属于正态分布,表达式(8.3)简化为

#eqn(none)[$ underbrace(min, eta_0 \, bold(beta) med) {1 / n sum_(i = 1)^n (y_i - eta_0 - bold(k)_i^("T") bold(beta))^2 + lambda / 2 bold(beta)^("T") bold(K) bold(beta)} . $]

用矩阵记号,后一表达式可以表达为

#eqn(none)[$ underbrace(min, eta_0 \, bold(beta)) {1 / 2 (bold(y)^(*) - bold(K) bold(beta))^("T") (bold(y)^(*) - bold(K) bold(beta)) + lambda / 2 bold(beta)^("T") bold(K) bold(beta)} \, $]

其中 $bold(y)^(*) = bold(y) - upright(1) overline(y)$,使用 $overline(y)$ 作为截距 $(eta_0)$ 的估计量。该问题的一阶条件对我们来说很熟悉(见第 3 章),为

#eqn(none)[$ [bold(K)^("T") bold(K) + lambda bold(K)] bold(beta) = bold(K)^("T") bold(y)^(*) $]

进一步,由于 $bold(K) = bold(K)^T$ 且 $bold(K)^(-1)$ 存在,左乘 $bold(K)^(-1)$ 得到

#eqn(none)[$ bold(beta) = [bold(K) + lambda bold(I)]^(- upright(bold(1))) bold(y)^(*) \, $]

其中 $bold(I)$ 是 $n times n$ 维单位矩阵;要估计 $bold(beta)$,$lambda$ 必须已知。需要指出的是,即使在大 $p$ 小 $n$ 的情况下,需要估计的 beta 系数 $(bold(beta))$ 的数量也等于 $n$,这大大减少了估计过程中的计算资源。高斯响应变量下得到的这一 beta 系数解在统计机器学习中称为核岭回归,首次由 Gianola 等(2006)和 Gianola 与 van Kaam(2008)在贝叶斯处理下的混合效应模型背景下获得。原始响应变量尺度上的预测值可以按如下方式获得:

#eqn(none)[$ hat(bold(y)) = upright(bold(1)) overline(y) + bold(K) hat(bold(beta)) . $]

对于具有输入向量 $(bold(x)_("new"))$ 的新观测,预测使用以下表达式进行:

#eqn(none)[$ hat(bold(y))_("new") = overline(y) + sum_(i = 1)^n hat(beta_i) K (bold(x)_i \, bold(x)_("new")) $]

下面我们给出使用不同核方法的高斯响应变量的一些例子。

=== 示例 1

对于连续响应变量。数据包括 599 个品系的系谱、标记和表型信息,这些品系在四个环境中评估了籽粒产量(GY)。标记信息由 1447 个 Diversity Array Technology(DArT)标记组成,由 Triticarte Pty. Ltd.(澳大利亚堪培拉)生成。此外,该数据集包含系谱关系矩阵,并已以名称 `wheat` 预加载在 BGLR 包中。我们将此数据集称为 wheat599 数据集。四个环境中测量的 GY 用于使用各种核方法进行单环境分析。

下面给出四个环境(标记为 1、2、4 和 5)中性状 GY 的前六个观测。

```
> head(y)
  1 2  4 5
775 1.6716295 -1.72746986 -1.89028479 0.0509159
2166 -0.2527028 0.40952243 0.30938553 -1.7387588
2167 0.3418151 -0.64862633 -0.79955921 -1.0535691
2465 0.7854395 0.09394919 0.57046773 0.5517574
3881 0.9983176 -0.28248062 1.61868192 -0.1142848
3889 2.3360969 0.62647587 0.07353311 0.7195856
```

另外,下面给出五个标准化标记的前六个观测。

```
> head(XF[,1:5])
 wPt.0538 wPt.8463 wPt.6348 wPt.9992 wPt.2838
[1,] -1.3598855 0.2672768 0.772228 0.4419075 0.439209
[2,] 0.7341284 0.2672768 0.772228 0.4419075 0.439209
[3,] 0.7341284 0.2672768 0.772228 0.4419075 0.439209
[4,] -1.3598855 0.2672768 0.772228 0.4419075 0.439209
[5,] -1.3598855 0.2672768 0.772228 0.4419075 0.439209
[6,] 0.7341284 0.2672768 0.772228 0.4419075 0.439209
```

然后,使用附录 1 中给出的使用 wheat599 数据集的代码,说明了上述九种核。我们使用 glmnet 库实现了核岭回归方法。下面给出九种核在四个环境中每个环境的 GY 上的结果。

表 8.1 表明,四个环境中的最佳预测都在 Sigmoid 核下观察到,最差在多项式核下。

#tabx("8.1", [九种核方法下四个环境中 GY 的均方误差(Env)预测性能], {
table(columns: (0.55fr, 0.84fr, 1.26fr, 0.95fr, 1.05fr, 1.37fr, 0.74fr, 0.74fr, 0.74fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[线性]],
    table.cell(align: center + horizon)[#text(weight: "bold")[多项式]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Sigmoid]],
    table.cell(align: center + horizon)[#text(weight: "bold")[高斯]],
    table.cell(align: center + horizon)[#text(weight: "bold")[指数]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK3]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK4]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[1.009],
  table.cell(align: center + horizon)[1.001],
  table.cell(align: center + horizon)[0.762],
  table.cell(align: center + horizon)[0.893],
  table.cell(align: center + horizon)[0.892],
  table.cell(align: center + horizon)[0.882],
  table.cell(align: center + horizon)[0.881],
  table.cell(align: center + horizon)[0.886],
  table.cell(align: center + horizon)[0.891],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[0.916],
  table.cell(align: center + horizon)[1.069],
  table.cell(align: center + horizon)[0.772],
  table.cell(align: center + horizon)[0.922],
  table.cell(align: center + horizon)[0.905],
  table.cell(align: center + horizon)[0.841],
  table.cell(align: center + horizon)[0.899],
  table.cell(align: center + horizon)[0.901],
  table.cell(align: center + horizon)[0.909],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[0.984],
  table.cell(align: center + horizon)[1.004],
  table.cell(align: center + horizon)[0.859],
  table.cell(align: center + horizon)[0.940],
  table.cell(align: center + horizon)[0.950],
  table.cell(align: center + horizon)[0.941],
  table.cell(align: center + horizon)[0.936],
  table.cell(align: center + horizon)[0.943],
  table.cell(align: center + horizon)[0.945],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[1.019],
  table.cell(align: center + horizon)[1.002],
  table.cell(align: center + horizon)[0.814],
  table.cell(align: center + horizon)[0.901],
  table.cell(align: center + horizon)[0.949],
  table.cell(align: center + horizon)[0.868],
  table.cell(align: center + horizon)[0.876],
  table.cell(align: center + horizon)[0.885],
  table.cell(align: center + horizon)[0.894],
)
}, size: 7.1pt, long: false)

== 8.4　二元响应变量的核方法

当响应变量为二元时,不再使用前面用于连续响应变量的平方和损失函数,而是使用 Bernoulli 分布乘积的负对数似然,需要最小化的表达式如下:

#eqn(none)[$ underbrace(min, eta_0 \, bold(beta) med) {1 / n sum_(i = 1)^n (y_i (eta_0 + bold(k)_i^("T") bold(beta)) + log [1 + exp (eta_0 + bold(k)_i^("T") bold(beta))])^2 + lambda / 2 bold(beta)^("T") bold(K) bold(beta)} $]

参数 $eta_0$ 和 $bold(beta)$ 的估计需要迭代过程,使用梯度下降方法进行估计,如第 3 章和第 7 章对 logistic 回归所解释的那样。这里,在示例中我们使用 glmnet 包。

在表 8.2 中,我们可以观察使用九种核(线性、多项式、sigmoid、高斯、指数、AK1、AK2、AK3 和 AK4)对 #raw("Data_Toy_EYT.R") 的二元性状 Height 的预测性能。#raw("Data_Toy_EYT") 数据集包含 160 个观测,四个环境中各有 40 个。表型信息包括一列品系、一列环境和四列对应性状,其中两个在分类尺度上测量,一个连续,最后一个二元。该数据集还包含在四个环境中评估的 40 个品系的基因组关系矩阵。实施十折交叉验证,就正确分类病例比例(PCCC)而言,最差性能在 sigmoid 核下获得,最佳在多项式和 AK4 核下获得。重现表 8.2 结果的 R 代码见附录 2。

#tabx("8.2", [使用九种核对 #raw("Data_Toy_EYT.R") 数据集二元性状 Height 进行十折交叉验证,以正确分类病例比例(PCCC)衡量的预测性能], {
table(columns: (0.95fr, 0.84fr, 1.26fr, 0.95fr, 1.05fr, 1.37fr, 0.74fr, 0.74fr, 0.74fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[折]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Linear]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Polynomial]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Sigmoid]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Gaussian]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Exponential]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK3]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK4]]
  ),
  table.cell(align: left + horizon)[折],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.375],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: left + horizon)[6],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: left + horizon)[7],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.500],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: left + horizon)[8],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: left + horizon)[9],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: left + horizon)[10],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[0.725],
  table.cell(align: center + horizon)[0.756],
  table.cell(align: center + horizon)[0.581],
  table.cell(align: center + horizon)[0.731],
  table.cell(align: center + horizon)[0.731],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.725],
  table.cell(align: center + horizon)[0.713],
  table.cell(align: center + horizon)[0.744],
)
}, size: 7.1pt, long: false)

== 8.5　分类响应变量的核方法

对于分类响应变量,损失函数是多项分布乘积的负对数似然,需要最小化的表达式如下:

#eqn(none)[$ underbrace(min, eta_0 \, bold(beta)) {- 1 / n (sum_(i = 1)^n sum_(c = 1)^C I_({y_i = c}) (eta_(0 c) + bold(k)_i^("T") bold(beta)_c) - sum_(i = 1)^n log [sum_(l = 1)^C exp (eta_(0 l) + bold(k)_i^("T") bold(beta)_l)]) + lambda / 2 sum_(l = 1)^C bold(beta)_l^("T") bold(K) bold(beta)_l} $]

估计过程没有解析解,使用梯度下降方法估计所需参数。优化过程使用第 3 章和第 7 章对分类响应变量描述的相同方法完成。以下说明性示例使用 glmnet 库实现。

现在使用 #raw("Data_Toy_EYT.R") 数据集,该数据集也用于说明二元响应变量的核。实现了九种核,但响应变量为分类变量抽穗期(DTHD)。同样,最差预测出现在 sigmoid 核下,但现在最佳预测由 AK2 核取得(表 8.3)。附录 2 中给出的代码可以通过两个小修改重现这些结果:(a) 将响应变量 `y2=Pheno$Height` 替换为 `y2=Pheno$DTHD`;(b) 在 glmnet 的模型设定中,将 `family='binomial'` 替换为 `family='multinomial'`。

#tabx("8.3", [使用九种核对 #raw("Data_Toy_EYT.R") 数据集分类性状抽穗期(DTHD)进行十折交叉验证,以正确分类病例比例(PCCC)衡量的预测性能], {
table(columns: (0.95fr, 0.84fr, 1.26fr, 0.95fr, 1.05fr, 1.37fr, 0.74fr, 0.74fr, 0.74fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[折]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Linear]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Polynomial]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Sigmoid]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Gaussian]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Exponential]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK3]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK4]]
  ),
  table.cell(align: left + horizon)[折],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: left + horizon)[6],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: left + horizon)[7],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: left + horizon)[8],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: left + horizon)[9],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: left + horizon)[10],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.500],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[0.763],
  table.cell(align: center + horizon)[0.763],
  table.cell(align: center + horizon)[0.663],
  table.cell(align: center + horizon)[0.763],
  table.cell(align: center + horizon)[0.763],
  table.cell(align: center + horizon)[0.756],
  table.cell(align: center + horizon)[0.769],
  table.cell(align: center + horizon)[0.763],
  table.cell(align: center + horizon)[0.756],
)
}, size: 7.1pt, long: false)

== 8.6　带核的线性混合模型

在线性混合模型(LMM) $(bold(y) = bold(C) bold(theta) + bold(K) bold(beta) + bold(e))$ 下,每个个体 $i$ 关联一个基因型向量 $bold(x)_i^T$ 和一个协变量向量 $bold(c)_i^T$(例如性别、年龄、畜群、种族、环境等)。给定具有基因型变异矩阵 $bold(X) = [bold(x)_1^T, bold(x)_2^T, dots, bold(x)_n^T]^T$ 和关联干扰变量矩阵 $bold(C) = [bold(c)_1^T, bold(c)_2^T, dots, bold(c)_n^T]^T$(将某个效应 $bold(theta)$ 与表型向量 $bold(y) = [y_1, y_2, dots, y_n]^T$ 联系起来)的个体样本,表型向量服从多元正态分布。

#eqn(none)[$ bold(y)\| bold(X) \, bold(C) tilde.op bold(N) (bold(C) bold(theta) \, bold(K) + bold(I) sigma_e^2) $]

这里,$bold(K)$ 是编码基因型协方差的有效核,只要它是半正定的,并且同样表示基因型个体之间的相似性。现在非参数函数为 $f(bold(X)) = bold(K) bold(beta)$,非参数系数 $bold(beta)$ 和残差可以假定为独立分布:$bold(beta) tilde.op bold(N)(bold(0), bold(K)^(-1) sigma_beta^2)$ 和 $bold(e) tilde.op bold(N)(bold(0), bold(I) sigma_e^2)$。$bold(theta)$ 是协变量系数向量(称为固定效应),$bold(I)$ 是 $n times n$ 单位矩阵,$sigma_e^2$ 是微环境效应的方差。在这种 LMM 方法下,需要最小化的函数变为

#eqn(none)[$ underbrace(min, bold(theta) \, bold(beta)) J [bold(theta) \, bold(beta)\| lambda] = underbrace(min)_(#h(2em) bold(theta) \, bold(beta) med) {frac(1, 2 sigma_e^2) [bold(y) - bold(C) bold(theta) - bold(K) bold(beta)]^("T") [bold(y) - bold(C) bold(theta) - bold(K) bold(beta)] + lambda / 2 bold(beta)^("T") bold(K) bold(beta)} . $]

在令 $J(dot)$ 关于 $bold(theta)$ 和 $bold(beta)$ 的梯度同时为零之后(Mallick et al. 2005; Gianola et al. 2006; Gianola and van Kaam 2008),在给定 $sigma_e^2$ 和 $lambda$ 时,RKHS 回归估计方程可以用矩阵形式表述为

#eqn("8.6")[$ mat(delim: "[", bold(C)^("T") bold(C) #h(2em) bold(C)^("T") bold(K);  bold(K)^("T") bold(C) & bold(K)^("T") bold(K) + lambda bold(K) sigma_e^2) mat(delim: "[", hat(bold(theta));  hat(bold(beta)) med) = mat(delim: "[", bold(C)^("T") bold(y);  bold(K)^("T") bold(y)) $]

回忆 $bold(K)$ 是对称的,所以 $bold(K)^T bold(K) = bold(K)^2$,将(8.6)的第二个方程组乘以 $bold(K)^(-1)$(假设逆存在),我们得到

#eqn("8.7")[$ mat(delim: "[", bold(C)^("T") bold(C) #h(2em) bold(C)^("T") bold(K);  bold(I)^("T") bold(C) #h(2em) & bold(K) + lambda bold(I) sigma_e^2) mat(delim: "[", hat(bold(theta));  hat(bold(beta)) med) = mat(delim: "[", bold(C)^("T") bold(y);  bold(y)) $]

这避免了求 $bold(K)$ 的逆和形成 $bold(K)^T bold(K)$。注意非参数系数的方差 $sigma_bold(beta)^2 = lambda^(-1)$ 可以解释为由标记加性基因组变异引起的变异。

混合模型 $bold(y) = bold(C) bold(theta) + bold(K) bold(beta) + bold(e)$(重参数化 I)可以重参数化为 $bold(y) = bold(C) bold(theta) + bold(u) + bold(e)$(重参数化 II),其中 $bold(u) = bold(K) bold(beta)$,但 $bold(u)$ 的分布为 $bold(u) tilde.op bold(N)(bold(0), bold(K) sigma_u^2)$,$sigma_u^2$ 是由于品系所致的加性方差。两种参数化产生相同的解,因为它们是等价的,具有以下特点。参数化 I 有两个主要优点:(1) 核矩阵 $bold(K)$ 不需要求逆。如果基因型个体数量很大,核矩阵 $bold(K)$ 的逆可能耗时或不可行,因为矩阵太稠密。目前需要求逆的矩阵可达 $100 000 times 100 000$。(2) 对任意 $t$ 个新的有基因型而无表型的个体,可以通过简单的矩阵—向量乘积 $hat(bold(u))_("new") = bold(K)_s hat(bold(beta))$ 进行基因组启用的育种值预测,其中 $hat(bold(beta))$ 是由训练集中的 $n$ 个个体估计的 $n$ 个非参数系数,$bold(K)_s$ 是 $t times n$ 矩阵,包含 $t$ 个待预测直接基因组值的个体与训练集中个体之间的基因组相似性值。当 $bold(K)$ 是按 VanRaden(2008)建议计算的基因组关系矩阵时,核是线性的;但当 $bold(K)$ 用高斯、指数、多项式、反余弦、sigmoid 等非线性核计算时,同一模型可以更好地捕获非线性模式。这意味着利用上面给出的混合模型方程,可以实现任何所提出的核,因为它们之间唯一的区别是对输入信息进行的变换以获得特定核。这意味着在称为基因组 BLUP(GBLUP)的方法中使用的基因组关系矩阵被更一般的核矩阵替代,该核矩阵在个体之间创建相似性,即使它们遗传上无关。然而,对于特定数据集,某些核会表现更好而另一些更差,因为核的性能依赖于数据。在我们的背景下,核是定义个体间协方差结构的任意平滑函数 $K$。此外,如上所述,我们可以使用核的加权和或乘积混合多个核来创建新核。一般而言,如本章多次提到的,有足够的经验证据表明核方法优于只能捕获线性模式的常规回归方法(Tusell et al. 2013; Long et al. 2010; Morota et al. 2013, 2014)。

(8.6)和(8.7)给出的混合模型方程的解可以使用 rrBLUP 包获得(Endelman 2011)。该包不仅限于线性核,因为通过 Ridge 回归估计标记效应以及基于加性关系矩阵计算 BLUP 也很有用。在该包中,方差分量使用 Kang 等(2008)的谱分解算法通过最大似然(ML)或限制最大似然(REML;默认)估计。R 函数返回方差分量、最大化的对数似然(LL)、$bold(theta)$ 的 ML 估计以及 $bold(u)$ 的 BLUP 解。

使用 rrBLUP 包实现核方法的基本函数如下:

```
 mixed.solve(y=y, Z=Z, K=K, X=X, method="REML"),
```

其中 `y`、`Z`、`K` 和 `X` 分别是响应变量向量、随机效应设计矩阵、核矩阵和固定效应设计矩阵。默认估计方法是 REML,但也允许 ML 方法。核矩阵在使用 `mixed.solve()` 函数之前计算。需要指出的是,`kinship.BLUP` 函数允许在混合模型方法下直接实现三种核方法\[线性核(RR)、高斯核(GAUSS)和指数核(EXP)\]。

```
 kinship.BLUP(y=y[trn], G.train=W[trn,], G.pred=W[tst,], X=X[trn,], K.method="GAUSS", mixed.method="REML"),
```

其中 `y[trn]` 包含响应变量的训练部分,`W[trn,]` 包含训练集对应的标记,`W[tst,]` 包含测试集标记数据,`X[trn,]` 包含训练集对应的固定效应,`K.method="GAUSS"` 指定将实施高斯核,最后 `mixed.method="REML"` 指定 REML 或 ML 两种估计方法之一。如上所述,该 `kinship.BLUP()` 允许实现三种核:线性、高斯和指数。使用前面示例中使用的 wheat599 数据集,采用三种默认核实施了十折交叉验证。

表 8.4 表明,在混合模型方法下使用 rrBLUP 库中可用的默认核\[线性(RR)、高斯(GAUSS)和指数(EXP)\]时,wheat599 数据集的 Env4 中使用高斯和指数核在两个指标下都观察到最佳预测。重现表 8.4 结果的 R 代码见附录 3。

#tabx("8.4", [在混合模型和三种核(线性、高斯、指数)下,wheat599(环境 4)数据集各折以均方误差(MSE)和 Pearson 相关(PC)衡量的预测性能。这些核是 rrBLUP 库中编程的默认核], {
table(columns: (0.95fr, 0.84fr, 1.05fr, 1.37fr, 0.84fr, 1.05fr, 1.37fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[线性]],
    table.cell(align: center + horizon)[#text(weight: "bold")[高斯]],
    table.cell(align: center + horizon)[#text(weight: "bold")[指数]],
    table.cell(align: center + horizon)[#text(weight: "bold")[线性]],
    table.cell(align: center + horizon)[#text(weight: "bold")[高斯]],
    table.cell(align: center + horizon)[#text(weight: "bold")[指数]],
    table.cell(align: left + horizon)[#text(weight: "bold")[折]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[0.757],
  table.cell(align: center + horizon)[0.694],
  table.cell(align: center + horizon)[0.720],
  table.cell(align: center + horizon)[0.534],
  table.cell(align: center + horizon)[0.592],
  table.cell(align: center + horizon)[0.610],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[0.667],
  table.cell(align: center + horizon)[0.626],
  table.cell(align: center + horizon)[0.630],
  table.cell(align: center + horizon)[0.536],
  table.cell(align: center + horizon)[0.583],
  table.cell(align: center + horizon)[0.590],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[0.774],
  table.cell(align: center + horizon)[0.685],
  table.cell(align: center + horizon)[0.700],
  table.cell(align: center + horizon)[0.435],
  table.cell(align: center + horizon)[0.521],
  table.cell(align: center + horizon)[0.490],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[0.736],
  table.cell(align: center + horizon)[0.609],
  table.cell(align: center + horizon)[0.649],
  table.cell(align: center + horizon)[0.398],
  table.cell(align: center + horizon)[0.535],
  table.cell(align: center + horizon)[0.509],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[0.677],
  table.cell(align: center + horizon)[0.690],
  table.cell(align: center + horizon)[0.685],
  table.cell(align: center + horizon)[0.454],
  table.cell(align: center + horizon)[0.428],
  table.cell(align: center + horizon)[0.426],
  table.cell(align: left + horizon)[6],
  table.cell(align: center + horizon)[1.139],
  table.cell(align: center + horizon)[1.036],
  table.cell(align: center + horizon)[1.025],
  table.cell(align: center + horizon)[0.309],
  table.cell(align: center + horizon)[0.395],
  table.cell(align: center + horizon)[0.405],
  table.cell(align: left + horizon)[7],
  table.cell(align: center + horizon)[1.006],
  table.cell(align: center + horizon)[0.966],
  table.cell(align: center + horizon)[1.010],
  table.cell(align: center + horizon)[0.486],
  table.cell(align: center + horizon)[0.523],
  table.cell(align: center + horizon)[0.514],
  table.cell(align: left + horizon)[8],
  table.cell(align: center + horizon)[0.874],
  table.cell(align: center + horizon)[0.758],
  table.cell(align: center + horizon)[0.752],
  table.cell(align: center + horizon)[0.486],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.616],
  table.cell(align: left + horizon)[9],
  table.cell(align: center + horizon)[0.683],
  table.cell(align: center + horizon)[0.592],
  table.cell(align: center + horizon)[0.586],
  table.cell(align: center + horizon)[0.526],
  table.cell(align: center + horizon)[0.621],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: left + horizon)[10],
  table.cell(align: center + horizon)[0.729],
  table.cell(align: center + horizon)[0.683],
  table.cell(align: center + horizon)[0.689],
  table.cell(align: center + horizon)[0.315],
  table.cell(align: center + horizon)[0.366],
  table.cell(align: center + horizon)[0.365],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[0.804],
  table.cell(align: center + horizon)[0.734],
  table.cell(align: center + horizon)[0.745],
  table.cell(align: center + horizon)[0.448],
  table.cell(align: center + horizon)[0.516],
  table.cell(align: center + horizon)[0.515],
)
}, size: 7.8pt, long: false)

表 8.5 给出了 Env4 响应变量的九种核的结果。核矩阵的构建过程是手工完成的,本例所用数据集为 wheat599 数据集。给出了九种核在每一折和跨 10 折的结果。表 8.5 显示最佳预测性能在高斯核下观察到,最差在多项式核下。重现表 8.5 结果的 R 代码见附录 4。

#tabx("8.5", [在混合模型下手工构建线性、多项式、sigmoid、高斯、指数、AK1、AK2、AK3 和 AK4 核时,wheat599(环境 4)数据集各折的均方误差(MSE)预测性能], {
table(columns: (0.95fr, 0.84fr, 1.26fr, 0.95fr, 1.05fr, 1.37fr, 0.74fr, 0.74fr, 0.74fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[折]],
    table.cell(align: center + horizon)[#text(weight: "bold")[线性]],
    table.cell(align: center + horizon)[#text(weight: "bold")[多项式]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Sigmoid]],
    table.cell(align: center + horizon)[#text(weight: "bold")[高斯]],
    table.cell(align: center + horizon)[#text(weight: "bold")[指数]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK3]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK4]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[0.763],
  table.cell(align: center + horizon)[0.848],
  table.cell(align: center + horizon)[0.772],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.691],
  table.cell(align: center + horizon)[0.714],
  table.cell(align: center + horizon)[0.694],
  table.cell(align: center + horizon)[0.693],
  table.cell(align: center + horizon)[0.693],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[0.667],
  table.cell(align: center + horizon)[0.737],
  table.cell(align: center + horizon)[0.664],
  table.cell(align: center + horizon)[0.632],
  table.cell(align: center + horizon)[0.630],
  table.cell(align: center + horizon)[0.645],
  table.cell(align: center + horizon)[0.630],
  table.cell(align: center + horizon)[0.627],
  table.cell(align: center + horizon)[0.626],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[0.780],
  table.cell(align: center + horizon)[0.817],
  table.cell(align: center + horizon)[0.799],
  table.cell(align: center + horizon)[0.701],
  table.cell(align: center + horizon)[0.725],
  table.cell(align: center + horizon)[0.728],
  table.cell(align: center + horizon)[0.713],
  table.cell(align: center + horizon)[0.714],
  table.cell(align: center + horizon)[0.716],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[0.736],
  table.cell(align: center + horizon)[0.672],
  table.cell(align: center + horizon)[0.756],
  table.cell(align: center + horizon)[0.596],
  table.cell(align: center + horizon)[0.655],
  table.cell(align: center + horizon)[0.670],
  table.cell(align: center + horizon)[0.639],
  table.cell(align: center + horizon)[0.634],
  table.cell(align: center + horizon)[0.631],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[0.682],
  table.cell(align: center + horizon)[0.727],
  table.cell(align: center + horizon)[0.703],
  table.cell(align: center + horizon)[0.722],
  table.cell(align: center + horizon)[0.695],
  table.cell(align: center + horizon)[0.681],
  table.cell(align: center + horizon)[0.701],
  table.cell(align: center + horizon)[0.707],
  table.cell(align: center + horizon)[0.710],
  table.cell(align: left + horizon)[6],
  table.cell(align: center + horizon)[1.139],
  table.cell(align: center + horizon)[1.077],
  table.cell(align: center + horizon)[1.176],
  table.cell(align: center + horizon)[1.015],
  table.cell(align: center + horizon)[1.051],
  table.cell(align: center + horizon)[1.094],
  table.cell(align: center + horizon)[1.057],
  table.cell(align: center + horizon)[1.047],
  table.cell(align: center + horizon)[1.040],
  table.cell(align: left + horizon)[7],
  table.cell(align: center + horizon)[1.012],
  table.cell(align: center + horizon)[1.078],
  table.cell(align: center + horizon)[1.023],
  table.cell(align: center + horizon)[0.987],
  table.cell(align: center + horizon)[0.986],
  table.cell(align: center + horizon)[0.977],
  table.cell(align: center + horizon)[0.969],
  table.cell(align: center + horizon)[0.971],
  table.cell(align: center + horizon)[0.975],
  table.cell(align: left + horizon)[8],
  table.cell(align: center + horizon)[0.875],
  table.cell(align: center + horizon)[0.927],
  table.cell(align: center + horizon)[0.899],
  table.cell(align: center + horizon)[0.758],
  table.cell(align: center + horizon)[0.756],
  table.cell(align: center + horizon)[0.805],
  table.cell(align: center + horizon)[0.767],
  table.cell(align: center + horizon)[0.761],
  table.cell(align: center + horizon)[0.758],
  table.cell(align: left + horizon)[9],
  table.cell(align: center + horizon)[0.684],
  table.cell(align: center + horizon)[0.742],
  table.cell(align: center + horizon)[0.708],
  table.cell(align: center + horizon)[0.590],
  table.cell(align: center + horizon)[0.602],
  table.cell(align: center + horizon)[0.630],
  table.cell(align: center + horizon)[0.608],
  table.cell(align: center + horizon)[0.606],
  table.cell(align: center + horizon)[0.606],
  table.cell(align: left + horizon)[10],
  table.cell(align: center + horizon)[0.730],
  table.cell(align: center + horizon)[0.696],
  table.cell(align: center + horizon)[0.729],
  table.cell(align: center + horizon)[0.677],
  table.cell(align: center + horizon)[0.701],
  table.cell(align: center + horizon)[0.725],
  table.cell(align: center + horizon)[0.705],
  table.cell(align: center + horizon)[0.700],
  table.cell(align: center + horizon)[0.697],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[0.807],
  table.cell(align: center + horizon)[0.832],
  table.cell(align: center + horizon)[0.823],
  table.cell(align: center + horizon)[0.736],
  table.cell(align: center + horizon)[0.749],
  table.cell(align: center + horizon)[0.767],
  table.cell(align: center + horizon)[0.748],
  table.cell(align: center + horizon)[0.746],
  table.cell(align: center + horizon)[0.745],
)
}, size: 7.1pt, long: false)

== 8.7　构建核时的超参数调优

手工调节核函数可能耗时且需要专家知识。如果标准核不足以获得良好的变换,调节后的核可以改进训练模型。本节说明如何调节核,并将标准核与手工调优的核进行比较。如第 4 章所指出的,调优的一种方法是将数据划分为训练集、调优集和测试集。训练集用于训练数据,调优集用于选择最佳超参数组合,测试集用于以最佳超参数评估预测性能。然而,当数据集较小时,在选出最佳超参数组合后,将训练集和调优集合并为一个数据集,并用该数据集以最佳超参数组合重新拟合模型,最后用测试集评估预测性能。

下面使用 wheat599 数据集说明这种传统的调优方法。为了说明如何选择超参数,我们将使用反余弦核,其中要调优的超参数是隐藏层数,为此使用了含 10 个值(1, 2, …, 9, 10)的网格。为了能够调优隐藏层数,首先用四折交叉验证将原始数据集划分为四个互斥部分。这称为外部交叉验证策略。然后其中三个部分用于训练,其余用于测试。在每一个外部训练集中执行十折交叉验证;这称为内部交叉验证。十折中的九折构成内部训练集,其余为调优集。然后对每个外部折,使用内部十折交叉验证策略在隐藏层数的 10 个值网格上评估,对 10 个调优集中的每一个,计算网格中 10 个隐藏层值各自的预测均方误差。然后对网格中的每个值计算 10 次内部交叉验证(每个外部折中)的平均均方误差;选择网格中提供最小 MSE 的隐藏层数作为最优值。然后将内部训练集和调优集(内部测试)合并,用最优隐藏层数重新拟合模型,最后在外部测试集中同样以 MSE 评估预测性能。四个外部测试集值的平均值作为最终预测性能报告。在这种策略下,每个折的最优隐藏层数是不同的。

图 8.2 显示每个折的最优隐藏层数不同。在折 1 和 3(图 8.2a、c)中,最优隐藏层数等于 3;在折 2 和 4(图 8.2b、d)中,最优隐藏层数等于 8。最后,用这些最优值,模型用内部训练 + 调优集的信息重新拟合,然后对每一折计算每个外部测试集的均方误差(MSE);MSE 分别为 0.6878(折 1)、0.6963(折 2)、0.9725(折 3)和 0.7212(折 4),跨折 MSE 等于 0.7694。重现这些结果的 R 代码见附录 5。

#figx("figures/ch08_8_Fig2.png", "8.2", [使用取值 1 到 10 的网格和内部十折交叉验证时各折的最优隐藏层数], width: 12.53cm)

== 8.8　贝叶斯核方法

对于单一环境,模型可以表达为

#eqn("8.8")[$ bold(y) = mu upright(bold(1)) + bold(u) + bold(e) \, $]

其中 $mu$ 是总体均值,$upright(bold(1))$ 是全 1 向量,$bold(y)$ 是大小为 $n$ 的观测向量。此外,$bold(u)$ 是基因组效应向量 $bold(u) tilde.op bold(N)(bold(0), sigma_u^2 bold(K))$,其中 $sigma_u^2$ 是从数据估计的基因组方差,矩阵 $bold(K)$ 是用上述任何核方法(线性、多项式、sigmoid、高斯、指数、AK1、AK2、……)构建的核。随机残差假设为独立的正态分布 $bold(e) tilde.op bold(N)(bold(0), sigma_e^2 bold(I))$,其中 $sigma_e^2$ 是误差方差。

现在核岭回归被置于贝叶斯框架下,其中 $lambda = sigma_e^2 \/ sigma_u^2$,$sigma_e^2$ 和 $sigma_u^2$ 分别是残差方差和附加到 $bold(u)$ 的方差。以均值参数 $(mu)$ 的平坦先验,$sigma_e^2 tilde.op chi_(v, S)^(-2)$,以及诱导先验 $bold(u) | sigma_u^2 tilde.op N_n (bold(0), bold(K) sigma_u^2)$ 和 $sigma_u^2 tilde.op chi_(v_u, S_u)^(-2)$,模型(8.8)中 $bold(u)$ 的完全条件后验分布由下式给出

#eqn(none)[$ f (bold(u) \| -) prop L (mu \, bold(u) \, sigma_e^2 \; bold(y)) f (bold(u) \| sigma_u^2)\
 prop 1 / (2 pi sigma_e^2)^(n / 2) exp [- frac(1, 2 sigma_e^2) bold(y) - 1_n mu - bold(u)^2] med 1 / (sigma_u^2)^(n / 2) exp ([- frac(1, 2 sigma_u^2) bold(u)^("T") bold(K)^(- 1) bold(u)])\
 prop exp {- 1 / 2 [(bold(u) - tilde(bold(u)))^("T") tilde(bold(K))^(- 1) (bold(u) - tilde(bold(u)))]} \, $]

其中 $tilde(bold(K)) = (sigma_u^(-2) bold(K)^(-1) + sigma_e^(-2) bold(I)_n)^(-1)$ 且 $tilde(bold(u)) = sigma_e^(-2) tilde(bold(K)) (bold(y) - upright(bold(1))_n mu)$,由此 $bold(u) | - tilde.op N_n (tilde(bold(u)), tilde(bold(K)))$。于是 $bold(u) | -$ 的均值/众数为 $tilde(bold(u)) = sigma_e^(-2) tilde(bold(K)) (bold(y) - upright(bold(1))_n mu)$,这也是 Henderson(1975)混合模型方程下 $bold(u)$ 的 BLUP。出于这个原因,模型(8.8)常被称为 GBLUP。然而,这里的基因组关系矩阵(GRM;或系谱矩阵 P)被任何核 $bold(K)$ 替代;因此,在贝叶斯框架下,我们称该模型为贝叶斯核 BLUP;当我们使用 GRM 或系谱矩阵作为核时,它简化为系谱(P)或基因组(G)BLUP。

其余参数的完全条件后验与第 6 章描述的 GBLUP 模型相同:$mu | - tilde.op N(tilde(mu), tilde(sigma)_0^2)$,其中 $tilde(sigma)_0^2 = sigma^2 / n$,且 $tilde(mu) = 1 / n upright(bold(1))_n^T (bold(y) - bold(u))$;$sigma_e^(-2) | - tilde.op chi_(tilde(v), tilde(S))^(-2)$,其中 $tilde(v) = v + n$ 且 $tilde(S) = S + ||bold(y) - upright(bold(1))_n mu - bold(u)||^2$;以及 $sigma_u^2 | - tilde.op chi_(tilde(v)_u, tilde(S)_u)^(-2)$,其中 $tilde(v)_u = v_u + n$ 且 $tilde(S)_u = bold(u)^T bold(K)^(-1) bold(u)$。贝叶斯核 BLUP 与 GBLUP 一样不面临大 $p$ 小 $n$ 问题,因为通过核技巧,维数 $p$ 的问题转化为 $n$ 维问题。

贝叶斯核 BLUP 模型(8.8)也可以用 BGLR R 包轻松实现;未指定超参数 $S$–$v$ 和 $S_u$–$v_u$ 时,默认使用 $v = v_u = 5$,尺度参数按 BRR 中的方式设定。然而,其实现需要两步过程:步骤 1:选择并计算要使用的核矩阵;步骤 2:使用该核矩阵通过 BGLR 包实现模型。

拟合该模型的 BGLR 代码为

```
 ETA = list( list( model = ‘RHKS’, K = K , df0 = vu, S0 = Su, R2 = 1-R2)) )
 A = BGLR(y=y, ETA = ETA, nIter = 1e4, burnIn = 1e3, S0 = S, df0 = v, R2 = R2)
```

当个体有多次重复,或数据收集使用了复杂实验设计时,贝叶斯核 BLUP 模型可以更一般地指定以考虑这种结构,如下所示:

#eqn("8.9")[$ bold(Y) = upright(bold(1))_n mu + bold(Z u) + bold(e) $]

其中 $bold(Z)$ 是基因组效应的关联矩阵。该模型不能在 BGLR 中直接拟合,需要先进行预计算以计算模型(8.9)中预测项 $bold(Z) bold(u)$ 的"协方差"矩阵:$bold(K)_(*) = "Var"(bold(Z) bold(u)) = bold(Z) bold(K) bold(Z)^T$。实现该模型的 BGLR 代码如下:

```
 Z = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
 K_start = Z%*%K%*%t(Z)
 ETA = list( list( model = ‘RHKS’, K = K_start , df0 = vu, S0 = Su, R2 = 1-R2)) )
 A = BGLR(y=y, ETA = ETA, nIter = 1e4, burnIn = 1e3, S0 = S, df0 = v, R2 = R2)
```

为了说明如何在 BGLR 中实现贝叶斯核 BLUP 模型,下面提供一些例子。

=== 示例 2

我们再次考虑基于标记信息预测籽粒产量(吨/公顷)。所用数据集由四个环境中的 30 个品系组成,有一到两次重复,基因型信息包含每个品系的 500 个标记。在环境 1、2、3 和 4 中,具有一次(两次)重复的品系数分别为 6 (24)、2 (28)、0 (30) 和 3 (27),共 229 个观测。所有这些模型的性能预测采用交叉验证策略中的 10 次随机划分评估,其中完整数据集的 80% 用于拟合模型,其余用于以预测均方误差(MSE)衡量模型。评估了九种核(线性 = GBLUP、多项式、sigmoid、高斯、指数、AK1、AK2、AK3 和 AK4)。实现该模型的 R 代码见附录 6。

所有核的结果(见表 8.6)通过将相应 Gibbs 抽样器迭代 10,000 次并丢弃前 1000 次获得,使用 BGLR 中实现的默认超参数值。我们可以观察到,最差和次差预测性能在 sigmoid 和线性(GBLUP)核下获得,而最佳和次佳预测在多项式和 Gaussian 核下获得。然而,需要指出的是,最佳和最差预测之间的差异很小。

#tabx("8.6", [九种核方法在 10 次随机划分(80% 用于训练,其余用于测试)下的预测均方误差(MSE)], {
table(columns: (1.16fr, 0.84fr, 1.26fr, 0.95fr, 1.05fr, 1.37fr, 0.74fr, 0.74fr, 0.74fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: center + horizon)[#text(weight: "bold")[线性]],
    table.cell(align: center + horizon)[#text(weight: "bold")[多项式]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Sigmoid]],
    table.cell(align: center + horizon)[#text(weight: "bold")[高斯]],
    table.cell(align: center + horizon)[#text(weight: "bold")[指数]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK3]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK4]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[0.578],
  table.cell(align: center + horizon)[0.569],
  table.cell(align: center + horizon)[0.608],
  table.cell(align: center + horizon)[0.566],
  table.cell(align: center + horizon)[0.568],
  table.cell(align: center + horizon)[0.571],
  table.cell(align: center + horizon)[0.570],
  table.cell(align: center + horizon)[0.565],
  table.cell(align: center + horizon)[0.566],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[0.355],
  table.cell(align: center + horizon)[0.360],
  table.cell(align: center + horizon)[0.371],
  table.cell(align: center + horizon)[0.353],
  table.cell(align: center + horizon)[0.353],
  table.cell(align: center + horizon)[0.357],
  table.cell(align: center + horizon)[0.356],
  table.cell(align: center + horizon)[0.353],
  table.cell(align: center + horizon)[0.354],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[0.443],
  table.cell(align: center + horizon)[0.432],
  table.cell(align: center + horizon)[0.472],
  table.cell(align: center + horizon)[0.428],
  table.cell(align: center + horizon)[0.429],
  table.cell(align: center + horizon)[0.435],
  table.cell(align: center + horizon)[0.433],
  table.cell(align: center + horizon)[0.431],
  table.cell(align: center + horizon)[0.431],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[0.387],
  table.cell(align: center + horizon)[0.392],
  table.cell(align: center + horizon)[0.399],
  table.cell(align: center + horizon)[0.372],
  table.cell(align: center + horizon)[0.374],
  table.cell(align: center + horizon)[0.377],
  table.cell(align: center + horizon)[0.380],
  table.cell(align: center + horizon)[0.377],
  table.cell(align: center + horizon)[0.375],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[0.372],
  table.cell(align: center + horizon)[0.329],
  table.cell(align: center + horizon)[0.416],
  table.cell(align: center + horizon)[0.334],
  table.cell(align: center + horizon)[0.335],
  table.cell(align: center + horizon)[0.351],
  table.cell(align: center + horizon)[0.345],
  table.cell(align: center + horizon)[0.343],
  table.cell(align: center + horizon)[0.342],
  table.cell(align: left + horizon)[6],
  table.cell(align: center + horizon)[0.810],
  table.cell(align: center + horizon)[0.753],
  table.cell(align: center + horizon)[0.864],
  table.cell(align: center + horizon)[0.789],
  table.cell(align: center + horizon)[0.800],
  table.cell(align: center + horizon)[0.797],
  table.cell(align: center + horizon)[0.794],
  table.cell(align: center + horizon)[0.797],
  table.cell(align: center + horizon)[0.792],
  table.cell(align: left + horizon)[7],
  table.cell(align: center + horizon)[0.757],
  table.cell(align: center + horizon)[0.740],
  table.cell(align: center + horizon)[0.779],
  table.cell(align: center + horizon)[0.752],
  table.cell(align: center + horizon)[0.756],
  table.cell(align: center + horizon)[0.749],
  table.cell(align: center + horizon)[0.752],
  table.cell(align: center + horizon)[0.751],
  table.cell(align: center + horizon)[0.748],
  table.cell(align: left + horizon)[8],
  table.cell(align: center + horizon)[0.352],
  table.cell(align: center + horizon)[0.340],
  table.cell(align: center + horizon)[0.362],
  table.cell(align: center + horizon)[0.350],
  table.cell(align: center + horizon)[0.352],
  table.cell(align: center + horizon)[0.352],
  table.cell(align: center + horizon)[0.348],
  table.cell(align: center + horizon)[0.348],
  table.cell(align: center + horizon)[0.348],
  table.cell(align: left + horizon)[9],
  table.cell(align: center + horizon)[0.297],
  table.cell(align: center + horizon)[0.302],
  table.cell(align: center + horizon)[0.306],
  table.cell(align: center + horizon)[0.294],
  table.cell(align: center + horizon)[0.293],
  table.cell(align: center + horizon)[0.295],
  table.cell(align: center + horizon)[0.295],
  table.cell(align: center + horizon)[0.292],
  table.cell(align: center + horizon)[0.292],
  table.cell(align: left + horizon)[10],
  table.cell(align: center + horizon)[0.551],
  table.cell(align: center + horizon)[0.565],
  table.cell(align: center + horizon)[0.552],
  table.cell(align: center + horizon)[0.549],
  table.cell(align: center + horizon)[0.550],
  table.cell(align: center + horizon)[0.554],
  table.cell(align: center + horizon)[0.550],
  table.cell(align: center + horizon)[0.550],
  table.cell(align: center + horizon)[0.548],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[0.490],
  table.cell(align: center + horizon)[0.478],
  table.cell(align: center + horizon)[0.513],
  table.cell(align: center + horizon)[0.479],
  table.cell(align: center + horizon)[0.481],
  table.cell(align: center + horizon)[0.484],
  table.cell(align: center + horizon)[0.482],
  table.cell(align: center + horizon)[0.481],
  table.cell(align: center + horizon)[0.480],
)
}, size: 7.1pt, long: false)

=== 8.8.1　贝叶斯核 BLUP 下的扩展预测项

贝叶斯核 BLUP 方法可以在预测项方面扩展,以便容易地考虑其他因素的效应。例如,除基因型效应外,还可以加入环境效应以及基因型 × 环境互作项:

#eqn("8.10")[$ bold(y) = mu upright(bold(1)) + bold(Z)_E bold(beta)_E + bold(u)_(upright(bold(1))) + bold(u)_(upright(bold(2))) + bold(epsilon) \, $]

其中 $bold(y) = [bold(y)_1, dots, bold(y)_I]'$ 是在 $I$ 个地点(或环境)中各自收集的观测。环境的固定效应用环境关联矩阵 $bold(Z)_E$ 建模,其中待估参数是每个环境的截距 $(bold(beta)_E)$(其他固定效应可以加入模型)。在该模型中,$bold(u)_1 tilde.op bold(N)(bold(0), sigma_(u_1)^2 bold(K)_(u_1))$ 表示基因组主效应,$sigma_(u_1)^2$ 是从数据估计的基因组方差分量,且 $bold(K)_(u_1) = bold(Z)_(u 1) bold(K) bold(Z)'_(u 1)$,其中 $bold(Z)_(u 1)$ 将基因型与表型观测联系起来。随机效应 $bold(u)_2$ 表示基因组效应与环境之间的互作,建模为 $bold(u)_2 tilde.op bold(N)(bold(0), sigma_(u_2)^2 bold(K)_(u_2))$,其中 $bold(K)_(u_2) = (bold(Z)_(u 1) bold(K) bold(Z)'_(u 1)) compose (bold(Z)_E bold(Z)_E')$,其中 $compose$ 是 Hadamard 积。该扩展预测项的贝叶斯核 BLUP 模型的 BGLR 设定与第 6 章研究的 GBLUP 方法完全相同,只是现在不是使用基因组关系矩阵(线性核),而是指定上述任意一种核:

```
 XE = model.matrix(~0+Env,data=dat_F)[,-1]
 K.E=XE%*%t(XE)
 Z_L = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
 K_L=Z_L%*%K%*%t(Z_L) ###### K is the kernel matrix
 K_LE= K.E*K_L
 ETA_K=list(list(model='FIXED',X=XE),list(model='RKHS',K=K_L), list(model='RKHS',K=K_LE))
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K,nIter = 1e4,burnIn = 1e3,verbose = FALSE, nIter = 1e4, burnIn = 1e3, S0 = S, df0 = v, R2 = R2)
```

现在,为了说明式(8.10)所述扩展预测项的贝叶斯核 BLUP,我们使用一个包含四个环境中 30 个品系的数据集,基因型信息由每个品系的 500 个标记组成。我们将此数据集称为 #raw("dat_ls_E2")。现在只实现以下核:线性、多项式、sigmoid、高斯、指数、AK1 和 AK4。重现表 8.7 结果的 R 代码见附录 7。我们可以观察到,在预测项中考虑基因型 × 环境互作后,最佳预测性能由高斯核获得,最差由 sigmoid 核获得。

#tabx("8.7", [在 10 次随机划分(80% 用于训练,其余用于测试)下,七种核方法在预测项包含环境 + 基因型 + 基因型 × 环境互作项效应时的预测均方误差(MSE)。这里使用 #raw("dat_ls_E2") 数据集], {
table(columns: (1.16fr, 0.84fr, 1.26fr, 0.95fr, 1.05fr, 1.37fr, 0.74fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: center + horizon)[#text(weight: "bold")[线性]],
    table.cell(align: center + horizon)[#text(weight: "bold")[多项式]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Sigmoid]],
    table.cell(align: center + horizon)[#text(weight: "bold")[高斯]],
    table.cell(align: center + horizon)[#text(weight: "bold")[指数]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK4]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[0.729],
  table.cell(align: center + horizon)[0.662],
  table.cell(align: center + horizon)[0.775],
  table.cell(align: center + horizon)[0.665],
  table.cell(align: center + horizon)[0.930],
  table.cell(align: center + horizon)[0.700],
  table.cell(align: center + horizon)[0.742],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[0.533],
  table.cell(align: center + horizon)[0.559],
  table.cell(align: center + horizon)[0.596],
  table.cell(align: center + horizon)[0.499],
  table.cell(align: center + horizon)[0.573],
  table.cell(align: center + horizon)[0.515],
  table.cell(align: center + horizon)[0.496],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[0.691],
  table.cell(align: center + horizon)[0.629],
  table.cell(align: center + horizon)[0.724],
  table.cell(align: center + horizon)[0.633],
  table.cell(align: center + horizon)[0.634],
  table.cell(align: center + horizon)[0.654],
  table.cell(align: center + horizon)[0.620],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[0.646],
  table.cell(align: center + horizon)[0.621],
  table.cell(align: center + horizon)[0.678],
  table.cell(align: center + horizon)[0.631],
  table.cell(align: center + horizon)[0.748],
  table.cell(align: center + horizon)[0.626],
  table.cell(align: center + horizon)[0.633],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[0.517],
  table.cell(align: center + horizon)[0.550],
  table.cell(align: center + horizon)[0.488],
  table.cell(align: center + horizon)[0.517],
  table.cell(align: center + horizon)[0.490],
  table.cell(align: center + horizon)[0.519],
  table.cell(align: center + horizon)[0.516],
  table.cell(align: left + horizon)[6],
  table.cell(align: center + horizon)[0.674],
  table.cell(align: center + horizon)[0.650],
  table.cell(align: center + horizon)[0.683],
  table.cell(align: center + horizon)[0.597],
  table.cell(align: center + horizon)[0.586],
  table.cell(align: center + horizon)[0.640],
  table.cell(align: center + horizon)[0.607],
  table.cell(align: left + horizon)[7],
  table.cell(align: center + horizon)[0.419],
  table.cell(align: center + horizon)[0.435],
  table.cell(align: center + horizon)[0.474],
  table.cell(align: center + horizon)[0.376],
  table.cell(align: center + horizon)[0.558],
  table.cell(align: center + horizon)[0.403],
  table.cell(align: center + horizon)[0.397],
  table.cell(align: left + horizon)[8],
  table.cell(align: center + horizon)[0.400],
  table.cell(align: center + horizon)[0.409],
  table.cell(align: center + horizon)[0.406],
  table.cell(align: center + horizon)[0.359],
  table.cell(align: center + horizon)[0.349],
  table.cell(align: center + horizon)[0.381],
  table.cell(align: center + horizon)[0.361],
  table.cell(align: left + horizon)[9],
  table.cell(align: center + horizon)[0.618],
  table.cell(align: center + horizon)[0.611],
  table.cell(align: center + horizon)[0.641],
  table.cell(align: center + horizon)[0.589],
  table.cell(align: center + horizon)[0.586],
  table.cell(align: center + horizon)[0.605],
  table.cell(align: center + horizon)[0.587],
  table.cell(align: left + horizon)[10],
  table.cell(align: center + horizon)[0.539],
  table.cell(align: center + horizon)[0.494],
  table.cell(align: center + horizon)[0.567],
  table.cell(align: center + horizon)[0.473],
  table.cell(align: center + horizon)[0.493],
  table.cell(align: center + horizon)[0.507],
  table.cell(align: center + horizon)[0.485],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[0.576],
  table.cell(align: center + horizon)[0.562],
  table.cell(align: center + horizon)[0.603],
  table.cell(align: center + horizon)[0.534],
  table.cell(align: center + horizon)[0.595],
  table.cell(align: center + horizon)[0.555],
  table.cell(align: center + horizon)[0.544],
)
}, size: 7.1pt, long: false)

需要指出的是,在使用 BGLR 的贝叶斯核 BLUP 中,预测项可以根据需要包含任意多项,其设定与本例中在预测项中包含三个项的做法非常相似。使用 BGLR,贝叶斯核 BLUP 可以用于二元和有序响应变量。下面我们分别给出一个二元响应变量和一个分类响应变量的例子。

=== 8.8.2　贝叶斯核 BLUP 下二元响应变量的扩展预测项

需要指出的是,在 BGLR 中利用 probit 链接函数对二元响应变量实现贝叶斯核 BLUP 是可行的。该实现首先需要计算要使用的核;然后用以下代码行,可以为二元和分类响应变量拟合贝叶斯核 BLUP:

```
XE = model.matrix(~0+Env,data=dat_F)[,-1]
K.E=XE%*%t(XE)
Z_L = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
K_L=Z_L%*%K%*%t(Z_L)
K_LE= K.E*K_L
ETA_K=list(list(model='FIXED',X=XE),list(model='RKHS',K=K_L),
  list(model='RKHS',K=K_LE))
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K, response_type="ordinal",nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Probs = A$probs[Pos_tst,]
```

当使用分类响应变量时,需要在 BGLR 中修改两个不同之处来拟合模型。第一,需要指定 `response_type="ordinal"`;第二是输出现在是概率,可以用 `A$probs` 提取。当忽略 `response_type="ordinal"` 时,默认假设响应变量为高斯。

为了给出二元响应变量的例子,我们使用 BMTME 库中预加载的 EYT Toy 数据集(`Data_Toy_EYT.RData`)。该数据集由 40 个品系、四个环境(Bed5IR、EHT、Flat5IR 和 LHT)以及四个响应变量组成:DTHD、DTMT、GY 和 Height。`G_Toy_EYT` 是 $40 times 40$ 维的基因组关系矩阵。前两个变量是有三个类别的有序变量,第三个是连续变量(GY = 籽粒产量),最后一个是二元变量(Height)。在本例中,我们只使用二元响应变量(Height)。

表 8.8 给出了使用 EYT Toy 数据集性状 Height,在二元响应变量下用七种核实现贝叶斯核 BLUP 方法的结果。使用 EYT Toy 数据集的最佳预测由核 AK4 获得,最差在 sigmoid 核下获得。我们再次看到,一般而言,大多数核方法都优于线性核。重现表 8.8 结果的 R 代码见附录 8。

#tabx("8.8", [使用 #raw("Data_Toy_EYT") 的性状 Height,七种核方法在预测项包含环境 + 基因型 + 基因型 × 环境互作项效应时,在 10 次随机划分(80% 用于训练,其余用于测试)下正确分类病例比例(PCCC)], {
table(columns: (1.16fr, 0.84fr, 1.26fr, 0.95fr, 1.05fr, 1.37fr, 0.74fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[划分]],
    table.cell(align: center + horizon)[#text(weight: "bold")[线性]],
    table.cell(align: center + horizon)[#text(weight: "bold")[多项式]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Sigmoid]],
    table.cell(align: center + horizon)[#text(weight: "bold")[高斯]],
    table.cell(align: center + horizon)[#text(weight: "bold")[指数]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK4]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[0.781],
  table.cell(align: center + horizon)[0.781],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.844],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.844],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.781],
  table.cell(align: center + horizon)[0.781],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[0.406],
  table.cell(align: center + horizon)[0.500],
  table.cell(align: center + horizon)[0.406],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.531],
  table.cell(align: center + horizon)[0.531],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: left + horizon)[6],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: left + horizon)[7],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: left + horizon)[8],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: left + horizon)[9],
  table.cell(align: center + horizon)[0.500],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.500],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: left + horizon)[10],
  table.cell(align: center + horizon)[0.531],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.531],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[0.619],
  table.cell(align: center + horizon)[0.628],
  table.cell(align: center + horizon)[0.609],
  table.cell(align: center + horizon)[0.663],
  table.cell(align: center + horizon)[0.669],
  table.cell(align: center + horizon)[0.716],
  table.cell(align: center + horizon)[0.728],
)
}, size: 7.1pt, long: false)

=== 8.8.3　贝叶斯核 BLUP 下分类响应变量的扩展预测项

在 BGLR 中分类响应变量的拟合过程与上面解释的二元响应变量完全相同。因此,表 8.9 中分类响应变量的结果是用附录 8 中给出的相同 R 代码获得的,只是做了以下两处修改:(a) 用 `y=dat_F$DTMT` 代替 `y=dat_F$Height`;(b) 用 `yp_ts=apply(Probs,1,which.max)` 代替 `yp_ts=apply(Probs,1,which.max)-1`,因为现在响应变量有水平 1、2 和 3。

#tabx("8.9", [使用 #raw("Data_Toy_EYT") 的有序性状 DTMT,七种核方法在预测项包含环境 + 基因型 + 基因型 × 环境互作项效应时,在 10 次随机划分(80% 用于训练,其余用于测试)下正确分类病例比例(PCCC)], {
table(columns: (0.95fr, 0.84fr, 1.26fr, 0.95fr, 1.05fr, 1.37fr, 0.74fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[折]],
    table.cell(align: center + horizon)[#text(weight: "bold")[线性]],
    table.cell(align: center + horizon)[#text(weight: "bold")[多项式]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Sigmoid]],
    table.cell(align: center + horizon)[#text(weight: "bold")[高斯]],
    table.cell(align: center + horizon)[#text(weight: "bold")[指数]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK4]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: left + horizon)[2],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: left + horizon)[3],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.813],
  table.cell(align: center + horizon)[0.781],
  table.cell(align: center + horizon)[0.781],
  table.cell(align: left + horizon)[4],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: left + horizon)[5],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.563],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: left + horizon)[6],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.781],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: left + horizon)[7],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: left + horizon)[8],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: center + horizon)[0.594],
  table.cell(align: left + horizon)[9],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.656],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: center + horizon)[0.625],
  table.cell(align: left + horizon)[10],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.781],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: center + horizon)[0.750],
  table.cell(align: center + horizon)[0.719],
  table.cell(align: left + horizon)[平均],
  table.cell(align: center + horizon)[0.681],
  table.cell(align: center + horizon)[0.691],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.688],
  table.cell(align: center + horizon)[0.681],
  table.cell(align: center + horizon)[0.681],
  table.cell(align: center + horizon)[0.669],
)
}, size: 7.1pt, long: false)

表 8.9 显示,分类响应变量的最佳预测性能在多项式核下观察到,最差在 AK4 核下。

== 8.9　多性状贝叶斯核

在 BGLR 中,可以拟合多性状贝叶斯核 BLUP 方法,拟合过程与拟合多性状贝叶斯 GBLUP 方法完全相同(见第 6 章)。唯一的区别是,不再使用线性核,而是可以使用任何核。拟合多性状贝叶斯核方法的基本 R 代码如下:

```
 y_NA = data.matrix(y)
 y_NA[Pos_tst,] = NA
 A4= Multitrait(y = y_NA, ETA=ETA_K.Gauss,resCov = list(type ="UN", S0=diag(4),df0= 5), nIter =10000, burnIn = 1000)
 Me_Gauss= PC_MM_f(y[Pos_tst,],A4$ETAHat[Pos_tst,],Env=dat_F$Env[Pos_tst])
 A4$ETAHat[Pos_tst,]
```

为了说明多性状贝叶斯核 BLUP 方法的拟合过程,我们使用 EYT Toy 数据集(`Data_Toy_EYT.RData`),但同时使用全部四个响应变量(即使只有 GY 是高斯变量,我们仍假定四个响应变量满足该假设)。其实现的 R 代码见附录 9。表 8.10 给出了跨 10 次随机划分以均方误差衡量的预测性能结果,其中最佳预测核在环境—性状组合之间有所不同。多项式核和线性核在 16 个环境—性状组合中有 4 个最佳。

#tabx("8.10", [使用七种核方法并在预测项中包含环境 + 基因型 + 基因型 × 环境互作项效应,对 #raw("Data_Toy_EYT") 假定多性状响应为高斯时,在 10 次随机划分(80% 用于训练,其余用于测试)下的预测均方误差(MSE)], {
table(columns: (0.95fr, 0.84fr, 0.84fr, 1.26fr, 0.95fr, 1.05fr, 1.37fr, 0.74fr, 0.74fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[线性]],
    table.cell(align: center + horizon)[#text(weight: "bold")[多项式]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Sigmoid]],
    table.cell(align: center + horizon)[#text(weight: "bold")[高斯]],
    table.cell(align: center + horizon)[#text(weight: "bold")[指数]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[AK4]]
  ),
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.302],
  table.cell(align: center + horizon)[0.292],
  table.cell(align: center + horizon)[0.303],
  table.cell(align: center + horizon)[0.274],
  table.cell(align: center + horizon)[0.268],
  table.cell(align: center + horizon)[0.280],
  table.cell(align: center + horizon)[0.280],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.164],
  table.cell(align: center + horizon)[0.180],
  table.cell(align: center + horizon)[0.162],
  table.cell(align: center + horizon)[0.154],
  table.cell(align: center + horizon)[0.152],
  table.cell(align: center + horizon)[0.158],
  table.cell(align: center + horizon)[0.158],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[GY],
  table.cell(align: center + horizon)[0.333],
  table.cell(align: center + horizon)[0.396],
  table.cell(align: center + horizon)[0.321],
  table.cell(align: center + horizon)[0.342],
  table.cell(align: center + horizon)[0.348],
  table.cell(align: center + horizon)[0.354],
  table.cell(align: center + horizon)[0.354],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[0.167],
  table.cell(align: center + horizon)[0.149],
  table.cell(align: center + horizon)[0.162],
  table.cell(align: center + horizon)[0.156],
  table.cell(align: center + horizon)[0.150],
  table.cell(align: center + horizon)[0.148],
  table.cell(align: center + horizon)[0.148],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.261],
  table.cell(align: center + horizon)[0.243],
  table.cell(align: center + horizon)[0.259],
  table.cell(align: center + horizon)[0.229],
  table.cell(align: center + horizon)[0.220],
  table.cell(align: center + horizon)[0.234],
  table.cell(align: center + horizon)[0.234],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.357],
  table.cell(align: center + horizon)[0.341],
  table.cell(align: center + horizon)[0.360],
  table.cell(align: center + horizon)[0.322],
  table.cell(align: center + horizon)[0.310],
  table.cell(align: center + horizon)[0.326],
  table.cell(align: center + horizon)[0.326],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[GY],
  table.cell(align: center + horizon)[0.328],
  table.cell(align: center + horizon)[0.302],
  table.cell(align: center + horizon)[0.322],
  table.cell(align: center + horizon)[0.319],
  table.cell(align: center + horizon)[0.333],
  table.cell(align: center + horizon)[0.318],
  table.cell(align: center + horizon)[0.318],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[0.228],
  table.cell(align: center + horizon)[0.230],
  table.cell(align: center + horizon)[0.233],
  table.cell(align: center + horizon)[0.232],
  table.cell(align: center + horizon)[0.230],
  table.cell(align: center + horizon)[0.232],
  table.cell(align: center + horizon)[0.232],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.150],
  table.cell(align: center + horizon)[0.160],
  table.cell(align: center + horizon)[0.151],
  table.cell(align: center + horizon)[0.148],
  table.cell(align: center + horizon)[0.153],
  table.cell(align: center + horizon)[0.155],
  table.cell(align: center + horizon)[0.155],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.202],
  table.cell(align: center + horizon)[0.228],
  table.cell(align: center + horizon)[0.199],
  table.cell(align: center + horizon)[0.203],
  table.cell(align: center + horizon)[0.210],
  table.cell(align: center + horizon)[0.214],
  table.cell(align: center + horizon)[0.214],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[GY],
  table.cell(align: center + horizon)[0.138],
  table.cell(align: center + horizon)[0.138],
  table.cell(align: center + horizon)[0.136],
  table.cell(align: center + horizon)[0.136],
  table.cell(align: center + horizon)[0.135],
  table.cell(align: center + horizon)[0.134],
  table.cell(align: center + horizon)[0.134],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[0.189],
  table.cell(align: center + horizon)[0.178],
  table.cell(align: center + horizon)[0.189],
  table.cell(align: center + horizon)[0.185],
  table.cell(align: center + horizon)[0.184],
  table.cell(align: center + horizon)[0.182],
  table.cell(align: center + horizon)[0.182],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.186],
  table.cell(align: center + horizon)[0.190],
  table.cell(align: center + horizon)[0.189],
  table.cell(align: center + horizon)[0.194],
  table.cell(align: center + horizon)[0.200],
  table.cell(align: center + horizon)[0.191],
  table.cell(align: center + horizon)[0.191],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.211],
  table.cell(align: center + horizon)[0.224],
  table.cell(align: center + horizon)[0.211],
  table.cell(align: center + horizon)[0.216],
  table.cell(align: center + horizon)[0.226],
  table.cell(align: center + horizon)[0.219],
  table.cell(align: center + horizon)[0.219],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[GY],
  table.cell(align: center + horizon)[0.477],
  table.cell(align: center + horizon)[0.465],
  table.cell(align: center + horizon)[0.478],
  table.cell(align: center + horizon)[0.478],
  table.cell(align: center + horizon)[0.469],
  table.cell(align: center + horizon)[0.471],
  table.cell(align: center + horizon)[0.471],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[0.179],
  table.cell(align: center + horizon)[0.178],
  table.cell(align: center + horizon)[0.180],
  table.cell(align: center + horizon)[0.183],
  table.cell(align: center + horizon)[0.182],
  table.cell(align: center + horizon)[0.183],
  table.cell(align: center + horizon)[0.183],
)
}, size: 7.1pt, long: false)

== 8.10　核压缩方法

所谓核压缩方法,是指那些允许我们近似核而不太影响预测精度、但能显著减少计算资源的工具。压缩核方法有很多,但本节只说明 Cuevas 等(2020)提出的方法。该方法的基本思想是用训练集中可用的 $n$ 个原始观测(基因组选择背景下的品系)中的一个小规模 $(m)$ 子集来近似原始核,从而显著减少构建核矩阵所需的计算资源。

在给出 Cuevas 等(2020)提出的核压缩细节之前,需要指出,如果核矩阵 $bold(K)$ 的特征值分解表示为 $bold(U) bold(S)^(1 / 2) bold(S)^(1 / 2) bold(U)'$,则模型(8.8)可以重参数化为式(8.11):

#eqn("8.11")[$ bold(y) = mu 1_n + bold(P f) + bold(epsilon) \, $]

其中 $bold(f) tilde.op N(bold(0), sigma_f^2 bold(I)_(r r))$(其中 $r$ 是 $bold(K)$ 的秩),且 $bold(P) = bold(U) bold(S)^(1 / 2)$。注意模型(8.8)和(8.11)是等价的。模型(8.11)可以用常规 Ridge 回归模型拟合。这种 Ridge 回归重参数化大多数时候在计算上非常高效,因为大多数时候 $r < min(n, p)$,这在多环境和/或多性状模型中很常见。应当注意,只有 $r$ 个效应可以被汇总并投影到 $bold(P)$ 中以解释 $n$ 个效应,而在可用信息下不会有任何显著的精度损失。

下面描述 Cuevas 等(2020)压缩核矩阵 $bold(K)$ 的方法。首先,该方法使用由 $n$ 个品系中的 $m$ 个品系构造的较小次矩阵 $bold(K)_(m, m)(m < n)$ 来近似原始核矩阵 $(bold(K))$。$bold(K)_(m, m)$ 的秩为 $m$。在行向量线性无关的假设下,Williams 和 Seeger(2001)证明了核的 Nyström 近似如下:

#eqn(none)[$ bold(K) approx bold(Q) = bold(K)_(n \, m) bold(K)_(m \, m)^(- 1) bold(K)'_(n \, m) \, $]

其中 $bold(Q)$ 将具有 $bold(K)_(m, m)$ 的秩,即 $m$。该核的计算得以简化,因为不需要计算和存储原始矩阵 $bold(K)$,只需要 $bold(K)_(m, m)$ 和 $bold(K)_(n, m)$。

因此,$bold(K)_(m, m)$ 可以用具有全部 $p$ 个标记的 $m$ 个品系即 $bold(X)_(m, p)$ 计算。对于线性核(GBLUP),$bold(K)_(m, m) = frac(bold(X)_(m, p) bold(X)'_(m, p), p)$,且 $bold(K)_(n, m) = frac(bold(X)_(n, p) bold(X)'_(m, p), p)$,它捕获了全部 $n$ 个品系与 $m$ 个品系之间的关系。注意在构造 $bold(Q)$ 时考虑了全部 $n$ 个品系和全部 $p$ 个标记,但并未计入它们的全部关系。例如,关系 $bold(K)_(n - m, n - m) = frac(bold(X)_(n - m, p) bold(X)'_(n - m, p), p)$ 未被考虑(其中 $n - m$ 表示 $m$ 个品系的补集)。为了尝试解释这一点,我们按块排列矩阵 $bold(Q)$ 的元素,使得 $bold(Q)_(n, n) = mat(delim: "[", bold(Q)_(m, m), bold(Q)_(m, n - m); bold(Q)_(n - m, m), bold(Q)_(n - m, n - m))$。

Rasmussen 和 Williams(2006)证明了 $bold(Q)_(m, m) = bold(K)_(m, m)$,$bold(Q)_(n - m, m) = bold(K)_(n - m, m)$,$bold(Q)_(m, n - m) = bold(K)_(m, n - m)$,且差 $bold(K)_(n - m, n - m) - bold(Q)_(n - m, n - m)$,即 $bold(K)_(n - m, n - m) - bold(K)_(n - m, m) bold(K)_(m, m)^(-1) bold(K)_(m, n - m)$ 称为 $bold(K)_(m, m)$ 在 $bold(K)_(n, n)$ 上的 Schur 补。然后,由于假定 $bold(K)_(m, m)$ 和 $bold(K)_(n, n)$ 是半正定的,它们的差也是半正定的:$bold(Q)_(n, n) = mat(delim: "[", bold(K)_(m, m), bold(K)_(m, n - m); bold(K)_(n - m, m), bold(Q)_(n - m, n - m))$。假设 $bold(u)_(n - m) | bold(u)_(m)$ 的效应是条件独立和独立的,Snelson 和 Ghahramani(2006)以及 Misztal 等(2014)提出用 $bold(K)_(n - m, n - m)$ 的对角线替换 $bold(Q)_(n - m, n - m)$ 差矩阵的对角线。

在称为投影过程的方法中,Seeger 等(2003)从理论上证明了使用全部品系并考虑最小 Kullback–Leibler 距离 $"KL"(q(bold(u) | bold(y)) || p(bold(u) | bold(y)))$ 可以证明模型(8.8)中 $bold(u)$ 先验分布里的矩阵 $bold(K)$ 可以用 Nyström 的 $bold(Q)$ 近似替代(Titsias 2009)。也就是说,随机遗传向量服从正态分布 $bold(u) tilde.op N(bold(0), sigma_u^2 bold(Q))$,其中 $bold(Q) = bold(K)_(n, m) bold(K)_(m, m)^(-1) bold(K)'_(n, m)$。

对随机效应 $bold(u)$ 的分布做这些调整后,我们使用模型(8.8)进行预测。通常使用边缘似然估计模型的参数 $sigma_e^2$ 和 $sigma_u^2$,然后利用求逆引理预测随机效应,这很快。此外,如果直接在 BGLR 中使用矩阵 $bold(Q)$,使用近似核在节省计算资源方面没有优势。因此,使用 $bold(K)_(m, m)^(-1) = bold(U) bold(S)^(-1 / 2) bold(S)^(-1 / 2) bold(U)'$ 的特征分解,其中 $bold(U)$ 是 $m times m$ 阶特征向量矩阵,$bold(S)_(m, m)$ 是 $m times m$ 阶对角矩阵,其特征值从大到小排列。将这些值代入 $bold(Q)$,得到 $bold(u)_(n) tilde.op N(bold(0), sigma_u^2 bold(K)_(n, m) bold(U) bold(S)^(-1 / 2) bold(S)^(-1 / 2) bold(U)' bold(K)'_(n, m))$;因此,借助正态分布的性质,模型(8.8)可以像模型(8.11)一样表达为

#eqn("8.12")[$ bold(y) = mu 1_n + bold(P f) + bold(epsilon) $]

模型(8.12)与模型(8.11)类似,只是 $bold(f)$ 是 $m times 1$ 阶向量,具有形式为 $bold(f) tilde.op bold(N)(bold(0), sigma_f^2 bold(I)_(m, m))$ 的正态分布,其中 $bold(P) = bold(K)_(m, n) bold(U) bold(S)^(-1 / 2)$ 现在是设计矩阵。这意味着只估计 $m$ 个效应,并将它们投影到 $n$ 维空间中以预测 $bold(u)_n$ 并解释 $bold(y)_n$。注意模型(8.12)具有 Ridge 回归解,因此可用于贝叶斯 Ridge 回归的软件(如 BGLR R)或用于常规 Ridge 回归的软件(如 glmnet)都可以用于拟合模型(8.12)。

总之,根据 Cuevas 等(2020),上述近似由以下步骤组成:

#listblock(
  [•], [步骤 1. 用训练集中的 $m$ 个品系计算以下矩阵,即矩阵 $bold(K)_(m, m)$。],
  [•], [步骤 2. 计算矩阵 $bold(K)_(n, m)$。],
  [•], [步骤 3. 对 $bold(K)_(m, m)$ 进行特征值分解。],
  [•], [步骤 4. 计算矩阵 $bold(P) = bold(K)_(n, m) bold(U) bold(S)^(-1 / 2)$。],
  [•], [步骤 5. 在 Ridge 回归框架(如 BGLR 或 glmnet)下拟合模型,并对未来数据进行基因组启用的预测。],
)

用以下 R 代码,可以计算线性核下的 $bold(P) = bold(K)_(n, m) bold(U) bold(S)^(-1 / 2)$(设计矩阵)。

```
##################Linear approximate kernel########################
Sparse_linear_kernel = function(m, X){
m = m
XF = X
p = ncol(XF)
pos_m = sample(1:nrow(XF),m)
####Step 1 compute K_m###############3
X_m = XF[pos_m,]
dim(X_m)
K_m = X_m% * %t(X_m)/p
dim(K_m)
######Step 2 compute K_n_m###########
K_n_m = XF% * %t(X_m)/p
dim(K_n_m)
######Step 3 compute eigenvalue decomposition of K_m######
EVD_K_m = eigen(K_m)
####Eigenvectors
U = EVD_K_m$vectors
###Eigenvalues###
S = EVD_K_m$values
####Square root of the inverse of eigenvalues#####
S_0.5_Inv = sqrt(1/S)
#####Diagonal matrix of square root of inverse of eigenvalues###
S_mat_Inv = diag(S_0.5_Inv)
#####Computing matrix P
P = K_n_m% * %U% * %S_mat_Inv
return(P)}
```

要使用该函数创建设计矩阵 $bold(P) = bold(K)_(n, m) bold(U) bold(S)^(-1 / 2)$,需要提供标准化的标记矩阵 $bold(X)$ 和用于计算近似线性核的品系数 $m$。然后利用该 $bold(P)$,可以在贝叶斯或常规框架下实施 Ridge 回归模型。

表 8.11 表明,用于构建近似核的 $m$ 值越低,四个响应变量(Env1, …, Env4)的实现时间越短。该表还表明,$m$ 值越低,以 MSE 和 PC 衡量的预测性能越差。然而非常有趣的是,当训练集从 599(全部数据)减少到 264(仅总数据集的 44%)时,实现时间几乎减半,而预测性能没有显著损失。重现表 8.11 所提供结果的完整 R 代码见附录 10。

#tabx("8.11", [在 Cuevas 等(2020)提出的方法下,使用近似线性核以均方误差(MSE)和平均 Pearson 相关(PC)衡量的预测性能], {
table(columns: (0.55fr, 0.74fr, 0.74fr, 0.84fr, 0.74fr, 0.74fr, 0.84fr, 0.74fr, 0.74fr, 0.84fr, 0.74fr, 0.74fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境3]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境4]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: left + horizon)[#text(weight: "bold")[$m$]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[时间]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[时间]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[时间]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[时间]]
  ),
  table.cell(align: left + horizon)[15],
  table.cell(align: center + horizon)[0.914],
  table.cell(align: center + horizon)[0.293],
  table.cell(align: center + horizon)[12.410],
  table.cell(align: center + horizon)[0.904],
  table.cell(align: center + horizon)[0.312],
  table.cell(align: center + horizon)[12.430],
  table.cell(align: center + horizon)[0.941],
  table.cell(align: center + horizon)[0.248],
  table.cell(align: center + horizon)[12.830],
  table.cell(align: center + horizon)[0.905],
  table.cell(align: center + horizon)[0.310],
  table.cell(align: center + horizon)[12.860],
  table.cell(align: left + horizon)[32],
  table.cell(align: center + horizon)[0.852],
  table.cell(align: center + horizon)[0.372],
  table.cell(align: center + horizon)[15.860],
  table.cell(align: center + horizon)[0.865],
  table.cell(align: center + horizon)[0.369],
  table.cell(align: center + horizon)[14.480],
  table.cell(align: center + horizon)[0.910],
  table.cell(align: center + horizon)[0.303],
  table.cell(align: center + horizon)[15.220],
  table.cell(align: center + horizon)[0.877],
  table.cell(align: center + horizon)[0.351],
  table.cell(align: center + horizon)[14.760],
  table.cell(align: left + horizon)[74],
  table.cell(align: center + horizon)[0.804],
  table.cell(align: center + horizon)[0.435],
  table.cell(align: center + horizon)[18.960],
  table.cell(align: center + horizon)[0.810],
  table.cell(align: center + horizon)[0.431],
  table.cell(align: center + horizon)[20.790],
  table.cell(align: center + horizon)[0.873],
  table.cell(align: center + horizon)[0.361],
  table.cell(align: center + horizon)[20.000],
  table.cell(align: center + horizon)[0.824],
  table.cell(align: center + horizon)[0.423],
  table.cell(align: center + horizon)[20.720],
  table.cell(align: left + horizon)[132],
  table.cell(align: center + horizon)[0.740],
  table.cell(align: center + horizon)[0.494],
  table.cell(align: center + horizon)[33.050],
  table.cell(align: center + horizon)[0.785],
  table.cell(align: center + horizon)[0.458],
  table.cell(align: center + horizon)[27.150],
  table.cell(align: center + horizon)[0.869],
  table.cell(align: center + horizon)[0.369],
  table.cell(align: center + horizon)[26.550],
  table.cell(align: center + horizon)[0.798],
  table.cell(align: center + horizon)[0.453],
  table.cell(align: center + horizon)[26.740],
  table.cell(align: left + horizon)[264],
  table.cell(align: center + horizon)[0.716],
  table.cell(align: center + horizon)[0.523],
  table.cell(align: center + horizon)[53.250],
  table.cell(align: center + horizon)[0.749],
  table.cell(align: center + horizon)[0.497],
  table.cell(align: center + horizon)[43.720],
  table.cell(align: center + horizon)[0.852],
  table.cell(align: center + horizon)[0.393],
  table.cell(align: center + horizon)[42.090],
  table.cell(align: center + horizon)[0.794],
  table.cell(align: center + horizon)[0.457],
  table.cell(align: center + horizon)[42.630],
  table.cell(align: left + horizon)[599],
  table.cell(align: center + horizon)[0.713],
  table.cell(align: center + horizon)[0.524],
  table.cell(align: center + horizon)[98.800],
  table.cell(align: center + horizon)[0.741],
  table.cell(align: center + horizon)[0.506],
  table.cell(align: center + horizon)[86.470],
  table.cell(align: center + horizon)[0.844],
  table.cell(align: center + horizon)[0.405],
  table.cell(align: center + horizon)[86.290],
  table.cell(align: center + horizon)[0.785],
  table.cell(align: center + horizon)[0.468],
  table.cell(align: center + horizon)[87.220],
)
}, size: 6.5pt, long: false)

近似核方法可用于前面研究的任何核。近似高斯核矩阵的构建可用以下 R 函数完成:

```
 ####################Gaussian kernel function######################
 l2norm=function(x){sqrt(sum(x^2))}
 K.radial=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
 Vectorize(function(i, j) l2norm(x1[i,]-x2[,j])^2)))}
 K.rad=K.radial(x1=XF,x2=XF, gamma=1/ncol(XF))
 ######################Approximate Guassian kernel#################
 Sparse_Gaussian_kernel=function(m,X){
 m=m
 XF=X
 p=ncol(XF)
 pos_m=sample(1:nrow(XF),m)
 ####Step 1 compute K_m###############3
 X_m=XF[pos_m,]
 dim(X_m)
 K_m=K.radial(x1=X_m,x2=X_m, gamma=1/p)
 ######Step 2 compute K_n_m###########
 K_n_m=K.radial(x1=XF,x2=X_m, gamma=1/p)
 ############Step 3 compute eigenvalues decomposition of K_m###########
 EVD_K_m=eigen(K_m)
 ####Eigenvectors
 U=EVD_K_m$vectors
 ###Eigenvalues###
 S=EVD_K_m$values
 ####Square root of the inverse of eigenvalues #####
 S_0.5_Inv=sqrt(1/S)
 #####Diagonal matrix of square root of inverse of eigenvalues###
 S_mat_Inv=diag(S_0.5_Inv)
 ######Computing matrix P
 P=K_n_m%*%U%*%S_mat_Inv
 return(P)}
```

用该近似核方法重现了与表 8.11 等价的结果,但使用高斯核代替线性核。对于与表 8.11 相同的 $m$ 值 $(m = 15, 32, 74, 132, 264, 599)$,对 wheat599 数据集的四个响应变量分别给出结果于表 8.12。

#tabx("8.12", [在 Cuevas 等(2020)提出的方法下,使用 wheat599 数据集和近似高斯核以均方误差(MSE)和平均 Pearson 相关(PC)衡量的预测性能], {
table(columns: (0.55fr, 0.74fr, 0.74fr, 0.95fr, 0.74fr, 0.74fr, 0.84fr, 0.74fr, 0.74fr, 0.84fr, 0.74fr, 0.74fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境1]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境3]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: center + horizon)[#text(weight: "bold")[环境4]],
    table.cell(align: center + horizon)[#text(weight: "bold")[]],
    table.cell(align: left + horizon)[#text(weight: "bold")[$m$]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[时间]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[时间]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[时间]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[时间]]
  ),
  table.cell(align: left + horizon)[15],
  table.cell(align: center + horizon)[0.927],
  table.cell(align: center + horizon)[0.301],
  table.cell(align: center + horizon)[12.780],
  table.cell(align: center + horizon)[0.955],
  table.cell(align: center + horizon)[0.241],
  table.cell(align: center + horizon)[12.710],
  table.cell(align: center + horizon)[0.988],
  table.cell(align: center + horizon)[0.227],
  table.cell(align: center + horizon)[11.120],
  table.cell(align: center + horizon)[0.959],
  table.cell(align: center + horizon)[0.213],
  table.cell(align: center + horizon)[12.700],
  table.cell(align: left + horizon)[32],
  table.cell(align: center + horizon)[0.845],
  table.cell(align: center + horizon)[0.389],
  table.cell(align: center + horizon)[14.270],
  table.cell(align: center + horizon)[0.911],
  table.cell(align: center + horizon)[0.313],
  table.cell(align: center + horizon)[16.230],
  table.cell(align: center + horizon)[0.937],
  table.cell(align: center + horizon)[0.254],
  table.cell(align: center + horizon)[12.680],
  table.cell(align: center + horizon)[0.931],
  table.cell(align: center + horizon)[0.292],
  table.cell(align: center + horizon)[14.030],
  table.cell(align: left + horizon)[74],
  table.cell(align: center + horizon)[0.802],
  table.cell(align: center + horizon)[0.448],
  table.cell(align: center + horizon)[20.970],
  table.cell(align: center + horizon)[0.827],
  table.cell(align: center + horizon)[0.412],
  table.cell(align: center + horizon)[21.310],
  table.cell(align: center + horizon)[0.868],
  table.cell(align: center + horizon)[0.365],
  table.cell(align: center + horizon)[17.050],
  table.cell(align: center + horizon)[0.800],
  table.cell(align: center + horizon)[0.453],
  table.cell(align: center + horizon)[20.380],
  table.cell(align: left + horizon)[132],
  table.cell(align: center + horizon)[0.714],
  table.cell(align: center + horizon)[0.533],
  table.cell(align: center + horizon)[30.200],
  table.cell(align: center + horizon)[0.816],
  table.cell(align: center + horizon)[0.435],
  table.cell(align: center + horizon)[29.680],
  table.cell(align: center + horizon)[0.865],
  table.cell(align: center + horizon)[0.373],
  table.cell(align: center + horizon)[24.770],
  table.cell(align: center + horizon)[0.775],
  table.cell(align: center + horizon)[0.476],
  table.cell(align: center + horizon)[25.250],
  table.cell(align: left + horizon)[264],
  table.cell(align: center + horizon)[0.677],
  table.cell(align: center + horizon)[0.570],
  table.cell(align: center + horizon)[51.140],
  table.cell(align: center + horizon)[0.769],
  table.cell(align: center + horizon)[0.483],
  table.cell(align: center + horizon)[48.520],
  table.cell(align: center + horizon)[0.854],
  table.cell(align: center + horizon)[0.387],
  table.cell(align: center + horizon)[39.280],
  table.cell(align: center + horizon)[0.745],
  table.cell(align: center + horizon)[0.512],
  table.cell(align: center + horizon)[38.530],
  table.cell(align: left + horizon)[599],
  table.cell(align: center + horizon)[0.645],
  table.cell(align: center + horizon)[0.595],
  table.cell(align: center + horizon)[104.250],
  table.cell(align: center + horizon)[0.754],
  table.cell(align: center + horizon)[0.501],
  table.cell(align: center + horizon)[84.890],
  table.cell(align: center + horizon)[0.803],
  table.cell(align: center + horizon)[0.454],
  table.cell(align: center + horizon)[80.720],
  table.cell(align: center + horizon)[0.721],
  table.cell(align: center + horizon)[0.538],
  table.cell(align: center + horizon)[81.990],
)
}, size: 6.5pt, long: false)

再次,从表 8.12 可以看出,用于近似核的训练集 $(m)$ 越小,预测性能越低,但实现时间越短。然而非常有趣的是,对于该数据集,使用原始品系(599 个品系)的 44%(264 个品系)时获得的近似对于四个响应变量 $("E1", dots, "E4")$ 都相当好。不过,近似线性核(表 8.11)下对完整数据集的近似略优于近似高斯核(表 8.12),但总体而言,高斯核(完整和近似)获得的预测优于线性核(完整和近似)获得的预测。非常重要的一点是,附录 10 中给出的 R 代码可用于重现表 8.12 的结果,只需将近似线性核函数替换为近似高斯核函数。

=== 8.10.1　近似核方法下的扩展预测项

现在用扩展预测项(8.10)说明近似核,它在品系主效应之外还包含环境主效应以及环境与品系之间的互作项。因此,近似方法与单环境情形类似,即 $bold(u)_1 tilde.op N(bold(0), sigma_(u_1)^2 bold(Q)^(u_1))$,其中 $bold(K)_(u_1) approx bold(Q)^(u_1) = bold(Z)_(u 1) (bold(K)_(n, m) bold(K)_(m, m)^(-1) bold(K)_(n, m)^T) bold(Z)_(u 1)^T$;而对于随机互作 $bold(u)_2 tilde.op N(bold(0), sigma_(u_2)^2 bold(Q)^(u_2))$,其中 $bold(K)_(u_2) approx bold(Q)^(u_2) = [bold(Z)_(u 1) (bold(K)_(n, m) bold(K)_(m, m)^(-1) bold(K)_(n, m)^T) bold(Z)_(u 1)^T] compose [bold(Z)_E bold(Z)_E^T]$。

此外,我们分解 $bold(K)_(m, m)^(-1)$,使得模型(8.10)可以近似为

#eqn("8.13")[$ bold(y) = mu upright(bold(1)) + bold(Z)_E bold(beta)_E + bold(P)^(u_1) bold(f) + bold(P)^(u_2) bold(l) + bold(epsilon) \, $]

其中 $bold(P)^(u_1) = bold(Z)_(u 1) bold(P) = bold(Z)_(u 1) bold(K)_(n, m) bold(U) bold(S)^(-1 / 2)$,阶为 $n^(*) times m$,其中 $n^(*) = n_1 + n_2 + dots + n_I$,$bold(f)$ 是 $m times 1$ 向量;$bold(P)^(u_2) = bold(P)^(u_1) : bold(Z)_E$,阶为 $n^(*) times m I$,且向量 $bold(l)$ 的阶为 $m I times 1$;记号 $bold(P)^(u_1) : bold(Z)_E$ 表示设计矩阵 $bold(P)^(u_1)$ 与 $bold(Z)_E$ 之间的互作项。

总之,上述建议的近似方法可以概括为:

#listblock(
  [•], [步骤 1. 假设我们有一个标记矩阵 $bold(X)$,包含无重复的品系,即每一行对应一个不同品系。假设该矩阵含 $L$ 个品系(行)和 $p$ 个标记(列)。此外,需要指出该矩阵按列标准化。],
  [•], [步骤 2. 从训练集 $bold(X)$ 的 $L$ 个品系中随机选择 $m$ 个品系。],
  [•], [步骤 3. 接下来由标记矩阵构造矩阵 $bold(K)_(m, m)$ 和 $bold(K)_(L, m)$:$bold(K)_(m, m) = frac(bold(X)_(m, p) bold(X)'_(m, p), p)$,$bold(K)_(L, m) = frac(bold(X)_(L, p) bold(X)'_(m, p), p)$。],
  [•], [步骤 4. 对 $bold(K)_(m, m)$ 进行特征值分解。],
  [•], [步骤 5. 计算矩阵 $bold(P) = bold(K)_(n, m) bold(U) bold(S)^(-1 / 2)$。],
  [•], [步骤 6. 计算矩阵 $bold(P)^(u_1) = bold(Z)_(u 1) bold(P) = bold(Z)_(u 1) bold(K)_(n, m) bold(U) bold(S)^(-1 / 2)$。],
  [•], [步骤 7. 计算矩阵 $bold(P)^(u_2) = bold(P)^(u_1) : bold(Z)_E$,其中 $:$ 表示设计矩阵 $bold(P)^(u_1)$ 与 $bold(Z)_E$ 之间的互作。],
  [•], [步骤 8. 在 Ridge 回归框架(如 BGLR 或 glmnet)下拟合模型,并对未来数据进行基因组启用的预测。],
)

需要指出的是,扩展预测项的近似核方法要求一些品系在某些环境中被研究,但并非在所有环境中都如此。当环境数较少且品系数较大时,这种扩展近似核方法预计是高效的。

为了说明扩展近似核方法,我们使用 #raw("Data_Toy_EYT"),它包含四个环境、四个性状,每个环境有 40 个观测。这里只使用连续性状(GY)作为响应变量。近似核只使用 40 个品系构建,其中训练集由 $m = 4, 8, 12, 16, 20$ 和 40 个品系组成。现在不是只使用一个核,而是实现五个核(线性、多项式、sigmoid、高斯和指数)。重现表 8.13 结果的 R 代码见附录 11。

#tabx("8.13", [在 Cuevas 等(2020)提出的方法下,五种近似高斯核方法(原文题名如此)以均方误差(MSE)和平均 Pearson 相关(PC)衡量的预测性能], {
table(columns: (0.95fr, 1.37fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: center + horizon)[#text(weight: "bold")[指标]],
    table.cell(align: center + horizon)[#text(weight: "bold")[核]],
    table.cell(align: center + horizon)[#text(weight: "bold")[m = 4]],
    table.cell(align: center + horizon)[#text(weight: "bold")[m = 8]],
    table.cell(align: center + horizon)[#text(weight: "bold")[m = 12]],
    table.cell(align: center + horizon)[#text(weight: "bold")[m = 16]],
    table.cell(align: center + horizon)[#text(weight: "bold")[m = 20]],
    table.cell(align: center + horizon)[#text(weight: "bold")[m = 40]]
  ),
  table.cell(align: center + horizon)[MSE],
  table.cell(align: center + horizon)[线性],
  table.cell(align: center + horizon)[0.306],
  table.cell(align: center + horizon)[0.325],
  table.cell(align: center + horizon)[0.367],
  table.cell(align: center + horizon)[0.329],
  table.cell(align: center + horizon)[0.327],
  table.cell(align: center + horizon)[0.325],
  table.cell(align: center + horizon)[PC],
  table.cell(align: center + horizon)[线性],
  table.cell(align: center + horizon)[0.939],
  table.cell(align: center + horizon)[0.936],
  table.cell(align: center + horizon)[0.926],
  table.cell(align: center + horizon)[0.935],
  table.cell(align: center + horizon)[0.935],
  table.cell(align: center + horizon)[0.936],
  table.cell(align: center + horizon)[时间],
  table.cell(align: center + horizon)[线性],
  table.cell(align: center + horizon)[12.300],
  table.cell(align: center + horizon)[17.780],
  table.cell(align: center + horizon)[17.090],
  table.cell(align: center + horizon)[17.340],
  table.cell(align: center + horizon)[19.330],
  table.cell(align: center + horizon)[27.240],
  table.cell(align: center + horizon)[MSE],
  table.cell(align: center + horizon)[多项式],
  table.cell(align: center + horizon)[0.330],
  table.cell(align: center + horizon)[0.343],
  table.cell(align: center + horizon)[0.356],
  table.cell(align: center + horizon)[0.308],
  table.cell(align: center + horizon)[0.325],
  table.cell(align: center + horizon)[0.342],
  table.cell(align: center + horizon)[PC],
  table.cell(align: center + horizon)[多项式],
  table.cell(align: center + horizon)[0.934],
  table.cell(align: center + horizon)[0.931],
  table.cell(align: center + horizon)[0.927],
  table.cell(align: center + horizon)[0.939],
  table.cell(align: center + horizon)[0.935],
  table.cell(align: center + horizon)[0.933],
  table.cell(align: center + horizon)[时间],
  table.cell(align: center + horizon)[多项式],
  table.cell(align: center + horizon)[17.000],
  table.cell(align: center + horizon)[17.030],
  table.cell(align: center + horizon)[18.280],
  table.cell(align: center + horizon)[20.470],
  table.cell(align: center + horizon)[21.180],
  table.cell(align: center + horizon)[25.750],
  table.cell(align: center + horizon)[MSE],
  table.cell(align: center + horizon)[Sigmoid],
  table.cell(align: center + horizon)[0.383],
  table.cell(align: center + horizon)[0.295],
  table.cell(align: center + horizon)[0.335],
  table.cell(align: center + horizon)[0.314],
  table.cell(align: center + horizon)[0.328],
  table.cell(align: center + horizon)[0.324],
  table.cell(align: center + horizon)[PC],
  table.cell(align: center + horizon)[Sigmoid],
  table.cell(align: center + horizon)[0.923],
  table.cell(align: center + horizon)[0.941],
  table.cell(align: center + horizon)[0.934],
  table.cell(align: center + horizon)[0.937],
  table.cell(align: center + horizon)[0.935],
  table.cell(align: center + horizon)[0.936],
  table.cell(align: center + horizon)[时间],
  table.cell(align: center + horizon)[Sigmoid],
  table.cell(align: center + horizon)[19.400],
  table.cell(align: center + horizon)[18.550],
  table.cell(align: center + horizon)[17.170],
  table.cell(align: center + horizon)[19.770],
  table.cell(align: center + horizon)[20.450],
  table.cell(align: center + horizon)[23.550],
  table.cell(align: center + horizon)[MSE],
  table.cell(align: center + horizon)[高斯],
  table.cell(align: center + horizon)[0.325],
  table.cell(align: center + horizon)[0.337],
  table.cell(align: center + horizon)[0.351],
  table.cell(align: center + horizon)[0.335],
  table.cell(align: center + horizon)[0.331],
  table.cell(align: center + horizon)[0.340],
  table.cell(align: center + horizon)[PC],
  table.cell(align: center + horizon)[高斯],
  table.cell(align: center + horizon)[0.936],
  table.cell(align: center + horizon)[0.932],
  table.cell(align: center + horizon)[0.929],
  table.cell(align: center + horizon)[0.934],
  table.cell(align: center + horizon)[0.935],
  table.cell(align: center + horizon)[0.933],
  table.cell(align: center + horizon)[时间],
  table.cell(align: center + horizon)[高斯],
  table.cell(align: center + horizon)[18.530],
  table.cell(align: center + horizon)[19.300],
  table.cell(align: center + horizon)[20.090],
  table.cell(align: center + horizon)[18.730],
  table.cell(align: center + horizon)[22.360],
  table.cell(align: center + horizon)[30.630],
  table.cell(align: center + horizon)[MSE],
  table.cell(align: center + horizon)[指数],
  table.cell(align: center + horizon)[0.333],
  table.cell(align: center + horizon)[0.320],
  table.cell(align: center + horizon)[0.339],
  table.cell(align: center + horizon)[0.381],
  table.cell(align: center + horizon)[0.363],
  table.cell(align: center + horizon)[0.348],
  table.cell(align: center + horizon)[PC],
  table.cell(align: center + horizon)[指数],
  table.cell(align: center + horizon)[0.932],
  table.cell(align: center + horizon)[0.936],
  table.cell(align: center + horizon)[0.932],
  table.cell(align: center + horizon)[0.924],
  table.cell(align: center + horizon)[0.927],
  table.cell(align: center + horizon)[0.932],
  table.cell(align: center + horizon)[时间],
  table.cell(align: center + horizon)[指数],
  table.cell(align: center + horizon)[17.220],
  table.cell(align: center + horizon)[18.860],
  table.cell(align: center + horizon)[20.090],
  table.cell(align: center + horizon)[21.730],
  table.cell(align: center + horizon)[19.200],
  table.cell(align: center + horizon)[24.970],
)
}, size: 7.1pt, long: false)

从表 8.13 可以看出,使用不同核的预测性能存在差异。然而,即使 $m = 4$,近似核也常常优于精确核 $(m = 40)$ 的预测性能,这意味着当品系即使在小样本量 $m$ 下也高度相关时,近似核就足以获得良好的预测性能。但使用小于总品系数 $n$ 的样本量 $m$ 所节省的时间显著减少了实现时间;当品系数非常大时,这种实现时间的节省更为重要,正如 Cuevas 等(2020)所述。

== 8.11　结语

在基因组预测背景下,可以说基因型和表型可能以定量遗传学中标准的线性加性模型不能很好地处理的功能形式相联系。因此,开发能够从所有可用分子信息预测表型值并且能够捕获复杂遗传网络架构的统计机器学习模型非常重要。核岭回归方法是为这一目的提出的非参数预测模型。其本质是创建一个基于空间距离的关系矩阵,称为核(Morota et al. 2013)。因此,已经开发了许多核函数来捕获复杂的非线性模式,它们在预测性能方面常常优于常规线性回归模型。

核技巧允许通过用核函数替换线性算法的自变量(预测变量)来构建任何线性算法的非线性版本,从而赋予它们更大的优势。

#listblock(
  [1.], [(1.) 核被解释为高维空间中的标量积。],
  [2.], [(2.) 有些核具有很大的通用性,并且可以构建复合核;有些可以用闭式形式计算,而另一些需要迭代过程。],
  [3.], [(3.) 维数增加会提高复杂度,并随之增加过拟合风险。],
  [4.], [(4.) 核方法是通过正则化控制复杂度的最小二乘方法算法的替代方案。],
  [5.], [(5.) 与最小二乘方法一样,核方法保证存在性和唯一性。],
  [6.], [(6.) 利用核技巧可以制作非线性版本,获得具有很大表达能力的统计机器,但仍带有训练控制。],
  [7.], [(7.) 核统计机器学习方法为大规模高维基因组数据处理提供了有前景的工具。],
  [8.], [(8.) 核方法也可以从回归角度看待,并可与用于基因优先级排序、预测和数据融合的经典方法相结合。],
  [9.], [(9.) 核方法允许进一步提高常规机器学习方法的可扩展性,以及处理异质输入的通用性。],
  [10.], [(10.) 核方法显著灵活且优雅,因为它们是植物育种中常用的大多数线性混合模型的底层预测原理,也是分类问题空间分析中使用的其他模型的底层原理。],
  [11.], [(11.) 核方法利用复杂度来提高预测精度,但对增进对复杂性的理解帮助不大。],
  [12.], [(12.) 基于数据压缩思想的核对于处理非常大的数据集非常有前景,但需要软件,也需要更多研究来开发新方法和改进现有方法。],
)

=== 附录 1

用于手动实施九个核(线性、多项式、sigmoid、Gaussian、指数、AK1、AK2、AK3 和 AK4)的 R 代码,响应变量为连续变量;结果见表 8.1。

```
rm(list=ls(all=TRUE))
library(plyr)
library(tidyr)
library(dplyr)
library(glmnet)
library(BGLR)
data(wheat) #Loads the wheat data set
y=wheat.Y
dim(y)
head(y)
XF=scale(wheat.X)
dim(XL)
head(XF[,1:5])
########Linear Kernel############
K.linear=function(x1, x2=x1,gamma=1) {gamma*(as.matrix(x1)%*%t(as.matrix(x2))) }
K.lin=K.linear(x1=XF,x2=XF,gamma=1/ncol(XF))
dim(K.lin)
X.lin=t(chol(K.lin))
########Polynomial Kernel############
K.polynomial=function(x1, x2=x1, gamma=1, b=0, p=3){
 (gamma*(as.matrix(x1)%*%t(x2))+b)^p}
K.poly=K.polynomial(x1=XF,x2=XF,gamma=1/ncol(XF))
dim(K.poly)
X.poly=t(chol(K.poly))
########Sigmoid Kernel############
K.sigmoid=function(x1,x2=x1, gamma=1/ncol(XF), b=0)
{ tanh(gamma*(as.matrix(x1)%*%t(x2))+b) }
K.sig=K.sigmoid(x1=XF,x2=XF)
dim(K.sig)
ei=eigen(K.sig)
pos_neg=which(ei$values<0)
Eigenv=ei$value
Eigenv[pos_neg]=0
Eigenv
X.sig=ei$vectors%*%diag(sqrt(Eigenv))%*%t(ei$vectors)
########Radial Kernel############
l2norm=function(x){sqrt(sum(x^2))}
K.radial=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j])^2)))}
K.rad=K.radial(x1=XF,x2=XF, gamma=1/ncol(XF))
dim(K.rad)
X.rad=t(chol(K.rad))
########Exponential Kernel############
K.exponential=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j]))))}
K.exp=K.exponential(x1=XF,x2=XF, gamma=1/ncol(XF))
dim(K.exp)
X.exp=t(chol(K.exp))
############Arc-cosine kernel with L=1#######
K.AC1<-function(X){
 n<-nrow(X)
 cosalfa<-cor(t(X))
 angulo<-acos(cosalfa)
 mag<-sqrt(apply(X,1,function(x) crossprod(x)))
 sxy<-tcrossprod(mag)
 GC1<-(1/pi)*sxy*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cosalfa)
 GC1<-GC1/median(GC1)
 colnames(GC1)<-rownames(X)
 rownames(GC1)<-rownames(X)
 return(GC1)
}
####Arc-cosine kernel with L>1########
AK1<-K.AC1(XF)
X.AK1=t(chol(AK1))
K.AC.L<-function(GC,nl){
 n<-nrow(GC)
 GC1<-GC
 for ( l in 1:nl){
 Aux<-tcrossprod(diag(GC))
 cosalfa<-GC*(Aux^(-1/2))
 cosa<-as.vector(cosalfa)
 cosa[which(cosalfa>1)]<-1
 angulo<-acos(cosa)
 angulo<-matrix(angulo,n,n)
 GC<-(1/pi)*(Aux^(1/2))*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cos(angulo))
 }
 GC<-GC/median(GC)
 rownames(GC)<-rownames(GC1)
 colnames(GC)<-colnames(GC1)
 return(GC)
}
AK1=AK1
AK2<-K.AC.L(GC=AK1,nl=2)
X.AK2=t(chol(AK2))
AK3<-K.AC.L(GC=AK1,nl=3)
X.AK3=t(chol(AK3))
AK4<-K.AC.L(GC=AK1,nl=4)
.AK4=t(chol(AK4))
###########Cholesky of each kernel#######
X_ker=list(X.lin=X.lin, X.poly=X.poly,X.sig=X.sig,X.rad=X.rad,X.exp=X.exp,X.AK1=X.AK1,
  X.AK2=X.AK2,X.AK3=X.AK3,X.AK4=X.AK4)
kernel.name=c("Linear","Polynomial","Sigmoid","Gaussian","Exponential", "AK1", "AK2","AK3","AK4")
#####K-fold cross-validation
n=nrow(XF)
No.folds=10
set.seed(10)
Grpv= findInterval(cut(sample(1:n,n),breaks=No.folds),1:n)
Y=y
Env_name=colnames(y)
rownames(Y)=1:n
Pred_all_kelnels<-data.frame()
for (t in 1:4){
y2=Y[,t]
results<-c() #save cross-validation results
for (k in 1:9){
MSE_Part=c()
for(r in 1:No.folds) {
#r=1
Xstar=X_ker[[k]]
rownames(Xstar)=1:n
X2=Xstar
actual_CV=r
y1=y2
positionTST=which(Grpv==r)
y_tr = y1[-positionTST] ; X_tr = X2[-positionTST,];
y_tst = y1[positionTST]; X_tst = X2[positionTST,]
A_RR = cv.glmnet(X_tr,y_tr,family='gaussian',
  alpha=0,type.measure='mse')
ypred= as.numeric(predict(A_RR,newx=X_tst,s='lambda.min',type='class'))
Predicted=ypred
Observed=as.numeric(y_tst)
MSE=mean((Predicted-Observed)^2)
MSE_Part=c(MSE_Part,MSE)
}
MSE_Part
mean(MSE_Part)
results=c(results,mean(MSE_Part))
}
results1=t(results)
colnames(results1)=kernel.name
Pred_all_kelnels=rbind(Pred_all_kelnels,data.frame(Env=Env_name[t],results1))
}
Pred_all_kelnels
write.csv(Pred_all_kelnels, file ="Kernel_Example_8.1v2.csv")
```

=== 附录 2

用于手动实施九个核(线性、多项式、sigmoid、Gaussian、指数、AK1、AK2、AK3 和 AK4)的 R 代码,响应变量为二分类变量;结果见表 8.2。

```
rm(list=ls(all=TRUE))
library(plyr)
library(tidyr)
library(dplyr)
library(glmnet)
load("Data_Toy_EYT.RData")
ls()
Pheno=Pheno_Toy_EYT
dim(G_Toy_EYT)
XF=t(chol(G_Toy_EYT))
dim(XF)
head(XF[,1:5])
########Linear Kernel############
K.linear=function(x1, x2=x1,gamma=1) {gamma*(as.matrix(x1)%*%t(as.matrix(x2))) }
K.lin=K.linear(x1=XF,x2=XF,gamma=1/ncol(XF))
dim(K.lin)
X.lin=t(chol(K.lin))
########Polynomial Kernel############
K.polynomial=function(x1, x2=x1, gamma=1, b=0, p=3){
 (gamma*(as.matrix(x1)%*%t(x2))+b)^p}
K.poly=K.polynomial(x1=XF,x2=XF,gamma=1/ncol(XF))
dim(K.poly)
X.poly=t(chol(K.poly))
########Sigmoid Kernel############
K.sigmoid=function(x1,x2=x1, gamma=1/ncol(XF), b=0)
{ tanh(gamma*(as.matrix(x1)%*%t(x2))+b) }
K.sig=K.sigmoid(x1=XF,x2=XF, gamma=1/1*ncol(XF))
dim(K.sig)
ei=eigen(K.sig)
pos_neg=which(ei$values<0)
Eigenv=ei$value
Eigenv[pos_neg]=0
Eigenv
X.sig=ei$vectors%*%diag(sqrt(Eigenv))%*%t(ei$vectors)
########Radial Kernel############
l2norm=function(x){sqrt(sum(x^2))}
K.radial=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j])^2)))}
K.rad=K.radial(x1=XF,x2=XF, gamma=1/ncol(XF))
dim(K.rad)
X.rad=t(chol(K.rad))
########Exponential Kernel############
K.exponential=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j]))))}
K.exp=K.exponential(x1=XF,x2=XF, gamma=1/ncol(XF))
dim(K.exp)
X.exp=t(chol(K.exp))
############Arc-cosine kernel with L=1#######
K.AC1<-function(X){
 n<-nrow(X)
 cosalfa<-cor(t(X))
 angulo<-acos(cosalfa)
 mag<-sqrt(apply(X,1,function(x) crossprod(x)))
 sxy<-tcrossprod(mag)
 GC1<-(1/pi)*sxy*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cosalfa)
 GC1<-GC1/median(GC1)
 colnames(GC1)<-rownames(X)
 rownames(GC1)<-rownames(X)
 return(GC1)
}
####Arc-cosine kernel with L>1########
AK1<-K.AC1(XF)
X.AK1=t(chol(AK1))
K.AC.L<-function(GC,nl){
 n<-nrow(GC)
 GC1<-GC
 for ( l in 1:nl){
 Aux<-tcrossprod(diag(GC))
 cosalfa<-GC*(Aux^(-1/2))
 cosa<-as.vector(cosalfa)
 cosa[which(cosalfa>1)]<-1
 angulo<-acos(cosa)
 angulo<-matrix(angulo,n,n)
 GC<-(1/pi)*(Aux^(1/2))*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cos(angulo))
 }
 GC<-GC/median(GC)
 rownames(GC)<-rownames(GC1)
 colnames(GC)<-colnames(GC1)
 return(GC)
}
AK1=AK1
AK2<-K.AC.L(GC=AK1,nl=2)
X.AK2=t(chol(AK2))
AK3<-K.AC.L(GC=AK1,nl=3)
X.AK3=t(chol(AK3))
AK4<-K.AC.L(GC=AK1,nl=4)
X.AK4=t(chol(AK4))
########Design matrices###
ZE=model.matrix(~0+as.factor(Pheno$Env))
ZL=model.matrix(~0+as.factor(Pheno$GID))
cbind(colnames(ZL), colnames(G_Toy_EYT))
###########Cholesky of each kernel#######
X_ker=list(X.lin=cbind(ZE,ZL%*%X.lin), X.poly=cbind(ZE,ZL%*%X.poly),X.sig=cbind(ZE,
  ZL%*%X.sig),X.rad=cbind(ZE,ZL%*%X.rad),X.exp=cbind(ZE,ZL%*%X.exp),X.AK1=cbind(ZE,
  ZL%*%X.AK1), X.AK2=cbind(ZE,ZL%*%X.AK2),X.AK3=cbind(ZE,ZL%*%X.AK3),X.AK4=cbind(ZE,
  ZL%*%X.AK4))
kernel.name=c("Linear","Polynomial","Sigmoid","Gaussian","Exponential", "AK1", "AK2","AK3","AK4")
#####K-fold cross-validation
n=nrow(Pheno)
No.folds=10
set.seed(10)
Grpv= findInterval(cut(sample(1:n,n),breaks=No.folds),1:n)
########Response variable#################################
y2=Pheno$Height
results<-data.frame() #save cross-validation results
for(r in 1:No.folds) {
y1=y2
positionTST=which(Grpv==r)
PCCC_Part=c()
for (k in 1:9){
Xstar=X_ker[[k]]
rownames(Xstar)=1:n
X2=Xstar
y_tr = y1[-positionTST] ; X_tr = X2[-positionTST,];
y_tst = y1[positionTST]; X_tst = X2[positionTST,]
A_RR = cv.glmnet(X_tr,y_tr,family='binomial',
  alpha=0,type.measure='class')
ypred= as.numeric(predict(A_RR,newx=X_tst,s='lambda.min',type='class'))
Predicted=ypred
Observed=as.numeric(y_tst)
PCCC=1-mean(Predicted!=Observed)
PCCC_Part=c(PCCC_Part,PCCC)
}
names(PCCC_Part)=kernel.name
results=rbind(results,data.frame(fold=r,t(PCCC_Part)))
}
results
apply(results[,-1],2,mean)
write.csv(results, file ="Kernel_Binary_Example_Table_8.2.csv")
```

=== 附录 3

用于在 rrBLUP 中实施三个默认核(线性、Gaussian 和指数)的 R 代码,结果见表 8.4。

```
library(rrBLUP) #load rrBLUP
library(BGLR) #load BLR
data(wheat) #load wheat data
X=wheat.X
dim(X)
X <- 2*X-1 #recode genotypes
X=scale(X)
t=4
y <-wheat.Y[,t] #yields from E1
yy=y
MSE=function(yobserved,ypredicted){
 MSE=mean((yobserved-ypredicted)^2)
}
n_records=nrow(X)
n_folds=10
set.seed(10)
sets <- findInterval(cut(sample(1:n_records, n_records),
  breaks=n_folds), 1:n_records)
results=data.frame()
for (i in 1:n_folds){
# i=1
trn <- which(sets!=i)
tst <- which(sets==i)
ans.RR<-kinship.BLUP(y=y[trn],
 G.train=X[trn,],G.pred=X[tst,])
#accuracy with RR
Cor_RR=cor(ans.RR$g.pred,yy[tst])
MSE_RR=MSE(ans.RR$g.pred,yy[tst])
ans.GAUSS<-kinship.BLUP(y=y[trn],
 G.train=X[trn,],G.pred=X[tst,],
 K.method="GAUSS")
#accuracy with GAUSS
Cor_GAUSS=cor(ans.GAUSS$g.pred,yy[tst])
MSE_GAUSS=MSE(ans.GAUSS$g.pred,yy[tst])
ans.EXP<-kinship.BLUP(y=y[trn],
 G.train=X[trn,],G.pred=X[tst,],
 K.method="EXP")
#accuracy with EXponential
Cor_EXP=cor(ans.EXP$g.pred,yy[tst])
MSE_EXP=MSE(ans.EXP$g.pred,yy[tst])
results=rbind(results,data.frame(Fold=i, MSE_RR=MSE_RR, MSE_GAUSS=MSE_GAUSS, MSE_EXP=MSE_EXP,Cor_RR=Cor_RR, Cor_GAUSS=Cor_GAUSS, Cor_EXP=Cor_EXP))
}
results
write.csv(results,file="Kernel_Mixed_Example_Table_8.4.csv")
```

=== 附录 4

用于手动实施九个核(线性、多项式、sigmoid、Gaussian、指数、AK1、AK2、AK3 和 AK4)的 R 代码;结果见表 8.5。

```
library(rrBLUP) #load rrBLUP
library(BGLR) #load BLR
data(wheat) #load wheat data
X=wheat.X
dim(X)
X <- 2*X-1 #recode genotypes
XF=scale(wheat.X)
dim(XF)
head(XF[,1:5])
########Linear Kernel############
K.linear=function(x1, x2=x1,gamma=1) {gamma*(as.matrix(x1)%*%t(as.matrix(x2))) }
K.lin=K.linear(x1=XF,x2=XF,gamma=1/ncol(XF))
dim(K.lin)
########Polynomial Kernel############
K.polynomial=function(x1, x2=x1, gamma=1, b=0, p=3){
 (gamma*(as.matrix(x1)%*%t(x2))+b)^p}
K.poly=K.polynomial(x1=XF,x2=XF,gamma=1/ncol(XF))
dim(K.poly)
########Sigmoid Kernel############
K.sigmoid=function(x1,x2=x1, gamma=1/ncol(XF), b=0)
{ tanh(gamma*(as.matrix(x1)%*%t(x2))+b) }
K.sig=K.sigmoid(x1=XF,x2=XF)
ei=eigen(K.sig)
pos_neg=which(ei$values<0)
Eigenv=ei$value
Eigenv[pos_neg]=0
Eigenv
K.sig=ei$vectors%*%diag((Eigenv))%*%t(ei$vectors)
########Radial Kernel############
l2norm=function(x){sqrt(sum(x^2))}
K.radial=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j])^2)))}
K.rad=K.radial(x1=XF,x2=XF, gamma=1/ncol(XF))
dim(K.rad)
########Exponential Kernel############
K.exponential=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j]))))}
K.exp=K.exponential(x1=XF,x2=XF, gamma=1/ncol(XF))
dim(K.exp)
############Arc-cosine kernel with L=1#######
K.AC1<-function(X){
 n<-nrow(X)
 cosalfa<-cor(t(X))
 angulo<-acos(cosalfa)
 mag<-sqrt(apply(X,1,function(x) crossprod(x)))
 sxy<-tcrossprod(mag)
 GC1<-(1/pi)*sxy*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cosalfa)
 GC1<-GC1/median(GC1)
 colnames(GC1)<-rownames(X)
 rownames(GC1)<-rownames(X)
 return(GC1)
}
####Arc-cosine kernel with L>1########
AK1<-K.AC1(XF)
K.AC.L<-function(GC,nl){
 n<-nrow(GC)
 GC1<-GC
 for ( l in 1:nl){
 Aux<-tcrossprod(diag(GC))
 cosalfa<-GC*(Aux^(-1/2))
 cosa<-as.vector(cosalfa)
 cosa[which(cosalfa>1)]<-1
 angulo<-acos(cosa)
 angulo<-matrix(angulo,n,n)
 GC<-(1/pi)*(Aux^(1/2))*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cos(angulo))
 }
 GC<-GC/median(GC)
 rownames(GC)<-rownames(GC1)
 colnames(GC)<-colnames(GC1)
 return(GC)
}
AK1=AK1
AK2<-K.AC.L(GC=AK1,nl=2)
AK3<-K.AC.L(GC=AK1,nl=3)
AK4<-K.AC.L(GC=AK1,nl=4)
###########Cholesky of each kernel#######
K_ker=list(K.lin=K.lin, K.poly=K.poly,K.sig=K.sig,K.rad=K.rad,K.exp=K.exp,K.AK1=AK1, K.AK2=AK2,K.AK3=AK3,K.AK4=AK4)
kernel.name=c("Linear","Polynomial","Sigmoid","Gaussian","Exponential", "AK1", "AK2","AK3","AK4")
#####K-fold cross-validation
n=nrow(XF)
No.folds=10
set.seed(10)
Grpv= findInterval(cut(sample(1:n,n),breaks=No.folds),1:n)
Env_name=colnames(wheat.Y)
t=4
 y2=wheat.Y[,t]
 results_ker=data.frame() #save cross-validation results
 for (k in 1:9){
 Kstar=K_ker[[k]]
 rownames(Kstar)=1:n
 results=data.frame()
 for(r in 1:No.folds) {
 y1=y2
 positionTST=which(Grpv==r)
 y1[positionTST]=NA
 I=diag(n)
 fit_Mix <- mixed.solve(y=y1,Z=I,K=Kstar)
 Pred_y=c(fit_Mix$beta)*rep(1,nrow(Kstar))+c(fit_Mix$u)
 MSE=mean((Pred_y[positionTST]-y2[positionTST])^2)
 results=rbind(results,data.frame(MSE=MSE))
 }
 results
 results_ker=rbind(results_ker,data.frame(Kernel=kernel.name[k],t(results)))
 }
 results_ker
 colnames(results_ker)=c("Kernel", "1","2","3","4","5","6","7","8","9","10")
 results_ker
write.csv(results_ker, file ="Example_Mixed_Table_8.5.csv")
```

=== 附录 5

用于调优反余弦核中隐藏层数量的 R 代码(图 8.2)。

```
library(rrBLUP) #load rrBLUP
library(BGLR) #load BLR
data(wheat) #load wheat data
X=wheat.X
dim(X)
X <- 2*X-1 #recode genotypes
XF=scale(wheat.X)
rownames(XF)=1:599
dim(XF)
head(XF[,1:5])
############Arc-cosine kernel with L=1#######
K.AC1<-function(X){
 n<-nrow(X)
 cosalfa<-cor(t(X))
 angulo<-acos(cosalfa)
 mag<-sqrt(apply(X,1,function(x) crossprod(x)))
 sxy<-tcrossprod(mag)
 GC1<-(1/pi)*sxy*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cosalfa)
 GC1<-GC1/median(GC1)
 colnames(GC1)<-rownames(X)
 rownames(GC1)<-rownames(X)
 return(GC1)
}
####Arc-cosine kernel with L>1########
AK1<-K.AC1(XF)
K.AC.L<-function(GC,nl){
 n<-nrow(GC)
 GC1<-GC
 for ( l in 1:nl){
 Aux<-tcrossprod(diag(GC))
 cosalfa<-GC*(Aux^(-1/2))
 cosa<-as.vector(cosalfa)
 cosa[which(cosalfa>1)]<-1
 angulo<-acos(cosa)
 angulo<-matrix(angulo,n,n)
 GC<-(1/pi)*(Aux^(1/2))*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cos(angulo))
 }
 GC<-GC/median(GC)
 rownames(GC)<-rownames(GC1)
 colnames(GC)<-colnames(GC1)
 return(GC)
}
AK1=AK1
AK2<-K.AC.L(GC=AK1,nl=2)
dim(AK2)
#####K-fold cross-validation
n=nrow(XF)
No.folds=4
set.seed(10)
Grpv= findInterval(cut(sample(1:n,n),breaks=No.folds),1:n)
Env_name=colnames(wheat.Y)
t=4
rownames(wheat.Y)=1:599
y2=wheat.Y[,t]
results=data.frame()
for(r in 1:No.folds) {
# r=4
 y1=y2
 positionTST=which(Grpv==r)
 positionTRN=which(Grpv!=r)
 n_inner=length(positionTRN)
 ICV= findInterval(cut(sample(1:length(positionTRN),n_inner),breaks=No.folds),1:n_inner)
Lvec=1:10
Ave_MSE_L=c()
for (L in 1:length(Lvec)){
 results_Inner=c()
for (j in 1:No.folds){
 y1_trn=y1[positionTRN]
 y1_trnI=y1_trn
 AKL<-K.AC.L(GC=AK1,nl=L)
 Kstar_inner=AKL[positionTRN,positionTRN]
 pos_TST=which(ICV==j)
 y1_trnI[pos_TST]=NA
 length(y1_trn)
 I=diag(length(y1_trn))
 fit_MixI <- mixed.solve(y=y1_trnI,Z=I,K=Kstar_inner)
 Pred_yI=c(fit_MixI$beta)*rep(1,nrow(Kstar_inner))+c(fit_MixI$u)
 MSE_Inner=mean((Pred_yI[pos_TST]-y1_trn[pos_TST])^2)
 results_Inner=c(results_Inner,MSE_Inner)
 }
MSE_L=mean(results_Inner)
MSE_L
Ave_MSE_L=c(Ave_MSE_L,MSE_L)
opt_mse=which.min(Ave_MSE_L)
L_opt=Lvec[opt_mse]
}
AKL_opt<-K.AC.L(GC=AK1,nl=L_opt )
Kstar=AKL_opt
y1[positionTST]=NA
I=diag(n)
 fit_Mix <- mixed.solve(y=y1,Z=I,K=Kstar)
 Pred_y=c(fit_Mix$beta)*rep(1,nrow(Kstar))+c(fit_Mix$u)
 MSE=mean((Pred_y[positionTST]-y2[positionTST])^2)
 results=rbind(results,data.frame(MSE=MSE))}
 results
apply(results,2,mean)
par(mar=c(4,6,6,4))
plot(1:10,Ave_MSE_L, ylab="Mean Square Error",xlab="Number of hidden layers",lwd=12, cex.axis =1.5, cex.lab = 2)
```

=== 附录 6

用于在贝叶斯核 BLUP 方法下、预测变量仅含基因型效应时实施九个核的 R 代码(表 8.6)。

```
rm(list=ls())
library(BGLR)
load('dat_ls_E1.RData',verbose=TRUE)
#Phenotypic data
dat_F = dat_ls$dat_F
head(dat_F)
#Marker data
dat_M = dat_ls$dat_M
dim(dat_M)
dat_F = transform(dat_F, GID = as.character(GID))
head(dat_F,5)
dim(dat_F)
#Matrix design of markers
Pos = match(dat_F$GID,row.names(dat_M))
XM = dat_M[Pos,]
XM = scale(XM)
dim(XM)
n = dim(dat_F)[1]
y = dat_F$y
#10 random partitions
K = 10
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
Tab = data.frame(PT = 1:K,MSEP = NA)
set.seed(1)
#GBLUP=Linear kernel
dat_M = scale(dat_M)
G = tcrossprod(dat_M)/dim(dat_M)[2]
dim(G)
#Matrix design of GIDs
Z = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
Ga = Z%*%G%*%t(Z)
ETA_GB = list(list(model='RKHS',K = Ga))
#Tab = data.frame(PT = 1:K,MSEP = NA)
set.seed(1)
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_GB,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_GB[k] = mean((y[Pos_tst]-yp_ts)^2)
}
mean(Tab$MSEP_GB)
sd(Tab$MSEP_GB)
########Polynomial Kernel############
K.polynomial=function(x1, x2=x1, gamma=1, b=0, p=3){
 (gamma*(as.matrix(x1)%*%t(x2))+b)^p}
K.poly=K.polynomial(x1=dat_M,x2=dat_M,gamma=1/ncol(dat_M))
dim(K.poly)
K.poly.Exp= Z%*%K.poly%*%t(Z)
ETA_K.poly = list(list(model='RKHS',K=K.poly.Exp))
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K.poly,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_Poly[k] = mean((y[Pos_tst]-yp_ts)^2)
}
mean(Tab$MSEP_Poly)
sd(Tab$MSEP_Poly)
cor(y[Pos_tst],yp_ts)
plot(y[Pos_tst],yp_ts);abline(a=0,b=1)
########Sigmoid Kernel############
K.sigmoid=function(x1,x2=x1, gamma=1, b=0)
{ tanh(gamma*(as.matrix(x1)%*%t(x2))+b) }
K.sig=K.sigmoid(x1=dat_M,x2=dat_M,gamma=1/ncol(dat_M))
#K.sig=K.sig+diag(599)*0.1
K.sig.Exp= Z%*%K.sig%*%t(Z)
ETA_K.sig = list(list(model='RKHS',K=K.sig.Exp))
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K.sig,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_sig[k] = mean((y[Pos_tst]-yp_ts)^2)
}
mean(Tab$MSEP_sig)
sd(Tab$MSEP_sig)
cor(y[Pos_tst],yp_ts)
plot(y[Pos_tst],yp_ts);abline(a=0,b=1)
########Gaussian or Radial Kernel############
l2norm=function(x){sqrt(sum(x^2))}
K.radial=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j])^2)))}
K.rad=K.radial(x1=dat_M,x2=dat_M, gamma=1/ncol(dat_M))
dim(K.rad)
K.Gauss.Exp= Z%*%K.rad%*%t(Z)
ETA_K.Gauss = list(list(model='RKHS',K=K.Gauss.Exp))
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K.Gauss,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_Gauss[k] = mean((y[Pos_tst]-yp_ts)^2)
}
mean(Tab$MSEP_Gauss)
sd(Tab$MSEP_Gauss)
cor(y[Pos_tst],yp_ts)
plot(y[Pos_tst],yp_ts);abline(a=0,b=1)
########Exponential Kernel############
K.exponential=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j]))))}
K.exp=K.exponential(x1=dat_M,x2=dat_M, gamma=1/ncol(dat_M))
dim(K.exp)
K.Expo.Exp= Z%*%K.exp%*%t(Z)
ETA_K.Expo = list(list(model='RKHS',K=K.Expo.Exp))
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K.Expo,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_Expo[k] = mean((y[Pos_tst]-yp_ts)^2)
}
mean(Tab$MSEP_Expo)
sd(Tab$MSEP_Expo)
cor(y[Pos_tst],yp_ts)
plot(y[Pos_tst],yp_ts);abline(a=0,b=1)
############Arc-cosine kernel with deep=1#######
K.AK1<-function(X){
 n<-nrow(X)
 cosalfa<-cor(t(X))
 angulo<-acos(cosalfa)
 mag<-sqrt(apply(X,1,function(x) crossprod(x)))
 sxy<-tcrossprod(mag)
 GC1<-(1/pi)*sxy*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cosalfa)
 GC1<-GC1/median(GC1)
 colnames(GC1)<-rownames(X)
 rownames(GC1)<-rownames(X)
 return(GC1)
}
AK1<-K.AK1(dat_M)
K.AK1.Exp= Z%*%AK1%*%t(Z)
ETA_K.AK1 = list(list(model='RKHS',K=K.AK1.Exp))
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K.AK1,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_AK1[k] = mean((y[Pos_tst]-yp_ts)^2)
}
mean(Tab$MSEP_AK1)
sd(Tab$MSEP_AK1)
cor(y[Pos_tst],yp_ts)
plot(y[Pos_tst],yp_ts);abline(a=0,b=1)
####Arc-cosine kernel with deep=2#####
AK_L<-function(GC,nl){
 n<-nrow(GC)
 GC1<-GC
 for ( l in 1:nl){
 Aux<-tcrossprod(diag(GC))
 cosalfa<-GC*(Aux^(-1/2))
 cosa<-as.vector(cosalfa)
 cosa[which(cosalfa>1)]<-1
 angulo<-acos(cosa)
 angulo<-matrix(angulo,n,n)
 GC<-(1/pi)*(Aux^(1/2))*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cos(angulo))
 }
 GC<-GC/median(GC)
 rownames(GC)<-rownames(GC1)
 colnames(GC)<-colnames(GC1)
 return(GC)
}
AK2<-AK_L(GC=AK1,nl=2)
K.AK2.Exp= Z%*%AK2%*%t(Z)
ETA_K.AK2 = list(list(model='RKHS',K=K.AK2.Exp))
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K.AK2,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_AK2[k] = mean((y[Pos_tst]-yp_ts)^2)
}
mean(Tab$MSEP_AK2)
sd(Tab$MSEP_AK2)
cor(y[Pos_tst],yp_ts)
plot(y[Pos_tst],yp_ts);abline(a=0,b=1)
#######Arc-cosine kernel with deep=3
AK3<-AK_L(GC=AK1,nl=3)
K.AK3.Exp= Z%*%AK3%*%t(Z)
ETA_K.AK3 = list(list(model='RKHS',K=K.AK3.Exp))
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K.AK3,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_AK3[k] = mean((y[Pos_tst]-yp_ts)^2)
}
mean(Tab$MSEP_AK3)
sd(Tab$MSEP_AK3)
cor(y[Pos_tst],yp_ts)
plot(y[Pos_tst],yp_ts);abline(a=0,b=1)
#######Arc-cosine kernel with deep=4
AK4<-AK_L(GC=AK1,nl=4)
K.AK4.Exp= Z%*%AK4%*%t(Z)
ETA_K.AK4 = list(list(model='RKHS',K=K.AK4.Exp))
for(k in 1:K)
{
 Pos_tst = PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K.AK4,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab$MSEP_AK4[k] = mean((y[Pos_tst]-yp_ts)^2)
}
mean(Tab$MSEP_AK4)
sd(Tab$MSEP_AK4)
cor(y[Pos_tst],yp_ts)
plot(y[Pos_tst],yp_ts);abline(a=0,b=1)
write.csv(Tab,file='Tab_MSEP-Ex1-Kernels.csv',row.names = FALSE)
```

=== 附录 7

用于在贝叶斯核 BLUP 方法下、预测变量含环境 + 基因型 + 基因型×环境互作效应时实施七个核的 R 代码(表 8.7)。

```
rm(list=ls())
library(BGLR)
library(BMTME)
load('dat_ls_E2.RData',verbose=TRUE)
#Phenotypic data
dat_F = dat_ls$dat_F
head(dat_F)
dim(dat_F)
#Marker data
dat_M = dat_ls$dat_M
dim(dat_M)
dat_F = transform(dat_F, GID = as.character(GID))
head(dat_F)
head(dat_F,5)
#Matrix design for markers
Pos = match(dat_F$GID,row.names(dat_M))
XM = dat_M[Pos,]
dim(XM)
XM = scale(XM)
#Environment design matrix
XE = model.matrix(~0+Env,data=dat_F)[,-1]
K.E=XE%*%t(XE)
dim(K.E)
#GID design matrix and Environment-GID design matrix
#for RKHS models
Z_L = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
n=dim(dat_F)[1]
y=dat_F$y
#Number of random partitions
K=10
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
########Linear kernel=GBLUP
dat_M=scale(dat_M)
G=tcrossprod(dat_M)/dim(dat_M)[2]
dim(G)
#Covariance matrix for Zg
K_L=Z_L%*%G%*%t(Z_L)
#Covariance matrix for random effects ZEg
K_LE= K.E*K_L
ETA_K.Linear=list(list(model='FIXED',X=XE),list(model='RKHS',K=K_L),
  list(model='RKHS',K=K_LE))
########Polynomial Kernel############
K.polynomial=function(x1, x2=x1, gamma=1, b=0, p=3){
 (gamma*(as.matrix(x1)%*%t(x2))+b)^p}
K.poly=K.polynomial(x1=dat_M,x2=dat_M,gamma=1/ncol(dat_M))
dim(K.poly)
K.poly.Exp=Z_L%*%K.poly%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.poly= K.E*K.poly.Exp
ETA_K.poly = list(list(model='FIXED',X=XE),list(model='RKHS',K=K.poly.Exp),
 list(model='RKHS',K=K.GE.poly))
########Sigmoid Kernel############
K.sigmoid=function(x1,x2=x1, gamma=1, b=0)
{ tanh(gamma*(as.matrix(x1)%*%t(x2))+b) }
K.sig=K.sigmoid(x1=dat_M,x2=dat_M,gamma=1/ncol(dat_M))
K.sig.Exp= Z_L%*%K.sig%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.sig= K.E*K.sig.Exp
ETA_K.sig = list(list(model='FIXED',X=XE),list(model='RKHS',K=K.sig.Exp),
  list(model='RKHS',K=K.GE.sig))
########Gaussian or Radial Kernel############
l2norm=function(x){sqrt(sum(x^2))}
K.radial=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j])^2)))}
K.rad=K.radial(x1=dat_M,x2=dat_M, gamma=1/ncol(dat_M))
dim(K.rad)
K.Gauss.Exp= Z_L%*%K.rad%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.Gauss=K.E*K.Gauss.Exp
ETA_K.Gauss=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.Gauss.Exp),
 list(model='RKHS',K=K.GE.Gauss))
########Exponential Kernel############
K.exponential=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j]))))}
K.exp=K.exponential(x1=dat_M,x2=dat_M, gamma=1/ncol(dat_M))
dim(K.exp)
K.Expo.Exp= Z_L%*%K.exp%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.Exp=K.E*K.Expo.Exp
ETA_K.Exp=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.Expo.Exp),
  list(model='RKHS',K=K.GE.Exp))
############Arc-cosine kernel with deep=1#######
K.AK1<-function(X){
 n<-nrow(X)
 cosalfa<-cor(t(X))
 angulo<-acos(cosalfa)
 mag<-sqrt(apply(X,1,function(x) crossprod(x)))
 sxy<-tcrossprod(mag)
 GC1<-(1/pi)*sxy*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cosalfa)
 GC1<-GC1/median(GC1)
 colnames(GC1)<-rownames(X)
 rownames(GC1)<-rownames(X)
 return(GC1)
}
AK1<-K.AK1(dat_M)
K.AK1.Exp= Z_L%*%AK1%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.AK1=K.E*K.AK1.Exp
ETA_K.AK1=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.AK1.Exp),
 list(model='RKHS',K=K.GE.AK1))
####Arc-cosine kernel with deep=4#####
AK_L<-function(GC,nl){
 n<-nrow(GC)
 GC1<-GC
 for ( l in 1:nl){
 Aux<-tcrossprod(diag(GC))
 cosalfa<-GC*(Aux^(-1/2))
 cosa<-as.vector(cosalfa)
 cosa[which(cosalfa>1)]<-1
 angulo<-acos(cosa)
 angulo<-matrix(angulo,n,n)
 GC<-(1/pi)*(Aux^(1/2))*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cos(angulo))
 }
 GC<-GC/median(GC)
 rownames(GC)<-rownames(GC1)
 colnames(GC)<-colnames(GC1)
 return(GC)
}
AK4<-AK_L(GC=AK1,nl=4)
K.AK4.Exp= Z_L%*%AK4%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.AK4=K.E*K.AK4.Exp
ETA_K.AK4=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.AK4.Exp),
 list(model='RKHS',K=K.GE.AK4))
Tab1_m = data.frame(PT = 1:K,MSEP = NA)
Tab1_MSE = data.frame(PT = 1:K,MSEP = NA)
Tab1_Cor = data.frame(PT = 1:K,MSEP = NA)
for(k in 1:K)
{
 set.seed(1)
 Pos_tst =PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K.Linear,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab1_MSE$Linear[k] = mean((y[Pos_tst]-yp_ts)^2)
 Tab1_Cor$Linear[k] = cor(y[Pos_tst],yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.poly,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab1_MSE$poly[k] = mean((y[Pos_tst]-yp_ts)^2)
 Tab1_Cor$poly[k] = cor(y[Pos_tst],yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.sig,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab1_MSE$sig[k] = mean((y[Pos_tst]-yp_ts)^2)
 Tab1_Cor$sig[k] = cor(y[Pos_tst],yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.Gauss,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab1_MSE$Gauss[k] = mean((y[Pos_tst]-yp_ts)^2)
 Tab1_Cor$Gauss[k] = cor(y[Pos_tst],yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.Exp,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab1_MSE$Exp[k] = mean((y[Pos_tst]-yp_ts)^2)
 Tab1_Cor$Exp[k] = cor(y[Pos_tst],yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.AK1,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab1_MSE$AK1[k] = mean((y[Pos_tst]-yp_ts)^2)
 Tab1_Cor$AK1[k] = cor(y[Pos_tst],yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.AK4,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat[Pos_tst]
 Tab1_MSE$AK4[k] = mean((y[Pos_tst]-yp_ts)^2)
 Tab1_Cor$AK4[k] = cor(y[Pos_tst],yp_ts)
 }
Tab1_MSE
apply(Tab1_MSE[,-c(1:2)],2,mean)
write.csv(Tab1_MSE,file="Tab_MSEP.Ex2_kernels_New.csv")
```

=== 附录 8

用于在二分类响应变量的贝叶斯核 BLUP 下、预测变量含环境 + 基因型 + 基因型×环境互作效应时实施七个核的 R 代码(表 8.8)。

```
rm(list=ls())
library(BGLR)
library(BMTME)
load('Data_Toy_EYT.RData',verbose=TRUE)
ls()
#Phenotypic data
dat_F =Pheno_Toy_EYT
head(dat_F)
dim(dat_F)
#Marker data
dat_M =t(chol(G_Toy_EYT))
dim(dat_M)
dat_F = transform(dat_F, GID = as.character(GID))
head(dat_F)
head(dat_F,5)
#Matrix design for markers
Pos = match(dat_F$GID,row.names(dat_M))
XM = dat_M[Pos,]
XM =XM
#Environment design matrix
XE = model.matrix(~0+Env,data=dat_F)[,-1]
K.E=XE%*%t(XE)
dim(K.E)
#GID design matrix for lines
Z_L = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
n=dim(dat_F)[1]
y=dat_F$Height
#Number of random partitions
K=10
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
########Linear kernel=GBLUP
G=G_Toy_EYT
dim(G)
#Covariance matrix for lines
K_L=Z_L%*%G%*%t(Z_L)
#Covariance matrix for GE term
K_LE= K.E*K_L
##########Predictor
ETA_K.Linear=list(list(model='FIXED',X=XE),list(model='RKHS',K=K_L),
  list(model='RKHS',K=K_LE))
########Polynomial Kernel############
K.polynomial=function(x1, x2=x1, gamma=1, b=0, p=3){
 (gamma*(as.matrix(x1)%*%t(x2))+b)^p}
K.poly=K.polynomial(x1=dat_M,x2=dat_M,gamma=1/ncol(dat_M))
dim(K.poly)
K.poly.Exp=Z_L%*%K.poly%*%t(Z_L)
#Covariance matrix for GE term
K.GE.poly= K.E*K.poly.Exp
ETA_K.poly = list(list(model='FIXED',X=XE),list(model='RKHS',K=K.poly.Exp),
 list(model='RKHS',K=K.GE.poly))
########Sigmoid Kernel############
K.sigmoid=function(x1,x2=x1, gamma=1, b=0)
{ tanh(gamma*(as.matrix(x1)%*%t(x2))+b) }
K.sig=K.sigmoid(x1=dat_M,x2=dat_M,gamma=1/ncol(dat_M))
K.sig.Exp= Z_L%*%K.sig%*%t(Z_L)
#Covariance matrix for GE term
K.GE.sig= K.E*K.sig.Exp
ETA_K.sig = list(list(model='FIXED',X=XE),list(model='RKHS',K=K.sig.Exp),
  list(model='RKHS',K=K.GE.sig))
########Gaussian or Radial Kernel############
l2norm=function(x){sqrt(sum(x^2))}
K.radial=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j])^2)))}
K.rad=K.radial(x1=dat_M,x2=dat_M, gamma=1/ncol(dat_M))
dim(K.rad)
K.Gauss.Exp= Z_L%*%K.rad%*%t(Z_L)
#Covariance matrix for GE term
K.GE.Gauss=K.E*K.Gauss.Exp
ETA_K.Gauss=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.Gauss.Exp),
 list(model='RKHS',K=K.GE.Gauss))
########Exponential Kernel############
K.exponential=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j]))))}
K.exp=K.exponential(x1=dat_M,x2=dat_M, gamma=1/ncol(dat_M))
dim(K.exp)
K.Expo.Exp= Z_L%*%K.exp%*%t(Z_L)
#Covariance matrix for GE term
K.GE.Exp=K.E*K.Expo.Exp
ETA_K.Exp=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.Expo.Exp),
  list(model='RKHS',K=K.GE.Exp))
############Arc-cosine kernel with deep=1#######
K.AK1<-function(X){
 n<-nrow(X)
 cosalfa<-cor(t(X))
 angulo<-acos(cosalfa)
 mag<-sqrt(apply(X,1,function(x) crossprod(x)))
 sxy<-tcrossprod(mag)
 GC1<-(1/pi)*sxy*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cosalfa)
 GC1<-GC1/median(GC1)
 colnames(GC1)<-rownames(X)
 rownames(GC1)<-rownames(X)
 return(GC1)
}
AK1<-K.AK1(dat_M)
K.AK1.Exp= Z_L%*%AK1%*%t(Z_L)
#Covariance matrix for GE term
K.GE.AK1=K.E*K.AK1.Exp
ETA_K.AK1=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.AK1.Exp),
 list(model='RKHS',K=K.GE.AK1))
####Arc-cosine kernel with deep=4#####
AK_L<-function(GC,nl){
 n<-nrow(GC)
 GC1<-GC
 for ( l in 1:nl){
 Aux<-tcrossprod(diag(GC))
 cosalfa<-GC*(Aux^(-1/2))
 cosa<-as.vector(cosalfa)
 cosa[which(cosalfa>1)]<-1
 angulo<-acos(cosa)
 angulo<-matrix(angulo,n,n)
 GC<-(1/pi)*(Aux^(1/2))*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cos(angulo))
 }
 GC<-GC/median(GC)
 rownames(GC)<-rownames(GC1)
 colnames(GC)<-colnames(GC1)
 return(GC)
}
AK4<-AK_L(GC=AK1,nl=4)
K.AK4.Exp= Z_L%*%AK4%*%t(Z_L)
#Covariance matrix for GE term
K.GE.AK4=K.E*K.AK4.Exp
ETA_K.AK4=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.AK4.Exp),
 list(model='RKHS',K=K.GE.AK4))
Tab1_PCCC = data.frame(PT = 1:K,PCCC = NA)
for(k in 1:K) {
 set.seed(1)
 Pos_tst =PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA_K.Linear,response_type="ordinal",nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Probs = A$probs[Pos_tst,]
 yp_ts = apply(Probs,1,which.max)-1
 Tab1_PCCC$Linear[k] = 1-mean(y[Pos_tst]!=yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.poly,response_type="ordinal",nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Probs = A$probs[Pos_tst,]
 yp_ts = apply(Probs,1,which.max)-1
 Tab1_PCCC$poly[k] = 1-mean(y[Pos_tst]!=yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.sig,response_type="ordinal",nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Probs = A$probs[Pos_tst,]
 yp_ts = apply(Probs,1,which.max)-1
 Tab1_PCCC$sig[k] = 1-mean(y[Pos_tst]!=yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.Gauss,response_type="ordinal",nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Probs = A$probs[Pos_tst,]
 yp_ts = apply(Probs,1,which.max)-1
 Tab1_PCCC$Gauss[k] = 1-mean(y[Pos_tst]!=yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.Exp,response_type="ordinal",nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Probs = A$probs[Pos_tst,]
 yp_ts = apply(Probs,1,which.max)-1
 Tab1_PCCC$Exp[k] = 1-mean(y[Pos_tst]!=yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.AK1,response_type="ordinal",nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Probs = A$probs[Pos_tst,]
 yp_ts = apply(Probs,1,which.max)-1
 Tab1_PCCC$AK1[k] = 1-mean(y[Pos_tst]!=yp_ts)
 A = BGLR(y=y_NA,ETA=ETA_K.AK4,response_type="ordinal",nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 Probs = A$probs[Pos_tst,]
 yp_ts = apply(Probs,1,which.max)-1
 Tab1_PCCC$AK4[k] = 1-mean(y[Pos_tst]!=yp_ts)
 }
Tab1_PCCC
apply(Tab1_PCCC[,-c(1:2)],2,mean)
write.csv(Tab1_PCCC,file="Tab_PCCC.Ex3_kernels_Final.csv")
```

=== 附录 9

用于在多性状 Gaussian 响应变量、预测变量含环境 + 基因型 + 基因型×环境互作效应的贝叶斯核 BLUP 下实施七个核的 R 代码(表 8.10)。

```
rm(list=ls())
library(BGLR)
library(BMTME)
library(BGLR)
library(plyr)
library(tidyr)
library(dplyr)
load('Data_Toy_EYT.RData',verbose=TRUE)
ls()
#Phenotypic data
dat_F =Pheno_Toy_EYT
head(dat_F)
dim(dat_F)
#Marker data
dat_M =t(chol(G_Toy_EYT))
dim(dat_M)
dat_F = transform(dat_F, GID = as.character(GID))
head(dat_F)
head(dat_F,5)
#Matrix design for markers
Pos = match(dat_F$GID,row.names(dat_M))
XM = dat_M[Pos,]
dim(XM)
XM =XM
#Environment design matrix
XE = model.matrix(~0+Env,data=dat_F)[,-1]
K.E=XE%*%t(XE)
#GID design matrix of lines
Z_L = model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
n=dim(dat_F)[1]
head(dat_F)
y=dat_F[,3:6]
head(y)
#Number of random partitions
K=10
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
########Linear kernel=GBLUP
G=G_Toy_EYT
dim(G)
#Covariance matrix for Zg
K_L=Z_L%*%G%*%t(Z_L)
#Covariance matrix for random effects ZEg
K_LE= K.E*K_L
ETA_K.Linear=list(list(model='FIXED',X=XE),list(model='RKHS',K=K_L),
  list(model='RKHS',K=K_LE))
########Polynomial Kernel############
K.polynomial=function(x1, x2=x1, gamma=1, b=0, p=3){
 (gamma*(as.matrix(x1)%*%t(x2))+b)^p}
K.poly=K.polynomial(x1=dat_M,x2=dat_M,gamma=1/ncol(dat_M))
dim(K.poly)
K.poly.Exp=Z_L%*%K.poly%*%t(Z_L)
#Covariance matrix for GE
K.GE.poly= K.E*K.poly.Exp
ETA_K.poly = list(list(model='FIXED',X=XE),list(model='RKHS',K=K.poly.Exp),
 list(model='RKHS',K=K.GE.poly))
########Sigmoid Kernel############
K.sigmoid=function(x1,x2=x1, gamma=1, b=0)
{ tanh(gamma*(as.matrix(x1)%*%t(x2))+b) }
K.sig=K.sigmoid(x1=dat_M,x2=dat_M,gamma=1/ncol(dat_M))
K.sig.Exp= Z_L%*%K.sig%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.sig= K.E*K.sig.Exp
ETA_K.sig = list(list(model='FIXED',X=XE),list(model='RKHS',K=K.sig.Exp),
  list(model='RKHS',K=K.GE.sig))
########Gaussian or Radial Kernel############
l2norm=function(x){sqrt(sum(x^2))}
K.radial=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j])^2)))}
K.rad=K.radial(x1=dat_M,x2=dat_M, gamma=1/ncol(dat_M))
dim(K.rad)
K.Gauss.Exp= Z_L%*%K.rad%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.Gauss=K.E*K.Gauss.Exp
ETA_K.Gauss=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.Gauss.Exp),
 list(model='RKHS',K=K.GE.Gauss))
########Exponential Kernel############
K.exponential=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j]))))}
K.exp=K.exponential(x1=dat_M,x2=dat_M, gamma=1/ncol(dat_M))
dim(K.exp)
K.Expo.Exp= Z_L%*%K.exp%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.Exp=K.E*K.Expo.Exp
ETA_K.Exp=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.Expo.Exp),
  list(model='RKHS',K=K.GE.Exp))
############Arc-cosine kernel with deep=1#######
K.AK1<-function(X){
 n<-nrow(X)
 cosalfa<-cor(t(X))
 angulo<-acos(cosalfa)
 mag<-sqrt(apply(X,1,function(x) crossprod(x)))
 sxy<-tcrossprod(mag)
 GC1<-(1/pi)*sxy*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cosalfa)
 GC1<-GC1/median(GC1)
 colnames(GC1)<-rownames(X)
 rownames(GC1)<-rownames(X)
 return(GC1)
}
AK1<-K.AK1(dat_M)
K.AK1.Exp= Z_L%*%AK1%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.AK1=K.E*K.AK1.Exp
ETA_K.AK1=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.AK1.Exp),
 list(model='RKHS',K=K.GE.AK1))
####Arc-cosine kernel with deep=4#####
AK_L<-function(GC,nl){
 n<-nrow(GC)
 GC1<-GC
 for ( l in 1:nl){
 Aux<-tcrossprod(diag(GC))
 cosalfa<-GC*(Aux^(-1/2))
 cosa<-as.vector(cosalfa)
 cosa[which(cosalfa>1)]<-1
 angulo<-acos(cosa)
 angulo<-matrix(angulo,n,n)
 GC<-(1/pi)*(Aux^(1/2))*(sin(angulo)+(pi*matrix(1,n,n)-angulo)*cos(angulo))
 }
 GC<-GC/median(GC)
 rownames(GC)<-rownames(GC1)
 colnames(GC)<-colnames(GC1)
 return(GC)
}
AK4<-AK_L(GC=AK1,nl=4)
K.AK4.Exp= Z_L%*%AK4%*%t(Z_L)
#Covariance matrix for random effects ZEg
K.GE.AK4=K.E*K.AK4.Exp
ETA_K.AK4=list(list(model='FIXED',X=XE),list(model='RKHS',K=K.AK4.Exp),
 list(model='RKHS',K=K.GE.AK4))
source('PC_MM.R')#See below
Tab1_Metrics = data.frame()
for(k in 1:K) {
#k=1
 set.seed(1)
 Pos_tst =PT[,k]
 y_NA = data.matrix(y)
 y_NA[Pos_tst,] = NA
 A1= Multitrait(y = y_NA, ETA=ETA_K.Linear,resCov = list(type ="UN", S0=diag(4),df0= 5),
  nIter =10000, burnIn = 1000)
 Me_linear= PC_MM_f(y[Pos_tst,],A1$ETAHat[Pos_tst,],Env=dat_F$Env[Pos_tst])
 Me_linear
 A2= Multitrait(y = y_NA, ETA=ETA_K.poly,resCov = list(type ="UN", S0=diag(4),df0= 5),
 nIter =10000, burnIn = 1000)
 Me_poly= PC_MM_f(y[Pos_tst,],A2$ETAHat[Pos_tst,],Env=dat_F$Env[Pos_tst])
 Me_poly
 A3= Multitrait(y = y_NA, ETA=ETA_K.sig,resCov = list(type ="UN", S0=diag(4),df0= 5),
 nIter =10000, burnIn = 1000)
 Me_sig= PC_MM_f(y[Pos_tst,],A3$ETAHat[Pos_tst,],Env=dat_F$Env[Pos_tst])
 Me_sig
 A4= Multitrait(y = y_NA, ETA=ETA_K.Gauss,resCov = list(type ="UN", S0=diag(4),df0= 5),
 nIter =10000, burnIn = 1000)
 Me_Gauss= PC_MM_f(y[Pos_tst,],A4$ETAHat[Pos_tst,],Env=dat_F$Env[Pos_tst])
 Me_Gauss
 A5= Multitrait(y = y_NA, ETA=ETA_K.Exp,resCov = list(type ="UN", S0=diag(4),df0= 5),
 nIter =10000, burnIn = 1000)
 Me_Exp= PC_MM_f(y[Pos_tst,],A5$ETAHat[Pos_tst,],Env=dat_F$Env[Pos_tst])
 Me_Exp
 A6= Multitrait(y = y_NA, ETA=ETA_K.AK1,resCov = list(type ="UN", S0=diag(4),df0= 5),
 nIter =10000, burnIn = 1000)
 Me_AK1= PC_MM_f(y[Pos_tst,],A6$ETAHat[Pos_tst,],Env=dat_F$Env[Pos_tst])
 Me_AK1
 A7= Multitrait(y = y_NA, ETA=ETA_K.AK4,resCov = list(type ="UN", S0=diag(4),df0= 5),
 nIter =10000, burnIn = 1000)
 Me_AK4= PC_MM_f(y[Pos_tst,],A7$ETAHat[Pos_tst,],Env=dat_F$Env[Pos_tst])
 Me_AK4
 Tab1_Metrics=rbind(Tab1_Metrics, data.frame(Fold=k,Trait=Me_linear[,1],
  Env=Me_linear[,2],MSE_linear=Me_linear[,4],MSE_poly=Me_poly[,4],MSE_sig=Me_sig[,4],
  MSE_Gauss=Me_Gauss[,4],MSE_Exp=Me_Exp[,4],MSE_AK1=Me_AK1[,4],MSE_AK4=Me_AK4[,4]))
 }
Tab1_Metrics
Tab_R = Tab1_Metrics %>% group_by(Env,Trait) %>%
  select(MSE_linear,MSE_poly,MSE_sig,MSE_Gauss,MSE_Exp,MSE_AK1,MSE_AK4) %>%
  summarise(Linear= mean(MSE_linear),
 Polynomial= mean(MSE_poly),Sigmoid= mean(MSE_sig),Gaussian= mean(MSE_Gauss),Exponential= mean(MSE_Exp),AK1= mean(MSE_AK4),AK4= mean(MSE_AK4))
Tab_R = as.data.frame(Tab_R)
Tab_R
write.csv(Tab_R, file="Tab_R_MSE_C.Ex5_kernels_multi_trait_Final.csv")
```

=== 附录 10

用于使用 wheat599 数据集实施 Cuevas 等(2020)提出的近似核方法的 R 代码(表 8.11)。

```
rm(list=ls())
library(rrBLUP) #load rrBLUP
library(BGLR) #load BLR
data(wheat) #load wheat data
X=wheat.X
XF=scale(wheat.X)
rownames(XF)=1:599
dim(XF)
head(XF[,1:5])
############Linear kernel########################
Sparse_linear_kernel=function(m,X){
m=m
XF=X
p=ncol(XF)
pos_m=sample(1:nrow(XF),m)
####Step 1 compute K_m###############3
X_m=XF[pos_m,]
dim(X_m)
K_m=X_m%*%t(X_m)/p
dim(K_m)
######Step 2 compute K_n_m###########
K_n_m=XF%*%t(X_m)/p
dim(K_n_m)
######Step 3 compute eigenvalue decomposition of K_m######
EVD_K_m=eigen(K_m)
####Eigenvectors
U=EVD_K_m$vectors
###Eigenvalues###
S=EVD_K_m$values
####Square root of the inverse of eigenvalues #####
S_0.5_Inv=sqrt(1/S)
#####Diagonal matrix of square root of inverse of eigenvalues###
S_mat_Inv=diag(S_0.5_Inv)
######Computing matrix P
P=K_n_m%*%U%*%S_mat_Inv
return(P)}
#####K-fold cross-validation
n=nrow(XF)
No.folds=10
set.seed(2)
Grpv= findInterval(cut(sample(1:n,n),breaks=No.folds),1:n)
Grpv
Env_name=colnames(wheat.Y)
results_all_traits=data.frame()
for (t in 1:4){
t=t
rownames(wheat.Y)=1:599
y2=wheat.Y[,t]
mvec=c(15,32,74,132,264,599)
results_all=data.frame()
for (j in 1:6){
m=mvec[j]
P=Sparse_linear_kernel(m,X=XF)
results=data.frame()
start_time <- proc.time()
for(r in 1:No.folds) {
 y1=y2
 positionTST=which(Grpv==r)
 positionTRN=which(Grpv!=r)
 y1[positionTST] = NA
 ETA=list(list(model='BRR',X=P))
 A=BGLR(y=y1,ETA=ETA,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yHat= A$yHat[positionTST]
 MSE=mean((y2[positionTST]-yHat)^2)
 Cor=cor(y2[positionTST],yHat)
 results=rbind(results,data.frame(MSE=MSE, Cor=Cor))
 }
Summary=apply(results,2,mean)
end_time <- proc.time()
Time=c(end_time[1] - start_time[1])
Time
results_all=rbind(results_all,data.frame(m=m, MSE=Summary[1],Cor=Summary[2], Time=Time))
}
results_all
results_all_traits=rbind(results_all_traits,data.frame(results_all))
}
results_all_traits
write.csv(results_all_traits,file="Table8.11_Final.csv")
```

=== 附录 11

用于使用 #raw("Data_Toy_EYT") 数据集实施含五个核的近似核方法的 R 代码(表 8.13)。

```
rm(list=ls())
library(BGLR)
library(BMTME)
load('Data_Toy_EYT.RData',verbose=TRUE)
ls()
#Phenotypic data
dat_F =Pheno_Toy_EYT
head(dat_F)
dim(dat_F)
#Marker data as Cholesky of the genomic relationship matrix
dat_M =t(chol(G_Toy_EYT))
dim(dat_M)
dat_F = transform(dat_F, GID = as.character(GID))
head(dat_F)
head(dat_F,5)
#Matrix design for markers
Pos = match(dat_F$GID,row.names(dat_M))
XM = dat_M[unique(Pos),]
dim(XM)
########Gaussian Kernel function############
l2norm=function(x){sqrt(sum(x^2))}
K.radial=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j])^2)))}
########Polynomial Kernel############
K.polynomial=function(x1, x2=x1, gamma=1, b=0, d=3)
 { (gamma*(as.matrix(x1)%*%t(x2))+b)^d}
########Sigmoid Kernel############
K.sigmoid=function(x1,x2=x1, gamma=1, b=0)
{ tanh(gamma*(as.matrix(x1)%*%t(x2))+b) }
########Exponential Kernel############
K.exponential=function(x1,x2=x1, gamma=1){
 exp(-gamma*outer(1:nrow(x1 <- as.matrix(x1)), 1:ncol(x2 <- t(x2)),
  Vectorize(function(i, j) l2norm(x1[i,]-x2[,j]))))}
###########Approximate Guassian Kernel########################
Sparse_kernel=function(m,X,name){
 m=m
 XF=X
 p=ncol(XF)
 pos_m=sample(1:nrow(XF),m)
 ####Step 1 compute K_m###############3
 X_m=XF[pos_m,]
 dim(X_m)
 if (name=="Linear") {
 K_m=X_m%*%t(X_m)/p
 ######Step 2 compute K_n_m###########
 K_n_m=XF%*%t(X_m)/p
 } else if (name=="Polynomial") {
 K_m=K.polynomial(x1=X_m,x2=X_m,gamma=1/p)
 ######Step 2 compute K_n_m###########
 K_n_m=K.polynomial(x1=XF,x2=X_m,gamma=1/p)
 } else if (name=="Sigmoid") {
 K_m=K.sigmoid(x1=X_m,x2=X_m,gamma=1/p)
 ######Step 2 compute K_n_m###########
 K_n_m=K.sigmoid(x1=XF,x2=X_m,gamma=1/p)
 }else if (name=="Gaussian") {
 K_m=K.radial(x1=X_m,x2=X_m,gamma=1/p)
 ######Step 2 compute K_n_m###########
 K_n_m=K.radial(x1=XF,x2=X_m,gamma=1/p)
 } else {
 K_m=K.exponential(x1=X_m,x2=X_m,gamma=1/p)
 ######Step 2 compute K_n_m###########
 K_n_m=K.exponential(x1=XF,x2=X_m,gamma=1/p)
 }
 ######Step 3 compute eigenvalue decomposition of K_m######
 EVD_K_m=eigen(K_m)
 ####Eigenvectors
 U=EVD_K_m$vectors
 ###Eigenvalues###
 S=EVD_K_m$values
 ####Square root of the inverse of eigenvalues #####
 S_0.5_Inv=sqrt(1/S)
 #####Diagonal matrix of square root of inverse of eigenvalues###
 S_mat_Inv=diag(S_0.5_Inv)
 ######Computing matrix P
 P=K_n_m%*%U%*%S_mat_Inv
 return(P)}
#Environment design matrix
XE = model.matrix(~0+Env,data=dat_F)
#####Design matrix of lines
Z_L=model.matrix(~0+GID,data=dat_F,xlev = list(GID=unique(dat_F$GID)))
dim(Z_L)
############Total observations in the data set and response variable
n=dim(dat_F)[1]
y=dat_F$GY
#Number of random partitions
K=10
set.seed(1)
PT = replicate(K,sample(n,0.20*n))
####Trainig sample size of lines m that will be used for training the model
mvec=c(round(40*0.1),round(40*0.2),round(40*0.3),round(40*0.4),round(40*0.5),round(40*1))
mvec
kernel_name=c("Linear","Polynomial", "Sigmoid", "Gaussian", "Exponential")
results_all_kernels=data.frame()
for (i in 1:5) {
results_all=data.frame()
for (j in 1:6){
m=mvec[j]
P_Lines=Sparse_kernel(m=m,X=XM,name=kernel_name[i])
Z_Lines_Sparse=Z_L%*%P_Lines
#####Design matrix of lines x Environment interaction
Z_LE = model.matrix(~0+Z_Lines_Sparse:Env,data=dat_F)
ETA=list(list(model='FIXED',X=XE[,-1]),list(model='BRR',X=Z_Lines_Sparse),
 list(model='BRR',X=Z_LE))
Tab1_Metrics= data.frame(PT = 1:K,MSE = NA)
start_time <- proc.time()
for(k in 1:K) {
 Pos_tst =PT[,k]
 y_NA = y
 y_NA[Pos_tst] = NA
 A = BGLR(y=y_NA,ETA=ETA,nIter = 1e4,burnIn = 1e3,verbose = FALSE)
 yp_ts = A$yHat
 Tab1_Metrics$MSE[k] = mean((y[Pos_tst]-yp_ts[Pos_tst])^2)
 Tab1_Metrics$Cor[k] = cor(y[Pos_tst],yp_ts[Pos_tst])
}
end_time <- proc.time()
Time=c(end_time[1] - start_time[1])
Metrics=apply(Tab1_Metrics[,-c(1)],2,mean)
results_all=rbind(results_all,data.frame(m=m, MSE=Metrics[1],Cor=Metrics[2], Time=Time))
}
results_all_kernels=rbind(results_all_kernels,data.frame(kernel=kernel_name[i], t(results_all)))
}
results_all_kernels
write.csv(results_all_kernels,file="Table_8.13_results_kernels_Final.csv")
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Akhiezer NI, Glazman IM (1963) Theory of linear operators in Hilbert Space (Teoriia lineikykh operatorov v Gil’bertovom prostranstve), vol 1. M. Nestell, trans. from Russian. Frederick Ungar, New York],
  [\[2\]], [Buil A, Brown AA, Lappalainen T, Viñuela A, Davies MN, Zheng HF, Richards JB, Glass D, Small KS, Durbin R et al (2015) Gene-gene and gene-environment interactions detected by transcriptome sequence analysis in twins. Nat Genet 47:88–91],
  [\[3\]], [Cho Y, Saul LK (2009) Kernel methods for deep learning. In: NIPS’09 proceedings of the 22nd international conference on neural information processing systems, pp 342–350],
  [\[4\]], [Cordell HJ (2002) Epistasis: what it means, what it doesn’t mean, and statistical methods to detect it in humans. Hum Mol Genet 11:2463–2468],
  [\[5\]], [Cordell HJ (2009) Detecting gene-gene interactions that underlie human diseases. Nat Rev Genet 10:392–404],
  [\[6\]], [Crossa J, de los Campos G, Pérez P, Gianola D, Burgueño J, Araus JL et al (2010) Prediction of genetic values of quantitative traits in plant breeding using pedigree and molecular markers. Genetics 186:713–724. https://doi.org/10.1534/genetics.110.118521],
  [\[7\]], [Cuevas J, Crossa J, Soberanis V, Pérez-Elizalde S, Pérez-Rodríguez P, de los Campos G, Montesinos-López OA, Burgueño J (2016) Genomic prediction of genotype × environment interaction kernel regression models. Plant Genome 9(3):1–20],
  [\[8\]], [Cuevas J, Crossa J, Montesinos-López OA, Burgueño J, Pérez-Rodríguez P, de los Campos G (2017) Bayesian Genomic prediction with genotype × environment kernel models. G3 7(1):41–53],
  [\[9\]], [Cuevas J, Granato I, Fritsche-Neto R, Montesinos-Lopez OA, Burgueño J, Bandeira e Sousa M, Crossa J (2018) Genomic-enabled prediction kernel models with random intercepts for multi-environment trials. G3 8(4):1347–1365],
  [\[10\]], [Cuevas J, Montesinos-López OA, Juliana P, Guzmán C, Pérez-Rodríguez P, González-Bucio J, Burgueño J, Montesinos-López A, Crossa J (2019) Deep kernel for genomic and near infrared predictions in multi-environment breeding trials. G3 9(9):2913–2924],
  [\[11\]], [Cuevas J, Montesinos-Lopez OA, Martini JW, Pérez-Rodríguez P, Lillemo M, Crossa J (2020) Approximate genome-based kernels models for large data sets including main effects and interactions. Front Genet 11:567757. https://doi.org/10.3389/fgene.2020.567757],
  [\[12\]], [de los Campos G, Gianola D, Rosa GJ, Weigel KA, Crossa J (2010) Semi-parametric genomic-enabled prediction of genetic values using reproducing kernel Hilbert spaces methods. Genet Res (Camb) 92:295–308. https://doi.org/10.1017/S0016672310000285],
  [\[13\]], [Endelman JB (2011) Ridge regression and other kernels for genomic selection with R package rrBLUP. Plant Genome 4:250–255. https://doi.org/10.3835/plantgenome2011.08.0024],
  [\[14\]], [Gianola D, van Kaam JBCHM (2008) Reproducing kernel Hilbert spaces regression methods for genomic assisted prediction of quantitative traits. Genetics 178:2289–2303. https://doi.org/10.1534/genetics.107.084285],
  [\[15\]], [Gianola D, Fernando RL, Stella A (2006) Genomic-assisted prediction of genetic value with semi parametric procedures. Genetics 173:1761–1776. https://doi.org/10.1534/genetics.105.049510],
  [\[16\]], [Golan D, Rosset S (2014) Effective genetic-risk prediction using mixed models. Am J Hum Genet 95:383–393],
  [\[17\]], [Hemani G, Shakhbazov K, Westra HJ, Esko T, Henders AK, McRae AF, Yang J, Gibson G, Martin NG, Metspalu A et al (2014) Detection and replication of epistasis influencing transcription in humans. Nature 508:249–253],
  [\[18\]], [Henderson C (1975) Best linear unbiased estimation and prediction under a selection model. Biometrics 31(2):423–447. https://doi.org/10.2307/2529430],
  [\[19\]], [Kang HM, Zaitlen NA, Wade CM, Kirby A, Heckerman D, Daly MJ, Eskin E (2008) Efficient control of population structure in model organism association mapping. Genetics 178:1709–1723],
  [\[20\]], [Lehner B (2011) Molecular mechanisms of epistasis within and between genes. Trends Genet 27:323–331],
  [\[21\]], [Lin HT, Lin CJ (2003) A study on sigmoid kernels for SVM and the training of non-PSD kernels by SMO-type methods. Neural Comput 3:1–32],
  [\[22\]], [Long N, Gianola D, Rosa GJ, Weigel KA, Kranis A, González- Recio, O. (2010) Radial basis function regression methods for predicting quantitative traits using SNP markers. Genet Res 92:209–225. https://doi.org/10.1017/S0016672310000157],
  [\[23\]], [Mallick BK, Ghosh D, Ghosh M (2005) Bayesian classification of tumours by using gene expression data. J R Stat Soc B 67:219–234],
  [\[24\]], [Misztal I, Legarra A, Aguilar I (2014) Using recursion to compute the inverse of the genomic relationship matrix. J Dairy Sci 97:3943–3952],
  [\[25\]], [Moore JH, Williams SM (2009) Epistasis and its implications for personal genetics. Am J Hum Genet 85:309–320],
  [\[26\]], [Morota G, Koyama M, Rosa GJM, Weigel KA, Gianola D (2013) Predicting complex traits using a diffusion kernel on genetic markers with an application to dairy cattle and wheat data. Genet Sel Evol 45:17. https://doi.org/10.1186/1297-9686-45-17],
  [\[27\]], [Morota G, Boddhireddy P, Vukasinovic N, Gianola D, DeNise S (2014) Kernel-based variance component estimation and whole-genome prediction of pre-corrected phenotypes and progeny tests for dairy cow health traits. Front Genet 5:56. https://doi.org/10.3389/fgene.2014.00056],
  [\[28\]], [Ober U, Erbe M, Long N, Porcu E, Schlather M, Simianer H (2011) Predicting genetic values: a kernel-based best linear unbiased prediction with genomic data. Genetics 188:695–708. https://doi.org/10.1534/genetics.111.128694],
  [\[29\]], [Pérez-Elizalde S, Cuevas J, Pérez-Rodríguez P, Crossa J (2015) Selection of the bandwidth parameter in a Bayesian kernel regression model for genomic-enabled prediction. J Agric Biol Environ Stat 20:512–532. https://doi.org/10.1007/s13253-015-0229-y],
  [\[30\]], [Rassmussen CE, Williams CK (2006) Gaussian processes for machine learning. MIT Press, Cambridge, MA. ISBN 0-262-18253-X],
  [\[31\]], [Schrodi SJ, Mukherjee S, Shan Y, Tromp G, Sninsky JJ, Callear AP, Carter TC, Ye Z, Haines JL, Brilliant MH et al (2014) Genetic-based prediction of disease traits: prediction is very difficult, especially about the future. Front Genet 5:162],
  [\[32\]], [Seeger M, Williams CKI, Lawrence N (2003) Fast forward selection to speed up sparse gaussian process regression. In: Bishop C, Frey BJ (eds) Proceedings of the ninth international workshop on artificial intelligence and statistics. Society for Artificial Intelligence and Statistics],
  [\[33\]], [Shawe-Taylor J, Cristianini N (2004) Kernel methods for pattern analysis. University Press, Cambridge, UK],
  [\[34\]], [Snelson E, Ghahramani Z (2006) Local and global sparse Gaussian process approximations. In: Meilia M, Shen X (eds) Proceedings of the eleven international workshop on artificial intelligence and statistics, Society for Artificial Intelligence and Statistics. Omnipress],
  [\[35\]], [Titsias MK (2009) Variational learning of inducing variables in sparse Gaussian Processes. In: van Dyk D, Welling M (eds) Proceedings of the eleven international workshop on artificial intelligence and statistics, Clearwater Beach, FL, 16-18 April 2009, vol 5, pp 567–574. JMLR W&CP 5],
  [\[36\]], [Tusell L, Pérez-Rodríguez P, Wu SF-L, Gianola D (2013) Genome-enabled methods for predicting litter size in pigs: a comparison. Animal 7:1739–1749. https://doi.org/10.1017/S1751731113001389],
  [\[37\]], [VanRaden PM (2008) Efficient methods to compute genomic predictions. J Dairy Sci 91:4414–4423. https://doi.org/10.3168/jds.2007-0980],
  [\[38\]], [Vapnik V (1998) Statistical learning theory. Wiley, Hoboken, NJ],
  [\[39\]], [Wahba G (1990) Spline models for observational data. Society for Industrial and Applied Mathematics, Philadelphia],
  [\[40\]], [Williams CKI, Seeger M (2001) Using the Nyström method to speed up kernel machines. In: Leen TK, Diettrich TG, Tresp V (eds) Advances in neural information processing systems 13. MIT Press, Cambridge, MA, pp 682–688],
  [\[41\]], [Zhang Z, Dai G, Jordan MI (2011) Bayesian generalized kernel mixed models. J Mach Learn Res 12:111–139],
  [\[42\]], [Zuk O, Hechter E, Sunyaev SR, Lander ES (2012) The mystery of missing heritability: genetic interactions create phantom heritability. Proc Natl Acad Sci U S A 109:1193–1198],
)

