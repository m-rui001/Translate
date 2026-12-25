#import "../template.typ": *
#chapter(16, "利用光子相关的 FEL 单颗粒成像")[
#chap-author[Benjamin von Ardenne、Helmut Grubmüller]
#chap-affil[德国格廷根马克斯·普朗克生物物理化学研究所理论与计算生物物理系，Am Fassberg 11,37077 Göttingen，德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 飞秒高强度自由电子激光脉冲散射实验为无需结晶、低材料消耗的大分子结构测定提供了新途径。这些实验中，X 射线脉冲以高重复率散射在一束相同单生物分子流上，散射光子记录在像素化探测器上。主要挑战是每次 shot 中分子取向未知随机，以及由于每幅散射图像预期光子数极低(通常远低于现有分析方法所需的 100 多光子)而导致的极低信噪比。后者目前把散射实验限制在纳米晶体或较大病毒颗粒，但最终目标仍是恢复单生物分子的原子结构。这里我们利用光子相关克服低光子数问题，提出一种仅从每幅图像最少三个相干散射光子从头确定分子结构的方法。我们进一步用一个小蛋白(46 个残基)验证方法，证明 3.3 Å 近原子分辨率在实验可达范围内，并证明在来自各种源的各向同性噪声存在下结构测定，指出附着在大分子表面的无序溶剂分子数应保持最少。我们的相关方法允许从包含多个颗粒的图像推断结构，可能把方法开放到其它类型实验如涨落 X 射线散射(FXS)。
]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[16.1 单分子散射实验]]
尽管在生物分子结构测定上付出巨大努力，在超过 2100 万种转录蛋白[1]中不到 1%(约 160,000)的结构已被高分辨确定[2]。过去几年，现有结构测定方法如 X 射线晶体学和 NMR 一直停滞，为能扩展生物分子结构知识的新方法留下空间。为此，Neutze 等提出单生物分子 X 射线散射实验作为无需结晶的蛋白质从头结构测定新方法[3–7]。单分子 X 射线成像因新发展的自由电子激光而成为可能，后者产生强度极高、飞秒短 X 射线脉冲，焦斑尺寸低至 100 nm。

如图16.1，实验中一束(通常)水化和随机取向的蛋白质以每脉冲一个分子的速率进入脉冲 X 射线束。尽管入射束光子通量高，只有少数光子被分子散射并记录在像素化探测器上。

样品输送不平凡，因为生物分子尺寸微小，已提出若干解决方案，例如使用电喷雾技术[8]、气体聚焦液体射流[9]、油/水滴沉浸射流[10]或把分子嵌入聚合物(脂质立方相注射器)以节省材料[11]。在每种样品输送方法中，重要 的是单分子保持在其生理环境以观察其天然构象。

在散射过程中，电离(Auger 衰变)使分子中原子带电并导致 Coulomb 爆炸，使该方法得名"衍射并摧毁"实验。事实上，只有 10% 的光子相干散射，所有其它光子由于光电效应被吸收并以较低能量随后从分子射出。然而短脉冲(通常少于 100 fs)跑赢严重辐射损伤，因为响应电子构型改变的分子运动估计需要长于 100 fs [7,12]，入射光子在分子解体前被未扰动结构散射。

如常规 X 射线晶体学，只测量强度而非相位。没有晶体时，测量信号是分子的连续傅里叶变换，使相位问题可由成熟的从头相位恢复方法处理[13]。

此前 X 射线源包括同步辐射源主要研究静态结构，而 X 射线 FEL 本质上适合在原子相互作用的时间和长度尺度研究动态系统。与测量结构系综的方法(NMR、SAXS、FRET)相反，该方法可访问单分子图像，并借助种子模型可例如概率排序图像以区分不同天然构象。此外，类似纳米晶体学，在可容易诱导反应(例如通过光)的系统中，可记录不同反应时间的一系列结构，这打开分子电影这一长期梦想的窗口[14]。即使不排序，天然构象的方差可通过所确定电子密度的方差评估，其中柔性区域会比刚性蛋白基序被抹去更多。

#figfile("16.1", [单分子散射成像实验装置。一束随机取向颗粒注入高强度短脉冲 FEL 束，依次被飞秒 X 射线脉冲击中，少数相干散射光子(红点)记录在像素探测器上。光子空间分布服从分子傅里叶强度，此处以浅蓝显示在光子图样背景中。照明后电离效应使分子带电，所得 Coulomb 力迅速使分子解体], width: 92%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[16.2 使用少量光子的结构测定]]
单分子散射图像采样连续三维傅里叶强度 $I(bold(k)) = |cal(F)[rho(bold(x))]|^2$ 的球形切片(Ewald 球)，切片取向取决于照明时分子取向。从这些单分子图像进行结构测定面临两个主要挑战。第一，照明时分子取向未知且难以控制，因为它通常通过电喷雾注入"反应室"，分子在溶剂泡内翻滚。第二，只有少量光子相干散射(服从 傅里叶强度的统计泊松过程)，来自例如非弹性散射、光电效应或背景辐射的额外背景噪声导致极低信噪比。事实上，我们估计一个相当小的蛋白(46 个残基)在下一代欧洲 XFEL 现实束流参数下只相干散射 20 个光子，这由于额外泊松噪声(shot noise)给结构测定问题增加额外复杂性。

过去几年，若干结构测定方法被提出并演示，主要分两大类。第一类方法对每幅散射图像显式或隐式预测照明时分子取向，例如通过图像间统计相似性或使用粗略种子模型。属于相同取向的图像被平均，这些平均像类似冷冻电镜组装成三维强度。然而几乎所有取向分类方法都限于每幅图像平均通常远多于 100 光子的散射数据集。

第二类方法通过使用光子相关作为整个图像数据集的平均汇总统计，绕过取向分类，不依赖单个取向，本章将涵盖。此前尝试集中于利用额外知识如对称性或绕固定轴的分子旋转，从两个相关光子提取尽可能多信息。从 Kam 对电子显微图像的早期工作可知，双光子相关不携带足够信息从头恢复完整三维强度[15,16]。受这些观察启发，我们怀疑并最终验证三光子足够的主张，因此发展了一种方法，允许从每个单分子 X 射线散射图像最少三个相干散射光子进行从头结构测定。主要思想是从完整三光子相关 $t(k_1, k_2, k_3, alpha, beta)$ 确定分子强度 $I(bold(k))$，该相关从记录散射图像中所有光子三元组累积，独立于各自分子取向，因此没有与取向分类相关的误差。

#text(size: 10.8pt, weight: "bold")[16.2.1 三光子相关理论背景]
单光子三元组由光子间角 $alpha, beta$ 和光子到探测器中心距离表征(图16.2)。每个三元组由三个相关对 $(k_1, k_2, alpha)$、$(k_2, k_3, beta)$ 和 $(k_1, k_3, alpha + beta)$ 组成，角度取对间最小差，$alpha, beta in [0, pi]$。在像素位置 $bold(k)^*$ 观察到相干散射光子的概率正比于该像素强度 $I(bold(k)^*)$，它位于强度 $I(bold(k))$ 在三维傅里叶空间 Ewald 球上的投影。完整三光子相关 $t(k_1, k_2, k_3, alpha, beta)$ 是所有可能三元组之和，等价于位于 Ewald 球与三维傅里叶密度交点的三个强度 $I(bold(k))$ 乘积的取向平均 $⟨ dot ⟩_omega$:
#eqn("16.1")[$ t(k_1, k_2, k_3, alpha, beta){I(bold(k))} = ⟨ I_omega(bold(k)_1^*(k_1, 0)) dot I_omega(bold(k)_2^*(k_2, alpha)) dot I_omega^*(bold(k)_3^*(k_3, beta)) ⟩_omega. $]

#figfile("16.2", [使用 Crambin 的示例合成单分子散射图像(仅相干散射光子)说明三光子相关。在探测平面 $k_x k_y$ 中，记录光子被分组成三元组，每个由到探测器中心的距离 $k_1, k_2, k_3$(橙线)和相应光子间角 $alpha, beta$(橙色圆弧)表征], width: 72%)

这里不失一般性，三个向量 $bold(k)_1^*, bold(k)_2^*, bold(k)_3^*$ 是探测平面中三个光子位置 $bold(k)_1 = (k_1, 0, 0)$、$bold(k)_2 = k_2(cos alpha, sin alpha, 0)$ 和 $bold(k)_3 = k_3(cos beta, sin beta, 0)$ 在 Ewald 球上的投影。这些位置选为元组 $(k_1, k_2, k_3, alpha, beta)$ 的一个任意实现。对取向平均 $⟨ dot ⟩_omega$，假设实验中分子取向未知且均匀采样。注意取向平均可表达为对固定 $bold(k)_(1,2,3)$ 的 $I_omega(bold(k))$ 所有旋转的平均(我们的方法)，或对固定 $I(bold(k))$ 的向量 $bold(k)_(1,2,3), omega$ 所有旋转的平均。

(16.1)中对三维强度 $I(bold(k))$ 所有可能三重积的取向积分难以计算，可通过把 $I(bold(k))$ 分解为半径 $k$ 的球壳并用球谐基展开每个壳简化[17]:
#eqn("16.2")[$ I(bold(k)) = sum_(l m) A_(l m)(k) Y_(l m)(theta, phi). $]
#noind[系数 $A_(l m)(k)$ 描述相应壳上强度函数，由于 $I(bold(k)) = I(-bold(k))$ 的对称性(Friedel 定律)，只在偶数 $l in {0, 2, 4, dots, L}$ 非零。此描述中， $I(bold(k))$ 的三维 Euler 旋转 $omega$ 通过根据 $A_(l m)^"rot"(k) = sum_(m') D_(m m')^l A_(l m')^"unrot"(k)$ 变换球谐系数表达，使用旋转算子 $D_(m' m)^l$(由 Wigner D 矩阵元素组成，定义见例如[17])，给出旋转强度]
#eqn("16.3")[$ I_omega(bold(k)) = sum_(l m m') A_(l m)(k) Y_(l m')(theta, phi) D_(m' m)^l(omega). $]

#noind[把旋转强度 $I_omega(bold(k))$ 的球谐展开在 Ewald 球上位置 $bold(k)_1^*, bold(k)_2^*, bold(k)_3^*$($theta_i = cos^(-1)(k_i lambda/(4 pi))$)求值，插入三光子相关(16.1)表达式，得到]
#eqn("16.4")[$
  t(k_1, k_2, k_3, alpha, beta){A_(l m)(k)} = sum_(l_1 l_2 l_3) sum_(m_1 m_2 m_3) sum_(m'_1 m'_2 m'_3) A_(l_1 m_1)(k_1) A_(l_2 m_2)(k_2) A_(l_3 m_3)^*(k_3) \
  times Y_(l_1 m'_1)(theta_1(k_1), 0) dot Y_(l_2 m'_2)(theta_2(k_2), alpha) dot Y_(l_3 m'_3)^*(theta_3(k_3), beta) ⟨ D_(m_1 m'_1)^(l_1) dot D_(m_2 m'_2)^(l_2) dot D_(m_3 m'_3)^(l_3 *) ⟩_omega,
$]
#noind[使取向平均只涉及 Wigner D 矩阵元素 $D_(m m')^l$。]

使用 Wigner-3j 符号 $mat(l_1, l_2, L; m_1, m_2, -M)$ [18]，两个旋转元素 $D_(m m')^l$ 的乘积为
#eqn("16.5")[$ D_(m_1 m'_1)^(l_1) D_(m_2 m'_2)^(l_2) = sum_(L=|l_1 - l_2|)^(l_1 + l_2) sum_(M M') (2L + 1)(-1)^(M - M') mat(l_1, l_2, L; m_1, m_2, -M) mat(l_1, l_2, L; m'_1, m'_2, -M') D_(M M')^L. $]
#noind[利用两个 Wigner D 算子乘积取向平均的正交定理]
#eqn("16.6")[$ ⟨ D_(M M')^L D_(m_3 m'_3)^(l_3 *) ⟩_omega = 1/(2L + 1) delta_(l_3 L) delta_(m_3 M) delta_(m'_3 M'), $]
#noind[三光子相关最终为]
#eqn("16.7")[$
  t(k_1, k_2, k_3, alpha, beta){A_(l m)(k)} = sum_(l_1 l_2 l_3) sum_(m_1 m_2 m_3) A_(l_1 m_1)(k_1) A_(l_2 m_2)(k_2) A_(l_3 m_3)^*(k_3) mat(l_1, l_2, l_3; m_1, m_2, -m_3) \
  times sum_(m'_1 m'_2 m'_3) (-1)^(m_3 - m'_3) mat(l_1, l_2, l_3; m'_1, m'_2, -m'_3) Y_(l_1 m'_1)(theta_1(k_1), 0) Y_(l_2 m'_2)(theta_2(k_2), alpha) Y_(l_3 m'_3)^*(theta_3(k_3), beta).
$]

#noind[该表达式只涉及三个球谐系数 $A_(l m)(k)$ 乘积之和，带已知 Wigner-3j 符号和球谐基函数 $Y_(l m)(theta, phi)$。三光子相关(正演模型)的数值计算是结构测定方法中的计算限制步骤。以球谐项表达的相关比例如数值积分计算更快，并允许通过最大考虑波数 $k_"cut"$、$0 dots k_"cut"$ 间所用壳数 $K$ 和展开阶 $L$，把球谐基函数数 $K(L^2 + 3L + 2)/2$ 适配目标分辨率。球谐基函数的层次性质还允许先以低角分辨确定结构，然后相继细化到更高分辨率和更高展开限制。]

#text(size: 10.8pt, weight: "bold")[16.2.2 贝叶斯结构测定]
目前(16.7)中三光子相关的解析反演未知，未知数数量(例如 $K = 26, L = 18$ 时为 4940)对直接数值解太大。相反我们发展了一种概率方法[19]，询问哪个强度 $I(bold(k))$ 最可能生成完整测量散射图像集及三元组。为此，我们考虑(均匀先验下)贝叶斯概率 $p$：给定强度 $I(bold(k))$(由 ${A_(l m)(k)}$ 以球谐表达)生成三元组集 ${(k_1^i, k_2^i, k_3^i, alpha^i, beta^i)}_(i=1 dots T)$,
#eqn("16.8")[$ p({(k_1^i, k_2^i, k_3^i, alpha^i, beta^i)}_(i=1 dots T) | {A_(l m)(k)}) = product_(i=1)^T tilde(t)(k_1^i, k_2^i, k_3^i, alpha^i, beta^i){A_(l m)(k)}. $]
#noind[由于三元组统计独立，该概率 $p$ 是观察到单个三元组 $i$ 的概率 $tilde(t)(k_1^i, k_2^i, k_3^i, alpha^i, beta^i)$ 的乘积，后者由归一化三光子相关 $tilde(t)(k_1, k_2, k_3, alpha, beta)$ 给出。这里 $tilde(t)(k_1, k_2, k_3, alpha, beta)$ 用(16.7)对变化强度系数 ${A_(l m)(k)}$ 计算，最大化 $p({(k_1^i, k_2^i, k_3^i, alpha^i, beta^i)})$ 的系数用第16.2.4节讨论的 Monte Carlo 方案确定。]

与直接反演相反，概率方法的优势是充分计入有限光子三元组数所隐含的泊松 shot noise。我们注意该方法也绕过 Kam 此前在简并三光子相关工作中的限制[16]，那里只考虑两个光子记录在同一探测器位置的三元组。因为所有其它三元组必须丢弃，Kam 方法限于非常高的束强度，不能应用于当前极端泊松区。

由(16.8)计算概率(以及 Monte Carlo 中能量)计算昂贵，因为三元组数 $T$ 通常很大。因此我们通过把具有相似 $alpha, beta$ 角和距离 $k$ 的三元组分箱，对每箱只计算一次函数 $t(k_1, k_2, k_3, alpha, beta)$(记 $t_(k_1,k_2,k_3,alpha,beta)$)来近似乘积，从而显著把函数求值次数减少到箱数。为改善每箱统计，也利用三相关函数的内在对称性。特别地，所有三元组被映射到满足 $k_1 >= k_2 >= k_3$ 的三相关子区域。此映射中特别注意修正：具有 $k_1 = k_2 != k_3$ 或 $k_1 != k_2 = k_3$ 或 $k_1 = k_3 != k_2$ 的三元组出现频率是 $k_1 = k_2 = k_3$ 的 3 倍，而 $k_1 != k_2 != k_3$ 的三元组出现频率高 6 倍。为补偿不同箱大小，每箱用 $k_1 k_2 k_3$ 归一化。

#text(size: 10.8pt, weight: "bold")[16.2.3 使用双光子相关缩减搜索空间]
高维搜索空间可通过利用双光子相关中包含的结构信息缩减。类似三光子相关，双光子相关表达为以 Legendre 多项式 $P_l$ 加权的球谐系数 $A_(l m)(k)$ 乘积之和[16,20],
#eqn("16.9")[$ c_(k_1, k_2, alpha) = sum_l P_l(cos(alpha)) sum_m A_(l m)(k_1) A_(l m)^*(k_2). $]
#noind[注意探测器看到的 $alpha$ 与三维强度空间中两点间角 $alpha^* = cos^(-1)(sin(theta_1) sin(theta_2) cos(alpha) + cos(theta_1) cos(theta_2))$ 不同，原因是 Ewald 曲率($theta = cos^(-1)(k lambda/(4 pi))$)。]

反演给出对所有 $l <= L <= K_"max"/2$ 和 $-l < m < l$ 的系数向量 $bold(A)_l^0(k) = (A_(l,-m)^0, dots, A_(l m)^0)$，首次由 Kam 演示[16]。然而由 $U_l$ 对 $bold(A)_l^0(k)$ 的 $2l + 1$ 维系数特征空间所做的所有旋转也是解，
#eqn("16.10")[$ bold(A)_l(k) = U_l bold(A)_l^0(k). $]
#noind[该结果意味着反演只给出退化解系数，强度不能仅由两光子确定。注意最大 $L$(对应强度模型角分辨率)随双光子反演所用壳数 $K_"max"$(或壳间距 $Delta k$ 的倒数)缩放。]

#text(size: 10.8pt, weight: "bold")[16.2.4 使用 Monte Carlo 优化概率]
在我们的方法中，我们决定用 Monte Carlo/模拟退火方法在"能量"函数
#eqn("16.11")[$ E({(k_1^i, k_2^i, k_3^i, alpha^i, beta^i)} | {A_(l m)(k)}) = -log p({(k_1^i, k_2^i, k_3^i, alpha^i, beta^i)} | {A_(l m)(k)}) = -sum_i log tilde(t)(k_1^i, k_2^i, k_3^i, alpha^i, beta^i){A_(l m)(k)} $]
#noind[上最大化(16.8)中概率 $p$，空间为由上节双光子相关反演给出的所有旋转 $U_l$。]

每次 Monte Carlo 运行以随机旋转集 ${U_l}$ 和未对准系数集 ${bold(A)_l^0}$ 初始化。每个 Monte Carlo 步 $j$，所有旋转 $U_l^j$ 由小随机旋转 $cal(L)_l(beta_l)$ 变化，使每个 $l$($l <= L$)的更新旋转为 $U_l^(j+1) = cal(L)_l(beta_l) dot U_l^j$，使用步长 $beta_l$。为逃离局部极小，使用指数衰减温度协议 $T(j) = T_"init" exp(j/tau)$ 进行模拟退火。能量增加的步也根据 Boltzmann 因子 $exp(-Delta E/T)$ 接受。我们进一步使用自适应步长，使所有 $beta(l)$ 在接受或拒绝提议步时分别增加或减少因子 $mu$。通过使用层次方法改善收敛，其中强度先以低角分辨确定，随后增加到高分辨。为此，低分辨特征的变化比高分辨特征的变化更快被"冻结"。

随机旋转 ${U_l in RR^((2l+1) times (2l+1))}$ 通过 Mezzadri 描述[21]的从正态分布抽取元素矩阵的 QR 分解生成。旋转变化 $cal(L)_l(beta)$ 通过基变换
#eqn("16.12")[$ cal(L)_l(beta) = R_l S_l(beta) R_l^(-1) $]
#noind[计算，其中]
#eqn("16.13")[$ S_l(beta) = mat(cos(beta), -sin(beta), 0, dots, 0; sin(beta), cos(beta), 0, dots, 0; 0, 0, I_(2l+1-2), dots, dots; 0, 0, dots, dots, dots) $]
#noind[和随机旋转矩阵 $R_l$ [22]。这里 $S_l$ 中子矩阵 $I_(2l-1)$ 是 $2l - 1$ 维单位矩阵。]

通过使用小旋转变化 $cal(L)_l(beta)$，对 $"SO"(n)$ 进行遍历采样。根据[22]，大约需要 $[1/(2 - 2 cos(beta))]^n dot log(n)$ 步达到充分采样。对最大搜索空间 $L = 18$，旋转维数 $n = 37$($n = 2L + 1$)，最小步长 $beta = 0.025$ rad，需要 213,777 步足够稠密采样 $"SO"(37)$ 中的旋转。为确保穷尽探索搜索空间，我们目标优化长度超过 200,000 Monte Carlo 步。为此选择温度下降时间常数 $tau = 50000$ 步。初始温度 $T_"init"$ 计算为从起始结构出发用初始步长 50 个随机步内能量标准差的 10%。进一步使用因子 $mu = 1.01$ 作为自适应步长。层次方法通过按 $beta(l) = (l - 1) pi$ 分布初始步长实现，使较大展开阶 $l$ 的球谐系数总以比低阶系数更大的步长 $beta(l)$ 变化。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[16.3 方法验证]]
目前实验单分子散射数据只对非常大的二十面体病毒可用，且缺乏较小生物分子如蛋白质的单分子散射图像，我们求助于合成散射实验验证方法。因此，我们用 Crambin 分子测试方法，在现实束流参数下估计每幅图像约 20 个相干散射光子。为保持低于每幅图像约 20 光子估计，我们生成多达 $3.3 times 10^9$ 幅合成散射图像，平均仅 10 个光子，总计多达 $3.3 times 10^10$ 记录光子。按预期 XFEL 重复率高达 27 kHz [23]并假设 10% 击中率，该数据可在几天内收集。然而当平均每幅图像记录 100 个光子，数据采集时间大幅降低到例如约 30 分钟，所需总光子数减少因子 100 到 $3.3 times 10^8$(图像数减少因子 1000 到 $3.3 times 10^6$)。

对合成图像生成，我们用居中在原子位置 $bold(x)_i$ 的高斯函数和近似三维电子密度 $rho(bold(x))$,
#eqn("16.14")[$ rho(bold(x)) = sum_(i=1)^(N_"atoms") N_i exp(-(bold(x) - bold(x)_i)^2/(2 sigma_i^2)). $]
#noind[高斯球的高度和方差取决于原子类型 $i$。方差 $sigma_i$ 对应原子相对于散射截面的尺寸，高度由 $N_i$ 确定，即作为散射潜在靶的电子数。]

电子密度傅里叶变换的绝对平方 $I(bold(k)) = |cal(F)[rho(bold(x))]|^2$ 用于生成图像。在每个合成散射实验中，每次 shot 中分子因而 $I(bold(k))$ 随机取向，平均每幅图像 $P$ 个光子根据随机取向 Ewald 球切片与强度 $I_omega(bold(K))$ 给出的分布生成。

为数值生成分布，首先在 $k_x k_y$ 平面按宽度 $sigma = 1.05 "Å"^(-1)$(特定于 Crambin 强度)的二维高斯分布 $G(bold(K))$ 生成随机位置集 ${bold(K)_i}$。给定随机三维旋转 $U$，使用拒绝采样按 $xi < I_omega(U dot bold(K)_i)/(M dot G(bold(K)_i))$ 接受或拒绝每个位置，每次使用均匀分布随机数 $xi in [0, 1]$。这里常数 $M$ 选为 $I_"max" dot max(G(bold(K)))$，使比值 $I_omega(U dot bold(K)_i)/(M dot G(bold(K)_i))$ 对所有 $bold(K)$ 低于 1。

按我们最保守估计，位置数 $N_"pos"$ 选择使平均生成 10 个散射光子。为评估分辨率对散射光子数的依赖，还生成具有 25、50 或 100 个散射光子的额外图像集(见第16.3.2节)。

#text(size: 10.8pt, weight: "bold")[16.3.1 分辨率随光子数缩放]
从 $3.3 times 10^9$ 幅 10 光子合成散射图像得到的直方图开始，我们进行 20 次独立结构测定运行。所有运行使用展开阶 $L = 18$、$K = 26$ 壳和截断 $k_"cut" = 2.15 "Å"^(-1)$，从而把最大可达到分辨率设为 2.9 Å。为评估所确定傅里叶强度的可达到分辨率，我们用 Luke 的松弛平均交替反射(RAAR)迭代相位恢复算法[13]计算 20 个实空间电子密度图。图16.3比较 20 个恢复密度的平均(a，绿色阴影结构)与参考电子密度(b，蓝色阴影结构)，后者由相同截断 $k_"cut"$ 的傅里叶密度(含相位)计算。两密度间互相关为 0.9。

定相电子密度的分辨率由傅里叶壳相关(FSC)表征，
#eqn("16.15")[$ "FSC"(k) = (sum_(bold(k)_i in k) F_1(bold(k)_i) dot F_2(bold(k)_i)^*) / (sqrt(sum_(bold(k)_i in k) |F_1(bold(k)_i)|^2) dot sqrt(sum_(bold(k)_i in k) |F_2(bold(k)_i)|^2)). $]
#noind[我们采用冷冻电镜常用分辨率定义[24]用于参考密度已知的情形。分辨率然后定义为 $"FSC"(k) = 0.5$ 处的散射角 $k_"res"$，给出径向分辨率 $r = 2 pi/k_"res"$。当 FSC 中两个密度来自独立图像集恢复的密度(交叉验证)时，通常使用较低截止 $"FSC"(k) = 0.143$。这里我们从 $3.3 times 10^9$ 幅图像得到的相关达到 3.3 Å 近原子分辨率。]

接下来从增加图像数确定结构，评估分辨率如何随观察光子总数因而记录图像数缩放。为此，像上面一样从 $1.3 times 10^6$ 到 $3.3 times 10^9$ 幅图像($4.7 times 10^8$ 到 $1.2 times 10^12$ 三元组)计算并平均电子密度。

图16.4显示所有恢复(平均)密度的 FSC 曲线以及 0.5 截止(竖直虚线)和相应分辨率(插图)。图16.5通过比较从 $2.0 times 10^8$ 到 $3.3 times 10^10$ 光子直方图恢复的四个电子密度，可视化分辨率如何随检测光子数增加改善。

如前所述，从总共 $3.3 times 10^10$ 光子直方图恢复的最佳电子密度达到 3.3 Å 近原子分辨率(图16.5a)。光子数减少因子 10 只使分辨率略降至 4.0–3.7 Å(图16.5c 应为 3.7)，表明很可能少于 $3.3 times 10^10$ 光子已足够达到近原子分辨率。若记录少得多光子，例如 $2.0 times 10^8$，分辨率显著降至 7.8 Å(图16.5a),$1.3 times 10^7$ 光子甚至 14 Å。作为比较，Crambin 直径 17 Å。

为回答分辨率还能提高多少，我们通过从解析计算的三光子相关确定强度，模拟无限光子数实验。如图16.4(紫线)，分辨率只略改善 0.1 Å 到约 3.2 Å，表明此时要么展开阶 $L$ 要么 Monte Carlo 结构搜索收敛不足成为分辨率限制。为区分这两个可能原因，我们直接从参考强度对电子密度定相，使用与其它实验相同的展开阶 $L = 18$。

#figfile("16.4", [从 $1.3 times 10^7$ 到 $3.3 times 10^10$ 光子($4.7 times 10^8$–$1.2 times 10^12$ 三元组)以及无限光子数恢复密度的傅里叶壳相关(FSC)。作为参考，显示"最优"FSC(灰色虚线)，它用相同展开参数直接从已知强度计算。插图显示由 $"FSC"(k_"res") = 0.5$ 估计的相应分辨率], width: 78%)
#figfile("16.3", [恢复电子密度(a)与参考电子密度(b)比较。参考密度(b)用与(a)相同倒易空间截断 $k_"cut" = 2.15 "Å"^(-1)$ 从已知傅里叶密度计算。恢复密度分辨率 3.3 Å，参考密度分辨率 2.9 Å，两密度间互相关 0.9], width: 92%)

参考强度没有 Monte Carlo 结构测定的收敛问题，所得电子密度只包含傅里叶空间球谐展开有限角分辨率引入的定相误差。"最优定相"(灰色虚线)的 FSC 曲线显示分辨率只略提高到 3.1 Å，表明 Monte Carlo 搜索使分辨率降低 0.1 Å。给定 $k_"cut"$ 下最优分辨率 2.9 Å 的剩余 0.2 Å 差异(未显示)归因于有限展开阶 $L$ 和相应定相误差。

我们还通过计算定相电子密度强度 $I_"phased" = |cal(F)[rho_"retrieved"]|^2$ 与定相前强度 $I_"retrieved"$ 间的强度壳相关(ISC)，独立评估总体定相误差。定相方法未显著恶化结构。

#figfile("16.5", [从 a $2.0 times 10^8$、b $8.2 times 10^8$、c $3.3 times 10^9$、d $3.3 times 10^10$ 光子恢复的电子密度], width: 82%)

#text(size: 10.8pt, weight: "bold")[16.3.2 每幅图像光子数的影响]
从含 $P$ 光子的图像可收集的最大三元组数 $T$ 为 $T = P(P - 1)(P - 2)/6$。然而这些三元组并非全部统计独立；相反，从 3 光子开始，每个额外光子只给三相关添加两个实数：一个新角 $beta$(相对于另一个光子)和一个到探测器中心的新距离 $k$。

三光子相关采样通过每幅图像收集更多光子 $P$ 或收集更多图像 $I$ 改善。然而由于每幅图像需要推断取向(3 个 Euler 角)，留给结构测定的总信息量随每幅图像光子数增加而增加。因此，对每种结构测定方法包括我们的方法，优选增加 $P$ 而非增加 $I$，特别是在低光子数。对较大光子数，3 个 Euler 角与 $P$ 的比值变小，因而 $P$ 和 $I$ 间信息不对称也变小。

为评估该效应，我们询问分辨率如何依赖图像数 $I$ 和每幅图像光子 $P$，因此用平均每 shot $P = 10, 25, 50, 100$ 个光子的图像集在不同图像数(产生不同总光子数)下进行额外合成实验。图16.6中，对四个不同 $P = [10, 25, 50, 100]$，显示所达到分辨率作为收集光子数的函数。例如对最佳可达到分辨率 3.3 Å，当每幅图像光子从 10 增加到 100 时，所需总光子数减少因子 100 从 $3.3 times 10^10$ 到 $3.3 times 10^8$ 光子(图像数减少因子 1000 从 $3.3 times 10^9$ 到 $3.3 times 10^6$ 幅)，从而把数据采集时间从超过 20,000 分钟大幅降低到仅 30 分钟。

#figfile("16.6", [分辨率作为从平均 10、25、50 和 100 个光子的图像收集的总光子数函数], width: 78%)

#text(size: 10.8pt, weight: "bold")[16.3.3 非泊松噪声存在下的结构结果]
为评估额外噪声(超出低光子数所致泊松噪声)如何影响可达到分辨率，我们进行包含高斯分布光子 $G(bold(k), sigma) = (2 pi sigma^2)^(-1/2) exp(-|bold(k)|^2/(2 sigma^2))$(见图16.7)的合成散射实验，作为简单噪声模型。从生成散射图像用上述结构测定方案确定强度 $S(bold(k))$。

假设噪声独立于分子结构，所得强度 $S(bold(k)) = I(bold(k)) + gamma N(bold(k))$ 是分子强度 $I(bold(k))$ 与未知噪声 $N(bold(k))$ 强度的线性叠加。因此，用我们的噪声模型 $N(bold(k)) = G(bold(k), sigma)$ 和估计信噪比 $gamma$，在三维傅里叶空间从 $S(bold(k))$ 减去噪声。由于高斯分布的球谐展开在每个壳 $k$ 上由单一系数 $G_(l=0,m=0)(k) = G(bold(k), sigma)$ 描述，噪声扣减简化为 $A_(l=0,m=0)^"noise-free"(k) = A_(l=0,m=0)^"noisy"(k) - gamma G(k, sigma)$。

如正文所讨论，我们评估不同高斯宽度($sigma = [0.5, 0.75, 1.125, 2.5] "Å"^(-1)$)和几个信噪比 $gamma in [10%, dots, 50%]$ 下噪声效应。图16.7在信噪比 $gamma = 100%$ 比较 Crambin 强度(绿)与不同高斯分布(紫色调、黑)。

该图也显示来自 Compton 散射的预期噪声(灰)，它用 Klein-Nishina 微分截面[25]估计。

#figfile("16.7", [通过高斯分布宽度 $sigma = [0.5, 0.75, 1.125, 2.5] "Å"^(-1)$(紫色调和黑)的噪声、Compton 散射噪声(灰)以及 5 Å 厚无序水壳噪声(aqua)的归一化强度线性切割比较。给出无噪声 Crambin 强度切割(绿)作参考。注意由于三维归一化，噪声强度在信噪比 $gamma = 100%$ 显示；不同信噪比时噪声强度相对于 Crambin 强度竖直平移], width: 82%)

#eqn("16.16")[$ dif sigma = 1/2 alpha^2/m^2 (E'/E)^2 (E'/E + E/E' - sin^2 theta) dif Omega, $]
#noind[其中 $theta$ 散射角，$E$ 入射光子能量，$E' = E/(1 + E/m (1 - cos theta))$ 散射光子能量，精细结构常数 $alpha = 1/137.04$，电子静止质量 $m_e = 511 "keV"/c^2$。如所见，Compton 散射噪声(灰)可用宽度 $sigma = 2.5 "Å"^(-1)$ 的高斯分布(黑)很好描述，因而用于近似非相干散射。]

最后，我们通过平均 100 个具有不同 5 Å 厚水壳的 Crambin 结构的强度，估计来自水壳无序部分的噪声。所得强度(aqua)类似参考强度，但在中间区域($0.2 "Å"^(-1) < k < 1.0 "Å"^(-1)$)信号较少，在中心和高分辨区域($k > 1.0 "Å"^(-1)$)信号较多。由于水壳噪声取决于生物分子结构，可能结合有序水分子，它不太可能由简单高斯模型很好描述。因此简单噪声扣减将困难，需要更先进迭代技术。

图16.8比较所讨论运行得到的电子密度。

#figfile("16.8", [从含不同水平 $gamma in [10%, dots, 50%]$ 和宽度 $sigma in [0.5, 0.75, 1.125, 2.5]$ 噪声图像恢复的电子密度比较], width: 82%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[16.4 从多颗粒图像进行结构测定]]
结构测定方法通常受可记录单分子 shot 总数限制。值得注意的是，我们的方法可处理具有多个被照明颗粒的图像，因为这些图像的双光子和三光子相关与单颗粒 shot 的相关联系。为展示这种关系，这里推导两颗粒情形的联系。

含两个随机取向颗粒的图像强度 $I_2(bold(k))$ 是单个颗粒强度(相对取向随机)的叠加：
#eqn("16.17")[$ I_2(bold(k)) = ⟨ I(bold(k)) + I_omega(bold(k)) ⟩_omega = I(bold(k)) + ⟨ I_omega(bold(k)) ⟩ = I(bold(k)) + I^1(bold(k)). $]
#noind[双光子相关然后为]
#eqn("16.18")[$
  c_(k_1, k_2, alpha)^((2)) = ⟨ I_2(bold(K)_1) I_2(bold(K)_2) ⟩_omega = ⟨ I(bold(K)_1) I(bold(K)_2) + I(bold(K)_1) I^1(bold(K)_2) + I^1(bold(K)_1) I(bold(K)_2) + I^1(bold(K)_1) I^1(bold(K)_2) ⟩_omega \
  = c_(k_1, k_2, alpha)^((1)) + 3 I^1(k_1) I^1(k_2),
$]
#noind[两颗粒情形三光子相关计算为]
#eqn("16.19")[$
  t_(k_1, k_2, k_3, alpha, beta)^((2)) = ⟨ I_2(bold(K)_1) I_2(bold(K)_2) I_2(bold(K)_3) ⟩_omega = ⟨ (I(bold(K)_1) + I^1(bold(K)_1))(I(bold(K)_2) + I^1(bold(K)_2))(I(bold(K)_3) + I^1(bold(K)_3)) ⟩_omega \
  = t_(k_1, k_2, k_3, alpha, beta)^((2)) + I^1(k_2)c_(k_1, k_3, beta)^((1)) + I^1(k_1)c_(k_2, k_3, (alpha - beta))^((1)) + I^1(k_3)c_(k_1, k_2, alpha)^((1)) + 4 I^1(k_1)I^1(k_2)I^1(k_3).
$]
#noind[以上表达式容易推广到 $N$ 颗粒情形，唯一剩余未知数是 $N_i$ 颗粒的混合比 $gamma_i$，即含 $N_i$ 颗粒的图像比例。这些比值等价于单个图像积分强度间比值，它识别每幅图像中颗粒总数，因此可从实验数据无额外努力计算。]

多颗粒存在时双光子和三光子相关的稳健性可能使我们的方法也对其它类型实验有趣，如涨落 X 射线散射(FXS)[26,27]，它类似溶液散射。常规溶液散射中，X 射线照明期间发生取向平均，导致信号只携带一维(径向)强度信息，所有角度信息被平均掉。然而 FXS 实验中，来自同步辐射或自由电子激光的 X 射线脉冲比分子取向扩散时间短得多，使它们看起来固定在空间。每幅图像记录多个不同取向颗粒，结果出现散斑图样，可从中计算如上所述角度相关。

#refhead()
#refs-list(
 [1. Pruitt, K.D., Tatusova, T., Brown, G.R., Maglott, D.R.: NCBI reference sequences (RefSeq): current status, new features and genome annotation policy. Nucl. Acid. Res. *40*(D1), D130–D135 (2012)],
 [2. Berman, H.M., Westbrook, J., Feng, Z., Gilliland, G., Bhat, T.N., Weissig, H., Shindyalov, I.N., Bourne, P.E.: The protein data bank. Nucl. Acid. Res. *28*(1), 235–242 (2000)],
 [3. Gaffney, K.J., Chapman, H.N.: Imaging atomic structure and dynamics with ultrafast X-ray scattering. Science *316*(5830), 1444–1449 (2007)],
 [4. Hajdu, J.: Single-molecule X-ray diffraction. Curr. Opin. Struct. Biol. *10*(5), 569–573 (2000)],
 [5. Huldt, G., Szoke, A., Hajdu, J.: Diffraction imaging of single particles and biomolecules. J. Struct. Biol. *144*(1–2), 219–227 (2003)],
 [6. Miao, J., Ishikawa, T., Robinson, I.K., Murnane, M.M.: Beyond crystallography: diffractive imaging using coherent X-ray light sources. Science *348*(6234), 530–535 (2015)],
 [7. Neutze, R., Wouts, R., van der Spoel, D., Weckert, E., Hajdu, J.: Potential for biomolecular imaging with femtosecond X-ray pulses. Nature *406*(6797), 752–757 (2000)],
 [8. Bogan, M.J., Benner, W.H., Boulet, S., Rohner, U., Frank, M., Barty, A., Marvin Seibert, M., Maia, F., Marchesini, S., Bajt, S., Woods, B., Riot, V., Hau-Riege, S.P., Svenda, M., Marklund, E., Spiller, E., Hajdu, J., Chapman, H.N.: Single particle X-ray diffractive imaging. Nano Lett. *8*(1), 310–316 (2008)],
 [9. James, D.: Injection methods and instrumentation for serial X-ray free electron laser experiments. Ph.D. thesis (2015)],
 [10. Nelson, G.: Sample injector fabrication and delivery method development for serial crystallography using synchrotrons and X-ray free electron lasers. Ph.D. thesis (2015)],
 [11. Weierstall, U., James, D., Wang, C., White, T.A., Wang, D., Liu, W., Spence, J.C.H., Bruce Doak, R., Nelson, G., Fromme, P., Fromme, R., Grotjohann, I., Kupitz, C., Zatsepin, N.A., Liu, H., Basu, S., Wacker, D., Han, G.W., Katritch, V., Boutet, S., Messerschmidt, M., Williams, G.J., Koglin, J.E., Marvin Seibert, M., Klinker, M., Gati, C., Shoeman, R.L., Barty, A., Chapman, H.N., Kirian, R.A., Beyerlein, K.R., Stevens, R.C., Li, D., Shah, S.T.A., Howe, N., Caffrey, M., Cherezov, V.: Lipidic cubic phase injector facilitates membrane protein serial femtosecond crystallography. Nat. Commun. *5*, 3309 (2014)],
 [12. Inhester, L., Groenhof, G., Grubmueller, H.: Auger spectrum of a water molecule after single and double core-ionization by intense X-ray radiation. Biophys. J. *102*(3), 392A (2012)],
 [13. Luke, D.R.: Relaxed averaged alternating reflections for diffraction imaging. Inverse Probl. *37*(1), 13 (2004)],
 [14. Schoenlein, R.: New science opportunities enabled by LCLS-II X-ray lasers. Technical report (2015)],
 [15. Kam, Z.: Determination of macromolecular structure in solution by spatial correlation of scattering fluctuations. Macromolecules *10*(5), 927–934 (1977)],
 [16. Kam, Z.: The reconstruction of structure from electron micrographs of randomly oriented particles. J. Theor. Biol. *82*(1), 15–39 (1980)],
 [17. Baddour, N.: Operational and convolution properties of three-dimensional Fourier transforms in spherical polar coordinates. J. Opt. Soc. Am. A *27*(10), 2144 (2010)],
 [18. Wigner, E.P.: On the matrices which reduce the Kronecker products of representations of S. R. groups. In: Quantum Theory of Angular Momentum, pp. 87–133. Springer, Berlin, Heidelberg (1965)],
 [19. von Ardenne, B., Mechelke, M., Grubmüller, H.: Structure determination from single molecule X-ray scattering with three photons per image. Nat. Commun. *9*(1), 2375 (2018)],
 [20. Saldin, D.K., Shneerson, V.L., Fung, R., Ourmazd, A.: Structure of isolated biomolecules obtained from ultrashort X-ray pulses: exploiting the symmetry of random orientations. J. Phys. Condens. Matter Inst. Phys. J *21*(13), 134014 (2009)],
 [21. Mezzadri, F.: How to generate random matrices from the classical compact groups. arXiv:math-ph/0609050 (2006)],
 [22. Rosenthal, J.S.: Random rotations: characters and random walks on "SO"(N). Ann. Probab. *22*(1), 398–423 (1994)],
 [23. Barty, A., Küpper, J., Chapman, H.N.: Molecular imaging using X-ray free-electron lasers. Annu. Rev. Phys. Chem. *64*(1), 415–435 (2013)],
 [24. Van Heel, M., Schatz, M.: Fourier shell correlation threshold criteria. J. Struct. Biol. *151*(3), 250–262 (2005)],
 [25. Klein, O., Nishina, T.: Über die Streuung von Strahlung durch freie Elektronen nach der neuen relativistischen Quantendynamik von Dirac. Zeitschrift für Physik *52*(11–12), 853–868 (1929)],
 [26. Donatelli, J.J., Zwart, P.H., Sethian, J.A.: Iterative phasing for fluctuation X-ray scattering. Proc. Natl. Acad. Sci. *112*(33), 10286–10291 (2015)],
 [27. Kirian, R.A.: Structure determination through correlated fluctuations in X-ray scattering. J. Phys. B At. Mol. Opt. Phys. *45*(22), 223001 (2012)],
)
]
