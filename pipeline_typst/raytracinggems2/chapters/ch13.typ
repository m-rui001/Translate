// 第 13 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(13, [体积衰减系数的快速光谱上采样])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Johannes Jendersie　NVIDIA
]
#heading(level: 2)[摘要]
大多数渲染输入数据以三刺激值颜色创作。在光谱渲染器中，这些颜色通常被转换成具有超过三个自由度的光谱，同时要在白色光源下保持创作时的外观。对体积而言还有两个额外问题：(1) 穿过体积的距离会造成非线性色偏；(2) 数据量或程序化数据量巨大。问题 1 使保持外观困难，问题 2 使预计算光谱数据不可行。本章表明，使用类盒状光谱能得到与三刺激值数据的三刺激渲染最接近的拟合。我们提出针对输入色彩空间优化两个阈值波长，然后用于即时转换体积系数。

#heading(level: 2)[13.1　引言]
我们的目标是最大化光谱体积渲染与三刺激颜色空间渲染的相似度。体积由系数 σt = σs + σa ∈ \[0, ∞\] 参数化，其中 σt 为衰减（也称消光），σs 为散射，σa 为吸收系数。波长 λ 的光沿光线到达距离 ℓ 处的量称为透射率 T。不失一般性考虑均匀介质，其透射率由 Beer–Lambert 定律描述：$T(ℓ, λ) = e^(–ℓ · σ_t(λ))$。　(13.1)　显然，若不同波长的 σt 不同，由于透射率的非线性，色度会随距离变化。在 RGB 颜色空间渲染时，衰减系数是三元组 σt = (σr, σg, σb)。

#fig([图 13-1], [(a) 黄光体积衰减 σt = (1, 10, ∞)；(b) 单色黄光源的光谱体积渲染。在 (a) 中红光吸收最少，导致随距离产生色偏。], image("../figures/ch13_fig01.png", width: 13.38cm))
例如图 13-1a 所示；图 13-1b 给出单色黄光源的光谱渲染示例：最左侧感知颜色与图 13-1a 相同，但向右没有色偏。此外我们希望解满足线性 m(σt) = m(σs) + m(σa)，其中 m(x) 为 RGB 到光谱颜色的映射；若不满足，虽仍可只转换其中两个值再推出第三个，但切换参数化时行为较难预测。渲染非均匀体积的另一个问题是数据量巨大：把三刺激值转换成光谱通常需要更多内存来表示；还可能存在程序化数据，需要即时计算转换。因此方案应能直接快速转换颜色，无须昂贵优化。

#heading(level: 3)[13.1.1　已知方案]
三刺激颜色上采样为光谱的问题已有充分研究，近年更受关注 \[5, 2\]。多数方法旨在生成平滑光谱并保证反射率的能量守恒（例如让光谱值位于 \[0, 1\]），而我们的目标是把衰减系数从 \[0, ∞\] 转换过来。《Physically Based Rendering》\[6\] 第 5 章实用地介绍了光谱渲染，其中 RGB 到光谱颜色的转换使用 Smits \[8\] 的方法：通过七条预计算离散光谱的线性组合快速转换 RGB；其重点是生成平滑光谱，这会在体积渲染中表现出强烈色偏。Otsu 等人 \[5\] 的方法依赖测量光谱，将其转换为基函数用于运行时转换；在非均匀体积渲染器中若每次取数都选择并求值基函数，代价较高，且需要体积衰减系数的测量光谱。不过其方法会产生比我们更真实的光谱。Jakob 与 Hanika \[2\] 也提出了在数据量与求值速度上可行的方法，使用非线性参数函数，但它既不适用于程序化数据，也不适用于无界衰减系数。与我们的方案最接近的是 MacAdam \[3\]：他表明（反相的）盒函数能最大化目标饱和度的亮度。我们也使用盒状光谱，但将其应用于衰减系数；不是针对单一目标颜色优化光谱，而是优化适用于所有颜色的阈值，从而获得极快的转换算法。

#heading(level: 2)[13.2　所提方案]

#heading(level: 3)[13.2.1　优化阈值]
目标函数是最小化三个基色在色彩空间白色光源 I 下的色度 xy 偏差（目标色彩空间的白点，例如 sRGB 为 D65，也须保持一致）：$"argmin"_(λ_0,λ_1) ‖"s2xy"(I · "box"_(λ_0)^λ_("min")) – "xyb"‖² + ‖"s2xy"(I · "box"_(λ_0)^λ_1) – "xyg"‖² + ‖"s2xy"(I · "box"_(λ_1)^λ_("max")) – "xyr"‖²$，　(13.6)

其中 s2xy 是从光谱到色度值的转换过程（光谱 → XYZ → xy），xyr、xyg、xyb 为基色（通常红绿蓝）的指定色度坐标。共享边界的盒函数把光谱分成波长上三个不相交区间；与基色的差确保选出对相应颜色通道影响主导的波长。

#heading(level: 3)[13.2.2　示例优化值]
我们对 λ ∈ \[380 nm, 780 nm\]、5 nm 离散步长的光谱针对选定色彩空间优化，得到如下阈值：

#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 13-1　选定色彩空间的优化阈值。]

#align(center)[
  #table(
    columns: (auto, auto, auto, auto, auto, auto),
    align: (left, center, center, center, center, center),
    stroke: (x, y) => if y == 0 or x == 0 { (bottom: 0.6pt + luma(120)) } else { none },
    inset: (x: 7pt, y: 3.5pt),
    table.header([], [XYZ], [sRGB], [ACES], [ACEScg], [Rec2020]),
    [$lambda_0$ (nm)], [500], [485], [505], [505], [500],
    [$lambda_1$ (nm)], [575], [595], [550], [570], [570],
  )
]

#heading(level: 2)[13.3　结果]
13.2 节的论证表明，只有常数光谱才能在体积内随距离 ℓ 重现色偏；盒状光谱会最大化三刺激色彩空间的相似度，因为它为每个颜色通道分配了尽可能大的常数支撑区域，因此更平滑的光谱必然偏离更多。我们用平滑函数来展示差异：σtI(λ) = σb（λ \< λb）；s(σb, σg, (λ–λb)\/(λg–λb))（λb \< λ \< λg）；s(σg, σr, (λ–λg)\/(λr–λg))（λg \< λ \< λr）；其余 σr，　(13.7)　其中 s(x0, x1, t) = x0 + (x1 – x0)(6t⁵ – 15t⁴ + 10t³) 为 smootherstep 插值，λr、λg、λb 为三个颜色通道支撑波长的优化值。图 13-2 给出示例光谱及两种光谱表示的渲染结果：尽管许多参数化看起来相似，平滑光谱（上）在某些配置下无法逼近意图。图 13-3 绘制不同系数下透射率随 ℓ 的变化；注意平滑版本在红、蓝通道都与绿通道不同处偏离最大。

#heading(level: 2)[13.4　结论]
本章表明可用简单盒状光谱直接为给定波长 λ 选择体积衰减系数（式 13.5）。它极快，且与三刺激创作数据高度相似；此外还具有线性优点，可对单个系数与系数之和用相同方式转换。

#fig([图 13-2], [RGB 给定体积系数时 RGB 渲染与光谱渲染的对比。使用盒状光谱的提议方法（下）比平滑光谱（上）更接近 RGB 参考。], image("../figures/ch13_fig03.png", width: 11.99cm))
#fig([图 13-3], [sRGB 颜色空间中若干衰减系数的透射率……], image("../figures/ch13_fig04.png", width: 11.99cm))
#align(center, image("../figures/ch13_eq05.png", width: 11.26cm))
#heading(level: 2)[参考文献]
#refentry("[1]", [Fairman, H. S., Brill, M. H., and Hemmendinger, H. How the CIE 1931 color-matching functions were derived from Wright-Guild data. Color Research & Application, 22(1):11–23, 1997. DOI: 10.1002\/(SICI)1520-6378(199702)22:1\<11::AID-COL4\>3.0.CO;2-7.])
#refentry("[2]", [Jakob, W. and Hanika, J. A low-dimensional function space for efficient spectral upsampling. Computer Graphics Forum, 38(2):147–155, 2019. DOI: 10.1111\/cgf.13626.])
#refentry("[3]", [MacAdam, D. L. Maximum visual efficiency of colored materials. Journal of the Optical Society of America, 25(11):361–367, 1935. DOI: 10.1364\/JOSA.25.000361.])
#refentry("[4]", [Nimeroff, I. Field trial of the 1959 CIE supplementary standard observer proposal. Journal of the Optical Society of America, 54(5):696–704, 1964. DOI: 10.1364\/JOSA.54.000696.])
#refentry("[5]", [Otsu, H., Yamamoto, M., and Hachisuka, T. Reproducing spectral reflectances from tristimulus colours. Computer Graphics Forum, 37(6):370–381, 2018. DOI: 10.1111\/cgf.13332.])
#refentry("[6]", [Pharr, M., Jakob, W., and Humphreys, G. Physically Based Rendering: From Theory to Implementation. Morgan Kaufmann Publishers Inc., 3rd edition, 2016.])
#refentry("[7]", [Smith, T. and Guild, J. The C.I.E. colorimetric standards and their use. Transactions of the Optical Society, 33(3):73–134, 1931. DOI: 10.1088\/1475-4878\/33\/3\/301.])
#refentry("[8]", [Smits, B. An RGB-to-spectrum conversion for reflectances. Journal of Graphics Tools, 4(4):11–22, 1999. DOI: 10.1080\/10867651.1999.10487511.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
