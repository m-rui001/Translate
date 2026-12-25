// 第 10 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(10, [面向纹理细节层次的折射光线锥])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Jakub Boksansky、Cyril Crassin、Tomas Akenine-Möller　NVIDIA
]
#heading(level: 2)[摘要]
纹理过滤是每个渲染系统的重要实现细节，其目的是高质量渲染带纹理表面，同时避免混叠、摩尔纹和不必要的过度模糊等伪影。本章扩展用于纹理细节层次的 ray cone 方法，使其也能处理折射。该方法适用于当前游戏引擎，并进一步弥合离线渲染与实时光线追踪之间的差距。

#heading(level: 2)[10.1　引言]
精确渲染透明与半透明表面是基于光线追踪的渲染器的诸多吸引人特性之一。仅通过追踪在透射表面发生折射的光线路径，就能以极高真实感渲染玻璃和水等材质。光线追踪使我们能考虑表面两侧材料的折射率，并以物理正确的方式“弯折”光线——这是光栅化难以达到的效果，对半透明材料的真实感渲染贡献显著。本章聚焦用 ray cone 方法 \[1, 2\] 过滤折射光线所看到表面上的纹理，以达到与反射光线和主光线相同的视觉质量，示例见图 10-1。完美折射（与反射）的几何已在第 8、9 章及 de Greve \[5\] 中详述，包括全内反射以及 Fresnel 方程与透射表面建模的关系；光线追踪器中的实用实现见第 11 章。

#fig([图 10-1], [玻璃、水等折射材料可用光线追踪按给定折射率精确渲染，相较光栅化是显著进步。本图由快速路径追踪器渲染，它正确地积分了……], image("../figures/ch10_fig01.png", width: 11.98cm))
#note([重现折射与相机散焦模糊所需的全部定义域。])
更复杂的是粗糙表面（如磨砂玻璃和冰）上的折射建模，此时光线并非完美折射，方向被随机化。这类材料的模型由双向透射分布函数（BTDF）描述。Stam \[9\] 的开创性论文给出了采用广泛使用的 Cook–Torrance 微面模型的此类 BTDF 的形式化表述，Walter 等人 \[10\] 加入了重要性采样，Heitz \[7\] 后来又发展了更高效的重要性采样方法。虽然 ray cone 折射问题乍看与反射相同，根本区别在于：命中点表面两侧物体的折射率通常不同，而反射 cone 两侧折射率总相同。这引入了相对折射率 η，它对折射光线方向影响显著：不仅 cone 宽度会变，其几何形状也会变。取决于相对折射率（光线从光密介质进入光疏介质还是相反），cone 可能收缩或扩大；且折射 cone 的中心线也可能与折射光线方向显著不同。我们认为，通过改变折射光线方向来反映这一变化并不可行，因为它可能漏掉某些角度下会击中的几何体，实质上是从错误几何体采样正确足迹，而且代价更高。当 ray cone 从光密介质折射进入光疏介质时，可能发生全内反射（TIR）。现实中的好例子是水下观察者抬头看到的 Snell 窗；另一个例子见图 10-2 的玻璃立方体。入射光线与法线夹角大于某一临界角时发生完美反射，此时可对反射光线使用 ray cone 方案，不发生折射。问题出现在完全折射光线与全内反射光线之间的边界处，即入射角接近临界角时：ray cone 的一部分被反射，另一部分发生 TIR（见图 10-3）。本章方法计算一个近似折射 ray cone，在不改变折射光线方向的前提下尽可能匹配“完美折射”cone 的足迹。与其他方法 \[3, 6, 8\] 一样，我们也只跟随中心光线最终到达的部分：若中心光线折射，就构造折射 ray cone；若中心光线 TIR，就构造反射 ray cone。

#fig([图 10-2], [玻璃立方体,中央显示折射,靠近侧边显示全内反射。], image("../figures/ch10_fig02.svg", width: 11.98cm))
图 10-2　玻璃立方体，中心呈现折射，靠近两侧呈现 TIR。

#heading(level: 2)[10.2　方法]
ray cone 由宽度 w、张角 α、光线原点 O 和方向 d 定义 \[2\]，如图 10-4 左所示。命中点处的曲率近似用带符号角度 β 建模：正号表示……

#fig([图 10-3], [一个 ray cone（灰色）经表面界面从较厚介质传播到较薄介质。其中心光线折射为红色箭头。但注意若把 ray cone 视为一组内部光线，其中四条将发生全内反射……], image("../figures/ch10_fig03.svg", width: 11.98cm))
#fig([图 10-4], [左：灰色 ray cone，由原点 O、方向 d、宽度 w 与半锥角 α 定义。法线 n 的展宽用角度 β 建模。右：我们构造折射光线……], image("../figures/ch10_fig04.svg", width: 11.98cm))
#align(center, image("../figures/ch10_eq05.svg", width: 11.84cm))
#note([来自红色体积的光线锥近似;虚线表示命中点处表面曲率。])
……凸表面，负号表示凹表面。我们的假设是：通过二维处理计算，追踪 ray cone 的下、上两部分，并用扰动后的法线对它们折射，可获得合理近似，如图 10-4 右所示。

#fig([图 10-5], [推导折射 ray cone 所用的几何设置。], image("../figures/ch10_fig06.svg", width: 11.98cm))
下文均参照图 10-5。以命中点 P 为二维坐标系原点，n 为 y 轴、m 为 x 轴。向量 m 需与 n 正交且平行于 d，可通过投影与归一化得到：m = (d – (n · d) n) \/ ‖d – (n · d) n‖。　(10.1)　假定所有向量和点都在该二维坐标系中。把 d 旋转 +α 得到上方向向量 du，旋转 –α 得到下方向向量 dl。上光线方向为 du，起点为原点 O 沿垂直于 d 方向偏移 w\/2 的位置；下光线类似。将它们与 x 轴求交，得到 Pu 与 Pl，如图 10-5 所示。我们使用增强版折射函数：若光线 TIR，返回位于入射光线方向与法线张成的平面内、且垂直于法线的向量；否则使用标准折射。例如若图 10-5 中 d 发生 TIR，折射函数返回 m。由法线展宽和法线 n 还构造 nu 与 nl（见图 10-5）。折射方向 t 通过以 n、d 及折射率之比调用折射函数计算；同理用 nu、nl 构造 tu 与 tl。

#fig([图 10-6], [用本方法计算的折射 cone（浅绿）与用大量光线近似的真实结果（红）。], image("../figures/ch10_fig07.svg", width: 11.98cm))
基于上述计算，折射 ray cone 的构造如下：原点为 P，方向为 t；宽度 w = wu + wl，　(10.2)　其中 wu、wl 为图 10-5 所示宽度。wu 按沿垂直于 t 的方向，从原点到由 tu 与命中点 Pu 所定义直线的长度计算，wl 类似。折射 ray cone 的半锥角 α 取 tu 与 tl 夹角的一半并带符号：α = (1\/2) arccos(tu · tl) sign(tu.x·tl.y – tu.y·tl.x)。　(10.3)

为进一步提高质量，我们建议在发生折射后的命中处使用更高质量的各向异性过滤 \[1\]。折射后 ray cone 几何变化显著（见 10.1 节及图 10-6）；为补偿折射 cone 的近似不完美，可用各向异性过滤至少更好地匹配命中点处的椭圆足迹。本方法未显式处理的一种情形是入射光线位于表面的扰动法线之下，此时应发生反射而非折射。不过实验中未观察到该情形；若不显式处理，实现会让 cone 增长而非反射。为处理该情形，我们建议把入射向量钳制在距法线至多 90° 范围内。

本方法不仅适用于完美折射，也适用于粗糙折射，例如用基于微面的 BTDF 按表面粗糙度生成随机折射方向时。此时，用于折射入射方向的半向量应作为本方法的法线，因为它是实际用于折射光线的微面法线。微面 BTDF 的随机求值方法通常生成这些半向量，可直接使用；也可用 n = –(η t + d)\/‖η t + d‖ 计算该半向量。　(10.4)

#heading(level: 2)[10.3　结果]
为评估本方法，我们把结果与随机采样正确足迹的真实参考以及基于光线微分的方法 \[8\] 比较。图 10-7 给出 Whitted 光线追踪器采用多种纹理过滤方法的结果：仅访问 mipmap 层 0（无过滤）、使用各向同性过滤的 ray cone \[2\]、使用各向异性过滤的 ray cone \[1\]，以及使用各向同性与各向异性过滤的光线微分 \[8\]。测试场景包含一个反射球、一个实心玻璃立方体和一个玻璃球，后两者在一个视图中覆盖许多角度下的折射及全内反射情形。然而，没有一种方法显式处理折射与 TIR 之间的边界（通常一两像素宽），只有真实参考方法能正确渲染——其他方法产生的边界过于锐利。我们 ray cone 方法的视觉结果总体与光线微分相当（见图 10-7），但每条光线所需存储和开销更小。注意如前所述，折射时我们更倾向于使用各向异性过滤，这也会得到更接近真实参考的结果。与仅发生反射时不同，本方法的性能不易评估，因为新方法只用于击中透射材料的光线。我们使用含玻璃物体的测试场景并改变视角，使场景大部分透过透镜观察，结果汇总于图 10-8。所有方法性能相近，但都比简单访问 mip 层 0 慢，这在预料之中。（图 10-1 所示视角下，用 4 spp 路径追踪的渲染时间：mip 层 0 为 76.8 ms，各向同性过滤 ray cone 为 75.4 ms，各向同性过滤光线微分为 82.7 ms，各向异性过滤光线微分为 84.9 ms。）

#fig([图 10-7], [本折射 ray cone 方法的结果（使用 Unified 方法 \[1\] 计算表面展宽）。真实参考通过对穿过某像素的屏幕空间 ray cone 内方向随机采样生成，每像素 10,000 样本。注意……], image("../figures/ch10_fig08.png", width: 11.98cm))
#note([左放大图中各向异性光线锥结果接近各向异性射线微分;右放大图中光线锥更模糊,因为它只能建模圆锥,而该情形需更大灵活性;射线微分表示更昂贵但结果更好。])
各向同性版本比各向异性版本更快，但在高要求场景中，只在折射事件后使用各向异性过滤的方法可望比对所有命中都做各向异性过滤更快。我们还在路径追踪器中验证了该方法，该追踪器随机生成路径样本，同时积分相机像素足迹（抗锯齿）与薄透镜光圈（产生散焦模糊效果）。我们调整 ray cone 创建过程，以更好地匹配此类设置产生的双重锥光束足迹：利用 ray cone 的标准功能，使其从相机处以光圈宽度开始，在焦距处收敛为零，然后再增长。这使本方法在散焦模糊区域也能更多访问较低分辨率 mip 层。在此路径追踪设置中，ray cone 可在纹理采样时节省带宽，在图 10-1 与图 10-8 场景中带来约 1.5% 的全帧性能提升。在该场景中，本方法还比各向同性过滤光线微分快约 10%，比各向异性过滤光线微分快约 12%。由于为路径追踪积分器提供预过滤的带限纹理样本，本方法还改善了图像收敛性，见图 10-9 的低样本数结果。这些图像在静态相机累积三帧后以交互帧率（每帧 62 ms）渲染，每帧 1 spp（有效 3 spp），并用 NVIDIA OptiX 降噪器降噪。测试使用 NVIDIA RTX 3090 GPU（Ampere）。与总是访问最精细 mip 层（0）相比，带 mipmapping 的 ray cone 总体可实现加速，因为更常访问较低分辨率 mip 层；但加速只可望在含大量高分辨率纹理的高要求场景中出现。这些实验使用未压缩纹理，启用纹理压缩可能降低加速幅度。

#fig([图 10-8], [用本路径追踪器以 1920 × 1080 分辨率渲染的 Marbles 场景。左：用全分辨率纹理（mip 层 0）渲染的参考图。右：使用各向同性过滤 ray cone 的结果视觉上相同。上图中的视角……], image("../figures/ch10_fig09.png", width: 11.98cm))
#note([上排两方法均 1000 spp,下排 400 spp。])

#fig([图 10-9], [低样本数（1 spp\/帧，有效 3 spp）下累积三帧并使用屏幕空间降噪的交互式路径追踪，分辨率 1920 × 1080。本方法（下方小图）在模糊区域给出更平滑的输出。], image("../figures/ch10_fig10.png", width: 11.98cm))
#align(center, image("../figures/ch10_eq11.svg", width: 11.14cm))
#note([与以最大分辨率(mip 0,顶部插图)采样纹理相比,有助于更快收敛。])
（续）

#heading(level: 2)[10.4　结论]
随着游戏对高分辨率纹理与光线追踪的使用日益增长，为纹理过滤提供精确方案以保留美术师精心创作的细节十分重要。本章延续 ray cone 纹理过滤的发展并加入对折射的支持。在已有工作基础上，ray cone 现在可支持反射、折射、各向同性或各向异性过滤、着色细节层次、与 G-buffer 集成与否等多种用例。ray cone 是一种轻量且相对易于集成的方法，我们在 Falcor 框架 \[4\] 中提供了公开实现（见 RayFootprint 类）。

#heading(level: 2)[参考文献]
#refentry("[1]", [Akenine-Möller, T., Crassin, C., Boksansky, J., Belcour, L., Panteleev, A., and Wright, O. Improved shader and texture level of detail using ray cones. Journal of Computer Graphics Techniques (JCGT), 10(1):1–24, 2021. http:\/\/jcgt.org\/published\/0010\/01\/01\/.])
#refentry("[2]", [Akenine-Möller, T., Nilsson, J., Andersson, M., Barré-Brisebois, C., Toth, R., and Karras, T. Texture level-of-detail strategies for real-time ray tracing. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 20, pages 321–345. Apress, 2019.])
#refentry("[3]", [Belcour, L., Yan, L.-Q., Ramamoorthi, R., and Nowrouzezahrai, D. Antialiasing complex global illumination effects in path-space. ACM Transactions on Graphics, 36(4):75b:1–75b:13, 2017. DOI: 10.1145\/3072959.2990495.])
#refentry("[4]", [Benty, N., Yao, K.-H., Foley, T., Kaplanyan, A. S., Lavelle, C., Wyman, C., and Vijay, A. The Falcor real-time rendering framework. https:\/\/github.com\/NVIDIAGameWorks\/Falcor, 2017.])
#refentry("[5]", [De Greve, B. Reflections and refractions in ray tracing. https:\/\/graphics.stanford.edu\/courses\/cs148-10-summer\/docs\/2006--degreve-- reflection\_refraction.pdf, 2006.])
#refentry("[6]", [Elek, O., Bauszat, P., Ritschel, T., Magnor, M., and Seidel, H.-P. Progressive spectral ray differentials. Computer Graphics Forum, 33(4):113–122, Oct. 2014. DOI: 10.1111\/cgf.12418.])
#refentry("[7]", [Heitz, E. Sampling the GGX distribution of visible normals. Journal of Computer Graphics Techniques, 7(4):1–13, 2018. http:\/\/jcgt.org\/published\/0007\/04\/01\/.])
#refentry("[8]", [Igehy, H. Tracing ray differentials. In Proceedings of SIGGRAPH 99, pages 179–186, 1999.])
#refentry("[9]", [Stam, J. An illumination model for a skin layer bounded by rough surfaces. In Eurographics Workshop on Rendering, pages 39–52, 2001.])
#refentry("[10]", [Walter, B., Marschner, S. R., Li, H., and Torrance, K. E. Microfacet models for refraction through rough surfaces. In Rendering Techniques, pages 195–206, 2007.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
