#import "../template.typ": *
#import "../tables.typ": *
#import "../cetz_figs.typ": *

= 第 6 章 中微子天体物理学 2025 年更新：太阳中微子的熵方法

== 6.1 太阳中微子：超级神冈数据

过去 50 年间，放射化学和实时太阳中微子实验已被证明是检验天体物理学模型、基本粒子物理学模型及其原理的有效工具（Sakurai 2018；Orebi Gann et al. 2021）。太阳中微子探测器包括放射化学探测器——霍姆斯特克、GALLEX + GNO、SAGE，以及实时探测器——超级神冈、SNO、Borexino。这些探测器已证实太阳由热核聚变反应提供能量。如今，太阳中微子通量已得到测量，尤其是来自 $"pp"$ 链的中微子通量，包括 $"pp"$、$""^7 B e$、$"pep"$、$""^8 B$ 和 $"hep"$。太阳中微子与反应堆反中微子（KamLAND）实验已证实，太阳中微子会发生味振荡（Mikheyev–Smirnov–Wolfenstein（MSW）模型）。太阳中微子实验结果与 Mikheyev–Smirnov–Wolfenstein 大混合角（MSW-LMA）模型一致。该模型预言，振荡会从真空主导过渡到物质增强，导致电子中微子存活概率随能量而变化。

== 6.2 扩散熵与标准差分析

对于所有放射化学和实时太阳中微子实验，研究者都曾报告探测到的太阳中微子通量存在周期性变化；这些报告主要基于傅里叶分析和小波分析方法（标准差分析）。其他尝试分析同一批数据的研究，尤其是由实时太阳中微子实验合作组本身开展的分析，并未找到太阳中微子通量随时间变化的证据（Abe et al. 2024a）。如果太阳中微子通量中的周期性得到证实，就可能为超出普遍接受的物理学的新太阳物理、核物理或中微子物理提供证据。这里所说的普遍接受的物理学，是指关于有质量中微子真空主导振荡和物质增强振荡的物理学（MSW 模型）；这种认识已持续 50 年。

#figimg("6.1", [SuperKamiokande 测量的年度太阳中微子通量。红色实心圆点为 SuperKamiokande 数据（附统计不确定度），灰色条带为各阶段的系统不确定度；水平黑色实线（红色阴影区）为实测通量的联合值（及其联合不确定度）；黑色空心圆点为 1996—2018 年的太阳黑子数（Abe 等，2024b）。], "figures/fig6.1.png", width: 72%)

多年来的太阳中微子实验与理论研究，被认为是太阳中微子问题的最终解决方案（图 6.1）。

具体而言，在超级神冈合作组进行分析之后，SNO 实验合作组费力地搜寻了时间变化的证据，考察的周期范围从 10 年到 10 分钟。SNO 未发现 $""^8 B$ 通量在任何时间尺度上存在时间变化的迹象，其中也包括太阳核心可能出现 g 模振荡的频率窗口。尽管人们付出了巨大努力，试图利用日震学和太阳中微子能谱学，但目前没有任何太阳中微子实验提供关于太阳中微子通量随时间变化的确凿物理证据。如果发现这种时间变化，就可以基于热核聚变性质与 g 模之间的关系，提出一种用于测量太阳变化的计时机制（Buldgen et al. 2024; Sturrock et al. 2021）。

以上所有发现都促使人们得出这样的结论：傅里叶分析和小波分析是基于对相应时间序列方差的分析（标准差分析：SDA），应当辅以扩散熵分析（DEA）。DEA 测量由时间序列产生的扩散过程的概率密度函数（pdf）的标度；该时间序列被视为涨落的物理来源（Scafetta 2010）。在这项分析中，我们使用了公开可用的超级神冈-I（1996-05-31–2001-07-15）和超级神冈-II（2002-12-10–2005-10-06）数据（见图 6.2）（Yoo et al. 2003; Cravens et al. 2008; Abe et al. 2024b）。


#figimg("6.2", [5 天间隔（上方五幅，黑色数据点）与 45 天间隔（底部一幅，蓝色数据点）测得的 $""^8 B$ 太阳中微子通量，未作 $1 \/ R^2$ 修正。5 天（45 天）图中的误差为平均通量的非对称（对称）误差；45 天图中的红色实线为基于地球椭圆轨道的太阳中微子通量预期正弦曲线（Abe 等，2024a）。], "figures/fig6.2.png", width: 74%)

这类分析并未揭示太阳中微子通量的周期性变化，但表明在非高斯情形下，pdf 标度指数偏离了赫斯特指数。图 6.3 和图 6.4 展示了超级神冈 I 和 II 数据的标度指数（DEA）。相应的 SDA 赫斯特指数见图 6.5 和图 6.6（Mathai and Haubold 2018）。

超级神冈主要对来自太阳燃烧中 $"pp"$ 核聚变链的 $""^8 B$ 和 $"hep"$ 支路的中微子敏感。当能量高于约 4 MeV 时，探测器能够捕捉太阳中微子与原子电子的散射，该过程会在探测器中产生切伦科夫辐射。$""^8 B$ 中微子以及较为稀少的 $"hep"$ 中微子，其能谱终止于接近 20 MeV 处。

#figimg("6.3", [对 SuperKamiokande I 与 II 实验的 $""^8 B$ 太阳中微子数据所作的扩散熵分析（DEA）。], "figures/fig6.3.png", width: 72%)

假设太阳中微子信号由一个概率密度函数所支配，该函数的标度由 $x$ 的 pdf 的渐近时间演化给出，并满足以下性质（Scafetta 2010; Culbreth et al. 2023）：

#eqn("6.1")[$ p(x,t) = (1)/(t^delta) f(x/(t^delta)), $]

其中 $delta$ 表示 pdf 的标度指数。在基于方差的方法中，标度通过直接评估扩散过程方差随时间的变化来研究。如果方差具有标度关系，则有

#eqn("6.2")[$ sigma_x^2(t) tilde.op t^(2H), $]

其中 $sigma_x^2(t)$ 是扩散过程的方差，$H$ 是赫斯特指数。扩散过程在时刻 $t$ 的香农熵 $S(t)$ 定义为

#eqn("6.3")[$ S(t) = - integral_(-infinity)^(+infinity) upright(d)x p(x,t) ln p(x,t) $]

#figimg("6.4", [对 SuperKamiokande I 与 II 实验的 hep 太阳中微子数据所作的扩散熵分析（DEA）。], "figures/fig6.4.png", width: 72%)

并结合前面的 $p(x,t)$，可得

#eqn("6.4")[$ S(t)=A+delta ln(t), quad A=-integral_(-infinity)^(infinity) upright(d)y f(y) ln(f(y)). $]

标度指数 $delta$ 是熵随对数时间尺度变化的斜率。在图 6.3 和图 6.4 中，可以看到超级神冈实验测得的 $""^8 B$ 和 hep 太阳中微子数据对应的斜率。$""^8 B$ 和 hep 的赫斯特指数（SDA）分别为 $H=0.66$ 和 $H=0.36$，见图 6.5 和图 6.6（Mathai and Haubold 2018）。如图 6.3 和图 6.4 所示，$""^8 B$ 和 hep 对应的概率密度函数标度指数（DEA）分别为 $delta=0.88$ 和 $delta=0.80$。SDA 和 DEA 的结果都表明系统偏离高斯行为；若为高斯行为，则应有 $H=delta=0.5$。

Haubold 等人（2012）和 Tsallis（2024）发表了关于将 SDA 和 DEA 用于已知具有非高斯行为的数据的测试计算。在这项测试计算中，对旅行者一号航天器在日球层记录的磁场强度涨落应用 SDA 和 DEA，清楚地揭示了这类涨落的标度行为；此前，非广延统计力学的相关考量已发现这种行为，并据此确定了非广延性 $q$ 三元组。

#figimg("6.5", [对 SuperKamiokande I 与 II 实验的 $""^8 B$ 太阳中微子数据所作的标准差分析（SDA）。], "figures/fig6.5.png", width: 72%)

== 6.3 概率密度函数与微分方程：莱维飞行

我们考虑一种扩散过程：其等待时间概率密度函数具有有限特征时间 $T$，可用泊松分布建模；其跳跃长度概率密度函数 $lambda(x)$ 则由指数满足 $0<alpha<2$ 的莱维分布给出（Metzler and Klafter 2000）。$lambda(x)$ 的傅里叶变换为

#eqn("6.5")[$ hat(lambda)(k)=exp(-sigma^alpha abs(k)^alpha) tilde.op 1-sigma^alpha abs(k)^alpha. $]

于是，$lambda(x)$ 的渐近行为为

#eqn("6.6")[$ lambda(x) tilde.op A_alpha sigma^alpha abs(x)^(-1-alpha)=A_alpha sigma^(1-mu) abs(x)^(-mu). $]

#figimg("6.6", [对 SuperKamiokande I 与 II 实验的 hep 太阳中微子数据所作的标准差分析（SDA）。], "figures/fig6.6.png", width: 72%)

当 $abs(x) >> sigma$ 时，上式成立，且 $mu=1+alpha$。将跳跃长度概率密度函数 $hat(lambda)(k)$ 在傅里叶空间中的渐近展开，以及等待时间概率密度函数

#eqn("6.7")[$ Phi(t)=1/tau exp(-(t)/(tau)) $]

代入下式，其中 $tau=T<infinity$ 是拉普拉斯空间中的特征等待时间：

#eqn("6.8")[$ hat(p)(k,s)=((1-hat(Phi)(s))/s)(hat(p_0)(k)/(1-hat(Phi)(s)hat(lambda)(k))), $]

其中 $hat(p_0)(k)$ 是初始条件 $p(x,0)$ 的傅里叶变换，我们得到傅里叶-拉普拉斯空间中的下列跳跃概率密度函数：

#eqn("6.9")[$ hat(p)(k,s)=1/(s+K^alpha abs(k)^alpha). $]
其中 $K^alpha = sigma^alpha/tau$ 是广义扩散常数。式（6.9）是广义扩散方程（Hilfer 2018）的解：

#eqn("6.10")[$ partial p(x,t)/partial t = K^alpha D_x^alpha p(x,t) $]

其中，$D_x^alpha$ 是分数阶 Weyl 算子。对式（6.9）进行拉普拉斯逆变换，可得到跳跃概率密度函数的特征函数：

#eqn("6.11")[$ hat(p)(k,t) = exp(-K^alpha t |k|^alpha) $]

式（6.11）是中心对称 Lévy 分布的特征函数。利用 Fox 函数可以解析地得到式（6.7）的傅里叶逆变换（Mathai et al. 2010；Mathai and Haubold 2018）：

$ p(x,t) = 1/alpha 1/(t^(1/alpha)) t^(1/alpha)/|x| H_(2,2)^(1,1)[ |x|/(K t^(1/alpha)) | ((1,1),(1,1/2)); ((1,1/alpha),(1,1/2)) ] $

$ p(x,t) = 1/(alpha |x|) 1/(2 pi i) integral_(c-i infinity)^(c+i infinity) (Gamma(1+s/alpha) Gamma(-s/2))/(Gamma(-s) Gamma(1+s/2)) (|x|/(K t^(1/alpha)))^(-s) upright(d)s $

其中，积分路径中的 $c$ 满足 $-alpha < c < 0$。将 $s/alpha$ 替换为 $s$，并注意到来自 $s upright(d)s$ 的 $alpha$ 与外部的 $alpha$ 相消，可得：

$ p(x,t) = 1/|x| 1/(2 pi i) integral_(c'-i infinity)^(c'+i infinity) (Gamma(1+s) Gamma(-alpha s/2))/(Gamma(-alpha s) Gamma(1+alpha s/2)) (|x|/(K t^(1/alpha)))^(-alpha s) upright(d)s, quad -1 < c' < 0 $

利用伽马函数的倍增公式，有

$ Gamma(-alpha s) = Gamma(2(-alpha s/2)) = 2^(-alpha s-1) pi^(-1/2) Gamma(-alpha s/2) Gamma(1/2-alpha s/2) $

因此，一个 $Gamma(-alpha s/2)$ 因子被约去。于是，

$ p(x,t) = (2 pi^(1/2))/|x| 1/(2 pi i) integral_(c'-i infinity)^(c'+i infinity) Gamma(1+s)/(Gamma(1/2-alpha s/2) Gamma(1+alpha s/2)) (|x|/(2 K t^(1/alpha)))^(-alpha s) upright(d)s $

在 $Gamma(1+s)$ 的极点处对留数求和来计算 H 函数。这些极点为 $s = -1-nu$，其中 $nu = 0, 1, dots$。于是得到如下级数：

$ p(x,t) = (2 pi^(1/2))/|x| (|x|^alpha/((2K)^alpha t)) sum_(nu=0)^infinity ((-1)^nu)/(nu!) 1/(Gamma((1+alpha)/2 + alpha nu/2) Gamma(1-alpha(1+nu)/2)) (|x|^alpha/((2K)^alpha t))^nu, quad alpha != 1, alpha != 2 $

== 6.4 讨论

Raymond Davis Jr. 领导的第一个太阳中微子实验显示，相对于太阳模型的预言，中微子存在亏缺。自 20 世纪 70 年代以来，这一现象一直被称为太阳中微子问题。Masatoshi Koshiba 领导的 Kamiokande 实验成功观测到了太阳中微子，并于 20 世纪 80 年代首次报告了这一结果。通过比较超级神冈和萨德伯里中微子天文台的结果，太阳中微子问题因中微子振荡而得到解决。近几十年来，太阳中微子研究在太阳物理学（Buldgen et al. 2024；Yang and Tian 2024）、核物理学（Bertulani et al. 2022；Hwang et al. 2023）以及中微子物理学（Sturrock et al. 2021；Slad 2024）等领域取得了巨大进展，但仍有许多悬而未决的谜团。

本章利用公开可得的太阳中微子超级神冈数据，并采用扩散熵分析和标准差分析对其进行研究。结果得到一个满足 $delta < 1$ 的标度指数，表明太阳中微子以莱维飞行的形式表现出反常扩散。基于这一结果，本章建立了中微子飞行的概率密度函数，并以分数阶福克-普朗克方程的形式推导出相应的微分方程。因此，中微子功率密度函数的闭式解析表示被写成 Fox H 函数，可用于进一步的数值研究，从而服务于太阳中微子物理学。

作者感谢 Alexander Haubold 博士在扩散熵分析和标准差分析方面提供的支持；当时他正在美国纽约哥伦比亚大学计算机科学系开展研究。扩散熵分析的结果还得到了 Nicy Sebastian 博士研究工作的独立证实；Sebastian 博士来自印度喀拉拉邦卡利卡特大学圣托马斯学院统计学系。

== 参考文献

#reflist[
  #refitem(1)[Abe, K. et al.: Search for Periodic Time Variations of the Solar $""^8 "B"$ Neutrino Flux Between 1996 and 2018 in SuperKamiokande (2024a). http://arxiv.org/pdf/2311.01159]
  #refitem(2)[Abe, K. et al.: Solar neutrino measurements using the full data period of SuperKamiokande-IV. Phys. Rev. D 109 (2024b). https://doi.org/10.1103/PhysRevD.109.092001]
  #refitem(3)[Bertulani, C.A., Hall, F.W., Santoyo, B.I.: Big Bang nucleosynthesis as a probe of new physics. arXiv:2210.04071]
  #refitem(4)[Buldgen, G., Noels, A., Scuflaire, R., Amarsi, A.M., Grevesse, N., Eggenberger, P., Colgan, J., Fontes, C.J., Baturin, V.A., Oreshina, A.V., Ayukov, S.V., Hakel, P., Kilcrease, D.P.: In-depth analysis of solar models with high-metallicity abundances and updated opacity tables. arXiv:2404.10478]
  #refitem(5)[Cravens, J.P., et al.: Solar neutrino measurements in SuperKamiokande-II. Phys. Rev. D 78, 032002 (2008)]
  #refitem(6)[Culbreth, G., Baxley, J., Lambert, D.: Detecting temporal scaling with modified diffusion entropy analysis. arXiv:2311.11453]
  #refitem(7)[Haubold, A., Haubold, H.J., Kumar, D.: Heliosheath: Diffusion entropy analysis and nonextensivity q-triplet. arXiv:1202.3417v1 \[physics.gen-ph\]]
  #refitem(8)[Hilfer, R.: Mathematical and physical interpretation of fractional derivatives and integrals. In: Kochubei, A., Luchko, Yu. (eds.) Handbook of Fractional Calculus with Applications, Volume 1: Basic Theory, pp. 47–85. de Gruyter, Berlin (2018)]
  #refitem(9)[Hwang, E., Ko, H., Heo, K., Cheoun, M.-K., Jang, D.: Revisiting the Gamow factor reactions on light nuclei. arXiv:2302.10102]
  #refitem(10)[Mathai, A.M., Haubold, H.J.: Erdélyi-Kober Fractional Calculus: From a Statistical Perspective. Inspired by Solar Neutrino Physics. Springer, Singapore (2018)]
  #refitem(11)[Mathai, A.M., Saxena, R.K., Haubold, H.J.: The H-Function: Theory and Applications. Springer, New York (2010)]
  #refitem(12)[Metzler, R., Klafter, J.: The random walk’s guide to anomalous diffusion: a fractional dynamics approach. Phys. Rep. 339, 1–77 (2000)]
  #refitem(13)[Orebi Gann, G.D., Zuber, K., Bemmerer, D., Serenelli, A.: The Future of Solar Neutrinos. Annu. Rev. Nucl. Part. Sci. 71, 491–528 (2021)]
  #refitem(14)[Sakurai, K.: Solar Neutrino Problems - How They Were Solved. TERRAPUB, Tokyo (2018)]
  #refitem(15)[Scafetta, N.: Fractal and Diffusion Entropy Analysis of Time Series: Theory, concepts, applications and computer codes for studying fractal noises and Lévy walk signals. VDM Verlag Dr. Mueller, Saarbruecken (2010)]
  #refitem(16)[Slad, L.M.: Logic and numbers related to solar neutrinos. Annalen der Physik (Berlin) 536, 2400168 (2024)]
  #refitem(17)[Sturrock, P.A., Piatibratova, O., Scholkmann, F.: Comparative analysis of SuperKamiokande solar neutrino measurements and geological survey of Israel radon decay measurements. Front. Phys. 9, 718306. https://doi.org/10.3389/fphy.2021.718306]
  #refitem(18)[Tsallis, C.: Reminiscenses of half a century of life in the world of theoretical physics. Entropy 26, 158 (2024). https://doi.org/10.3390/e26020158]
  #refitem(19)[Yang, W., Tian, Z.: Solar models and astrophysical S-factors constrained by helioseismic results and updated neutrino fluxes. https://arxiv.org/abs/2405.10472]
  #refitem(20)[Yoo, J., et al.: Search for periodic modulations of the solar neutrino flux in SuperKamiokande-I. Phys. Rev. D 68, 092002 (2003)]
]
