#import "../template.typ": *

= 第 11 章　深度学习中的若干专题

== 11.1　模型不确定性下的深度学习

本节重新讨论索赔额建模。索赔额建模具有挑战性，因为通常不存在能够恰当描述所有索赔额观测值的（简单）现成分布。例如，索赔额数据的主体部分可能看起来服从伽马分布，同时大额索赔似乎具有更厚的尾部（与伽马模型假设相矛盾）。此外，不同产品类型和索赔类型可能导致索赔额密度出现多峰性。在第5.3.7节和第5.3.8节中，我们探讨了用伽马GLM和逆高斯GLM对摩托车索赔数据集建模。在该示例中，结果令人满意，因为该摩托车数据既不是多峰的，也不具有厚尾。这两种GLM方法基于EDF (2.14)，用回归函数对均值 x↦μ(x) 建模，并假设离散参数 φ \> 0 为常数。有两种自然方式扩展该方法。一种考虑带有离散度子模型 x↦φ(x) 的双重GLM，见第5.5节；另一种探索多参数扩展，如广义逆高斯模型——它是 k = 3 的向量值EF，见 (2.10)——或涉及4个参数的GB2族，见 (5.79)。这些扩展带来更高的复杂性，在MLE中也是如此。在本节中，我们不打算考虑多参数扩展，而是首先致力于在EDF内使（均值）参数估计稳健化。第二步将分析由此得到的离散度 φ(x)。为完成这些步骤，我们通过同时考虑Tweedie族中的多个模型，在模型不确定性下进行表示学习和参数估计。这些考虑与定义4.22中给出的Tweedie预测支配性密切相关。

我们强调，在本节中我们始终限于单一分布函数的选择，即本节既不考虑混合分布，也不考虑复合模型。混合密度网络将在下文第11.6节中讨论，复合模型方法将在下文第11.3节中研究。这些混合密度网络和复合模型使我们能够通过混合或拼接合适的分布，用不同分布函数对数据的主体和尾部建模。

=== 11.1.1　回顾：Tweedie族

具有幂方差函数 V (μ) = μ#super[p];、p ≥ 2 的Tweedie族，若索赔额 a.s. 严格为正，则为索赔额建模提供了丰富的模型类；而扩展到 p ∈ (1, 2) 则使我们能够对在0处具有正点质量的索赔建模。该类分布函数包含伽马情形 (p = 2) 和逆高斯情形 (p = 3)。一般而言，p \> 2 给出正稳定生成分布，p ∈ (1, 2) 给出Tweedie的CP模型，见表2.1。Tweedie族在 p \> 1 时具有累积量函数

#eqn("11.1", $ kappa \( theta \) = kappa_p \( theta \) = cases(delim: "{", frac(1, 2 - p) (\( 1 - p \) theta)^(frac(2 - p, 1 - p)) & upright("对所有 ") p > 1 upright(" 且 ") p eq.not 2 \,, - upright(l o g) \( - theta \) & upright("对所有 ") p = 2 \,) $)

在有效域 θ ∈ Θ∈ (−∞, 0)（对于 p ∈ (1, 2\]）以及 θ ∈ Θ∈ (−∞, 0\]（对于 p \> 2）上。当 p \> 1 时，均值和幂方差函数由下式给出

#dmath($ theta mapsto mu = mu \( theta \) = (\( 1 - p \) theta)^(frac(1, 1 - p)) #h(2em) upright(" 且 ") #h(2em) mu mapsto V \( mu \) = mu^p . $)

对于 p \> 1 且 p ≠ 2，单位偏差取如下形式，见 (4.18)，

#eqn("11.2", $ frak(d)_p \( y \, mu \) = 2 (y frac(y^(1 - p) - mu^(1 - p), 1 - p) - frac(y^(2 - p) - mu^(2 - p), 2 - p)) med gt.eq med 0 \, $)

而在 gamma 情形 p = 2 下，我们有，见表 4.1，

#eqn("11.3", $ frak(d)_2 \( y \, mu \) = 2 (y / mu - 1 + upright(l o g) (mu / y)) med gt.eq med 0 . $)

图 11.1（左图）展示了固定均值参数 μ = 2 和幂方差参数 p ∈{0, 2, 2.5, 3, 3.5} 下的单位偏差$y mapsto frak(d)_p \( y \, mu \)$；情形 p = 0 对应于对称高斯情形$frak(d)_0 \( y \, mu \) = \( y - mu \)^2$。我们观察到，随着幂方差参数 p 增大，大额索赔 Y = y 受到较小的损失惩罚（如果我们将单位偏差解释为损失函数）。这是固定均值 μ 并根据该均值评估索赔额 Y = y 的情形。出于估计目的，我们固定观测值 Y = y，并研究关于 μ 的敏感性。注意，一般而言，单位偏差$frak(d)_p \( y \, mu \)$在 y 和 μ 上并不对称。第二种情形如图 11.1（右图）所示，关于 p 的一般行为类似。因此，通过选择不同的超参数 p \> 1，我们可以控制大额（和小额）索赔对参数估计的影响，因为单位偏差$frak(d)_p \( y \, dot.op \)$在不同 p 下具有不同的斜率。基本上，损失函数（单位偏差）的选择决定了底层分布模型的选择，该模型进而根据索赔观测 Y = y 的大小以及这些大小与所做模型假设的匹配程度来评估它们。

#fig("11.1", [（左图）固定均值 μ = 2 时的单位偏差$y mapsto frak(d)_p \( y \, mu \) gt.eq 0$，以及（右图）固定观测 y = 2 时的单位偏差$mu mapsto frak(d)_p \( y \, mu \) gt.eq 0$，对应幂方差参数 p ∈{0, 2, 2.5, 3, 3.5}], [#image("../figures/fig_ch11_11_1.png", width: 100%)])

在引理 2.22 中我们已经看到，单位偏差$frak(d)_p (y \, mu) gt.eq 0$为零当且仅当 y = μ。引理 2.22 中给出的二阶导数使我们能够考虑在最小值 μ#sub[0]; = y#sub[0]; 附近的二阶泰勒展开

#dmath($ frak(d)_p (y_0 + epsilon.alt y \, mu_0 + epsilon.alt mu) = epsilon.alt^2 / mu_0^p (y - mu)^2 + o \( epsilon.alt^2 \) #h(2em) upright(" 作为 ") epsilon.alt arrow.r 0 . $)

因此，在最小值附近局部地，单位偏差表现对称且类似高斯平方，但这只是最小值 μ#sub[0]; = y#sub[0]; 附近的局部近似，如图 11.1 所示。也就是说，一般而言，在 p \> 1 的选择下，如果存在小额和大额索赔，模型拟合结果与高斯平方损失相当不同。

#envblock([注 11.1], [
#bullist((
[
由于单位偏差是 Bregman 散度，我们知道每个单位偏差都为均值泛函给出严格一致的评分函数，见定理 4.19。因此，幂方差参数 p 的具体选择似乎不太相关。然而，严格一致性是一个渐近命题，选择与数据性质相符的单位偏差具有更好的有限样本性质，即在渐近正态性中方差更小；我们将在下文第 11.1.4 节回到这一点。
],
[
函数 (y, μ)↦ψ(y, μ) 称为 b-齐次的，如果存在$b in bb(R)$，使得对所有 (y, μ) 及所有 λ \> 0，都有 ψ(λy, λμ) = λ#super[b]; ψ(y, μ)。单位偏差$frak(d)_p$是 b-齐次的，其中 b = 2 − p。这种 b-齐次性有一个很好的推论：所做出的决策与尺度无关，即对货币单位变化具有不变性。另一方面，这种缩放会影响离散参数的估计，即，若用 λ 对观测值和均值进行缩放，则单位偏差为
#eqn("11.4", $ frak(d)_p \( lambda y \, lambda mu \) = lambda^(2 - p) thin frak(d)_p \( y \, mu \) . $)
这会影响除伽马情形 p = 2 以外各情形的离散参数估计，参见例如鞍点近似 (5.60)–(5.62)。这也与第 5.3.8 节中的不同参数化有关；在该节中我们研究逆高斯模型 p = 3，其在再生形式中的离散参数为 φ#sub[i]; = 1∕α#sub[i];，而在参数化 (5.51) 中为$phi_i = 1 \/ alpha_i^2$。
],
[
本节中，我们仅考虑幂方差参数 p \> 1 用于非负索赔额建模。从技术上讲，该分析可以扩展到 p ∈{0, 1}。我们不考虑高斯情形 p = 0，以排除负索赔；也不考虑泊松情形 p = 1，因为该情形用于索赔次数建模。
]
,))
])

我们回顾，EDF 的单位偏差等于相应 KL 散度的两倍，而后者又是 Bregman 散度的特例。由定理 4.19 可知，Bregman 散度 D#sub[ψ]; 是均值估计中唯一严格一致的损失/评分函数。

#envblock([引理 11.2], [
取 p \> 1。缩放后的单位偏差$frak(d)_p \( y \, mu \) \/ 2$是 Bregman 散度$D_(psi_p) \( y \, mu \)$（定义在$bb(R)_(+) times bb(R)_(+)$上），且在$bb(R)_(+)$上具有严格递减且严格凸的函数

#dmath($ psi_p \( y \) = y h_p \( y \) - kappa_p \( h_p \( y \) \) = cases(delim: "{", frac(1, \( 2 - p \) \( 1 - p \)) y^(2 - p) & italic(upright("对所有 ")) p > 1 italic(upright(" 且 ")) p eq.not 2 \,, - 1 - upright(l o g) \( y \) & italic(upright("对所有 ")) p = 2 \,) $)

对于典范连接$h_p \( y \) = \( kappa'_p \)^(- 1) \( y \) = y^(1 - p) \/ \( 1 - p \)$。
])

#envblock([引理 11.2 的证明], [
Bregman 散度性质由 (2.29) 推出。对于 p \> 1 且 y \> 0，我们有严格递减性质

#dmath($ psi'_p \( y \) = h_p \( y \) = y^(1 - p) \/ \( 1 - p \) < 0 . $)

二阶导数为$psi_p^('') \( y \) = h'_p \( y \) = y^(- p) = 1 \/ V \( y \) > 0$，这给出了严格凸性。□
])

在高斯情形下，我们有 ψ#sub[0];(y) = y#super[2];∕2，且$psi'_0 \( y \) > 0$在$bb(R)_(+)$上意味着，对于正索赔 y \> 0，这是一个严格递增的凸函数。这与引理 11.2 不同。

假设我们有独立观测 (Y#sub[i];, x#sub[i];)，它们服从相同的 Tweedie 分布，且对于某个参数 𝜗，均值由 μ#sub[𝜗];(x#sub[i];) 给出。使用该 Bregman 散度得到的 𝜗 的 M 估计量由下式给出

#dmath($ hat(bold(theta.alt)) = arg max_(bold(theta.alt)) ell_(bold(Y)) \( bold(theta.alt) \) = arg min_(bold(theta.alt)) sum_(i = 1)^n v_i / phi D_(psi_p) (Y_i \, mu_(bold(theta.alt)) \( bold(x)_i \)) . $)

如果我们将这个 M-估计量转化为 Z-估计量（假设具有可微性），则参数估计$hat(bold(theta.alt))$可通过求解得分方程得到

#eqn("11.5", $ 0 & =^(!) - nabla_(bold(theta.alt)) sum_(i = 1)^n v_i / phi D_(psi_p) (Y_i \, mu_(bold(theta.alt)) \( bold(x)_i \))\
 & = sum_(i = 1)^n v_i / phi psi''_p \( mu_(bold(theta.alt)) \( bold(x)_i \) \) (Y_i - mu_(bold(theta.alt)) \( bold(x)_i \)) nabla_(bold(theta.alt)) mu_(bold(theta.alt)) \( bold(x)_i \)\
 & = sum_(i = 1)^n v_i / phi frac(Y_i - mu_(bold(theta.alt)) \( bold(x)_i \), V \( mu_(bold(theta.alt)) \( bold(x)_i \) \)) nabla_(bold(theta.alt)) mu_(bold(theta.alt)) \( bold(x)_i \)\
 & = sum_(i = 1)^n v_i / phi frac(Y_i - mu_(bold(theta.alt)) \( bold(x)_i \), mu_(bold(theta.alt)) \( bold(x)_i \)^p) nabla_(bold(theta.alt)) mu_(bold(theta.alt)) \( bold(x)_i \) . $)

在广义线性模型情形下，这恰好对应于 (5.9)。为了由 (11.5) 确定 Z-估计量，我们按所选 Tweedie 分布的方差$V \( mu_i \) = mu_i^p$的反比例对残差 Y#sub[i]; − μ#sub[i]; 进行缩放。众所周知，如果按各个无偏估计量的方差反比例对其进行缩放，就会得到具有最小方差的无偏估计量；我们将在下文 (11.16) 中回到这一点。这使我们理解了均值估计中幂方差参数特定选择背后的直觉，因为方差$mu_i^p$的大小会缩放（加权）观测残差 Y#sub[i]; − μ#sub[i];，并相应地平衡观测中的潜在离群值。

=== 11.1.2　实验：模型不确定性下的索赔额建模

本节提出一种模型不确定性下的深度学习方案。我们通过 Tweedie 分布中的一个明确示例对此进行说明。我们强调，该方法可应用于更一般的情形，但在此处有一个明确的示例来阐释不同现象是有益的。

==== 广义线性模型

我们分析一个瑞士意外保险索赔数据集。该数据在第 13.4 节中说明，数据摘录见清单 13.7。我们共有 339’500 笔正赔付索赔。我们选择该数据集，是因为它既包含 1 CHF 的极小索赔，也包含非常大的索赔，其中最大一笔超过 1’300’000 CHF。这些索赔附有劳动部门、伤害类型或受伤部位等特征信息，见清单 13.7 和图 13.25。为进行分析，我们将数据划分为学习数据集$cal(L)$和测试数据集$cal(T)$。我们按索赔额分层，并以 9: 1 的比例进行这一划分。由此得到规模为 n = 305′550 的学习数据集$cal(L)$，以及规模为 T = 33′950 的测试数据集$cal(T)$。

我们考虑三个幂方差参数为 p ∈ {2, 2.5, 3} 的 Tweedie 分布：第一个是 Gamma 模型，最后一个是逆高斯模型，而幂方差参数 p = 2.5 则给出介于两者之间的模型。首先，我们考虑 GLM，这需要进行特征工程。我们有三个分类特征、一个二元特征和两个连续特征。对分类特征和二元特征采用虚拟编码，而连续特征 Age 和 AccQuart 则直接以其原始形式纳入。作为连接函数 g，我们选择对数连接，它保持了对偶均值参数空间$cal(M)$的正性，见表 2.1，但这并非所选模型的典范连接。在 Gamma GLM 中，这导致凸最小化问题；而在 p = 2.5 的 Tweedie GLM 和逆高斯 GLM 中，我们得到非凸最小化问题，见例 5.6。因此，在后两个 GLM 中，我们用 Gamma GLM 的解来初始化 Fisher 评分法 (5.12)。Gamma 情形和逆高斯情形可直接用 R 命令 glm \[307\] 拟合；对于幂方差参数 p = 2.5 的情形，我们使用 Fisher 评分法编写了自己的 MLE 程序。

表 11.1 给出了学习数据$cal(L)$上的样本内损失，以及测试数据$cal(T)$上相应的样本外损失。所拟合的 GLM（Gamma、幂方差参数 p = 2.5 和逆高斯）始终分别在三个单位偏差$frak(d)_(p = 2) \( y \, mu \)$、$frak(d)_(p = 2.5) \( y \, mu \)$和$frak(d)_(p = 3) \( y \, mu \)$上进行评估。我们给出几点说明。第一，我们观察到，当 GLM 的幂方差参数 p 与所研究的损失$frak(d)_p$相同（以粗体显示的 2.0695、7.6971 和 3.9398）时，样本内损失总是达到最小。这一结果仅表明，参数估计是通过最小化样本内损失（或最大化相应的样本内对数似然）获得的。第二，最小的样本外损失也以粗体突出显示。根据这些结果，就 Tweedie 的预测优势而言，我们无法对单一模型给出任何偏好，见定义 4.20。第三，我们计算所有模型的 AIC 值。Gamma 情形和逆高斯情形对 EDF 密度中的归一化项 a(y;v∕φ) 有闭式解，因此我们可以直接计算 AIC。p = 2.5 的情形更为困难，我们使用第 5.5.2 节的鞍点近似。考虑到 AIC，我们更偏好 p = 2.5 的 Tweedie GLM。请注意，AIC 值使用由通用优化器获得的 φ 的 MLE，并在幂方差情形 p = 2.5 中使用鞍点近似。第四，在离散参数 φ 恒定的情况下，均值估计$hat(mu)_i$无需显式指定 φ 即可完成，因为 φ 在得分方程中被消去。事实上，我们以加性形式而非再生形式进行该均值估计，见 (2.13) 以及第 5.3.7–5.3.8 节的讨论。

#tab("11.1", [样本内与样本外损失（伽马损失、幂方差情形 p = 2.5 的损失（以 10#super[−2]; 计）以及逆高斯（IG）损失（以 10#super[−3]; 计））和 AIC 值；这些损失采用单位离散度 φ = 1，AIC 依赖于 φ 的 MLE], [#tablebody[
#table(
  columns: 8,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的样本内损失]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的样本外损失]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[AIC]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2.5)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 3)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2.5)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 3)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[值]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[零模型]],
  table.cell(align: left + horizon)[3.0094],
  table.cell(align: left + horizon)[10.2208],
  table.cell(align: left + horizon)[4.6979],
  table.cell(align: left + horizon)[3.0240],
  table.cell(align: left + horizon)[10.2420],
  table.cell(align: left + horizon)[4.6931],
  table.cell(align: left + horizon)[4’707’115（IG）],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马 GLM]],
  table.cell(align: left + horizon)[2.0695],
  table.cell(align: left + horizon)[7.7127],
  table.cell(align: left + horizon)[3.9582],
  table.cell(align: left + horizon)[2.1043],
  table.cell(align: left + horizon)[7.7852],
  table.cell(align: left + horizon)[3.9763],
  table.cell(align: left + horizon)[4’741’472],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 2.5 GLM]],
  table.cell(align: left + horizon)[2.0744],
  table.cell(align: left + horizon)[7.6971],
  table.cell(align: left + horizon)[3.9433],
  table.cell(align: left + horizon)[2.1079],
  table.cell(align: left + horizon)[7.7635],
  table.cell(align: left + horizon)[3.9580],
  table.cell(align: left + horizon)[4’648’698],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG GLM]],
  table.cell(align: left + horizon)[2.0865],
  table.cell(align: left + horizon)[7.7069],
  table.cell(align: left + horizon)[3.9398],
  table.cell(align: left + horizon)[2.1191],
  table.cell(align: left + horizon)[7.7730],
  table.cell(align: left + horizon)[3.9541],
  table.cell(align: left + horizon)[4’653’501]
)
]])

图 11.2 针对 2’000 笔随机抽取的索赔，绘制了偏差残差（针对单位离散度）相对于对数拟合均值$hat(mu) \( bold(x)_i \)$的图，其中 p ∈ {2, 2.5, 3}；这就是 Tukey–Anscombe 图。绿线通过对偏差残差关于拟合均值$hat(mu) \( bold(x)_i \)$的样条拟合得到，青色线给出偏差残差的两倍估计标准差随拟合均值变化的关系（同样由样条拟合得到）。该估计标准差对应于偏差离散度估计$hat(phi)^(upright(D))$的平方根，见 (5.30)，不过采用的是加性形式，因为我们使用的是未缩放的索赔额观测值。大小大致恒定的青色线支持常数离散度假设。在伽马情形中，离散度似乎随均值估计的增大而增大；在逆高斯情形中则随均值估计的增大而减小。因此，幂方差参数 p = 2 和 p = 3 在本例中不支持常数离散度。只有选择 p = 2.5 才可能支持常数离散度假设（因为它没有明显趋势）。这表明方差应作为均值 μ 的函数按 V(μ) = μ#super[2.5]; 缩放，另见 (11.5)。

#fig("11.2", [Tukey–Anscombe 图展示偏差残差相对于对数 GLM 拟合均值$hat(mu) \( bold(x)_i \)$的关系：（左）伽马 GLM p = 2，（中）幂方差情形 p = 2.5，（右）逆高斯 GLM p = 3；青色线显示偏差残差的两倍估计标准差作为对数估计均值$hat(mu)$大小的函数的变化。], [#image("../figures/fig_ch11_11_2.png", width: 100%)])

==== 深度 FN 网络

我们将上述 GLM 与深度 d = 3、具有 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10) 个神经元的 FN 网络进行比较。类别特征通过维度为 b = 2 的嵌入层建模。我们采用幂方差参数 p ∈{2, 2.5, 3} 的 Tweedie 偏差损失拟合该网络架构。此外，我们将学习数据$cal(L)$的 20% 用作验证数据$cal(V)$，以探索早停规则。#footnote[在采用早停的标准 SGD 实现中，学习数据与验证数据的划分是非分层的。如有必要，可手动更改。] 为减少不同种子下早停带来的随机性，我们对 20 次运行的偏差损失取平均（这不是 nagging 预测器：我们仅对偏差损失取平均，以获得关于预测优势的稳定结论）。结果见表 11.2。

#tab("11.2", [样本内损失与样本外损失（伽马损失、幂方差情形 p = 2.5 损失（以 10#super[−2]; 为单位）和逆高斯（IG）损失（以 10#super[−3]; 为单位））以及平均索赔额；这些损失使用单位离散参数 φ = 1，且网络损失为不同随机种子下 20 次运行的平均偏差损失], [#tablebody[
#table(
  columns: 8,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的样本内损失]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$上的样本外损失]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均值]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2.5)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 3)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2.5)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 3)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[索赔额]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[零模型]],
  table.cell(align: left + horizon)[3.0094],
  table.cell(align: left + horizon)[10.2208],
  table.cell(align: left + horizon)[4.6979],
  table.cell(align: left + horizon)[3.0240],
  table.cell(align: left + horizon)[10.2420],
  table.cell(align: left + horizon)[4.6931],
  table.cell(align: left + horizon)[1’774],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马 GLM]],
  table.cell(align: left + horizon)[2.0695],
  table.cell(align: left + horizon)[7.7127],
  table.cell(align: left + horizon)[3.9582],
  table.cell(align: left + horizon)[2.1043],
  table.cell(align: left + horizon)[7.7852],
  table.cell(align: left + horizon)[3.9763],
  table.cell(align: left + horizon)[1’701],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 2.5 GLM]],
  table.cell(align: left + horizon)[2.0744],
  table.cell(align: left + horizon)[7.6971],
  table.cell(align: left + horizon)[3.9433],
  table.cell(align: left + horizon)[2.1079],
  table.cell(align: left + horizon)[7.7635],
  table.cell(align: left + horizon)[3.9580],
  table.cell(align: left + horizon)[1’652],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG GLM]],
  table.cell(align: left + horizon)[2.0865],
  table.cell(align: left + horizon)[7.7069],
  table.cell(align: left + horizon)[3.9398],
  table.cell(align: left + horizon)[2.1191],
  table.cell(align: left + horizon)[7.7730],
  table.cell(align: left + horizon)[3.9541],
  table.cell(align: left + horizon)[1’614],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马网络]],
  table.cell(align: left + horizon)[1.9738],
  table.cell(align: left + horizon)[7.4556],
  table.cell(align: left + horizon)[3.8693],
  table.cell(align: left + horizon)[2.0543],
  table.cell(align: left + horizon)[7.6478],
  table.cell(align: left + horizon)[3.9211],
  table.cell(align: left + horizon)[1’748],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 2.5 网络]],
  table.cell(align: left + horizon)[1.9712],
  table.cell(align: left + horizon)[7.4128],
  table.cell(align: left + horizon)[3.8458],
  table.cell(align: left + horizon)[2.0654],
  table.cell(align: left + horizon)[7.6551],
  table.cell(align: left + horizon)[3.9178],
  table.cell(align: left + horizon)[1’739],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG 网络]],
  table.cell(align: left + horizon)[1.9977],
  table.cell(align: left + horizon)[7.4568],
  table.cell(align: left + horizon)[3.8525],
  table.cell(align: left + horizon)[2.0762],
  table.cell(align: left + horizon)[7.6682],
  table.cell(align: left + horizon)[3.9188],
  table.cell(align: left + horizon)[1’712]
)
]])

首先，我们观察到网络优于 GLM，这说明针对 GLM 的特征工程尚未做到最优。其次，在样本内，我们不再在具有相同 p 的模型中获得最低的偏差损失。这是因为我们采用了早停；例如，Gamma 网络（p = 2）的 Gamma 样本内损失 1.9738 大于 p = 2.5 的网络对应的 Gamma 损失 1.9712。第三，考虑预测占优时，更倾向于选择 Gamma 网络或幂方差参数 p = 2.5。总体而言，使用更高的幂方差参数进行拟合似乎会导致结果较不稳定，但这一说法仍需更多分析。这种拟合方法的缺点在于，我们针对观测值分别拟合具有不同幂方差参数的模型，因此，对于不同的 p，学习到的表示 z#super[(d:1)];(x#sub[i];) 差异较大。这使得这些模型难以比较。这正是我们接下来要讨论的问题。

==== 稳健化表示学习

为处理具有不同幂方差参数的网络方法缺乏可比性这一缺点，我们可以尝试学习一种能够同时拟合不同模型的表示。这一思想在网络建模中的实现相当直接。我们选择上述深度为 d = 3 的网络，它在最后一个 FN 层中给出新的（学习到的）表示 z#sub[i]; = z#super[(d:1)];(x#sub[i];)。现在的一般思想是，为这一学习到的表示设计多个输出，以拟合不同的分布模型。也就是说，在具有幂方差参数 p ∈{2, 2.5, 3} 的三个 Tweedie 损失函数的情形下，我们考虑一个三维输出映射

#eqn("11.6", $ bold(x) mapsto & (mu_(p = 2) \( bold(x) \) \, mu_(p = 2.5) \( bold(x) \) \, mu_(p = 3) \( bold(x) \))^top\
 & = (g^(- 1) chevron.l bold(beta)_2 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, g^(- 1) chevron.l bold(beta)_2.5 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, g^(- 1) chevron.l bold(beta)_3 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r)^top in bb(R)^3 \, $)

对于不同的输出参数$bold(beta)_2 \, bold(beta)_2.5 \, bold(beta)_3 in bb(R)^(q_d + 1)$。这三个期望响应 (11.6) 在 FN 层中共享网络参数$bold(w) = \( bold(w)_1^(\( 1 \)) \, dots.h \, bold(w)_(q_d)^(\( d \)) \)$，并且网络拟合应学习这些参数，使得 z#sub[i]; = z#super[(d:1)];(x#sub[i];) 对所有考虑的损失函数给出良好的表示。选择正权重 η#sub[p]; \> 0，并定义组合偏差损失函数

#eqn("11.7", $ frak(D) (bold(Y) \, \( bold(w) \, bold(beta)_2 \, bold(beta)_2.5 \, bold(beta)_3 \)) med = med sum_(p in { 2 \, 2.5 \, 3 }) eta_p / phi_p med sum_(i = 1)^n v_i med frak(d)_p (Y_i \, mu_p \( bold(x)_i \)) \, $)

针对给定的观测值 (Y#sub[i];, x#sub[i];, v#sub[i];)，1 ≤ i ≤ n。注意，单位偏差$frak(d)_p$对于不同的 p 处于不同的尺度上。我们使用（常数）权重 η#sub[p]; \> 0 来平衡这些尺度，使所有幂方差参数 p 大致同等地对总损失作出贡献，同时设 φ#sub[p]; ≡ 1（对于常数离散度可以这样做）。现在将这一方法拟合到可用的学习数据$cal(L)$。相应的 R 代码在代码清单 11.1 中给出。注意，拟合还要求我们将观测值 (Y#sub[i];, Y#sub[i];, Y#sub[i];) 复制三次，以便能够同时计算三个选定的幂方差偏差损失，见代码清单 11.1 的第 18–21 行。我们将这一模型拟合到 Swiss accident insurance 数据，结果在表 11.3 中标为 ‘multi-out’ 的行中给出。

#tab("11.3", [样本内和样本外损失（伽马损失、幂方差情形 p = 2.5 损失（以 10#super[−2]; 为单位）和逆高斯（IG）损失（以 10#super[−3]; 为单位））以及平均索赔额；这些损失采用单位离散度 φ = 1，网络损失为使用不同随机种子的 20 次运行所得偏差损失的平均值], [#tablebody[
#table(
  columns: 8,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$上的样本内损失]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$上的样本外损失]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2.5)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 3)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2.5)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 3)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[索赔]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[零模型]],
  table.cell(align: left + horizon)[3.0094],
  table.cell(align: left + horizon)[10.2208],
  table.cell(align: left + horizon)[4.6979],
  table.cell(align: left + horizon)[3.0240],
  table.cell(align: left + horizon)[10.2420],
  table.cell(align: left + horizon)[4.6931],
  table.cell(align: left + horizon)[1’774],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马网络]],
  table.cell(align: left + horizon)[1.9738],
  table.cell(align: left + horizon)[7.4556],
  table.cell(align: left + horizon)[3.8693],
  table.cell(align: left + horizon)[2.0543],
  table.cell(align: left + horizon)[7.6478],
  table.cell(align: left + horizon)[3.9211],
  table.cell(align: left + horizon)[1’748],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 2.5 网络]],
  table.cell(align: left + horizon)[1.9712],
  table.cell(align: left + horizon)[7.4128],
  table.cell(align: left + horizon)[3.8458],
  table.cell(align: left + horizon)[2.0654],
  table.cell(align: left + horizon)[7.6551],
  table.cell(align: left + horizon)[3.9178],
  table.cell(align: left + horizon)[1’739],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG 网络]],
  table.cell(align: left + horizon)[1.9977],
  table.cell(align: left + horizon)[7.4568],
  table.cell(align: left + horizon)[3.8525],
  table.cell(align: left + horizon)[2.0762],
  table.cell(align: left + horizon)[7.6682],
  table.cell(align: left + horizon)[3.9188],
  table.cell(align: left + horizon)[1’712],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马多输出（11.6）]],
  table.cell(align: left + horizon)[1.9731],
  table.cell(align: left + horizon)[7.4275],
  table.cell(align: left + horizon)[3.8519],
  table.cell(align: left + horizon)[2.0581],
  table.cell(align: left + horizon)[7.6422],
  table.cell(align: left + horizon)[3.9146],
  table.cell(align: left + horizon)[1’745],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 2.5 多输出（11.6）]],
  table.cell(align: left + horizon)[1.9736],
  table.cell(align: left + horizon)[7.4281],
  table.cell(align: left + horizon)[3.8522],
  table.cell(align: left + horizon)[2.0576],
  table.cell(align: left + horizon)[7.6407],
  table.cell(align: left + horizon)[3.9139],
  table.cell(align: left + horizon)[1’732],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG 多输出（11.6）]],
  table.cell(align: left + horizon)[1.9745],
  table.cell(align: left + horizon)[7.4295],
  table.cell(align: left + horizon)[3.8525],
  table.cell(align: left + horizon)[2.0576],
  table.cell(align: left + horizon)[7.6401],
  table.cell(align: left + horizon)[3.9134],
  table.cell(align: left + horizon)[1’705],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[多损失拟合（11.8）]],
  table.cell(align: left + horizon)[1.9677],
  table.cell(align: left + horizon)[7.4118],
  table.cell(align: left + horizon)[3.8468],
  table.cell(align: left + horizon)[2.0580],
  table.cell(align: left + horizon)[7.6417],
  table.cell(align: left + horizon)[3.9144],
  table.cell(align: left + horizon)[1’744]
)
]])

#envblock([清单 11.1 多输出 FN 网络], [
#align(center)[#image("../figures/fig_ch11_x01.png", width: 100%)]
], listing: true)

跨不同损失函数的这种同时表示学习使不同损失函数选择之间的结果更加稳定，即与分别拟合三个不同模型相比，不同输出的损失之间的变异性更小。这种稳健化情形下的预测性能似乎略优于独立情形（见粗体样本外数值）。不同损失函数之间结果的相似性（使用联合学习得到的表示 z#sub[i];）使我们能够直接比较不同 p 的相应预测变量$hat(mu)_p \( bold(x)_i \)$。

图 11.3 通过考虑黑色比值$hat(mu)_(p = 2) \( bold(x)_i \) \/ hat(mu)_(p = 2.5) \( bold(x)_i \)$和蓝色比值$hat(mu)_(p = 3) \( bold(x)_i \) \/ hat(mu)_(p = 2.5) \( bold(x)_i \)$来比较三个预测变量，即用幂方差参数 p = 2.5 的（中间）预测变量作除数。左图显示这些比值在样本内的情况，并按观测到的索赔额 Y#sub[i]; 在 x 轴上排序，深灰色和青色线给出这些比值的样条拟合。右图显示这些比值在样本外的情况，并按平均预测变量$macron(mu)_i = \( hat(mu)_(p = 2) \( bold(x)_i \) + hat(mu)_(p = 2.5) \( bold(x)_i \) + hat(mu)_(p = 3) \( bold(x)_i \) \) \/ 3$在 x 轴上排序。鉴于（11.5），我们预期幂方差参数 p 较小的模型对大额索赔过拟合更严重。从图 11.3（左）可以观察到，情况确实如此（见灰色和青色样条拟合在大额索赔处发生分叉）。也就是说，幂方差参数较小的模型对大的观测值 Y#sub[i]; 反应更敏感。图 11.3 中的比值在大额索赔时显示出高达 7% 的差异。

#fig("11.3", [三个预测变量的比值$hat(mu)_(p = 2) \( bold(x)_i \) \/ hat(mu)_(p = 2.5) \( bold(x)_i \)$（黑色）和$hat(mu)_(p = 3) \( bold(x)_i \) \/ hat(mu)_(p = 2.5) \( bold(x)_i \)$（蓝色）：（左）样本内数值，按对数化观测索赔额 Y#sub[i]; 在 x 轴上排序，深灰色和青色线给出样条拟合；（右）样本外数值，按三个预测变量的对数化平均规模在 x 轴上排序], [#image("../figures/fig_ch11_11_3.png", width: 100%)])

#envblock([注记 11.3], [
损失函数（11.7）也可以解释为正则化。例如，如果我们选择 η#sub[2]; = 1，并假设这是我们偏好的模型，那么我们可以用更多模型对该模型进行正则化，其权重 η#sub[p]; \> 0 决定正则化程度。因此，与第 6.2 节的岭正则化和 LASSO 正则化不同，此处的正则化并不直接作用于模型参数，而是作用于我们通过表示 z#sub[i]; = z#super[(d:1)];(x#sub[i];) 所学到的内容。
])

==== 利用预测优势处理模型不确定性

在 GLM 中，幂方差参数 p 通常充当超参数，即针对 p 的不同选择分别拟合不同的 GLM。随后进行模型选择，例如通过分析 Tukey–Anscombe 图、AIC、交叉验证，或研究样本外预测优势。在神经网络中，我们不应使用 AIC，因为我们既没有简约的网络参数，也不使用 MLE。这里，我们重点关注网络预测器的预测优势（基于所选择的不同幂方差参数）。如果我们主要希望得到一个能提供最优预测优势的模型，就不应像 (11.7) 中那样考虑三个不同输出，而应将同一输出拟合到不同损失函数；所需改动极小，见清单 11.2。具体而言，考虑一个具有一个输出 μ(x#sub[i];) 的 FN 网络，但同时在不同所选损失函数上评估该输出。

#eqn("11.8", $ frak(D) (bold(Y) \, bold(theta.alt)) med = med sum_(p in { 2 \, 2.5 \, 3 }) eta_p / phi_p med sum_(i = 1)^n v_i med frak(d)_p (Y_i \, mu \( bold(x)_i \)) . $)

与 (11.7) 不同，这里我们只有一个 FN 网络回归函数 x#sub[i];↦μ(x#sub[i];)。

#envblock([清单 11.2 用于多个损失的单输出 FN 网络], [
#align(center)[#image("../figures/fig_ch11_x02.png", width: 100%)]
], listing: true)

我们在表 11.3 的最后一行给出结果，该行称为“multi-loss”。在我们的情形中，该方法（样本外）竞争力略弱；然而，由于需要同时为多个损失函数获得良好的回归函数，它对异常值较不敏感。当然，这种多损失拟合方法并不限于不同的幂方差参数。如定理 4.19 所述，Bregman 散度是均值估计仅有的一致损失函数，而单位偏差是 Bregman 散度的例子。预测优势现在表明，只要任何 Bregman 散度能够反映模型（以及观测数据）的预期性质，我们就可以在清单 11.2 中将其选作损失函数；否则收敛性质会较差，另见下文第 11.1.4 节。例如，我们可通过额外考虑负二项模型的偏差损失来使泊松索赔次数模型更稳健，该损失同时也能评估过度离散。

==== 唠叨预测器

表 11.3 中的损失数值是在不同随机种子下对梯度下降算法进行 20 次不同运行后取平均的偏差损失（为获得稳定结果）。与其对损失取平均，我们应通过对预测器取平均来改进模型，然后在这些平均预测器上计算损失；这正是唠叨预测器 (7.44) 的方案。我们计算同时拟合到不同损失函数的模型的唠叨预测器（表 11.3 的“multi-output”和“multi-loss”行）。所得唠叨预测器报告于表 11.4。该表表明我们明显偏好唠叨预测器。同时损失拟合 (11.8) 对唠叨预测器给出了最佳样本外结果，见表 11.4 最后一行。

#tab("11.4", [样本内和样本外损失（伽马损失、幂方差情形 p = 2.5 损失（以 10#super[−2]; 计）和逆高斯（IG）损失（以 10#super[−3]; 计））以及平均索赔额；损失采用单位离散度 φ = 1], [#tablebody[
#table(
  columns: 8,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(L)$的样本内损失]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[$cal(T)$的样本外损失]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2.5)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 3)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2.5)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 3)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[索赔]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[零模型]],
  table.cell(align: left + horizon)[3.0094],
  table.cell(align: left + horizon)[10.2208],
  table.cell(align: left + horizon)[4.6979],
  table.cell(align: left + horizon)[3.0240],
  table.cell(align: left + horizon)[10.2420],
  table.cell(align: left + horizon)[4.6931],
  table.cell(align: left + horizon)[1’774],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马多输出（11.6）]],
  table.cell(align: left + horizon)[1.9731],
  table.cell(align: left + horizon)[7.4275],
  table.cell(align: left + horizon)[3.8519],
  table.cell(align: left + horizon)[2.0581],
  table.cell(align: left + horizon)[7.6422],
  table.cell(align: left + horizon)[3.9146],
  table.cell(align: left + horizon)[1’745],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 2.5 多输出（11.6）]],
  table.cell(align: left + horizon)[1.9736],
  table.cell(align: left + horizon)[7.4281],
  table.cell(align: left + horizon)[3.8522],
  table.cell(align: left + horizon)[2.0576],
  table.cell(align: left + horizon)[7.6407],
  table.cell(align: left + horizon)[3.9139],
  table.cell(align: left + horizon)[1’732],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG 多输出（11.6）]],
  table.cell(align: left + horizon)[1.9745],
  table.cell(align: left + horizon)[7.4295],
  table.cell(align: left + horizon)[3.8525],
  table.cell(align: left + horizon)[2.0576],
  table.cell(align: left + horizon)[7.6401],
  table.cell(align: left + horizon)[3.9134],
  table.cell(align: left + horizon)[1’705],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[多损失拟合（11.8）]],
  table.cell(align: left + horizon)[1.9677],
  table.cell(align: left + horizon)[7.4118],
  table.cell(align: left + horizon)[3.8468],
  table.cell(align: left + horizon)[2.0580],
  table.cell(align: left + horizon)[7.6417],
  table.cell(align: left + horizon)[3.9144],
  table.cell(align: left + horizon)[1’744],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马多输出与 nagging]],
  table.cell(align: left + horizon)[1.9486],
  table.cell(align: left + horizon)[7.3616],
  table.cell(align: left + horizon)[3.8202],
  table.cell(align: left + horizon)[2.0275],
  table.cell(align: left + horizon)[7.5575],
  table.cell(align: left + horizon)[3.8864],
  table.cell(align: left + horizon)[1’745],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 2.5 多输出与 nagging]],
  table.cell(align: left + horizon)[1.9496],
  table.cell(align: left + horizon)[7.3640],
  table.cell(align: left + horizon)[3.8311],
  table.cell(align: left + horizon)[2.0276],
  table.cell(align: left + horizon)[7.5578],
  table.cell(align: left + horizon)[3.8864],
  table.cell(align: left + horizon)[1’732],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG 多输出与 nagging]],
  table.cell(align: left + horizon)[1.9510],
  table.cell(align: left + horizon)[7.3666],
  table.cell(align: left + horizon)[3.8320],
  table.cell(align: left + horizon)[2.0281],
  table.cell(align: left + horizon)[7.5583],
  table.cell(align: left + horizon)[3.8865],
  table.cell(align: left + horizon)[1’705],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[带 nagging 的多损失]],
  table.cell(align: left + horizon)[1.9407],
  table.cell(align: left + horizon)[7.3403],
  table.cell(align: left + horizon)[3.8236],
  table.cell(align: left + horizon)[2.0244],
  table.cell(align: left + horizon)[7.5490],
  table.cell(align: left + horizon)[3.8837],
  table.cell(align: left + horizon)[1’744]
)
]])

图11.4展示了不同偏差损失（单位离散度）下多损失 nagging 预测器的 Tukey–Anscombe 图。同样，p = 2.5 的情形最接近具有常数离散度，其他情形将需要对 φ(x) 进行离散度建模。

#fig("11.4", [表11.4中多损失 nagging 预测器在不同幂方差参数下的偏差残差的 Tukey–Anscombe 图：（左）伽马偏差 p = 2，（中）幂方差偏差 p = 2.5，（右）逆高斯偏差 p = 3；青色线显示偏差残差的估计标准差的两倍随对数化估计均值$hat(mu)$的大小变化的函数], [#image("../figures/fig_ch11_11_4.png", width: 100%)])

图11.5展示了多损失 nagging 预测器的经验自动校准性质。该自动校准性质按代码清单7.8计算。我们观察到自动校准性质相当准确地成立。仅当索赔预测值$hat(mu) \( bold(x)_i \)$高于 10’000 CHF（图11.5中的竖直虚线）时，拟合均值会低估观测到的平均索赔额。这（仅）影响所有索赔的1.7%，并且可按例7.19所述进行校正。

#fig("11.5", [索赔额预测器的经验自动校准性质；蓝色曲线显示多损失 nagging 预测器$hat(mu) \( bold(x)_i \)$的经验密度], [#image("../figures/fig_ch11_11_5.png", width: 76%)])

=== 11.1.3　实验：深度离散度建模

由图11.4中的 Tukey–Anscombe 图，我们得出结论：离散度也需要回归建模，因为离散度在整个预期索赔额范围内似乎并非恒定。因此，我们探索一种双 FN 网络模型，其思想类似于第5.5节的双 GLM。因此，我们假设在 Tweedie 族内工作，采用幂方差参数 p ≥ 2，单位偏差由 (11.2)–(11.3) 给出。鞍点近似 (5.59) 为我们给出

#dmath($ f \( y \; theta \, v \/ phi \) med approx med (frac(2 pi phi, v) V \( y \))^(- 1 \/ 2) exp {- frac(1, 2 phi \/ v) med frak(d)_p \( y \, mu \)} \, $)

其中幂方差函数为 V (y) = y#super[p];。该鞍点近似针对 Y = X∕ω = Xφ∕v 以再生形式表述。这需要用未知的 φ 对观测值 X 进行缩放以得到 Y。在第5.5.4节中，我们已说明如何解决该问题。在本节中，我们提出一种不同的方案，它在网络拟合中更稳健，并受益于$frak(d)_p$的 b-齐次性，见 (11.4)。

我们考虑变量变换 y↦x = yω = yv∕φ。在绝对连续情形 p ≥ 2 下，这给出近似

#dmath($ f \( x \; theta \, v \/ phi \) & approx & (frac(2 pi phi^(1 + p), v^(1 + p)) V \( x \))^(- 1 \/ 2) exp {- frac(1, 2 phi \/ v) med frak(d)_p (frac(x phi, v) \, frac(mu phi v, phi v))} phi / v\
 &= (frac(2 pi phi^(p - 1), v^(p - 1)) V \( x \))^(- 1 \/ 2) exp {- frac(1, 2 phi^(p - 1) \/ v^(p - 1)) med frak(d)_p (x \, mu_p)} \, $)

其中 X = Y v∕φ 的均值为 μ#sub[p]; = μv∕φ。我们设 ϕ = −1∕φ#super[p−1]; \< 0。这给出近似

#eqn("11.9", $ ell_X \( mu_p \, phi.alt \) med approx med frac(v^(p - 1) frak(d)_p \( X \, mu_p \) phi.alt - (- upright(l o g) (- phi.alt)), 2) - 1 / 2 upright(l o g) (frac(2 pi, v^(p - 1)) V \( X \)) . $)

对于给定的均值 μ#sub[p];，我们在右侧再次得到一个伽马近似，但我们对离散度作不同缩放。这给出近似一阶矩

#dmath($ bb(E)_phi.alt [v^(p - 1) theta.alt_p \( X \, mu_p \) divides mu_p] approx kappa'_2 \( phi.alt \) = - 1 \/ phi.alt = phi.alt^(p - 1) =^(upright("def.")) phi_p . $)

该建模的其余部分类似于第5.5.3节的残差最大似然方法。即，我们建立两个 FN 网络回归函数

#dmath($ bold(x) mapsto mu_p \( bold(x) \) #h(2em) upright(" 且 ") #h(2em) bold(x) mapsto phi_p \( bold(x) \) = kappa'_2 \( phi.alt \( bold(x) \) \) = - 1 \/ phi.alt \( bold(x) \) . $)

参数拟合通过交替拟合 μ#sub[p];(x) 和 φ#sub[p];(x) 的网络参数来实现，另见第5.5.4节。我们通过将离散参数设为常数$hat(phi)_p^(\( 0 \)) \( bold(x) \) equiv upright(c o n s t)$来开始迭代。在这种情况下，离散参数在得分方程中消去，均值$hat(mu)_p^(\( 1 \)) \( bold(x) \)$可以在不显式知道（常数）离散参数$hat(phi)_p^(\( 0 \))$的情况下估计；这恰好给出上一节11.1.2的结果。然后，对 t ≥ 1 迭代该过程。对于给定的均值估计$hat(mu)_p^(\( t \)) \( bold(x) \)$，我们得到偏差$v^(p - 1) frak(d)_p \( X \, hat(mu)_p^(\( t \)) \( bold(x) \) \)$，这使我们能够从近似伽马模型 (11.9) 估计$hat(phi)_p^(\( t \)) \( bold(x) \)$；对于给定的离散参数$hat(phi)_p^(\( t \)) \( bold(x) \)$，我们从观测 X 对应的 Tweedie 模型估计$hat(mu)_p^(\( t + 1 \)) \( bold(x) \)$。

#envblock([例 11.4], [
我们重新审视第11.1.2节的瑞士事故保险数据示例，并使用稳健化表示学习方法 (11.7)，同时拟合幂方差参数 p = 2、2.5、3 的 Tweedie 模型。初始校准步骤针对常数离散参数$hat(phi)_p^(\( 0 \)) \( bold(x) \) equiv upright(c o n s t)$进行，并提供估计均值$hat(mu)_p^(\( 1 \)) \( bold(x) \)$，如图11.3所示。出于稳定性原因，我们选择 nagging 预测器，对具有20个不同随机种子的20次不同 SGD 运行取平均。这些估计均值$hat(mu)_p^(\( 1 \)) \( bold(x) \)$给出偏差$v^(p - 1) frak(d)_p \( X \, hat(mu)_p^(\( 1 \)) \( bold(x) \) \)$。

利用这些偏差，我们能够对 t ≥ 1 交替进行离散参数和均值估计。对于给定的均值$hat(mu)_p^(\( t \)) \( bold(x) \)$、p = 2、2.5、3，我们建立一个深度 FN 网络 x↦z#super[(d:1)];(x)，用于对 p = 2、2.5、3 实现稳健化的深度离散参数学习 φ#sub[p];(x)。在对数连接选择下，我们考虑具有多个输出的回归函数

#eqn("11.10", $ bold(x) mapsto & (phi_(p = 2) \( bold(x) \) \, phi_(p = 2.5) \( bold(x) \) \, phi_(p = 3) \( bold(x) \))^top\
 & = (exp chevron.l bold(alpha)_2 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, exp chevron.l bold(alpha)_2.5 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, exp chevron.l bold(alpha)_3 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r)^top in bb(R)_(+)^3 \, $)

针对不同的输出参数$bold(alpha)_2 \, bold(alpha)_2.5 \, bold(alpha)_3 in bb(R)^(q_d + 1)$。这三个离散响应 (11.10) 在 z#super[(d:1)]; 的 FN 层中共享公共网络参数$tilde(bold(w)) = \( tilde(bold(w))_1^(\( 1 \)) \, dots.h \, tilde(bold(w))_(q_d)^(\( d \)) \)$。网络拟合针对不同的幂方差参数同时学习这些参数。选择正权重$tilde(eta)_p > 0$，并定义组合偏差损失函数（基于伽马模型 κ#sub[2];，且离散参数为2）

#eqn("11.11", $ frak(D) (frak(d) \( bold(X) \, hat(bold(mu))^(\( t \)) \) \, \( tilde(bold(w)) \, bold(alpha)_2 \, bold(alpha)_2.5 \, bold(alpha)_3 \)) = sum_(p in { 2 \, 2.5 \, 3 }) tilde(eta)_p / 2 med sum_(i = 1)^n frak(d)_2 (v_i^(p - 1) frak(d)_p \( X_i \, hat(mu)_p^(\( t \)) \( bold(x)_i \) \) \, phi_p \( bold(x)_i \)) \, $)

其中 X = (X#sub[1];, …, X#sub[n];) 收集未缩放观测 X#sub[i]; = Y#sub[i]; v#sub[i];∕φ#sub[i];。因此，对所有幂方差参数 p = 2、2.5、3，我们针对观测偏差（观测值）$v_i^(p - 1) frak(d)_p \( X_i \, hat(mu)_p^(\( t \)) \( bold(x)_i \) \)$拟合伽马模型$frak(d)_2 \( dot.op \, dot.op \) \/ 2$，从而得到估计的离散参数$hat(phi)_p^(\( t \)) \( bold(x)_i \)$。该拟合步骤由清单11.1的 R 代码实现，其中第20行的损失均由伽马偏差损失 (11.11) 给出，而偏差$v_i^(p - 1) frak(d)_p \( X_i \, hat(mu)_p^(\( t \)) \( bold(x)_i \) \)$充当响应（观测值）。

在下一步中，我们根据上一步估计的离散参数$hat(phi)_p^(\( t \)) \( bold(x)_i \)$更新均值估计$hat(mu)_p^(\( t + 1 \)) \( bold(x)_i \)$。这要求我们针对给定的异质离散参数优化期望响应 (11.6)。因此，我们考虑正权重 η#sub[p]; \> 0 下的损失函数，见 (11.7)，

#eqn("11.12", $ frak(D) (bold(X) \, hat(bold(phi))^(\( t \)) \, \( bold(w) \, bold(beta)_2 \, bold(beta)_2.5 \, bold(beta)_3 \)) = sum_(p in { 2 \, 2.5 \, 3 }) eta_p med sum_(i = 1)^n frac(v_i^(p - 1), hat(phi)_p^(\( t \)) \( bold(x)_i \)) med frak(d)_p (X_i \, mu_p \( bold(x)_i \)) . $)

我们通过对该方法在 t ≥ 1 时进行迭代来拟合该模型：从第11.1.2节的预测变量出发，这些预测变量为我们提供首次均值估计$hat(mu)_p^(\( 1 \)) \( bold(x)_i \)$。基于这些均值估计，我们迭代对$hat(phi)_p^(\( t \)) \( bold(x)_i \)$和$hat(mu)_p^(\( t \)) \( bold(x)_i \)$的稳健化估计。我们给出一些说明：

#numlist((
[
1\.
我们分别使用稳健化版本 (11.11) 和 (11.12)，其中我们分别在均值网络和离散度网络的最后一层 FN 层中，在共同学习到的表示 z#sub[i]; = z#super[(d:1)];(x#sub[i];) 上同时拟合所有幂方差参数 p = 2, 2.5, 3。
],
[
2\.
对于均值 μ 和离散度 φ 建模的两个 FN 网络，我们使用相同的深度为 d = 3 的网络架构，其 FN 层分别有 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10) 个神经元，采用双曲正切激活函数，并对输出采用对数连接。这两个网络仅分别在网络参数 (w, β#sub[2];, β#sub[2.5];, β#sub[3];) 和$\( tilde(bold(w)) \, bold(alpha)_2 \, bold(alpha)_2.5 \, bold(alpha)_3 \)$上有所不同。
],
[
3\.
在拟合时，我们使用 SGD 的 nadam 版本。对于早停，我们使用训练数据$cal(U)$与验证数据$cal(V)$的 8:2 划分。
],
[
4\.
为确保 t ≥ 1 的各个 SGD 运行之间的一致性，我们将第 t 次循环学习到的网络参数用作第 t + 1 次循环的初始值。这分别保证了对数似然和损失函数在迭代过程中的单调性，不过 SGD 中的随机小批量可能会破坏这种单调性。
],
[
5\.
为减少 SGD 拟合中的随机性因素，我们使用不同种子运行该迭代过程 20 次，并在表 11.5 中针对每个 t 输出对$hat(mu)_p^(\( t \)) \( bold(x)_i \)$和$hat(phi)_p^(\( t \)) \( bold(x)_i \)$的 nagging 预测变量，其为 20 次运行的平均值。
#tab("11.5", [Gamma 模型 p = 2、幂方差参数 p = 2.5 模型和逆高斯模型 p = 3 的均值$hat(mu)_p^(\( t \))$与离散度$hat(phi)_p^(\( t \))$估计的迭代：数值对应于$- 2 ell_(bold(X)) \( hat(mu)_p^(\( t \)) \, hat(phi)_p^(\( t \)) \)$；最后一行用 2 ⋅ 2 ⋅ 812 = 3′248 对$- 2 ell_(bold(X)) \( hat(mu)_p^(\( t \)) \, hat(phi)_p^(\( t \)) \)$进行校正（均值与离散度 FN 网络中所用参数数量的两倍）], [#tablebody[
#table(
  columns: 4,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[迭代]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[− 2 ⋅ 对数似然]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[t]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Gamma p = 2]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[幂方差 p = 2.5]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[逆高斯 p = 3]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$\( hat(mu)^(\( 1 \)) \, hat(phi)^(\( 0 \)) \)$]],
  table.cell(align: left + horizon)[4’722’961],
  table.cell(align: left + horizon)[4’635’038],
  table.cell(align: left + horizon)[4’644’869],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$\( hat(mu)^(\( 1 \)) \, hat(phi)^(\( 1 \)) \)$]],
  table.cell(align: left + horizon)[4’702’247],
  table.cell(align: left + horizon)[4’622’097],
  table.cell(align: left + horizon)[4’617’593],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$\( hat(mu)^(\( 2 \)) \, hat(phi)^(\( 1 \)) \)$]],
  table.cell(align: left + horizon)[4’701’234],
  table.cell(align: left + horizon)[4’621’123],
  table.cell(align: left + horizon)[4’616’869],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$\( hat(mu)^(\( 2 \)) \, hat(phi)^(\( 2 \)) \)$]],
  table.cell(align: left + horizon)[4’700’686],
  table.cell(align: left + horizon)[4’620’845],
  table.cell(align: left + horizon)[4’616’588],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[“AIC”]],
  table.cell(align: left + horizon)[4’703’978],
  table.cell(align: left + horizon)[4’624’137],
  table.cell(align: left + horizon)[4’619’880]
)
]])
]
,))

我们在两个循环中迭代该算法，结果见表 11.5。我们观察到，对 t ≥ 1 迭代拟合算法会使$- 2 ell_(bold(X)) \( hat(mu)_p^(\( t \)) \, hat(phi)_p^(\( t \)) \)$减小。对于 AIC，我们需要用 MLE 估计参数数量的两倍来校正负对数似然的两倍。我们在此也作相应调整，尽管这一校正并未得到任何理论证明，因为我们并非使用 MLE，也没有一个用于均值和离散度估计的简约模型。尽管如此，我们得到的值小于表 11.1 中的值，这支持使用这一更复杂的双 FN 网络模型。

比较三个幂方差参数模型后，我们现在更偏好逆高斯模型，因为它具有最大的对数似然。请注意，我们直接比较所有幂方差模型，因为所有模型的复杂度相同（它们仅在所选的幂方差参数上不同），并且联合稳健化拟合对所有幂方差参数模型采用相同的停止规则。通过比较样本外对数似然也得到相同结果。请注意，这里我们不比较偏差损失，因为单位偏差并非为在向量值参数族中估计参数而设计；我们将离散度建模为第二个参数。

接下来，我们研究估计的离散度$hat(phi)_p \( bold(x)_i \)$作为估计均值$hat(mu)_p \( bold(x)_i \)$的函数。我们对$hat(phi)_p \( bold(x)_i \)$关于$hat(mu)_p \( bold(x)_i \)$拟合样条，并得到与图 11.4 中的青色线条几乎完全吻合的估计值。这提供了概念验证，表明离散度回归模型能够找到作为期望均值函数的正确离散度水平。

利用均值和离散度估计，我们可以计算按离散度缩放的偏差残差

#eqn("11.13", $ r_i^D = "sign" \( X_i - hat(mu)_p \( bold(x)_i \) \) sqrt(v_i^(p - 1) frak(d) \( X_i \, hat(mu)_p \( bold(x)_i \) \) \/ hat(phi)_p \( bold(x)_i \)) . $)

这进而使我们能够给出所考虑的三种幂方差参数下的 Tukey–Anscombe 图。

相应的图见图 11.6；与图 11.4 的区别在于，后者考虑单位离散度，而前者按离散度的平方根对残差进行缩放；注意在本例中 v#sub[i]; ≡ 1。通过按离散度的平方根进行缩放，所得的偏差残差$r_i^(upright(D))$应大致具有单位标准差。从图 11.6 中我们观察到情况确实如此，青色线显示了偏差残差$r_i^(upright(D))$的两倍标准差的样条拟合。这些样条的幅度为 2，验证了单位标准差性质。此外，青色线大致水平，这表明离散度估计和缩放对所有期望索赔额$hat(mu)_p \( bold(x)_i \)$均有效。三个不同的幂方差参数 p = 2、2.5、3 在残差的下尾和上尾表现出不同行为（围绕图 11.6 中的橙色水平零线集中），这对应于所选模型的不同分布性质。

#fig("11.6", [给出联合拟合均值参数$hat(mu)_p \( bold(x)_i \)$与离散参数$hat(phi)_p \( bold(x)_i \)$的模型的离散度标度偏差残差$r_i^(upright(D))$（11.13）的 Tukey–Anscombe 图：（左）伽马模型，（中）幂方差参数 p = 2.5 模型，（右）逆高斯模型；青色线对应 2 个标准差], [#image("../figures/fig_ch11_11_6.png", width: 100%)])

我们进一步分析伽马模型和逆高斯模型。注意，对于一般幂方差参数 p ≠ 0, 1, 2, 3，幂方差模型的分析更为困难，因为 EDF 密度和 EDF 分布函数均没有闭式形式。为分析伽马模型和逆高斯模型，我们从估计的模型模拟观测值$X_t^(upright(s i m))$，t = 1, …, T（使用样本外特征$bold(x)_t^dagger$，这些特征来自测试数据$cal(T)$），并将其与真实样本外观测值$X_t^dagger$进行比较。图 11.7 展示了对数尺度上伽马模型（左）和逆高斯模型（右）的结果。若黑点位于红色对角线上（彩色版本中），则已获得良好拟合，因为此时模拟数据与观测数据具有相似特征。逆高斯模型的拟合似乎相当好。

#fig("11.7", [（左）伽马模型：对数尺度上的观测值与模拟值；（中）伽马模型：估计的形状参数$hat(alpha)_t^dagger = 1 \/ hat(phi)_2 \( bold(x)_t^dagger \) < 1$，1 ≤ t ≤ T；（右）逆高斯模型：对数尺度上的观测值与模拟值], [#image("../figures/fig_ch11_11_7.png", width: 100%)])

另一方面，我们发现伽马模型的拟合较差，尤其是在下尾。这支持表 11.5 的 AIC 值。伽马模型的问题在于，数据比伽马模型所能实现的更重尾。因此，伽马模型中的离散参数估计值$hat(phi)_2 \( bold(x)_t^dagger \)$通过取大于 1 的值来对此进行补偿。离散参数大于 1 意味着伽马模型中的形状参数为$hat(alpha)_t^dagger = 1 \/ hat(phi)_2 \( bold(x)_t^dagger \) < 1$，所得伽马密度严格递减，见图 2.1。若从该模型进行模拟，我们会得到许多观测值$X_t^(upright(s i m))$接近零（来自严格递减的密度）。这可以从图 11.7（左）图形的左下部看出，提示我们有许多观测值满足$X_t^dagger in \( 0 \, 1 \)$，或在对数尺度上满足$upright(l o g) \( X_t^dagger \) < 0$。然而，该图表明真实数据中并非如此。图 11.7（中）展示了测试数据上估计的形状参数$hat(alpha)_t^dagger$的箱线图，1 ≤ t ≤ T，验证了测试数据$cal(T)$中的大多数保险保单得到的形状参数$hat(alpha)_t^dagger$小于 1。

我们得出结论：逆高斯双 FN 网络模型似乎对该数据表现良好，因此我们优先选择该模型。$square.filled.medium$
])

=== 11.1.4　伪极大似然估计量

这一简短小节为模型不确定性和模型误设下的参数估计提供了数学基础。我们总结 Gourieroux 等人\[168\] 的结果，并在本节不给出任何证明。假设实值观测 Y#sub[i];，1 ≤ i ≤ n，由以下模型生成

#eqn("11.14", $ Y_i = mu_(zeta_0) \( bold(x)_i \) + epsilon_i \, $)

其中（真实）参数为$zeta_0 in Lambda subset bb(R)^r$，特征为$bold(x)_i in cal(X) subset.eq { 1 } times bb(R)^q$，且噪声随机变量 (ε#sub[i];)#sub[1≤i≤n]; 的条件分布满足条件独立性$p_epsilon \( epsilon_1 \, dots.h \, epsilon_n \| bold(x)_1 \, dots.h \, bold(x)_n \) = product_(i = 1)^n p_epsilon \( epsilon_i \| bold(x)_i \)$。记 p#sub[x];(x) 为特征 x 的保单组合分布。因此，在 (11.14) 下，随机选取的保单的索赔额 Y 由联合概率测度 p#sub[𝜖,x];(ε, x) = p#sub[ε];(ε|x)p#sub[x];(x) 生成。以下陈述成立所需的技术假设在本节末尾的假设 11.9 中给出。

令 F#sub[0];(⋅|x#sub[i];) 表示给定 x#sub[i]; 时 Y#sub[i]; 的真实条件分布。通常，这一（真实）条件分布是未知的。假设其提供前两个条件矩

#dmath($ bb(E)_(zeta_0) [Y_i\| bold(x)_i] = mu_(zeta_0) \( bold(x)_i \) #h(2em) upright(" 且 ") #h(2em) upright(V a r)_(zeta_0) (Y_i\| bold(x)_i) = sigma_0^2 \( bold(x)_i \) . $)

因此，假设$epsilon_i \| zws_(bold(x)_i)$均值为零，条件方差为$sigma_0^2 \( bold(x)_i \)$，见 (11.14)。我们的目标是基于观测的条件分布 F#sub[0];(⋅|x) 未知这一事实，估计（真实）参数 ζ#sub[0]; ∈ Λ。始终假设参数可识别性，即若$mu_(zeta_1) \( bold(x) \) = mu_(zeta_2) \( bold(x) \)$，p#sub[x];-a.s. 成立，则 ζ#sub[1]; = ζ#sub[2];。以下估计量称为伪最大似然估计量（PMLE）

#eqn("11.15", $ hat(bold(zeta))_n^(upright("PMLE")) = arg min_(bold(zeta) in Lambda) 1 / n sum_(i = 1)^n frak(d) \( Y_i \, mu_(bold(zeta)) \( bold(x)_i \) \) \, $)

其中$frak(d) \( y \, mu \)$是（预先选定的）单参数线性指数离散族（EDF）的单位偏差，该 EDF 由与原随机变量 (11.14) 相同的参数空间$Lambda subset bb(R)^r$参数化；注意 Λ 不是所选 EDF 的有效域 Θ。$hat(zeta)_n^(upright(P M L E))$被称为 PMLE，因为它是 ζ#sub[0]; ∈ Λ 的 MLE，但并非在正确模型中，因为 (11.15) 中预先选定的 EDF 通常不同于（未知的）真实条件分布 F#sub[0];(⋅|x)。尽管如此，我们仍可能希望找到真实参数 ζ#sub[0];，但可能以较慢的渐近速率。这正是接下来定理将要陈述的内容。

#envblock([定理 11.5（Gourieroux 等人\[168\] 的定理 1）], [
记预先选定的 EDF（具有累积量函数 κ）的对偶均值参数空间，并假设对所有$bold(x) in cal(X)$和 ζ ∈ Λ，有$mu_zeta \( bold(x) \) in cal(M)$。令下面的假设 11.9 成立。PMLE $hat(zeta)_n^(upright(P M L E))$是 ζ#sub[0]; 的强相合估计，即当 n →∞ 时它几乎必然（a.s.）收敛。
])

该定理告诉我们，可以在预先选定的 EDF（它可能不同于真实数据模型）中执行 MLE，并且渐近地找到数据模型 F#sub[0];(⋅|x) 的真实参数 ζ#sub[0];。当然，这利用了任意单位偏差$frak(d)$都是均值估计的严格相合损失函数这一事实，见定理 4.19。我们不仅得到相合性，而且以下定理还给出了收敛速率。

#envblock([定理 11.6（Gourieroux 等人\[168\] 的定理 3）], [
设定与定理 11.5 相同的假设。PMLE $hat(zeta)_n^(upright(P M L E))$具有以下渐近行为

#dmath($ sqrt(n) (hat(bold(zeta))_n^(upright("PMLE")) - bold(zeta)_0) arrow.r.double cal(N) (0 \, cal(I)^(*) \( bold(zeta)_0 \)^(- 1) Sigma \( bold(zeta)_0 \) cal(I)^(*) \( bold(zeta)_0 \)^(- 1)) #h(2em) upright("对所有 ") n arrow.r oo \, $)

其中下列矩阵在 ζ = ζ#sub[0]; 处求值

#dmath($ cal(I)^(*) \( bold(zeta) \) & = bb(E)_(bold(x)) [cal(I)^(*) \( bold(zeta) \; bold(x) \)] = bb(E)_(bold(x)) [J \( bold(zeta) \; bold(x) \)^top kappa'' \( h \( mu_(bold(zeta)) \( bold(x) \) \) \) J \( bold(zeta) \; bold(x) \)] in bb(R)^(r times r) \,\
Sigma \( bold(zeta) \) & = bb(E)_(bold(x)) [J \( bold(zeta) \; bold(x) \)^top sigma_0^2 \( bold(x) \) J \( bold(zeta) \; bold(x) \)] in bb(R)^(r times r) \, $)

其中 h = (κ′)#super[−1]; 是预先选定的 EDF 的典范连接，并且对于给定特征 x，作变量替换 ζ↦θ = θ(ζ) = h(μ#sub[ζ];(x)) ∈ Θ，其雅可比为

#dmath($ J \( bold(zeta) \; bold(x) \) = (frac(partial, partial zeta_k) h \( mu_(bold(zeta)) \( bold(x) \) \))_(1 lt.eq k lt.eq r) = frac(1, kappa'' \( h \( mu_(bold(zeta)) \( bold(x) \) \) \)) (nabla_(bold(zeta)) mu_(bold(zeta)) \( bold(x) \))^top in bb(R)^(1 times r) . $)
])

注意，$cal(I)^(*) \( zeta \)$将（所选 EDF 的）Fisher 信息$cal(I)^(*) \( zeta \; bold(x) \)$对特征分布 p#sub[x]; 取平均。该定理可视为将 (3.36) 推广到回归情形。定理 11.6 给出了 PMLE 的渐近正态性，所得渐近方差取决于预先选定的 EDF 与真实数据分布 F#sub[0];(⋅|x) 的匹配程度。以下引理对应于 Gourieroux 等\[168\] 中的性质 5。

#envblock([引理 11.7], [
定理 11.6 中的渐近方差具有下界，令 ζ = ζ#sub[0]; 且$sigma^2 \( bold(x) \) = sigma_0^2 \( bold(x) \)$，

#dmath($ cal(I)^(*) \( bold(zeta) \)^(- 1) Sigma \( bold(zeta) \) cal(I)^(*) \( bold(zeta) \)^(- 1) gt.eq cal(H) \( bold(zeta) \) = bb(E)_(bold(x)) [nabla_(bold(zeta)) mu_(bold(zeta)) \( bold(x) \) sigma^(- 2) \( bold(x) \) (nabla_(bold(zeta)) mu_(bold(zeta)) \( bold(x) \))^top]^(- 1) in bb(R)^(r times r) . $)
])

#envblock([证明], [
我们令 τ#super[2];(x) = κ″(h(μ#sub[ζ];(x)))。我们有。以下矩阵是半正定的，并且满足

#dmath($ & bb(E)_(bold(x)) \[[cal(I)^(*) \( bold(zeta) \)^(- 1) J \( bold(zeta) \; bold(x) \)^top - cal(H) \( bold(zeta) \) J \( bold(zeta) \; bold(x) \)^top tau^2 \( bold(x) \) sigma^(- 2) \( bold(x) \)] sigma^2 \( bold(x) \)\
 & #h(2em) #h(2em) times [cal(I)^(*) \( bold(zeta) \)^(- 1) J \( bold(zeta) \; bold(x) \)^top - cal(H) \( bold(zeta) \) J \( bold(zeta) \; bold(x) \)^top tau^2 \( bold(x) \) sigma^(- 2) \( bold(x) \)]^top\]\
 & = cal(I)^(*) \( bold(zeta) \)^(- 1) Sigma \( bold(zeta) \) cal(I)^(*) \( bold(zeta) \)^(- 1) - cal(H) \( bold(zeta) \) cal(I)^(*) \( bold(zeta) \) cal(I)^(*) \( bold(zeta) \)^(- 1) - cal(I)^(*) \( bold(zeta) \)^(- 1) cal(I)^(*) \( bold(zeta) \) cal(H) \( bold(zeta) \) + cal(H) \( bold(zeta) \) cal(H) \( bold(zeta) \)^(- 1) cal(H) \( bold(zeta) \)\
 & = cal(I)^(*) \( bold(zeta) \)^(- 1) Sigma \( bold(zeta) \) cal(I)^(*) \( bold(zeta) \)^(- 1) - cal(H) \( bold(zeta) \) . $)

这就证明了该结论。□
])

定理 11.6 和引理 11.7 告诉我们，如果基于单参数线性 EDF 用 PMLE 估计未知模型 F#sub[0];(⋅|x) 的参数 ζ#sub[0];，那么当所选 EDF 的方差$V \( mu_(zeta_0) \( bold(x) \) \) = kappa'' \( h \( mu_(zeta_0) \( bold(x) \) \) \)$与真实数据模型的方差$sigma_0^2 \( bold(x) \)$能相匹配时，我们得到最小的渐近方差。例如，若已知真实模型中的方差表现为$sigma_0^2 \( bold(x) \) = mu_(zeta_0)^3 \( bold(x) \)$，则应为 PMLE 选择方差函数为 V (μ) = μ#super[3]; 的逆高斯模型。

如果单参数线性 EDF 的成员不能完全匹配真实数据的方差结构，我们可以转而关注如第 5.5.1 节所述的离散参数子模型。假设真实数据的方差结构为

#dmath($ upright(V a r)_(zeta_0) \( Y_i \| bold(x)_i \) = sigma_0^2 \( bold(x)_i \) = 1 / v_i s_(alpha_0)^2 \( bold(x)_i \) \, $)

对于涉及（真实）回归参数 α#sub[0]; 和风险暴露 v#sub[i]; \> 0 的回归函数$bold(x) mapsto s_(alpha_0)^2 \( bold(x) \)$。若选择固定的 EDF，则有对数似然函数

#dmath($ \( mu \, phi \) med mapsto med ell_Y \( mu \, phi \; v \) = v / phi [Y h \( mu \) - kappa \( h \( mu \) \)] + a \( y \; v \/ phi \) . $)

将真实数据模型的方差结构与此预先指定的 EDF 中的方差相等同，我们得到依赖于特征的离散参数

#eqn("11.16", $ phi \( bold(x)_i \) = frac(s_(alpha_0)^2 \( bold(x)_i \), V \( mu_(zeta_0) \( bold(x)_i \) \)) \, $)

方差函数为 V(μ) = (κ″ ∘ h)(μ)。以下定理针对该估计问题提出一种两步程序。

#envblock([定理 11.8（Gourieroux 等\[168\] 的定理 4）], [
假设$tilde(zeta)_n$和$tilde(alpha)_n$分别是 ζ#sub[0]; 和 α#sub[0]; 的强相合估计量，当 n →∞ 时，使得二者依概率有界。ζ#sub[0]; 的准广义伪最大似然估计量（QPMLE）通过下式获得：

#dmath($ hat(bold(zeta))_n^(upright("QPMLE")) = arg max_(bold(zeta) in Lambda) sum_(i = 1)^n ell_(Y_i) (mu_(bold(zeta)) \( bold(x)_i \) \, frac(s_(hat(alpha)_n)^2 \( bold(x)_i \), V \( mu_(bold(zeta)_n) \( bold(x)_i \) \)) \; v_i) . $)

在下面的假设 11.9 下，$hat(zeta)_n^(upright(Q P M L E))$是强相合的且为最佳渐近正态，即：

#dmath($ sqrt(n) (hat(bold(zeta))_n^(upright("QPMLE")) - bold(zeta)_0) arrow.r.double cal(N) \( 0 \, cal(H) \( bold(zeta)_0 \) \) #h(2em) upright("对所有 ") n arrow.r oo . $)
])

这为前几章和前几节中的方法提供了依据，但并不完全，因为我们既不在 FN 网络中采用 MLE，也不关心参数的可识别性。然而，这一简短小节提示我们寻找 ζ#sub[0]; 和 α#sub[0]; 的强相合估计量$tilde(zeta)_n$和$tilde(alpha)_n$。这给出了第一个模型校准步骤，使我们能够通过 (11.16) 指定离散结构 x↦φ(x)。使用该离散结构和针对可变离散参数 φ(x) 的偏差损失函数 (4.9)，第二步通过将似然最大化替换为偏差损失最小化来获得 QPMLE，

#dmath($ hat(bold(zeta))_n^(upright("QPMLE")) = arg min_(bold(zeta) in Lambda) 1 / n sum_(i = 1)^n frac(v_i, s_(hat(alpha)_n)^2 \( bold(x)_i \) \/ V \( mu_(bold(zeta)_n) \( bold(x)_i \) \)) frak(d) \( Y_i \, mu_(bold(zeta)) \( bold(x)_i \) \) . $)

该 QPMLE 是最佳渐近正态的，因此在 EDF 内是渐近最优的。对于 ζ#sub[0]; 可能仍有更好的估计量，但这些估计量不在 EDF 内。

若将 M 估计转化为 Z 估计，则对 ζ 有如下要求，另见 (11.5)，

#dmath($ 1 / n sum_(i = 1)^n v_i frac(V \( mu_(bold(zeta)_n) \( bold(x)_i \) \), s_(hat(alpha)_n)^2 \( bold(x)_i \)) frac(Y_i - mu_(bold(zeta)) \( bold(x)_i \), V \( mu_(bold(zeta)) \( bold(x)_i \) \)) nabla_(bold(zeta)) mu_(bold(zeta)) \( bold(x)_i \) =^(!) 0 . $)

因此，归根结底是要找到正确的方差结构以获得最优渐近行为。

前述结论在以下技术假设下成立。这些假设取自 Gourieroux 等\[167\] 的附录 1，并且是 Burguete 等\[61\] 中相应假设的改编版本。

#envblock([假设 11.9], [
#numlist((
[
(i)
μ#sub[ζ];(x) 和$frak(d) \( y \, mu_zeta \( bold(x) \) \)$关于所有变量连续，并且关于 ζ 二阶连续可微；
],
[
(ii)
$Lambda subset bb(R)^r$是紧集，且真实参数 ζ#sub[0]; 位于 Λ 的内部；
],
[
(iii)
几乎每个 (ε#sub[i];, x#sub[i];) 的实现都是关于概率测度 p#sub[𝜖,x];(ε, x) = p#sub[ε];(ε|x)p#sub[x];(x) 和支配函数 b(ε, x) 的 Cesàro 和生成元；
],
[
(iv)
序列 (x#sub[i];)#sub[i]; 是关于 p#sub[x]; 和$b \( bold(x) \) = integral_(bb(R)) b \( epsilon \, bold(x) \) d p_epsilon \( epsilon \| bold(x) \)$的 Cesàro 和生成元；
],
[
(v)
对每个$bold(x) in { 1 } times bb(R)^q$，存在一个邻域$N_(bold(x)) subset { 1 } times bb(R)^q$，使得
#dmath($ integral_(bb(R)) sup_(bold(x)' in N_(bold(x))) b \( epsilon \, bold(x)' \) thin d p_epsilon \( epsilon \| bold(x) \) < oo \; $)
],
[
(vi)
函数$frak(d) \( Y \, mu_zeta \( bold(x) \) \)$、$partial frak(d) \( Y \, mu_zeta \( bold(x) \) \) \/ partial zeta_k$、$partial^2 frak(d) \( Y \, mu_zeta \( bold(x) \) \) \/ partial zeta_k partial zeta_l$受 b(ε, x) 支配。
]
,))
])

== 11.2　深度分位数回归

到目前为止，在网络回归建模中，我们尚未讨论预测不确定性问题。正如关于预测评估的注 4.2 所述，导致预测不确定性的来源各不相同。存在模型与参数估计不确定性，它可能导致不恰当的模型选择；还存在不可约风险，它来自这样一个事实：我们所预测的随机变量具有无法控制的自然随机性。

我们已经讨论了评估模型与参数估计误差的方法，例如 GLMs 中 MLEs 的渐近正态性；也讨论了预测支配性、自助法或 nagging 预测器，它们可用于评估预测不确定性的不同来源。然而，我们尚未在网络回归模型类中明确量化这些不确定性来源。下面在第 11.4 节中，我们通过考虑自助法模拟产生的波动作一尝试。一旦有了合适的统计模型，就可以评估不可约风险；在例 11.4 中，我们在一个显式数据集上研究了伽马模型和逆高斯模型，这些模型可用于例如计算分位数。在本节中，我们考虑一种直接估计这些分位数的无分布方法。回想第 5.8.3 节，分位数可用弹球损失作为严格一致损失函数来引出，见定理 5.33。这使我们能够直接从数据中估计分位数。

=== 11.2.1　深度分位数回归：单个分位数

在本节中，我们给出一种评估不可约风险的方法，该方法不需要对分布假设进行复杂的模型评估。分位数回归在机器学习界日益受到使用，因为它是量化不可约风险的一种稳健方法，参见 Meinshausen \[270\]、Takeuchi et al. \[350\] 和 Richman \[314\]。我们回顾到，分位数是可引出的，并以弹球损失作为严格一致损失函数，见定理 5.33。我们定义一个 FN 网络回归模型，使我们能够基于弹球损失直接估计分位数。因此，我们使用 Richman \[314\] 中代码清单 9 的 R 代码的改编版本，该改编版本已在 Fissler et al. \[130\] 中提出，以确保不同分位数遵循单调性。对于任意两个分位数水平 0 \< τ#sub[1]; \< τ#sub[2]; \< 1，我们有

#eqn("11.17", $ F^(- 1) \( tau_1 \) lt.eq F^(- 1) \( tau_2 \) \, $)

其中 F#super[−1]; 表示分布函数 F 的广义逆，见 (5.80)。如果对不同分位数水平 τ#sub[1]; \< τ#sub[2]; 同时学习这些分位数，则需要强制网络遵循该单调性 (11.17)。这可以通过在输出层采用一种特殊网络架构来实现，这将在下一节中介绍。

我们首先考虑针对分位数水平 τ ∈ (0, 1) 的单个深度 τ-分位数回归。对于数据 (Y, x)，我们考虑回归函数

#eqn("11.18", $ bold(x) med mapsto med F_(Y \| bold(x))^(- 1) \( tau \) = g^(- 1) chevron.l bold(beta)_tau \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, $)

其中 g 为严格单调且光滑的连接函数，输出参数为$bold(beta)_tau in bb(R)^(q_d + 1)$，且 x↦z#super[(d:1)];(x) 为深度网络。我们在广义逆$F_(Y \| bold(x))^(- 1)$上添加下标 Y |x，以强调我们考虑的是给定特征$bold(x) in cal(X)$时 Y 的条件分布。对于深度 FN 网络，(11.18) 涉及一个需要估计的网络参数。当然，深度网络架构 x↦z#super[(d:1)];(x) 也可以包含任何其他特征，例如 CN 或 LSTM 层、嵌入层或 NLP 文本识别特征。这会改变网络架构，但从方法论角度看不会改变任何内容。

为了从独立数据 (Y#sub[i];, x#sub[i];)，1 ≤ i ≤ n，估计该回归参数 𝜗，我们考虑目标函数

#dmath($ bold(theta.alt) med mapsto med sum_(i = 1)^n L_tau (Y_i \, g^(- 1) chevron.l bold(beta)_tau \, bold(z)^(\( d : 1 \)) \( bold(x)_i \) chevron.r) \, $)

其中 L#sub[τ]; 是关于 τ-分位数的严格一致弹球损失函数。或者，我们可以选择任何其他满足定理 5.33 的损失函数，并且可以尝试寻找渐近最优的损失函数（类似于定理 11.8）。我们不作此尝试，但提及 Komunjer–Vuong \[222\]。随后，拟合网络参数 𝜗 完全类似于为网络均值建模寻找最优网络参数。唯一的改变是我们用弹球损失替换偏差损失函数，例如在代码清单 7.3 中，我们必须相应地替换第 5 行的损失函数。

=== 11.2.2　深度分位数回归：多个分位数

现在我们将注意力转向多分位数情形，对于任意分位数水平 0 \< τ#sub[1]; \< τ#sub[2]; \< 1，该情形应满足单调性要求 (11.17)。如上一节所述，对两个分位数水平分别进行深度分位数估计，可能会在特征空间$cal(X)$的某些部分违反单调性性质，尤其是在两个分位数水平接近时。因此，我们通过特殊选择网络架构来强制满足单调性。

为简便起见，在本节剩余部分，我们假设响应变量 Y 几乎必然为正。这意味着对于分位数$tau mapsto F_(Y \| bold(x))^(- 1) \( tau \) gt.eq 0$，并且我们应在 (11.18) 中选择满足 g#super[−1]; ≥ 0 的连接函数。为确保分位数水平 0 \< τ#sub[1]; \< τ#sub[2]; \< 1 满足单调性 (11.17)，我们选择第二个满足$g_(+)^(- 1) gt.eq 0$的正连接函数，并为多任务预测设置

#eqn("11.19", $ bold(x) mapsto & (F_(Y divides bold(x))^(- 1) \( tau_1 \) \, F_(Y divides bold(x))^(- 1) \( tau_2 \))^top\
 & = (g^(- 1) chevron.l bold(beta)_(tau_1) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, med g^(- 1) chevron.l bold(beta)_(tau_1) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r + g_(+)^(- 1) chevron.l bold(beta)_(tau_2) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r)^top in bb(R)_(+)^2 \, $)

用于回归参数。正值性$g_(+)^(- 1) gt.eq 0$强制了两个分位数之间的单调性。我们将 (11.19) 称为加性方法，因为我们从由较小分位数$F_(Y \| bold(x))^(- 1) \( tau_1 \)$刻画的基准水平出发，而任何更大的分位数都通过加性增量建模。为确保多个分位数的单调性，我们通过选择最低分位数作为初始基准水平来递归进行。

我们也可以将上分位数作为基准水平，通过乘性降低该上分位数来实现。选择（sigmoid）函数$g_sigma^(- 1) in \( 0 \, 1 \)$，并为乘性方法设置

#eqn("11.20", $ bold(x) mapsto & (F_(Y divides bold(x))^(- 1) \( tau_1 \) \, F_(Y divides bold(x))^(- 1) \( tau_2 \))^top\
 & = (g_sigma^(- 1) chevron.l bold(beta)_(tau_1) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r g^(- 1) chevron.l bold(beta)_(tau_2) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, med g^(- 1) chevron.l bold(beta)_(tau_2) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r)^top in bb(R)_(+)^2 . $)

#envblock([备注 11.10], [
在 (11.19) 和 (11.20) 中，我们通过相应的回归函数选择直接强制满足单调性。或者，我们也可以设计一个（普通）多输出网络

#eqn("11.21", $ bold(x) mapsto & (F_(Y divides bold(x))^(- 1) \( tau_1 \) \, F_(Y divides bold(x))^(- 1) \( tau_2 \))^top\
 & = (g^(- 1) chevron.l bold(beta)_(tau_1) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, med g^(- 1) chevron.l bold(beta)_(tau_2) \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r)^top in bb(R)_(+)^2 . $)

如果我们仅使用经典的 SGD 拟合算法，很可能会导致单调性在特征空间的某些部分被违反。Kellner 等人\[211\] 考虑了这个问题。他们添加了一个惩罚项（正则化项），在 SGD 训练期间惩罚违反单调性的网络参数。这样的惩罚项可以例如使用 ReLU 函数构造。
])

=== 11.2.3　实验：深度分位数回归

我们重新审视第 11.1.2 节的瑞士事故保险数据，并给出一个使用加性方法 (11.19) 和乘性方法 (11.20) 的深度分位数回归示例。

#envblock([代码清单 11.3 多重 FN 分位数回归：加性方法], [
#align(center)[#image("../figures/fig_ch11_x03.png", width: 100%)]
], listing: true)

我们选择 5 个不同的分位数水平$cal(Q) = \( tau_1 \, tau_2 \, tau_3 \, tau_4 \, tau_5 \) = \( 10 % \, 25 % \, 50 % \, 75 % \, 90 % \)$。我们从加性方法 (11.19) 开始。该方法需要设置 τ#sub[1]; = 10% 作为基准水平，其余分位数水平针对 τ#sub[j]; \< τ#sub[j+1];，1 ≤ j ≤ 4，以递归方式加性建模。相应的 R 代码见代码清单 11.3 的第 8–20 行，并在第 22 行编译为 5 维输出。

#envblock([代码清单 11.4 多重 FN 分位数回归：乘性方法], [
#align(center)[#image("../figures/fig_ch11_x04.png", width: 100%)]
], listing: true)

对于乘法方法 (11.20)，我们将 τ#sub[5]; = 90% 设为基准水平，对于 τ#sub[j+1]; \> τ#sub[j];、4 ≥ j ≥ 1，其余分位数水平以递归的乘法方式得到，见清单 11.4。加性方法和乘法方法均以极端分位数作为初始化。人们也可能对将模型初始化为中位数 τ#sub[3]; = 50% 感兴趣，此时较小的分位数可通过乘法方法得到，较大的分位数可通过加性方法得到。我们也考察这种情况，并将其称为混合方法。

#envblock([清单 11.5 拟合多重 FN 分位数回归], [
#align(center)[#image("../figures/fig_ch11_x05.png", width: 100%)]
], listing: true)

这些网络架构使用针对$cal(Q)$的分位数水平的 pinball 损失 (5.81) 对数据进行拟合；注意 pinball 损失要求假定一阶矩有限。清单 11.5 展示了对 pinball 损失函数的选择。随后，我们将三种架构（加性、乘性和混合）拟合到学习数据$cal(L)$，并应用早停以防止过拟合。此外，我们考虑在 20 次使用不同随机种子的运行上采用 nagging 预测器，以降低来自 SGD 拟合的随机性。

在表 11.6 中，我们给出了三种所考虑方法在测试数据$cal(T)$上的样本外 pinball 损失，并展示了$cal(Q)$的 5 个分位数水平。三种方法的损失相当接近，略微偏好混合方法，但另外两种方法似乎也具有竞争力。我们通过考虑由下式定义的经验覆盖率进一步分析这些分位数回归模型：

#eqn("11.22", $ hat(tau)_j = 1 / T sum_(t = 1)^T upright(bold(1))_({Y_t^dagger lt.eq hat(F)_(Y \| x_t^dagger)^(- 1) \( tau_j \)}) \, $)

#tab("11.6", [使用加性、乘性和混合方法的分位数回归的样本外 pinball 损失；基于 20 个不同随机种子的 nagging 预测器], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 4, fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的样本外损失]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[10%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[25%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[50%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[75%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[90%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[加性方法]],
  table.cell(align: left + horizon)[171.20],
  table.cell(align: left + horizon)[412.78],
  table.cell(align: left + horizon)[765.60],
  table.cell(align: left + horizon)[988.78],
  table.cell(align: left + horizon)[936.31],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[乘性方法]],
  table.cell(align: left + horizon)[171.18],
  table.cell(align: left + horizon)[412.87],
  table.cell(align: left + horizon)[766.04],
  table.cell(align: left + horizon)[988.59],
  table.cell(align: left + horizon)[936.57],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[混合方法]],
  table.cell(align: left + horizon)[171.15],
  table.cell(align: left + horizon)[412.55],
  table.cell(align: left + horizon)[764.60],
  table.cell(align: left + horizon)[988.15],
  table.cell(align: left + horizon)[935.50]
)
]])

其中$hat(F)_(Y \| bold(x)_t^dagger)^(- 1) \( tau_j \)$是水平 τ#sub[j]; 和特征$bold(x)_t^dagger$的估计分位数。注意，覆盖率 (11.22) 对应于识别函数，而这些函数本质上是 pinball 损失的导数，参见 Dimitriadis et al. \[106\]。表 11.7 报告了这些在测试数据$cal(T)$上的样本外覆盖率。由这些结果，我们得出结论：在组合层面上，分位数匹配得相当好。

#tab("11.7", [低于估计的深度 FN 分位数估计值$hat(F)_(Y \| bold(x)_t^dagger)^(- 1) \( tau_j \)$的样本外覆盖率$hat(tau)_j$], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 5, fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外覆盖率]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[10%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[25%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[50%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[75%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[90%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[加法方法]],
  table.cell(align: left + horizon)[10.27%],
  table.cell(align: left + horizon)[25.30%],
  table.cell(align: left + horizon)[50.19%],
  table.cell(align: left + horizon)[75.08%],
  table.cell(align: left + horizon)[90.03%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[乘法方法]],
  table.cell(align: left + horizon)[10.18%],
  table.cell(align: left + horizon)[25.15%],
  table.cell(align: left + horizon)[49.64%],
  table.cell(align: left + horizon)[75.14%],
  table.cell(align: left + horizon)[90.22%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[混合方法]],
  table.cell(align: left + horizon)[10.13%],
  table.cell(align: left + horizon)[25.03%],
  table.cell(align: left + horizon)[50.32%],
  table.cell(align: left + horizon)[75.20%],
  table.cell(align: left + horizon)[90.08%]
)
]])

在图11.8中，我们展示了使用混合方法对个体索赔在分位数水平 τ#sub[j]; ∈{10%, 25%, 50%, 75%, 90%}（青色、蓝色、黑色、蓝色、青色）下估计的样本外分位数$hat(F)_(Y \| bold(x)_t^dagger)^(- 1) \( tau_j \)$。x轴考虑对数化后的估计中位数$hat(F)_(Y \| bold(x)_t^dagger)^(- 1) \( 50 % \)$。我们观察到异方差性，导致分位数相对于中位数（黑线）并非有序排列。这支持采用多重深度分位数回归模型，因为我们不能（简单地）外推中位数来得到其他分位数。

#fig("11.8", [使用混合方法估计的随机抽取的2’000笔个体索赔在分位数水平 τ#sub[j]; ∈{10%, 25%, 50%, 75%, 90%}（青色、蓝色、黑色、蓝色、青色）下的样本外分位数$hat(F)_(Y \| bold(x)_t^dagger)^(- 1) \( tau_j \)$，红点为样本外观测值$Y_t^dagger$；x轴给出$upright(l o g) hat(F)_(Y \| bold(x)_t^dagger)^(- 1) \( 50 % \)$（也对应于黑色对角线）], [#image("../figures/fig_ch11_11_8.png", width: 76%)])

在最后一步，我们将混合深度分位数回归方法得到的估计分位数$hat(F)_(Y \| bold(x))^(- 1) \( tau_j \)$与使用例 11.4 的双 FN 网络方法从拟合的逆高斯模型中计算得到的分位数进行比较。在后一个模型中，我们用两个 FN 网络估计均值$hat(mu) \( bold(x) \)$和离散参数$hat(phi) \( bold(x) \)$，进而可利用逆高斯分布假设计算分位数。注意，对于幂方差参数 p = 2.5 的 Tweedie 族，我们无法计算分位数，因为其分布函数没有闭式。图 11.9 在分位数水平$cal(Q)$上比较了两种方法。总体而言，我们观察到相当好的吻合，尽管并非完美。水平 τ#sub[1]; = 10% 的较小分位数似乎被逆高斯方法略微低估（见图 11.9 左上），而较大分位数 τ#sub[4]; = 75% 和 τ#sub[5]; = 90% 在逆高斯方法中似乎更为保守（见图 11.9 底部）。这可能表明逆高斯分布未能完全拟合数据，即无法仅从均值$hat(mu) \( bold(x) \)$、离散参数$hat(phi) \( bold(x) \)$和逆高斯假设中完全恢复真实分位数。可以通过两种方式进一步探讨这些问题。一种方式是选择可能更契合数据性质的其他分布假设，这会进一步探讨分布方法。另一种方式是，定理 5.33 允许我们选择不同于弹球损失的损失函数，即可以考虑该定理中不同的递增函数 G，以进一步探讨无分布方法。一般而言，函数 G 的任意递增选择都会导致严格相合的分位数估计（这是一个渐近论断），但这些选择可能具有不同的有限样本性质。遵循 Komunjer–Vuong \[222\]，我们可以确定 G 的渐近有效选择。这将需要依赖于特征的选择$G_(bold(x)_i) \( y \) = F_(Y \| bold(x)_i) \( y \)$，其中$F_(Y \| bold(x)_i)$是在给定 x#sub[i]; 的条件下 Y#sub[i]; 的（真实）分布。这需要知道真实分布，而 Komunjer–Vuong \[222\] 推导了用非参数估计量替换该真实分布时的渐近有效性，这在精神上类似于定理 11.8。我们不再详述，而是参见相应论文。

#fig("11.9", [在分位数水平$cal(Q) = \( 10 % \, 25 % \, 50 % \, 75 % \, 90 % \)$下，2’000 个随机抽取索赔的逆高斯分位数与深度分位数回归估计值对比], [#image("../figures/fig_ch11_11_9.png", width: 90%)])

== 11.3　深度复合模型回归

我们在上一节已经建立了深度分位数回归。接下来，我们联合估计分位数与条件尾部期望（CTE），从而得到一个复合回归模型，其拼接点由分位数水平确定；关于复合模型，参见第 6.4.4 节。这正是 Fissler et al. \[130\] 的提议，我们将在本节介绍。注意，采用复合模型使我们能够在拼接点下方和上方具有不同的分布与回归结构，例如，我们可以对上尾使用与数据主体不同的特征工程，从而得到一个更重尾的模型。

=== 11.3.1　分位数与期望短缺的联合可诱导性

在前面的例子中，我们已经看到，分布模型可能错误估计数据的真实尾部，因为模型拟合通常更关注数据主体部分的精确拟合。一种想法是通过考虑（上）CTE，以不依赖分布的方式直接估计该尾部

#eqn("11.23", $ upright(C T E)_tau^(+) \( Y \| bold(x) \) = bb(E) [Y \|Y > F_(Y \| bold(x))^(- 1) \( tau \) \, thin bold(x)] \, $)

对于给定的分位数水平 τ ∈ (0, 1)。(11.23) 的问题在于它不是一个可诱导的量，即不存在对 CTE 泛函严格一致的损失/评分函数。

如果分布函数 F#sub[Y |x]; 连续，我们可以将上 CTE 改写如下，参见 McNeil et al. \[268\] 中的引理 2.16 以及下文 (11.35)，

#eqn("11.24", $ upright(C T E)_tau^(+) \( Y \| bold(x) \) = upright(E S)_tau^(+) \( Y \| bold(x) \) = frac(1, 1 - tau) integral_tau^1 F_(Y \| bold(x))^(- 1) \( p \) med d p med gt.eq med F_(Y \| bold(x))^(- 1) \( tau \) . $)

第二个对象$upright(E S)_tau^(+) \( Y \| bold(x) \)$称为给定 x 时 Y 在安全水平 τ 下的上期望短缺（ES）。Fissler–Ziegel \[131\] 和 Fissler et al. \[132\] 已经证明，$upright(E S)_tau^(+) \( Y \| bold(x) \)$与 τ-分位数$F_(Y \| bold(x))^(- 1) \( tau \)$联合可诱导。也就是说，存在一个严格一致的二元损失函数，可以联合估计 τ-分位数及相应的 ES。事实上，Fissler–Ziegel \[131\] 的推论 5.5 给出了用于 τ-分位数与 ES 联合可诱导性的严格一致二元损失函数的完整刻画；注意，Fissler–Ziegel \[131\] 使用了不同的符号约定。该结果被 Guillén et al. \[175\] 用于在 GLM 内联合估计分位数和 ES。Guillén et al. \[175\] 使用两步法拟合分位数和 ES。

Fissler et al. \[130\] 扩展了 Fissler–Ziegel \[131\] 的结果，允许联合估计由下 ES、τ-分位数和上 ES 组成的复合三元组。这为我们提供了一个以 τ-分位数为拼接点的复合模型。该方法的优点在于，我们可以（一步）拟合一个深度学习模型来估计上 ES 和下 ES，并在分布的两个部分分别进行（可能不同的）回归。下 CTE 和下 ES 分别定义为：

#dmath($ upright(C T E)_tau^(-) \( Y \| bold(x) \) = bb(E) [Y \|Y lt.eq F_(Y \| bold(x))^(- 1) \( tau \) \, thin bold(x)] \, $)

以及

#dmath($ upright(E S)_tau^(-) \( Y \| bold(x) \) = 1 / tau integral_0^tau F_(Y \| bold(x))^(- 1) \( p \) med d p med lt.eq med F_(Y \| bold(x))^(- 1) \( tau \) . $)

同样，在分布函数 F#sub[Y |x]; 连续的情况下，我们有如下恒等式$upright(C T E)_tau^(-) \( Y \| bold(x) \) = upright(E S)_tau^(-) \( Y \| bold(x) \)$。由下 CTE 和上 CTE，我们得到给定 x 时 Y 的均值，具体如下：

#eqn("11.25", $ mu \( bold(x) \) = bb(E) \[ Y \| bold(x) \] = tau thin upright(C T E)_tau^(-) \( Y \| bold(x) \) + \( 1 - tau \) thin upright(C T E)_tau^(+) \( Y \| bold(x) \) . $)

我们引入辅助评分函数

#dmath($ S_tau^(-) \( y \, a \) & = \( upright(bold(1))_({ y lt.eq a }) - tau \) a - upright(bold(1))_({ y lt.eq a }) y \,\
S_tau^(+) \( y \, a \) & = \( 1 - tau - upright(bold(1))_({ y > a }) \) a + upright(bold(1))_({ y > a }) y = S_tau^(-) \( y \, a \) + y \, $)

对于$y \, a in bb(R)$以及对于 τ ∈ (0, 1)。这些辅助函数仅考虑针球损失 (5.81) 中依赖于行动 a 的部分，我们得到针球损失如下

#dmath($ L_tau \( y \, a \) med = med S_tau^(-) \( y \, a \) + tau y med = med S_tau^(+) \( y \, a \) - \( 1 - tau \) y . $)

因此，这三个函数都为 τ-分位数提供了严格一致的评分函数，但只有针球损失满足第 92 页上的校准性质 (L0)。

对于下面的定理，我们回顾分布函数 F#sub[Y |x]; 的 τ-分位数 Q#sub[τ];(F#sub[Y |x];) 的一般定义，见 (5.82)。

#envblock([定理 11.11（Fissler 等\[130\] 的定理 2.8，无证明）], [
选择 τ ∈ (0, 1)，并令$cal(F)$仅包含具有有限一阶矩、且支撑在区间$frak(C) subset.eq bb(R)$上的分布。形式如下的损失函数$L : frak(C) times frak(C)^3 arrow.r bb(R)_(+)$

#eqn("11.26", $ L \( y \; e^(-) \, q \, e^(+) \) & = \( G \( y \) - G \( q \) \) \( tau - upright(bold(1))_({ y lt.eq q }) \)\
 & quad + ⟨nabla Psi \( e^(-) \, e^(+) \) \, (e^(-) + 1 / tau S_tau^(-) \( y \, q \) \, med e^(+) + frac(1, 1 - tau) S_tau^(+) \( y \, q \))⟩ - Psi \( e^(-) \, e^(+) \) + Psi \( y \, y \) \, $)

对于复合三元组$\( upright(E S)_tau^(-) \, Q_tau \, upright(E S)_tau^(+) \)$相对于类$cal(F)$是严格一致的，如果 Ψ 严格凸且其（次）梯度为 ∇ Ψ，使得对于所有$\( e^(-) \, e^(+) \) in frak(C)^2$，函数

#eqn("11.27", $ q med mapsto G_(e^(-) \, e^(+)) \( q \) = G \( q \) + 1 / tau frac(partial, partial e^(-)) Psi \( e^(-) \, e^(+) \) q - frac(1, 1 - tau) frac(partial, partial e^(+)) Psi \( e^(-) \, e^(+) \) q \, $)

是严格递增的，并且如果对于所有$Y tilde.op F in cal(F)$，均有$bb(E)_F \[ \| G \( Y \) \| \] < oo$、$bb(E)_F \[ \| Psi \( Y \, Y \) \| \] < oo$。
])

这为连续分布函数 F#sub[Y |x];、$bold(x) in cal(X)$的 CTE 回归建模打开了大门。即，我们可以选择一个具有三维输出的回归函数 ξ#sub[𝜗];

#dmath($ bold(x) in cal(X) med mapsto med xi_(bold(theta.alt)) \( bold(x) \) in frak(C)^3 \, $)

它依赖于回归参数 𝜗。该回归函数现在用于描述复合三元组$\( upright(E S)_tau^(-) \( Y \| bold(x) \) \, F_(Y \| bold(x))^(- 1) \( tau \) \, upright(E S)_tau^(+) \( Y \| bold(x) \) \)$。给定独立同分布数据 (Y#sub[i];, x#sub[i];)，1 ≤ i ≤ n，可通过求解下式来拟合

#eqn("11.28", $ hat(bold(theta.alt)) = arg min_(bold(theta.alt)) 1 / n sum_(i = 1)^n L \( Y_i \; bold(xi)_(bold(theta.alt)) \( bold(x)_i \) \) \, $)

其中损失函数 L 由 (11.26) 给出。这进而为我们提供了复合三元组的估计

#dmath($ bold(x) med mapsto med xi_(hat(bold(theta.alt))) \( bold(x) \) = (hat(upright(E S))_tau^(-) \( Y \| bold(x) \) \, hat(F)_(Y \| bold(x))^(- 1) \( tau \) \, hat(upright(E S))_tau^(+) \( Y \| bold(x) \)) . $)

仍需选择函数 G 和 Ψ，使得 Ψ 严格凸，且 (11.27) 中定义的$G_(e^(-) \, e^(+))$严格递增。Fissler 等\[130\] 的第 2.3 节讨论了可能的选择。一种简单的选择是选取恒等函数 G(y) = y（这给出 (11.26) 第一行中的针球损失）以及

#dmath($ Psi \( e^(-) \, e^(+) \) = psi_1 \( e^(-) \) + psi_2 \( e^(+) \) \, $)

其中 ψ#sub[1]; 和 ψ#sub[2]; 严格凸，且（次）梯度分别为$psi'_1 > 0$和$psi'_2 < 0$。将此选择代入 (11.26) 可得到损失函数

#eqn("11.29", $ L \( y \; e^(-) \, q \, e^(+) \) = [1 + frac(psi'_1 \( e^(-) \), tau) + frac(- psi'_2 \( e^(+) \), 1 - tau)] L_tau \( y \, q \) + D_(psi_1) \( y \, e^(-) \) + D_(psi_2) \( y \, e^(+) \) \, $)

其中 L#sub[τ];(y, q) 是弹球损失 (5.81)，而$D_(psi_1)$和$D_(psi_2)$是 Bregman 散度 (2.28)。剩下的选择是 ψ#sub[1]; 和 ψ#sub[2];，它们应为严格凸函数，第一个严格递增，第二个严格递减。

我们将自己限制在正实线$bb(R)_(+)$上的严格凸函数 ψ，即针对正的索赔额 Y \> 0（a.s.）。对于$b in bb(R)$，我们考虑$bb(R)_(+)$上的以下函数：

#eqn("11.30", $ psi^(\( b \)) \( y \) = cases(delim: "{", frac(1, b \( b - 1 \)) y^b & upright("对所有 ") b eq.not 0 upright(" 且 ") b eq.not 1 \,, - 1 - upright(l o g) \( y \) & upright("对所有 ") b = 0 \,, y upright(l o g) \( y \) - y & upright("对所有 ") b = 1 .) $)

我们计算一阶和二阶导数。对于 y \> 0，它们由下式给出：

#dmath($ frac(partial, partial y) psi^(\( b \)) \( y \) = cases(delim: "{", frac(1, b - 1) y^(b - 1) & upright("对所有 ") b eq.not 1 \,, upright(l o g) \( y \) & upright("对所有 ") b = 1 \,) #h(2em) upright(" 且 ") #h(2em) frac(partial^2, partial y^2) psi^(\( b \)) \( y \) = y^(b - 2) > 0 . $)

因此，对于任意$b in bb(R)$，我们得到一个凸函数，并且该凸函数在 b \< 1 时在$bb(R)_(+)$上递减，在 b \> 1 时递增。因此，为在 (11.29) 中得到合适的选择，我们必须对 ψ#sub[1]; 选择 b \> 1，对 ψ#sub[2]; 选择 b \< 1。有趣的是，这些选择对应于引理 11.2，其中幂方差参数 p = 2 − b，即它们为我们提供了来自 Tweedie 分布的 Bregman 散度。然而，(11.30) 更一般，因为它允许我们选择任意$b in bb(R)$，而对于幂方差参数 p ∈ (0, 1)，不存在任何 Tweedie 分布，见定理 2.18。

鉴于引理 11.2，并利用单位偏差$frak(d)_p$是 Bregman 散度这一事实，我们为 ψ#sub[2]; 选择幂方差参数 p = 2 − b \> 1，并为 ψ#sub[1]; 选择高斯模型 p = 2 − b = 0。由此，我们得到针对严格正的索赔额 Y \> 0（a.s.）的损失函数 (11.29) 的特殊选择，

#eqn("11.31", $ L \( y \; e^(-) \, q \, e^(+) \) = [1 + frac(eta_1 thin e^(-), tau) + frac(eta_2 thin \( e^(+) \)^(1 - p), \( 1 - tau \) \( p - 1 \))] L_tau \( y \, q \) + eta_1 / 2 frak(d)_0 \( y \, e^(-) \) + eta_2 / 2 frak(d)_p \( y \, e^(+) \) \, $)

其中高斯单位偏差为$frak(d)_0 \( y \, e^(-) \) = \( y - e^(-) \)^2$，幂方差参数 p \> 1 的 Tweedie 单位偏差为$frak(d)_p$，见第 11.1.1 节。额外的常数 η#sub[1];、η#sub[2]; \> 0 用于平衡各项对总损失的贡献。通常，我们针对反映索赔额模型的上部 ES 选择 p ≥ 2。对 ψ#sub[2]; 的这一选择意味着，残差按与 Tweedie 族内相应方差 μ#super[p]; 成反比的方式加权，见 (11.5)。在 (11.28) 中使用该损失函数 (11.31)，使我们能够用严格相合的损失函数估计复合三元组$\( upright(E S)_tau^(-) \( Y \| bold(x) \) \, F_(Y \| bold(x))^(- 1) \( tau \) \, upright(E S)_tau^(+) \( Y \| bold(x) \) \)$。

=== 11.3.2　实验：深度复合模型回归

定理 11.11 的联合可引出性使我们能够对固定的分位数水平 τ ∈ (0, 1) 直接估计这些泛函。以与分位数回归类似的方式，我们建立了一个满足单调性$upright(E S)_tau^(-) \( Y \| bold(x) \) lt.eq F_(Y \| bold(x))^(- 1) \( tau \) lt.eq upright(E S)_tau^(+) \( Y \| bold(x) \)$的 FN 网络。对于多任务学习中的加法方法，我们将回归函数设定为

#eqn("11.32", $ & bold(x) mapsto ("ES"_tau^(-) \( Y divides bold(x) \) \, med F_(Y divides bold(x))^(- 1) \( tau \) \, med "ES"_tau^(+) \( Y divides bold(x) \))^top\
 & = \(g^(- 1) chevron.l bold(beta)_1 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \, med g^(- 1) chevron.l bold(beta)_1 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r + g_(+)^(- 1) chevron.l bold(beta)_2 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r \,\
 & #h(2em) g^(- 1) chevron.l bold(beta)_1 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r + g_(+)^(- 1) chevron.l bold(beta)_2 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r + g_(+)^(- 1) chevron.l bold(beta)_3 \, bold(z)^(\( d : 1 \)) \( bold(x) \) chevron.r\)^top in cal(A) \, $)

其中连接函数 g 和 g#sub[+]; 满足$g_(+)^(- 1) gt.eq 0$，深度 FN 网络为$bold(z)^(\( d : 1 \)) : bb(R)^(q_0 + 1) arrow.r bb(R)^(q_d + 1)$，回归参数为$bold(beta)_1 \, bold(beta)_2 \, bold(beta)_3 in bb(R)^(q_d + 1)$，以及针对正索赔额的行动空间为$bb(A) = { \( e^(-) \, q \, e^(+) \) in bb(R)_(+)^3 \; e^(-) lt.eq q lt.eq e^(+) }$。我们还提醒参见注 11.10，其中给出了对单调性建模的不同方式。

拟合该模型类似于代码清单 11.3 和 11.5 中给出的多重深度分位数回归。不过有一个重要区别。即，我们并非具有多个输出和多个损失函数，而是具有一个三维输出，并用单一损失函数 (11.31) 同时评估输出的所有三个分量 (11.32)。代码清单 11.6 给出了 (11.31) 中逆高斯情形 p = 3 下的该损失。

#envblock([代码清单 11.6 p = 3 时的损失函数 (11.31)], [
#align(center)[#image("../figures/fig_ch11_x06.png", width: 100%)]
], listing: true)

我们重新使用第 11.2.3 节的瑞士事故保险数据。我们再次使用深度 d = 3、具有 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10) 个神经元的 FN 网络，采用双曲正切激活、针对分类特征的二维嵌入层、对 g#super[−1]; 和$g_(+)^(- 1)$使用指数输出激活，以及加性结构 (11.32)。我们实现分位数水平 τ = 90% 且幂方差参数 p = 3 的损失函数 (11.31)，见代码清单 11.6。这意味着对于上尾 ES 估计，我们用 V (μ) = μ#super[3]; 缩放残差，见 (11.5)。然后对该 FN 网络进行初始校准。基于这次初始校准，我们可以计算复合三元组在 (11.31) 中产生的三个损失贡献。根据这些数值，我们在 (11.31) 中选择常数 η#sub[1];, η#sub[2]; \> 0，使复合三元组的三个项对总损失贡献相等。在其余校准过程中，我们继续采用对 η#sub[1]; 和 η#sub[2]; 的这些选择。

我们使用针对复合三元组$\( upright(E S)_(90 %)^(-) \( Y \| bold(x) \) \, F_(Y \| bold(x))^(- 1) \( 90 % \) \, upright(E S)_(90 %)^(+) \( Y \| bold(x) \) \)$的严格一致损失函数 (11.31)，将该深度 FN 架构校准至学习数据$cal(L)$；为降低预测中的随机性，我们对 20 次采用不同随机种子的早停 SGD 校准取平均（nagging 预测器）。

图 11.10 显示了针对 2’000 个随机选定的保险索赔$bold(x)_t^dagger$，估计的下尾和上尾 ES 与相应的 90% 分位数估计的对比。橙色对角线显示估计的 90% 分位数$hat(F)_(Y \| bold(x)_t^dagger)^(- 1) \( 90 % \)$，青色线给出对估计的下尾和上尾 ES 的样条拟合。可以清楚看出，它们满足次序关系。

#dmath($ hat(upright(E S))_(90 %)^(-) \( Y \| bold(x)_t^dagger \) lt.eq hat(F)_(Y \| bold(x)_t^dagger)^(- 1) \( 90 % \) lt.eq hat(upright(E S))_(90 %)^(+) \( Y \| bold(x)_t^dagger \) \, $)

#fig("11.10", [深度复合回归中估计的下尾$hat(upright(E S))_(90 %)^(-) \( Y \| bold(x)_t^dagger \)$和估计的上尾$hat(upright(E S))_(90 %)^(+) \( Y \| bold(x)_t^dagger \)$与估计的 90% 分位数$hat(F)_(Y \| bold(x)_t^dagger)^(- 1) \( 90 % \)$的比较], [#image("../figures/fig_ch11_11_10.png", width: 76%)])

对于固定特征$bold(x)_t^dagger in cal(X)$。

深度分位数回归已使用覆盖率 (11.22) 进行了回测。ES 的回测较为困难，单独的 ES 不可诱导，并且 ES 只能与相应分位数联合回测。联合识别函数中对应于 ES 的部分由下式给出，见 Fissler 等\[130\] 中的 (4.2)–(4.3)，

#eqn("11.33", $ hat(v)_(-) = 1 / T sum_(t = 1)^T hat("ES")_tau^(-) \( Y divides bold(x)_t^dagger \) - frac(Y_t^dagger upright(bold(1))_({ Y_t^dagger lt.eq hat(F)_(Y \| x_t^dagger)^(- 1) \( tau \) }) + hat(F)_(Y \| x_t^dagger)^(- 1) \( tau \) (tau - upright(bold(1))_({ Y_t^dagger lt.eq hat(F)_(Y \| x_t^dagger)^(- 1) \( tau \) })), tau) \, $)

以及

#eqn("11.34", $ hat(v)_(+) = 1 / T sum_(t = 1)^T hat("ES")_tau^(+) \( Y divides bold(x)_t^dagger \) - frac(Y_t^dagger upright(bold(1))_({ Y_t^dagger > hat(F)_(Y \| x_t^dagger)^(- 1) \( tau \) }) + hat(F)_(Y \| x_t^dagger)^(- 1) \( tau \) (upright(bold(1))_({ Y_t^dagger lt.eq hat(F)_(Y \| x_t^dagger)^(- 1) \( tau \) }) - tau), 1 - tau) . $)

若模型拟合数据，这些（经验）识别值应接近零。

请注意，(11.33)–(11.34) 中的后几项在非连续分布函数情形下也描述下尾和上尾 ES，因为我们有恒等式

#eqn("11.35", $ "ES"_tau^(-) \( Y divides bold(x) \) = 1 / tau (bb(E) [Y upright(bold(1))_({ Y lt.eq F_(Y divides bold(x))^(- 1) \( tau \) }) divides bold(x)] + F_(Y divides bold(x))^(- 1) \( tau \) (tau - F_(Y divides bold(x)) \( F_(Y divides bold(x))^(- 1) \( tau \) \))) \, $)

对于连续分布 F#sub[Y |x];，第二项为零，但对于非连续分布函数则需要该项。

我们将本节的深度复合回归结果与使用双 FN 网络进行离散度建模的深度伽马模型和逆高斯模型进行比较，参见第 11.1.3 节。这需要在伽马模型和逆高斯模型中计算 ES。这可以在 EDF 框架内完成，参见 Landsman–Valdez \[233\]。伽马模型 Y ∼ Γ(α, β) 的上侧 ES 由下式给出，参见 (6.47)，

#dmath($ bb(E) [Y \|Y > F_Y^(- 1) \( tau \)] = alpha / beta (frac(1 - cal(G) (alpha + 1 \, beta F_Y^(- 1) \( tau \)), 1 - tau)) \, $)

其中$cal(G)$是缩放的不完全伽马函数 (6.48)，$F_Y^(- 1) \( tau \)$是 Γ(α, β) 的 τ 分位数。

Landsman–Valdez \[233\] 的例 4.3 给出了 α, β \> 0 时的逆高斯情形 (2.8)

#dmath($ bb(E) [Y divides Y > F_Y^(- 1) \( tau \)] & = alpha / beta (1 + frac(1 \/ alpha, 1 - tau) sqrt(F_Y^(- 1) \( tau \)) phi \( z_tau^(\( 1 \)) \))\
 & quad + alpha / beta frac(1 \/ alpha, 1 - tau) e^(2 alpha beta) (2 alpha Phi \( - z_tau^(\( 2 \)) \) - sqrt(F_Y^(- 1) \( tau \)) phi \( - z_tau^(\( 2 \)) \)) \, $)

其中 φ 和 Φ 分别是标准高斯密度函数和分布函数，$F_Y^(- 1) \( tau \)$是逆高斯分布的 τ 分位数，并且

#dmath($ z_tau^(\( 1 \)) = alpha / sqrt(F_Y^(- 1) \( tau \)) (frac(F_Y^(- 1) \( tau \), alpha \/ beta) - 1) #h(2em) upright("且") #h(2em) z_tau^(\( 2 \)) = alpha / sqrt(F_Y^(- 1) \( tau \)) (frac(F_Y^(- 1) \( tau \), alpha \/ beta) + 1) . $)

现在，这使我们能够使用第 11.1.3 节的伽马分布和逆高斯分布，计算拟合的深度双网络中的识别量 (11.33)–(11.34)。

表 11.8 显示了深度复合回归和两种分布方法的样本外覆盖率与识别量。这些数字表明伽马模型不具竞争力；深度复合模型具有最精确的覆盖率。就 ES 识别项而言，深度复合模型与采用逆高斯索赔额的双网络在确定下侧和上侧 90% ES 方面具有相当的（样本外）准确性。

#tab("11.8", [深度复合回归模型以及伽马和逆高斯情形下深度双网络的样本外覆盖率$hat(tau)$与识别量$hat(v)_(-)$和$hat(v)_(+)$], [#tablebody[
#table(
  columns: 4,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[覆盖率]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[下侧 ES]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[上侧 ES]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[比率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[识别]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[识别]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[τ = 90%]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(v)_(-)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(v)_(+)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[深度复合模型]],
  table.cell(align: left + horizon)[90.12%],
  table.cell(align: left + horizon)[32.9],
  table.cell(align: left + horizon)[-143.5],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[深度双网络 Gamma 模型]],
  table.cell(align: left + horizon)[93.51%],
  table.cell(align: left + horizon)[356.6],
  table.cell(align: left + horizon)[-2’409.0],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[深度双网络逆高斯模型]],
  table.cell(align: left + horizon)[92.56%],
  table.cell(align: left + horizon)[− 13.0],
  table.cell(align: left + horizon)[115.1]
)
]])

最后，我们按照(11.25)拼接深度复合回归模型的下 ES 与上 ES。由此得到估计均值（在连续分布函数下）

#dmath($ hat(mu) \( bold(x) \) = hat(bb(E)) \[ Y \| bold(x) \] = tau thin hat(upright(E S))_tau^(-) \( Y \| bold(x) \) + \( 1 - tau \) thin hat(upright(E S))_tau^(+) \( Y \| bold(x) \) . $)

图11.11将这些来自深度复合回归模型的估计与深度双逆高斯模型的估计进行比较。黑点表示随机抽取的2’000笔索赔$bold(x)_t^dagger$，青色线给出对$cal(T)$中所有样本外索赔的样条拟合。两种方法的估计主体部分相当相似，但深度复合方法给出了更多较大的估计值；橙色虚线表示深度双逆高斯模型的最大估计值。

#fig("11.11", [深度双逆高斯模型与深度复合模型(11.25)的估计均值比较], [#image("../figures/fig_ch11_11_11.png", width: 76%)])

我们得出结论：当 EDF 中没有一个成员能够反映尾部数据的性质时，本节提出的深度复合回归方法提供了一种均值估计的替代方法，可以对数据的主体和尾部分别建模。固定分位数水平可以一步直接拟合，这与固定拼接点的复合模型形成对比。后一类方法在拟合上更困难，例如使用 EM 算法。

== 11.4　模型不确定性：一种自助法

如第4节所述，在预测随机变量时存在不同来源的预测不确定性。不可约风险来自我们试图预测随机变量这一事实。即使知道真实的数据生成机制，这一不确定性来源也始终存在，即它是不可约的。在大多数应用情形中，我们并不知道真实的数据生成机制，这导致了额外的预测不确定性。在GLM中，这一不确定性来源主要归因于参数估计不确定性，其源于我们从有限样本中估计参数，关于渐近结果可参见第3.4节和第11.1.4节。在网络建模中，情况更为复杂。首先，我们已经看到，即使架构和超参数被完全指定，也不存在最佳的网络回归模型。在图7.18中我们看到，在索赔频率背景下，早停SGD拟合所产生的不同解在单个保单层面的变异系数可高达40%，平均而言这些变异系数约为10%。这促使第7.4.4节考虑网络集成和唠叨预测器。这些考虑基于固定的学习数据集$cal(L)$。在本节中，我们假设，通过考虑（随机生成的）观测 Y#sub[i]; 的不同实现，学习数据集$cal(L)$也可能有所不同。为反映结果中的这一随机性来源，我们通过从$cal(L)$中进行有放回随机抽取的非参数自助法，从$cal(L)$自助抽取新数据，参见第4.3.1节。这将使我们能够通过考虑不同的观测集，即不同的样本，来研究估计中所隐含的波动性。

理想情况下，我们想从真实的数据生成机制中生成新观测，但由于该机制未知，我们至多只能从估计模型中生成数据。如果我们依赖分布模型，就可能遭受模型误差的影响，例如在第11.3节中我们已经看到，要指定一个具有正确尾部行为的分布回归模型相当困难。因此，我们可能更倾向于无分布方法。非参数自助法就是这样一种无分布方法，其缺点是我们不能用新观测来扩展现有观测，而只能重新排列可用的观测。

我们沿用第11.1.2节的稳健表示学习方法，使用与该节所探讨相同的瑞士意外险数据。特别是，我们重新考虑在(11.6)中引入并在表11.3中针对幂方差参数 p = 2、2.5、3（以及常数离散度参数）所研究的深度多输出模型。我们执行完全相同的分析，但此处用于模型拟合的是自助数据$cal(L)^(*)$。

首先，我们使用不同随机种子（在相同学习数据$cal(L)$上）将与(11.6)中相同的深度FN网络架构拟合100次。由此计算nagging预测器。其次，我们从$cal(L)$生成100个不同的自助样本$cal(L)^(*) = cal(L)^(* \( s \))$，1 ≤ s ≤ 100（样本量相同），采用有放回随机抽取，并对这100个自助样本拟合相同的网络架构。然后，我们还对从不同自助样本获得的这100个预测器取平均。表11.9给出了测试数据$cal(T)$上得到的样本外偏差损失。我们始终保留相同的测试数据$cal(T)$，其与学习数据$cal(L)$及自助样本$cal(L)^(*) = cal(L)^(* \( s \))$（1 ≤ s ≤ 100）不相交/独立。

#tab("11.9", [样本外损失（伽马损失、幂方差情形 p = 2.5 损失（单位为 10#super[−2];）以及逆高斯（IG）损失（单位为 10#super[−3];））和平均索赔额；损失使用单位离散度 φ = 1], [#tablebody[
#table(
  columns: 5,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(colspan: 3, fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的样本外损失]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均值]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 2.5)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$frak(d)_(p = 3)$]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[索赔]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[零模型]],
  table.cell(align: left + horizon)[4.6979],
  table.cell(align: left + horizon)[10.2420],
  table.cell(align: left + horizon)[4.6931],
  table.cell(align: left + horizon)[1’774],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[表11.3的伽马多输出]],
  table.cell(align: left + horizon)[2.0581],
  table.cell(align: left + horizon)[7.6422],
  table.cell(align: left + horizon)[3.9146],
  table.cell(align: left + horizon)[1’745],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[表11.3的p = 2.5多输出]],
  table.cell(align: left + horizon)[2.0576],
  table.cell(align: left + horizon)[7.6407],
  table.cell(align: left + horizon)[3.9139],
  table.cell(align: left + horizon)[1’732],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[表11.3的IG多输出]],
  table.cell(align: left + horizon)[2.0576],
  table.cell(align: left + horizon)[7.6401],
  table.cell(align: left + horizon)[3.9134],
  table.cell(align: left + horizon)[1’705],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[伽马多输出：nagging 100]],
  table.cell(align: left + horizon)[2.0280],
  table.cell(align: left + horizon)[7.5582],
  table.cell(align: left + horizon)[3.8864],
  table.cell(align: left + horizon)[1’752],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 2.5多输出：nagging 100]],
  table.cell(align: left + horizon)[2.0282],
  table.cell(align: left + horizon)[7.5586],
  table.cell(align: left + horizon)[3.8865],
  table.cell(align: left + horizon)[1’739],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG多输出：nagging 100]],
  table.cell(align: left + horizon)[2.0286],
  table.cell(align: left + horizon)[7.5592],
  table.cell(align: left + horizon)[3.8865],
  table.cell(align: left + horizon)[1’711],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Gamma 多输出：自助法 100]],
  table.cell(align: left + horizon)[2.0189],
  table.cell(align: left + horizon)[7.5301],
  table.cell(align: left + horizon)[3.8745],
  table.cell(align: left + horizon)[1’803],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[p = 2.5 多输出：自助法 100]],
  table.cell(align: left + horizon)[2.0191],
  table.cell(align: left + horizon)[7.5305],
  table.cell(align: left + horizon)[3.8746],
  table.cell(align: left + horizon)[1’790],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[IG 多输出：自助法 100]],
  table.cell(align: left + horizon)[2.0194],
  table.cell(align: left + horizon)[7.5309],
  table.cell(align: left + horizon)[3.8746],
  table.cell(align: left + horizon)[1’756]
)
]])

在100个种子上的 nagging 预测器与在20个种子上的大致相同（见表11.3），这表明此处20次不同的网络拟合已足够。有趣的是，平均自助法版本通常能改进 nagging 预测器。因此，此处平均自助法预测器在各观测之间提供了更好的平衡，从而在测试数据$cal(T)$上获得更优的预测能力，比较 表 11.9 中的“nagging 100”与“bootstrap 100”行。

本分析的主要目的是理解 nagging 预测器和自助法预测器所涉及的波动性。因此，我们考虑在单个保单 1 ≤ t ≤ T 上由 (7.43) 引入的变异系数 Vco#sub[t];。图 11.12 显示了各个预测器上的这些变异系数，即针对个别索赔$bold(x)_t^dagger$以及采用不同种子的各个网络校准。左侧给出基于100个自助法样本的变异系数，右侧给出在相同数据$cal(L)$上拟合但采用不同 SGD 算法种子的100个预测器的变异系数；两幅图的 y 轴尺度相同。我们观察到，与在不同种子下对相同数据$cal(L)$进行 SGD 拟合相比，自助法方法下的变异系数明显更高。因此，nagging 预测器对不同网络校准种子中的随机性取平均，而自助法还额外考虑模型学习时可能的不同样本$cal(L)^(*)$。我们将更详细地分析幅度差异。

#fig("11.12", [各个估计器的变异系数：(lhs) bootstrap 100 与 (rhs) nagging 100；两幅图的 y 轴尺度相同], [#image("../figures/fig_ch11_11_12.png", width: 100%)])

图 11.13 比较了不同索赔额的两种变异系数。固定观测$cal(L)$的平均变异系数为 15.9%（青色柱）。在自助法下，这一平均变异系数增至 24.8%（橙色柱）。蓝线表示不同索赔额的平均相对增幅（右轴），蓝色虚线位于相对增幅 40% 处。从 图 11.13 可观察到，这种离散程度（相对增幅）在所有索赔预测之间相当恒定；我们指出，所有索赔预测中有 93.5% 低于 5’000。因此，大多数索赔位于 图 11.13 的左端。

#fig("11.13", [自助法与 nagging 方法各个预测器的变异系数（按估计索赔额排序）], [#image("../figures/fig_ch11_11_13.png", width: 90%)])

从这个简短分析中，我们得出结论：存在相当大的模型与估计不确定性；回想一下，我们将深度网络架构拟合到具有7个特征分量的305’550个个体索赔上，这是一个相对较大的组合。平均而言，通过不同随机种子的SGD拟合所隐含的变异系数为15%，而在额外对观测进行自助法抽样时，该变异系数增至约25%。这是相当大的，因此我们需要对这些预测器进行集成以获得更稳健的预测。表11.9的结果支持这种重抽样与集成方法，因为我们获得了更好的样本外表现。

== 11.5　LocalGLMnet：一种可解释的网络架构

网络架构常被批评为不能（充分）解释。当然，这并非完全正确，因为我们已经从本书所研究的数据示例中获得了许多洞见。这种对不可解释性的批评促使了第7.6节所研究的后验模型无关工具的发展。这种方法在许多地方受到质疑，并且尚不清楚人们是应该尝试解释黑箱模型，还是应该首先让模型具有可解释性，参见例如Rudin \[322\]。在本节中，我们采用这种不同方法，使用一种（更）可解释的网络架构。我们介绍Richman–Wüthrich \[317, 318\] 提出的LocalGLMnet方案。该方法允许解释结果，并允许使用经验Wald检验或LASSO正则化进行变量选择。

还有其他不同方案试图在特定网络架构中实现类似的可解释性。有Vaughan等人\[367\] 的可解释神经网络，以及Agarwal等人\[3\] 的神经加性模型。这些方案依赖于一次只考虑单个变量的并行网络。当然，由于缺少交互潜力，这限制了它们的性能。这在Richman \[314\] 的组合精算可解释神经网络（CAXNN）方法中得到了改进，该方法需要手动指定用于潜在交互的并行网络。本节提出的LocalGLMnet不需要任何手动工程，并且仍具有万能逼近性质。

=== 11.5.1　LocalGLMnet的定义

LocalGLMnet的出发点是经典GLM。选择一个严格单调且光滑的连接函数g。通过考虑回归函数可得到GLM。

#eqn("11.36", $ bold(x) med mapsto med g \( mu \( bold(x) \) \) = beta_0 + chevron.l bold(beta) \, bold(x) chevron.r = beta_0 + sum_(j = 1)^q beta_j x_j \, $)

对于特征$bold(x) in cal(X) subset bb(R)^q$、截距$beta_0 in bb(R)$和回归参数$bold(beta) in bb(R)^q$。与 (5.5) 相比，我们在本节中改变记号，将截距分量从特征中排除，因为这会更适合 LocalGLMnet 方案。这种 GLM 回归函数的优点在于，应用连接函数 g 后我们得到一个线性函数。该线性函数被认为是可解释的，因为我们可以精确量化当略微改变某个特征分量 x#sub[j]; 时，期望响应将变化多少。特别地，这一点对对数连接成立，其对期望响应产生乘性结构。

其思想是尽可能保留这种加性结构 (11.36)，同时仍试图利用网络架构的万能逼近性质。Richman–Wüthrich \[317\] 提出以下回归结构。

#envblock([定义 11.12 (LocalGLMnet)], [
选择一个深度为$d in bb(N)$、输入与输出维度相等的 FN 网络架构$bold(z)^(\( d : 1 \)) : bb(R)^q arrow.r bb(R)^q$，以对回归注意力建模

#dmath($ bold(beta) & : bb(R)^q arrow.r bb(R)^q\
bold(x) & mapsto bold(beta) \( bold(x) \) =^(upright("def.")) bold(z)^(\( d : 1 \)) \( bold(x) \) = (bold(z)^(\( d \)) compose dots.h.c compose bold(z)^(\( 1 \))) \( bold(x) \) . $)

LocalGLMnet 由广义加性分解定义

#dmath($ bold(x) med mapsto med g (mu \( bold(x) \)) = beta_0 + chevron.l bold(beta) \( bold(x) \) \, bold(x) chevron.r = beta_0 + sum_(j = 1)^q beta_j \( bold(x) \) x_j \, $)

其中 g 是严格单调且光滑的连接函数。
])

该架构被称为 LocalGLMnet，因为在给定特征值 x 附近局部地看，只要 β(x) 在 x 的邻域内变化不太大，它就可以被理解为一个 GLM。在 GLM 语境中，β 称为回归参数；而在 LocalGLMnet 语境中，β(x) 称为回归注意力，因为各分量 β#sub[j];(x) 决定了应对特定值 x#sub[j]; 给予多少注意力。我们在下面的讨论中强调这一点。选择一个分量 1 ≤ j ≤ q，并研究单个项

#eqn("11.37", $ bold(x) med mapsto med beta_j \( bold(x) \) x_j . $)

#numlist((
[
(1)
若 β#sub[j];(x) ≡ 0，则应从回归函数中删去项 β#sub[j];(x)x#sub[j];。
],
[
(2)
若 β#sub[j];(x) ≡ β#sub[j]; (≠ 0) 不依赖于特征（且不为零），则我们得到关于 x#sub[j]; 的一个 GLM 项，其回归参数为 β#sub[j];。
],
[
(3)
性质 β#sub[j];(x) = β#sub[j];(x#sub[j];) 意味着我们有一个项 β#sub[j];(x#sub[j];)x#sub[j];，它不与任何其他项$x_(j')$（j′≠ j）发生交互。
],
[
(4)
β#sub[j];(x) 对 x 各分量的敏感度可通过梯度得到
#eqn("11.38", $ nabla_(bold(x)) beta_j \( bold(x) \) = (frac(partial, partial x_1) beta_j \( bold(x) \) \, dots.h \, frac(partial, partial x_q) beta_j \( bold(x) \))^top in bb(R)^q . $)
∇#sub[x]; β#sub[j];(x) 的第 j 个分量决定了项 x#sub[j]; 中的（非）线性，不同于 j 的分量则描述项 x#sub[j]; 与其他分量之间的交互。
],
[
(5)
这些解释需要谨慎对待，因为我们不具有可识别性。对于特殊的回归注意力$beta_j \( bold(x) \) = x_(j') \/ x_j$，我们有
#eqn("11.39", $ beta_j \( bold(x) \) x_j = x_(j') . $)
因此，我们讨论第(1)–(4)项中的项，例如，第(1)项意味着项 β#sub[j];(x)x#sub[j]; 可以剔除，然而特征分量 x#sub[j]; 可能仍在某些回归注意力$beta_(j') \( bold(x) \)$（j′≠ j）中发挥重要作用。
在实际应用中，我们尚未遇到可识别性问题(11.39)。LocalGLMnet 回归结构中已经包含线性项，并且从 GLM 开始进行 SGD 拟合已经给出了相当确定的回归函数，而 LocalGLMnet 围绕这一初始化构建，几乎不会落入完全不同的模型(11.39)。
],
[
(6)
LocalGLMnet 架构具有第 7.2.2 节讨论的通用逼近性质，因为对于足够大的网络，网络可以在紧支集上任意好地逼近任何连续函数。然后我们可以选择一个分量，比如 x#sub[1];，并让$beta_1 \( bold(x) \) = z_1^(\( d : 1 \)) \( bold(x) \)$逼近给定的连续函数 f(x)∕x#sub[1];，即 f(x) ≈ β#sub[1];(x)x#sub[1]; 在紧支集上任意好地逼近。
]
,))

=== 11.5.2　LocalGLMnets 中的变量选择

LocalGLMnet 允许通过回归注意力 β#sub[j];(x) 进行变量选择。粗略地说，如果估计的回归注意力$hat(beta)_j \( bold(x) \) approx 0$，则项 β#sub[j];(x)x#sub[j]; 可以剔除。我们还可以探究是否应剔除整个变量 x#sub[j];（而不仅仅是相应的项 β#sub[j];(x)x#sub[j];）。为此，我们必须排除特征分量 x#sub[j]; 重新拟合 LocalGLMnet。如果验证数据上的样本外性能没有变化，那么 x#sub[j]; 在任何其他回归注意力$beta_(j') \( bold(x) \)$（j′≠ j）中也不发挥重要作用，应将其从模型中完全剔除。

在 GLM 中，我们可以使用 Wald 检验或 LRT 来检验原假设 H#sub[0];: β#sub[j]; = 0，见第 5.3 节。我们在本节中探讨类似思想，但采用经验方法。因此，我们首先需要确保所有特征分量处于同一尺度。我们考虑使用经验均值和经验标准差进行标准化，见 (7.30)，从现在起假设所有特征分量均已中心化且具有单位方差。然后，主要问题是确定估计的回归注意力$hat(beta)_j \( bold(x) \)$是否显著异于 0。

因此，我们通过增加一个额外的、独立的且完全随机的分量 x#sub[q+1]; 来扩展特征，该分量也经过标准化。由于该附加分量与所有其他分量独立，它对所考虑的响应变量不可能具有任何预测能力，因此，拟合该扩展模型应得到一个回归注意力$hat(beta)_(q + 1) \( bold(x)^(+) \) approx 0$。由于涉及噪声，估计值不会恰好为零，而这种波动的幅度将决定“不显著”这一原假设的拒绝/接受区域。

我们将 LocalGLMnet 拟合到学习数据$cal(L)$，其特征为$bold(x)_i^(+) in bb(R)^(q + 1)$，并扩展了一个标准化独立同分布分量 x#sub[i,q+1];，该分量与 (Y#sub[i];, x#sub[i];) 独立。由此得到估计的回归注意力$hat(beta)_1 \( bold(x)_i^(+) \) \, dots.h \, hat(beta)_q \( bold(x)_i^(+) \) \, hat(beta)_(q + 1) \( bold(x)_i^(+) \)$。我们计算附加分量 x#sub[q+1]; 的注意力权重的经验均值和标准差

#eqn("11.40", $ overline(b)_(q + 1) = 1 / n sum_(i = 1)^n hat(beta)_(q + 1) \( bold(x)_i^dagger \) #h(2em) upright("且") #h(2em) hat(s)_(q + 1) = sqrt(frac(1, n - 1) sum_(i = 1)^n (hat(beta)_(q + 1) \( bold(x)_i^dagger \) - overline(b)_(q + 1))^2) . $)

我们预期近似中心化$macron(b)_(q + 1) approx 0$，因为该附加分量 x#sub[q+1]; 不进入真实回归函数，而经验标准差$hat(s)_(q + 1)$量化了不显著分量围绕零的预期波动。

我们现在可以在显著性水平 α ∈ (0, 1∕2) 下检验分量 j 的原假设 H#sub[0];: β#sub[j];(x) = 0。我们定义中心化区间

#eqn("11.41", $ I_alpha = #scale(x: 180%, y: 180%)[\[] Phi^(- 1) \( alpha \/ 2 \) dot.op hat(s)_(q + 1) \, med Phi^(- 1) \( 1 - alpha \/ 2 \) dot.op hat(s)_(q + 1) #scale(x: 180%, y: 180%)[\]] \, $)

其中 Φ#super[−1];(p) 表示 p ∈ (0, 1) 的标准高斯分位数。若该中心化区间 I#sub[α]; 的覆盖比率显著小于 1 − α，则应拒绝 H#sub[0];，即，

#dmath($ 1 / n sum_(i = 1)^n upright(bold(1))_({ hat(beta)_j \( bold(x)_i^dagger \) in I_alpha }) < 1 - alpha . $)

该方案针对连续特征分量设计，分类变量将在下文第 11.5.4 节讨论。对于 x#sub[q+1];，我们可以选择标准高斯分布、归一化均匀分布，或者在整个组合 1 ≤ i ≤ n 上随机置换特征分量 x#sub[i,j]; 之一。通常，所得经验标准差$hat(s)_(q + 1)$相当相似。

=== 11.5.3　实验：用于索赔次数建模的 LocalGLMnet

我们重新审视法国 MTPL 数据示例。我们将 LocalGLMnet 方法与第 7.3.2 节所考虑的深度 FN 网络进行比较，并以表 7.3 的结果作为基准；我们以上文最粗略的 FN 网络作为基准，因为在当前阶段，LocalGLMnet 方法需要使用独热编码。本节的分析与 Richman–Wüthrich \[317\] 相同。

法国 MTPL 数据包含 6 个连续特征分量（我们将 Area 视为连续变量）、1 个二元分量和 2 个分类分量。我们使用标准化 (7.30) 对连续变量和二元变量进行预处理，使其中心化并具有单位方差。这将使我们能够如 (11.41) 所示进行变量选择。具有两个以上水平的分类变量更为困难。在初步尝试中，我们对分类变量使用独热编码。相比虚拟编码，我们更偏好独热编码，因为这确保对于所有水平，都存在一个分量 x#sub[j];，满足 x#sub[j]; ≠ 0。这一点很重要，因为在虚拟编码中，参考水平对应的项 β#sub[j];(x)x#sub[j]; 等于零（因为 x#sub[j]; = 0）。这使我们无法研究与参考水平对应的项与其他变量的交互作用。请注意，独热编码和虚拟编码都不会导致中心化和单位方差。

这种特征预处理为我们提供了一个维度为 q = 40 的特征向量$bold(x) in bb(R)^q$。为了对连续分量和二元分量进行变量选择，我们用两个额外的独立分量 x#sub[q+1]; 和 x#sub[q+2]; 扩展特征 x。我们选择两个分量，以探究特定的分布选择是否对 (11.41) 中接受/拒绝区间 I#sub[α]; 的选择有一定影响。我们对保单 1 ≤ i ≤ n 选择

#dmath($ x_(i \, q + 1) tilde.op^(upright("i.i.d.")) "Uniform" [- sqrt(3) \, sqrt(3)] #h(2em) upright("且") #h(2em) x_(i \, q + 2) tilde.op^(upright("i.i.d.")) cal(N) \( 0 \, 1 \) \, $)

这两组变量相互独立，并且独立于所有其他变量。我们用 q#sub[0]; = q + 2 定义扩展特征，并考虑 LocalGLMnet 回归函数

#dmath($ bold(x)^(+) med mapsto med upright(l o g) (mu \( bold(x)^(+) \)) = beta_0 + sum_(j = 1)^(q_0) beta_j \( bold(x)^(+) \) x_j . $)

我们选择对数连接函数对泊松索赔频率建模。时间风险暴露 v \> 0 既可以作为权重纳入 EDF，也可以作为典范尺度上的偏移项，两者得到相同的泊松模型，见第 5.2.3 节。

#envblock([清单 11.7 LocalGLMnet 架构], [
#align(center)[#image("../figures/fig_ch11_x07.png", width: 100%)]
], listing: true)

现在我们可以定义 LocalGLMnet 架构了。我们选择一个深度为 d = 4 的网络$bold(z)^(\( d : 1 \)) : bb(R)^(q_0) arrow.r bb(R)^(q_0)$，其神经元数为 (q#sub[1];, q#sub[2];, q#sub[3];, q#sub[4];) = (20, 15, 10, 42)。R 代码见清单 11.7。我们注意到，这比普通的 FN 网络复杂不了多少。该实现中稍显特殊之处在于第 11 行对截距 β#sub[0]; 的整合。自然，我们希望加入这个截距，然而没有简单直接的代码可以实现这一点。因此，我们通过以下方式对加性分解建模

#dmath($ bold(x)^(+) med mapsto med upright(l o g) (mu \( bold(x)^(+) \)) = alpha_0 + alpha_1 sum_(j = 1)^(q_0) beta_j \( bold(x)^(+) \) x_j \, $)

其中实值参数 α#sub[0]; 和 α#sub[1]; 在清单 11.7 的第 11 行进行估计。因此，在该实现中，回归注意力由 α#sub[1]; β#sub[j];(x#super[+];) 得到。当然，也有其他实现方式。该 LocalGLMnet 架构有 1’799 个待拟合的网络权重。

我们使用 8:2 的训练与验证数据划分以及 5’000 的批大小来拟合该 LocalGLMnet。我们初始化梯度下降算法，使其恰好从带有$beta_j \( bold(x)^(+) \) equiv hat(beta)_j^(upright(M L E))$的 GLM 开始。为此，我们将代码清单 11.7 第 8 行最后一层的所有权重设为零，$w_(l \, j)^(\( d \)) = 0$，并将相应截距设为该 GLM 的 MLE，即$w_(0 \, j)^(\( d \)) = hat(beta)_j^(upright(M L E))$。这给出了代码清单 11.7 第 10 行上的 GLM 初始化$sum_(j = 1)^(q_0) hat(beta)_j^(upright(M L E)) x_j$。此外，在该代码清单第 11 行，我们初始化 α#sub[1]; = 1 和$alpha_0 = hat(beta)_0^(upright(M L E))$。这意味着梯度下降算法从 MLE 估计的 GLM 开始。SGD 拟合比普通 FN 情形更快，可能原因是我们在 GLM 中开始时模型已经具有合理的线性项 x#sub[j];，并且只需在这些线性项周围寻找回归注意力 β#sub[j];(x#super[+];)。结果列于表 11.10 的倒数第二行。样本外结果略差于普通 FN 情形。原因有很多，例如独热编码中的许多水平可能带来更大的过拟合潜力，从而导致此处更早停止。若我们加入过多纯随机分量 x#sub[q+l];，l ≥ 1，也同样如此。由于平衡性质一般不再成立，我们应用偏置正则化步骤 (7.33) 来调整 α#sub[0]; 和 α#sub[1];，结果列于表 11.10 的最后一行；Richman–Wüthrich \[317\] 的注 3.1 给出了更精细的平衡性质修正。我们现在的目标是分析该解。

#tab("11.10", [运行时间、参数数量、样本内与样本外偏差损失（单位为 10#super[−2];）以及泊松回归的样本内平均频率，另见表 7.3], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[独热 FN（q#sub[1];，q#sub[2];，q#sub[3];）=（20，15，10）]],
  table.cell(align: left + horizon)[51s],
  table.cell(align: left + horizon)[1’306],
  table.cell(align: left + horizon)[23.757],
  table.cell(align: left + horizon)[23.885],
  table.cell(align: left + horizon)[6.96%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[基于 x#super[+]; 的 LocalGLMnet]],
  table.cell(align: left + horizon)[20s],
  table.cell(align: left + horizon)[1’799],
  table.cell(align: left + horizon)[23.728],
  table.cell(align: left + horizon)[23.945],
  table.cell(align: left + horizon)[7.46%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[基于 x#super[+]; 的 LocalGLMnet，偏差正则化]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[23.727],
  table.cell(align: left + horizon)[23.943],
  table.cell(align: left + horizon)[7.36%]
)
]])

#envblock([清单 11.8：从 LocalGLMnet 架构中提取回归注意力], [
#align(center)[#image("../figures/fig_ch11_x08.png", width: 100%)]
], listing: true)

我们首先分析两个附加分量 x#sub[i,q+1]; 和 x#sub[i,q+2];，它们分别服从均匀分布和高斯分布。清单 11.8 展示如何提取估计的回归注意力$hat(bold(beta)) \( bold(x)_i^(+) \)$。我们计算这两个附加分量的估计回归注意力的均值和标准差

#dmath($ macron(b)_(q + 1) = 0.0042 #h(2em) upright(" 且 ") #h(2em) macron(b)_(q + 2) = 0.0213 \, $)

以及

#dmath($ hat(s)_(q + 1) = 0.0516 #h(2em) upright(" 且 ") #h(2em) hat(s)_(q + 2) = 0.0482 . $)

从这些数字可以看出，回归注意力$hat(beta)_(q + 2) \( bold(x)_i \)$略有偏倚，而与标准差的量级相比，$hat(beta)_(q + 1) \( bold(x)_i \)$则相当居中。若选取显著性水平 α = 0.1%，我们得到双侧标准正态分位数 |Φ#super[−1];(α/2)| = 3.29。这为区间 (11.41) 提供了

#dmath($ I_alpha = #scale(x: 180%, y: 180%)[\[] Phi^(- 1) \( alpha \/ 2 \) dot.op hat(s)_(q + 1) \, med Phi^(- 1) \( 1 - alpha \/ 2 \) dot.op hat(s)_(q + 1) #scale(x: 180%, y: 180%)[\]] = \[ - 0.17 \, 0.17 \] . $)

图 11.14 展示了 2’000 份随机抽取保单$bold(x)_i^(+)$的连续和二元特征分量的估计回归注意力$hat(beta)_j \( bold(x)_i^(+) \)$，橙色区域显示显著性水平 α = 0.1% 下的接受域 I#sub[α];。聚焦于两个附加变量 x#sub[i,q+1]; 和 x#sub[i,q+2]; 的图，即图 11.14（下、中、右），我们观察到估计的回归注意力大多位于 I#sub[α]; 的置信边界内。这表明我们应剔除这两项（当然，这很清楚，因为我们是根据这些回归注意力设定边界的）。聚焦于其他变量，我们质疑是否纳入 VehPower 项，因为它似乎集中在 I#sub[α]; 内，因此我们不能拒绝原假设 H#sub[0];：β#sub[VehPower];(x) = 0。此外，Area 项的纳入需要进一步探讨。

#fig("11.14", [连续和二元特征分量 Area、BonusMalus、log-Density、DrivAge、VehAge、VehGas、VehPower 以及两个随机特征 x#sub[i,q+1]; 和 x#sub[i,q+2]; 在 2’000 份随机抽取保单$bold(x)_i^(+)$上的估计回归注意力$hat(beta)_j \( bold(x)_i^(+) \)$；橙色区域显示在显著性水平 α = 0.1% 下剔除项 β#sub[j];(x)x#sub[j]; 的区间 I#sub[α];], [#image("../figures/fig_ch11_11_14.png", width: 76%)])

我们提醒，剔除项 β#sub[j];(x)x#sub[j]; 并不必然意味着必须完全剔除 x#sub[j];，因为它仍可能在其他某个回归注意力$beta_(j') \( bold(x) \)$（j′≠ j）中发挥重要作用。因此，我们重新运行整个拟合过程，但剔除纯随机特征分量 x#sub[i,q+1]; 和 x#sub[i,q+2];，同时也剔除 VehPower 和 Area，以观察是否能得到一个具有相似预测能力的模型。这将意味着我们可以剔除这些变量，其意义类似于第 5.3 节的 LRT 和 Wald 检验中的变量选择。我们将剔除这些分量后的特征记为$bold(x)^(-) in bb(R)^(q - 2)$。

我们在约简后的特征$bold(x)_i^(-)$上重新拟合 LocalGLMnet，结果见表 11.11。我们观察到损失数值下降。事实上，这支持了剔除 VehPower 和 Area 的原假设。能够剔除 VehPower 的原因是它（充分）无助于解释响应中的系统性效应。能够剔除 Area 的原因略有不同：我们已经看到 Area 与 log-Density 高度相关，见图 13.12（右侧），结果表明模型中仅保留（对数尺度上的）Density 变量就足够了。

#tab("11.11", [运行时间、参数数量、样本内与样本外偏差损失（单位为 10#super[−2];）以及 Poisson 回归的样本内平均频率，另见表 7.3], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[运行]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\#]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本内]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[样本外]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[平均]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[时间]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[参数]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(L)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[在$cal(T)$上的损失]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[频率]],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Poisson 零模型]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[25.213],
  table.cell(align: left + horizon)[25.445],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[泊松 GLM3]],
  table.cell(align: left + horizon)[15s],
  table.cell(align: left + horizon)[50],
  table.cell(align: left + horizon)[24.084],
  table.cell(align: left + horizon)[24.102],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[独热 FN（q#sub[1];，q#sub[2];，q#sub[3];）=（20，15，10）]],
  table.cell(align: left + horizon)[51s],
  table.cell(align: left + horizon)[1’306],
  table.cell(align: left + horizon)[23.757],
  table.cell(align: left + horizon)[23.885],
  table.cell(align: left + horizon)[6.96%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[基于 x#super[+]; 的 LocalGLMnet]],
  table.cell(align: left + horizon)[20s],
  table.cell(align: left + horizon)[1’799],
  table.cell(align: left + horizon)[23.728],
  table.cell(align: left + horizon)[23.945],
  table.cell(align: left + horizon)[7.46%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[基于 x#super[+]; 的 LocalGLMnet，偏置正则化]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[23.727],
  table.cell(align: left + horizon)[23.943],
  table.cell(align: left + horizon)[7.36%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[基于 x#super[−]; 的 LocalGLMnet]],
  table.cell(align: left + horizon)[20s],
  table.cell(align: left + horizon)[1’675],
  table.cell(align: left + horizon)[23.715],
  table.cell(align: left + horizon)[23.912],
  table.cell(align: left + horizon)[7.30%],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[基于 x#super[.]; 的 LocalGLMnet，偏置正则化]],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[–],
  table.cell(align: left + horizon)[23.714],
  table.cell(align: left + horizon)[23.911],
  table.cell(align: left + horizon)[7.36%]
)
]])

下一步，我们应按照第11.4节所述，通过探索 nagging 预测器和/或自助法来分析这些结果的稳健性。我们暂不进行这一分析，但会更详细地说明表11.11中的 LocalGLMnet 解。

图11.15展示了2’000份随机抽取保单在显著连续与二元特征分量上的特征贡献$hat(beta)_j \( bold(x)_i^(-) \) x_(i \, j)$。品红色线给出样条拟合，黑点围绕这些样条分布得越分散，交互作用就越强；例如，较高的奖惩等级会与驾驶员年龄发生交互作用，这解释了黑点的散布。平均而言，频率随奖惩等级和密度增加而增加，随车辆年龄增加而降低；对于驾驶员年龄变量，理解交互作用很重要。我们观察到，log-Density 的样条拟合接近线性函数，这反映图11.14（右上）中的回归注意力$hat(beta)_(mono(D e n s i t y)) \( bold(x)_i \)$大体恒定。图5.4（右下）的边际图也证实了这一点，该图促使我们在表5.3的模型 Poisson GLM1 中为 log-Density 选择线性项。

#fig("11.15", [2’000份随机抽取保单$bold(x)_i^(-)$的显著连续与二元分量 BonusMalus、log-Density、DrivAge、VehAge 和 VehGas 的估计特征贡献$hat(beta)_j \( bold(x)_i^(-) \) x_(i \, j)$；品红色线给出样条拟合], [#image("../figures/fig_ch11_11_15.png", width: 90%)])

利用回归注意力，我们定义一种重要性度量。在以下数值分析中，我们考虑扩展特征 x#super[+];。我们设

#dmath($ upright(I M)_j = 1 / n sum_(i = 1)^n lr(|hat(beta)_j \( bold(x)_i^(+) \)|) \, $)

对于 1 ≤ j ≤ q + 2，并且其中我们对所有保单 1 ≤ i ≤ n 进行聚合。

图11.16展示了连续和二元变量 j 的重要性度量 IM#sub[j];。条形按这些重要性度量排序。该图证实了我们先前的结论：最不重要的变量是两个额外的纯随机分量 x#sub[i,q+1]; 和 x#sub[i,q+2];，其次是 Area 和 VehPower。这些正是从完整模型 x#super[+]; 转到简化模型 x#super[−]; 时所剔除的分量。

#fig("11.16", [连续变量和二元变量的重要性度量 IM#sub[j];], [#image("../figures/fig_ch11_11_16.png", width: 76%)])

接下来，我们通过研究梯度 (11.38) 来分析交互作用。图 11.17 展示了所有保单 i = 1, …, n 上连续变量 BonusMalus、log-Density、DrivAge 和 VehAge 的组件$partial hat(beta)_j \( bold(x)_i^(-) \) \/ partial x_k$关于 x#sub[j]; 的样条拟合。组件$partial hat(beta)_j \( bold(x)_i^(-) \) \/ partial x_j$显示了 x#sub[j]; 中的非线性。我们得出结论：BonusMalus、DrivAge 和 VehAge 应取非线性，而 log-Density 是线性的，因为$partial hat(beta)_j \( bold(x)_i^(-) \) \/ partial x_j approx 0$。组件$partial hat(beta)_j \( bold(x)_i^(-) \) \/ partial x_k$（k ≠ j）决定了交互作用。BonusMalus 与 DrivAge 之间的交互作用最强，并且 BonusMalus 与所有变量都有交互作用。另一方面，log-Density 仅与 BonusMalus 有交互作用。

#fig("11.17", [连续变量 BonusMalus、log-Density、DrivAge 和 VehAge 的导数$partial hat(beta)_j \( bold(x)_i^(-) \) \/ partial x_k$关于 x#sub[j]; 的样条拟合，覆盖所有保单 i = 1, …, n], [#image("../figures/fig_ch11_11_17.png", width: 76%)])

读者会注意到，我们在所有模型讨论中都排除了分类组件 VehBrand 和 Region。首先，这些组件未标准化为零均值和单位方差；其次，我们无法孤立地研究一个水平来决定保留还是剔除该变量。也就是说，类似于 group LASSO，我们需要同时研究每个分类特征组件的所有水平。我们在下一节中这样做，并在图 11.18 中以分类特征组件的回归注意力$hat(beta)_j \( bold(x) \)$作结，这些注意力似乎显著异于零（VehBrands B10、B11，以及 Regions R22、R43、R82、R93），但无法像刚才描述的那样进行变量选择。

#fig("11.18", [分类特征组件 VehBrand 和 Region 的回归注意力$hat(beta)_j \( bold(x) \)$的箱线图；y 轴尺度与图 11.15 相同], [#image("../figures/fig_ch11_11_18.png", width: 100%)])

#envblock([注 11.13], [
表 11.11 中的偏差正则化只是通过对 α#sub[0]; 和 α#sub[1]; 应用额外的 MLE 步骤得到的。或者，我们也可以定义新特征，然后对这些新（学习到的）特征$hat(bold(z))_1 \, dots.h \, hat(bold(z))_n$应用适当的 GLM 步骤。使用典范连接将为我们带来平衡性质。Richman–Wüthrich \[317\] 的注 3.1 对此进行了更详细的讨论。
])

=== 11.5.4　通过 LocalGLMnet 的正则化进行变量选择

自然的下一步是对回归注意力 β(x) 引入正则化；这是 Richman–Wüthrich \[318\] 提出的建议。我们选择定义 11.12 中具有截距参数$beta_0 in bb(R)$和网络权重 w 的 LocalGLMnet 架构 x↦μ(x)。为了拟合，我们考虑损失函数 L，并向该损失函数添加一个惩罚大回归注意力的正则化项。也就是说，我们旨在最小化

#eqn("11.42", $ arg min_(beta_0 \, bold(w)) 1 / n sum_(i = 1)^n L (Y_i \, mu \( bold(x)_i \)) - frak(R) \( bold(beta) \( bold(x)_i \) \) \, $)

带有惩罚项（正则化器）$frak(R) \( dot.op \) gt.eq 0$。对于惩罚项$frak(R)$，我们可以选择不同形式，例如，Zou–Hastie \[409\] 的弹性网正则化器可通过以下方式得到，见注 6.3，

#eqn("11.43", $ arg min_(beta_0 \, bold(w)) 1 / n sum_(i = 1)^n L (Y_i \, mu \( bold(x)_i \)) + eta (\( 1 - alpha \) parallel bold(beta) \( bold(x)_i \) parallel_2^2 + alpha parallel bold(beta) \( bold(x)_i \) parallel_1) \, $)

其中正则化参数 η ≥ 0，权重 α ∈ \[0, 1\]。当 α = 0 时得到岭正则化，当 α = 1 时得到 β(⋅) 的 LASSO 正则化。

对于分类特征分量的变量选择，我们更应使用 Yuan–Lin \[398\] 的组 LASSO 惩罚，另见 (6.5)。假设特征 x 具有自然的分组结构。我们考虑优化

#eqn("11.44", $ arg min_(beta_0 \, bold(w)) 1 / n sum_(i = 1)^n L (Y_i \, mu \( bold(x)_i \)) + sum_(k = 1)^K eta_k parallel bold(beta)_k \( bold(x)_i \) parallel_2 \, $)

其中正则化参数 η#sub[k]; ≥ 0，且 β#sub[k];(x) 汇集了 β(x) 中属于 x 的第 k 组 x#sub[k]; 的全部分量 β#sub[j];(x)。Yuan–Lin \[398\] 建议将正则化参数按如下方式缩放，其中 q#sub[k]; 是第 k 组的大小。注意，若每个组的大小均为 1，则恰好得到 LASSO 正则化。

求解优化问题 (11.44) 存在一些挑战，因为正则化项在零点处不可微。在第 6.2.5 节中，我们给出了广义投影算子（使用软阈值算子），以在广义线性模型(GLM)中求解组 LASSO 正则化。然而，这一方案在这里行不通：广义投影算子或许有助于将回归注意力 β(x#sub[i];) 投影回约束集$cal(C)$。但是，这并未告诉我们如何选择网络参数 w，因此在这里行不通。在另一种设定下，Oelker–Tutz \[288\] 建议对 (11.44) 中的各项使用可微的 𝜖-近似。选择 𝜖 \> 0，并对$bold(beta)_k in bb(R)^(q_k)$定义

#eqn("11.45", $ parallel bold(beta)_k parallel_(2 \, epsilon.alt) = sqrt(parallel bold(beta)_k parallel_2^2 + epsilon.alt) = sqrt(bold(beta)_k^top bold(beta)_k + epsilon.alt) quad arrow.r quad parallel bold(beta)_k parallel_2 #h(2em) upright("当 ") epsilon.alt arrow.b 0 . $)

这促使我们研究固定（小）的 𝜖 \> 0 下的优化问题

#eqn("11.46", $ arg min_(beta_0 \, bold(w)) 1 / n sum_(i = 1)^n L (Y_i \, mu \( bold(x)_i \)) + sum_(k = 1)^K eta_k parallel bold(beta)_k \( bold(x)_i \) parallel_(2 \, epsilon.alt) . $)

在图 11.19 中，我们绘制了 𝜖 ∈{10#super[−1];, 10#super[−2];, 10#super[−3];, 10#super[−4];, 10#super[−5];} 的这些 𝜖-近似。左图给出 𝜖 ↓ 0 时的结果，右图给出单位球

#dmath($ cal(B)_epsilon.alt = {bold(beta) = \( bold(beta)_1 \, bold(beta)_2 \)^top in bb(R)^2 \; med parallel bold(beta)_1 parallel_(2 \, epsilon.alt) + parallel bold(beta)_2 parallel_(2 \, epsilon.alt) = 1} . $)

#fig("11.19", [（左图）|β| 与$beta in bb(R)$的比较，以及（右图）对于 𝜖 ∈{10#super[−1];, 10#super[−2];, 10#super[−3];, 10#super[−4];, 10#super[−5];} 的单位球$cal(B)_epsilon.alt$与曼哈顿单位球的比较], [#image("../figures/fig_ch11_11_19.png", width: 100%)])

对于最后两个 𝜖 取值，与 ℓ#sub[1];-范数没有可见差异。

𝜖-近似的主要缺点在于，它不会将不重要的分量 β#sub[j];(x) 精确收缩到零。但它使我们能够识别不重要的（较小的）分量，随后可手动移除这些分量。正如 Lee 等\[237\] 所述，LASSO 正则化需要第二个模型校准步骤，即仅在所选分量上拟合模型（且不加正则化），以获得最优预测能力和最小偏差。因此，无论如何，在移除不重要分量后都需要第二个校准步骤。

=== 11.5.5　实验：LocalGLMnet 的 LASSO 正则化

我们重新审视应用于法国 MTPL 索赔频率数据的 LocalGLMnet 架构，见第 11.5.3 节。目标是进行组 LASSO 正则化，以便我们也能研究来自分类特征分量 VehBrand 和 Region 的各项的重要性。我们首先按如下方式预处理所有特征分量。我们对分类变量应用哑变量编码，然后将所有分量标准化为中心化和单位方差，这包括经哑变量编码的分量。

#envblock([代码清单 11.9 组 LASSO 正则化设计], [
#align(center)[#image("../figures/fig_ch11_x09.png", width: 100%)]
], listing: true)

下一步，我们需要定义自然分组。我们有 7 个连续和二元分量，其维数为 q#sub[k]; = 1（1 ≤ k ≤ 7）。VehBrand 为我们提供一个大小为 q#sub[8]; = 10 的组，Region 为我们提供一个大小为 q#sub[9]; = 21 的组。我们设置 K = 9 和$q = sum_(k = 1)^9 q_k = 38$。我们编写一个（某种）正则化设计矩阵，以编码 K 个组以及 x 的 q 个分量的权重。这在清单 11.9 中完成，为我们提供一个 38 × 9 的矩阵和权重。该正则化设计矩阵进入清单 11.10 第 13 行和第 16 行的惩罚项，对惩罚 ∥⋅∥#sub[2,𝜖]; 加权。

#envblock([代码清单 11.10 带组 LASSO 正则化的 LocalGLMnet], [
#align(center)[#image("../figures/fig_ch11_x10.png", width: 86%)]
], listing: true)

带组 LASSO 正则化的完整 LocalGLMnet 在清单 11.10 中给出，其中第 5–8 行展示回归注意力，第 10–16 行展示正则化，第 26 行的输出返回期望响应 v#sub[i]; μ(x#sub[i];) 和正则化项$sum_(k = 1)^K eta_k parallel bold(beta)_k \( bold(x)_i \) parallel zws_(2 \, epsilon.alt)$；在本例中，我们选择 𝜖 = 10#super[−5];。

#envblock([代码清单 11.11 组 LASSO 正则化泊松偏差损失], [
#align(center)[#image("../figures/fig_ch11_x11.png", width: 100%)]
], listing: true)

最后，我们需要编写损失函数 (11.42) 的代码。这在清单 11.11 中完成。我们将泊松偏差损失函数与组 LASSO 的 𝜖-近似$sum_(k = 1)^K eta_k parallel bold(beta)_k \( bold(x)_i \) parallel zws_(2 \, epsilon.alt)$相结合，后者由清单 11.10 输出。我们针对正则化参数 η ∈{0, 0.0025, 0.005} 将该网络拟合到法国 MTPL 数据（如上）。首先，我们注意到所得网络的竞争力并不充分，这可能是由于高维哑变量编码导致过拟合潜力过大，从而在梯度下降拟合中很早就停止。因此，这种方法可能无助于直接获得良好的预测模型，但可能有助于选择正确的特征分量以设计良好的预测模型。

图 11.20 给出了估计的回归注意力的重要性度量

#dmath($ upright(I M)_j = 1 / n sum_(i = 1)^n lr(|hat(beta)_j \( bold(x)_i \)|) \, $)

#fig("11.20", [组 LASSO 正则化 LocalGLMnet 在正则化参数 η ∈{0, 0.0025, 0.005} 下用于变量选择的重要性度量 IM#sub[j];：（左图）原始数据；（右图）随机置换的 Region 标签；两幅图的 x 轴尺度相同。], [#image("../figures/fig_ch11_11_20.png", width: 76%)])

所有分量 1 ≤ j ≤ q = 38。红色对应正则化参数 η = 0.005，红色 + 黄色对应 η = 0.0025，红色 + 黄色 + 绿色对应 η = 0（无正则化）。图 11.20（左）显示了原始（标准化）特征 x 上的结果。在连续特征中，观测到 VehPower 的红+黄柱远为最小，这证实了第 11.5.3 节的变量选择。在分类变量中，Region 似乎（平均而言）比 VehBrand 更重要，因为 Region 的红柱和黄柱总体上更大。VehBrand 和 Region 的所有这些红柱和黄柱都大于 VehPower 的柱，这支持纳入这两个分类变量。

图 11.20（右）验证了保留分类变量的这一决定。对于后一幅图，我们在整个保单组合中随机置换 Region，并在这一修改后的数据上再次运行相同的组 LASSO 正则化拟合程序。垂直黑线显示了在 η = 0.0025 时置换后的 Region 变量的平均重要性。我们看到只有 VehPower 的重要性度量更小，而所有其他变量都支配置换后的 Region 变量。这证实了我们上述结论。

我们得出结论：采用组 LASSO 正则化的 LocalGLMnet 架构有助于变量选择；更一般地，LocalGLMnet 架构有助于模型解释，发现进入回归函数的特征的交互作用和函数形式。在包含具有许多水平的分类变量的示例中，LocalGLMnet 方法可能无法得到完全有竞争力的回归模型。在这种情况下，LocalGLMnet 可用于变量选择，然后应在选定的变量上拟合另一种网络架构。或者，我们可以在准备性网络步骤中嵌入分类变量，然后使用这些分类变量的嵌入（在 LocalGLMnet 内保持固定）。

== 11.6　选定应用

=== 11.6.1　混合密度网络

在第6.3节中，我们介绍了混合分布，并给出了用于拟合这些混合分布的EM算法。EM算法包含两个步骤：期望步骤（E步）和最大化步骤（M步）。E步由(6.34)启发。在该步骤中，给定观测Y以及模型参数θ和p的参数估计，确定潜在变量Z的后验分布。M步(6.35)基于观测Y和Z的后验分布确定最优模型参数θ和p。通常，我们在M步中寻求MLE。然而，为使EM算法发挥作用，M步中不必真正取最大值，只要(6.38)中的单调性成立即可。因此，若在算法时刻t − 1我们已有参数估计$\( hat(bold(theta))^(\( t - 1 \)) \, hat(bold(p))^(\( t - 1 \)) \)$，则只要下一个估计$\( hat(bold(theta))^(\( t \)) \, hat(bold(p))^(\( t \)) \)$能提高对数似然即可，而不必是MLE；后一种方法称为广义EM（GEM）算法。正是这一点使得在通过使用梯度下降（上升）算法拟合的网络来建模参数的情形下，也可以使用EM算法。这些方法称为混合密度网络（MDNs）。

MDNs由Bishop \[35\]引入，他研究了高斯混合上的MDNs，并使用SGD和拟牛顿法进行模型拟合。MDNs也开始在精算界获得更多关注，近期论文包括Delong等\[95\]、Kuo \[230\]和Al-Mudafer等\[6\]，后两篇考虑将MDNs用于索赔准备金。

我们回顾所选EDF成员的混合密度。数据(Y#sub[i];, x#sub[i];, v#sub[i];)#sub[1≤i≤n];的不完全对数似然由下式给出，见(6.24)，

#dmath($ \( bold(theta) \, bold(phi) \, bold(p) \) med mapsto med ell_(bold(Y)) \( bold(theta) \, bold(phi) \, bold(p) \) &= sum_(i = 1)^n ell_(Y_i) \( bold(theta) \( bold(x)_i \) \, bold(phi) \( bold(x)_i \) \, bold(p) \( bold(x)_i \) \)\
 &= sum_(i = 1)^n upright(l o g) (sum_(k = 1)^K p_k \( bold(x)_i \) f_k (Y_i \; theta_k \( bold(x)_i \) \, frac(v_i, phi_k \( bold(x)_i \)))) \, $)

对于典范参数、离散参数、混合概率p ∈ Δ#sub[K];，且K表示混合分量数。MDNs用网络对这些参数建模。选择一个深度为d的FN网络$bold(z)^(\( d : 1 \)) : bb(R)^(q + 1) arrow.r { 1 } times bb(R)^(q_d)$，其输入维度q等于特征$bold(x) in cal(X) subset.eq { 1 } times bb(R)^q$的维度，输出维度为q#sub[d]; + 1。这给出学习表示z#sub[i]; = z#super[(d:1)];(x#sub[i];)。这些学习表示用于对参数建模。对于混合概率p，我们基于z#sub[i];构建一个逻辑分类GLM。对于（典范）连接h，我们设置线性预测器，见(5.72)，

#eqn("11.47", $ h \( bold(p) \( bold(z)_i \) \) = h (bold(p) (bold(z)^(\( d : 1 \)) \( bold(x)_i \))) = (chevron.l bold(beta)_1^P \, bold(z)_i chevron.r \, dots.h \, chevron.l bold(beta)_K^P \, bold(z)_i chevron.r)^top in bb(R)^K \, $)

以及回归参数。对于典范参数θ、均值参数μ以及离散参数φ，我们类似处理。选择严格单调且光滑的连接函数g#sub[μ];和g#sub[φ];，并考虑在1 ≤ k ≤ K时，对学习表示z#sub[i];建立双GLMs，

#eqn("11.48", $ g_mu \( mu_k \( bold(z)_i \) \) = chevron.l bold(beta)_k^mu \, bold(z)_i chevron.r #h(2em) upright(" 且 ") #h(2em) g_phi \( phi_k \( bold(z)_i \) \) = chevron.l bold(beta)_k^phi \, bold(z)_i chevron.r \, $)

以及均值参数和离散参数的回归参数。因此，合计起来，这给出一个网络参数维度，设q#sub[0]; = q，

#dmath($ r = sum_(m = 1)^d q_m \( q_(m - 1) + 1 \) + 3 K \( q_d + 1 \) . $)

#envblock([注记 11.14], [
#bullist((
[
回归函数 (11.47)–(11.48) 在记号使用上略有滥用，因为严格来说，它们应当是相对于特征$bold(x)_i in cal(X)$的函数，即我们应将学习到的表示 z#sub[i]; 理解为 x#sub[i];↦z#super[(d:1)];(x#sub[i];) 的简写形式。
],
[
说 (11.47) 是公式 (5.72) 的逻辑分类 GLM 并不完全正确，因为 (11.47) 并不能得到可识别的回归参数。事实上，我们应通过设定$bold(beta)_K^(bold(p)) = 0$将分类 GLM 的维数降至 K − 1，见 (5.70)，因为若已知所有其他标签的概率，则最后一个标签 K 的概率就完全确定；这也可说明将 h 称为典范连接是有充分依据的。由于在 FN 网络建模中我们本来就没有可识别性，因此忽略这一归一化（冗余），见下文 Listing 11.12 的第 16 行。
],
[
上述方案 (11.47)–(11.48) 建议对所有涉及的混合参数使用同一个网络 z#super[(d:1)];。这要求所选网络足够大，以便同时完成这些不同任务。或者，我们可以分别为 p、μ 和 φ 选择三个独立（并行）的网络。第二种方案不易容纳参数之间的（非平凡）交互作用，并且在拟合时也可能稳健性较差。
],
[
方案 (11.48) 为混合分量 f#sub[k];（1 ≤ k ≤ K）定义了双重 GLM。如果我们决定不将离散参数建模为依赖于特征，即设定$phi_k \( bold(z) \) equiv phi_k in bb(R)_(+)$，则混合分量是在学习到的表示 z#sub[i]; = z#super[(d:1)];(x#sub[i];) 上使用 GLM 建模的。然而，后一种方法仍然要求将离散参数 φ#sub[k]; 设为合理的值，因为它们会进入得分方程，这一点可从适配于 MDN 的 (6.29) 看出。因此，在 MDN 中，离散参数不会在得分方程中消去，这与单一分布情形不同。离散参数可以在 EM 算法的 M 步中估计（更新）（假设我们使用 EM 算法），也可以预先指定为给定的超参数。
],
[
如第 6.3 节所述，混合密度拟合可能具有挑战性，因为一般而言，混合密度的对数似然是无界的。因此，EM 算法的合适初始化对于成功拟合模型很重要。这个问题在 MDN 中不那么突出，因为我们在 SGD 拟合中使用早停，可防止拟合参数依赖于一小组观测。例如，例 6.13 不可能发生，因为单个观测 Y#sub[1]; 至多进入 SGD 的一个（小）批次，并且 SGD 算法会在所有批次之间提供良好的平衡。此外，早停意味着所选参数在验证数据上也必须表现良好，而验证数据与训练数据不相交（且独立）。
],
[
Delong 等\[95\] 提出了两种拟合此类 MDN 的不同方法。EM 拟合中的关键性质是在 M 步中保持单调性。对于 MDN，这可以通过将参数作为下一次 EM 迭代的偏移项来实现（在 Delong 等\[95\] 中称为“EM 网络提升”），或者将网络权重从一个循环前向传递到下一个循环（在 Delong 等\[95\] 中称为“EM 前向网络”）。我们将在下一例中介绍第二种方案。
]
,))
])

#envblock([例 11.15（Gamma 索赔额建模与混合密度网络）], [
我们重新审视例 6.14，该例对法国 MTPL 数据的索赔额建模。为对这些索赔额建模，我们选择混合分布 (6.39)，它包含四个 gamma 分量 f#sub[1];，…，f#sub[4]; 和一个 Lomax 分量 f#sub[5];。首先，我们再次在独立于特征信息 x 的情况下对这五个混合分量建模，特征信息仅进入混合概率 p(x) ∈ Δ#sub[5];。该建模方法受到图 13.17 的启发，该图表明特征主要对混合概率产生系统性影响。我们选择与例 6.14 相同的模型和特征信息。我们仅将用于对 p(x) 建模的逻辑分类 GLM 部分 (6.40) 替换为具有 (q#sub[1];, q#sub[2];) = (20, 10) 个神经元的深度 d = 2 的 FN 网络。Area、VehAge、DrivAge 和 BonusMalus 建模为连续变量，对于分类变量 VehBrand 和 Region，我们选择二维嵌入层。

#listingblock([代码清单 11.12 用于对混合概率 p(x) 建模的 MDN 的 R 代码], [
#image("../figures/fig_ch11_x12.png", width: 86%)
])

代码清单 11.12 展示了所选网络。第 13–16 行对混合概率 p(x) 建模。我们还整合了对混合密度 f#sub[1];，…，f#sub[5]; 的（齐次）参数的建模。代码清单 11.12 的第 18 和 24 行涉及 gamma 分量的均值和形状参数，第 21 行涉及 Lomax 分量的尾部参数 1∕β#sub[5];。注意，我们对该 Lomax 参数使用 sigmoid 激活。这意味着 1∕β#sub[5]; ∈ (0, 1)，因此 β#sub[5]; \> 1，从而强制得到有限均值模型。第 18 和 24 行上的指数激活确保这些参数为正。这些变量的输入 Bias 就是常数 1，即不随特征变化的齐次情形。

#listingblock([代码清单 11.13 混合密度负不完全对数似然], [
#image("../figures/fig_ch11_x13.png", width: 100%)
])

注意，到目前为止的大多数网络中，网络的输出等于我们试图预测的随机变量的期望响应。在这个 MDN 中，我们输出一个分布函数的参数，见代码清单 11.12 的第 27 行。在我们的情形中，该输出的维数为 14，随后进入代码清单 11.13 的得分函数。在第一次尝试中，我们仅通过实现由 (6.39) 得到的不完全对数似然，以蛮力方式拟合该 MDN。由于伽马函数 Γ(⋅) 在 keras \[77\] 中不易获得，我们用其鞍点近似替代伽马密度，见第 5.5.2 节。代码清单 11.13 给出了用于执行蛮力 SGD 拟合的混合密度的负对数似然。第 2–9 行给出四个伽马分量的鞍点近似，第 10 行给出尺度参数 M 的 Lomax 分量。注意，这种蛮力方法仅基于编码在 true\[,1\] 中的不完全观测 Y，见代码清单 11.13。

我们使用 SGD 的 nadam 版本，在代码清单 11.13 的得分函数下拟合代码清单 11.12 中的这个逻辑分类 FN 网络。此外，我们采用分层训练-验证划分；否则无法获得有竞争力的模型。结果见表 11.12 中“逻辑 FN 网络：蛮力拟合”一行。我们观察到（样本内）性能略差于逻辑 GLM。这不足以证明使用更复杂的网络架构是合理的。换言之，特征预处理在例 6.14 中似乎已经得到了适当处理。

#tab("11.12", [用于法国 MTPL 索赔额建模的混合模型；我们设定 M = 2′000], [#tablebody[
#table(
  columns: 4,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[\# 参数]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$ell_(bold(Y)) \( hat(bold(theta)) \, hat(bold(p)) \)$]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[$hat(mu) = bb(E)_(hat(bold(theta)) \, hat(bold(p))) \[ Y \]$]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[经验]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[2’266],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[零模型]],
  table.cell(align: left + horizon)[13],
  table.cell(align: left + horizon)[−199’306],
  table.cell(align: left + horizon)[2’381],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[逻辑 GLM，例 6.14]],
  table.cell(align: left + horizon)[193],
  table.cell(align: left + horizon)[−198’404],
  table.cell(align: left + horizon)[2’176],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[逻辑 FN 网络：蛮力拟合]],
  table.cell(align: left + horizon)[520],
  table.cell(align: left + horizon)[−198’623],
  table.cell(align: left + horizon)[2’003],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[逻辑 FN 网络：EM 拟合]],
  table.cell(align: left + horizon)[520],
  table.cell(align: left + horizon)[−198’449],
  table.cell(align: left + horizon)[2’119],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[MDN：蛮力拟合]],
  table.cell(align: left + horizon)[825],
  table.cell(align: left + horizon)[−198’178],
  table.cell(align: left + horizon)[2’144],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[MDN：EM 拟合]],
  table.cell(align: left + horizon)[825],
  table.cell(align: left + horizon)[−198’085],
  table.cell(align: left + horizon)[2’240]
)
]])

下一步，我们用（广义）EM 算法拟合该 MDN。E 步与例 6.14 完全相同。对于 M 步，已知（潜在混合成分）变量$hat(bold(Z))_i$，1 ≤ i ≤ n，意味着混合概率估计与混合密度估计完全解耦。因此，密度成分 f#sub[1];，…，f#sub[5]; 的参数可以直接使用单变量 MLE 估计，这与例 6.14 相同。唯一需要进一步解释的部分是用于 p(x) 的逻辑分类 FN 网络的估计。在 EM 迭代的每一轮循环中，我们希望找到 p(x) 的最优网络参数，同时必须确保单调性 (6.38)。遵循 Delong 等\[95\] 的“EM 前馈网络”方法，最容易实现的方式是在算法的第 t 轮循环中，直接用上一轮 t − 1 的最优网络参数初始化 FN 网络。因此，SGD 的起始参数反映了上一步的最优参数；并且由于 SGD 通常会降低损失，单调性 (6.38) 成立。后一说法并非严格成立，SGD 通过构建（小）批量引入了额外随机性，因此应显式跟踪单调性（这也确保早停规则选择得当）。我们已经实现了这种 EM-SGD 算法，本质上只需删去代码清单 11.12 的第 17–28 行，而第 13–16 行给出了完整响应。作为损失函数，我们选择分类（多类）交叉熵损失，见 (4.19)。表 11.12 中“逻辑 FN 网络：EM 拟合”一行的结果表明，与暴力拟合相比具有更优的拟合表现。然而，这种网络方法仍未优于 GLM 方法，这说明我们应坚持使用更简单的 GLM。

最后一步，我们还将伽马成分的均值参数 μ#sub[k];(x)，1 ≤ k ≤ 4，建模为特征相关的，以考察我们是否能从这种额外灵活性中获得预测能力，或者初始模型选择是否已足够。出于稳健性考虑，我们既未将伽马成分的形状参数 β#sub[k];，1 ≤ k ≤ 4，建模为特征相关的，也未将 Lomax 成分的尾部参数 β#sub[5]; 建模为特征相关的。该实现只需对代码清单 11.12 作小幅修改，见代码清单 11.14。

#listingblock([代码清单 11.14 用于建模混合概率 p(x) 和伽马均值 μ#sub[k];(x) 的 MDN 的 R 代码], [
#image("../figures/fig_ch11_x14.png", width: 86%)
])

对代码清单 11.14 的 MDN 架构进行暴力拟合，可以直接基于代码清单 11.13 的评分函数（负不完全对数似然）。在 EM 算法情形下，我们需要将评分函数改为考虑变量$hat(bold(Z))_i in Delta_5$的完全对数似然。这在代码清单 11.15 中完成，其中$hat(bold(Z))_i$编码在变量 true\[,2\] 至 true\[,6\] 中。

#listingblock([代码清单 11.15 混合密度负完全对数似然], [
#image("../figures/fig_ch11_x15.png", width: 100%)
])

我们使用两种不同的拟合方法拟合该MDN，结果见表11.12的最后两行。同样，EM拟合的性能略优于暴力拟合，且更大的对数似然表明，通过同时以特征依赖的方式对伽马分量的均值建模，我们可以获得预测能力。

图11.21将由EM拟合得到的MDN的QQ图与例6.14的逻辑分类GLM得到的QQ图进行比较。这些图非常相似。我们得出结论，在这个特定例子中，例6.14较简单的方案似乎就足够了。$square.filled.medium$

#fig("11.21", [混合模型的QQ图：（左）用于混合概率的逻辑分类GLM；（右）用于EM拟合的MDN。], [#image("../figures/fig_ch11_11_21.png", width: 100%)])
])

下一步，我们试图理解哪些特征分量对混合概率的影响最大。因此，与例6.14和例11.15类似，我们使用一个MDN，其中仅用网络拟合混合概率p(x)，并假定混合分量f#sub[1];, …, f#sub[K];是同质的。

#envblock([例11.16（使用LocalGLMnet的MDN）], [
我们重访例11.15。我们选择混合分布(6.39)，它有四个伽马分量f#sub[1];, …, f#sub[4];和一个Lomax分量f#sub[5];。我们选择其参数与特征无关。特征信息x应仅进入混合概率p(x) ∈ Δ#sub[5];，类似于例11.15的第一部分。我们将例11.15中用于对p(x)建模的逻辑FN网络替换为LocalGLMnet，以便分析变量的重要性，见第11.5节。

对于特征信息，我们选择连续变量Area、VehPower、VehAge、DrivAge和BonusMalus，二元变量VehGas以及分类变量VehBrand和Region，因此，与例11.15相比，我们增加了VehPower和VehGas。后两个变量此前未被纳入，因为关于图13.17，它们似乎并不重要。连续变量和二元变量经过中心化并归一化至单位方差。对于分类变量，我们使用二维嵌入层，随后将它们与连续变量拼接，并接一个归一化层（以确保所有分量处于同一尺度）。这为我们提供了一个10维特征向量。该特征向量补充了一个i.i.d.标准高斯分量，称为Random，以执行经验Wald型检验。我们将此预处理后的特征（在分类变量嵌入和归一化之后）称为$bold(x) in bb(R)^(q_0)$，其中q#sub[0]; = 11。

我们设计一个作用于该特征$bold(x) in bb(R)^(q_0)$的LocalGLMnet，用于对具有K = 5个水平的分类多类输出建模。因此，我们选择回归注意力

#dmath($ bold(z)^(\( d : 1 \)) : bb(R)^(q_0) arrow.r bb(R)^(q_0 times K) \, #h(2em) bold(x) mapsto bold(beta) \( bold(x) \) = (bold(beta)_1 \( bold(x) \) \, dots.h \, bold(beta)_K \( bold(x) \)) = bold(z)^(\( d : 1 \)) \( bold(x) \) \, $)

其中z#super[(d:1)];是一个深度为d的网络，具有维度为q#sub[0]; × K的矩阵值输出。对于（典范）连接h，这给出了预测器，见(5.72)，

#eqn("11.49", $ h \( bold(p) \( bold(x) \) \) = (beta_(1 \, 0) + chevron.l bold(beta)_1 \( bold(x) \) \, bold(x) chevron.r \, dots.h \, beta_(K \, 0) + chevron.l bold(beta)_K \( bold(x) \) \, bold(x) chevron.r)^top in bb(R)^K \, $)

带有截距$beta_(k \, 0) in bb(R)$，其中$bold(beta)_k \( bold(x) \) in bb(R)^(q_0)$是回归注意力$bold(beta) \( bold(x) \) = bold(z)^(\( d : 1 \)) \( bold(x) \) in bb(R)^(q_0 times K)$的第 k 列。我们还参考了注 11.14 的第二项，其涉及 (11.49) 中可能的降维，即实际上我们对 (11.49) 的右侧应用 softmax 激活函数，忽略了可识别性问题。此外，正如在 LocalGLMnet 的引言中，我们在 (11.49) 中将截距分量与其余特征分离。

我们使用例 11.15 中给出的 EM 版本拟合该 LocalGLMnet-MDN。我们基于与上述示例相同的分层训练-验证划分应用早停，这为我们提供了 -198’290 的对数似然，因此略大于表 11.12 中的相应数值。

更有趣的是，我们的目标是理解由$bold(beta) \( bold(x)_i \) = \( bold(beta)_1 \( bold(x)_i \) \, dots.h \, bold(beta)_5 \( bold(x)_i \) \) in bb(R)^(11 times 5)$给出的、遍及所有索赔 1 ≤ i ≤ n 的回归注意力。图 11.22 显示了所得的箱线图，其中五幅图中的每一幅对应一个混合分量 1 ≤ k ≤ 5，不同颜色表示提供注意力权重 β#sub[k,j];(x#sub[i];), 1 ≤ j ≤ 11 的 11 个特征分量。红色箱线图显示了 1 ≤ k ≤ 5 的纯随机分量 Random，它提供了经验 Wald 检验的接受域，该检验的原假设是对应项应被剔除。这一点由橙色阴影区域突出显示（显著性水平为 0.1%）。因此，只要箱线图位于该橙色阴影区域内，我们就可以考虑剔除该项，例如对于 k = 2（右上），Area、VehPower 和 Region2（作为二维区域嵌入的第二个分量）就是这种情况。注意这种解释需要谨慎，因为我们在类别概率中没有可识别性。

#fig("11.22", [不同混合分量 f#sub[1];、……、f#sub[5]; 下全部索赔 1 ≤ i ≤ n 的回归注意力$bold(beta) \( bold(x)_i \) = \( bold(beta)_1 \( bold(x)_i \) \, dots.h \, bold(beta)_5 \( bold(x)_i \) \) in bb(R)^(11 times 5)$的箱线图], [#image("../figures/fig_ch11_11_22.png", height: 12.8cm)])

第一个观察结果是，确实，VehPower 大部分位于橙色置信区域内，因此可以剔除。这并不适用于其他特征分量，因此我们应将它们保留在模型中。三个 gamma 混合分量 f#sub[1];、f#sub[2]; 和 f#sub[3]; 对应图 13.17 中位于 75、600 和 1’175 的三个众数。分量 f#sub[4]; 是覆盖整个索赔范围的 gamma 分量，而 f#sub[5]; 是建模尾部正则变化的 Lomax 分量。有趣的是，DrivAge 和 BonusMalus 似乎对混合分量 k = 1、k = 3 和 k = 4 非常重要（符号不同），图 13.17 支持这一点。Lomax 分量似乎主要受 DrivAge、VehBrand 和 Region 影响。只有混合分量 k = 2 较难解释。该分量似乎受大多数特征分量影响，特别是 VehAge、VehGas 和 VehBrand 的组合似乎很重要。这可能意味着混合分量 k = 2 属于某一类型的车辆。

下一步，我们可以研究交互作用及其对混合成分的影响，而 LASSO 正则化将为我们提供另一种变量选择方法，见第 11.5.4 节。我们不再这样做，并结束本例。
])

$square.filled.medium$

=== 11.6.2　条件期望的估计

FN 网络也已用于解决风险管理问题。我们简要介绍一个估值问题，然后描述解决该问题的一种方法。假设我们有负债现金流 Y#sub[1:T]; = (Y#sub[1];, …, Y#sub[T];)，在时间点 t = 1, …, T 具有（随机）支付 Y#sub[t];。假设该负债现金流 Y#sub[1:T]; 适应于基础概率空间$\( Omega \, cal(A) \, bb(P) \)$上的滤子$\( cal(A)_t \)_(1 lt.eq t lt.eq T)$。此外，假设在该概率空间上有一个定价核（状态价格平减因子）ψ#sub[1:T]; = (ψ#sub[1];, …, ψ#sub[T];)，它是一个$\( cal(A)_t \)_(1 lt.eq t lt.eq T)$-适应的随机向量，其分量严格为正 ψ#sub[t]; \> 0, a.s.，对所有 1 ≤ t ≤ T。未偿负债现金流在时间 1 ≤ τ \< T 的无套利价值可由下式定义（假设所有二阶矩存在）

#eqn("11.50", $ cal(R)_tau = sum_(s = tau + 1)^T 1 / psi_tau bb(E) [psi_s Y_s\| cal(A)_tau] . $)

关于使用状态价格平减因子的无套利定价的数学背景，我们参考 Wüthrich–Merz \[393\]。$cal(A)_tau$-可测的量$cal(R)_tau$称为时间 τ 的未偿负债准备金。从风险管理和偿付能力角度看，我们希望理解从时间 0 观察到的准备金$cal(R)_tau$的波动性，即我们尝试对从时间 0 观察到的随机变量$cal(R)_tau$建模（基于平凡 σ-代数$cal(A)_0 = { nothing \, Omega }$）。在应用问题中，困难常常在于 (11.50) 中求和项下的条件期望无法以闭式形式计算。因此，$cal(R)_tau$的分布无法显式确定。

我们为 (11.50) 中条件期望的计算提供一种数值解法。假设信息集$cal(A)_tau$可以由随机向量 X#sub[τ]; 描述，即$cal(A)_tau = sigma \( bold(X)_tau \)$。在这种情况下，我们将 (11.50) 重写如下

#eqn("11.51", $ cal(R)_tau = sum_(s = tau + 1)^T 1 / psi_tau bb(E) [psi_s Y_s\| bold(X)_tau] . $)

后者现在表明，我们可以将 (11.51) 中的条件期望确定为特征 X#sub[τ]; 的回归函数，并且我们尝试理解当 s \> τ 时

#eqn("11.52", $ bold(x)_tau med mapsto med bb(E) [psi_s / psi_tau Y_s\| bold(X)_tau = bold(x)_tau] . $)

随机变量$cal(R)_tau$随后可以通过模拟经验确定。这需要两个步骤：(1) 在给定 X#sub[τ]; = x#sub[τ]; 的条件下，我们必须能够模拟 ψ#sub[s]; Y#sub[s];∕ψ#sub[τ];。这使我们能够用回归函数估计条件期望 (11.52)。(2) 我们需要能够模拟 X#sub[τ];。这为我们提供了 (11.52) 中特定选择 X#sub[τ]; = x#sub[τ]; 的经验发生概率，进而给出$cal(R)_tau$的经验版本。

理论上，该问题可通过嵌套模拟来处理；嵌套模拟是一种两阶段程序，先执行步骤 (2)，然后针对步骤 (2) 的每个实现，用蒙特卡洛模拟从经验上计算步骤 (1)，例如见 Lee \[242\] 和 Glynn–Lee \[161\]。这种两阶段嵌套模拟程序的缺点在于计算需求较高。在 Carriere \[65\]、Tsitsiklis–Van Roy \[356\] 和 Longstaff–Schwartz \[257\] 关于美式期权定价的工作基础上，Broadie 等\[55\] 和 Ha–Bauer \[177\] 提出将未来现金流回归到依赖于状态变量 X#sub[τ]; 的有限多个基函数上。最近，诸如 FN 网络之类的机器学习工具已被提出用于确定这些基函数和回归函数，例如见 Cheridito 等\[74\] 或 Krah 等\[224\]。

在下文中，我们假设所考虑的所有随机变量都是平方可积的，因此可以在标量积为$chevron.l X \, Z chevron.r = bb(E) \[ X Z \]$（对$X \, Z in cal(L)^2 \( Omega \, cal(A) \, bb(P) \)$）的 Hilbert 空间中进行处理。此外，为简便起见，我们省略时间指标，并通过假设 ψ#sub[s];∕ψ#sub[τ]; ≡ 1 省略 (11.52) 中的随机折现。这些简化在技术上并非本质性的，但可简化我们的概述。条件期望$mu \( bold(X) \) = bb(E) \[ Y \| bold(X) \]$随后可通过将 Y 正交投影到由 X 生成的子空间 σ(X)（在 Hilbert 空间$cal(L)^2 \( Omega \, cal(A) \, bb(P) \)$中）来求得。也就是说，条件期望是使均方误差最小的可测函数$mu : bb(R)^q arrow.r bb(R)$，X↦μ(X)

#eqn("11.53", $ bb(E) [\( Y - mu \( X \) \)^2] =^(!) min \, $)

在所有关于 X 的可测函数中。在例 3.7 中，我们已经看到，μ(⋅) 是该问题的极小化函数当且仅当

#eqn("11.54", $ mu \( bold(x) \) = arg min_(m in bb(R)) integral_(bb(R)) \( y - m \)^2 d F_(Y divides bold(x)) \( y \) \, $)

对 p#sub[x];-几乎处处$bold(x) in bb(R)^q$，其中 p#sub[x]; 是 X 的分布，F#sub[Y |x]; 是在给定特征 X=x 时 Y 的条件分布；另见 (3.6)。

在假设可以在$bb(P)$下模拟观测 (Y, X) 的前提下，我们可通过限制到足够丰富的回归函数族来近似求解 (11.53)–(11.54)。选择深度为 d、连接为恒等连接 g(x)=x 的 FN 网络$bold(z)^(\( d : 1 \)) : bb(R)^q arrow.r bb(R)^(q_d)$。最优网络参数$hat(bold(theta.alt))$通过最小化下式得到：

#eqn("11.55", $ hat(bold(theta.alt)) = arg min_(bold(theta.alt) in bb(R)^r) 1 / n sum_(i = 1)^n (Y_i - ⟨bold(beta) \, bold(z)^(\( d : 1 \)) \( X_i \)⟩)^2 \, $)

其中 (Y#sub[i];, X#sub[i];)，1 ≤ i ≤ n，是 (Y, X) 的独立同分布副本。这为我们提供了拟合的 FN 网络$hat(bold(z))^(\( d : 1 \)) \( dot.op \)$和拟合的输出参数$hat(bold(beta))$。它们可用于得到对条件期望（即 (11.54) 的解）的近似，

#eqn("11.56", $ bold(x) med mapsto med hat(mu) \( bold(x) \) med = med ⟨hat(bold(beta)) \, hat(bold(z))^(\( d : 1 \)) \( bold(x) \)⟩ med approx med mu \( bold(x) \) = bb(E) [Y\| bold(X) = bold(x)] . $)

这进而使我们能够通过模拟特征 X 并将其代入 (11.56) 的左侧，从经验上近似 (11.51) 中的随机变量。

#envblock([注 11.17], [
#bullist((
[
涉及不同类型的误差。首先，如果所选的 FN 网络族不够丰富，无法很好地近似条件期望，则存在不可约的近似误差。例如，如果我们选择双曲正切激活函数，那么自然地，对于固定的网络参数 𝜗，z#super[(d:1)];(⋅) 是一致有界的。这不一定适用于条件期望$bb(E) \[ Y \| bold(X) = dot.op \]$，因此尾部近似可能较差。其次，我们考虑基于 (11.55) 中有限样本的近似。然而，通过令 n →∞，可以使该误差任意小。样本内过拟合不应成为问题，因为我们可以生成任意大样本量的样本。第三，在得到近似 (11.56) 后，我们仍需模拟独立同分布的样本 X#sub[k];，k ≥ 1，其与 X 具有相同分布，以经验近似 (11.51) 中随机变量$cal(R)_tau$的分布。同样，在这一步中，我们受益于可以模拟无限多个样本以减轻该近似误差。
],
[
为了拟合 (11.55) 中的网络参数 𝜗，我们使用独立同分布的副本 (Y#sub[i];, X#sub[i];)，1 ≤ i ≤ n，它们在$bb(P)$下与 (Y, X) 具有相同分布。然而，为了获得对回归函数 x↦μ(x) 的良好近似，我们只需从$F_(Y \| bold(x)_i) \( dot.op \) = bb(P) \[ dot.op \| bold(X)_i = bold(x)_i \]$模拟$Y_i \| zws_({ bold(X)_i = bold(x)_i })$，而 X#sub[i]; 可以从与 p#sub[x]; 等价的任意分布中模拟，并且我们仍能得到 (11.54) 中正确的条件期望。这一点值得提及，因为如果我们需要在 X 的某些特征空间部分获得更高精度，我们可以通过为 X 选择一个分布来应用某种重要性采样，该分布在相应特征空间部分产生的样本比 X 的原始（真实）分布 p#sub[x]; 更多；这一方案已在 Cheridito 等\[74\] 中强调。
]
,))
])

我们研究 Ha–Bauer \[177\] 和 Cheridito 等\[74\] 给出的例子。该例子考虑具有保证最低收入给付（GMIB）的变额年金（VA），我们重新审视 Cheridito 等\[74\] 的网络方法。

#envblock([例 11.18（条件期望的近似）], [
我们考虑 Ha–Bauer \[177\] 中引入并研究的带有 GMIB 的 VA 例子。该例子涉及一个三维随机过程，对于 t ≥ 0，

#dmath($ bold(X)_t = \( q_t \, r_t \, m_(x + t) \) \, $)

其中 q#sub[t]; 是 VA 账户在时间 t 的对数值，r#sub[t]; 是时间 t 的短期利率，m#sub[x+t]; 是在时间 0 年龄为 x 的人在时间 t 的死亡力。该保险合约在固定到期日 T \> 1 的给付由下式给出：

#dmath($ S = S \( bold(X)_T \) = max {e^(q_T) \, thin b thin a_(x + T) \( r_T \, m_(x + T) \)} \, $)

其中$e^(q_T)$是时间 T 的 VA 账户价值，b a#sub[x+T];(r#sub[T];, m#sub[x+T];) 是时间 T 的 GMIB，由面值 b \> 0 构成，且 a#sub[x+T];(r#sub[T];, m#sub[x+T];) 是在时间 T 年龄为 x + T 的人的即期年金价值。我们的目标是对条件期望建模

#eqn("11.57", $ mu \( bold(X)_tau \) &= D \( tau \, T \; bold(X)_tau \) med bb(E) [S \( bold(X)_T \)\| bold(X)_tau]\
 &= D \( tau \, T \; bold(X)_tau \) med bb(E) [max {e^(q_T) \, thin b thin a_(x + T) \( r_T \, m_(x + T) \)}\| bold(X)_tau] \, $)

对于固定的估值时点 0 \< τ \< T，且其中 D(τ, T) = D(τ, T;X#sub[τ];) 是 σ(X#sub[τ];)-可测的贴现因子。这需要明确指定作为 (r#sub[T];, m#sub[x+T];) 函数的 GMIB 项、对随机过程 (X#sub[t];)#sub[0≤t≤T]; 建模，以及指定贴现因子 D(τ, T;X#sub[τ];)。在金融与精算估值中，(11.57) 中的回归函数 μ(⋅) 应反映无套利价格。因此，(11.57) 中的$bb(P)$应为相对于所选计价单位的等价鞅测度。在我们的情形中，我们选择死亡力 (m#sub[x+t];)#sub[t]; 调整后的零息债券价格作为计价单位。这意味着$bb(P)$是经死亡调整的远期测度；详情及其显式推导参见 Ha–Bauer \[177\] 第 5.1 节。特别地，Ha–Bauer \[177\] 为 (X#sub[t];)#sub[t]; 引入了一个基于三维布朗运动的模型，并从中显式推导出所有相关项。我们在此略去这些计算，因为一旦确定了 GMIB 项和贴现因子，一切就归结为了解随机向量 (X#sub[τ];, X#sub[T];) 在相应概率测度$bb(P)$下的分布。我们选择初始年龄 x = 55、到期期限 T = 15 以及（偿付能力）时间范围 τ = 1。在 Ha–Bauer \[177\] 的模型与参数化下，我们得到在$bb(P)$下的多元高斯分布，由下式给出

#eqn("11.58", $ (X_tau \, X_T)^top = (q_tau \, r_tau \, m_(x + tau) \, q_T \, r_T \, m_(x + T))^top \
 quad tilde.op cal(N) (vec(4.64, 0.02, 0.01, 4.71, 0.02, 0.03) mat(delim: "(", row-gap: #0.24em, column-gap: #0.16em, 3.2 dot.op 10^(- 2), - 4.8 dot.op 10^(- 4), 1.3 dot.op 10^(- 5), 3.1 dot.op 10^(- 2), - 1.4 dot.op 10^(- 5), 3.6 dot.op 10^(- 5); - 4.8 dot.op 10^(- 4), 7.9 dot.op 10^(- 5), - 4.4 dot.op 10^(- 7), - 1.7 dot.op 10^(- 4), 2.4 dot.op 10^(- 6), - 1.2 dot.op 10^(- 6); 1.3 dot.op 10^(- 5), - 4.4 dot.op 10^(- 7), 1.5 dot.op 10^(- 6), 1.2 dot.op 10^(- 5), - 1.3 dot.op 10^(- 8), 4.1 dot.op 10^(- 6); 3.1 dot.op 10^(- 2), - 1.7 dot.op 10^(- 4), 1.2 dot.op 10^(- 5), 4.5 dot.op 10^(- 1), - 1.3 dot.op 10^(- 3), 3.0 dot.op 10^(- 4); - 1.4 dot.op 10^(- 5), 2.4 dot.op 10^(- 6), - 1.3 dot.op 10^(- 8), - 1.3 dot.op 10^(- 3), 2.0 dot.op 10^(- 4), - 2.5 dot.op 10^(- 6); 3.6 dot.op 10^(- 5), - 1.2 dot.op 10^(- 6), 4.1 dot.op 10^(- 6), 3.0 dot.op 10^(- 4), - 2.5 dot.op 10^(- 6), 7.4 dot.op 10^(- 5))) . $)

在 Ha–Bauer \[177\] 的模型设定下，还可以进一步推导出贴现因子与年金。对 t ≥ 0 和 k \> 0，定义仿射期限结构

#dmath($ F \( t \, k \; r_t \, m_(x + t) \) = exp {A \( t \, t + k \) - B \( t \, t + k \; alpha \) r_t - B \( t \, t + k \; - kappa \) m_(x + t)} \, $)

其中确定性函数为

#dmath($ B \( t \, t + k \; alpha \) = frac(1 - e^(- alpha k), alpha) , $)

#dmath($ A \( t \, t + k \) = macron(gamma) (B \( t \, t + k \; alpha \) - k) \
 + quad frac(sigma_r^2, 2 alpha^2) (k - 2 B \( t \, t + k \; alpha \) + B \( t \, t + k \; 2 alpha \)) \
 + quad frac(psi^2, 2 kappa^2) (k - 2 B \( t \, t + k \; - kappa \) + B \( t \, t + k \; - 2 kappa \)) \
 + quad frac(𝜚_(2 \, 3) sigma_r psi, alpha kappa) (B \( t \, t + k \; - kappa \) - k + B \( t \, t + k \; alpha \) - B \( t \, t + k \; alpha - kappa \)) . $)

其中短期利率过程的参数为 α = 25%、σ#sub[r]; = 1%，死亡力的参数为 κ = 7%、ψ = 0.12%，短期利率与死亡力之间的相关系数为 ϱ#sub[2,3]; = −4%，以及短期利率过程经风险市场价格调整的均值回复水平$macron(gamma) = 1.92 %$。这些公式之所以能够推出，是因为我们在仿射高斯结构下工作。贴现因子于是由下式给出

#dmath($ D \( tau \, T \; bold(X)_tau \) = F \( tau \, T - tau \; r_tau \, m_(x + tau) \) \, $)

年金由下式确定（我们将年龄上限设为 55 + 50 = 105）

#dmath($ a_(x + T) \( r_T \, m_(x + T) \) = sum_(k = 1)^50 F \( T \, k \; r_T \, m_(x + T) \) . $)

此外，我们设定面值 b = 10.79205。该参数化意味着 VA 账户价值$e^(q_T)$超过 GMIB b a#sub[x+T];(r#sub[T];, m#sub[x+T];) 的概率约为 40%，即在约 60% 的情形下我们行使 GMIB 期权。图 11.23 显示了这两个变量的边缘密度，此外，它们的相关性接近于 0。

#fig("11.23", [VA 账户价值$e^(q_T)$与 GMIB 价值 b a#sub[x+T];(r#sub[T];, m#sub[x+T];) 的边缘密度], [#image("../figures/fig_ch11_11_23.png", width: 76%)])

模型现已完全设定，因此我们可以将 (11.57) 中的条件期望估计为 X#sub[τ]; 的函数。因此，我们从 (11.58) 模拟 n = 3′000′000 个独立同分布的高斯观测$\( bold(X)_tau^(\( i \)) \, bold(X)_T^(\( i \)) \)$，1 ≤ i ≤ n。这为我们提供了观测值

#dmath($ Y_i &= D \( tau \, T \; bold(X)_tau^(\( i \)) \) med S \( bold(X)_T^(\( i \)) \)\
 &= F \( tau \, T - tau \; r_tau^(\( i \)) \, m_(x + tau)^(\( i \)) \) med max {e^(q_T^(\( i \))) \, b thin sum_(k = 1)^50 F \( T \, k \; r_T^(\( i \)) \, m_(x + T)^(\( i \)) \)} . $)

所得数据$\( Y_i \, bold(X)_tau^(\( i \)) \)_(1 lt.eq i lt.eq n)$用于确定 (11.57) 中的回归函数 μ(⋅)。我们按照 Ha–Bauer \[177\] 的最小二乘蒙特卡洛近似选择 n = 3′000′000 个样本。

我们选择深度为 d = 3 的前馈神经网络来近似 μ(⋅)。对于三个前馈神经网络层，我们选择 (q#sub[1];, q#sub[2];, q#sub[3];) = (20, 15, 10) 个神经元，采用双曲正切激活函数，并将输出激活函数选为恒等函数；与 Cheridito 等\[74\] 相比，我们选择了更复杂的网络，因为这似乎能带来更准确的结果。我们使用平方损失函数拟合该前馈神经网络。平方损失由 (11.55) 启发。此外，我们对具有不同种子的 20 次运行取平均。因此，对于 20 个不同种子 1 ≤ k ≤ 20，我们得到 20 个拟合的前馈神经网络$hat(mu)_k \( dot.op \)$，而 nagging 预测器通过取平均得到

#dmath($ hat(mu) \( dot.op \) = 1 / 20 sum_(k = 1)^20 hat(mu)_k \( dot.op \) . $)

然后我们从多元高斯分布 (11.58) 生成新的独立同分布样本$bold(X)_tau^(\( l \))$，1 ≤ l ≤ L，其中这次我们只需要前 3 个分量。这给出了经验样本

#eqn("11.59", $ hat(mu) \( bold(X)_tau^(\( l \)) \) #h(2em) upright("对所有 ") 1 lt.eq l lt.eq L \, $)

从而提供一个经验分布$hat(F)_(mu \( bold(X)_tau \))$，它近似于 (11.57) 中给出的 μ(X#sub[τ];) 的分布。在风险管理和偿付能力分析中，该经验分布可用于估计从时刻 0 看的估值 μ(X#sub[τ];) 在不同安全水平 p ∈ (0, 1) 下的风险价值（VaR）和（上）条件尾部期望（CTE）

#dmath($ hat(upright(V a R))_p = hat(F)_(mu \( bold(X)_tau \))^(- 1) \( p \) = inf {y in bb(R) \; med hat(F)_(mu \( bold(X)_tau \)) \( y \) gt.eq p} \, $)

以及

#dmath($ hat(upright(C T E))_p = bb(E)_(hat(F)_(mu \( bold(X)_tau \))) \[hat(mu) \( bold(X)_tau \) lr(|med hat(mu) \( bold(X)_tau \) > hat(upright(V a R))_p]) . $)

我们也可参考第 11.3 节。VaR 和 CTE 是保险实践中常用的两种风险度量，它们决定了经营相应保险业务所需的必要风险承担资本。通常，VaR 在 p = 99.5% 下评估，即我们允许存在 0.5% 的违约概率，也就是在 τ = 1 年的时间范围内无法覆盖估值变化。或者，CTE 在 p = 99% 下考虑，这意味着我们需要充足资本，以在 1 年时间范围内平均覆盖最差的 1% 估值变化。

图 11.24 展示了我们的前馈神经网络近似结果。箱线图显示了在 20 个不同种子下估计值$hat(mu)_k \( dot.op \)$的各个结果，水平线显示了 nagging 预测器 (11.59) 的结果。位于 140.97 的红线给出了 p = 99.5% 下的估计 VaR，该值略大于 Ha–Bauer \[177\] 中的最佳估计 139.47（橙线），后者基于涉及 37 个单项式和 40’000’000 个模拟样本的函数近似。p = 99.5% 和 p = 99% 下的 CTE 分别为 145.09 和 141.49。我们得出结论：在本例中，对于带有 GMIB 的这种 VA，$hat(upright(V a R))_(99.5 %)$（在欧洲使用）和$hat(upright(C T E))_(99 %)$（在瑞士使用）的大小近似相同。

#fig("11.24", [所得的$hat(upright(V a R))_(99.5 %)$（红色）、$hat(upright(C T E))_(99.5 %)$（绿色）和$hat(upright(C T E))_(99 %)$（蓝色）；橙线给出 Ha–Bauer \[177\] 在 99.5% VaR 下的结果], [#image("../figures/fig_ch11_11_24.png", width: 76%)])

本示例展示了如何求解需要计算条件期望的问题。或者，我们可以探索 LocalGLMnet 架构，该架构使我们能够根据在时间 τ 可用的信息 X#sub[τ]; 更明确地解释条件期望。这在实践中也可能具有相关性，因为它能够确定基础保险业务的主要风险驱动因素。

图 11.25 以蓝色显示了 X#sub[τ]; = (q#sub[τ];, r#sub[τ];, m#sub[x+τ];) 各分量的边缘密度。我们以红色显示 X#sub[τ]; 相应的条件密度，其条件为$hat(mu) \( bold(X)_tau \) > hat(upright(V a R))_(99.5 %)$；因此，这些是导致损失超过$hat(mu) \( bold(X)_tau \)$的 99.5% VaR 的特征值 X#sub[τ];。从该图我们得出结论：VaR 的主要驱动因素是 VA 账户变量 q#sub[τ];，而在超过 VaR 时，短期利率 r#sub[τ]; 和死亡力 m#sub[x+τ]; 相较于其无条件对应值略低。这些较小值的解释是，它们导致较少的折现，并因此导致更大的 GMIB 值。如注 11.17 所述，这对于探索重要性抽样是有用信息。本示例到此结束。$square.filled.medium$

#fig("11.25", [在 99.5% 水平上触发 VaR 的特征值 X#sub[τ];：（左）VA 账户对数值 q#sub[τ];，（中）短期利率 r#sub[τ];，以及（右）死亡力 m#sub[x+τ];；蓝色表示完整密度，红色表示以高于$hat(mu) \( bold(X)_tau \)$的 99.5% VaR 为条件的条件密度。], [#image("../figures/fig_ch11_11_25.png", width: 100%)])
])

=== 11.6.3　贝叶斯网络：展望

本节简要介绍贝叶斯网络和变分推断。我们将本节视为朝该方向开展更多研究的动机。在第 11.4 节中，我们通过自助法评估了模型不确定性。或者，我们可以采取贝叶斯视角。我们从涉及网络参数 𝜗 的固定网络架构出发。第 6.1 节所考虑的贝叶斯方法在网络参数空间上（关于测度 ν）选择先验密度 π(𝜗)。对于给定数据 (Y, x)，我们随后可以按如下方式计算 𝜗 的后验密度：

#eqn("11.60", $ pi (bold(theta.alt)\| Y \, bold(x)) med prop med f (Y \, bold(theta.alt)\| bold(x)) = f (Y\| bold(theta.alt) \, bold(x)) pi \( bold(theta.alt) \) . $)

具有特征 x#super[†]; 的新数据点 Y#super[†];，在给定观测 (Y, x) 时，具有条件密度：

#dmath($ f \(y^dagger lr(|bold(x)^dagger \; Y \, bold(x))) = integral_(bold(theta.alt)) f (y^dagger\| bold(theta.alt) \, bold(x)^dagger) pi (bold(theta.alt)\| Y \, bold(x)) d nu \( bold(theta.alt) \) \, $)

假定在给定 𝜗 时，(Y, x) 与 (Y#super[†];, x#super[†];) 条件独立。因此，只剩下确定网络参数 𝜗 的后验密度 (11.60)。不幸的是，由于维数灾难，这是一个相当具有挑战性的问题，而且即使是 HMC 等先进的 MCMC 方法，也往往无法得到令人满意的结果（收敛性）；关于 MCMC，我们参见第 6.1 节。出于这一原因，人们通常探索近似推断方法，例如参见 Bishop \[36\] 的第 10 章或 Jospin 等\[205\] 的教程。一种可扩展的方案是使用所谓的变分推断方法近似后验密度。下面将对此进行介绍。

选择一个（更易处理的）密度族$cal(F) = { q \( dot.op \; theta \) \; theta in bold(Theta) }$，其支撑与先验π(⋅)相同，并由$theta in bold(Theta) subset bb(R)^K$参数化。该族$cal(F)$称为变分分布集，目标是找到最接近后验密度(11.60)的变分密度$q \( dot.op \; theta \) in cal(F)$。

为评估两个密度之间的相似性，我们使用KL散度，它分析从$pi (dot.op\| Y \, bold(x))$到q(⋅;θ)的散度，该散度由下式给出

#dmath($ D_(upright(K L)) (q \( dot.op \; theta \) #scale(x: 180%, y: 180%)[\|] #scale(x: 180%, y: 180%)[\|] pi (dot.op\| Y \, bold(x))) = integral_(bold(theta.alt)) q \( bold(theta.alt) \; theta \) upright(l o g) (frac(q \( bold(theta.alt) \; theta \), pi (bold(theta.alt)\| Y \, bold(x)))) d nu \( bold(theta.alt) \) . $)

在给定数据(Y, x)下，$cal(F)$内的最优近似通过求解下式得到

#dmath($ hat(theta) = hat(theta) \( Y \, bold(X) \) = arg min_(theta in Theta) D_(K L) (q \( dot.op \; theta \) mid(parallel) pi \( dot.op divides Y \, bold(X) \)) \; $)

目前我们暂不考虑存在性和唯一性问题。一个主要困难在于计算该KL散度，因为它涉及给定(Y, x)时𝜗的难以处理的后验密度。我们修改优化问题，以便绕开对该KL散度的显式计算。

#envblock([引理 11.19], [
我们有如下恒等式

#dmath($ upright(l o g) f \( Y \| bold(x) \) = cal(E) \( theta \| Y \, bold(x) \) + D_(upright(K L)) (q \( dot.op \; theta \) #scale(x: 180%, y: 180%)[\|] #scale(x: 180%, y: 180%)[\|] pi (dot.op\| Y \, bold(x))) \, $)

对于（无条件）密度 f(y|x) =∫#sub[𝜗]; f(y|𝜗, x)π(𝜗)dν(𝜗) 以及所谓的证据下界（ELBO）

#dmath($ cal(E) \( theta \| Y \, bold(x) \) = integral_(bold(theta.alt)) q \( bold(theta.alt) \; theta \) upright(l o g) (frac(f (Y \, bold(theta.alt)\| bold(x)), q \( bold(theta.alt) \; theta \))) d nu \( bold(theta.alt) \) . $)
])

注意，引理11.19陈述中的左侧与θ ∈ Θ无关。因此，关于θ最小化KL散度等价于关于θ最大化ELBO。这与EM算法遵循完全相同的理念，见(6.32)；事实上，ELBO $cal(E)$扮演了(6.33)中定义的泛函$cal(Q)$的角色。

#envblock([引理11.19的证明], [
我们从该陈述的左侧开始

#dmath($ upright(l o g) f \( Y \| bold(x) \) &= integral_(bold(theta.alt)) q \( bold(theta.alt) \; theta \) upright(l o g) f \( Y \| bold(x) \) med d nu \( bold(theta.alt) \) med = med integral_(bold(theta.alt)) q \( bold(theta.alt) \; theta \) upright(l o g) (frac(f \( Y \, bold(theta.alt) \| bold(x) \), pi \( bold(theta.alt) \| Y \, bold(x) \))) d nu \( bold(theta.alt) \)\
 &= integral_(bold(theta.alt)) q \( bold(theta.alt) \; theta \) upright(l o g) (frac(f \( Y \, bold(theta.alt) \| bold(x) \) \/ q \( bold(theta.alt) \; theta \), pi \( bold(theta.alt) \| Y \, bold(x) \) \/ q \( bold(theta.alt) \; theta \))) d nu \( bold(theta.alt) \)\
 &= cal(E) \( theta \| Y \, bold(x) \) + D_(upright(K L)) (q \( dot.op \; theta \) #scale(x: 180%, y: 180%)[\|] #scale(x: 180%, y: 180%)[\|] pi (dot.op\| Y \, bold(x))) . $)

这就证明了结论。□
])

ELBO提供了下界（也称为变分下界）

#dmath($ upright(l o g) f \( Y \| bold(x) \) med gt.eq med sup_(theta in bold(Theta)) med cal(E) \( theta \| Y \, bold(x) \) . $)

有趣的是，ELBO 不包含后验密度，而只包含给定 x 时 Y 与 𝜗 的联合密度，该联合密度被假定为已知（可获得）。它可以重写为

#dmath($ cal(E) \( theta \| Y \, bold(x) \) &= integral_(bold(theta.alt)) q \( bold(theta.alt) \; theta \) upright(l o g) f (Y \, bold(theta.alt)\| bold(x)) thin d nu \( bold(theta.alt) \) - integral_(bold(theta.alt)) q \( bold(theta.alt) \; theta \) upright(l o g) q \( bold(theta.alt) \; theta \) thin d nu \( bold(theta.alt) \)\
 &= bb(E)_(q \( dot.op \; theta \)) #scale(x: 180%, y: 180%)[\[] upright(l o g) f (Y \, bold(theta.alt)\| bold(x)) #scale(x: 180%, y: 180%)[\|] Y \, bold(x) #scale(x: 180%, y: 180%)[\]] - bb(E)_(q \( dot.op \; theta \)) #scale(x: 180%, y: 180%)[\[] upright(l o g) q \( bold(theta.alt) \; theta \) #scale(x: 180%, y: 180%)[\]] \, $)

第一项是在变分密度 𝜗 ∼ q(⋅;θ) 下 (Y, 𝜗) 的期望联合对数似然，第二项是变分密度的熵。

对于给定数据 (Y, x)，在$cal(F)$内的最优近似通过求解以下问题得到

#dmath($ hat(theta) = hat(theta) \( Y \, bold(x) \) = arg max_(theta in Theta) cal(E) \( theta divides Y \, bold(x) \) . $)

也就是说，我们试图在$cal(F)$中的所有变分密度 q(⋅;θ) 上同时最大化 (Y, 𝜗) 的期望联合对数似然与熵。

如果我们有多个观测$cal(D) = { \( Y_i \, bold(x)_i \) \; 1 lt.eq i lt.eq n }$，它们在给定 𝜗 的条件下独立同分布，则我们必须求解（我们利用条件独立性）

#dmath($ hat(theta) & = arg max_(theta in Theta) cal(E) \( theta divides cal(D) \)\
 & = arg max_(theta in Theta) bb(E)_(q \( dot.op \; theta \)) [log (pi \( bold(theta.alt) \) product_(i = 1)^n f \( Y_i divides bold(theta.alt) \, bold(x)_i \))\| cal(D)] - bb(E)_(q \( dot.op \; theta \)) \[ log q \( bold(theta.alt) \; theta \) \]\
 & = arg max_(theta in Theta) (sum_(i = 1)^n bb(E)_(q \( dot.op \; theta \)) [log f \( Y_i divides bold(theta.alt) \, bold(x)_i \) divides Y_i \, bold(x)_i] - bb(E)_(q \( dot.op \; theta \)) [log (frac(q \( bold(theta.alt) \; theta \), pi \( bold(theta.alt) \)))])\
 & = arg max_(theta in Theta) (sum_(i = 1)^n bb(E)_(q \( dot.op \; theta \)) [log f \( Y_i divides bold(theta.alt) \, bold(x)_i \) divides Y_i \, bold(x)_i] - D_(K L) \( q \( dot.op \; theta \) parallel pi \)) . $)

通常，人们用梯度上升法求解该问题，这需要计算右侧目标函数的梯度 ∇#sub[θ];。这比网络拟合中普通梯度下降更困难，因为 θ 进入了期望算子$bb(E)_(q \( dot.op \; theta \))$。

Kingma–Welling \[217\] 提出使用以下重参数化技巧。假设我们可以通过某个平滑函数 t 的重参数化得到随机变量 𝜗 ∼ q(⋅;θ)，其中 𝜖 ∼ p 不依赖于 θ。例如，若 𝜗 是均值为 μ、协方差矩阵给定的多元高斯分布，则当 𝜖 为标准多元高斯分布时即可如此重参数化。在重参数化技巧适用于族$cal(F) = { q \( dot.op \; theta \) \; theta in bold(Theta) }$的假设下，对于 𝜖 ∼ p，我们得到

#eqn("11.61", $ hat(theta) & = arg max_(theta in Theta) cal(E) \( theta divides cal(D) \)\
 & = arg max_(theta in Theta) sum_(i = 1)^n (bb(E)_p [log f (Y_i divides t \( epsilon.alt \, theta \) \, bold(x)_i) divides Y_i \, bold(x)_i] - 1 / n bb(E)_p [log (frac(q \( t \( epsilon.alt \, theta \) \; theta \), pi \( t \( epsilon.alt \, theta \) \)))])\
 & = arg max_(theta in Theta) sum_(i = 1)^n bb(E)_p [log (frac(f \( Y_i divides t \( epsilon.alt \, theta \) \, bold(x)_i \) pi \( t \( epsilon.alt \, theta \) \)^(1 \/ n), q \( t \( epsilon.alt \, theta \) \; theta \)^(1 \/ n)))\| Y_i \, bold(x)_i] . $)

于是 ELBO 的梯度由下式给出（假设我们可以交换$bb(E)_p$与 ∇#sub[θ];）

#dmath($ nabla_theta cal(E) (theta divides cal(D)) = sum_(i = 1)^n bb(E)_p [nabla_theta upright("log") (frac(f (Y_i divides t(epsilon.alt, theta), bold(x)_i) pi (t(epsilon.alt, theta))^(1/n), q(t(epsilon.alt, theta); theta)^(1/n))) divides Y_i, bold(x)_i] . $)

这些期望梯度通过蒙特卡洛方法进行经验计算。抽取独立同分布的观测 𝜖#super[(i, j)]; ∼ p，1 ≤ i ≤ n 且 1 ≤ j ≤ m，并考虑经验近似

#eqn("11.62", $ nabla_theta cal(E) (theta divides cal(D)) approx sum_(i = 1)^n 1 / m sum_(j = 1)^m nabla_theta upright("log") (frac(f (Y_i divides t(epsilon.alt^((i,j)), theta), bold(x)_i) pi (t(epsilon.alt^((i,j)), theta))^(1/n), q(t(epsilon.alt^((i,j)), theta); theta)^(1/n))) . $)

利用这一经验近似，我们可以使用梯度上升法估计 θ，这被称为随机梯度变分贝叶斯（SGVB）估计量，参见 Kingma–Welling \[217\] 的第 2.4.3 节；或者称为 Bayes by Backprop，参见 Blundell 等\[41\] 和 Jospin 等\[205\]。

#envblock([例 11.20], [
我们考虑来自 EDF 的一个示例中的梯度 (11.62)。首先，如果 n 足够大，通常取 m = 1 就足够了，并且我们仍能得到准确的估计。在这种情况下，我们去掉索引 j，得到 𝜖#super[(i)];。假设（条件独立的）观测 Y#sub[i]; 属于 EDF 中具有累积量函数 κ 的同一成员。此外，假设给定 x#sub[i]; 时 Y#sub[i]; 的（条件）均值可以由一个 FN 网络和连接函数 g 描述，使得，参见 (7.8)，

#dmath($ mu_i = mu \( bold(x)_i \) = mu_(bold(theta.alt)) \( bold(x)_i \) = g^(- 1) ⟨bold(beta) \, bold(z)_(bold(w))^(\( d : 1 \)) \( bold(x)_i \)⟩ \, $)

对于网络参数$bold(theta.alt) = \( bold(beta) \, bold(w) \) in bb(R)^r$。在贝叶斯FN网络中，该网络参数不是固定的，而是充当潜变量。在(11.62)中，对于实现 i，该潜变量由（并使用重参数化技巧）$bold(theta.alt) = t \( epsilon.alt^(\( i \)) \; theta \) in bb(R)^r$给出；此处 θ 不是典范参数。因此，在给定 𝜖#super[(i)]; 和 x#sub[i]; 的条件下，我们得到 Y#sub[i]; 的条件均值，

#dmath($ mu_i = mu_(t \( epsilon.alt^(\( i \)) \; theta \)) \( bold(x)_i \) = g^(- 1) ⟨bold(beta) \( epsilon.alt^(\( i \)) \; theta \) \, bold(z)_(bold(w) \( epsilon.alt^(\( i \)) \; theta \))^(\( d : 1 \)) \( bold(x)_i \)⟩ \, $)

其中网络参数为$bold(theta.alt) \( epsilon.alt^(\( i \)) \; theta \) = \( bold(beta) \( epsilon.alt^(\( i \)) \; theta \) \, bold(w) \( epsilon.alt^(\( i \)) \; theta \) \) = t \( epsilon.alt^(\( i \)) \, theta \) in bb(R)^r$。最大化 ELBO 意味着我们需要计算关于 θ 的梯度。首先，我们计算数据对数似然关于网络参数 𝜗 的梯度

#dmath($ nabla_(bold(theta.alt)) upright(l o g) f (Y_i \|bold(theta.alt) \, bold(x)_i) = nabla_(bold(theta.alt)) ell_(Y_i) \( bold(theta.alt) \) in bb(R)^r . $)

该梯度通过反向传播计算，参见(7.16)和命题7.5。还需使用链式法则计算来自重参数化技巧$theta in bold(Theta) subset bb(R)^K mapsto bold(theta.alt) = t \( epsilon.alt^(\( i \)) \; theta \) in bb(R)^r$的内层导数。考虑雅可比矩阵

#dmath($ J \( theta \; epsilon.alt^(\( i \)) \) = (frac(partial, partial theta_k) t_j \( epsilon.alt^(\( i \)) \; theta \))_(1 lt.eq j lt.eq r \, 1 lt.eq k lt.eq K) med in bb(R)^(r times K) . $)

这给出了关于 θ 的梯度

#eqn("11.63", $ nabla_theta log f (Y_i divides t \( epsilon.alt^(\( i \)) \, theta \) \, bold(x)_i) = J \( theta \; epsilon.alt^(\( i \)) \)^top (nabla_(bold(theta.alt)) ell_(Y_i) \( bold(theta.alt) \)\|_(bold(theta.alt) = t \( epsilon.alt^(\( i \)) \, theta \))) in bb(R)^K . $)

先验分布通常取为多元高斯分布，其先验均值为$tau in bb(R)^r$，先验协方差矩阵（对称且正定）为$T in bb(R)^(r times r)$，因此，

#dmath($ pi \( bold(theta.alt) \) = (\( 2 pi \)^(r \/ 2) \| T \|^(1 \/ 2))^(- 1) exp {- 1 / 2 \( bold(theta.alt) - tau \)^top T^(- 1) \( bold(theta.alt) - tau \)} . $)

这意味着先验关于 θ 的梯度为

#dmath($ nabla_theta log pi \( t \( epsilon.alt^(\( i \)) \, theta \) \) = - J \( theta \; epsilon.alt^(\( i \)) \)^top T^(- 1) (t \( epsilon.alt^(\( i \)) \, theta \) - tau) in bb(R)^K . $)

仍需选择变分密度族$cal(F) = { q \( dot.op \; theta \) \; theta in bold(Theta) }$，以使重参数化技巧有效。这将在其余部分讨论。$square.filled.medium$
])

我们简要讨论为变分分布$cal(F)$所选的最流行且最简单的族。该族是所谓的平均场高斯变分族，意味着$bold(theta.alt) in bb(R)^r$的所有分量均被假定为独立高斯，即，

#dmath($ q \( bold(theta.alt) \; theta \) = product_(j = 1)^r frac(1, sqrt(2 pi) sigma_j) exp {- frac(1, 2 sigma_j^2) \( theta.alt_j - mu_j \)^2} \, $)

其中 K = 2r，且对所有 1 ≤ j ≤ r 均有 σ#sub[j]; \> 0。这使我们能够应用重参数化技巧

#dmath($ bold(theta.alt) =^(upright("(d)")) t \( epsilon.alt \, theta \) = bold(mu) + "diag" \( sigma_1 \, dots.h \, sigma_r \) epsilon.alt = vec(mu_1 + sigma_1 epsilon.alt_1, dots.v, mu_r + sigma_r epsilon.alt_r) \, $)

其中使用了 r 维标准高斯变量。雅可比矩阵为

#dmath($ J \( theta \; epsilon.alt \) = mat(delim: "(", 1, epsilon.alt_1, 0, 0, dots.h.c, 0, 0; 0, 0, 1, epsilon.alt_2, dots.h.c, 0, 0; dots.v, , , , dots.down, , dots.v; 0, 0, 0, 0, dots.h.c, 1, epsilon.alt_r) in bb(R)^(r times K) . $)

平均场高斯情形给出了变分分布的熵

#dmath($ - bb(E)_(q \( dot.op \; theta \)) \[ log q \( bold(theta.alt) \; theta \) \] = sum_(j = 1)^r 1 / 2 log \( 2 pi sigma_j^2 \) + 1 / 2 = sum_(j = 1)^r log \( sqrt(2 pi e) sigma_j \) . $)

这种平均场高斯变分推断可以用 Keydana 等\[212\] 的 R 包 tfprobability 实现，Kuo \[230\] 给出了一个明确示例。

#envblock([例11.20再探], [
在例11.20的假设下，并进一步假设变分分布族$cal(F)$为多元高斯分布，经过若干计算后，我们得到（众所周知的公式）

#dmath($ D_(K L) (q \( dot.op \; theta \) mid(parallel) pi) = 1 / 2 [log (frac(\| T \|, \| Sigma \|)) - r + "trace" (T^(- 1) Sigma) + \( tau - bold(mu) \)^top T^(- 1) \( tau - bold(mu) \)] . $)

若 T 和 Σ 为对角矩阵，则可进一步简化，其中后者对应平均场高斯情形。ELBO 的其余各项按(11.63)中的方式经验处理。$square.filled.medium$
])

本节简要介绍了使用贝叶斯方法进行网络不确定性估计。我们认为这展现了一个有前景的方向，但显然仍需更多理论和实践工作才能在实际应用中发挥作用。
