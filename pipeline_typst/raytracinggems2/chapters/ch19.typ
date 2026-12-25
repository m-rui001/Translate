// 第 19 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(19, [可视化并传达渲染图像中的误差])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Pontus Andersson、Jim Nilsson、Tomas Akenine-Möller NVIDIA
]
#heading(level: 2)[摘要]
在渲染研发中,需要一种形式化方式可视化并传达给定算法渲染时错误发生的位置与方式。这种评估通常把测试图与真实参考图对比。我们提出一套适用于低动态范围与高动态范围图像的工具,基于感知驱动的误差度量计算误差图;对 HDR 图像还计算可能产生大错误的曝光可视化。

#heading(level: 2)[19.1　引言]
渲染对比常采用三种方式:把两种算法结果与参考图并排显示;或称为池化(pooling),用表格给出图像误差度量得到的单个数值。二者都有问题:并排显示使较大差异也难察觉,还可能掩盖色度差异等较小错误;把整幅图误差压缩成单值则丢失错误位置信息,例如大量萤火虫噪点与小色偏可能给出相同池化误差。

另一种方式是显示与参考图和测试图同分辨率的完整误差图,每个像素值表示该像素处误差。误差图可定位错误位置,帮助判断原因与视觉影响;许多工作已使用误差图,但常用度量未必符合人眼感知,如 relMSE、SMAPE 等简单差值计算常与感知不符;SSIM \[18\] 也有类似问题 \[14\]。本章概述替代度量 FLIP \[3, 4\] 及基于它的工具。FLIP 受感知研究与人类视觉系统特性启发,输出逐像素误差图,表示观察者在参考图与测试图之间来回切换时感知到的错误位置与大小——这正是渲染从业者最常用的观看方式。FLIP 最初仅支持 LDR \[3\],后扩展到 HDR \[4\]:HDR 图显示到 LDR 显示器前会做曝光补偿与色调映射,关注的是所得 LDR 图的误差,而曝光选择很重要(图 19-1);HDR-FLIP 在求值时考虑多个曝光。介绍两种版本后,我们给出利用二者的工具以可视化并传达渲染图像的感知误差;最后一节用 FLIP 评估不同算法配置的质量并研究其与性能的关系。

#fig([图 19-1], [Attic 场景在 200 万 spp 的参考图与 256 spp 的测试图,显示于三种曝光下。本章工具可计算、可视化并传达观察者会看到的误差。], image("../figures/ch19_fig01.png", width: 11.98cm))
#note([在 LDR 测试图与参考图间切换时感知的误差;放大图显示不同测试图误差量级不同,有的左图最大,有的中图或右图最大;在一图中大的误差在另一图可能不可见。HDR 图显示前的曝光补偿与色调映射有时未知,可能呈现为图中任一 LDR 图;故检查 HDR 测试图误差需比较其可能 LDR 版本与对应参考,繁琐且耗时。])
#heading(level: 2)[19.2　FLIP]
我们基于 LDR-FLIP \[3\] 与 HDR-FLIP \[4\]。我们的工具 19.3 节根据输入图像动态范围自动选择。下面简要介绍。

LDR-FLIP 输入 LDR 参考图与测试图,输出误差图与池化值(以不同方式概括两图整体误差的数)。它近似观察者在测试\/参考图间切换时感知的差异,算法包括颜色管线与特征管线,均考虑观察者到显示器距离与显示器尺寸,再合并为误差图。颜色管线先依据对比敏感度函数做空间滤波,去除特定距离下不可见的高频细节;再转换到感知均匀色彩空间(此处为 L\*a\*b\* \[7\]),做考虑 Hunt 效应 \[8\] 的小调整(高亮度下色差看起来更大);然后用对大色差也有效的度量 \[1\] 测色距,并映射到 \[0,1\],压缩难区分的大色差、扩展小色差范围。特征管线比较图像中的边与点(统称特征):人眼对边敏感,且点(如萤火虫)常出现在渲染图中,故比较特征内容很重要。先在两图检测特征,计算特征差异并类似映射到 \[0,1\]。逐像素误差 ΔE 为

误差更突出,帮助用户发现萤火虫等瑕疵……

#fig([图 19-2], [用 BistroNight 场景裁剪图说明 HDR-FLIP 的工作方式。参考 HDR 图与 16 spp 路径追踪的测试 HDR 图对比。最上两行小图展示], image("../figures/ch19_fig02.png", width: 11.98cm))
#note([经曝光补偿与色调映射的参考图(上)与测试图(中);第三行为对应 LDR-FLIP 图;下三行为曝光范围后半的同类图;曝光范围从 $c_("start")=−8.6$ 到 $c_("stop")=3.3;"HDR"-"FLIP"$ 误差图(右上)含所有 LDR-FLIP 图的逐像素最大误差;曝光图(右下)可视化最大误差来自哪个曝光(暗为最短,亮为最长),例如 Librairie 招牌最大误差来自较低曝光。])
图 19-2 展示 HDR-FLIP 的能力(默认每度 67 像素)。默认误差图用 magma 色图 \[10\](图右上):低误差近黑,大误差为"热"色,零误差映射为黑,视觉直观;其增量对应相同感知色差增量,且对色盲友好,故选用。曝光图用 viridis 色图 \[10\],同样感知均匀、色盲友好,亮度随值增加;与 magma 不同,最小值不是黑,因为曝光图最小值不一定是零。图 19-2 中最低与最高曝光下 LDR-FLIP 图的误差都出现在合成 HDR-FLIP 图中,曝光图揭示了这一点。HDR-FLIP 还节省时间:开发者原本需在众多曝光下逐一对比,而它把所有信息汇成一张误差图。

同样使用名为 viridis \[10\] 的色图,它具备 magma 的感知均匀与色盲友好特性……

#heading(level: 2)[19.3　工具]
我们提供 C++、CUDA、Python 编写的命令行工具,按用户偏好计算并输出 FLIP 信息,代码与说明见 https:\/\/github.com\/NVlabs\/flip。最少输入为一张参考图与一张测试图。LDR 图默认输出完整误差图及均值、最小、最大、加权中位数、加权第一\/第三四分位误差(19.6 节说明若只给单值宜用均值)。HDR 图默认再加上自动计算的曝光范围;还可输出 FLIP 误差图的加权直方图(图 19-5 上)、重叠直方图(图 19-5 下)、对数 y 轴与 y 轴最大值等选项。部分选项直接影响结果:LDR\/HDR 可输入观察者到显示器距离(米)与显示器宽(米与像素),计算每度像素数;也可直接输入每度像素数。HDR 可手工输入起止曝光及曝光总数,已知时可减少不必要计算;默认自动计算。还可选择 HDR-FLIP 的色调映射器,默认 ACES 近似 \[13\](本章结果均用之)。输出可选灰度或 magma(默认)误差图或不出误差图;HDR 可选输出曝光图及所有中间(曝光补偿并色调映射后的)LDR 图。完整选项见网站。

一些选项直接影响结果。对 LDR 与 HDR 输入,用户可输入观察者到显示器距离(米)与显示器宽度(米与像素)……

#heading(level: 2)[19.4　示例用法与输出]
先看 LDR 示例,重点为 LDR-FLIP 误差图;再比较两个 HDR 输出算法,用 HDR-FLIP 的池化、加权直方图、误差图与曝光图。图 19-3 为 Buddha 场景参考与测试图 \[6\]。LDR-FLIP 误差图表示观察者在给定观看条件下切换两图时看到的误差:可看出塑像右上臂(图左侧)与背景有较大误差,图像上也可确认;脚部也有较小误差。

#fig([图 19-3], [Buddha 场景参考与测试图及 LDR-FLIP 图。], image("../figures/ch19_fig03.png", width: 11.98cm))
此例显示 LDR-FLIP 如何快速概览观察者会感知的差异大小与位置,并无需实际来回切换即可传达差异。接着考察 HDR 图误差。与 LDR-FLIP 不同,HDR-FLIP 结果不代表在 HDR 图间切换所见误差,因为我们实际只在 LDR 显示器上显示曝光补偿并色调映射后的版本;HDR-FLIP 误差图表示观察者在成对的等曝光补偿、等色调映射参考\/测试图间切换时每像素可见的最大误差。所用曝光范围与色调映射器使误差图覆盖两个 HDR 图可能产生的大部分 LDR 刺激;范围与映射器也可手动指定。下一例用两种直接光照算法 A、B 渲染 ZeroDay 场景,以工具比较。

在某一曝光补偿因子下,参考图与两测试图如图 19-4,绿色标出 A 的困难区域,蓝色标出 B 的,白色区域两者均处理良好。先看池化误差:均值 HDR-FLIP 对 A 为 0.524,B 为 0.525,整体相近,但图 19-4 显示输出差别很大。图 19-5 给出二者加权直方图及重叠图:误差分布略有不同,A 在中等偏高区间误差更多,B 在中间与最高区间误差更多(后者暗示高幅噪声等瑕疵);其他池化值也相近。再看图 19-6 的完整 HDR-FLIP 误差图与对应曝光图:两者结果差异明显,A 在图像中部三分之一误差更多,B 在上下三分之一大误差更多。图 19-4 蓝框区域显示 B 倾向于模糊反射发光体;绿框区域显示 A 在暗部噪声困难更大。误差图中白框区域也有大误差,尽管该处于图中看似误差小——这是长曝光下误差变大的结果,曝光图含许多亮色表明最大误差常出现在较长曝光;中等亮度(偏绿)部分表明许多最大误差出现在中等曝光,而暗部表明也需短曝光。图 19-7 展示用于计算 HDR-FLIP 的 11 张 LDR 图中的 6 张及 LDR-FLIP 图,可确认上述分析;逐张分析 LDR 图会得类似结论。池化值有时够用但可能误导:两幅大不相同的图可有相近均值,甚至误差感知较小的图均值更大;直方图揭示误差分布(可区分许多小误差与少量大误差),但无法给出位置;定位错误必须用完整误差图。因此除非必须池化,建议传达测试图误差时使用完整误差图。

#fig([图 19-4], [算法 A、B 的参考与测试图,绿色为 A 的困难区,蓝色为 B 的;白色矩形内两者均表现良好。所有图均以 c=0.2 做曝光补偿并], image("../figures/ch19_fig04.png", width: 11.98cm))
#note([经色调映射用于显示。])
#fig([图 19-5], [上:算法 A(左)与 B(右)的 HDR-FLIP 误差图加权直方图;下:两直方图重叠。], image("../figures/ch19_fig05.svg", width: 12.14cm))
#fig([图 19-6], [算法 A 与 B 的 HDR-FLIP 误差图与曝光图。自动计算的起止曝光显示于右下色图。], image("../figures/ch19_fig06.png", width: 12.05cm))
#fig([图 19-7], [用于计算图 19-6 的 11 张 LDR 图及 LDR-FLIP 图之六。可见某些区域在低\/中曝光误差更大,另一些在高曝光误差最大。], image("../figures/ch19_fig07.png", width: 11.98cm))
#note([如图 19-6 曝光图所示。])

#heading(level: 2)[19.5　渲染算法开发与评估]
下面用 FLIP 结果做算法开发:研究 ReSTIR 算法 \[5\] 不同参数配置的图像质量与帧时间关系。我们在一张图上以帧时间和 HDR-FLIP 均值为两轴,求 Pareto 前沿;前沿上的配置无法在不恶化另一维的情况下改善某一维,故可展示最佳配置。ReSTIR 配置众多、参数跨度大,这里固定其余配置,考察四个参数:；Use final visibility:着色时向所选光源追踪射线,用标记形状编码;；Use denoiser:对 ReSTIR 输出降噪,用标记轮廓颜色编码;不使用原论文的 OptiX 降噪器 \[15\],而用 NVIDIA Real-Time Denoisers SDK \[9\] 的 ReLAX;；\#initial light samples:初始光源采样数 1–32,写在标记内;；\#spatial neighbors:一次空间复用迭代的采样数 1–5,用标记颜色编码。我们运行有偏 ReSTIR 作为优化路径追踪器的一部分,每像素 1 spp。

#fig([图 19-8], [上:评估 BistroNight 场景 ReSTIR 配置质量的五个视点参考图,曝光补偿因子 c=–3.0;下:不同配置的帧时间与 HDR-FLIP 误差图。], image("../figures/ch19_fig08.png", width: 11.98cm))
#note([ReSTIR 配置;标记属性按图例表示配置;蓝线为 Pareto 前沿,列出最佳配置。])
实验在 BistroNight 场景进行,质量测量用五个不同相机位置与角度(视点,图 19-8 上)。每个视点先以 200 万 spp 渲染参考图(足以收敛),再用给定配置渲染测试图并计算平均 HDR-FLIP 误差;配置最终质量值为五个视点 HDR-FLIP 均值的平均。性能测量先渲染三分钟热身(GPU 为 NVIDIA Quadro RTX A6000),再每配置热身 30 秒并记录 30 秒帧时间;相机沿包含五个视点的路径运动。

图 19-8 显示结果。先识别簇:一个使用降噪(红框),两个不用(黑框,再按是否使用 final visibility 分为方形\/圆形)。使用降噪器显著影响质量与性能:改善质量但降低性能。不用降噪器的两簇中,启用 final visibility 时质量与性能都更差;但用降噪器时并非总是如此(图右下方形):配合多空间邻居(标记内较亮色)与多初始光源样本(标记内数字),final visibility 反而提升质量。总体上更多初始样本与空间邻居都提高质量但延长帧时间。蓝线为 Pareto 前沿:从左上短帧时间起,不用降噪器时最佳配置不用 final visibility(黑框圆);可通过增加初始样本与空间邻居优化质量或帧时间。加降噪器可进一步提升质量。对低样本与少邻居,前沿表明不应使用 final visibility;曲线末端(误差最低)则使用 final visibility 及高样本数、多邻居。实验表明,不用降噪器时使用 final visibility 是唯一同时稳定增加帧时间与图像误差的选择。

图 19-9 解释原因:四个曝光补偿并色调映射的测试图,取自第五个视点,曝光补偿为计算 HDR-FLIP 的最长曝光;各图均用 32 初始光源样本与 5 空间邻居,差异在于 final visibility 与降噪器。先看不用降噪器的两图:使用 final visibility 时阴影定位最好,但比另一图暗得多,导致大 FLIP 误差。暗阴影源于零像素无法饱和:长曝光补偿下零仍为零,而正像素显著增大并最终饱和;比较零与非零像素时误差随曝光增加至最大;比较两非零像素时误差在某曝光处最大,之后因一方饱和而通常下降。不用 final visibility 的测试图零值像素显著更少,故 HDR-FLIP 均值更低。用降噪器时情况相反:降噪器在像素间扩散信息,留下很少零值像素,使使用 final visibility 的测试图在高曝光下更接近参考,质量最高。Pareto 前沿可帮助开发者选择算法\/配置达到期望质量与性能;但应谨慎仅凭池化值(如均值)判断图像质量,只有完整误差图才能充分描述误差。

#fig([图 19-9], [包含图 19-8 最右视点一部分的图像,在长曝光(c=4.7)下色调映射。先为参考图,然后每列对应四种 ReSTIR 配置之一,列标题标明], image("../figures/ch19_fig09.png", width: 11.98cm))
#note([配置;第一行显示生成的测试图(曝光补偿并色调映射近似参考);第二三行为 LDR-FLIP 与 HDR-FLIP 图;比较使用\/不使用 final visibility 与降噪器的配置,其余参数相同(32 初始光样本、5 空间邻居);四配置全图平均 HDR-FLIP 误差从左到右为 0.47、0.52、0.43、0.41;第二种配置阴影导致大误差,但加降噪器后最接近参考。])

#heading(level: 2)[19.6　附录:均值与加权中位数]
原始 LDR-FLIP 论文 \[3\] 建议只报单值时任选加权中位数;但加权中位数有不直观的问题:若所有像素 FLIP 误差为 0.0,则都落入第一桶;默认 100 桶时第一桶中心为 0.005,加权中位数将为 0.005 而非 0.0。

若用平衡(质心)方程计算加权中位数,则权重 0.0 的像素无影响:若除一个 1.0 误差像素外全为 0.0,加权中位数会是 1.0,同样不直观。因此若只报单值,推荐均值,它在上例中给出预期结果,且是知名易算的度量。

#heading(level: 2)[致谢]
感谢以下资产提供者:ZeroDay ©beeple \[19\]、Attic(https:\/\/developer.nvidia.com\/usd)、BistroNight ©Amazon Lumberyard \[2\];感谢 Peter Shirley 鼓励撰写本章,以及 Chris Wyman、Pawel Kozlowski 帮助探索 ReSTIR 参数空间。

#heading(level: 2)[参考文献]
#refentry("[1]", [Abasi, S., Tehran, M. A., and Fairchild, M. D. Distance metrics for very large color differences. Color Research and Application, 45(2):208–223, 2020. DOI: 10.1002\/col.22451.])
#refentry("[2]", [Amazon Lumberyard. Amazon Lumberyard Bistro. Open Research Content Archive (ORCA), http:\/\/developer.nvidia.com\/orca\/amazon-lumberyard-bistro, 2017.])
#refentry("[3]", [Andersson, P., Nilsson, J., Akenine-Möller, T., Oskarsson, M., Åström, K., and Fairchild, M. D.FLIP: A difference evaluator for alternating images. Proceedings of the ACM on Computer Graphics and Interactive Techniques, 3(2):15:1–15:23, 2020. DOI: 10.1145\/3406183.])
#refentry("[4]", [Andersson, P., Nilsson, J., Shirley, P., and Akenine-Möller, T. Visualizing errors in rendered high dynamic range images. In Eurographics Short Papers, pages 25–28, 2021. DOI: 10.2312\/egs.20211015.])
#refentry("[5]", [Bitterli, B., Wyman, C., Pharr, M., Shirley, P., Lefohn, A., and Jarosz, W. Spatiotemporal reservoir resampling for real-time ray tracing with dynamic direct lighting. ACM Transactions on Graphics, 39(4):148:1–148:17, July 2020. DOI: 10.1145\/3386569.3392481.])
#refentry("[6]", [Čadík, M., Herzog, R., Mantiuk, R., Myszkowski, K., and Seidel, H.-P. New measurements reveal weaknesses of image quality metrics in evaluating graphics artifacts. ACM Transactions of Graphics, 31(6):147:1–147:10, 2012. DOI: 10.1145\/2366145.2366166.])
#refentry("[7]", [CIE Comission Internationale de l’Eclairage. Recommendations on uniform color spaces, color-difference equations, psychometric color terms. Supplement No. 2 to CIE publication No. 15 (E.-1.3.1) 1971\/(TC-1.3.), 1978.])
#refentry("[8]", [Hunt, R. W. G. Light and dark adaptation and the perception of color. Journal of the Optical Society of America, 42(3):190–199, 1952.])
#refentry("[9]", [Kozlowski, P. and Cheblokov, T. ReLAX: A denoiser tailored to work with the ReSTIR algorithm. GPU Technology Conference, https:\/\/developer.nvidia.com\/nvidia-rt-denoiser, 2021.])
#refentry("[10]", [Liu, Y. and Heer, J. Somewhere over the rainbow: An empirical assessment of quantitative colormaps. In CHI Conference on Human Factors in Computing Systems, pages 1–12, 2018.])
#refentry("[11]", [Mantiuk, R., Kim, K. J., Rempel, A. G., and Heidrich, W. HDR-VDP-2: A calibrated visual metric for visibility and quality predictions in all luminance conditions. ACM Transactions on Graphics, 30(4):40:1–40:14, 2011. DOI: 10.1145\/1964921.1964935.])
#refentry("[12]", [Munkberg, J., Clarberg, P., Hasselgren, J., and Akenine-Möller, T. High dynamic range texture compression for graphics hardware. ACM Transactions on Graphics, 25(3):698–706, 2006. DOI: 10.1145\/1141911.1141944.])
#refentry("[13]", [Narkowicz, K. ACES filmic tone mapping curve. https:\/\/knarkowicz.wordpress.com\/2016\/01\/06\/aces-filmic-tone-mapping-curve\/, January 6, 2016.])
#refentry("[14]", [Nilsson, J. and Akenine-Möller, T. Understanding SSIM. arXiv:eess.IV, https:\/\/arxiv.org\/abs\/2006.13846, 2020.])
#refentry("[15]", [NVIDIA Research. NVIDIA OptiXTM AI-accelerated denoiser. https:\/\/developer.nvidia.com\/optix-denoiser, 2017.])
#refentry("[16]", [Rousselle, F., Knaus, C., and Zwicker, M. Adaptive sampling and reconstruction using greedy error minimization. ACM Transactions on Graphics, 30(6):159:1–159:12, 2011. DOI: 10.1145\/2024156.2024193.])
#refentry("[17]", [Vogels, T., Rousselle, F., Mcwilliams, B., Röthlin, G., Harvill, A., Adler, D., Meyer, M., and Novák, J. Denoising with kernel prediction and asymmetric loss functions. ACM Transactions of Graphics, 37(4):124:1–124:15, 2018. DOI: 10.1145\/3197517.3201388.])
#refentry("[18]", [Wang, Z., Bovik, A. C., Sheikh, H. R., and Simoncelli, E. P. Image quality assessment: From error visibility to structural similarity. IEEE Transactions on Image Processing, 13(4):600–612, 2004. DOI: 10.1109\/TIP.2003.819861.])
#refentry("[19]", [Winkelmann, M. Zero-Day. Open Research Content Archive (ORCA), https:\/\/developer.nvidia.com\/orca\/beeple-zero-day, 2019.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
第三部分 采样

#heading(level: 2)[第三部分 采样]
光线追踪几乎与采样同义——追踪一条射线就是采样几何上的一个点。但每帧可追踪射线数有限,关键问题是:射线该射向何处?本部分各章提供不同且互补的答案,从任何从业者工具箱都可用的简单技术到高效渲染数百万光源的高级算法。第 20 章《多重重要性采样 101》介绍一种强大而简单的流程,组合多种采样策略并保留各自优势,是几乎任何需要采样的场景中都可发挥巨大作用的基础工具;该章以直接光照中组合材质与光源采样为例,逐步引出低噪声路径追踪算法。第 21 章《离散分布采样的别名方法》给出以常数时间按预定概率从大集合随机选元素的算法,一旦了解就不断发现用途,例如按亮度采样纹素或按功率随机选光源。但有时可能样本集合并非预定,样本逐个以数据流到达;第 22 章《加权蓄水池采样:对数据流随机采样》介绍单遍从此类流中采样的算法,近年才引入光线追踪,已显示出高效复用邻域像素甚至历史帧"好"样本的潜力。上述技术组合可构成处理看似不可能情况的复杂渲染算法。第 23 章《用基于网格的蓄水池渲染多光源》给出从数百万光源中只选少数最重要光源的整体方法,使此前实时不可行的视觉效果成为可能。最后,不仅考虑样本概率,还要考虑其排列模式;第 24 章《用蓝噪声做光线追踪软阴影》深入探讨蓝噪声样本模式,展示其相对独立样本可降低误差,并使图像更易降噪、更悦目。读完本部分,你将掌握决定宝贵的射线射向何处的几种通用工具;但探索远未结束,理论上零噪声的最优采样流程将始终呼唤更新更好的算法。

以只从数百万光源中选出少数最重要的光源,使此前实时不可行的视觉效果成为可能。最后,不仅考虑样本概率……

Thomas Müller

