#import "../template.typ": *

= 第 21 章　利用人体头部拓扑分析通用快速多极子方法（FMM）的性能

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Dung Ngoc Pham]]

== 1　引言

最近，提出了一种准静态边界元法（BEM）解决方案\[1\]，该解决方案结合了边界元法\[2,3,4\]的伴随双层公式，利用边界处的表面电荷、具有精确近场积分的零阶（分段常数）基函数和FMM加速器\[5,6,7\]。这种方法不需要显式形成 BEM 矩阵；M 次迭代的迭代解决方案需要 O (MN) 次运算。快速多极子方法可将通过边界元法 (BEM) 计算的数值迭代解的矩阵向量积的计算速度提高多个数量级。过去，它被成功应用于模拟高频电磁 \[8, 9\] 和声学 \[10, 11, 12\] 散射问题。它还被应用于经颅磁刺激（TMS）建模，与标准边界元法和各种阶的有限元法相比，它在高分辨率头部模型中表现出快速的计算速度和卓越的精度\[1,13,14\]。FMM 在此类数值建模方案中的使用迅速增加，需要对 FMM 在各种场景中的性能进行准确、彻底的研究。

本研究的目标是对快速多极方法或 FMM 的性能（速度和内存消耗）进行基准测试 \[5, 6\]。在这里，我们将使用已建立的头部集合及其重心精炼版本来对 Z. Gimbutas 和 L. Greengard \[7\] 提供并在 \[1, 12\] 中使用的 FMM 库进行分析。这种分析意味着在不同频率（包括静态情况）下针对所有头部几何形状运行 FMM，并对各个结果求平均值。一个 FMM 运行时本质上对应于迭代 BEM-FMM 解决方案的一个迭代步骤 \[1, 12\]。因此，如果迭代次数大致已知或可以先验估计，则本研究中报告的数据可用于估计相当通用的 BEM-FMM 算法的性能。

== 2　材料与方法

=== 2.1　2017年FMM库

核心FMM算法取自Gimbutas和Greengard提供的FMM库\[7\]。从 GitHub 数据库下载最新版本，最后更新于 2017 年 11 月 8 日，用于本研究。我们特别关注函数 fmm3d，它用于求解大量目标点的拉普拉斯和亥姆霍兹方程。该函数的已编译 MEX 版本（即 fmm3d.mexw64 和 fmm3d.mexw64，分别用于 Windows 和 Linux 中的 MATLAB 兼容性）用于 MATLAB 环境中的所有 FMM 计算。根据是否需要拉普拉斯方程或亥姆霍兹方程的解，使用包装函数 lfmm3dpart 或 hfmm3dpart（均在 FMM 库中提供）。调用 hfmm3dpart 来计算亥姆霍兹方程的示例 MATLAB 命令如下所示：

#glist(
  [\[U\]=hfmm3dpart(iprec,k,nsource,源,ifcharge,charge,ifdipole,dipstr,dipvec,ifpot,iffld,ntarget,target,ifpottarg,iffldtarg)])

上述命令中，输入参数如下：

#glist(
  [iprec：FMM 的精度标志],
  [k：波数（亥姆霍兹参数）],
  [nsource：源点数量],
  [来源：来源地点],
  [ifcharge：充电标志],
  [费用：费用值],
  [ifdipole: 偶极子标志],
  [Dipstr：偶极子幅度],
  [divvec：偶极子方向],
  [ifpot：潜在标志],
  [iffld：归档标志],
  [ntarget：目标数量],
  [目标：目标地点],
  [ifpottarg：目标电位标志],
  [iffldtarg：目标字段标志])

输出参数是包含以下字段的结构体 U：

#glist(
  [U.pot：源位置的计算电势],
  [U.fld：源位置的字段],
  [U.pottarg：目标位置的潜力],
  [U.fldtarg：目标位置处的字段])

以类似的方式，调用 lfmm3dpart 来计算拉普拉斯方程的示例 MATLAB 命令如下所示：

#glist(
  [\[U\] = lfmm3dpart（iprec，nsource，源，ifcharge，charge，ifdipole，dipstr，dipvec，ifpot，iffld，ntarget，目标，ifpottarg，iffldtarg）])

其中输入和输出变量与 hfmm3dpart 类似，只是 lfmm3dpart 没有波数 k。还对由 Flatiron Institute \[15\] 开发的更新的 FMM 库进行了研究，并与 Gimbutas 和 Greengard \[7\] 提供的库进行了比较。

=== 2.2　CAD人体头部模型

每个 CAD 人体头部模型 \[8\] 都有七个对象：皮肤、颅骨、脑脊液、GM、小脑、WM 和脑室头部室。这些模型具有“洋葱”拓扑：灰质壳是白质、心室和小脑物体的容器；脑脊液壳包含灰质壳；颅骨壳包含脑脊液壳；最后，皮肤或头皮壳包含颅骨壳。这些模型平均有 866,000 个三角面，平均三角形质量为 0.25。平均边缘长度为 1.48 毫米，平均表面网格密度或分辨率为每毫米 0.57 点#super[2]。这种头部模型的示例图像如图 1 所示。通过对原始 CAD 模型进行一次细分迭代获得约 3,464,000 个面的更精细网格，还可以对时序和硬件资源的缩放进行更深入的检查。

#figimg("1", [FMM 软件测试中使用的大脑模型样本的区室。（图片改编自 Htet 等人 \[8\]）], "figures/ch21_fig1.jpg", width: 84%)

=== 2.3　硬件信息

Windows服务器：

#glist(
  [2 个 CPU：Intel(R) Xeon(R) CPU E5–2683 v4，2.10GHz，16 核，32 个逻辑处理器],
  [物理内存 (RAM)：256 GB],
  [操作系统：Microsoft Windows Server 2008 R2 企业版])

Linux服务器：

#glist(
  [2 个 CPU：Intel(R) Xeon(R) CPU E5–2690 0，2.90GHz，64 位],
  [物理内存 (RAM)：192 GB],
  [操作系统：Red Hat Enterprise Linux Server 版本 7.5 (Maipo)])

=== 2.4　电荷组装

对于 16 个 CAD 模型中的每一个，一组单极电荷分布在三角形网格的表面上，以便在每个三角形中心分配一个随机大小为 q 的电荷。每个三角形质心处产生的电势（不包括局部电荷的自身贡献）由下式给出：

#eq("1", $ phi (bold(r)) = sum_i frac(1, 4 pi epsilon_0) q / lr(|bold(r) - bold(r)_i|) e^(- j k lr(|bold(r) - bold(r)_i|)) $)

其中 ε #sub[0] 是真空介电常数，q 是源的电荷，k 是波数，r 是寻找电势的目标位置，r #sub[i] 是源位置。所得电场由下式给出：

#eq("2", $ bold(E) (bold(r)) = - nabla phi = sum_i + frac(q, 4 pi epsilon_0) (frac(bold(r) - bold(r)_i, lr(|bold(r) - bold(r)_i|)^3) + j k frac(bold(r) - bold(r)_i, lr(|bold(r) - bold(r)_i|)^2)) e^(- j k lr(|bold(r) - bold(r)_i|)) $)

作为 FMM 性能的衡量标准，电势和电场由等式给出。(1) 和 (2) 是在相同的三角形质心处针对所有模型计算的，并且不包括自身贡献。通过函数 hfmm3dpart（在 ka = 0 的情况下为 lfmm3dpart），可以同时获得电势和场。对于每个头部模型，计算都是针对三个精度级别进行的：

#glist(
  [2 位数字（iprec = 0）],
  [3 位数字（iprec = 1）],
  [6 位数字（iprec = 2）])

FMM算法测试的频率范围很广，对应于从0到500变化的ka值。这里，a是模型的x、y和z坐标的最大值。a 的平均值为 107.5754。

== 3　结果

=== 3.1　Windows 平台（FMM 2017）

==== 3.1.1　原始CAD模型

Windows 服务器上 FMM 计算的运行时间（所有 16 个模型的平均值）与 ka 之间的关系如图 2 和 2 所示。2、3 和 4，精度分别为 0（两位数）、1（三位数）和 2（六位数字）。ka 值的离散步长为 50，从 ka = 0 开始，到 ka = 500 结束，在低频域内具有更精细的分辨率，从 0 到 50，其中步长为 2.5。从这些图中的插图中可以看出，其中低频域图被放大，从 ka = 0（拉普拉斯情况）的运行时间到下一个值 ka = 2.5 的运行时间总是急剧跳跃。突变后，FMM 时间在小 ka 域（低频）内以线性方式稳定增加，然后在中和大 ka 处呈指数增长。低 ka 精度为 0 时，时间 ka 依赖性的斜率（图 2）为 (6.04 ± 0.19) × 10 #super[−2]，而精度为 1 时，斜率为 (7.86 ± 0.13) × 10 #super[−2]，精度为 2 时，斜率为 (16.81 ± 1.03) × 10 #super[−2]。从这些数值估计可以得出结论，要求的精度越高，时间-ka斜率就越陡，并且运行时间随着ka的增加而增加。

#figimg("2", [Windows 与 ka 上 MATLAB 平台内的 FMM 运行时（所有 16 个头的平均值）。要求的精度是两位数的精度。拉普拉斯情况平均需要 3.41 秒才能完成，精度为 0（两位数）], "figures/ch21_fig2.svg", width: 84%)

#figimg("3", [Windows 与 ka 上 MATLAB 平台内的 FMM 运行时（所有 16 个头的平均值）。要求的精度是三位数精度。拉普拉斯情况平均需要 9.23 秒才能完成，精度为 1（三位数）], "figures/ch21_fig3.svg", width: 84%)

#figimg("4", [Windows 与 ka 上 MATLAB 平台内的 FMM 运行时（所有 16 个头的平均值）。要求的精度是六位数的精度。拉普拉斯情况平均需要 16.70 秒才能完成，精度为 3（六位数）], "figures/ch21_fig4.svg", width: 84%)

在图 5 中，绘制了所有三种精度选择的 FMM 运行时间。对于拉普拉斯情况（ka = 0），精度为 0 时，完成计算平均需要 3.41 秒。如果需要更高级别的精度，则精度 1 时所需时间会增加到 9.23 秒，精度 2 时会增加到 16.70 秒。然而，这种趋势在亥姆霍兹情况下不会重复，特别是在低频域。如图所示。如图 2 和 5 所示，在小 ka 域中，除了 ka = 0 之外，FMM 最长，精度为 0，是所有精度中最低的。更具体地说，当精度为 0 时，FMM 运行时间从 ka = 2.5 时的平均 62.88 秒增加到 ka = 50 时的平均 65.33 秒（图 1 或图 4）。精度 2 是测试的最高精度，仅花费第二长的时间，ka = 2.5 时为 41.92 s，ka = 50 时上升到 50.77 s。低频域内的计算在精度 1 下最快，因为 ka = 2.5 时只需要 27.73 s 完成计算，ka = 50 时只需要 31.67 s 完成计算。这是相当意外的行为一直持续到 ka = 150，其中精度 2 的 FMM 时间由于其快速指数上升，超过了精度 0 的运行时间。在频率范围的高端，精度 1 运行时间的指数率也高于精度 0（但不高至 2），在 ka = 500 超过精度 0 的运行时间之前开始接近。因此，在 ka 值非常大时，可以观察到更直观的预期趋势，其中精度 1 的运行时间0 最低，随着 ka 的增加，指数上升最慢，其次是精度 1，最后是精度 2 最耗时，指数上升最快。

#figimg("5", [当需要两位数、三位和六位精度时，Windows 上 MATLAB 平台内的平均 FMM 运行时间比较], "figures/ch21_fig5.svg", width: 84%)

==== 3.1.2　一阶网格细分

在图中。在图 6、7 和 8 中，显示了 Windows 服务器上精度分别为 0、1 和 2 的 FMM 运行时，对通过在原始 CAD 模型上完成的重心细分的一次迭代获得的所有 16 个细化网格进行平均。平均网格尺寸增加四倍；现在是 3.464 M 个面。与在原始头部模型上进行计算类似，对于 ka = 0（拉普拉斯情况），精度 0 花费的时间最少，为 10.41 秒，而精度 1 为 41.50 秒，精度 2 为 70.86 秒。与原始头部模型类似，运行时从拉普拉斯情况到亥姆霍兹计算会出现突然跳跃，如图 1 和 2 所示。6、7和8。在低频限制内，FMM运行时间随ka线性增加。要求的精度越高，斜率越陡；当精度为 0 时，低频域 (0–50) 中 ka 的 FMM 时间以 (11.02 ± 1.90) × 10 #super[−2] 线性速率增加，而精度 1 进行计算的 FMM 时间以更高的速率 (21.30 ± 0.61) × 10 #super[−2] 增加，精度 2 计算时间随速率 (39.21 ± 6.75) × 10 #super[−2]。

#figimg("6", [Windows 与 ka 上 MATLAB 平台内精细模型的 FMM 运行时（对所有 16 个头进行平均）。要求的精度是两位数的精度。拉普拉斯情况平均需要 10.41 秒才能完成，精度为 0（两位数）], "figures/ch21_fig6.svg", width: 84%)

#figimg("7", [Windows 与 ka 上 MATLAB 平台内精细模型的 FMM 运行时（对所有 16 个头进行平均）。要求的精度是三位数精度。拉普拉斯情况平均需要 41.50 秒才能完成，精度为 1（三位数）], "figures/ch21_fig7.svg", width: 84%)

#figimg("8", [Windows 与 ka 上 MATLAB 平台内精细模型的 FMM 运行时（对所有 16 个头进行平均）。要求的精度是六位数的精度。拉普拉斯情况平均需要 70.86 秒才能完成，精度为 2（六位数）], "figures/ch21_fig8.svg", width: 84%)

在图 9 中，绘制了应用于具有所有三种精度选择的一阶细化网格的 FMM 的运行时间。同样，在低频域内，精度 0 并不能产生最快的运行时间。如图 9 所示，在 ka = 2.5 时，精度 0（172.62 s）的运行时间基本上与精度 2（173.26 s）相当，并且两者都明显慢于精度 1（127.76 s）。随着 ka 的增加，在三个选项中，精度 0 的运行时间增加速度最慢。因此，当ka = 350时，精度0的FMM运行时间被精度1超越，此后其运行时间最快，精度1次之，精度2占用时间最多。

#figimg("9", [当需要两位数、三位和六位精度时，Windows 上的 MATLAB 中的精炼模型的平均 FMM 运行时间比较], "figures/ch21_fig9.svg", width: 84%)

将 FMM 运行时从平均 N #sub[0] = 866,000 个面的原始 CAD 模型扩展到 N #sub[1] = 3,464,000 个面的一阶细化网格时，理论因子如下：

#eq("3", $ S = frac(N_1 log N_1, N_0 log N_0) = 4.4 $)

在图 10 中，在 ka 的整个测试范围内，精度 0 的时间比始终是三种精度选择中最小的。令人惊讶的是，在大多数情况下，精度 2 的比率小于精度 1 的比率。同样有趣的是，所有三个精度选项都从 ka = 0 开始，缩放因子相对接近理论值（也许精度 0 除外），然后随着 ka 的增加而显着下降。因此，看来频率越高，运行时的缩放效果越好。

#figimg("10", [针对 ka 绘制了精炼模型的 FMM 时间 (Windows) 与原始 CAD 模型的 FMM 时间之间的比率], "figures/ch21_fig10.svg", width: 84%)

=== 3.2　Linux 平台（FMM 2017）

==== 3.2.1　原始CAD模型

Linux 服务器上 FMM 计算的运行时间（所有 16 个模型的平均值）与 ka 之间的关系如图 2 和 2 所示。11、12 和 13，精度分别为 0、1 和 2。图 14 绘制了所有三种精度的运行时间汇总。与在 Windows 平台上进行的相同计算不同，在 Linux 上，精度 0（本研究中测试的最低精度级别）的运行时间花费的时间最少，而精度 1 的计算次之，而精度 2（六位数的最高精度级别）的计算消耗的时间最多。该顺序在 0 到 500 的整个频率范围内保持一致。还值得注意的是，精度为 0 和 1 的运行时间（分别保证两位数和三位数字内的精度）彼此相当，精度 1 的计算时间略长于 0。精度为 2 的 FMM 运行时间需要六位数的精度，需要更长的时间才能完成。然而，这种相当直观的行为并不存在于 Windows 的运行时分析中，这在第 2 节中进行了讨论。3.1.需要注意的是，两台服务器在计算拉普拉斯方程时的比较，Linux 服务器需要 5.14 秒才能完成精度为 0 的计算，而 Windows 服务器只需 3.41 秒。然而，Linux 服务器在精度 1 上速度明显更快，需要 5.33 秒才能完成，而 Windows 平台则需要 9.23 秒。最后，Linux 服务器在精度 2 上稍好一些，为 15.31 秒，而 Windows 需要 16.70 秒。

#figimg("11", [Linux 与 ka 上 MATLAB 平台内的 FMM 运行时（所有 16 个头的平均值）。要求的精度是两位数的精度。拉普拉斯情况平均需要 5.14 秒才能完成，精度为 0（两位数）], "figures/ch21_fig11.svg", width: 84%)

#figimg("12", [Linux 与 ka 上 MATLAB 平台内的 FMM 运行时（所有 16 个头的平均值）。要求的精度是三位数精度。拉普拉斯情况平均需要 5.33 秒才能完成，精度为 1（三位数）], "figures/ch21_fig12.svg", width: 84%)

#figimg("13", [Linux 与 ka 上 MATLAB 平台内的 FMM 运行时（所有 16 个头的平均值）。要求的精度是六位数的精度。拉普拉斯情况平均需要 15.31 秒才能完成，精度为 2（六位数）], "figures/ch21_fig13.svg", width: 62%)

#figimg("14", [当需要两位数、三位和六位精度时，Linux 上的 MATLAB 中的平均 FMM 运行时间比较], "figures/ch21_fig14.svg", width: 84%)

比较在 Linux 和 Windows 两个平台上进行的计算，我们还观察到运行时随着 ka 的变化而变化的主要差异。首先，低频域内的 FMM 计算在 Linux 上通常比在 Windows 上更快，特别是对于中低精度（精度 0 和 1）。特别是，在精度为 0 的情况下，在 Linux 上，hfmm3dpart 平均需要 19.51 秒才能在原始 CAD 模型上求解 ka 在 0-50 范围内的亥姆霍兹方程，而在 Windows 服务器上完成相同任务平均需要 64.03 秒。同样，在 Linux 上，精度为 1 时，低频域的计算只需要 25.59 秒即可完成。Windows 上的计算虽然没有精度为 0 时比 Linux 慢很多，但仍然需要 29.71 秒才能完成。如果需要更高的精度，事实上，Windows 上的运行时间将赶上 Linux，最终 Windows 上的速度将超过。显然，对于精度要求为2（六位数精度）的低频计算，hfmm3dpart只需要45.35秒即可完成计算，而Linux服务器则需要88.88秒才能完成类似任务。

随着频率（或 ka）增加而扩展运行时间是另一个重要指标。对于 Linux 服务器，在 ka 的 0–50 范围内，FMM 运行时间随着精度为 0 的 (16.06 ± 0.31) × 10 #super[−2] 的斜率线性增加。与 Windows 上相同精度的斜率 (6.04 ± 0.19) × 10 #super[−2] （已在第 3.1.1 节中提到）相比，这是一个明显更快的速率。这种比较也适用于精度 1 和 2，因为在 Linux 上，精度为 1 时线性速率为 (26.20 ± 0.07) × 10 #super[−2]，精度为 2 时线性速率为 (50.09 ± 3.81) × 10 #super[−2]。这些值远远低于精度为 1 和 1 时的速率 (7.86 ± 0.13) × 10 #super[−2]。(16.81 ± 1.03) × 10 #super[−2] 在 Windows 上精度为 2。因此，尽管Linux服务器在计算低频亥姆霍兹方程方面比Windows平台表现出优势，但由于Linux上的运行时间随频率增长过快，最终导致其在中高频域被Windows服务器超越。当 ka = 500（本研究中测试的 ka 的最高值）时，Windows 上的运行时间为 834.69 秒（精度为 0）、833.91 秒（精度为 1）和 1090 秒（精度为 2），而在 Linux 上，运行时间分别为 1108 秒、1148 秒和 1526 秒。

==== 3.2.2　一阶网格细分

在图中。图 15、16 和 17 显示了 Linux 服务器上精度分别为 0、1 和 2 的 FMM 运行时，对所有 16 个细化网格（通过在原始 CAD 模型上进行的重心细分的一次迭代获得）进行平均。图 18 绘制了所有三种精度的运行时间摘要。比较 Linux 和 Windows 上针对细化网格所做的 FMM，我们获得的趋势与在原始模型上进行的计算中观察到的趋势基本相似。首先，拉普拉斯计算的比较得到相同的结果：精度为 0 的 Linux 需要 16.41 秒，比 Windows 慢得多，Windows 仅需要 10.41 秒。对于精度 1，Linux 上的时间为 17.7 秒，再次明显优于 Windows 的 41.50 秒，最后，两个平台的精度 2 的运行时间相当，Linux 为 73.29 秒，Windows 为 70.86 秒。

#figimg("15", [Linux 与 ka 上 MATLAB 平台内精细模型的 FMM 运行时（对所有 16 个头进行平均）。要求的精度是两位数的精度。拉普拉斯情况平均需要 16.41 秒才能完成，精度为 0（两位数）], "figures/ch21_fig15.svg", width: 84%)

#figimg("16", [Linux 与 ka 上 MATLAB 平台内精细模型的 FMM 运行时（对所有 16 个头进行平均）。要求的精度是两位数的精度。拉普拉斯情况平均需要 17.7 秒才能完成，精度为 1（三位数）], "figures/ch21_fig16.svg", width: 84%)

#figimg("17", [Linux 与 ka 上 MATLAB 平台内精细模型的 FMM 运行时（对所有 16 个头进行平均）。要求的精度是两位数的精度。拉普拉斯情况平均需要 73.29 秒才能完成，精度为 2（六位数）], "figures/ch21_fig17.svg", width: 84%)

#figimg("18", [当需要两位数、三位和六位精度时，Linux 上的 MATLAB 中的精炼模型的平均 FMM 运行时间比较], "figures/ch21_fig18.svg", width: 62%)

从三个精度选项的运行时间相互比较来看，如图 18 所示，精度 0 花费的时间最少，紧随其后的是精度 1，而精度 2 则耗时更多。同样的行为已经在《Sect》中讨论过。3.2.1 用于在 Linux 上使用原始 CAD 模型完成的计算。然而，正如《Sects》中提到的，对于在 Windows 上进行的计算却不能得出相同的结论。3.1.1 和 3.1.2。

FMM 运行时间随 ka 增加的速率在 Linux 上明显高于 Windows。在低频域内，FMM 时间 ka 依赖性似乎是线性的，Linux 上精度 0 的 FMM 运行时（具有细化网格）的线性率为 (28.90 ± 0.45) × 10 #super[−2]，大大高于 Windows 上相同精度水平的 (11.02 ± 1.9) × 10 #super[−2] 线性率。同样，精度 1 的运行时间在低频范围内以 (53.91 ± 0.90) × 10 #super[−2] 的速率增加，而在窗口上，仅为 (21.30 ± 0.61) × 10 #super[−2]。最后，对于精度 2，在 Linux 上该比率为 (104.5 ± 4.30) × 10 #super[−2]，在 Linux 上为 (39.21 ± 6.75) × 10 #super[−2]。Linux 平台低频域中运行时 ka 依赖关系的这种陡峭斜率通过中高频范围内的快速指数而得以延续，这导致 Linux 服务器在计算高频域中的亥姆霍兹方程时远远不如 Windows。

在图 19 中，绘制了精炼模型的 FMM 时间（在 Linux 上）与原始模型之间的实际比率。与 Windows 的时间比率图（图 10）不同，在这里，我们看到了更预期的趋势；精度 0 的时间比率最低，其次是精度 1，而精度 2 的比率最大，并且这种行为在 ka = 0–500 的整个范围内保持不变。如图 19 所示，除了拉普拉斯情况精度 2 之外，三种精度的比率均低于理论比例因子（见式（3））。随着 ka 的增加，所有三个图都观察到下降趋势。Windows 的类似结果如图 10 所示。

#figimg("19", [针对 ka 绘制了精炼模型的 FMM 时间 (Linux) 与原始 CAD 模型的 FMM 时间之间的比率], "figures/ch21_fig19.svg", width: 84%)

=== 3.3　内存要求

==== 3.3.1　原始CAD模型

在本节中，我们讨论 FMM 消耗的内存。由于可用工具的限制，以及 Windows 不折不扣的内存记录方案，这里仅对 Linux 上进行的计算的内存信息进行概要分析。然而，对于相同的 FMM 任务，两个平台的内存消耗量预计（大约）相同。因此，仍然可以得出有关在 Windows 上执行 FMM 的内存要求的宝贵见解。在图中。在图 20、21 和 22 中，FMM 运行时的峰值物理内存分别用 ka 绘制，精度为 0、1 和 2。在图 23 中，针对所有三种精度选择绘制了内存与 ka 的摘要。从图中可以看出，曲线的总体形状与前面部分中显示的运行时图类似；求解拉普拉斯方程所需的内存突然跳转到亥姆霍兹情况。对于拉普拉斯情况，所有三个精度级别的计算都需要大致相同的内存量（大约 1.2 GB）。在低频域内，记忆-ka 依赖性在较高频率范围内演变成指数增长之前是线性的。

#figimg("20", [Linux 上 MATLAB 中的平均峰值内存消耗相对于 ka 值进行绘制。要求的精度是两位数精度], "figures/ch21_fig20.svg", width: 84%)

#figimg("21", [Linux 上 MATLAB 中的平均峰值内存消耗相对于 ka 值进行绘制。要求的精度为三位数精度], "figures/ch21_fig21.svg", width: 84%)

#figimg("22", [Linux 上 MATLAB 中的平均峰值内存消耗相对于 ka 值进行绘制。要求的精度为六位数精度], "figures/ch21_fig22.svg", width: 84%)

#figimg("23", [当需要两位数、三位和六位精度时，Linux 上的 MATLAB 中的平均峰值内存消耗比较], "figures/ch21_fig23.svg", width: 84%)

也许最令人惊讶的结果是精度 0（最低精度级别）需要最多的内存，尤其是在高频域。如图 23 所示，从非常小的 ka 值开始，精度 0 的计算消耗的内存量最少。然而，其低频范围内的线性速率和高频域中的指数速率都超过了精度 1 和 2，导致精度 0 所需的内存以某种方式超过了所谓的计算要求更高的精度选项。另一方面，精度 1 和 2 的记忆图以更宽松的方式演变，并且在从 0 到 500 的整个 ka 范围内，往往彼此保持接近。

==== 3.3.2　一阶网格细分

在图中。在图 24、25 和 26 中，FMM 运行时（在细化网格上执行）的峰值物理内存分别用 ka 绘制，精度为 0、1 和 2。在图 27 中，针对所有三种精度选择绘制了内存与 ka 的摘要。与在原始网格上完成的 FMM 记录的内存类似，在这里，我们再次观察到消耗最多内存的是精度 0，特别是在高频时（图 28）。

#figimg("24", [针对 Linux 上的精炼模型，MATLAB 中的平均峰值内存消耗相对于 ka 值进行了绘制。要求的精度是两位数精度], "figures/ch21_fig24.svg", width: 84%)

#figimg("25", [针对 Linux 上的精炼模型，MATLAB 中的平均峰值内存消耗相对于 ka 值进行了绘制。要求的精度为三位数精度], "figures/ch21_fig25.svg", width: 84%)

#figimg("26", [针对 Linux 上的精炼模型，MATLAB 中的平均峰值内存消耗相对于 ka 值进行了绘制。要求的精度为六位数精度], "figures/ch21_fig26.svg", width: 84%)

#figimg("27", [当需要两位数、三位和六位精度时，MATLAB 中针对 Linux 上的精炼模型的平均峰值内存消耗的比较], "figures/ch21_fig27.svg", width: 84%)

#figimg("28", [针对 ka 绘制了精炼模型的内存要求 (Linux) 与原始 CAD 模型的 FMM 时间之间的比率], "figures/ch21_fig28.svg", width: 84%)

=== 3.4　二阶网格细化（FMM 2017）

==== 3.4.1　Windows平台

在本节中，我们将研究 FMM 在使用具有更精细网格的 CAD 模型的计算中的性能。这些模型平均有13,800,000个三角形，是在原始头部模型上进行两级重心细分而获得的。在图中。图 29、30 和 31 显示了 Windows 服务器上精度分别为 0、1 和 2 的 FMM 运行时，对所有 16 个细化网格进行平均。在图 32 中，绘制了所有三种精度选择的运行时间与 ka 的摘要。对于本节的研究，由于计算资源有限，我们将 ka 值限制在 0 到 50 之间。如图 29 和 32 所示，密集网格的运行时间相当不可预测，因为当 ka 从 0 增加到 50 时，没有可观察到的 FMM 运行时间如何演变的模式。这种波动性可以在所有精度 0、1 和 2 的图中看到。在图 33 中，针对 ka 绘制了细化模型（第二级网格细化）的 FMM 时间与原始 CAD 模型的 FMM 时间之间的比率。如图 33 所示，对于需要精度 0 的计算，缩放效果最好，其次是精度 2。精度 1 的 FMM 计算具有最大的缩放因子。这种不直观的缩放结果也出现在一阶网格细化中（见图 9），并在第 2 节中进行了讨论。3.1.2.

#figimg("29", [绘制了 Windows 上 MATLAB 中双重细化模型的平均 FMM 运行时间与 ka 值的关系。要求的精度是两位数精度], "figures/ch21_fig29.svg", width: 84%)

#figimg("30", [绘制了 Windows 上 MATLAB 中双重精化模型的平均 FMM 运行时间与 ka 值的关系。要求的精度为三位数精度], "figures/ch21_fig30.svg", width: 84%)

#figimg("31", [绘制了 Windows 上 MATLAB 中双重精化模型的平均 FMM 运行时间与 ka 值的关系。要求的精度为六位数精度], "figures/ch21_fig31.svg", width: 84%)

#figimg("32", [当需要两位数、三位和六位精度时，Windows 上 MATLAB 中的双重细化模型的平均 FMM 运行时间比较], "figures/ch21_fig32.svg", width: 84%)

#figimg("33", [双重细化模型的 FMM 时间 (Windows) 与原始 CAD 模型的 FMM 时间之间的比率相对于 ka 进行绘制], "figures/ch21_fig33.svg", width: 84%)

==== 3.4.2　Linux平台

在图中。图 34、35 和 36 显示了 Linux 服务器上精度分别为 0、1 和 2 的 FMM 运行时，对所有 16 个细化网格（二阶）进行平均。在图 37 中，针对所有三种精度选择绘制了运行时间与 ka 的摘要。与 Windows 结果中看到的不稳定行为不同，Linux 中二阶细化网格的 FMM 运行时随着 ka 的增加而线性增加，正如预期的那样。在图 38 中，针对 ka 绘制了细化模型（第二级网格细化）的 FMM 时间与原始 CAD 模型的 FMM 时间之间的比率。我们再次看到精度 0 的缩放比例最低，而精度 1 的缩放比例最高。

#figimg("34", [Linux 上 MATLAB 中双重精化模型的平均 FMM 运行时间相对于 ka 值进行绘制。要求的精度是两位数精度], "figures/ch21_fig34.svg", width: 84%)

#figimg("35", [Linux 上 MATLAB 中双重精化模型的平均 FMM 运行时间相对于 ka 值进行绘制。要求的精度为三位数精度], "figures/ch21_fig35.svg", width: 84%)

#figimg("36", [Linux 上 MATLAB 中双重精化模型的平均 FMM 运行时间相对于 ka 值进行绘制。要求的精度为六位数精度], "figures/ch21_fig36.svg", width: 84%)

#figimg("37", [当需要两位数、三位和六位精度时，Linux 上的 MATLAB 中的双重细化模型的平均 FMM 运行时间比较], "figures/ch21_fig37.svg", width: 84%)

#figimg("38", [双重细化模型的 FMM 时间 (Linux) 与原始 CAD 模型的 FMM 时间之间的比率相对于 ka 进行绘制], "figures/ch21_fig38.svg", width: 84%)

=== 3.5　与新版 FMM 软件包的比较（2019 年夏季）

最近，Flatiron Institute 发布了新版本的 FMM 库 \[15\]。该包于2019年6月11日下载测试。不久之后，在线库进行了更新；这个较新的版本是在2019年6月20日下载的。在本节中，我们将这两个新版本的FMM软件的性能与Gimbutas和Greengard \[7\]的原始FMM库（最后更新于2017年11月8日）进行比较。这里，我们重点关注Linux中的性能。请注意图中的图例：“new2” = 新更新的 MEX 文件（2019 年 6 月 20 日），“new1” = 原始新 FMM 库中的 MEX 文件（2019 年 6 月 11 日下载），“old” = 旧 FMM 库中的 MEX 文件（2017 年），零时间 = 程序失败。

在图中。图 39、40 和 41 显示了 Linux 服务器上新旧库的 FMM 运行时精度分别为 0、1 和 2，在所有 16 个细化网格上进行平均。以下是一些评论：

#glist(
  [三个测试中最新的 FMM 库在高频率下崩溃。这些崩溃的原因是由于内存泄漏。此问题已同时得到修复。],
  [在低频（ka ≤ 50）下，最新库的运行时间最好（2019年6月20日），其次是第二个最新库（2019年6月11日），而旧库最慢。然而，随着频率的增加，旧的 FMM 库在运行时表现出比新库显着的优势。],
  [当使用拉普拉斯求解器时，这两个新库都比旧的 FMM 代码有所改进，其中第二个最新的 FMM 库具有最佳的运行时间。])

#figimg("39", [Linux 与 ka 上 MATLAB 平台内原始 CAD 模型的新旧库的 FMM 运行时（所有 16 个头的平均值）。要求的精度是两位数精度], "figures/ch21_fig39.svg", width: 62%)

#figimg("40", [Linux 与 ka 上 MATLAB 平台内原始 CAD 模型的新旧库的 FMM 运行时（所有 16 个头的平均值）。要求的精度为三位数精度], "figures/ch21_fig40.svg", width: 84%)

#figimg("41", [Linux 与 ka 上 MATLAB 平台内原始 CAD 模型的新旧库的 FMM 运行时（所有 16 个头的平均值）。要求的精度为六位数精度], "figures/ch21_fig41.svg", width: 84%)

=== 3.6　并行求解多个解

Flatiron Institute 更新的 FMM 软件还允许一次求解多个右侧。在本节中，我们将报告 FMM 代码用于同时求解具有多组电荷的拉普拉斯方程时的缩放情况。使用原始 CAD 模型。针对 Windows、Linux（2019 年 6 月 11 日）和 Linux 更新版本（2019 年 6 月 20 日）编译的 MEX 函数的性能进行了相互比较。这三个 MEX 选项在下表中分别称为 Windows、Linux1 和 Linux2。运行时间以秒为单位，“X”表示由于内存问题导致程序失败。在表1中，我们显示了当包含不同数量的集合时，FMM在不同平台上运行的运行时间。比例曲线如图 1 和 2 所示。42和43。最重要的结果是，当计算少量集合时，在Windows上运行的FMM具有最短的运行时间。另一方面，Linux 平台具有更好的扩展率，因此，随着集合数量的增加，Linux 上的运行时（对于库的两个版本）逐渐优于 Windows 上的运行时。

#tab("1", [Linux 与 Windows 上不同电荷组数 N 的 FMM 运行时间], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*4,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[组数 N]], [#strong[总运行时间 T#sub[N]]], [#strong[]], [#strong[]], [#strong[]], [#strong[Linux1]], [#strong[Linux2]], [#strong[Windows]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [1],
  [5.37],
  [5.66],
  [2.99],
  [2],
  [6.18],
  [5.64],
  [3.87],
  [4],
  [9.10],
  [7.69],
  [6.43],
  [8],
  [12.82],
  [10.75],
  [11.90],
  [16],
  [19.72],
  [17.94],
  [22.89],
  [32],
  [35.46],
  [35.43],
  [43.70],
  [64],
  [66.76],
  [75.58],
  [90.07],
  [128],
  [X],
  [X],
  [X],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

#figimg("42", [显示了 Windows 和 Linux 的运行时间与充电组数的关系图。使用原始CAD头部模型], "figures/ch21_fig42.svg", width: 84%)

#figimg("43", [显示了 Windows 和 Linux 上的运行时如何随充电组数量变化的日志图。使用原始CAD头部模型], "figures/ch21_fig43.svg", width: 84%)

== 4　讨论与结论

在本文中，我们研究了快速多极子方法在计算人体头部拓扑中拉普拉斯和亥姆霍兹源到源电势方面的性能。本研究中使用的 FMM 软件是由 Gimbutas 和 Greengard 开发的 \[7\]，我们在 Linux 和 Windows 框架中描述了各种频率值、网格密度以及所有可用精度选择的方法。我们表明，对于具有相当“小”尺寸（最多 3-4 百万个面）的问题，在 Linux 和 Windows 上运行时，FMM 运行时和内存消耗会以可预测的方式演变。特别是，运行时间（和内存使用量）随着频率的增加呈指数变化，在较小的频率值下具有较小的线性依赖性。我们还普遍观察到，从 FMM 软件使用拉普拉斯求解器到使用亥姆霍兹求解器，运行时间和内存都会急剧、离散地增加。

在研究 FMM 的缩放效率时，我们发现该算法在运行时间和内存方面与理论上预期的缩放因子略有偏差，并且随着问题规模的增加呈下降趋势。在比较不同准确度级别所需的运行时间方面，我们还观察到了许多有趣且意想不到的结果。特别是，我们表明，对于在 Windows 中运行的计算，测试的三个精度级别所需的运行时在低频下不遵循任何特定顺序，仅在频率足够高时形成一种模式（低精度比高精度需要更少的时间）。研究表明，在 Linux 中执行计算所需的资源在不同的精度和问题规模选择之间具有更可预测的模式，并且随着频率的变化也能更平滑地演变。

我们还将此 FMM 库的性能与较新的软件包（2019 年 6 月 11 日下载）及其更新版本（2019 年 6 月 20 日下载）进行了比较。结果表明，尽管新库在低频下具有更好的性能，但在拉普拉斯计算中，与旧库相比，它的扩展性较差，因此在高频下，其时间效率低于旧的 FMM 代码。最后，我们研究了随着同时求解的右侧 (rhs) 数量的增加，新库的扩展率。总体结果表明，虽然Windows平台在rh数量较少时运行时间较短，但针对Linux编译的FMM代码具有更好的缩放率，因此当rh数量增加时具有更好的运行时间。

通过这项研究，我们对通用 FMM 的性能进行了基准测试，为算法在各种场景中的行为提供了新的见解，并有效地提供了一种方法来预测基于 FMM 或 FMM 加速的数值方法的效率。

== 参考文献

#reflist((
  [Makarov, S. N., Noetscher, G. M., Raij, T., & Nummenmaa, A. (2018). A quasi-static boundary element approach with fast multipole acceleration for high-resolution bioelectromagnetic models. IEEE Transactions on Biomedical Engineering, 65 (12), 2675–2683. https:\/\/doi.org/10.1109/TBME.2018.2813261.],
  [Barnard, A. C. L., Duck, I. M., & Lynn, M. S. (1967). The application of electromagnetic theory to electrocardiology: I. derivation of the integral equations. Biophysical Journal, 7 (5), 443–462. https:\/\/doi.org/10.1016/S0006-3495(67)86598-6.],
  [Kybic, J., Clerc, M., Abboud, T., Faugeras, O., Keriven, R., & Papadopoulo, T. (2005). A common formalism for the integral formulations of the forward EEG problem. IEEE Transactions on Medical Imaging, 24 (1), 12–28.],
  [Makarov, S. N., Noetscher, G. M., & Nazarian, A. (2016). Low-Frequency Electromagnetic Modeling of Electrical and Biological Systems Using MATLAB. New York: Wiley. ISBN: 978-1-119-05256-2.],
  [Rokhlin, V. (1985). Rapid solution of integral equations of classical potential theory. Journal of Computational Physics, 60 (2), 187–207. https:\/\/doi.org/10.1016/0021-9991(85)90002-6.],
  [Greengard, L., & Rokhlin, V. (1987). A fast algorithm for particle simulations. Journal of Computational Physics, 73 (2), 325–348. https:\/\/doi.org/10.1016/0021-9991(87)90140-9.],
  [Gimbutas, Z., & Greengard, L. (2015). Simple FMM Libraries for electrostatics, slow viscous flow, and frequency-domain wave propagation. Communications in Computer Physics, 18 (2), 516–528. https:\/\/doi.org/10.4208/cicp.150215.260615sw.],
  [Htet, A. T., Noetscher, G. M., Burnham, E. H., Pham, D. N., & Nummenmaa, A. (2019). Makarov SN. Collection of CAD human head models for electromagnetic simulations and their applications. Biomedical Physics & Engineering Express, 5 (6). https:\/\/doi.org/10.1088/2057-1976/ab4c76.],
  [Song, J., Lu, C. C., & Chew, W. C. (1997). Multilevel Fast Multipole Algorithm for Electromagnetic Scattering by Large Complex Objects. IEEE Transactions on Antennas and Propagation, 45 (10), 1488–1493. doi: r S 0018-926X(97)07215–3.],
  [Burgschweiger R, Ochmann M, Schäfer I, Nolte B. (2012). Performance-Optimierung und Grenzen eines Multi-Level Fast Multipole Algorithmus für akustische Berechnungen. 38. Jahrestagung für Akustik (DAGA 2012), März 2012, Darmstadt, Germany.],
  [Burgschweiger R, Schäfer I, Ochmann M, & Nolte, B. (2012). Optimization and Limitations of a Multi-Level Adaptive-Order Fast Multipole Algorithm for Acoustical Calculations. Acoustics 2012, Mai 2012, Hong Kong.],
  [Burgschweiger R, Schäfer I, Ochmann M, & Nolte B (2013). The Combination of a Multi-Level Fast Multipole Algorithm with a Source-Clustering Method for higher expansion orders. 39. Jahrestagung für Akustik (AIA/DAGA 2013), März 2013, Meran, Italy.],
  [Gomez, L., Dannhauer, M., Koponen, L., & Peterchev, A. V. (2018). Conditions for numerically accurate TMS electric field simulation. bioRxiv, 505412. https:\/\/doi.org/10.1101/505412.],
  [Htet, A. T., Saturnino, G. B., Burnham, E. H., Noetscher, G., Nummenmaa, A., & Makarov, S. N. (2019). Comparative performance of the finite element method and the boundary element fast multipole method for problems mimicking transcranial magnetic stimulation (TMS). Journal of Neural Engineering, 16, 1–13. https:\/\/doi.org/10.1088/1741-2552/aafbb9.],
  [Documentation: https:\/\/fmm3d.readthedocs.io/en/latest/. Source code: https:\/\/github.com/flatironinstitute/FMM3D.]))
