#import "../template.typ": *
#import "../cetz_figs.typ": *

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[第 10 章　控制小疲劳裂纹扩展的微观结构裂纹尖端塑性]

#align(center)[#text(size: 9.8pt, fill: luma(70))[Motomichi Koyama, Hiroshi Noguchi, Kaneaki Tsuzaki]]

#v(0.45cm)

== 10.1 引言：小裂纹问题

人们普遍认识到，在许多金属结构部件中，抵抗小疲劳裂纹扩展的能力主导着疲劳寿命和强度。“小（短）裂纹”#footnote[在本文中，用于二维和三维裂纹的短裂纹和小裂纹不作区分讨论。] 已被划分为力学小裂纹、微观结构小裂纹、物理小裂纹和化学小裂纹（Ritchie 和 Lankford，1986），其细节列于表 10.1。在本章中，我们关注力学小裂纹和微观结构小裂纹的扩展。我们首先指出，力学小裂纹和微观结构小裂纹的扩展行为与大裂纹的扩展行为完全不同。小裂纹扩展特征的代表性示例示于图 10.1。在相同材料中，某一应力强度因子范围（$Delta "K"$）下的小裂纹扩展速率无法通过外推大裂纹扩展速率曲线来获得（Suresh 和Ritchie，1984）（图 10.1(a)）。此外，小裂纹扩展的门槛应力强度因子范围（$"K"_"th"$）与硬度有关，这与大裂纹的情况不同（Tanaka 等，1981；Fukumura 等，2015）（图 10.1(b)）。因此，我们需要针对性的力学与微观结构设计策略来提高抵抗小疲劳裂纹扩展的能力，这不同于提高大裂纹扩展抗力的策略。

#tabcap("10.1")[小疲劳裂纹的定义（Ritchie and Lankford 1986）]
#block(width: 100%, above: 0.25em, below: 0.9em)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.58em)
  #text(size: 8.2pt)[
    #table(
      columns: (1.4fr, 2.1fr, 2.1fr, 2.2fr),
      inset: (x: 4pt, y: 3.2pt),
      align: left + top,
      stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(80), bottom: 0.6pt + luma(80)) } else { (bottom: 0.3pt + luma(190)) },
      table.header([小裂纹类型], [特征], [临界裂纹长度的判据], [参考文献]),
      [微观结构小裂纹], [取决于微观结构；概率性裂纹扩展], [临界微观结构尺寸，例如晶粒尺寸], [（Goto 1994；Omura 等，2017；Koyama 等，2017a；Chowdhury 和 Sehitoglu 2016）],
      [力学小裂纹], [$Delta K$ 不可用], [塑性区尺寸], [（Hironobu 等，1992；Li 等，2017a）],
      [物理小裂纹], [尺寸小，裂纹扩展呈非稳态], [工程裂纹长度，例如 $< 0.5/1.0 "mm"$], [（Suresh 和 Ritchie 1984；Fukumura 等，2017）],
      [化学小裂纹], [裂纹表面的化学反应显著起作用], [最大至 10 mm，取决于反应动力学与频率], [（Gangloff 1985）]
    )
  ]
]

#figimg("10.1", [小疲劳裂纹扩展的特征：(a) 裂纹扩展速率对 $Delta "K"$ 的依赖性；(b) 不同初始裂纹长度下 $Delta "K"_"th"$ 的硬度敏感性（Zhang et al. 2019）。$"K"_"c"$：断裂韧性。转载自 Metall. Mater. Trans. A, 50A, 1142 (2019)，经 The Minerals, Metals & Materials Society and ASM International 许可，版权所有 2019。], "/figures/fig_10_1.png", width: 95%)

小裂纹扩展通过两种途径发生：(A) 位错发射引起的裂纹尖端变形；(B) 沿裂纹尖端附近微观结构特征的损伤累积。具体而言，在情形 (A) 中，当裂纹尖端张开时，裂纹尖端发生位错发射。这种位错发射使裂纹发生塑性张开，从而推进裂纹尖端位置（图 10.2(a)）。即使裂纹在卸载和压缩过程中闭合，裂纹尖端位置也不会后退。因此，一个裂纹张开与闭合循环会增加

#figimg("10.2", [由 (a) 裂纹尖端位错发射和 (b) 裂纹尖端附近损伤累积驱动的疲劳裂纹扩展机制示意图], "/figures/fig_10_2.png", width: 83%)

$Delta "a"$ 裂纹长度，其程度由发射位错的数量在几何上决定。在这一区间内，最低的裂纹扩展速率对应于裂纹尖端发射一个位错的原子尺度。在情形（B）中，位错的作用发生了变化，即局部位错的累积通过局部应力的增加、空位的形成以及持久滑移带的形成，在裂纹尖端附近和/或裂纹尖端处引起微孔洞或微裂纹的形成，这被称为损伤累积与演化。损伤驱动的疲劳裂纹形成导致不连续的裂纹扩展，其强烈依赖于裂纹尖端的微观结构（图 10.2(b)）。从这些基本机制可以理解，控制疲劳裂纹扩展的首要关键是裂纹尖端塑性。更具体地说，影响裂纹扩展速率的因素可分为：（1）对塑性变形的抗力；（2）对损伤/裂纹形成的抗力；（3）裂纹尖端变形几何；（4）裂纹闭合效应。第一个因素直接与裂纹尖端位错形核的抗力以及裂纹尖端附近位错运动的抗力相关。第二个因素与位错运动如何导致损伤（如空位、微孔洞或微裂纹）有关。第三个因素表示裂纹扩展速率与裂纹尖端/尾迹变形之间的晶体学关系。第四个因素是指裂纹尖端实际应力或应力强度因子的降低，这与塑性区的演化有关，该演化使得裂纹尖端应力低于基于远场应力和裂纹形状和/或尺寸估算的弹性解。

考虑塑性控制的这些因素，本文介绍基于力学–冶金机制的小疲劳裂纹扩展控制策略，如图 10.3 所示。

#figimg("10.3", [基于力学—冶金机制的小疲劳裂纹扩展控制策略], "/figures/fig_10_3.png", width: 95%)

== 10.2 晶粒细化：位错势垒与位错源的特征分布

首先，我们介绍晶粒细化对小裂纹扩展的影响，以及超细晶（UFG）的一种特征效应。众所周知，晶粒细化会提高屈服强度，其遵循霍尔–佩奇关系（Tsuji 等，2002）。屈服强度的提高以及与之相关的硬度增加也会提高疲劳强度（图 10.4(a)），这源于晶界作为位错势垒的作用。还需注意，即使在按硬度归一化之后，UFG 钢在各应力幅下的疲劳寿命仍长于粗晶（CG）钢（图 10.4(b)），这意味着还有其他因素被激活。一个可能的因素是，由于晶粒内部缺乏可动位错，晶界在超细晶材料中可作为位错源。这一效应改变了裂纹尖端附近的塑性应变梯度（图 10.4(c, d)），从而可能影响塑性诱发裂纹闭合（PICC）行为。此外，裂纹表面粗糙度——它同样影响裂纹扩展抗力——也依赖于晶粒尺寸（图 10.4(e, f)）。在本节中，我们从晶界作为位错源和位错障碍的作用角度，展示晶粒细化对小疲劳裂纹扩展的可能影响。²

#figimg("10.4", [粗晶和超细晶 IF 钢的疲劳性能及相关小疲劳裂纹扩展。粗晶钢和超细晶钢的晶粒尺寸分别为 59 $mu$m 和 590 nm。(a) 应力幅–失效循环次数（S–N）图，(b) 相应的硬度归一化 S–N 曲线。(c, d) 粗晶钢和超细晶钢的晶粒参考取向偏差图。(e, f) 复型图像显示粗晶钢和超细晶钢在裂纹粗糙度上的显著差异（Lin et al. 2019）。“转载自 Int. J. Fatigue, 118, 117 (2019)，经 Elsevier 许可。版权所有 2018，Elsevier”], "/figures/fig_10_4.png", width: 95%)

² 由于篇幅限制，本文不展示晶粒尺寸对裂纹粗糙度的影响。请参阅文献（Suresh 和 Ritchie，1982）；（Niendorf 等，2010）。

裂纹尖端塑性与晶界发生相互作用，且这种相互作用的程度随着裂纹尖端与晶界之间距离的减小而增大，从而减缓裂纹扩展。因此，当不考虑 PICC 效应时，

（Suresh 和 Ritchie，1982）Suresh S, Ritchie RO. 由断口表面粗糙度引起的疲劳裂纹闭合的几何模型. Metallurgical Transactions A. 1982;13:1627–31；（Niendorf 等，2010）Niendorf T, Rubitschek F, Maier HJ, Canadinc D, Karaman I. 超细晶无间隙原子钢中疲劳裂纹扩展与微观结构的关系. Journal of Materials Science. 2010;45:4813–21；（Lin 等，2019）Lin X, Koyama M, Gao S, Tsuji N, Tsuzaki K, Noguchi H. 累积叠轧制备的超细晶无间隙原子钢对机械小疲劳裂纹扩展的抗力. International Journal of Fatigue. 2019;118:117–25.

裂纹扩展速率会下降，直至裂纹扩展至第一个晶界，随后在裂纹穿过该晶界后重新上升。如图 10.5（a）所示，晶粒细化增强了晶界效应（使裂纹扩展速率急剧下降），尽管该效应仅在裂纹长度很小或应力强度因子范围较低时才会出现。此外，已有研究认识到 UFG 金属会表现出塑性诱发软化以及随后的塑性变形扩展。当晶粒尺寸较大时（CG 金属），裂纹尖端周围的塑性变形通过裂纹尖端发射位错以及 Frank–Read 源产生位错增殖来实现。与 CG 金属中的这种变形相比，UFG 金属由于晶粒内部可动位错密度较低，会表现出不同的位错行为（Huang 等，2006）。具体而言，一旦超细晶金属中裂纹尖端塑性开始启动，裂纹尖端周围的晶粒会因塑性诱发软化而通过可动位错的发射与增殖发生高度塑性畸变。与几何必需位错的积累和塞积相关的晶粒畸变，会促使位错从晶界向相邻晶粒发射，从而导致晶粒尺度变形的扩展。超细晶金属中塑性变形的链式反应可能降低裂纹尖端附近的塑性应变梯度。由于塑性应变梯度是 PICC 的来源之一，变形跨越晶界的扩展可能降低超细晶金属中 PICC 的贡献（Lin 等，2019）。

#figimg("10.5", [当晶粒尺寸处于微米级或更大时，假设的晶粒尺寸对小疲劳裂纹扩展的影响（Lankford 1982）。(a) (b) 粗晶和 (c) 超细晶金属中位错发射、运动和增殖的示意图。黑点表示作为位错源的 Frank–Read（F–R）源或晶界。], "/figures/fig_10_5.png", width: 95%)

因此，就裂纹尖端塑性而言，晶粒细化对小裂纹扩展具有双重作用：一方面，晶界作为位错障碍会减缓裂纹扩展；另一方面，当晶界作为位错源时，又会加速裂纹扩展。

== 10.3 塑性诱发相变：基于热力学的设计

=== 10.3.1 裂纹尖端变形的几何效应

就裂纹尖端塑性而言，涉及相变位错的马氏体相变能够改变裂纹扩展行为。图 10.6 给出了一个相变效应的示例。图中的 Fe–30Mn–6Al 合金不发生马氏体相变，仅发生位错滑移。相比之下，Fe–30Mn–6Si 和 Fe–30Mn–4Si–2Al 合金则发生由面心立方（FCC：γ）向密排六方（HCP：ε）结构的马氏体相变。Fe–30Mn–6Si 与 Fe–30Mn–4Si–2Al 合金之间的一个差异在于 HCP 相的塑性；即 Fe–30Mn–6Si 合金的 HCP 相表现出类脆性开裂，而 Fe–30Mn–4Si–2Al 合金的 HCP 相则呈延性（Nikulin 等，2013）。如图 10.6 所示，涉及 γ-ε 相变的 Fe–30Mn–4Si–2Al 合金的裂纹扩展速率显著低于其他合金（Li 等，2015；Ju 等，2016）。更具体地说，“延性”的 γ-ε 马氏体相变会减缓裂纹扩展。综合考虑这些事实，可以提出两种裂纹扩展减速的潜在机制。第一个因素是可逆的 γ ↔ ε 相变诱发塑性（Sawaguchi 等，2008，2015），它能够抑制与裂纹尖端附近空位和驻留滑移带相关的疲劳损伤演化（Ju 等，2016）。第二个因素是形成 HCP 结构的相变位错运动所产生的几何效应（Ju 等，2017）。

#figimg("10.6", [三种 Fe–30Mn 基合金的疲劳裂纹长度与循环次数的关系 (a)。Fe–30Mn–4Si–2Al 试样表面疲劳至 $4.3 times 10^4$ 次循环后的光学图像 (b)。(c) (b) 中高亮区域的相图 (Ju et al. 2016)。“转载自 Acta Mater., 112, 326 (2016)，经 Elsevier 许可。版权所有 2016，Elsevier”], "/figures/fig_10_6.png", width: 92%)

在此，我们引入一个模型来解释第二个因素，其示意图如图 10.7 所示。当裂纹尖端通过完整位错的滑移而张开时，裂纹尖端会发生反复的对称位错发射，从而引起疲劳

#figimg("10.7", [裂纹尖端变形与 $epsilon$ 马氏体相变之间几何关系的模型。竖直方向对应加载方向（Ju et al. 2017）。红线表示本征层错的相邻滑移面。“转载自 Int. J. Fatigue, 103, 533 (2017)，经 Elsevier 许可，版权所有 2017”], "/figures/fig_10_7.png", width: 43%)

进一步加载 I（ε 在裂纹尖端对称形成）

ε 相变的不可动平面

进一步加载 II（ε 马氏体在裂纹前沿长大）作为 ε 马氏体的能量有利结构

每个循环都会发生裂纹扩展（图 10.2(a)）。相比之下，当层错能足够低以诱发 ε 马氏体相变时，领先不全位错的发射在初始裂纹张开中发挥作用。为保持 HCP 结构，领先不全位错不能在相同滑移面上发生第二次发射。此外，相邻滑移面也不能作为不全位错运动的活跃面（如果不全位错在相邻面上运动，结构将转变为 FCC 孪晶）。因此，领先不全位错的第二次发射必须发生在次近邻面上，这引起裂纹尾流变形，而非裂纹尖端变形。裂纹尾流变形导致裂纹张开，但不贡献于 I 型裂纹扩展。由于部分 ε 马氏体可在卸载和压缩加载过程中发生逆相变，γ-ε 马氏体相变效应会反复出现。该模型表明，裂纹尖端处的 $gamma$–$epsilon.alt$ 马氏体相变改变了裂纹尖端张开位移与裂纹扩展速率之间的比值，从而减缓裂纹扩展，尤其是在应变控制疲劳试验中。换言之，采用位错群运动可减缓裂纹扩展速率，当形变诱导相涉及长程周期性结构时，该效应可得到进一步增强。

=== 10.3.2 相变诱导硬化与晶格膨胀

图 10.8（c）给出了带小缺口的各类奥氏体钢的 S–N 曲线。所有疲劳极限均对应于疲劳裂纹不扩展的极限。如后文所述，Fe–23Mn–0.5C 钢已被认为具有优于传统奥氏体钢的不扩展极限，可作为比较疲劳极限与强度的参考材料。此处需注意，Fe–19Cr–8Ni–0.05C 钢会发生从 FCC 到体心立方结构的马氏体相变（γ-α′ 马氏体相变）。即使以疲劳试验前测定的硬度进行归一化后，Fe–19Cr–8Ni–0.05C 钢的疲劳极限和强度仍高于其他类型钢，包括 Fe–23Mn–0.5C 钢。如图 10.9 所示，即使在疲劳极限下，Fe–19Cr–8Ni–0.05C 钢中裂纹周围的区域在疲劳试验后也完全被 α′ 马氏体覆盖。在此背景下，相变诱发塑性（TRIP）会引发两种增强小疲劳裂纹扩展抗力的现象：（1）加工硬化（Ogawa 等，2017，2018）；（2）相变诱发裂纹闭合（TICC）（Mei 和 Morris，1991；Mayer 等，1995）。前者与硬质马氏体相有关，在拉伸试验中已被公认为具有 TRIP 效应，此时均匀延伸率会增加。后者与由密排结构（FCC）向非密排结构（BCC）转变所引起的晶格膨胀有关，这有助于 PICC。在 Fe–19Cr–8Ni–0.05C 钢的应力控制疲劳试验中，TICC 无法发挥作用，因为 γ-α′ 马氏体相变不仅发生在裂纹附近，也发生在无裂纹区域；也就是说，在应力控制条件下，均匀相变无法造成裂纹尖端约束（仅试样体积增大）。因此，第一个事实，即加工硬化，是触发 Fe–19Cr–8Ni–0.05C 钢具有优异抗疲劳裂纹扩展能力的主要因素。相应地，当以疲劳极限下疲劳试验后评定的硬度为基准进行归一化时，Fe–19Cr–8Ni–0.05C 钢的疲劳极限低于 Fe–23Mn–0.5C 钢（图 10.8(c) 和 (e)）。相比之下，Fe–19Cr–8Ni–0.14C 亚稳奥氏体钢中额外的碳使奥氏体稳定化（Ogawa 等，2017），即使以疲劳试验前的硬度为基准对疲劳极限进行归一化，其疲劳极限也低于 Fe–19Cr–8Ni–0.05C 钢（图 10.8(c) 和 (d)），而以试验后硬度归一化的 Fe–19Cr–8Ni–0.14C 钢疲劳极限则更高（图 10.8(e)）。这些事实表明，Fe–19Cr–8Ni–0.14C 钢中基于试验后硬度归一化的较高疲劳极限，归因于与疲劳裂纹周围局部相变相关的 TICC，而非加工硬化的作用。这些结果表明，为使加工硬化与 TICC 最大化，必须优化奥氏体稳定性，使其在裂纹周围局部诱发马氏体相变，同时避免在试样的无裂纹区域发生此类相变。

#figimg("10.8", [微缺口几何形状的俯视图 (a) 和侧视图 (b)。(c) 各类奥氏体钢的 S–N 图。(d, e) 基于疲劳试验前后维氏硬度归一化的 S–N 图，试验在疲劳极限下进行（Nishikura et al. 2018）。转载自 Int. J. Fatigue, 113, 359 (2018)，经 Elsevier 许可。版权所有 2018，Elsevier。], "/figures/fig_10_8.png", width: 95%)

#figimg("10.9", [(a) SEM 图像和 (b) Fe–19Cr–8Ni–0.05C 钢在 300 MPa（疲劳极限）下疲劳试验 4.0 × 10⁷ 周次后存在疲劳裂纹位置的相图（Nishikura 等，2018）。虚线沿裂纹绘制，箭头指示裂纹尖端。转载自 Int. J. Fatigue, 113, 359 (2018)，经 Elsevier 许可，版权所有 2018。], "/figures/fig_10_9.png", width: 63%)

== 10.4 位错平面性：应力屏蔽与 II 型裂纹扩展

位错平面性是控制长程应力场的最本质特征之一，通过降低层错能以及短程有序的存在而得到增强，从而提高加工硬化能力。因此，只要不发生脆性开裂，位错平面性的增强就会改善拉伸性能；然而，在疲劳条件下，位错平面性对裂纹扩展既有有利的一面，也有不利的一面，这源于试样表面与内部的行为差异。

作为一个具体例子，图 10.10 展示了化学成分为 Fe–25Cr–1 N 的高氮奥氏体钢的情形，由于 Cr–N 耦合作用，该钢呈现出高度平面化的位错阵列。如图 10.10（a）和（b）所示，高氮钢的疲劳极限显著高于不含间隙原子的 Fe–Cr–Ni 奥氏体不锈钢，尽管令人惊讶的是，该钢在小裂纹扩展抗力方面具有更大的潜力。事实上，即使在高于疲劳极限的应力幅下，主裂纹的扩展也会暂时停止；然而，主裂纹尖端表面次裂纹的萌生以及随后的合并会重新启动主裂纹的扩展。因此，表面次裂纹萌生的容易程度会恶化

#figimg("10.10", [Fe–25Cr–1 N 奥氏体钢的 S–N 图 (a)，以及基于抗拉强度的归一化图 (b)（Habib 等，2017）。在 310 MPa 下疲劳试验至 $2 times 10^7$ 周次后，显示裂纹尖端微观组织的 ECC 图像 (c)。进一步加载至 330 MPa 后，显示特定滑移面上位错增殖的 ECC 图像 (d) 及其放大图 (e)（Habib 等，2019a）。“转载自 Int. J. Fatigue, 104, 158 (2017)，版权 2017，经 Elsevier 许可；以及 Mater. Charact., 109, 930 (2019)，出版中，版权 2019，经 Elsevier 许可”], "/figures/fig_10_10.png", width: 91%)

应力幅（MPa）

应力幅值/抗拉强度之比决定了材料抵抗疲劳裂纹扩展的能力，这归因于滑移的局域化。在高氮钢中，位错运动在原子尺度上被限制在特定的滑移面上，如图 10.10（d）和（e）所示。由于试样表面基本处于平面应力状态，拉伸加载过程中近表面的高度平面滑移会通过位错向表面发射而引起局域化的面外塑性变形。这种局域化的面外变形形成表面浮雕，而表面浮雕充当应力集中部位，在卸载/压缩过程中又引发另一种由平面滑移驱动的、具有相反位错符号的面外滑移变形。这一过程的反复进行导致位错偶极子的形成和驻留滑移带，从而促进疲劳裂纹的萌生及相关的裂纹扩展。然而，当试样内部存在位错平面阵列时，位错运动会在诸如洛默–科特雷尔不动位错等障碍处停止，从而产生强烈的堆积应力（图 10.11(a)）。这种堆积应力阻止了拉伸加载过程中在同一滑移面上的进一步位错运动，如图 10.11(b)–(d) 所示，其效果已被认为能够抑制沿滑移面的裂纹扩展（Awatani 等，1979）。随后，在卸载/压缩过程中，堆积应力使位错及相关层错发生可逆运动（参见图 10.12），这同样增强了对裂纹扩展的抵抗力。此外，位错堆积应力可以屏蔽裂纹尖端的拉伸应力，从而抑制裂纹张开；特别是，I 型裂纹扩展也因位错平面度的提高而受到阻止。因此，若能抑制表面裂纹的萌生，位错平面性的增强便具有显著潜力，可提升高氮含量奥氏体钢抵抗小裂纹扩展的能力。

#figimg("10.11", [加载过程中距裂纹尖端稍远处、图 10.10(c) 中所圈区域的 ECC 图像，载荷分别为 (a) 0、(b) 285、(c) 310 和 (d) 330 MPa。(a) 中的白色箭头指示多个滑移相互交割的位置（Habib et al. 2019a）。转载自 Mater. Charact., 158, 109,930 (2019)，经 Elsevier 许可，版权所有 2019。], "/figures/fig_10_11.png", width: 95%)

#figimg("10.12", [图 10.10 和图 10.11 原位实验 1 个循环后循环加载过程中的 ECC 图像：(a) 第 2 个循环，(b) 第 5 个循环，(c) 第 10 个循环。(a1)、(b1) 和 (c1) 分别为 (a)、(b) 和 (c) 中黄线所框区域的放大图像（Habib et al. 2019a）。“转载自 Mater. Charact., 158, 109,930 (2019)，经 Elsevier 许可。版权所有 2019，Elsevier”], "/figures/fig_10_12.png", width: 95%)

与此类似，最近备受关注的等原子比 Fe–Cr–Ni–Mn–Co 高熵合金也表现出相似的行为（Suzuki 等，2018）。据报道，高熵合金具有较低的层错能（30 ± 5 mJ/m²（Okamoto 等，2016））和短程有序（Ding 等，2018），因而在疲劳试样中产生高度平面化的滑移。相应地，一旦小裂纹扩展停止，它便会通过裂纹合并而重新启动（Suzuki 等，2018），这与在高氮钢中发现的特征相同。如前所述，降低层错能对于改善拉伸性能至关重要，而短程有序有望用于高氮钢和高熵合金等下一代高强度合金。因此，控制位错的平面性及其相关的表面次生裂纹萌生，是实现高抗拉强度合金疲劳裂纹扩展抗力大幅提升的关键。

== 10.5 溶质原子对裂纹尖端塑性的动力学效应

=== 10.5.1 应变时效硬化

裂纹尖端处应变时效硬化现象已被认识到能够提高疲劳裂纹的不扩展极限。例如，铝合金中的溶质 Mg（镁）（Shikama 等，2012；Zeng 等，2012；Takahashi 等，2015）和钢中的溶质碳（Li 等，2016，2017b，2018；Kishida 等，2018）均可诱发应变时效，二者均显著改善了小裂纹扩展的 $Delta "K"_("th")$。图 10.13 给出了钢中碳对 $Delta "K"_("th")$ 影响的一个实例。动态应变时效的发生可通过拉伸应力–应变响应加以确认。不含溶质碳的间隙自由（IF）钢，无论应变率如何，均表现出光滑的应力–应变曲线（图 10.13(a)）。相反，Fe–0.017C 钢中所有碳均以溶质形式存在，表现出锯齿流动，尤其在低应变率下更为明显（图 10.13(b)）。锯齿流动的出现是动态应变时效对应力–应变响应有贡献的证据。锯齿状流动的程度随固溶碳含量从 0.002 质量% 增加到 0.017 质量% 而增大（Li 等，2017b）。相应地，如图 10.13(c) 所示，$"K"_"th"$ 随固溶碳浓度的增加而增大。为解释图 10.13(a) 所示的细节，本文引入 Murakami 提出的硬度与 $"K"_"th"$ 之间的经验关系（Murakami，2019）。

#figimg("10.13", [(a) IF 钢和 (b) Fe-0.017C 钢的名义应力–应变曲线。(c) $"K"_("th")$ 与维氏硬度的关系图（Li 等，2017b）。(c) 中的虚线表示采用 Murakami 公式预测值的 10% 误差范围。转载自 Int. J. Fatigue, 98, 101 (2017)，经 Elsevier 许可，版权所有 2017。], "/figures/fig_10_13.png", width: 94%)

#eqn("10.1")[$ "K"_"th" = 3.3 times 10^(-3) ( "HV" + 120 ) sqrt("area")^(1/3) $]

其中 $"HV"$ 为维氏硬度，$sqrt("text"("area"))$ 为初始缺陷（如预裂纹或夹杂物）投影面积的平方根。Murakami 公式的有效性已在具有不同初始缺口几何形状的碳钢的 $Delta "K"_("text"("th"))$ 预测中得到验证，预测误差被确定在 10% 以内（Li 等，2016；Murakami，2019）。图 10.13(c) 中的实线和虚线分别表示预测值及其 10% 误差范围。IF 钢的实测 $Delta "K"_("text"("th"))$ 位于图 10.13(c) 所示的 ± 10% 误差带内，而四种不同碳含量的 Fe–C 钢则表现出高于预测值 + 10% 的 $Delta "K"_("text"("th"))$。此外，预测值与实测值之间的差异随碳含量的增加而增大。这些事实表明，由溶质碳引起的动态应变时效尤其发生在塑性区内，从而提高了疲劳试验过程中的裂纹尖端硬度。因此，溶质碳的存在使得材料行为超越了传统已知的硬度–$Delta "K"_("text"("th"))$ 关系。

== 10.5.2 间隙–置换（i–s）交互作用的影响

利用应变时效硬化效应时的一个棘手问题，是溶质在室温下扩散率的限制。例如，普通奥氏体钢即使在固溶状态下含有碳或氮，也不会表现出动态应变时效硬化，因为它们的扩散率不足以支持微米尺度的原子运动。这一问题可以通过利用间隙原子–置换原子（i–s）之间的吸引相互作用来解决。正如 10.4 节所介绍的，Cr–N 相互作用增强了位错的平面性，而另一种 i–s 相互作用，即 Mn–C，则有助于奥氏体钢在室温下的应变时效硬化（Koyama 等，2018a）。图 10.14(a) 显示了 Fe–23Mn–0.5C 和 Fe–30Mn–3Si–3Al 奥氏体钢的 S–N 图。尽管只有 Fe–23Mn–0.5C 钢即使在室温下也表现出动态应变时效硬化，但这两类钢都表现出形变孪晶和位错滑移。Fe–30Mn–3Si–3Al 不表现出非扩展疲劳裂纹，而 Fe–23Mn–0.5C 则明显表现出非扩展疲劳裂纹，如图 10.14（b–d）所示；也就是说，Mn–C 耦合通过触发动态应变时效硬化提高了疲劳裂纹非扩展的极限。评估 Fe–23Mn–0.5C 钢的 $"K"_"th"$ 可知，其疲劳裂纹的非扩展极限高于高氮奥氏体钢。根据 ECCI 表征（图 10.15（d、e）），在非扩展疲劳裂纹尖端确认了高位错密度。高位错密度提高了裂纹尖端硬度，从而提高了疲劳裂纹的非扩展极限。因此，利用 i–s 吸引相互作用实现应变时效硬化，可作为开发高抗高周疲劳材料的一种新合金设计策略。

#figimg("10.14", [(a) 光滑试样的应力幅–疲劳寿命图。(b) 0 周次、(c) $1 times 10^7$ 周次和 (d) $3 times 10^7$ 周次时 Fe–23Mn–0.5C 中小裂纹不扩展的复型图像（Koyama et al. 2017b）。“转载自 Int. J. Fatigue, 94, 1 (2017)，版权 2016，经 Elsevier 许可。”], "/figures/fig_10_14.png", width: 75%)

#figimg("10.15", [微缺口几何形状 (a、b) 以及 (c) 使用 $120 + "HV"$ 归一化后的关联 $"K"_"th"$ 数据。(d) 非扩展裂纹尖端显微组织及 (e) 其在 Fe–23Mn–0.5C 中的放大图 (Habib et al. 2019b)。“转载自 Metall. Mater. Trans. A, 50A, 426 (2019)，经 The Minerals, Metals & Materials Society and ASM International 许可。版权 2018”], "/figures/fig_10_15.png", width: 94%)

== 10.6 微观结构硬度不均匀性的影响：不连续裂纹尖端塑性

基于力学–冶金学机理策略的最后一个示例是利用微观结构硬度异质性。一般而言，引入软质部分被推测会降低对疲劳裂纹扩展的阻力；然而，在受控情况下，软质部分由于 PICC 的增强反而能够提高对疲劳裂纹扩展的阻力（Li 等，2017a），其示例如图 10.16 所示。图 10.16(a) 显示了热轧 Fe–30Mn–3Si–3Al 钢的 RD-IPF 图。由于热轧过程中的再结晶，晶粒尺寸分布呈现不均匀性。此外，塑性工程应力（MPa）

#figimg("10.16", [热轧态 Fe–30Mn–3Si–3Al 钢的 RD-IPF 图 (a) 与 GROD 图 (b)。热轧温度为 1,273 K。热轧态与固溶处理态 Fe–30Mn–3Si–3Al 钢的工程应力–应变图 (c) 及应力幅–失效循环次数图 (d)（Koyama et al. 2018b）。“转载自 Int. J. Fatigue, 108, 18 (2018)，经 Elsevier 许可。版权所有 2017，Elsevier”], "/figures/fig_10_16.png", width: 93%)

塑性变形的程度同样是不均匀的（图 10.16(b)）。部分细晶与高位错密度提高了屈服强度和抗拉强度，如图 10.16(c) 所示。抗拉强度的提高使疲劳极限增大（图 10.16(d)）；然而，热轧态钢与固溶处理态钢分别以其抗拉强度归一化后的疲劳极限为 0.36 和 0.32。此外，热轧态钢出现了非扩展疲劳裂纹，而固溶处理态钢则没有。非扩展疲劳裂纹的图像如图 10.17(a) 所示，该裂纹位于晶粒内部（图 10.17(b)）。为进一步表征该裂纹，对试样表面进行了轻微机械抛光，如图 10.17(c) 和 (d) 所示，并利用 EBSD 对裂纹尖端周围的同一区域进行了分析（图 10.17(e, f)）。如图 10.17(d) 所示，裂纹尖端在晶粒内部被观察到，且裂纹从高度畸变区域向畸变程度较低的区域扩展，如图 10.17(f) 所示。换言之，裂纹从软区向硬区扩展，并停止在晶粒内部。如图 10.17(d) 所示，裂纹尖端位于晶粒内部，且裂纹从高畸变区向低畸变区扩展，如图 10.17(f) 所示。换言之，裂纹从软区向硬区扩展，并最终停止于晶粒内部。根据采用 Dugdale 模型进行的力学模拟，软区与硬区界面处的塑性失配可以增强 PICC（裂纹尖端塑性诱导收缩）效应（Li 等，2017a），从而有助于疲劳裂纹的不扩展。因此，即使宏观硬度或抗拉强度相同，对微观组织硬度非均匀性的调控仍可提高疲劳裂纹扩展的抗力。

#figimg("10.17", [(a) 复型图像及 (b) 化学腐蚀表面的对应光学显微照片，显示热轧态 Fe–30Mn–3Si–3Al 钢中的非扩展裂纹。(c) 轻微机械抛光后疲劳裂纹的概览。(d) 放大的 SEM 图像，以及对应的 (e) RD-IPF 图和 (f) GROD 图（Koyama et al. 2018b）。“转载自 Int. J. Fatigue, 108, 18 (2018)，经 Elsevier 许可。版权所有 2017，Elsevier”], "/figures/fig_10_17.png", width: 95%)

== 10.7 小结

本章介绍了基于力学–冶金机制的策略，从裂纹尖端塑性角度提升抗裂纹扩展能力。图 10.18 以示意图形式总结了可增强小裂纹扩展抗力的因素。尽管各因素此前是分别介绍的，但这些因素之间会相互作用。例如，使裂纹尖端区域硬化的因素必然会影响裂纹尾迹变形的行为。因此，迄今为止，小裂纹扩展的预测一直被认为是一个难题。然而，多种机制的耦合可以通过协同效应实现意想不到的抗疲劳性能。事实上，我们已成功在钢中通过激活多种机制呈现出优异的抗疲劳性能（Koyama 等，2017c）。我们相信，在基于力学–冶金机制的微观组织设计方面，抗疲劳材料开发仍存在广阔的前沿空间。

#figimg("10.18", [导致所呈现因素受疲劳裂纹扩展影响的原因], "/figures/fig_10_18.png", width: 75%)

此外，关于小裂纹扩展仍存在一些不确定的问题。与损伤（晶格缺陷）累积相关的 II 型裂纹扩展仍是一个未知问题，但在包括钢和钛合金在内的多种金属中已频繁观察到（Habib 等，2017；Maenosono 等，2018，2019；Mizumachi 等，2019）。II 型裂纹扩展的难易程度会影响裂纹粗糙度（裂纹扩展路径）和不连续裂纹扩展，并严重干扰疲劳裂纹扩展的力学规律。溶质原子的动力学效应也仍包含许多不确定性，这些不确定性会影响疲劳抗力的温度依赖性和频率依赖性。事实上，由于用于氢相关基础设施的金属中出现了氢加速疲劳裂纹扩展，此类动力学效应的重要性近来有所增加（Murakami 和 Matsuoka，2010；Onishi 等，2016）。II 型裂纹扩展和溶质动力学效应的问题显然是一个力学–冶金学问题，有望通过机械工程师和冶金学家的合作来解决。

致谢

本工作得到了日本文部科学省（MEXT）结构材料元素战略计划（ESISM：JPMXP[PHONE]）以及日本学术振兴会（JSPS）科研费（JP16H06365；JP20H02457）的资助。

== 参考文献

#refitem([1], [Awatani J, Katagiri K, Koyanagi K (1979) A study on the effect of stacking fault energy on fatigue crack propagation as deduced from dislocation patterns. Metall Trans A 10:503–507])

#refitem([2], [Chowdhury P, Sehitoglu H (2016) Mechanisms of fatigue crack growth–A critical digest of theoretical developments. Fatigue Fract Eng Mater Struct 39:652–674])

#refitem([3], [Ding J, Yu Q, Asta M, Ritchie RO (2018) Tunable stacking fault energies by tailoring local chemical order in CrCoNi medium-entropy alloys. Proc Natl Acad Sci USA 115:8919–8924])

#refitem([4], [Fukumura N, Suzuki T, Hamada S, Tsuzaki K, Noguchi H (2015) Mechanical examination of crack length dependency and material dependency on threshold stress intensity factor range with Dugdale model. Eng Fract Mech 135:168–186])

#refitem([5], [Fukumura N, Li B, Koyama M, Suzuki T, Hamada S, Tsuzaki K et al (2017) Material property controlling non-propagating fatigue crack length of mechanically and physically short-crack based on Dugdale-model analysis. Theor Appl Fract Mech 90:193–202])

#refitem([6], [Gangloff RP (1985) Crack size effects on the chemical driving force for aqueous corrosion fatigue. Metall Trans A 16:953])

#refitem([7], [Goto M (1994) Statistical investigation of the behaviour of small cracks and fatigue life in carbon steels with different ferrite grain sizes. Fatigue Fract Eng Mater Struct 17:635–649])

#refitem([8], [Habib K, Koyama M, Tsuchiyama T, Noguchi H (2017) Fatigue crack non-propagation assisted by nitrogen-enhanced dislocation planarity in austenitic stainless steels. Int J Fatigue 104:158–170])

#refitem([9], [Habib K, Koyama M, Tsuchiyama T, Noguchi H (2019b) ECCI characterization of dislocation structures at a non-propagating fatigue crack tip: Toward understanding the effects of Mn-C and Cr-N couples on crack growth resistance. Metall Mater Trans A 50:426–435])

#refitem([10], [Habib K, Koyama M, Tsuchiyama T, Noguchi H (2019) Dislocation motion at a fatigue crack tip in a high-nitrogen steel clariﬁed through in situ electron channeling contrast imaging. Mater Charact 158:109930])

#refitem([11], [Hironobu N, Masahiro G, Norio K (1992) A small-crack growth law and its related phenomena. Eng Fract Mech 41:499–513])

#refitem([12], [Huang X, Hansen N, Tsuji N (2006) Hardening by annealing and softening by deformation in nanostructured metals. Science 312:249–251])

#refitem([13], [Ju Y-B, Koyama M, Sawaguchi T, Tsuzaki K, Noguchi H (2016) In situ microscopic observations of low-cycle fatigue-crack propagation in high-Mn austenitic alloys with deformation-induced ε-martensitic transformation. Acta Mater 112:326–336])

#refitem([14], [Ju Y-B, Koyama M, Sawaguchi T, Tsuzaki K, Noguchi H (2017) Effects of ε-martensitic transformation on crack tip deformation, plastic damage accumulation, and slip plane cracking associated with low-cycle fatigue crack growth. Int J Fatigue 103:533–545])

#refitem([15], [Kishida K, Koyama M, Yoshimura N, Sakurada E, Yokoi T, Ushioda K et al (2018) Effect of Si on temperature dependence of non-propagation limit of small fatigue crack in a Fe-C alloy. Procedia Struct Integr 13:1032–1036])

#refitem([16], [Koyama M, Li H, Hamano Y, Sawaguchi T, Tsuzaki K, Noguchi H (2017a) Mechanical-probabilistic evaluation of size effect of fatigue life using data obtained from single smooth specimen: An example using Fe-30Mn-4Si-2Al seismic damper alloy. Eng Fail Anal 72:34–47])

#refitem([17], [Koyama M, Yamamura Y, Che R, Sawaguchi T, Tsuzaki K, Noguchi H (2017b) Comparative study on small fatigue crack propagation between Fe-30Mn-3Si-3Al and Fe-23Mn-0.5C twinninginduced plasticity steels: Aspects of non-propagation of small fatigue cracks. Int J Fatigue 94:1–5])

#refitem([18], [Koyama M, Zhang Z, Wang M, Ponge D, Raabe D, Tsuzaki K et al (2017c) Bone-like crack resistance in hierarchical metastable nanolaminate steels. Science 355:1055–1057])

#refitem([19], [Koyama M, Sawaguchi T, Tsuzaki K (2018a) Overview of dynamic strain aging and associated phenomena in Fe–Mn–C austenitic steels. ISIJ Int 58:1383–1395])

#refitem([20], [Koyama M, Yamamura Y, Sawaguchi T, Tsuzaki K, Noguchi H (2018b) Microstructural hardness heterogeneity triggers fatigue crack non-propagation in as-hot-rolled Fe-30Mn-3Si-3Al twinninginduced plasticity steel. Int J Fatigue 108:18–24])

#refitem([21], [Lankford J (1982) The growth of small fatigue cracks in 7075–T6 aluminum. Fatigue Fract Eng Mater Struct 5:233–248])

#refitem([22], [Li H, Koyama M, Sawaguchi T, Tsuzaki K, Noguchi H (2015) Importance of crack-propagationinduced ε-martensite in strain-controlled low-cycle fatigue of high-Mn austenitic steel. Philos Mag Lett 95:303–311])

#refitem([23], [Li B, Koyama M, Sakurada E, Yoshimura N, Ushioda K, Noguchi H (2016) Potential resistance to transgranular fatigue crack growth of Fe–C alloy with a supersaturated carbon clariﬁed through FIB micro-notching technique. Int J Fatigue 87:1–5])

#refitem([24], [Li B, Koyama M, Hamada S, Noguchi H (2017a) Threshold stress intensity factor range of a mechanically-long and microstructually-short crack perpendicular to an interface with plastic mismatch. Eng Fract Mech 182:287–302])

#refitem([25], [Li B, Koyama M, Sakurada E, Yoshimura N, Ushioda K, Noguchi H (2017b) Underlying interstitial carbon concentration dependence of transgranular fatigue crack resistance in Fe-C ferritic steels: The kinetic effect viewpoint. Int J Fatigue 98:101–110])

#refitem([26], [Li B, Koyama M, Sakurada E, Yoshimura N, Ushioda K, Noguchi H (2018) Temperature dependence of transgranular fatigue crack resistance in interstitial-free steel and Fe-C steels with supersaturated carbon: Effects of dynamic strain aging and dynamic precipitation. Int J Fatigue 110:1–9])

#refitem([27], [Lin X, Koyama M, Gao S, Tsuji N, Tsuzaki K, Noguchi H (2019) Resistance to mechanically small fatigue crack growth in ultraﬁne grained interstitial-free steel fabricated by accumulative roll-bonding. Int J Fatigue 118:117–125])

#refitem([28], [Maenosono A, Koyama M, Tanaka Y, Ri S, Wang Q, Noguchi H (2018) Crystallographic orientationdependent growth mode of microstructurally fatigue small crack in a laminated Ti–6Al–4V alloy. Procedia Struct Integr 13:694–699])

#refitem([29], [Maenosono A, Koyama M, Tanaka Y, Ri S, Wang Q, Noguchi H (2019) Crystallographic selection rule for the propagation mode of microstructurally small fatigue crack in a laminated Ti-6Al-4V alloy: Roles of basal and pyramidal slips. Int J Fatigue 128:105200])

#refitem([30], [Mayer HR, Stanzl-Tschegg SE, Sawaki Y, Hühner M, Hornbogen E (1995) Inﬂuence of transformation-induced crack closure on slow fatigue crack growth udner variable amplitude loding. Fatigue Fract Eng Mater Struct 18:935–948])

#refitem([31], [Mei Z, Morris JW (1991) Analysis of transformation-induced crack closure. Eng Fract Mech 39:569–573])

#refitem([32], [Mizumachi S, Koyama M, Fukushima Y, Tsuzaki K (2019) Growth behavior of a mechanically long fatigue crack in an FeCrNiMnCo high entropy alloy: A comparison with an austenitic stainless steel. Tetsu-to-Hagane 105:215–221])

#refitem([33], [Murakami Y (2019) Metal fatigue: Effects of small defects and nonmetallic inclusions. Academic Press, Cambridge, USA])

#refitem([34], [Murakami Y, Matsuoka S (2010) Effect of hydrogen on fatigue crack growth of metals. Eng Fract Mech 77:1926–1940])

#refitem([35], [Niendorf T, Rubitschek F, Maier HJ, Canadinc D, Karaman I (2010) On the fatigue crack growth– microstructure relationship in ultraﬁne-grained interstitial-free steel. J Mater Sci 45:4813–4821])

#refitem([36], [Nikulin I, Sawaguchi T, Tsuzaki K (2013) Effect of alloying composition on low-cycle fatigue properties and microstructure of Fe–30Mn–(6–x)Si–xAl TRIP/TWIP alloys. Mater Sci Eng: A 587:192–200])

#refitem([37], [Nishikura Y, Koyama M, Yamamura Y, Ogawa T, Tsuzaki K, Noguchi H (2018) Non-propagating fatigue cracks in austenitic steels with a micro-notch: Effects of dynamic strain aging, martensitic transformation, and microstructural hardness heterogeneity. Int J Fatigue 113:359–366])

#refitem([38], [Ogawa T, Koyama M, Tasan CC, Tsuzaki K, Noguchi H (2017) Effects of martensitic transformability and dynamic strain age hardenability on plasticity in metastable austenitic steels containing carbon. J Mater Sci 52:7868–7882])

#refitem([39], [Ogawa T, Koyama M, Nishikura Y, Tsuzaki K, Noguchi H (2018) Fatigue behavior of Fe-Cr-Nibased metastable austenitic steels with an identical tensile strength and different solute carbon contents. ISIJ Int 58:1910–1919])

#refitem([40], [Okamoto NL, Fujimoto S, Kambara Y, Kawamura M, Chen ZMT, Matsunoshita H et al (2016) Size effect, critical resolved shear stress, stacking fault energy, and solid solution strengthening in the CrMnFeCoNi high-entropy alloy. Sci Rep 6:35863])

#refitem([41], [Omura T, Koyama M, Hamano Y, Tsuzaki K, Noguchi H (2017) Generalized evaluation method for determining transition crack length for microstructurally small to microstructurally large fatigue crack growth: Experimental deﬁnition, facilitation, and validation. Int J Fatigue 95:38–44])

#refitem([42], [Onishi Y, Koyama M, Sasaki D, Noguchi H (2016) Characteristic fatigue crack growth behavior of low carbon steel under low-pressure hydrogen gas atmosphere in an ultra-low frequency. ISIJ Int 56:855–860])

#refitem([43], [Ritchie RO, Lankford J (1986) Small fatigue cracks: A statement of the problem and potential solutions. Mater Sci Eng 84:11–16])

#refitem([44], [Sawaguchi T, Bujoreanu L-G, Kikuchi T, Ogawa K, Koyama M, Murakami M (2008) Mechanism of reversible transformation-induced plasticity of Fe–Mn–Si shape memory alloys. Scr Mater 59:826–829])

#refitem([45], [Sawaguchi T, Nikulin I, Ogawa K, Sekido K, Takamori S, Maruyama T et al (2015) Designing Fe–Mn–Si alloys with improved low-cycle fatigue lives. Scr Mater 99:49–52])

#refitem([46], [Shikama T, Takahashi Y, Zeng L, Yoshihara S, Aiura T, Higashida K et al (2012) Distinct fatigue crack propagation limit of new precipitation-hardened aluminium alloy. Scr Mater 67:49–52])

#refitem([47], [Suresh S, Ritchie RO (1982) A geometric model for fatigue crack closure induced by fracture surface roughness. Metall Trans A 13:1627–1631])

#refitem([48], [Suresh S, Ritchie RO (1984) Propagation of short fatigue cracks. Int Metals Rev 29:445–475])

#refitem([49], [Suzuki K, Koyama M, Noguchi H (2018) Small fatigue crack growth in a high entropy alloy. Procedia Struct Integr 13:1065–1070])

#refitem([50], [Takahashi Y, Shikama T, Nakamichi R, Kawata Y, Kasagi N, Nishioka H et al (2015) Effect of additional magnesium on mechanical and high-cycle fatigue properties of 6061–T6 alloy. Mater Sci Eng: A 641:263–273])

#refitem([51], [Tanaka K, Nakai Y, Yamashita M (1981) Fatigue growth threshold of small cracks. Int J Fract 17:519–533])

#refitem([52], [Tsuji N, Ito Y, Saito Y, Minamino Y (2002) Strength and ductility of ultraﬁne grained aluminum and iron produced by ARB and annealing. Scr Mater 47:893–899])

#refitem([53], [Zeng L, Shikama T, Takahashi Y, Yoshihara S, Aiura T, Noguchi H (2012) Fatigue limit of new precipitation-hardened aluminium alloy with distinct fatigue crack propagation limit. Int J Fatigue 44:32–40])

#refitem([54], [Zhang Z, Koyama M, Wang M, Tasan CC, Noguchi H (2019) Fatigue resistance of laminated and non-laminated TRIP-maraging steels: Crack roughness vs. tensile strength. Metall Mater Trans A 50:1142–1145])
