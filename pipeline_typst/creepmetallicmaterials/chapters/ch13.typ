#import "../template.typ": *
#import "../figures.typ": *
#import "../tables.typ": *
#import "../references.typ": *

= 第 13 章 蠕变延性
#strong[摘要] 对许多抗蠕变钢而言，蠕变延性随温度和时间的增加而下降。延性作为应力的函数通常用具有上、下平台的 S 形曲线描述；作为时间的函数，则呈倒 S 形。延性高时断裂称为韧性断裂，延性低时称为脆性断裂。韧性断裂被认为源于塑性失稳（如颈缩），而脆性断裂则受蠕变空洞的形核、长大和连接控制。借助蠕变变形与空洞化的基础模型，可预测断裂应力和延性。关于多轴性对蠕变延性的影响已有多种模型；尽管这些模型基于不同原理，但预测行为大致相同，并与缺口棒断裂数据比较得到验证。

== 13.1 引言
在蠕变试验中，延性通常以两种方式度量：断裂时的蠕变伸长率和断面收缩率。蠕变延性影响多种性能。延性低时更易形成裂纹，失效风险高于延性高时，在循环载荷下尤其如此。原因是延性低时空洞更容易形成；空洞长大并连接，形成裂纹萌生源。对低延性材料，在缺口及焊接接头等不均匀区，应变裕度被超过的风险显然更高。高蠕变延性材料被认为容错性更好。

因此，最好选用高蠕变延性材料，但这并不容易。多数抗蠕变合金的延性随断裂时间增加而降低。此外，不同炉次的延性可能存在很大差异。早期工作就表明，17Cr--12Ni--2Mo 钢 316 存在这种变化 \[1\]:断裂伸长率可在 2%\~120% 之间变化。马氏体 9Cr1Mo 钢 P91 也常出现低延性；一项较大规模调查记录到约 10% 炉次的断面收缩率低于 20% \[2\]。可见，即使运行记录长期良好的材料，延性也常可能很低。

已知影响延性的机制很多。粗晶粒往往降低延性，这很自然，因为晶界滑移量（进而空洞化）随晶粒尺寸增大而增加，式 （9.12） 即说明了这一点。晶界上的颗粒是空洞形核位置；颗粒数增加，形成的空洞也增加，见 式 （10.8）。已知晶界上粗大颗粒的存在会提高裂纹萌生风险。杂质元素 P 和 S 可降低钢的延性。人们怀疑杂质元素是许多炉次蠕变延性低的原因，但系统研究数量有限 \[2\]。钢的普遍经验是，提高蠕变强度往往会降低延性。上述效应有些可建模，有些则不能；尤其是观察到的炉次间差异难以解释。原因之一是某些机制既可能有益也可能有害。例如晶界颗粒一方面可成为空洞形核位置，另一方面也可能限制晶界滑移量从而阻碍空洞化，不过这似乎尚未得到验证。对控制机制认识不足在建模蠕变延性时必须加以考虑；多数情况下只能得到影响因素的总体描述，而无法作出详细计算。

为说明参数对蠕变延性的影响，常使用示意图，如图 13.1 所示。

#cetzfig("13.1", [蠕变延性示意图；a 以几种典型奥氏体不锈钢温度下的应力为函数；b 以 9--12%Cr 钢的断裂时间为函数], fig_13_1())
高应力、短断裂时间下延性高且大致恒定，称为上平台或 I 区。应力降低时，延性在相当窄的应力和断裂时间范围内降至低得多的值，称为 II 区。低应力或长断裂时间下，延性很低；此范围内延性又大致恒定，称为下平台或 III 区。在某些材料中，例如 9%Cr 钢 \[3\] 和 CrMoV 钢 \[4\]，极长断裂时间下延性可再次上升。图 13.1 的曲线随温度升高向左移动。

为说明图 13.1a 示意曲线与实测值的对应，图 13.2 给出了 17Cr12Ni2Mo （316H） 的断面收缩率和断裂伸长率结果。

#imgfig("13.2", [17Cr12Ni2Mo 奥氏体不锈钢 316H 在 600--750 °C 下蠕变延性与应力的关系。数据取自 NIMS \[5\]；a 断面收缩率；b 断裂伸长率], "figures/fig13.2.png", width: 94%)
尽管试验在良好控制的条件下进行，数据仍有很大分散；事实上蠕变延性值的分散通常远大于蠕变强度值。与图 13.1 的一个差别是，图 13.2 中的上平台延性随温度有些变化，尤其是蠕变伸长率。应注意延性可低至很小的数值。

把蠕变延性作为断裂时间的函数作图也很有启发，见图 13.3。

#imgfig("13.3", [17Cr12Ni2Mo 奥氏体不锈钢 316H 在 600--750 °C 下蠕变延性与断裂时间的关系。数据取自 NIMS \[5\]；a 断面收缩率；b 断裂伸长率], "figures/fig13.3.png", width: 94%)
断面收缩率和蠕变伸长率都随断裂时间增加及温度升高而下降。断面收缩率在较短断裂时间处可见上平台；伸长率则只在较低温度下才明显。除最低温度外，长时延性值可相当低，表明存在低延性平台。与断裂时间的关系也可像图 13.1 那样用 S 形曲线表示，只是为倒 S 形。文献中可以找到分散远小于图 13.2 和图 13.3 的平滑 S 形曲线 \[6\]。

过去几十年已有大量蠕变延性建模尝试，除少数例外均采用经验方法。评估高温运行设备剩余寿命的一个重要方法是延性耗竭法，此时蠕变是寿命控制机制。借助连续损伤力学（CDM）\[7，8，9\]，可计算关键部件中的蠕变应变，确保其不超过延性值。在此过程中记录了一些显微组织变化，并以其为建模依据。文献中讨论这类分析的论文很多，上述 CDM 专著可作为起点。

本章 13.2 节讨论经验延性模型，这些模型主要是统计性的：选用数学表达式并拟合试验数据，表达式的选择仅出于数值拟合便利；方法涉及若干拟合参数。发展这些模型一般为了用于设计或剩余寿命评估。为此必须能够把数据外推到例如更长时间，这要求模型针对大量数据训练，特别是独立试验点数必须远多于可调参数数。

为避免这些限制，已发展出不使用可调参数、基于物理原理的基础模型，将在 13.3 节介绍。

与低、高蠕变延性相关的失效分别称为脆性和韧性断裂。如图 13.1--13.3 所示，脆性断裂主要发生在低应力、长断裂时间和高温；韧性断裂条件相反，即高应力、低温和短断裂时间。脆性断裂被认为由蠕变空洞的形核、长大和连接引起，空洞化延性模型见 13.3.1 节，并在若干情况下取得成功。韧性断裂研究少得多；对若干钢和铜已证明颈缩控制韧性断裂失效，该法见 13.3.2 节。研究颈缩需要蠕变应变数据，但也可使用图 13.1 上平台对应的延性来预测韧性断裂。

== 13.2 经验延性模型
蠕变强度数据早已用统计方法分析。欧洲协作蠕变委员会（ECCC）发展了适当程序，确保统计分析规范且结果在物理上合理。分析和外推蠕变强度数据的方法很多，几乎所有方法都是经验的；尽管如此，由于数据量大，这些方法仍可提供很有价值的信息。

ECCC 也提出了蠕变延性值评估程序 \[10\]，并建议了多种延性表达式 \[11\]，使用常数、应力和温度依赖性的不同组合，例如


#eqn("13.1", $ log \( epsilon_(upright("R")) \) = log \( beta_0 \) + beta_1 log \( T \) + beta_2 log \( sigma \) + beta_3 \/ T + beta_4 sigma \/ T $)

 其中 $epsilon_(upright(R))$ 为断裂延性，$T$ 为绝对温度，$sigma$ 为应力，$beta_0$--$beta_4$ 为常数。Spindler 曾对奥氏体不锈钢 \[12\]、Payten 等对 9Cr1Mo 钢 \[13\]、Holdsworth 等对 1CrMoV 转子钢 \[4，14\] 用此类表达式进行分析，也考虑过许多替代表达式，参见 \[15，16\]。

还进行过其他类型分析。Lai 收集了大量 316H 奥氏体不锈钢数据，用回归分析确定化学成分和某些显微组织参数对延性的影响 \[1，17\]。Wilshire 用 NIMS 蠕变数据生成高 Cr 钢的主曲线，其原理是利用激活能使不同温度的延性值合并为一条曲线 \[18\]。Xu 和 Hayhurst 用连续损伤力学评估 316H 蠕变延性 \[19\]；Singh 和 Kamaraj 也以 CDM 方法研究低合金转子钢 \[20\]。

图 13.2 和图 13.3 显示了蠕变延性数据的复杂性和变异性，炉次间差异很少能建模。值得注意的是 Binda 和 Holdsworth \[14\] 分析了成分对 1CrMoV 钢的影响。不过多数情况下应把建模集中于最基本特征；从技术角度，下平台的起点和水平通常最重要。为此可用阶跃函数描述延性变化，合适的阶跃函数是具有特征 S 形的 sigmoid 函数：


#eqn("13.2", $ f_(upright("sigm")) \( x \) = 1 \/ \( 1 + exp \( - x \) \) $)

 借助 sigmoid 函数可生成图 13.1 形式的曲线：


#eqn("13.3", $ epsilon_(upright("f") sigma) = L_(upright("shelf")) + \( U_(upright("shelf")) - L_(upright("shelf")) \) f_(upright("sigm")) \( \( log sigma e^(Q \/ R_(upright("G")) T) - log sigma_0 \) \/ log sigma_(upright("rng")) \) $)

 

#eqn("13.4", $ epsilon_(upright("f") t_(upright("R"))) = L_(upright("shelf")) + (U_(upright("shelf")) - L_(upright("shelf"))) f_(upright("sigm")) (- (log t_(upright("R")) e^(Q \/ R_G T) - log t_(R 0)) \/ log t_(R upright("rng"))) $)

 其中 $sigma$ 和 $t_(upright(R))$ 为蠕变应力和断裂时间，$epsilon_(upright(f) sigma)$、$epsilon_(upright(f) t_R)$ 为断裂延性，$L_(upright(s h e l f))$ 和 $U_(upright(s h e l f))$ 为下、上平台水平；下标 0 和 rng 的参数分别表示曲线中心位置和转变区大小。引入激活能 $Q$ 以表示不同温度的曲线。借助 式 （13.3） 和 （13.4），可直接生成描述参数对延性影响的曲线。上文已给出延性与应力、断裂时间的关系；文献中也考虑其他参数，常用应变速率或归一化应力，参见 \[6，11\]。

== 13.3 基础延性方法
=== 13.3.1 脆性断裂
脆性断裂的主要机制是空洞的形核与长大。当晶界空洞面积分数达到临界值即发生失效，因此形核与长大必须共同发生。基于晶界滑移的空洞形核模型已在 式 （10.8） 给出：


#eqn("13.5", $ frac(d n_(upright("cav")), d t) = frac(0.9 C_s, d_(upright("sub"))) (g_(upright("sub")) / d_(upright("sub"))^2 + g_(upright("part")) / lambda^2) dot(epsilon) = B_(upright("s")) dot(epsilon) $)

 其中 $n_(upright(c a v))$ 为空洞数，$d_(upright(s u b))$ 为亚晶尺寸，$dot(epsilon)$ 为蠕变应变速率，$lambda$ 为晶界中颗粒间距，$C_s$ 为常数；$g_(upright(s u b))$ 和 $g_(upright(p a r t))$ 分别为亚晶界交点和颗粒处活性形核位置的分数。

扩散控制空洞长大由 式 （10.15） 和 （10.18） 描述：


#eqn("13.6", $ frac(d R_(upright("cav")), d t) = 2 D_0 K_(upright("f")) \( sigma_(upright("red")) - sigma_0 \) 1 / R_(upright("cav"))^2 $)

 

#eqn("13.7", $ 2 pi D_0 K_(upright("f")) \( sigma_(upright("red")) - sigma_0 \) n_(upright("cav")) R_(upright("cav")) + dot(epsilon) \( sigma_(upright("red")) \) = dot(epsilon) \( sigma \) $)

 其中 $R_(upright(c a v))$ 为晶界平面内空洞半径，$sigma_0$ 为烧结应力。晶界扩散参数 $D_0$ 等于 $delta D_(upright(G B)) Omega \/ \( k_B T \)$，其中 $delta$ 为晶界宽度，$D_(upright(G B))$ 为晶界自扩散系数，$Omega$ 为原子体积，$k_B$ 为玻尔兹曼常数，$T$ 为绝对温度；因子 $K_f$ 见 式 （10.12）。

式 （13.6） 和 （13.7） 模拟的是约束空洞长大。必须考虑约束长大，以免高估长大速率。$sigma_(upright(r e d))$ 是低于外加应力 $sigma$ 的折减应力；$dot(epsilon) \( sigma_(upright(r e d)) \)$ 和 $dot(epsilon) \( sigma \)$ 分别为折减应力和外加应力下的蠕变速率；$sigma_(upright(r e d))$ 通过求解 式 （13.7） 得到。

晶界脱聚是脆性断裂的主要机制。由于空洞既形核又长大，蠕变过程中空洞化晶界面积分数逐渐增加；该分数达到临界值即发生失效。已有较充分证据表明临界面积分数约为 0.25 \[21\]。空洞化晶界面积分数 $A_(upright(c a v))$ 可由下式计算 \[22\]:


#eqn("13.8", $ A_(upright("cav")) = integral_0^t frac(d n_(upright("cav")), d t_1) \( t_1 \) pi R_(upright("cav"))^2 \( t \, t_1 \) d t_1 $)

 式 （13.8） 中的形核速率和空洞半径由 式 （13.5） 和 （13.6） 给出。这些量随时间变化的结果示于图 13.4。图中将空洞数、平均空洞半径、空洞化面积分数和蠕变应变随时间画在同一图中。当蠕变应变达到固定伸长率 0.2 时发生韧性断裂；当空洞化面积分数达到 0.25 时发生脆性断裂。图中标出了这两个水平，先满足的条件控制失效类型。因此，若蠕变应变在空洞化面积分数达到 0.25 之前达到 0.2，断裂为韧性；反之则为脆性。

#imgfig("13.4", [17Cr12Ni2Mo 奥氏体不锈钢 316H 空洞演化的模型时间依赖。形核数、空洞半径、晶界空洞面积分数和蠕变应变同尺度画为时间函数；a 600 °C、251 MPa（韧性断裂）；b 700 °C、29 MPa（脆性断裂）], "figures/fig13.4.png", width: 94%)
图 13.4 考虑 316H 奥氏体不锈钢的两种情况：图 13.4a 为较高应力、较低温度，图 13.4b 为低应力、高温。空洞数与蠕变应变以相同速率增加，这是 式 （13.5） 的直接结果。由于假设蠕变速率恒定，蠕变应变和形核空洞数都与时间呈线性。对无约束长大，空洞体积与时间呈线性，参见 式 （10.11），这意味着空洞半径正比于 $t^(1 \/ 3)$。对约束长大，长大速率较低。由于晶界空洞面积分数同时随空洞数和空洞半径增加，其增长快于两个贡献过程各自。在图 13.4a 中，应变判据先满足，故断裂为韧性；在图 13.4b 中，空洞化面积分数判据先满足，断裂为脆性。

式 （13.5）、（13.6） 和 （13.8） 的早期应用之一是含 50 ppm P 的纯无氧铜（Cu-OFP）和不含 P 的 Cu。两类合金空洞化的差异已能详细模拟，见第 10.4 节。图 13.5 给出了预测断裂伸长率随温度的变化。

#imgfig("13.5", [含与不含 50 ppm P 的无氧铜的模拟与试验断裂伸长率比较。Cu-OF 发生脆性断裂，而 Cu-OFP 断裂为韧性；试验断裂时间约为 10000 h。经 Elsevier 许可重绘自 \[22\]], "figures/fig13.5.png", width: 88%)
图 13.5 中 P 的影响很显著：含 50 ppm P 时断裂为韧性，可用延性耗竭模拟；而不含 P 的 Cu 蠕变延性值可很低（脆性断裂），能由该模型完整描述。

借助 式 （13.5）、（13.6） 和 （13.8），图 13.6 给出了两种奥氏体不锈钢 321H 和 316H 脆性断裂预测蠕变延性与断裂时间的关系。

#imgfig("13.6", [两种奥氏体不锈钢在 600、650、700、750 °C（从上到下）下脆性断裂的模拟与试验蠕变伸长率比较。给定温度下的预测值和观测值用同色表示；a 18Cr12NiTi （321H）；b 17Cr12Ni2Mo （316H）。蠕变数据取自 NIMS \[5，23\]。经 Taylor & Francis 许可重绘自 \[24\]], "figures/fig13.6.png", width: 94%)
计算延性值随温度和断裂时间增加而下降，这就是图 13.1 中的 II 区。上平台 I 区出现在较高延性值处，见图 13.3。图 13.6 中没有下平台 III 区的直接证据。建模只能描述延性的总体行为，不能描述 13.1 节所述的炉次间差异。

=== 13.3.2 韧性断裂
拉伸蠕变试样的韧性蠕变断裂被认为由颈缩------即试样周围形成缩腰的塑性失稳------引发，第 12.4.1 节铜蠕变研究已表明这一点。此外，当第三阶段蠕变可用 Omega 模型描述时，颈缩发生在非常接近断裂时，可认为它引发断裂，见 12.5.2 节。对于服从 Omega 模型的许多钢，包括多种低合金钢、9% 和 12%Cr 钢及奥氏体不锈钢，韧性断裂可认为受颈缩控制。由于颈缩及相应延性值已在 12.5 节完整描述，此处不再重复。

== 13.4 多轴性的作用
文献中对多轴性如何影响蠕变延性有相当大的兴趣，主要原因之一是蠕变延性耗竭是高温运行部件剩余寿命评估的重要方法。关于多轴性作用的综述见 \[6，11\]。

=== 13.4.1 扩散控制长大
Giessen 和 Tvergaard 提出，应修改 式 （10.8） 的空洞形核表达，引入垂直于晶界的应力 $sigma_n$ 与等效应力 $sigma_e$ 之比，以考虑应力状态影响 \[25\]:


#eqn("13.9", $ frac(d n_(upright("cav")), d t) = frac(0.9 C_s, d_(upright("sub"))) (g_(upright("sub")) / d_(upright("sub"))^2 + g_(upright("part")) / lambda^2) (sigma_(upright("n")) / sigma_(upright("e")))^2 dot(epsilon) = B_(upright("s")) (sigma_(upright("n")) / sigma_(upright("e")))^2 dot(epsilon) $)

 Gonzales 和 Cocks 对该式在所有贡献晶界上取平均，得到如下多轴性因子 \[26\]:


#eqn("13.10", $ frac(d n_(upright("cav")), d t) = B f_(upright("MA")) dot(epsilon) thin upright("where") #h(0em) #h(0em) f_(upright("MA")) = 4 / 9 + 5 (sigma_(upright("h")) / sigma_(upright("e")))^2 $)

 其中 $sigma_h$ 为静水应力，$sigma_e$ 为等效应力。


#eqn("13.11", $ sigma_(upright("h")) = \( sigma_1 + sigma_2 + sigma_3 \) \/ 3 \; #h(0em) #h(0em) #h(0em) sigma_(upright("e")) = sqrt(\( \( sigma_1 - sigma_2 \)^2 + \( sigma_2 - sigma_3 \)^2 + \( sigma_3 - sigma_1 \)^2 \) \/ 2) $)

 $sigma_1$、$sigma_2$、$sigma_3$ 为主应力。

扩散控制长大表达式 式 （10.11） 的推导形式使得自然可以假设如下应力状态效应 \[27\]:


#eqn("13.12", $ frac(d R_(upright("cav")), d t) = 2 D_0 K_(upright("f")) sigma_(upright("e")) 1 / R_(upright("cav"))^2 sigma_(upright("n")) / sigma_(upright("e")) $)

 其中 $sigma_n$ 和 $sigma_e$ 的含义同 式 （13.9）。为简化忽略烧结应力作用，因其本来就小。可见应力状态的影响形式与 式 （13.9） 的形核速率类似。若按 式 （13.10） 的方式对晶界取向取平均，可得


#eqn("13.13", $ frac(d R_(upright("cav")), d t) = 2 D_0 K_f sigma_(upright("e")) 1 / R_(upright("cav"))^2 f_(upright("MA"))^(1 \/ 2) $)

 若假设应力恒定，式 （13.10） 和 （13.12） 可直接积分：


#eqn("13.14", $ n_(upright("cav")) = B_(upright("s")) f_(upright("MA")) dot(epsilon) t \; #h(0em) R_(upright("cav")) = \( R_(upright("cav0"))^3 + 6 D_0 K_f sigma_(upright("e")) f_(upright("MA"))^(1 \/ 2) \( t - t_0 \) \)^(1 \/ 3) $)

 其中 $t$ 为时间。这些表达式可代入 式 （13.8） 求空洞化面积分数：


#eqn("13.15", $ A_(upright("cav")) = pi B_(upright("s")) f_(upright("MA"))^(4 \/ 3) dot(epsilon) \( 6 D_0 K_f sigma_(upright("e")) \)^(2 \/ 3) integral_0^t \( t - t' \)^(2 \/ 3) d t' \; #h(0em) integral_0^t \( t - t' \)^(2 \/ 3) d t' = 3 / 5 t^(5 \/ 3) $)

 在该式中以断裂时间 $t_(upright(R))$ 代换 $t$。恒定应力且仅有第二阶段蠕变时，$epsilon_(upright(R)) = dot(epsilon) t_(upright(R))$。


#eqn("13.16", $ A_(upright("cav")) = frac(3 pi, 5) B_(upright("s")) f_(upright("MA"))^(4 \/ 3) dot(epsilon)^(- 2 \/ 3) \( 6 D_0 K_f sigma_(upright("e")) \)^(2 \/ 3) epsilon_R^(5 \/ 3) $)

 若取 $A_(upright(c a v))$ 为其临界值 $A_(upright(c r i t))$，可由 式 （13.16） 得到断裂延性：


#eqn("13.17", $ epsilon_R = \( A_(upright("crit")) dot(epsilon)^(2 \/ 3) \/ (frac(3 pi, 5) B_(upright("s")) f_(upright("MA"))^(4 \/ 3) \( 6 D_0 K_f sigma_(upright("e")) \)^(2 \/ 3))^(3 \/ 5) \) #h(0em) #h(0em) #h(0em) #h(0em) (upright("Diffusion control")) $)

 由于该式基于无约束而不是约束长大，不能用于预测单轴延性；但应力状态效应预期对无约束和约束长大相同。于是可提取多轴性的影响：


#eqn("13.18", $ epsilon_(upright("R")) = epsilon_(upright("R"))^0 \/ f_(upright("MA"))^(4 \/ 5) #h(0em) #h(0em) #h(0em) #h(0em) (upright("Diffusion control")) $)

 其中 $epsilon_(upright(R))^0$ 为单轴延性。

=== 13.4.2 应变控制长大
已有若干严格推导的应变控制空洞长大表达式。Cocks 和 Ashby 的表达式 \[28\] 已在 10.5.3 节讨论；Wen 和 Tu 改进了 Cocks--Ashby 推导中的一个表达式并提出新公式 \[29\]。Rice 和 Tracey 得到另一结果 \[30\]，其空洞长大速率形式为


#eqn("13.19", $ 1 / R_(upright("cav")) frac(d R_(upright("cav")), d t) = dot(epsilon) 1 / 2 sinh frac(3 sigma_(upright("h")), 2 sigma_(upright("e"))) $)

 其中 $sigma_h$ 为静水应力，$sigma_e$ 为等效应力。该式由塑性变形导出，Hellan 将其转换到蠕变条件 \[31\]:


#eqn("13.20", $ 1 / R_(upright("cav")) frac(d R_(upright("cav")), d t) = alpha_(upright("H")) dot(epsilon) sinh frac(beta_(upright("H")) sigma_(upright("h")), sigma_(upright("e"))) $)

 其中


#eqn("13.21", $ alpha_(upright("H")) = 3 upright("arcsinh(2(") n_(upright("N")) - 1 \) \/ n_(upright("N")) \) \; #h(0em) #h(0em) #h(0em) beta_(upright("H")) = 2 \( n_(upright("N")) - 1 \) \/ n_(upright("N")) \) $)

 $n_N$ 为蠕变速率应力指数。式 （13.20） 可与 式 （13.10） 的形核速率结合以推导空洞化面积分数；但需先将 式 （13.8） 从时间依赖变换为应变依赖：


#eqn("13.22", $ A_(upright("cav")) = integral_0^epsilon frac(d n_(upright("cav")), d epsilon_1) \( epsilon_1 \) pi R_(upright("cav"))^2 \( epsilon \, epsilon_1 \) d epsilon_1 $)

 形核速率 式 （13.10） 可直接写为


#eqn("13.23", $ frac(d n_(upright("cav")), d epsilon) = B_(upright("s")) f_(upright("MA")) $)

 式 （13.20） 也容易变换为应变依赖并积分：


#eqn("13.24", $ 1 / R_(upright("cav")) frac(d R_(upright("cav")), d epsilon) = alpha_(upright("H")) sinh frac(beta_(upright("H")) sigma_(upright("h")), sigma_(upright("e"))) \; #h(0em) R_(upright("cav")) = R_(upright("cav"))^0 exp \( alpha_(upright("H")) sinh frac(beta_(upright("H")) sigma_(upright("h")), sigma_(upright("e"))) \( epsilon - epsilon_0 \) \) $)

 其中 $R_(upright(c a v))^0$ 为空洞在应变 $epsilon_0$ 开始长大时的初始半径。将 式 （13.23） 和 （13.24） 代入 （13.22） 得


#eqn("13.25", $ A_(upright("cav")) = B_(upright("s")) f_(upright("MA")) pi \( R_(upright("cav"))^0 \)^2 integral_0^epsilon exp \( 2 alpha_(upright("H")) sinh frac(beta_(upright("H")) sigma_(upright("h")), sigma_(upright("e"))) \( epsilon - epsilon_1 \) \) d epsilon_1 $)

 式 （13.25） 中的积分是初等积分：


#eqn("13.26", $ A_(upright("cav")) = B_(upright("s")) f_(upright("MA")) pi \( R_(upright("cav"))^0 \)^2 frac(exp (2 alpha_(upright("H")) sinh frac(beta_(upright("H")) sigma_(upright("h")), sigma_(upright("e"))) epsilon), 2 alpha_(upright("H")) sinh frac(beta_(upright("H")) sigma_(upright("h")), sigma_(upright("e")))) $)

 以临界值 $A_(upright(c r i t))$ 代替 $A_(upright(c a v))$ 得断裂延性：


#eqn("13.27", $ epsilon_(upright("R")) = frac(1, 2 alpha_(upright("H")) sinh frac(beta_(upright("H")) sigma_(upright("h")), sigma_(upright("e")))) log (frac(A_(upright("crit")) 2 alpha_(upright("H")) sinh frac(beta_(upright("H")) sigma_(upright("h")), sigma_(upright("e"))), B_(upright("s")) f_(upright("MA")) pi \( R_(upright("cav"))^0 \)^2)) #h(0em) #h(0em) #h(0em) (upright("Hellan")) $)

 式 （13.27） 的一个不确定性是空洞半径初值；另一限制是缺少显著温度依赖。这些问题的许多应变控制长大机制都共有，因此该式难以用于预测单轴断裂延性。应力状态的主要影响在对数外的 $sinh$ 函数中。

=== 13.4.3 晶界滑移（GBS）引起的长大
10.5.3 节给出了 GBS 所致空洞长大的模型，即 式 （10.24）：


#eqn("13.28", $ R_(upright("cav")) = C_(upright("s")) epsilon $)

 若将该式与形核速率 式 （13.10） 一并代入 式 （13.22），可得晶界空洞化面积分数：


#eqn("13.29", $ A_(upright("cav")) = B f_(upright("MA")) pi C_(upright("s"))^2 epsilon^2 \/ 2 $)

 由此得到断裂延性：


#eqn("13.30", $ epsilon_(upright("R")) = \( 2 A_(upright("crit")) \/ B f_(upright("MA")) pi C_(upright("s"))^2 \)^(1 \/ 2) #h(0em) #h(0em) #h(0em) (upright("GBS growth")) $)

=== 13.4.4 模型比较

图 13.7 给出了扩散控制长大模型 式 （13.18） 的多轴蠕变延性因子随应力三轴度比 $sigma_h \/ sigma_e$ 的变化，并示出 Hellan 模型 式 （13.27） 的结果，同时与缺口棒试验数据比较。数据包括 Durehete 1055 （1Cr1Mo）、2.25Cr1Mo （P22）、9Cr1Mo、9Cr1Mo 改进型（P91）和奥氏体不锈钢 316H （17Cr12Ni2Mo）。

#imgfig("13.7", [圆缺口棒试样中应力三轴度 $sigma_h \/ sigma_e$ 对多轴蠕变延性因子 $epsilon_(upright(R)) \/ epsilon_(upright(R))^0$ 的影响；$epsilon_(upright(R))^0$ 为单轴蠕变延性；a 模型值与文献 \[6\] 试验数据比较；b 应变控制长大模型值], "figures/fig13.7.png", width: 94%)
还比较了 Cocks--Ashby \[28\] 和 Wen--Tu \[29\] 模型：


#eqn("13.31", $ epsilon_(upright("R")) = sinh (2 / 3 frac(\( n_(upright("N")) - 0.5 \), \( n_(upright("N")) + 0.5 \))) \/ sinh (frac(2 \( n_(upright("N")) - 0.5 \), \( n_(upright("N")) + 0.5 \)) sigma_(upright("h")) / sigma_(upright("e"))) #h(0em) #h(0em) #h(0em) (upright("Cocks and Ashby")) $)

 

#eqn("13.32", $ epsilon_(upright("R")) = exp (2 / 3 frac(\( n_(upright("N")) - 0.5 \), \( n_(upright("N")) + 0.5 \))) \/ exp (frac(2 \( n_(upright("N")) - 0.5 \), \( n_(upright("N")) + 0.5 \)) sigma_(upright("h")) / sigma_(upright("e"))) #h(0em) #h(0em) #h(0em) (upright("Wen and Tu")) $)

 图 13.7a 中的五个模型与观测结果合理一致，GBS 长大模型处于数据范围上端。在小应力三轴度值处，模型分为两组：扩散控制和 GBS 长大模型接近 Wen--Tu \[29\] 的结果------后者修正了 Cocks--Ashby 模型中的一个近似，改善了低三轴度下的预测 \[6\]；Hellan 与 Cocks--Ashby 模型结果很相似，应力量影响的表达式部分也接近。

尽管各模型与观测比较时往往给出类似结果，它们基于相当不同的原理。扩散控制和 GBS 长大模型基于经试验验证的空洞形核与长大表达式，两者中形核都起重要作用。应变控制模型只有 Hellan 模型的推导考虑了形核，但形核对结果影响较小；Cocks--Ashby 和 Wen--Tu 两种应变控制模型都不涉及形核。所有应变控制模型的一个共同限制是模型中无直接温度或应力依赖，这与单轴蠕变延性数据不一致；除 GBS 长大模型外，这些模型的空洞长大初始半径未定义。这些事实导致难以与观测长大速率直接比较。这些限制是否影响多轴延性因子尚不清楚。

基于 Hellan 模型的推导 式 （13.27） 是新工作。过去多数研究直接从 Rice--Tracey 式 （13.19） 出发，忽略向蠕变的变换。文献中 式 （13.33） 的多轴延性被认为由 Rice--Tracey 方程导出：


#eqn("13.33", $ epsilon_(upright("R")) = epsilon_(upright("R"))^0 exp (1 / 2 - 3 / 2 sigma_(upright("h")) / sigma_(upright("e"))) #h(0em) #h(0em) #h(0em) #h(0em) (upright("Rice and Tracey orig") .) $)

 图 13.7b 给出模型间的进一步比较。Hellan 方程向蠕变的变换似乎影响不大，比较 Hellan 与 Rice--Tracey 曲线即可看出；不过通常称为 Rice--Tracey 原始公式的表达式与 Hellan 的相当不同。

多轴延性因子的经验模型很多，Wen 等作了综述 \[6\]。既然已有若干由基本原理导出的模型，且其结果往往与经验模型相差不大，使用经验模型的动力应当有限，尤其是基础模型的表达式并不很复杂。

== 13.5 小结
#blist((
  [对许多抗蠕变钢，蠕变延性随断裂时间和温度增加而下降。有时在短断裂时间看到上平台，在较长断裂时间看到下平台；对马氏体钢，在更长时间可观察到延性再次上升。],
))

#blist((
  [传统上蠕变延性用经验数学表达式建模，根据所用变量描述 S 形或倒 S 形曲线。],
))

#blist((
  [空洞形核和扩散控制长大的基础表达式可用于描述脆性失效时的延性；由于炉次间复杂差异尚未完全理解，对钢只能作一般预测。],
))

#blist((
  [对研究的钢和铜合金已证明韧性断裂时的延性受颈缩控制。颈缩发生在非常接近断裂时，因此颈缩建模可用于预测蠕变延性。],
))

#blist((
  [本章给出了多轴性影响蠕变延性的若干推导。尽管原理各异，其结果总体上接近缺口棒试验观测。],
))

== 参考文献

#refs_ch13()
