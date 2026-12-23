#import "../style.typ": *


= 第43章　带四元数乘法的阿贝尔曲面

在本书最后一章中，我们把上半平面除以四元数单位群，作为矩阵群（第40章）所得商空间的推广，并将其实现为带四元数乘法的阿贝尔曲面的模空间。本章可视为本书各部分内容的一项集大成的应用，因此必然更为进阶。我们会回顾相关概念，力求使内容自成一体；不过，读者最好具备更多代数几何与算术几何方面的背景知识。

== 43.1　带四元数乘法的阿贝尔曲面

回忆（40.1.1），曲线 $SL_2(ZZ) slash H^2$ 参数化复椭圆曲线的同构类：对 $tau in H^2$，我们关联格 $Lambda_tau := ZZ + ZZ tau$ 以及椭圆曲线 $E_tau := CC / Lambda_tau$，并且对应关系

#eqn("43.1.1")[$SL_2(ZZ) slash H^2 arrow.l.r { "复椭圆曲线的同构类" }; quad SL_2(ZZ) tau mapsto [E_tau]$]

是双射。此外，我们有一个双全纯映射 $j: SL_2(ZZ) slash H^2 arrow.r CC$；也就是说，两个复椭圆曲线同构，当且仅当它们有相同的 $j$-不变量。我们通过加入尖点 $infinity$，将其紧化为 $X := SL_2(ZZ) slash H^2_*$。"

"如第"38.1"节所述""，""我们由此寻求对" (43.1.1) "的推广""，""以四元数代数替换" $B = M_2(QQ)$"。""为此""，""设" $B$ "是判别式为" $D$ "的" $QQ$ "上的不定四元数代数""，""设" $O subset B$ "是一个极大序""，""并设"

$ iota_infinity: B -> B tensor_(QQ) RR tilde.eq M_2(RR) $

"为一个嵌入"（"具体而言""，""可以取" (38.1.1)）"。""由强逼近定理""，""序" $O$ "在" $B$ "中共轭意义下唯一""；""同样""，""嵌入" $iota_infinity$ "在" $M_2(RR)$ "中共轭意义下唯一""，""因此这些选择无关紧要""。""令"

$ Gamma_1(O) := iota_infinity(O^1) / {+-1} subset.eq PSL_2(RR). $

"当" $B ne M_2(QQ)$ "时""，""商空间" $Gamma_1(O) slash H^2$ "是紧的""；""为统一记号""，""定义"

$ X_1 := Gamma_1(O) slash H^2(*) , $

"其中""，""按" $D = 1$ "或" $D > 1$"，"$H^2(*) = H^2_*$ "或" $H^2$"。""于是" $X_1$ "是一个良好的"（"紧的"）"复一维轨形""。"

"接下来我们可以问""："$X_1$ "参数化什么""？""粗略地说""，"$X_1$ "参数化具有" $O$ "作用的复阿贝尔曲面""。""这个对应本身和椭圆曲线的情形" (43.1.1) "一样简洁""。""对点" $tau in H^2$"，""我们关联"

#eqn("43.1.2")[$Lambda_tau := iota_infinity(O) mat(tau; 1) subset CC^2, quad A_tau := CC^2 / Lambda_tau, quad iota_tau := iota_infinity: O -> End(A_tau)$]

"于是" $A_tau$ "是一个二维复环面""，""而" $iota_tau$ "是一个单射环同态""，""由此得到" $O$ "对" $A_tau$ "的端同态作用""。"

"不过""，""要使这一说法完全严谨""，""还需要处理若干技术问题""。""我们将在第"43.4"节简要回顾复阿贝尔簇理论""。""一个基本事实是""，""并非每个复环面都有足够多的亚纯函数""，""能够使其成为嵌入射影空间中的复阿贝尔簇""。""我们需要一个由黎曼形式给出的极化""，""而最简单的极化是主极化""。"（"可以把这种刚性化理解为亏格" $1$ "曲线与椭圆曲线之间的差别""：""后者带有一个指定点""。"）"主极化在端同态环上定义一个正对合""，""称为罗萨蒂对合""。"

"在四元数序上""，""这种刚性化对应于如下结构""："$O$ "上的主极化是一个元素" $mu in O$"，""满足" $mu^2 + D = 0$"。""每个"（"极大"）"序都有主极化""，""而对合" $alpha mapsto alpha^* = mu^(-1) alpha mu$ "是" $O$ "上的正对合""。""一个带主极化的复阿贝尔曲面" $A$ "上由" $(O, mu)$ "给出的四元数乘法"（Q M）"结构""，""是一个单射环同态" $O -> End(A)$"，""它保持" $B$ "与" $End(A)_QQ$ "上的正对合""。"

"令人欣喜的是""，""按" (43.1.2) "定义的" $A_tau$"，""通过" $mu$ "带有一个主极化""，""因而带有由" $(O, mu)$ "给出的" Q M"。""换言之""，"Q M "结构的选择确定了一个典范主极化""；""但它也带来有限数量的附加信息""，""因为一个带主极化的阿贝尔曲面通常会有不止一种" Q M "结构""。""在许多情形下""，""这些结构可以用阿特金"–"莱纳群来理解""："

$ A L(O) = N_(B^times)(O) / QQ^times O^times tilde.eq p r o d_(p|D) ZZ/2ZZ $

"它通过自同构作用于" $X_1$"。"

"无论如何""，""本章的主要结果"（"主定理" 43.6.14）"是""，""这个对应是双射""。"

#thm("43.1.4", title: ["主定理"])[$
Gamma_1(O) slash H^2 arrow.l.r { (A, iota) text("：带主极化的复阿贝尔曲面") \ text("，具有由") (O, mu) text("给出的 QM，同构意义下") };
quad Gamma_1(O) tau mapsto (A_tau, iota_tau)
$]

"这个主定理推广了" (43.1.1)"：""确实""，""我们可以取" $B = M_2(QQ) supset O = M_2(ZZ)$ "以及" $mu = mat(0, 1; 1, 0)$"，""于是得到" $A_tau tilde.eq E_tau^2$"，""作为带主极化的阿贝尔曲面""。"

"这一理论更引人入胜的一点是""，""阿贝尔曲面可通过阿贝尔"–"雅可比映射自然地作为亏格" $2$ "曲线的雅可比簇出现""；""这也是本理论许多内容的动机""，""因此我们将在第"43.3"节从这里开始""。""特别地""，""有一些称为伊古萨不变量的函数""，""它们类似椭圆曲线的" $j$-"函数""，""记录带主极化阿贝尔曲面的同构类""。"

*43.1.6.* "接下来""，""我们像对经典模群那样定义模形式""。""令" $k in 2ZZ_(>=0)$"。""若映射" $f: H^2 -> CC$ "满足下式""，""则称它在" $Gamma = Gamma_1(O)$ "下权" $k$ "不变""："

#eqn("43.1.7")[$f(gamma z) = (c z + d)^k f(z) quad "对所有" gamma = mat(a, b; c, d) in Gamma$]

$Gamma$ "的一个权" $k$ "模形式""，""是一个全纯函数" $f: H^2 -> CC$"，""它权" $k$ "不变""，""并且当" $Gamma = PSL_2(ZZ)$ "时在" $infinity$ "处全纯""。""令" $M_k(Gamma)$ "为" $Gamma$ "的模形式构成的" $CC$-"向量空间""。""那么" $M_k(Gamma)$ "是有限维" $CC$-"向量空间""；""利用与命题" 40.3.4 "证明中类似的围道积分""，""可以用" $k$ "和" $Gamma$ "的签名表示" $dim_CC M_k(Gamma)$"。""并且"

#eqn("43.1.8")[$M(Gamma) := sum_(k in 2ZZ_(>=0)) M_k(Gamma)$]

"在乘法下具有分次" $CC$-"代数结构""。"（"当" $D > 1$ "时没有尖点""，""因此所有模形式都自动是尖点形式""。"）

"本书若从这里开始""，""以此为核心展开""，""也完全合理""。""在本章中""，""我们将尽力以尽可能完整""、""自成一体的方式处理复解析理论""；""但这实际上只是这一丰富""、""深刻而复杂的学科的开端""，""它值得专门写成一本书""。""例如""，""下面的结果就很基础""。"

#thm("43.1.9", title: ["岛村定理" [S h i 67, p. 58] ])["存在一条定义在" $QQ$ "上的射影非奇异曲线" $X_1$"，""以及一个双全纯映射"
$ quad phi: Gamma_1(O) slash H^2 tilde.eq X_1(CC). $]

$X_1$ "上的曲线结构粗略表示从" $QQ$ "上的概形到集合的函子""，""其函子值是经过适当定义的" Q M "阿贝尔概形的同构类""。""此外""，""映射" $phi$ "保持某些特殊点的定义域与伽罗瓦作用""；""这些特殊点称为" $Gamma_1(O) slash H^2$ "上的" C M "点""，""它们是满足" $QQ(nu)$ "为虚二次域的元素" $nu in B^times$ "的不动点""。""因此""，""曲线" $X_1$ "是典范的""，""在同构意义下由此唯一确定""，""故称为典范模型""。""我们将在下一节通过一个例子展示这一结果的一些侧面""，""并在第"43.8"节作更一般的讨论""。"

== 43.2　"判别式为" 6 "的" Q M

"在开始一般性论述之前""，""为了具体起见""，""本节先考察一个说明性例子""；""它也格外重要""，""广为研究""，""深受四元数论研究者喜爱""，""更多参考资料见注" 43.2.21"。"

"令" $B = (-1, 3)_(QQ)$ "为判别式" $6$ "的四元数代数""，""我们已在第"37.8–37.9"节研究过它""。""如" 37.8.12 "所述""，""我们有一个极大序"

$ O = ZZ oplus ZZ i oplus ZZ j oplus ZZ k, quad k = (1 + i + j + i j)/2 $

"并且" $k^2 - k - 1 = 0$"；""还有一个嵌入"

$ iota_infinity: B -> M_2(RR), quad i, j mapsto mat(0, -1; 1, 0), mat(sqrt(3), 0; 0, -sqrt(3)). $

"令" $Gamma_1 = iota_infinity(O^1)/{+-1} subset.eq PSL_2(RR)$"，""并令" $X_1 = Gamma_1 slash H^2$"。""我们在" 37.9.4 "中计算了" $Gamma_1$ "的一个紧致狄利克雷基本域" $◊$"，""其面积" $mu(◊) = 2 pi/3$"。""此外""，""我们在" 37.9.10 "中明确看到"（"并且也可由例" 39.4.21 "中的公式得到"）"，"$Gamma_1$ "的签名为" $(0; 2, 2, 3, 3)$"；""也就是说""，"$X_1$ "的拓扑亏格" $g = 0$"，""并有四个锥点""："$◊$ "中的两点" $z_2, z'_2$ "的稳定子阶为" $2$"，""两点" $z_3, z'_3$ "的稳定子阶为" $3$"。"

"如同第"40"章""，""为了给出" $X_1$ "的一个模型""，""我们寻求模形式""；""下面将描述"（"偶权"）"模形式" (43.1.8) "的完整分次环""。""我们将用到以下关键命题""。"

#prop("43.2.1")[
"以下陈述成立""。"

(a) "设" $f: H^2 -> CC$ "是" $Gamma_1$ "上一个非零的权" $k$ "亚纯模形式""。""那么"

$ sum_(Gamma_1 z in Gamma_1 slash H^2) ord_z(f) / op("Stab")_(Gamma_1)(z) = k/6. $

(b) "我们有"

$ dim_CC M_k(Gamma_1) = cases(1 & "若" k = 0, 0 & "若" k = 2, 1 - k + 2 floor(k/4) + 2 floor(k/3) & "若" k >= 4). $
]

*证明.* 见定理 43.9.4；为了在本导论中说明问题，我们先给出一个证明梗概。对于 (a)，我们仿照命题 40.3.4：在基本域 $cal(F)$ 的边界上积分 $d log f = (d f)/f$，并利用在固定点（椭圆顶点）处旋转所给出的边的识别，反转路径方向，使得各项贡献相互抵消，最后仍归结为对角度求和。具体细节见习题 43.7。对于 (b)，利用 (a) 可以得到维数的上界；但要得到下界，我们需要构造模形式，这由黎曼–罗赫定理给出。例如，当 $k = 2$ 时，由 (40.2.11) 得 $dim_(bb(C)) M_2(Gamma_1) = g = 0$。□

*43.2.3.* 现在我们可以证明一个与定理 40.3.11 类似的结论。参照命题 43.2.1 的 (a)，我们要寻找 $a_1, a_2, a'_2, a_3, a'_3 in bb(Z)_(ge 0)$，使得
#eqn("43.2.4")[$a_1 + frac(a_2 + a'_2, 2) + frac(a_3 + a'_3, 3) = frac(k, 6)$]

由 (b) 可知，当 $k < 0$ 时，$dim_(bb(C)) M_k(Gamma_1) = 0$，并且确实不存在满足条件的解。当 $k = 0$ 时，存在唯一解，对应于常值函数。当 $k = 2$ 时不存在解，理由如下。设 $f(z) in M_2(Gamma_1)$。令 $gamma_3$ 为 $z_3$ 处稳定子群的生成元。则
$
f(z_3) = f(gamma_3 z_3) = j(gamma_3; z_3)^2 f(z_3);
$
由余循环关系可知 $1 = j(gamma_3^3; z_3) = j(gamma_3; z_3)^3$，其中 $j(gamma_3; z_3)$ 是非平凡的三次单位根，因此 $f(z_3) = 0$，且 $a_3 > 0$。同理，$a'_3 > 0$，这与 (43.2.4) 矛盾。

同理可得，当 $k = 4$ 时唯一解为 $a_2 = a'_2 = 0$ 且 $a_3 = a'_3 = 1$；因此 $M_4(Gamma_1) = bb(C) f_4$，且 $f_4$ 必在 $z_2, z'_2$ 处消失。同样，当 $k = 6$ 时唯一解为 $a_3 = a'_3 = 0$ 且 $a_2 = a'_2 = 1$，并且 $M_6(Gamma_1) = bb(C) g_6$。

继续按 43.2.3 的方法，我们得到表 43.2.5 中的维数与张成函数。

#tabcap("43.2.5")[$M(Gamma)$ 的生成元]
#table(
  columns: 3,
  table.header([$k$], [$dim_(bb(C)) M_k(Gamma_1)$], [张成函数]),
  [0], [1], [1],
  [2], [0], [—],
  [4], [1], [$f_4$],
  [6], [1], [$g_6$],
  [8], [1], [$f_4^2$],
  [10], [1], [$f_4 g_6$],
  [12], [3], [$f_4^3, g_6^2, h_12$],
  [$...$], [$...$], [$...$],
  [24], [5], [$f_4^6, f_4^3 g_6^2, f_4^3 h_12, g_6^4, g_6^2 h_12, h_12^2$],
)

*43.2.6.* 在权 $8$ 和 $10$ 时，我们得到的是此前见过的模形式的乘积。在权 $k = 12$ 时，我们找到第三个函数 $h_12 in M_12(Gamma_1)$，它与 $f_4^3, g_6^2$ 一起张成该空间。继续这样做，最终在权 $k = 24$ 时，我们在一个 $5$ 维空间中找到 $6$ 个函数，因此它们必满足一个方程 $r(f_4, g_6, h_12) in bb(C)[f_4, g_6, h_12]$；若赋予 $f_4, g_6, h_12$ 权 $4, 6, 12$，则 $r$ 是 $24$ 次齐次的。

#prop("43.2.7")[$M(Gamma_1) simeq frac(bb(C)[f_4, g_6, h_12], chevron.l r(f_4, g_6, h_12) chevron.r)$.]

*证明.* 定理 43.9.6 中关于生成元与关系次数的界使这个命题立即成立。也可以直接给出一个初等证明：见习题 43.9。□

*43.2.8.* 在这里我们没有可用的艾森斯坦级数，但取平均值的概念（40.1.19）仍然很有意义：我们得到所谓的庞加莱级数。回忆，若 $gamma = mat(a, b; c, d) in op("SL")_2(bb(R))$，则 $j(gamma; z) = c z + d$。平方 $j(gamma; z)^2$ 在 $gamma in op("PSL")_2(bb(R))$ 上定义良好。

对 $k in 2bb(Z)_(ge 2)$，定义庞加莱级数
$
P_k(z) = sum_(gamma in Gamma_1) j(gamma; z)^(-k).
$

则 $P_k(z)$ 非零，在 $cal(H)^2$ 上绝对收敛，并且在紧子集上一致收敛，且满足
#eqn("43.2.9")[$P_k(gamma z) = j(gamma; z)^k P_k(z).$]

收敛性相当容易处理，因为基本域 $cal(F)$ 是紧的：这意味着总积分
$
integral_cal(F) frac((I m z)^k, |j(gamma; z)|^(2k)) d mu(z) < infinity
$
有限，而庞加莱级数由比较判别法绝对收敛 [Kat85, §1, 命题 1]。等式 (43.2.9) 由余循环关系 (40.2.5) 得出。因此 $P_k(z) in S_k(Gamma)$，特别地，我们可以取 $f_4 = P_4$ 和 $g_6 = P_6$；再稍作计算还可证明 $P_4^3, P_6^2, P_12$ 线性无关，因此也可以取 $h_12 = P_12$。

*43.2.10.* 上述函数有一个方便且有意义的规范化方式，见 Baba–Granath [BG2008, §3.1]。

首先，由例 30.7.5，恰有两个（必然是最优的）嵌入 $S = bb(Z)[sqrt(-6)] arrow.r O$：我们有 $|Cls(O)| = 1$，且 $bb(Q)(sqrt(-6))$ 在 $p = 2, 3 | D = 6$ 处分歧，因此
$
m(S, O; O^times) = h(bb(Z)[sqrt(-6)]) = 2.
$
这两个嵌入的不动点是 $cal(F)$ 中互不相同的点 $z_6, z'_6$。具体而言，注意到
#eqn("43.2.11")[$mu = 3i + i j = -1 + 2i - j + 2k$]
满足 $mu^2 + 6 = 0$，我们将它的不动点记为 $z_6$。

我们重新缩放 $g_6$，使得 $f_4^3(z_6)/g_6^2(z_6) = -sqrt(3)$；并选取 $h_12$ 使得 $h_12(z_6) = h_12(z'_6) = 0$，再进行缩放，使得
#eqn("43.2.12")[$r(f_4, g_6, h_12) = h_12^2 + 3 g_6^4 + f_4^6 = 0.$]

#cor("43.2.13")[全纯映射
$
Gamma_1(O) arrow.r bb(P)^2
$
#eqn("43.2.14")[$z mapsto (f_4^3(z) : g_6^2(z) : h_12(z))$]
的像是圆锥曲线 $X_1 : x^2 + 3y^2 + z^2 = 0$，它定义了 $bb(Q)$ 上的典范模型。]

*证明.* Kurihara [Kur79, 定理 1-1(1)] 将此结果归于 Ihara；Baba–Granath [BG2008, 定理 3.10] 按照上述思路给出了证明。□

注意，$X_1(bb(R)) = emptyset$；这是一个普遍现象，见命题 43.7.2。

*43.2.15.* Atkin–Lehner 群
$
A L(O) = N_(B^times)(O)/(bb(Q)^times O^times) simeq (bb(Z)/2bb(Z))^2
$
有三个非平凡的对合 $w_2, w_3, w_6$，它们的代表元具有正的约化范数。具体而言，由 (43.2.11) 可知 $w_6 = mu$，并且 $w_2 = 1 + i$，$w_3 = w_6/w_2 = 1 + i - j + k$。这些对合在模形式空间上的作用如下 [BG2008, §3.1]。例如，$f_4(w_2 z) = -f_4(z)$。

#table(
  columns: 4,
  table.header([], [$w_2$], [$w_3$], [$w_6$]),
  [$f_4$], [$-$], [$-$], [$+$],
  [$g_6$], [$+$], [$-$], [$-$],
  [$h_12$], [$-$], [$+$], [$-$],
)

这些对合在典范模型 $X_1$ 上的作用为
$
w_2(x : y : z) = (x : -y : z), quad
w_3(x : y : z) = (-x : y : z), quad
w_6(x : y : z) = (x : y : -z).
$

我们通过 (43.2.11) 中的 $mu$ 在 $O$ 上选取一个主极化（见定义 43.6.4）。这样，主定理 43.1.4 表明曲线 $X_1$ 参数化了具有 $(O, mu)$ 的 QM 的阿贝尔曲面。

*43.2.16.* 忘却映射 $[(A_tau, iota_tau)] mapsto [A_tau]$，即忘掉 QM 结构的映射，是如下映射 [BG2008, 命题 3.9]：
$
j : X_1 arrow.r bb(P)^1
$
#eqn("43.2.17")[$(x : y : z) mapsto frac(16y^2, 9x^2)$]
它在一般点处为 $4$ 对 $1$。可以将映射 $j$ 富有成效地视为经典椭圆 $j$-不变量的类比，同时注意上述技术细节：它参数化了那些能够赋予 QM 结构的主极化复阿贝尔曲面。

$A_j$（其中 $j = j(tau)$）的 Igusa 不变量 43.3.5 为 [BG2008, 命题 3.6]
#eqn("43.2.18")[$(I_2 : I_4 : I_6 : I_10) = (12(j + 1) : 6(j^2 + j + 1) : 4(j^3 - 2j^2 + 1) : j^3) in bb(P)(2, 4, 6, 10).$]
当且仅当 $j = 0, -16/27$，或希尔伯特符号
$
(-6j, -2(27j + 16))_(bb(Q)) = 1
$
平凡时，存在具有这些 Igusa 不变量的亏格 $2$ 曲线。

#ex("43.2.19")[$j = 0, infinity$ 这两个点恰好不是亏格 $2$ 曲线的雅可比簇：它们分别对应于具有复乘的 $bb(Z)[sqrt(-1)]$ 和 $bb(Z)[omega]$ 的点，而这些阿贝尔曲面是相应复乘椭圆曲线的平方（带乘积极化）。Elkies [Elk98, §3] 计算了判别式为 $6$ 时的方程及更多复乘点。]

#ex("43.2.20")[$j = -16/27$ 的情形对应一个判别式 $D = -24$ 的复乘点 [BG2008, §3.3]：它是下列曲线的雅可比簇：
$
y^2 = (1 + sqrt(2))x^6 - 3(7 - 3sqrt(2))x^4 - 3(7 + 3sqrt(2))x^2 + (1 - sqrt(2))
$
该雅可比簇同构于两条具有 $bb(Z)[sqrt(-6)]$ 复乘的椭圆曲线的乘积（但不是带乘积极化的乘积）。]

#rem("43.2.21")[若要进一步了解上述内容之间的联系，可参阅 Baba–Granath 的文章 [BG2008]；该文改进了 Hashimoto–Murabayashi [HM95, 定理 1.3] 的工作，后者给出了一个显式的亏格 $2$ 曲线族，其雅可比簇具有 $O$ 的 QM。]

== 43.3　亏格 2 曲线

我们从亏格 $2$ 曲线的具体情形开始。设 $F$ 是一个特征不为 $2$ 的完美域，令 $F^a l$ 为 $F$ 的代数闭包。设 $X$ 是定义在 $F$ 上的光滑射影亏格 $2$ 曲线。

*43.3.1.* 以类似于椭圆曲线证明的方法应用黎曼–罗赫定理（例如见 Silverman [Sil2009, 命题 III.3.1(a)]），可知 $X$ 由如下 Weierstrass 方程给出：
#eqn("43.3.2")[$y^2 = f(x)$]
其中 $f(x) in F[x]$ 是次数为 $5$ 或 $6$ 的无平方因子多项式。因此 $X$ 在 $F$ 上是双曲线，并且映射 $x : X arrow.r bb(P)^1$ 的次数为 $2$。

若 $(y')^2 = f'(x')$ 是 $X$ 的另一个 Weierstrass 方程，则它由如下变量替换得到：
#eqn("43.3.3")[$x' = frac(a x + b, c x + d), quad y' = frac(e y, (c x + d)^3).$]

其中 $a d-b c$，$e in F^times$。经过这样的变量变换，我们不妨设 $deg f=6$。

*例 43.3.4.* 令 $X_(F^a l)$ 表示 $X$ 到 $F^a l$ 的基变换。自同构群 $Aut(X_(F^a l))$ 是一个有限群，其中包含双曲 involution $(x,y) mapsto (x,-y)$。Bolza [Bol1887, p. 70] 对该群的可能性进行了分类：当 $char F ne 2,3,5$ 时，群 $Aut(X_(F^a l))$ 同构于下列群之一：
$C_2,V_4,D_8,C_10,D_12,2D_12,S_4$，
其阶分别为 $2,4,8,10,12,24,48$。一般的亏格 $2$ 曲线在 $F^a l$ 上满足 $Aut(X_(F^a l)) simeq C_2$。

*43.3.5.* 现在我们寻求用模型定义的曲线不变量，以便对同构类进行分类。分解
$ f(x)=c product_(i=1)^6 (x-a_i) $
其中 $a_i in F^a l$ 是 $f$ 的根。我们用 $(i j)$ 简写 $a_i-a_j$，并定义

#eqn("43.3.6")[$I_2 := (4c)^2 sum (1 2)^2(3 4)^2(5 6)^2,$]$ I_4 := (4c)^4 sum (1 2)^2(2 3)^2(3 1)^2(4 5)^2(5 6)^2(6 4)^2, $
$ I_6 := (4c)^6 sum (1 2)^2(2 3)^2(3 1)^2(4 5)^2(5 6)^2(6 4)^2(1 4)^2(2 5)^2(3 6)^2, $
$ I_(10) := (4c)^(10) sum (1 2)^2. $


其中每个求和与乘积都遍历通过置换指标集 ${1,...,6}$ 所得到的不同表达式；由伽罗瓦理论，我们有 $I_2,I_4,I_6,I_(10) in F$。特别地，

$ I_(10)=(4c)^(10) product_(1 le i < j le 6) (a_i-a_j)^2=disc(4f) ne 0 $

是多项式 $4f$ 的判别式。由 Igusa [Igu60, p. 620] 通过修改 Clebsch 所给出的一组不变量而定义的 $I_2,I_4,I_6,I_(10)$，称为 Igusa–Clebsch 不变量。

在形如式 (43.3.3) 的变量变换下，我们有
$ (I'_2,I'_4,I'_6,I'_(10))=(delta^2 I_2,delta^4 I_4,delta^6 I_6,delta^(10) I_(10)) $
其中 $delta=e^2/(a d-b c)^3$。相应地，我们定义带权的 $(2,4,6,10)$-射影空间
$ P(2,4,6,10)(F^a l):=((F^a l)^4 setminus {(0,0,0,0)})/tilde $
其中等价关系为
$ (I_2,I_4,I_6,I_(10)) tilde (delta^2 I_2,delta^4 I_4,delta^6 I_6,delta^(10) I_(10)) $
对所有 $delta in (F^a l)^times$ 成立；我们将等价类写作
$ (I_2, I_4, I_6, I_(10)) in P(2,4,6,10)(F^a l)$。

#prop("43.3.7")[
亏格 $2$ 曲线 $X$ 与 $X'$ 在 $F$ 上当且仅当
$ (I_2, I_4, I_6, I_(10))=(I'_2:I'_4:I'_6:I'_(10)) in P(2,4,6,10)(F^a l)$
时，在 $F^a l$ 上同构。

]

*证明.* 参见 Igusa [Igu60, Corollary, p. 632]。$square$


*43.3.8.* 出于算术上的原因（特别是为了处理特征为 $2$ 的问题），Igusa [Igu60, pp. 617ff] 定义了不变量 [Igu60, pp. 621–622]

#eqn("43.3.9")[$J_2:=I_2/8,$]$ J_4:=(4J_2^2-I_4)/96, $
$ J_6:=(8J_2^3-160J_2 J_4-I_6)/576, $
$ J_8:=(J_2 J_6-J_4^2)/4, $
$ J_(10):=I_(10)/4096, $


它们现在称为 Igusa 不变量，并且
$ (J_2:J_4:J_6:J_8:J_(10)) in P(2,4,6,8,10)(F^a l)$。
显然，Igusa–Clebsch 不变量决定 Igusa 不变量，反之亦然。

#rem("43.3.10")[
也可以取这些不变量中具有相同权重者的比值，并定义（三个）绝对不变量；它们类似于椭圆曲线的经典 $j$-不变量，参见 Cardona–Nart–Pujolas [CNP2005] 以及 Cardona–Quer [CQ2005]。
]

*例 43.3.11.* 具有给定自同构群的亏格 $2$ 曲线轨（参见例 43.3.4）可以通过 Igusa（–Clebsch）不变量中多项式的消失来明确描述。例如，当 $char F ne 5$ 时，在 $F^a l$ 上自同构群为 $C_(10)$ 的亏格 $2$ 曲线在同构意义下唯一，它由方程
$ y^2=x(x^5-1) $
定义，并且
$ (I_2, I_4, I_6, I_(10))=(0:0:0:1)$。
其自同构群由
$ (x,y) mapsto (zeta_5 x,-zeta_5^3 y) $
生成，其中 $zeta_5$ 是五次本原单位根。

*43.3.12.* 群 $Aut_F(F^a l)$ 逐坐标作用于 $P(2,4,6,10)(F^a l)$：
$ sigma(I_2, I_4, I_6, I_(10))=(sigma(I_2), sigma(I_4), sigma(I_6), sigma(I_(10))) $
其中 $sigma in Aut_F(F^a l)$。给定一点 $P in P(2,4,6,10)(F^s e p)$，我们将 $P$ 的模域 $M(P)$ 定义为 $F^s e p$ 在该作用下关于 $P$ 的稳定子群的不动域。正如普通射影空间的情形，域 $M(P)$ 是 $P$ 有定义的最小域。

*43.3.13.* 通过这种方式，给定一条亏格 $2$ 曲线，我们得到了该曲线的一组不变量，并且这些不变量在 $F^a l$ 上的同构意义下决定该曲线。我们也可以提出逆问题：给定 Igusa 不变量 $(J_k)_k$，其中 $J_(10) ne 0$，寻找一条具有所需不变量的亏格 $2$ 曲线。Mestre [Mes91] 以及 Cardona–Quer [CQ2005] 的工作已经明确解决了这个问题。

我们简述曲线的泛情形：这些曲线在 $F^a l$ 上的唯一自同构是双曲 involution；该情形归功于 Mestre [Mes91]。简言之，模域可能不是所需亏格 $2$ 曲线的定义域，但一个二次扩张总是足够的。记
$ Q[J]=Q[J_2,J_4,J_6,J_8,J_(10)]$。
首先，Mestre 构造了一个在 $Q[J]$ 上定义的显式三元二次型 $L(J)$ 和三元三次型 $M(J)$。

在代入泛不变量后，二次型 $L(J)$ 在该点的模域 $F$ 上定义了一个四元数代数 $B(J)$；Mestre 证明，存在一个包含 $F$ 的域 $K$，使得在 $K$ 上存在一条具有所需 Igusa 不变量的曲线 $X$，当且仅当 $K$ 是 $B(J)$ 的分裂域。因此，四元数代数 $B(J)$ 相应地称为 Mestre 障碍。在 $B(J)$ 分裂的域 $K$ 上，等价地，在由 $L(J)=0$ 定义的二次曲线具有一个 $K$-有理点的域 $K$ 上，我们可以将 $L(J)$ 参数化；再将其代入 $M(J)$，便得到一个二元六次型 $f(x,z)$，满足
$ y^2=f(x,1) $
具有所需的不变量。

== 43.4　复阿贝尔簇

转换一下话题，我们暂时简要回顾复阿贝尔簇的一些基本性质；这些性质是我们讨论阿贝尔曲面所必需的。进一步参考资料见 Birkenhake–Lange [BL2004]、Mumford [Mum70] 或 Swinnerton–Dyer [Swi74]。

#defn("43.4.1")[
维数 $g in ZZ_(ge 1)$ 的复环面是形如 $A=V/Lambda$ 的复流形，其中 $g=dim_C V$，且 $Lambda subset.eq V$ 是一个秩为 $2g$ 的格。复环面之间的态射 $V/Lambda to V'/Lambda'$ 是一个满足 $phi(Lambda) subset.eq Lambda'$ 的 $C$-线性映射 $phi:V to V'$。

令 $A=V/Lambda$ 为维数 $g$ 的复环面。则 $V simeq C^g$ 且 $Lambda simeq Z^(2g)$，所以作为光滑实流形，
$ V/Lambda simeq (R/Z)^(2g)$。
]

*43.4.2.* 为具体起见，选定基并令 $V=C^g$，使用列向量。取 $Lambda$ 的一组基 ${lambda_j}_(j=1,...,2g)$，其中 $lambda_j=(lambda_(i j))_i^t in C^g$。矩阵
$ Pi=(lambda_(i j))_(i,j) in Mat_(g times 2g)(C) $
称为格 $Lambda$ 的大周期矩阵（相对于基 ${lambda_j}_j$）。

$C^g$ 的基变换对应于在 $Pi$ 左侧乘以 $GL_g(C)$ 中的一个元素，并诱导复环面之间的一个同构。写成
$ Pi=(P_1 quad P_2) ，$
其中 $P_1,P_2 in GL_g(C)$，我们有
$ P_2^(-1) Pi=(Omega quad 1) ，$
以及
$ Omega=P_2^(-1)P_1 in GL_g(C)$。因此，每个复环面都同构于形如
$ C^g/(Omega Z^g+Z^g) $
的环面，其中 $Omega in GL_g(C)$，称为小周期矩阵。

#defn("43.4.3")[
如果存在某个 $n ge 1$，使得复环面 $A$ 存在一个全纯嵌入 $A to P^n(C)$，则称复环面 $A$ 是复阿贝尔簇。
]

#rem("43.4.4")[
每个维数 $g=1$ 的复环面都是阿贝尔簇，事实上由经典 Eisenstein 级数理论（见 40.1.11），它是椭圆曲线。但是 $g=1$ 的情形相当特殊！对于 $g ge 2$ 的一般格 $Lambda subset.eq C^g$，$C^g/Lambda$ 上很可能不存在亚纯函数，因而也不可能将该环面实现为射影代数簇。
]

复环面成为复阿贝尔簇的条件由下述 Riemann 条件给出。

#defn("43.4.5")[
矩阵 $Pi in Mat_(g times 2g)(C)$ 称为 Riemann 矩阵，如果存在一个交错矩阵
$ E in M_(2g)(Z)_("alt") $ 且 $det E ne 0$，使得：
]

(i) $Pi E^(-1) Pi^t=0$，以及

(ii) $sqrt(-1) Pi E^(-1) Pi^*$ 是正定 Hermite 矩阵，其中
$ * = t $
表示共轭转置。

条件 (i) 和 (ii) 称为 Riemann 关系。

#thm("43.4.6")[
令 $A=C^g/(Pi Z^(2g))$ 为复环面，其中 $Pi in Mat_(g times 2g)(C)$。则 $A$ 是复阿贝尔簇，当且仅当 $Pi$ 是 Riemann 矩阵。
]

*例 43.4.7.* 令 $f(x) in C[x]$ 是一个次数为 $2g+1$ 或 $2g+2$ 的无平方因子多项式，其中 $g ge 1$。方程
$ y^2=f(x) $
定义了一个代数曲线，其射影闭包 $X$ 是 $C$ 上的非奇异曲线。$X$ 上全纯微分 $1$-形式的一组基为
$ omega_i=x^(i-1)d x/y ，$
其中 $i=1,...,g$。

点集 $X(C)$ 自然地具有亏格 $g ge 1$ 的紧致（连通）黎曼曲面结构。令
$alpha_1,beta_1,...,alpha_g,beta_g$
为同调 $H_1(X,Z)$ 的一组基，并设该基是辛的：每个闭环 $alpha_i$ 与 $beta_i$ 的（定向）交数为 $1$，而所有其他交数均为 $0$，如图 43.4.8 所示的标准图形中那样。

#fig("43.4.8")[标准曲面及其辛同调基。]

积分配对
$ Omega^1 times H_1(X,Z) to C $
$ (omega,upsilon) mapsto integral_(upsilon) omega $
是非退化的，从而给出一个映射
$ H_1(X,Z) to Hom_C(Omega^1,C) 。$
令
$ Lambda={ (integral_(upsilon) omega_i)_(i=1,...,g)^t : upsilon in H_1(X,Z) } subset.eq C^g 。$
当 $upsilon=alpha_i,beta_i$（$i=1,...,g$）时的积分给出了 $Lambda$ 的一组 $Z$-基。令
$ J a c X:=Hom_C(Omega^1,C)/H_1(X,Z) simeq C^g/Lambda $
为 $X$ 的雅可比簇。于是 $J a c X$ 是维数为 $g$ 的复环面。它的大周期矩阵为
$ Pi=(P_1 quad P_2) ，$
其中
$ P_1=(integral_(alpha_i) omega_j)_(i,j), quad
P_2=(integral_(beta_i) omega_j)_(i,j) $。

沿给定路径切开黎曼曲面并应用 Green 定理，我们验证大周期矩阵 $Pi$ 确实是一个 Riemann 矩阵。因此，雅可比簇 $J a c(X)$ 是一个亏格为 $g$ 的阿贝尔簇。

现在我们将上述内容提升为无关基的表述。

#defn("43.4.9")[
设
$ E: Lambda times Lambda arrow.r bb(Z) $
是交错的 $bb(Z)$-双线性映射。令
$ E_R: V times V arrow.r bb(R) $
为 $E$ 在 $bb(R)$ 上的标量扩张，其中 $bb(R) Lambda = V$。

若满足下列条件，则称 $E$ 是 $(V, Lambda)$ 的黎曼形式：
+ $E_R(i x, i y) = E_R(x,y)$，对所有 $x,y in V$ 成立；
+ 映射
  $ V times V arrow.r bb(R), quad (x,y) mapsto E_R(i x,y) $
  在 $V$ 上定义了一个对称的正定 $bb(R)$-双线性形式。
]

*43.4.10.* 设 $E$ 是 $(V, Lambda)$ 的黎曼形式。为 $Lambda$ 选取一个 $bb(Z)$-基后，我们得到一个周期矩阵以及一个 $E$ 的矩阵，后者是一个黎曼矩阵（满足定义 43.4.5 的条件 (i)--(ii)）；反之亦然。

#prop("43.4.11")[
若 $E$ 是 $(V, Lambda)$ 的黎曼形式，则映射
#eqn("43.4.12")[$H: V times V arrow.r bb(C), quad H(x,y) = E_R(i x,y) + i E_R(x,y)$]
是 $V$ 上的正定厄米形式，并且 $I m H = E_R$。

反过来，若 $H$ 是 $V$ 上的正定厄米形式，且 $I m H(Lambda) subset.eq bb(Z)$，则 $I m H|_Lambda$ 是 $(V,Lambda)$ 的黎曼形式。
]

*证明.* 该命题可以直接验证，这需要做一点有趣的线性代数；见习题 43.6。□

#ex("43.4.13")[
对于环面 $bb(C)/(bb(Z)i + bb(Z))$，形式
$ E(x_1 + i x_2, y_1 + i y_2) = x_2 y_1 - x_1 y_2 $
以及
$ E_R(i(x_1 + i x_2), y_1 + i y_2)
  = x_1 y_1 - (-x_2 y_2)
  = x_1 y_1 + x_2 y_2 $
和
$ H(x,y) = x overline(y) $
分别定义了一个黎曼形式 $E$、与之相伴的（对称、正定）实部，以及与之相伴的（正定）厄米形式 $H$。
]

#defn("43.4.14")[
装备了黎曼形式的复环面 $A = V/Lambda$ 称为带极化的。

带极化复环面之间的同态，是指复环面之间的同态 $phi: A arrow.r A' $，它以如下意义保持极化：相应的图表交换，即
$ E'(phi(x), phi(y)) = E(x,y) $
对所有 $x,y in Lambda$ 成立。
]

由定理 43.4.6 和命题 43.4.11，带极化的复环面是阿贝尔簇，因此相应地称其为带极化的阿贝尔簇。

现在我们寻求黎曼形式的各种可能性。

*43.4.15.* 交错矩阵存在一种标准形，类似于整数矩阵的史密斯标准形，称为弗罗贝尼乌斯标准形。设 $M$ 是秩为 $2g$ 的自由 $bb(Z)$-模，并装备了交错形式
$ E: M times M arrow.r bb(Z) 。$
则 $M$ 存在一个基，使得 $E$ 在此基下的矩阵为
$ [E] = mat(0, D; -D, 0) $
其中 $D = d i a g(d_1, ..., d_g)$ 是对角矩阵，对角元 $d_i in bb(Z)_(ge 0)$，且
$ d_1 mid d_2 mid dots mid d_g 。$
当所有 $d_i > 0$ 时（等价地，$E$ 非退化），整数 $d_1, ..., d_g$ 由 $E$ 唯一确定，称为 $E$ 的初等因子。

#defn("43.4.16")[
弗罗贝尼乌斯标准形中的初等因子为 $1, ..., 1$ 的黎曼形式 $E$，称为主黎曼形式。
]

#lem("43.4.17")[
设 $A = V/Lambda$ 是带极化的阿贝尔簇，并设黎曼形式 $E$ 的初等因子为 $d_1, ..., d_g$。则 $V$ 存在一个基，$Lambda$ 存在一个基，使得 $Lambda$ 的大周期矩阵为 $Omega D$，其中
$ D = d i a g(d_1, ..., d_g) ，$
且 $Omega$ 对称并且 $I m Omega$ 正定。

特别地，如果 $A$ 是主极化的，则对于小周期矩阵 $Omega$，引理 43.4.17 的结论仍然成立。
]

*证明.* 取一个基，在该基下黎曼形式处于弗罗贝尼乌斯标准形，然后计算周期矩阵。□

#ex("43.4.18")[
设 $A_1 = V_1/Lambda_1$ 和 $A_2 = V_2/Lambda_2$ 是两个带极化的阿贝尔簇，其黎曼形式分别为 $E_1,E_2$。令
$ A = A_1 times A_2 = V/Lambda ，$
其中
$ V = V_1 oplus V_2 $
且
$ Lambda = Lambda_1 oplus Lambda_2 subset.eq V_1 oplus V_2 = V 。$
则 $A$ 可以装备乘积极化 $E = E_1 b o x t i m e s E_2$，其定义为
$ E(x_1 + x_2, y_1 + y_2)
  = E_1(x_1,y_1) + E_2(x_2,y_2) $。
如果 $E_1,E_2$ 是主黎曼形式，则乘积形式 $E$ 也是主黎曼形式。
]

*43.4.19.* 极化可以如下用对偶性来理解。

设 $A = V/Lambda$ 是一个复环面。$V$ 上的一个 $bb(C)$-反线性泛函是一个函数 $f: V arrow.r bb(C)$，满足对所有 $x,x' in V$ 有
$ f(x + x') = f(x) + f(x') ，$
并且对所有 $a in bb(C)$ 及 $x in V$ 有
$ f(a x) = overline(a) f(x) 。$
令
$ V^* = Hom_(bb(C))(V,bb(C)) $
为 $V$ 上的 $bb(C)$-反线性泛函所成的 $bb(C)$-向量空间。于是 $V^*$ 是一个 $bb(C)$-向量空间，且
$ dim_(bb(C)) V = dim_(bb(C)) V^* ；$
此外，$V^*$ 的底层 $bb(R)$-向量空间与 $Hom_(bb(R))(V,bb(R))$ 具有典范同构。典范的 $bb(R)$-双线性形式
$ V^* times V arrow.r bb(R), quad (f,x) mapsto I m f(x) $
是非退化的，因此
$ Lambda^* := \{ f in V^*: I m f(Lambda) subset.eq bb(Z) \} $
是 $V^*$ 中的一个格，称为 $Lambda$ 的对偶格；商
$ A^v e e := V^* slash Lambda^* $
是一个复环面。二重反对偶性与非退化性给出典范同构
$ (V^*)^* tilde.eq V ，$
从而得到典范同构
$ (A^v e e)^v e e tilde.eq A 。$

现在设 $A$ 带有极化，$E$ 是 $(V,Lambda)$ 的黎曼形式，并令 $H$ 为相伴的厄米形式 (43.4.12)。于是二重对偶性在 $(V^*,Lambda^*)$ 上诱导出一个黎曼形式 $E^*$，因此 $A^v e e$ 是带极化的阿贝尔簇。我们有一个 $bb(C)$-线性映射
#eqn("43.4.20")[$lambda: V arrow.r V^*, quad x mapsto H(x,-)$]
并且满足 $lambda(Lambda) subset.eq Lambda^*$。由于该形式非退化，诱导的同态
$ lambda: A arrow.r A^v e e $
是带极化阿贝尔簇之间的一个等ogeny。等ogeny $lambda$ 的次数等于 $E$ 的初等因子的乘积
$ d_1 cdot ... cdot d_g ，$
所以特别地，当 $E$ 为主黎曼形式时，$lambda$ 是主极化阿贝尔簇之间的同构。

*43.4.21.* 设 $A = V/Lambda$ 是带主极化的复阿贝尔簇，黎曼形式为 $E$。设
$ phi: A arrow.r A^v e e $
是由 (43.4.20) 诱导的带主极化阿贝尔簇之间的同构。则我们定义与 $E$（或 $phi$）相伴的 Rosati 对合为
#eqn("43.4.22")[$dagger: End(A) arrow.r End(A), quad alpha mapsto alpha^dagger = phi^(-1) alpha^v e e phi$]
其中
$ alpha^v e e: A^v e e arrow.r A^v e e $
是由拉回诱导的等ogeny。Rosati 对合由下列条件唯一确定：
#eqn("43.4.23")[$E(x, alpha y) = E(alpha^dagger x,y)$]
对所有 $x,y in Lambda$ 成立。

#prop("43.4.24")[
Rosati 对合 $dagger$ 是 $End(A) tensor_(bb(Z)) bb(Q)$ 上的一个正对合。
]

*证明.* 令
$ B := End(A) tensor_(bb(Z)) bb(Q) ，$
取 $alpha in B$ 且 $alpha ne 0$。令
$ beta := alpha^dagger alpha 。$
由于 $beta^dagger = beta$，并且 $dagger$ 是关于正定厄米形式 $H$ 的伴随对合，所以 $beta$ 在 $V$ 上的作用可对角化，且特征值为正实数：事实上，若 $x in V$ 是特征值为 $lambda$ 的特征向量，则
$ lambda H(x,x) = H(beta x,x) = H(alpha x, alpha x) in bb(R)_(>0) ，$
而 $H(x,x) in bb(R)_(>0)$，故 $lambda in bb(R)_(>0)$。$beta$ 在 $End(A)$ 上通过左乘作用的特征值，就是它的特征值（带有某些重数），因此迹
$ tr(beta) = tr(alpha^dagger alpha) $
是这些特征值的一个非空和，因而为正。□

*43.4.25.* 依照引理 43.4.17，我们定义 Siegel 上半空间
$ H_g = \{ tau in M_g(bb(C)): tau^t = tau and I m tau "is positive definite" \} 。$
对 $tau in H_g$，令格
$ Lambda_tau = tau bb(Z)^g oplus bb(Z)^g subset.eq bb(C)^g $
以及带主极化的阿贝尔簇
$ A_tau = bb(C)^g/Lambda_tau ，$
其中
$ E_tau(tau x_1 + x_2, tau y_1 + y_2)
  := x_1^t y_2 - x_2^t y_1
  = (x_1^t, x_2^t) mat(0,1;-1,0) mat(y_1;y_2) $。
令
$ J = mat(0,1;-1,0) 。$
由引理 43.4.17，每个带主极化的复阿贝尔簇都以这种方式出现。

两个元素 $tau,tau' in H_g$ 给出同构的阿贝尔簇，当且仅当它们来自 $Lambda$ 的一次辛基变换；这又当且仅当它们在群
$ Sp_(2g)(bb(Z))
  = \{ gamma in M_(2g)(bb(Z)): gamma^t J gamma = J \} $
的作用下属于同一个轨道，其中
$ Sp_(2g)(bb(Z)) a c t H_g $
的作用为
$ tau mapsto (a tau + b)(c tau + d)^(-1) ，$
其中
$ mat(a,b;c,d) in Sp_(2g)(bb(Z)) 。$

这些映射给出维数为 $g$ 的带主极化复阿贝尔簇的集合与商之间的一个双射：
$ A_g(bb(C)) := Sp_(2g)(bb(Z)) backslash H_g 。$

根据 theta 函数理论，$A_g(bb(C))$ 是某个定义在 $bb(Q)$ 上的拟射影簇的复点集，其维数为
$ (g^2 + g)/2 。$

= 43.5　复阿贝尔曲面

现在专门讨论 $g=2$ 的带主极化阿贝尔曲面；本节将描述它们的模空间，以及它们与亏格为 $2$ 的曲线之间的关系，这类似于椭圆曲线（$g=1$）的情形。

我们回顾例 43.4.7，其中阿贝尔簇由曲线的雅可比簇得到；现在将其专门化到 $g=2$ 的情形。下述定理通过它们的雅可比簇，将复亏格 $2$ 曲线与复阿贝尔曲面联系起来。

#thm("43.5.1")[
设 $A$ 是定义在 $bb(C)$ 上的带主极化阿贝尔曲面。则下列两种情形恰有一种成立：

+ $A tilde.eq J a c X$，即作为带主极化阿贝尔曲面，$A$ 同构于一个亏格为 $2$ 的曲线 $X$ 的雅可比簇，其中装备自然极化；
+ $A tilde.eq E_1 times E_2$，即作为带主极化阿贝尔曲面，$A$ 同构于两个椭圆曲线的乘积，其中装备乘积极化。
]

*43.5.2.* 在定理 43.5.1 的情形 (i) 中，我们称 $A$ 是不可分解的（作为主极化阿贝尔曲面，在同构意义下）。$A$ 作为主极化阿贝尔曲面可以是不可分解的，但并非简单的；此时 $A$ 与椭圆曲线的乘积同源。在情形 (ii) 中，我们称 $A$ 是可分解的；当且仅当存在 $bb(C)^2$ 的一组基 $e_1,e_2$，使得
$Lambda = Lambda_1 e_1 plus Lambda_2 e_2$
其中 $Lambda_1,Lambda_2 subset.eq bb(C)$，这一情形才会出现。

现在我们进一步给出定理 43.5.1 的一个显式版本，将代数描述（第 43.3 节）与解析描述（第 43.4 节）联系起来，其方式类似于第 40.1.11 节和第 40.1.19 节中为椭圆曲线（$g=1$）构造 Eisenstein 级数。

*43.5.3.* 为简便起见，记 $Gamma := op("Sp")_4(bb(Z))$，并令
$ j(gamma; tau) := c tau + d in op("M")_2(bb(C)), quad "其中" quad gamma = mat(a, b; c, d) in Gamma quad "且" quad tau in cal(H)_2, $
其中 $a,b,c,d in op("M")_2(bb(Z))$。再令
$ Gamma_infinity := { gamma = mat(a, b; c, d) in Gamma : c = 0 }. $

对于 $k in 2bb(Z)_(ge 2)$，定义 Eisenstein 级数
$psi_k : cal(H)_2 arrow.r bb(C)$
以及
$psi_k(tau) := sum_(gamma in Gamma_infinity slash Gamma) det(j(gamma; tau))^(-k). $

与经典 Eisenstein 级数一样，$psi_k(tau)$ 在紧区域上一致绝对收敛。按构造，函数 $psi_k$ 在 $Gamma$ 的作用下具有自然的不变性：
#eqn("43.5.4")[$psi_k(gamma tau) = (det j(gamma; tau))^k psi_k(tau)$]
对所有 $gamma in Gamma$ 和 $tau in cal(H)_2$ 均成立。

我们再定义两个函数：
$chi_10 := - frac(43867, 2^12 3^5 5^3 7^2 11) (psi_4 psi_6 - psi_10)$
以及
$chi_12 := frac(131 dot 593, 2^13 3^7 5^3 7^2 337) (3^3 2^2 psi_4^3 + 2^3 5^3 psi_6^2 - 691 psi_12).$
（这些常数的选取是为了使傅里叶展开具有恰当的规范化；初读时可以放心忽略它们的具体形式。）

函数 $chi_10$ 在某种意义上类似于经典函数 $Delta$，具体如下。

#lem("43.5.5")[设 $tau in cal(H)_2$。则 $chi_10(tau) = 0$ 当且仅当 $A_tau$（作为主极化阿贝尔簇）是可分解的。]

换言之，$chi_10$ 的零点集恰好对应于定理 43.5.1 的情形 (ii) 成立之处；此时该阿贝尔曲面作为主极化阿贝尔曲面不同构于某个亏格为 $2$ 的曲线的雅可比簇。

#rem("43.5.6")[更一般地，对于群 $Gamma = op("Sp")_4(bb(Z))$，权 $k in 2bb(Z)$ 的（经典）Siegel 模形式是一个全纯函数 $f : cal(H)_2 arrow.r bb(C)$，满足
$f(gamma tau) = (det j(gamma; tau))^k f(tau)$
对所有 $gamma in op("Sp")_4(bb(Z))$ 和 $tau in cal(H)_2$ 均成立。（根据 Koecher 原理，这样的函数在适当意义下自动在无穷远处全纯，因此经典模形式在尖点处的条件（第 40.2.12 节）在此不会出现。）

记 $M_k(Gamma)$ 为权 $k$ 的 Siegel 模形式所成的 $bb(C)$-向量空间；则 $M_k(Gamma)$ 是有限维的，当 $k<0$ 时 $M_k(Gamma)={0}$，而 $M_0(Gamma)=bb(C)$ 由常函数组成。令 $M(Gamma) := sum_(k in 2bb(Z)_(ge 0)) M_k(Gamma)$；则在函数逐点相乘的运算下，$M(Gamma)$ 具有分次 $bb(C)$-代数的结构。Igusa 证明了
$M(Gamma) = bb(C)[psi_4, psi_6, chi_10, chi_12]$
这与定理 40.3.11 类似。延续这一类比，Igusa 还证明了 $psi_4, psi_6, -4chi_10, 12chi_12$ 的傅里叶系数都是内容为 $1$ 的整数。]

*43.5.7.* 第 43.3.5 节的 Igusa–Clebsch 不变量可以用上述函数表示。其精确关系由 Igusa [Igu60, p. 620] 给出：
$ I_2 = -2^3 3 frac(chi_12, chi_10), quad I_4 = 2^2 psi_4, $
$ I_6 = -2^3 psi_6 - 2^5 frac(psi_4 chi_12, 3 chi_10), quad I_10 = -2^14 chi_10. $

函数 $I_4,I_6,chi_10,chi_12$ 是全纯的，但 $I_2$ 是亚纯的。换言之，若 $X$ 是一条复数域上的亏格为 $2$ 的曲线，且对某个 $tau in cal(H)_2$ 有 $op("Jac") X = A_tau$，则可以用这些函数在 $tau$ 处的取值计算 $X$ 的代数不变量。这一描述同样类似于椭圆曲线的情形（参见注 40.3.10）。

#prop("43.5.8")[两个不可分解的主极化阿贝尔曲面 $A_tau,A_(tau')$ 同构（作为主极化阿贝尔曲面），当且仅当
$(I_2 : I_4 : I_6 : I_10)(tau) = (I_2 : I_4 : I_6 : I_10)(tau') in bb(P)(2, 4, 6, 10)(bb(C))$。

换言之，Igusa（–Clebsch）不变量自然构成阿贝尔曲面模空间 $cal(A)_2(bb(C))$ 的坐标；由 43.4.25 可知，该模空间是一个复三维簇。]

*证明.* 结合 43.5.7 和命题 43.3.7 即得。□

*43.5.9.* 设 $A$ 是一个主极化复阿贝尔曲面。令 $op("End")(A)$ 为 $A$ 的自同态环，并令 $B = op("End")(A) tensor_(bb(Z)) bb(Q)$。根据 Albert 分类定理（定理 8.5.4），$bb(Q)$-代数 $B$ 恰好属于以下情形之一：

(i) $B = bb(Q)$；此时称 $A$ 是典型的；

(ii) $B = F$，其中 $F$ 是实二次域；此时称 $A$ 具有 $F$ 上的实乘法（RM）；

(iii) $B$ 是 $bb(Q)$ 上的一个不定四元数代数；此时称 $A$ 具有由 $B$ 给出的四元数乘法（QM）；

(iv) $B = K$，其中 $K$ 是四次 CM 域；此时称 $A$ 具有由 $K$ 给出的复乘法（CM）；或者

(v) $B = op("M")_2(K)$，其中 $K$ 是虚二次域。

以上五种情形各自都很有趣；不过鉴于本书的主题，我们基本上只关注情形 (iii)，其中四元数代数起着决定性作用。

== 43.6　具有四元数乘法的阿贝尔曲面

本节考察具有四元数乘法的阿贝尔曲面的模空间。进一步参考资料见 Lang [Lang82, §IX.4–5]。以下令 $A$ 为带有黎曼形式 $E$ 的主极化复阿贝尔曲面。令 $B$ 为判别式为 $D$ 的 $bb(Q)$ 上的不定四元数代数，并令
#eqn("43.6.1")[$iota_infinity : B arrow.r B_R tilde.eq op("M")_2(bb(R))$]
为一个实分裂。

*43.6.2.* Rosati 对合 $dagger$（定义见 43.4.21）是 $op("End")(A)_bb(Q)$ 上的正对合。我们在第 8.4 节分类了正对合：具体地说，当 $op("End")(A)_bb(R) tilde.eq op("M")_2(bb(R))$ 时，根据例 8.4.15，存在 $mu in op("End")(A)_bb(R)^times$，使得 $mu^2 in bb(R)_(<0)$，且
#eqn("43.6.3")[$alpha^dagger = mu^(-1) alpha mu$]
对所有 $alpha in op("End")(A)$ 均成立。映射 $dagger$ 定义了 $op("End")(A)$ 的一个 $bb(Q)$-反自同构，因此由斯科伦–诺特定理，必有 $mu in op("End")(A)^times$。

从现在起，令 $O$ 为 $B$ 中的一个极大序。（放宽这一假设虽可行，但会带来一些技术上的复杂性；眼下已有足够多的问题需要处理！）鉴于 43.6.2，我们作如下定义（参见 Rotger [Rot2004, §3]）。

#defn("43.6.4")[$O$ 上的一个极化是一个元素 $mu in O$，满足 $mu^2 in bb(Z)_(<0)$；若 $mu^2 + D = 0$，则称该极化是主极化。

极化序 $(O,mu)$ 与 $(O',mu')$ 之间的同构，是指一个序的同构 $phi : O arrow.r O'$，使得 $phi(mu)=mu'$。]

*43.6.5.* 根据引理 17.4.2（使用斯科伦–诺特定理），环同构 $phi : O arrow.r O'$ 是由 $B^times$ 中某个元素的共轭作用诱导的。特别地，极化序 $(O,mu)$ 和 $(O,mu')$ 作为极化序同构，当且仅当存在 $nu in N_(B^times)(O)$，使得 $mu' = nu^(-1) mu nu$。

*43.6.6.* 每个 $O$ 都有一个主极化。事实上，根据分裂／嵌入的局部—整体原理（命题 14.6.7），域 $K = bb(Q)(sqrt(-D))$ 可嵌入 $B$，因为对所有 $p | D$，$K_p = bb(Q)_p(sqrt(-D))$ 都是一个域。因此存在 $mu' in B$，满足 $(mu')^2 + D = 0$；并且对某个极大序 $O'$ 有 $mu' in O'$。但根据强逼近的一个推论（定理 28.2.11），$O$ 与 $O'$ 共轭，所以存在一个共轭元素 $mu in O$，仍满足 $mu^2 + D = 0$。（根据最优嵌入理论，这也可由例 30.7.5 直接推出；该例计算了最优嵌入 $bb(Z)_K arrow.r O$ 的 $O^times$-等价类数。）

#lem("43.6.7")[设 $mu$ 是 $O$ 上的主极化。则 $mu in D O^s h a r p$，即 $trd(mu O) subset.eq D bb(Z)$。]

*证明.* 我们可以在局部验证所需的等式。若 $p not| D$，则 $mu in O_p^times$，并且 $trd(mu O_p)=trd(O_p)=bb(Z)_p$。否则，若 $p | D$，则由习题 23.4，$mu$ 生成正规化子群 $N_(B_p^times)(O_p)/(bb(Q)_p^times O_p^times)$，于是 $trd(mu O_p) subset.eq p bb(Z)_p$，即得所需结论。□

对于一个主极化序 $(O,mu)$，定义正对合
$*: B arrow.r B$
为
#eqn("43.6.8")[$alpha^* = mu^(-1) alpha mu.$]

从现在起，令 $(O,mu)$ 为一个主极化序。

#defn("43.6.9")[$A$ 上由 $(O,mu)$ 给出的四元数乘法（QM）结构，是指一个单射环同态 $iota : O arrow.r op("End")(A)$，使得诱导同态 $iota : B arrow.r op("End")(A)_bb(Q)$ 保持对合，即下图交换：
$ mat(B, arrow.r^iota; B, arrow.r^iota) quad "与" quad mat(op("End")(A)_bb(Q), arrow.l^*; op("End")(A)_bb(Q), arrow.l^dagger). $
这里 $dagger$ 是在 (43.4.22) 中定义的 Rosati 对合。

若 $A$ 可以赋予一个由 $(O,mu)$ 给出的 QM 结构，则称 $A$ 具有由 $(O,mu)$ 给出的四元数乘法（QM）；若 $A$ 对某个 $(O,mu)$ 具有 QM 结构，则称 $A$ 是一个 QM 阿贝尔曲面。

将 (43.6.10) 展开，对于一个 QM 结构 $iota$，我们要求对所有 $alpha in B$ 都有 $iota(alpha)^dagger = iota(alpha^*)$。]

#defn("43.6.11")[两个具有由 $(O,mu)$ 给出的 QM 的主极化复阿贝尔曲面 $(A,iota)$ 与 $(A',iota')$ 之间的同态，是一个主极化阿贝尔曲面之间的同态 $phi : A arrow.r A'$（保持极化），并且还以如下意义保持 $iota,iota'$：下图交换：
$ mat(B, arrow.r^(iota'), op("End")(A')_bb(Q); op("End")(A)_bb(Q), arrow.r^(phi^*)). $]

……可交换；同源是具有有限核的满同态。

具有四元数乘法（QM）的阿贝尔曲面可如下构造。

*43.6.12.* 将 $iota_infinity$ 扩张为映射 $iota_infinity: B arrow.r B_C tilde.eq M_2(C)$。取 $tau in H_2$，令
$Lambda_tau := iota_infinity(O) mat(tau; 1) subset C^2.$
由于 $r k_Z O = 4$，$Lambda_tau$ 是 $C^2$ 中的格；令 $A_tau := C^2 / Lambda_tau$ 为相应的复环面。映射 $iota_infinity$ 诱导出自然的单射环同态 $iota_tau: O arrow.r End(A_tau)$，因为 $iota_infinity(O)Lambda_tau subset.eq Lambda_tau$，而 $O$ 本身对乘法封闭。定义形式
#eqn("43.6.13")[$E_tau: Lambda_tau times Lambda_tau arrow.r Z, quad (x mat(tau; 1), y mat(tau; 1)) |arrow.r frac(1,D) trd(iota_infinity(mu) x overline(y)).$]
其中 $x,y in iota_infinity(O)$。由引理 43.6.7，形式 $E_tau$ 的取值属于 $Z$。

本节的主要结果如下。

#thm("43.6.14", title: [主定理])[
令 $Gamma = iota_infinity(O_1)/{plus.minus 1} subset.eq PSL_2(R)$。则映射
#eqn("43.6.15")[$Gamma backslash H_2 <arrow.r { (A,iota) : "具有" (O,mu) "的" Q M "的主极化复阿贝尔曲面""，""按同构分类" }, quad Gamma tau |arrow.r [(A_tau,iota_tau)]$]
是一个双射。
]

本定理的证明占据本节余下部分；其内容是核实各种条件与相容性均成立。愿意接受这些验证的读者，不妨直接继续下一节。

我们先验证黎曼关系。

#lem("43.6.16")[由 (43.6.13) 定义的形式 $E = E_tau$ 或其相反数 $E = -E_tau$ 是一个黎曼形式。]

这种符号的不确定性此前已出现过，因为将 $mu$ 换成 $-mu$ 后，对合 (43.6.8) 不变。现在有了引理 43.6.16，反向考虑时，我们可以一次性将 $mu$ 换成 $-mu$，从而使 $E_tau$ 对所有 $tau$ 本身都是黎曼形式。

*证明.* $E$ 是交错的，因为对所有 $x in iota_infinity(O)$，
$trd(iota_infinity(mu) x overline(x)) = nrd(x) trd(mu) = 0.$

令
$v a r r h o = frac(1, I m tau) mat(R e tau, -abs(tau)^2; 1, -R e tau) in M_2(R).$
则
$det(v a r r h o) = frac(-(R e tau)^2 + abs(tau)^2, (I m tau)^2) = 1,$
故 $v a r r h o in SL_2(R)$，并且
#eqn("43.6.17")[$v a r r h o mat(tau; 1) = frac(1, I m tau) mat(tau R e tau - abs(tau)^2; tau - R e tau) = mat(i R e tau - I m tau; i) = i mat(tau; 1).$]

因此，对所有 $x,y in iota_infinity(O)$，
#eqn("43.6.18")[$E(i x mat(tau;1), i y mat(tau;1)) = E(x v a r r h o mat(tau;1), y v a r r h o mat(tau;1)) backslash &= trd(iota_infinity(mu)(x v a r r h o) overline(y v a r r h o)) = trd(iota_infinity(mu)x v a r r h o overline(v a r r h o) overline(y)) backslash &= trd(iota_infinity(mu)x overline(y)) = E(x mat(tau;1), y mat(tau;1)).$]

现在证明 $(x,y) |arrow.r E_R(i x,y)$ 是 $V$ 上对称的正定 $R$-双线性形式。只需对 $x,y in iota_infinity(O)$ 验证。为使计算简洁，以下将 $iota_infinity(mu)$ 简记为 $mu$。沿用前面的记号，先证明对称性：
#eqn("43.6.19")[$E(i x mat(tau;1), y mat(tau;1)) = trd(mu(x v a r r h o) overline(y)) = trd(overline(y) mu(x v a r r h o)) backslash &= trd(mu(y v a r r h o) overline(x)) = E(i y mat(tau;1), x mat(tau;1)),$]
这里用到了 $overline(mu)=-mu$ 且 $overline(v a r r h o)=-v a r r h o$，因为它们的迹为零。

为证明正定性，我们将 $v a r r h o$ 换成关于 $mu$ 的表达式，以简化计算，然后应用正定性。由于 $mu^2=-D$，令 $mu_1=mu/sqrt(D)$，其中 $D in R_(>0)$，则 $mu_1^2=-1$。又因为 $v a r r h o^2=-1$，存在 $delta in GL_2(R)$ 使得 $delta^(-1) mu_1 delta=v a r r h o$。由
$mu_1 = overline(mu_1) = sqrt(D) mu^(-1)$
可得
#eqn("43.6.20")[$v a r r h o = delta mu_1 delta^(-1) = delta(sqrt(D) mu^(-1)) delta^(-1) = frac(sqrt(D), nrd(delta)) delta mu^(-1) overline(delta).$]
于是
#eqn("43.6.21")[$E(i x mat(tau;1), x mat(tau;1)) = trd(mu(x v a r r h o) overline(x)) = -trd(mu x v a r r h o overline(x)) backslash &= -frac(sqrt(D), nrd(delta)) trd(mu x delta mu^(-1) overline(delta) overline(x)).$]
这个表达式看起来或许更复杂，但现在我们利用 $*$ 的正定性，并将其应用于 $x delta$：
$trd((x delta)(x delta)^*) = trd(x delta mu^(-1) overline(delta) overline(x) mu) = trd(mu x delta mu^(-1) overline(delta) overline(x)) > 0.$

因此，$E(i x mat(tau;1), x mat(tau;1))$ 总是正定或负定的，具体取决于 $nrd(delta)$ 的符号。□

#lem("43.6.22")[由 $E$ 诱导的极化是主极化。]

*证明.* 令 $phi: A arrow.r A^v e e$ 为 $E$ 诱导的同源。则
$deg phi = det E(x_i mat(tau;1), x_j mat(tau;1))_(i,j) = det(trd((iota_infinity(mu)/D)x_i overline(x_j)))_(i,j),$
其中 $x_i$ 是 $iota_infinity(O)$ 的一个 $Z$-基。因此
$det(trd((iota_infinity(mu)/D)x_i overline(x_j)))_(i,j) = frac(nrd(mu)^2, D^4) det(trd(x_i overline(x_j)))_(i,j)$
$= frac(nrd(mu)^2, D^4)(discrd O)^2 = frac(D^2, D^2) = 1.$
□

#lem("43.6.23")[$iota_tau: O arrow.r End(A_tau)_Q$ 满足相容性条件 (43.6.10)，并且 $E_tau$ 是与 $iota_tau$ 相容的唯一主极化。]

*证明.* 简记 $iota=iota_tau$。取 $alpha in O$。Rosati 对合由下述条件唯一确定：
$E(x mat(tau;1), iota(alpha)y mat(tau;1)) = E(iota(alpha)^dagger x mat(tau;1), y mat(tau;1))$
对所有 $x,y in iota_infinity(O)$ 成立；也就是说，
$trd(iota_infinity(mu)x iota(alpha) overline(y)) = trd(iota_infinity(mu)iota(alpha)^dagger x overline(y)).$
令 $z=iota(alpha)$，并取 $x,y in iota_infinity(O)$。我们验证上述等式：
#eqn("43.6.26")[$trd(iota_infinity(mu)z^dagger x overline(y)) = trd(iota_infinity(mu)(iota_infinity(mu)^(-1) overline(z)iota_infinity(mu))x overline(y)) backslash &= trd(iota_infinity(mu)x overline(y)overline(z)) = trd(iota_infinity(mu)x iota(alpha) overline(y)),$]
如所需。

最后，任何其他极化都对应于另一种形如 $alpha |arrow.r nu^(-1) alpha nu$ 的正对合，如 43.6.2 所述。经过缩放，我们可取 $nu in O$，使得 $trd(nu O) subset.eq D O^s h a r p$。在引理 43.6.22 的证明中可见，该极化的次数为 $nrd(nu)^2/D^2$，因此它是主极化当且仅当 $nrd(nu)=D$，即 $nu^2+D=0$。但此时由相容性，对所有 $x,y in O$，
$trd(iota_infinity(mu)x overline(y)) = trd(iota_infinity(nu)x overline(y)),$
这就推出 $mu=nu$。□

#rem("43.6.27")[引理 43.6.23 表明，具有 QM 的阿贝尔曲面的定义可以放宽如下。设 $A$ 是一个尚未极化的复阿贝尔曲面，并且 $iota: O arrow.r End(A)$ 是环同态。那么 $A$ 上存在唯一的主极化，使得诱导的 Rosati 对合与 $mu$ 相容，其意义如 (43.6.10) 所述。]

#prop("43.6.28")[每个具有 $(O,mu)$ 的 QM 的主极化复阿贝尔曲面，都同构于某个 $(A_tau,iota_tau)$，其中 $tau in H_2$。]

*证明.* 设 $(A,iota)$ 是具有 $(O,mu)$ 的 QM 的主极化复阿贝尔曲面，并令 $A=C^2/Lambda$。则
$End(A) = { alpha in M_2(C) : alpha Lambda subset.eq Lambda }.$
因此，$iota: O arrow.r End(A)$ 可扩张为一个包含映射 $B arrow.r M_2(C)$。由斯科伦–诺特定理，任意两个包含映射都可由 $GL_2(C)$ 中的元素共轭得到，该元素作用为 $A$ 的同构；因此不失一般性，可设 $iota$ 扩张为 $iota_infinity$。

我们断言，存在某个 $x in C^2$ 使得 $Lambda=iota_infinity(O)x$。事实上，$Lambda tensor_Q$ 具有左 $B$-模结构，且其作为 $Q$-向量空间的维数与 $B$ 相同；由习题 7.6 可知，$Lambda tensor_Q=B x$，其中 $x in Lambda subset.eq C^2$，且该左 $B$-模是自由模。因此 $Lambda=I x$，其中 $I subset.eq B$ 是左 $O$-理想。由于 $O$ 是极大序，因而是遗传序，$I$ 作为左 $O$-理想可逆，特别地，$I$ 是局部主的。现在应用强逼近：由推论 28.5.17，因 $B$ 是不定的且 $Cl^+ Z$ 平凡，我们得到 $I$ 是主理想，因此可将 $Lambda$ 写成 $iota_infinity(O)x$，其中 $x in C^2$。由引理 43.4.17，可设 $x=mat(tau;1)$ 且 $I m tau>0$，于是 $tau in H_2$。

最后，由引理 43.6.23 的唯一性，极化也相同。□

现在我们可以完成主定理 43.6.14 的证明。

*主定理 43.6.14 的证明.* 由引理 43.6.16、43.6.22 和 43.6.23，关联 $tau |arrow.r (A_tau,iota_tau)$ 给出一个具有 $(O,mu)$ 的 QM 的主极化复阿贝尔曲面。由命题 43.6.28，该映射是满射。

接下来证明该映射在 $Gamma$ 的作用下良定义。取
$gamma=mat(a,b;c,d) in Gamma$
且 $tau'=gamma tau$。则
#eqn("43.6.29")[$Lambda_(tau') = iota_infinity(O) frac(a tau+b, c tau+d) = (c tau+d)^(-1)iota_infinity(O)gamma mat(tau;1) = (c tau+d)^(-1)Lambda_tau.$]
因此，数乘 $(c tau+d)^(-1)$ 诱导出阿贝尔曲面同构 $A_tau arrow.r A_(gamma tau)$。通过写出
$(c tau+d)x mat(tau';1) = x gamma mat(tau;1)$
（其中 $x in iota_infinity(O)$），并验证
$trd(mu x overline(y)) = trd(mu(x gamma)overline(y gamma)) = trd(mu x gamma overline(gamma) overline(y)) = trd(mu x overline(y)),$
可知该映射保持极化。

由标量矩阵共轭所得到的诱导映射 $End(A_(gamma tau)) arrow.r End(A_tau)$ 是恒等映射。对于 $alpha in B$，有
$iota'(alpha)=iota_infinity(alpha)=iota(alpha),$
由此即可验证 QM 的相容性。

为结束证明，设 $(A_tau, iota_tau) tilde.eq (A_(tau'), iota_(tau'))$，其中 $tau, tau' in H^2_pm$；则存在 $phi in op("GL")_2(bb(C))$，使得 $phi Lambda_tau = Lambda_(tau')$，且 $phi$ 与 $iota_infinity(alpha)$ 可交换。由于 $iota_infinity(alpha) tensor bb(C) = mat(2, bb(C))$，我们得到 $phi$ 是 $mat(2, bb(C))$ 中的中心元素，因而是标量。由
$
phi mat(tau; 1) = gamma mat(tau'; 1)
$
可知 $gamma in Gamma$，进而 $phi = c tau' + d$，所以 $tau = gamma tau'$。□

#rem("43.6.30")[与 $op("SL")_2(bb(Z))$ 的情形类似，也可以定义 $Gamma_1$ 的同余子群；此时所参数化的对象是带有一个扭点子群的 QM 阿贝尔曲面。]

#rem("43.6.31")[遗忘 QM 结构 $iota$ 的“遗忘”映射给出从模空间 $Gamma backslash H^2$ 到 $cal(A)_2(bb(C))$ 的映射，但此映射不是单射：它经过更大的群 $Gamma chevron.l mu chevron.r$ 的商分解。换言之，主定理 43.6.14 中的双射诱导出 $Gamma chevron.l mu chevron.r backslash H^2$ 与满足下述条件的阿贝尔曲面 $A$ 的同构类集合之间的双射：$A$ 带有由 $(O, mu)$ 给出的 QM。因此，一般而言，一个可赋予由 $(O, mu)$ 给出的 QM 的曲面 $A$ 将有两种 QM 结构选择。]

#rem("43.6.32")[上述关于 $F = bb(Q)$ 的结果可以推广到次数 $n = [F:bb(Q)]$ 更大的全实域 $F$，但推广方式并不直接。若维数为 $g$ 的阿贝尔簇 $A$ 带有 $F$ 上的 $B$-QM，则 $4n mid 2g$，因此我们必须考虑维数至少为 $2n$ 的阿贝尔簇。若等号 $g = 2n$ 成立，则 $A$ 是单的；根据阿贝尔簇可能的自同态代数的阿尔伯特分类，$B$ 不是全定的就是全不定的。因此，若 $t = 1$，则 $F = bb(Q)$ 且 $B$ 全不定。

于是，我们必须考虑维数更大的阿贝尔簇。基本构造如下。首先，选取一个元素 $mu in O$，使得 $mu^2 in Z_F$ 为全负。（若 $Z_F$ 的严格类数为 $1$，则 $disc B = D = D_(Z_F)$，其中 $D$ 全正；此时可以选取 $mu$ 满足 $mu^2 = -D$。）令 $K = F(sqrt(-D))$；注意，由于 $K h o o k a r r o w B$，我们有 $B_K = B tensor_F K tilde.eq mat(2, K)$。于是复空间 $X_B(1)_bb(C)$ 参数化带有 $B_K$-端同态（QM）的复 $4n$ 维阿贝尔簇，并配备 $F$ 在 $B$ 的复微分上的一种特定作用。令人惊讶的是，这种模空间解释并不依赖于 $K$ 的选择；但正因有此选择，它不像 $F = bb(Q)$ 的情形那样是规范的。]

== 43.7　实点与 CM 点

令 $X_1 = Gamma backslash H^2$。则 $X_1$ 具有复一维轨形的结构。我们以关于实结构的一些讨论结束本章。

*43.7.1.* 根据例 28.6.5，存在 $epsilon in O^times$，使得 $nrd(epsilon) = -1$。于是 $epsilon^2 in O^1$，且 $epsilon$ 正规化 $O^1$，因此 $epsilon$ 的作用（如式 (33.3.12)）在 $X(Gamma)$ 上定义了一个反全纯对合，且与 $epsilon$ 的选择无关：这给出了 $X(Gamma)$ 上复共轭的自然作用。

对于这个实结构，结合主定理 43.6.14，我们可以问：是否存在带有由 $(O, mu)$ 给出的 QM，且曲面本身及 QM 都定义在 $bb(R)$ 上的主极化阿贝尔曲面？当 $B tilde.eq mat(2, bb(Q))$ 时，元素
$
epsilon = mat(1, 0; 0, -1)
$
的作用就是复共轭，而实点是虚轴上的点（即具有实 $j$-不变量的点）。更一般地，答案由岛村定理 [Shi75, 定理 0] 的以下特例给出。

#prop("43.7.2", title: [岛村])[若 $B$ 是除代数，则 $X_1(bb(R)) = emptyset$。]

*证明.* 我们遵循 Ogg [Ogg83, §3]。设 $iota_infinity(epsilon) = mat(a, b; c, d)$。若 $X_1(bb(R)) ne emptyset$，则由 43.7.1 可知，存在 $z in H^2$，使得
$
z = iota_infinity(epsilon) dot z = (a z + b)/(c z + d).
$
于是 $a z + b = c abs(z)^2 + d z$；取虚部可得 $-a I m z = d I m z$，故 $a + d = trd(epsilon) = 0$ 且 $epsilon^2 - 1 = 0$。由于 $B$ 是除代数，我们得到 $epsilon = plus.minus 1$，矛盾。□

尽管如此，$X_1$ 对阿特金–莱纳对合取商后，仍可能有实点。

#rem("43.7.3")[关于 CM 椭圆曲线也有类似问题：这样的曲线连同其全部端同态，不可能定义在 $bb(R)$ 上。

正如 $Y(1) = op("SL")_2(bb(Z)) backslash H^2$ 参数化椭圆曲线的同构类，其中有可数多个椭圆曲线的端同态代数大于 $bb(Z)$：它们是具有复乘的椭圆曲线，对应于 $H^2$ 中的二次无理数点；因此 $bb(Q)(tau) = K$ 是一个虚二次域，且 $S = bb(Z)[tau] subset.eq K$ 是一个虚二次序。根据复乘理论，相应的 $j$-不变量定义在环类域 $H supset.eq K$ 上，其中 $Gal(H | K) tilde.eq Pic(S)$，并且 $Gal(H | K)$ 在这些点组成的集合上有显式作用。

类似地，在 $X_1$ 上也有 CM 点，它们由带有额外端同态的复阿贝尔曲面给出；更精确地定义如下。]

*43.7.4.* 设 $K supset.eq bb(Q)$ 是一个虚二次域，并假设 $iota_K: K arrow.r B$ 是一个嵌入。令 $S = K sect O$，则 $S arrow.r O$ 是最优嵌入。假设此嵌入的像为 $S = bb(Z)[nu]$，其中 $nu in O$。令 $tau = tau_nu$ 为 $iota_infinity(nu)$ 在 $H^2$ 中的唯一不动点；以此方式得到的 $H^2$ 中的点称为 CM 点。

相应的阿贝尔曲面 $A_tau$ 显然满足 $mat(2, S) arrow.r End(A_tau)$，特别地，$End(A_tau)_bb(Q) tilde.eq mat(2, K)$，因为这是可能的最大值。

== 43.8　∗规范模型

定理 43.8.1（岛村 [Shi67, 主定理 I (3.2)]）存在一条定义在 $bb(Q)$ 上的射影非奇异曲线 $X_(1,bb(Q))$，以及一个全纯映射
$
varphi: H^2 arrow.r X_(1,bb(Q))(bb(C))
$
它诱导出解析同构
$
varphi: Gamma_1 backslash H^2 tilde.eq X_(1,bb(Q))(bb(C)).
$

*43.8.2.* 根据 CM 点（见 43.7.4）的定义域，曲线 $X_(1,bb(Q))$ 被赋予规范结构（在同构意义下唯一）。

设 $z in H^2$ 是一个 CM 点，且 $S$ 的判别式为 $D$。令 $H supset.eq K$ 为环类扩张，满足 $Gal(H | K) tilde.eq Pic(S)$。则 $varphi(z) in X_(1,bb(Q))(H)$。此外，有一条显式定律，称为岛村互反律，它描述了 $Gal(H | K)$ 在这些点上的作用：对一个类 $[c] in Pic S$，有
#eqn("43.8.3")[$iota_K(c)O = xi O$]
其中某个 $xi in O$ 满足此式；若在阿廷同构下 $sigma = Frob_c in Gal(H | K)$，则
#eqn("43.8.4")[$sigma(varphi(z)) = varphi(xi^(-1) z).$]

更多细节见 Shimura [Shi67, p. 59]；显式的算法版本见 Voight [Voi2006]。

*43.8.5.* 继续之前，我们回到阿代尔式双陪集的观点；这一观点在第 38.6 节中有所启发，并在第 38.7 节中作了普遍讨论。

$bb(R)^2$ 中的格与 $bb(C)$ 中的格之间的差别在于对 $bb(R)^2$ 与 $bb(C)$ 作了一个识别，即一个单射 $bb(R)$-代数同态 $psi: bb(C) arrow.r End_bb(R)(bb(R)^2)$；我们称 $psi$ 为复结构。

复结构集合与 $bb(C) w i t h o u t bb(R) = H^2_pm$ 之间存在一个双射，如下所示。一个复结构 $psi: bb(C) arrow.r End_bb(R)(bb(R)^2)$，由 $bb(R)$-线性可等价地由矩阵 $psi(i) in op("GL")_2(bb(R))$ 给出，且满足 $psi(i)^2 = -1$。根据有理标准形，每个这样的矩阵都相似于
$
mat(0, 1; -1, 0),
$
也就是说，存在 $beta in op("GL")_2(bb(R))$，使得
$
psi(i) = beta^(-1) mat(0, 1; -1, 0) beta,
$
而 $beta$ 在矩阵
$
mat(0, 1; -1, 0)
$
的中心化子作用下是唯一的；该矩阵的作用固定 $i in H^2$，因此这个中心化子恰为 $bb(R)^times op("SO")(2)$。最后，我们有
$
op("GL")_2(bb(R))/(bb(R)^times op("SO")(2)) arrow.r H^2_pm, quad beta mapsto beta i.
$

由此，
#eqn("43.8.6")[$X_1 = Gamma_1 backslash H^2 &arrow O^1 backslash H^2_pm \
&arrow O^1 backslash (op("GL")_2(bb(R))/(bb(R)^times op("SO")(2))) \
&arrow B^times backslash (B^times/O^times times op("GL")_2(bb(R))/(bb(R)^times op("SO")(2))).$]

（最后一行只是表达这样一个事实：由强逼近定理，$B^times backslash B^times/O^times$ 是一个单元素集合；列出它是为了与其他情形作比较，在那些情形中类数可能会让情况更有意思。）因此，双射 (43.8.6) 表明 $X_1$ 参数化带有复结构的 $O$-格，且视同伦等价。前几节中，我们展示了如何将这类带有复结构的格解释为四元数乘法阿贝尔曲面的模空间。

我们以关于可表示性的几点补充评论结束本节。

#rem("43.8.7")[令 $S c h_bb(Q)$ 表示概形在态射下构成的范畴，令 $S e t$ 表示集合在所有映射下构成的范畴。设 $F: S c h_bb(Q) arrow.r S e t$ 是一个反变函子。若存在一个自然变换 $Phi: F(-) arrow.r Hom(-, X)$，且满足以下条件，则称 $X in S c h_bb(Q)$ 为 $F$ 的粗模空间（或称 $X$ 粗表示 $F$）：

(i) 若 $k$ 是代数闭域（且 $char k = 0$），则 $Phi: F(k) arrow.r Hom(k, X)$ 是双射；

(ii) $Phi$ 是泛的：若 $(Z, Psi)$ 是另一个这样的粗模空间，则存在唯一的交换图
$
mat(F(-), Hom(-, Z); , ) 
$
并且有唯一箭头 $Hom(-, Z) arrow.r Hom(-, X)$，使该图交换。

根据米田引理，条件 (ii) 等价于存在唯一的（交换）态射 $X arrow.r Z$。

接着定义函子 $F_O: S c h_bb(Q) arrow.r S e t$，它将 $S$ 对应到定义在 $S$ 上的阿贝尔概形 $A$ 的同构类集合——可以将其看作由 $S$ 参数化的阿贝尔曲面族——并附带一个映射 $iota: O arrow.r End_S(A)$。

Deligne [Del71] 证明了函子 $F_O$ 可由一条定义在 $bb(Q)$ 上的曲线 $X_1$ 粗表示。由唯一性及复数域上的模问题解可知，存在映射 $Gamma_B(1) backslash H^2 arrow.r X_(1,bb(Q))(bb(C))$，它实际上是解析同构。结合 CM 点的定义域，我们便得到规范模型（定理 43.8.1）。]

== 43.9　∗模形式

在最后一节中，我们概述算术富克斯群的模形式理论若干方面。

我们恢复一些一般性：设 $F$ 是次数 $n = [F:bb(Q)]$ 的全实域，设 $B$ 是 $F$ 上的四元数代数，它恰在一个实位处分裂，对应于嵌入 $iota_infinity: B arrow.r mat(2, bb(R))$；设 $O subset.eq B$ 是一个序，且 $Gamma subset.eq op("PSL")_2(bb(R))$ 是与 $Gamma_1(O) = iota_infinity(O^1)/{plus.minus 1}$ 可公度的群。

令 $Y = Gamma backslash H^2$，令 $X = Gamma backslash H^2(*)$ 为其完备化，并称集合 $X w i t h o u t Y$ 为尖点集。回顾第 34.8 节中的轨形概念。于是 $X$ 具有一个签名为 $(g; e_1, dots, e_r; delta)$ 的良复一维轨形结构：$X$ 的亏格为 $g$，恰有 $r$ 个椭圆点 $P_i$，其阶为 $e_i$，并有 $delta$ 个尖点 $Q_1, dots, Q_delta$。双曲面积为

== 43.9　模形式

记 $X$ 的测度为 $mu(X)$，它可以通过适当基本域的面积计算得到。

如引言 43.1.6 中所述，我们作如下定义。

#defn("43.9.1")[设 $k in 2bb(Z)_(ge 0)$。若映射 $f: H^2 arrow.r bb(C)$ 满足对所有
$gamma = mat(a,b;c,d) in Gamma$ 都有
$ f(gamma z) = (c z + d)^k f(z) ，$
则称 $f$ 在 $Gamma$ 下具有权 $k$ 不变性。]

称 $Gamma$ 的一个权为 $k$ 的模形式，是一个全纯函数 $f: H^2 arrow.r bb(C)$，它具有权 $k$ 不变性，并且在各尖点处全纯。

记 $M_k(Gamma)$ 为 $Gamma$ 的权为 $k$ 的模形式所成的 $bb(C)$-向量空间，并令
$ M(Gamma) := sum_(k in 2bb(Z)_(ge 0)) M_k(Gamma) ；$
则 $M(Gamma)$ 在乘法下是一个分次 $bb(C)$-代数。

我们可以如下理解 $M_k(Gamma)$ 中因子的次数。

#thm("43.9.4")[$f in M_k(Gamma)$ 时，有
$ sum_(Gamma z in Gamma backslash H^2) frac(1, \# "Stab"_Gamma(z)) "ord"_z(f) = frac(k, 4 pi) mu(X) 。$]

*证明.* 见 Shimura [Shi71, Proposition 2.16, Theorem 2.20]。$square$

应用黎曼–罗赫定理以及定理 43.9.4 背后的模形式描述，可得到 $dim_(bb(C)) M_k(Gamma)$ 能够用 $k$ 与 $Gamma$ 的符号表示如下。

#thm("43.9.5")[
我们有
$ dim_(bb(C)) M_k(Gamma) =
cases(
  1 & "if" k = 0,
  g + max(0, delta - 1) & "if" k = 2,
  (k - 1)(g - 1) + frac(delta k, 2) + sum_(i=1)^r floor(frac(k,2) (1 - frac(1,e_i))) & "if" k > 2.
) $
]

*证明.* 见 Shimura [Shi71, Theorem 2.23]。$square$

上述公式也可以用叠曲线的语言，以另一种直接的方式证明。这一描述还给出了关于 $M(Gamma)$ 的如下进一步信息。

#thm("43.9.6", title: [Voight–Zureick-Brown [VZB2015]])[令 $e = max(1,e_1,dots,e_r)$。则环 $M(Gamma)$ 作为 $bb(C)$-代数由权至多为 $6e$ 的元素生成，其关系的权至多为 $12e$。]

（第 43.2 节中符号为 $(0;2,2,3,3;0)$ 的情形，在 [VZB2015, Table (IVa-3)] 中被描述为 $P(6,3,2)$ 中一个次数为 $12$ 的带权平面曲线。）

#rem("43.9.7")[在没有尖点时，通过幂级数展开来显式处理模形式是一种很有吸引力的机制；关于其计算方面的介绍，见 Voight–Willis [VW2014] 及其中的参考文献。]

== 习题

#exer("43.1")[令 $g=1$，并考虑周期矩阵 $Pi = mat(omega_1,omega_2)$，其中 $omega_1,omega_2 in bb(C)$。令
$ E = mat(0,1;-1,0) 。$
证明在定义 43.4.5 中，对于 $E$，条件 (i) 是自动满足的，而条件 (ii) 等价于
$ I m(omega_2 / omega_1) > 0 。$]

#exer("43.2")[令 $Pi in Mat_(g times 2g)(bb(C))$。证明 $Pi$ 是复环面的周期矩阵，当且仅当将 $Pi$ 竖直堆叠在其复共轭矩阵 $overline(Pi)$ 之上所得的矩阵
$ mat(Pi; overline(Pi)) $
是非奇异的。]

#exer("43.3")[令 $E: Lambda times Lambda arrow.r bb(Z)$ 是一个满足定义 43.4.9 的条件 (i) 与 (ii) 的 $bb(Z)$-双线性型（因而是一个不要求 $E$ 交错的黎曼型）。证明 $E_R$（以及 $E$）是交错的。]

#exer("43.4")[证明对称性 (43.6.19) 直接推出等式
$ E( frac(tau_1,1) i x, frac(tau_1,1) i y ) = E( frac(tau_1,1) x, frac(tau_1,1) y ) $
其中使用 (43.6.18) 和习题 43.3（不使用 $v a r r h o$）。]

#exer("43.5")[
设 $A = V / Lambda$ 是一个复阿贝尔簇。

(a) 设 $phi: A arrow.r A' $ 是一个等ogeny，且 $n = \# ker(phi)$。证明存在唯一的等ogeny $psi: A' arrow.r A$，使得 $psi c i r c l e phi = n_A$，其中 $n_A$ 表示 $A$ 上的乘以 $n$ 映射；类似地，$phi c i r c l e psi = n_(A')$。［提示：$ker(phi) subset.eq A[n]$。］

(b) 假设 $A$ 带有（不一定是主）极化，并令 $lambda: A arrow.r A^v e e$ 为由 (43.4.20) 所诱导的映射。利用 (a) 证明 (43.4.22) 在 $End(A) tensor_Q$ 上给出了一个定义良好的对合，仍称为 Rosati 对合（附属于带极化的阿贝尔簇 $A$）。
]

#exer("43.6")[
令 $V$ 为一个有限维复向量空间。

(a) 令 $H: V times V arrow.r bb(C)$ 为 $V$ 上的非退化 Hermite 型。令 $S := R e(H)$ 且 $E := I m(H)$，于是对于 $bb(R)$-双线性型 $S,E: V times V arrow.r bb(R)$，有 $H = S + i E$。证明 $S$ 是对称的（即 $S(y,x)=S(x,y)$），$E$ 是交错的（即 $E(y,x)=-E(x,y)$），并且对所有 $x,y in V$ 都有 $S(x,y)=E(i x,y)$；此外，证明 $E$（以及 $S$）是非退化的。

(b) 令 $E$ 是 $V$ 作为一个 $bb(R)$-向量空间上的非退化交错型。证明存在唯一的满足 $I m(H)=E$ 的非退化 Hermite 型 $H$，当且仅当对所有 $x,y in V$ 都有
$ E(i x,i y)=E(x,y) 。$

(c) 证明 $V$ 上的 Hermite 型是正定的，当且仅当相应的对称型 $S := R e(H)$ 是正定的。
]

#exer("43.7")[证明命题 43.2.1。]

#exer("43.8")[
在下面的习题中，我们对生成函数作若干运算，以帮助理解下一道习题中模形式环的表示。

(a) 证明
$ sum_(k in 2bb(Z)_(ge 2)) floor(k/4) t^k = frac(t^4, (1-t^2)^2 (1+t^2)) ，$

以及
$ sum_(k in 2bb(Z)_(ge 2)) floor(k/3) t^k = frac(t^4+t^6, 1-t^2-t^6+t^8) 。$

［提示：按向下取整所得的同余类拆分求和，然后使用几何级数。］

(b) 令 $m_2,m_3 in bb(Z)_(ge 0)$。对于 $k in 2bb(Z)_(ge 0)$，定义
$ c_k = cases(
  1 & "if" k = 0,
  g & "if" k = 2,
  (k-1)(g-1) + m_2 floor(k/4) + m_3 floor(k/3) & "if" k ge 4.
) $

证明
$ sum_(k in 2bb(Z)_(ge 0)) c_k t^k =
frac(1 + g t^2 + a_4 t^4 + a_6 t^6 + a_4 t^8 + g t^10 + t^12, (1-t^4)(1-t^6)) $，

其中
$ a_4 = 3g + m_2 + m_3 - 4 $
且
$ a_6 = 4g + m_2 + 2m_3 - 6 。$
]

#exer("43.9")[
按如下方式证明命题 43.2.7。

(a) 证明函数 $f_4,f_6$ 在代数上独立。［提示：将问题化为关系是带权齐次的情形，然后代入 $z_2$，证明该关系化为一个次数更小的关系。］

(b) 证明 $f_4,g_6,h_12$ 之间的任意关系都是 $r$ 的倍数。［提示：不失一般性，可设 $r$ 具有形式
$ h_12^2 in bb(C)[f_4,g_6]_(24) 。$
因此，另一个关系将 $h_12$ 表示为 $f_4,g_6$ 的有理函数。利用 (a) 和唯一分解性证明这个所谓的关系实际上是多项式关系，并从
$ f_4^3,g_6^2,h_12 $
的线性无关性得到矛盾。］

(c) 证明由 $f_4,g_6,h_12$ 生成的 $M(Gamma_1)$ 的子环同构于
$ M' = bb(C)[f_4,g_6,h_12] / chevron.l r(f_4,g_6,h_12) chevron.r 。$

(d) 证明
$ sum_(k in 2bb(Z)_(ge 0)) (dim_(bb(C)) M_k(Gamma_1)) t^k =
frac(1+t^12, (1-t^4)(1-t^6)) $
并且对所有 $k$ 都有
$ dim_(bb(C)) M_k = dim_(bb(C)) M'_k 。$
［提示：使用习题 43.8。］
]

#exer("43.9(f)")[
证明由 $f_4,g_6,h_12$ 生成的 $M(Gamma_1)$ 的子环等于 $M(Gamma_1)$。［提示：假设等式不成立，并考虑出现新生成元的最小次数；由维数可知必然存在一个新的关系，但证明该关系必定是 $f_4,g_6,h_12$ 之间的关系，这与 (b) 矛盾。］
]
