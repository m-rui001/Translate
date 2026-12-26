// 第 42 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(42, [用于预测渲染的高效 GPU 光谱渲染])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  David Murray、Alban Fichet、Romain Pacanowski;Institut d’Optique Graduate School\/CNRS、INRIA
]
#heading(level: 2)[摘要]
当前 GPU 结合专用 API 使交互式路径追踪成为可能。精确可预测光传输模拟需要光谱渲染,尤其色散等现象,但光谱渲染需比传统 RGB 管线更大的资产;新型显卡板载内存增加使加载大资产到 GPU 成为可能,光谱渲染因此可行。本章描述光谱渲染优势,给出在 GPU 上实现光谱路径追踪器的方法,并提出处理精细采样光谱或大场景时限制内存影响的方案。

#heading(level: 2)[42.1　动机]
如今游戏与电影业持续增长使计算机生成图像常见;娱乐业图像越来越真实,但其三刺激(tristimulus)渲染不适合某些领域。建筑与汽车需预测渲染以在生产前评估产品视觉质量;预测渲染需光传输的光谱模拟,可产生波长相关复杂效果,如色散(图 42-1)、偏振、虹彩、乳光乃至荧光。相比三刺激,光谱渲染通常缺点是慢、资产内存大(每波长描述资产使场景内存剧增)。CPU 光谱渲染引擎有学术界 ART \[25\]、PBRT v3 \[23\]、Mitsuba \[11\] 及工业界 Manuka \[8\],但非主流;多数 GPU 渲染器基于 RGB(Iray \[14\]、Cycles \[3\]);越来越多学术光谱渲染器利用 GPU(Mitsuba 2 \[18\]、PBRT v4 \[22\]、Malia \[5\])。历史上 GPU 计算增长快于 CPU 但内存更受限;近年专用光追硬件(RTCore)与 API(OptiX \[20\]、DXR、Vulkan Ray Tracing \[24\])使交互帧率光谱渲染成为可能,可构建带光谱渲染能力的预可视化工具。

#note([脚注 1:三刺激渲染器仅用三个颜色通道计算光传输,定义颜色的色彩空间(如 RGB、HSV)可任意选择。])
#fig([图 42-1], [只有光谱渲染器才能准确模拟波长相关效果产生的丰富色彩。], image("../figures/ch42_fig01.png", width: 11.98cm))

本章通过开源方案 Malia \[5\] 介绍 GPU 高效光谱渲染。Malia 可离线生成光谱图(仍用 GPU)或用渐进渲染与 OpenGL 帧缓冲交互预可视化。42.2 节概述三刺激理论局限;42.3、42.4 节解释并评估 Malia 的 GPU 光谱渲染技术方案;42.5 节展示性能与扩展;42.6 节讨论未来工作。

#heading(level: 2)[42.2　光谱渲染导论]
三刺激渲染器中所有反射与光照颜色值都是三刺激;若源自光谱数据,积分到三刺激在渲染前完成,这是主要局限(42.2.1)。实际值直接以 XYZ 或 RGB 提供。光谱渲染器按波长工作(42.2.2),覆盖整个可见光谱;反射与光照值直接作光谱数据无需变换,必要时最终光谱可按相关传感器模型转到特定色彩空间(42.2.3)。

#heading(level: 3)[42.2.1　三刺激渲染的局限]
光传输前的积分是三刺激核心局限,式 42.1 示此近似:

#note([每次进一步反弹都要相乘。])
#fig([图 42-2], [两个经典光源 D65(上)与 HP1(下)下光谱与三刺激渲染的直接光照比较。光谱渲染最后把光谱转 RGB;三刺激渲染则……], image("../figures/ch42_fig02.png", width: 11.98cm))
#note([在求值前把反射率与光照值都转为三刺激;再相乘得最终颜色;此近似产生图 42-2 中 ΔE\*2000 所示可观察差异。])
#align(center, image("../figures/ch42_eq03.png", width: 12.95cm))
#note([光谱渲染 三刺激渲染])
#align(center, image("../figures/ch42_eq04.png", width: 12.34cm))
式 42.1 中归一化因子 $N_m$ 意味着三刺激反射率仅当 $L_(e)=L^m_(e)($即测量与渲染用完全相同光源)才正确,否则出现差异(图 42-2);场景用多个不同光源时很常见,全局光照会放大差异 \[7\]。因三刺激近似,尖锐功率分布(图 42-3a 的 HP1 高压蒸气灯)会被低估或高估;每次反射反弹都因破坏能量守恒累积误差,产生错误结果(图 42-3)。

#fig([图 42-3], [三刺激渲染器引入的差异在全局光照场景更普遍,导致明显颜色与强度差,尤其窄光谱光源(HP1 高压蒸气灯)照明的 Cornell box。], image("../figures/ch42_fig05.png", width: 11.98cm))
被低估或高估;每次反射反弹都因破坏能量守恒累积误差。

#heading(level: 3)[42.2.2　光谱渲染基础]
固定波长采样是最简单方案:渲染开始确定一组离散波长,路径追踪器只用这些波长,资产管理简单;但常产生严重视觉颜色瑕疵(光谱走样),尤其波长相关路径(折射射线)只探索离散路径子集(图 42-4a)。避免光谱走样需在蒙特卡洛积分中考虑光谱域(Evans 与 McCool \[6\]):本章在两个固定波长间隔内抖动所处理波长以覆盖光谱域(图 42-4b),称该间隔为光谱桶;为进一步减少走样,所得值可按任意滤波核分配到相邻桶(如线性插值,图 42-4c)。

#heading(level: 3)[42.2.3　光谱渲染器输出]
光谱渲染器可输出光谱图、颜色图或两者,取决于应用。颜色图需在特定色彩空间累积样本

#fig([图 42-4], [场景含色散玻璃棱镜(折射率依赖波长,42.4 节详述)。(a) 用离散波长集,仅探索可能路径子集,产生明显光谱条带瑕疵。], image("../figures/ch42_fig06.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 42-5　。]
#note([只探索部分路径;(b) 每样本在桶内抖动波长并把辐射度累积到最近桶,球面反射中仍可见桶间过渡条带;(c) 用不同核累积到邻桶,进一步减轻硬过渡。])
(在累积前转换样本),主要优点是结果对该色彩空间最准确,缺点是难以转到其他色彩空间。光谱图则"色彩空间无关",含 SPD 可转任意色彩空间(显示或打印),缺点是额外存储(每桶一层图像)。交互渲染器可内部生成光谱图同时实时转颜色显示。光谱图存储物理单位,对预测渲染尤其理想,也可作为光谱渲染器输入。需注意光谱图分发光型(能量∈\[0,∞))与反射型(反射率\/衰减∈\[0,1\]);转色彩空间流程不同(图 42-5):反射型需先乘光源 SPD 再转三刺激。

#fig([图 42-5], [光谱图典型转换管线。反射型光谱图须在转三刺激前乘光源 SPD,以给出特定照明条件下的反射预览。], image("../figures/ch42_fig07.png", width: 11.99cm))
我们渲染器用光谱输出:保留完整辐射量,渲染后能模拟不同传感器(如 Ximea \[4\])捕获同场景。需光谱渲染的情形:；目标颜色准确且与场景光源无关;；结果用于多种未知显示设备(需色彩空间无关图);；渲染涉及波长的效果(色散、偏振等)。

#heading(level: 2)[42.3　GPU 上的光谱渲染]
GPU 光谱渲染主要挑战是内存有限:光谱资产比三刺激大,常无法全部以完整光谱分辨率驻留显存,需频繁主机-设备传输;显存、传输、计算时间间平衡对高效渲染关键,预测交互渲染尤甚(42.5 节)。实现选择受当前硬件限制指导:先用单波长\/射线方案介绍各策略,再用复用(每射线多波长)提高 GPU 效率,并说明如何避免从三刺激迁移来的波长沙坑。


#heading(level: 3)[42.3.1　GPU 上单波长渲染的光谱采样]
CPU 到 GPU 光谱路径追踪的主要难点是正确采样光谱域:GPU 分派需求使逐射线采样不再高效;若场景能放下,所有资产须以完整光谱分辨率驻留显存,否则每采样新波长都要更新 GPU 内存中全部资产。GPU 单波长渲染三个方案:1. 逐波长上传资产:CPU 采样随机波长,上传该波长全部资产到 GPU;内存友好但 CPU-GPU 交换昂贵(每波长一次),虽低效但无偏,作参考方案。2. 固定波长上传资产:顺序处理固定光谱桶集合,每次仅上传该桶周围资产到显存,只用中心波长(固定采样),可能光谱走样(42.2.2、图 42-4a)。3. 桶边界上传资产:顺序处理桶,上传每个桶上下边界资产(图 42-7);GPU 上采样偏移 ξ∈\[0,1\] 抖动桶内波长,线性插值资产;可连续波长采样且限制传输次数。注意对分辨率高于桶数的表列数据有潜在偏差。

#fig([图 42-6], [(a) 单波长与 (b,c) 复用方法收敛比较。复用收敛更快:(c) 同每像素射线数,(b) 同时间;场景仅金属材质(导体),渲染图 512×512。], image("../figures/ch42_fig08.png", width: 13.93cm))
#align(center, image("../figures/ch42_eq09.png", width: 11.79cm))

下面详述复用渲染的边界资产管理;单波长同理,只是逐桶处理。

#heading(level: 3)[42.3.2　波长复用]
复用可极大提高效率:单条射线携带多个波长(光谱)而非单波长,既减少昂贵求交计算,又减少 BRDF 重要性采样与求值事件。给单波长路径追踪加简单复用支持很直接:一条射线一次携带多个波长,所有计算向量化;光传播与波长无关时(无折射材质)显著改善收敛(图 42-6)并减少颜色噪声。该方案适合 GPU,可视为 Wilkie 等 \[26\] Hero 波长光谱采样(HWSS)的二叉版本。

#fig([图 42-7], [所提管线概览。先确定各光谱桶边界,再上传边界资产到 GPU;每样本用随机偏移 ξ 在 \[λ₋,λ₊\] 内抖动波长,表列资产……], image("../figures/ch42_fig10.png", width: 12.49cm))

#heading(level: 3)[HWSS 还计算并存储当前路径对所传波长有效的概率,以高效处理波长相关散射介质(参与介质、荧光元素)。]
42.3.3 用复用强制连续光谱采样

#align(center, image("../figures/ch42_eq11.png", width: 11.38cm))
#note([用相邻边界线性插值求值,再累积到表示请求波长的光谱缓冲并滤波减轻条带;最后按请求把累积缓冲传回 CPU 保存光谱图。])
这对表列资产会引入小偏差,但节省大量数据传输;对解析光谱,或资产光谱分辨率低于最终图像分辨率一半(奈奎斯特–香农采样定理)时完全无偏。

#heading(level: 2)[上传资产到 GPU]
对 N 个连续桶 $B_(n)∈[0,N −1]($中心为请求波长 $λ_("Bn")),$上传上下边界 λ⁻_n、λ⁺_n 的资产(图 42-7),形式为满足能量守恒的平均值:

#align(center, image("../figures/ch42_eq12.png", width: 12.27cm))
相邻桶时每资产上传 $N + 1$ 个光谱元素，因 $B_(n−1)$ 上界匹配 $B_n$ 下界：$λ⁺_n = λ⁻_(n+1) = λ_(B_n) − Δ_(B_n) / 2$（42.3），其中 $Δ_(B_n) = λ_(B_(n+1)) − λ_(B_n)$。此时每资产有 $N + 1$ 个值,但整个渲染仍每射线传播 N 个波长;每个波长用 GPU 上 N+1 值中的两个插值。非连续桶时(42.5.3 节)不适用。

#heading(level: 2)[波长选择]
每条新射线在每桶上下边界间采样偏移 $ξ ∈ [0, 1]$，故每条新射线探索不同波长子集：$λ_n^ξ = λ⁻_n + ξ (λ⁺_n − λ⁻_n)$（42.4）。

#fig([图 42-8], [渲染样本后能量累积到相邻桶;用三角核累积偏移样本并衰减光谱条带。], image("../figures/ch42_fig13.png", width: 11.98cm))
#heading(level: 2)[在光谱桶中累积]
算出射线各波长辐射度 $L_e$ 后累积到最终图像;为减轻条带用三角核把能量分配到相邻桶(图 42-8)。权重:

#heading(level: 3)[42.3.4　小结]
本节先给出光谱采样策略及其质量与 GPU 约束下的优缺点;说明如何通过复用减少 CPU-GPU 传输提高性能;最后用累积滤波减少光谱条带。方法可扩展为完整 HWSS(为各波长加路径概率,增加计算与内存),也可用更复杂滤波进一步减少条带。

#heading(level: 2)[42.4　半透明材质的复用]
复用主要局限在半透明材质,即任何光几何路径依赖波长的材质\/介质。如 Wilkie 等 \[26\] 所述,这会迫使复用渲染器退回单波长模式。本节给出射线命半透明材质时提高复用效率的方法(半透明是最常见波长相关材质):先回顾为何难处理并示局限,再给部分克服方案。

#heading(level: 3)[42.4.1　半透明材质的局限]
波长尺度上各介质光学行为由折射率(IOR)刻画,这是无量纲数,表示介质对光速的影响;复 IOR:n(λ)=η(λ)+jκ(λ) (42.7),κ 表示吸收。κ≫η 为导体(金属),主要反射或吸收几乎不透视;η≫κ 为电介质(玻璃),反射、吸收、透射。光波换介质时几何路径按 Snell–Descartes 定律改变$:n_(i)(λ)sin θ_(i)=n_(t)(λ)sin θ_(t)↔ sin θ_(t)=n_(i)/n_(t) sin θ_(i) (42.8),θ_(i)$ 入射角$,θ_(t)$ 透射角。给定 $θ_(i),θ_(t)$ 间接依赖波长(经 IOR),即一对一 $(θ_(i),θ_(t))$ 只对特定波长有效。复用要求光路对射线携带的所有波长有效,故透射事件不能直接用。

#note([脚注 4:IOR 定义及其对光行为的含义详见 Eugene Hecht《Optics》\[10\]。])
#fig([图 42-9], [三个每波长 IOR 恒定的半透明材质场景收敛比较。场景中复用方法 (b,c) 所需大量抽取事件引入颜色噪声,但复用仍有收益。], image("../figures/ch42_fig14.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 42-9　注意此选择可在线完成。]

穿过透明材质时渲染须退回单波长传播(入射光谱抽取到单波长 \[6\]);随机选波长会使该类材质重现颜色噪声(图 42-9)。抽取可在线进行,

使无透射的光路保持复用,复用仍表现良好。克服剩余颜色噪声的选项是把复用射线分成多条单波长射线(各有几何方向 \[6\]),但分支在 CPU 路径追踪中因潜在指数工作量不推荐,GPU 更糟(计算单元比 CPU 核更易过载,显著增加时间)。

#heading(level: 3)[42.4.2　对传播波长的重要性采样]
对(即使微)着色电介质,更 GPU 友好的方法是在选择保留波长时做重要性采样。理论上着色来自 IOR(实虚部,表面 Fresnel 方程)及介质中颗粒类型与浓度。计算介质颗粒引起的光谱衰减最常用 Bouguer–Beer–Lambert 定律 $T_("BBL")(λ,l)=e^(−σ(λ)l) (42.9),l$ 为光在介质中传播距离(米),σ(λ)=4πκ(λ)\/λ (42.10)。为选透射波长,我们对固定距离 l 从透射函数 $T(λ)=T_("BBL")(λ,1) · T_("user")(λ) (42.11)$ 构建一维累积分布函数$("CDF"),T_("user")$ 为用户额外衰减率以控制介质吸收波长;CDF 仅依赖波长,内存很小。完整重要性采样流程:1. 每种材质由 T(λ) 建 CDF(CPU 预处理);2. 射线遇透明材质时在 GPU 上在线反转 CDF 采样波长 λ=CDF⁻¹(x∈\[0,1\]);3. 应用相应 pdf(λ)=T(λ)\/∫T(λ)dλ;4. 只用采样 λ 传播透射射线。对 GPU 路径追踪,仅第一步在加载场景时 CPU 执行,其余在 GPU,无额外 CPU-GPU 交换。若透射率无显著变化,仍宜直接均匀采样(重要性采样接近均匀)。

计算介质颗粒引起光谱衰减最常用的是 Bouguer–Beer–Lambert 定律。

#note([脚注 5:忽略薄层干涉,此时 Bouguer–Beer–Lambert 定律不再成立(见 Mayerhöfer 等 \[16\]);脚注 6:实现中以 1 nm 分辨率计算 CDF,距离取任意常数。])
#fig([图 42-10], [不同半透明着色材质场景的波长重要性采样过程比较。用重要性采样 (b,c 右侧) 比均匀采样 (b,c 左侧) 收敛更快。], image("../figures/ch42_fig15.png", width: 11.98cm))
#note([侧)选择传播波长;注意均匀采样仍优于单波长法,因复用反射;所有图 512×512,在 RTX 3070 上渲染,32 个波长均匀分布于 380–750 nm。])
图 42-10 显示重要性采样在另一难场景有用:相同时间方差大减,复用仍优于单波长。最准确的重要性采样还应考虑入射方向、到出射点距离与 Fresnel 透射项,留待未来研究其收益是否值得额外成本。

#heading(level: 3)[42.4.3　小结]
本节展示复用即使对电介质等严格路径相关材质也能提高性能:用重要性采样选波长可大幅减少颜色噪声,只每种透明材质在加载时简单预计算一次,几乎无 CPU-GPU 交换。也可与 HWSS 结合:不在初始发射选 Hero 波长,而在首次散射事件选;若该事件是电介质相交,可改善 HWSS 在单波长模式下效率。


#heading(level: 2)[42.5　迈向实时性能]
家用台式机上用三刺激做实时蒙特卡洛路径追踪已很难;若聚焦复杂材质预测精确渲染(几乎必须光谱),因内存限制与更重负载更难,还要在线光谱转 RGB 后处理。本节展示有限波长数与完全复用方法有望在光谱足够准确下达到交互帧率,并说明在计算或内存受限时有用的简单工具。

#heading(level: 3)[42.5.1　复用交互式光谱渲染]
复用是实现高效渐进交互渲染或实时光谱路径追踪的关键。我们用 Malia \[5\](当前基于 OptiX \[20\])给出结果:Malia 是学术路径追踪器,设计为预测精确渲染,完全支持实测与表列材质(BRDF 采集);未必如生产版本优化。结果与 RGB 等价实现(同管线只换资产管理)比较相对性能。图 42-11 显示 16 波长对许多日常真实材质甚至复杂材质可能足够(部分光谱见图 42-13):对不使用特殊复杂光谱材质(荧光、干涉材料如衍射光栅或光子晶体,见 Joannopoulos 等 \[13\])的大多数应用,16 波长绰绰有余。

#note([脚注 7:30–60 收敛帧\/秒,路径长度最多 10 次反弹。])
#fig([图 42-11], [用 CIE ΔE\*2000 比较处理光谱桶数影响(收敛渲染)。常见材质(如 MacBeth 色卡与桌子)最少 16 桶即可令人满意,32 桶近完美;但……], image("../figures/ch42_fig16.png", width: 11.98cm))
#note([对复杂材质(如 Lucy,见图 42-13)16 桶可能不够;此类场景 8 波长均不够;参考:同场景 RGB 每像素一射线需 6 ms(960×540),即 167.63 rays\/pixel\/s;渲染时间与处理波长数近线性;性能数据以 rays\/pixel\/s 给出,越高越好;所有图在 RTX 3070 上生成,波长均匀分布于 380–750 nm。])

#heading(level: 3)[注意该结论仅考虑人眼观察,数字传感器精细光谱分辨率时未必成立。图 42-11 也给出以每像素每秒射线数计的渲染时间:简单场景如桌子(与探针,图 42-6)可快速渲染多达 32 rays\/pixel,图像足够收敛以高效降噪;若配合高性能降噪后处理,目标约 10 真实帧\/秒可能现实(42.6 节)。]
42.5.2 交互性:空间细分

#fig([图 42-12], [若上述技术仍不足达交互,把负载集中到部分像素是实时 RGB 渲染器常用方法,光谱同理。Malia \[5\] 分两步:先在 OptiX 缓冲内定义小方形 tile(通常 4 或 9 像素);每 tile 处理一射线而非每像素,射线空间起点在 tile 内抖动,最终值存入对应像素;同步 OptiX 缓冲到 OpenGL 帧缓冲显示时,用简单加权平均(权重为光谱积分辐射度,即 XYZ 中间值的 Y 通道)把 tile splat 填充(图 42-12)。因 tile 内抖动,OptiX 缓冲内容(可保存)仍以完整原始空间分辨率填充。自适应大小方形 tile 加 splat 易减少每帧负载;更高级方法只要只作用于主射线空间分布也可用于光谱(如 Guo 等 \[9\] 路径引导聚焦重要像素,Antwerpen 等 \[1\] 多 GPU 负载均衡)。], image("../figures/ch42_fig17.png", width: 11.98cm))
图 42-12 Splatting 过程。为提高交互性,交替渲染 tile 中某一像素以降低空间分辨率;OptiX 缓冲仍保持全分辨率以便导出所需分辨率。

空间细分虽减少每帧负载提高交互,但额外主机调用与逐帧后处理显著降低总体效率。

42.5.3 有限内存:多光谱通道

#heading(level: 2)[内存限制一次处理的光谱桶数;桶数也影响交互(每帧更多光谱样本更慢)。有两种选择:]
1. 连续桶渲染:按顺序渲染桶,用多通道覆盖整个光谱域;内存最小(桶上界与下个下界共享值),一次 N 桶只需上传 N+1 资产(42.3 节);但不利于快速预览,所有通道完成才能颜色预览。2. 交错渐进桶渲染:为改善交互,即使首批通道也希望颜色改善:渲染桶均匀分布在整个光谱域,每通道提高颜色精度;但两桶不再共享边界,一次 N 桶需上传 2N 资产。连续桶渲染原始性能最佳,适合离线;交错渐进适合交互时优先颜色精度而非原始性能以快速预览。

#heading(level: 2)[42.6　讨论]
本节讨论光谱渲染开放问题与可在生产环境测试实现的方案。

#heading(level: 3)[42.6.1　高效光谱资产管理]
GPU 内存可能是光谱渲染主要约束,尤其含大量纹理材质、环境贴图或表列光谱 BSDF 的场景,内存管理棘手;反复上传大量纹理\/缓冲影响大(大资产可达数秒)。可减少处理波长数或如 42.5 节用子采样绕过,代价是效率。对反射纹理另一直接方案是用解析表示。目前 Malia 中光谱纹理是多层图像存各波长值,暴力方案保证尖锐光谱分布材质准确;但许多日常材质无尖锐光谱,把光谱投影到合适基(Jakob 与 Hanika \[12\]、Otsu 等 \[19\] RGB uplifting、Peters 等 \[21\] 有界反射光谱)并在线重建可能足够省内存,代价是预处理资产;可把省下显存用于尖锐分布资产(难 uplifting)的完整分辨率;对很平滑资产若更重性能也可直接降采样。需更多研究确定光谱精度与逐材质内存管理(全分辨率、降采样、RGB uplifting 等)的良好权衡。图 42-13 示意:玻璃吸收光谱足够尖锐,与纯 RGB 渲染差异显著,但可用简单高斯解析描述更省内存;Lucy 塑像是手工 IOR 的电介质(可能不存在但具艺术特征),尖锐光谱无简单轻量表示;龙有两个手工导体,尖锐光谱在 RGB 中表现不佳(图 42-11)。
#heading(level: 3)[42.6.2　降噪]

#fig([图 42-13], [降噪是当前实时蒙特卡洛路径追踪最流行选择:即便高效 RGB 渲染器加高端台式机,也难达 30 张收敛图\/秒;但若能高效降噪低样本含噪图即可。光谱渲染同理可尝试用实时 RGB 降噪器处理光谱转出的 RGB 图,但须确保 RGB 算法能正确处理波长相关特征与光谱渲染产生的颜色噪声;需研究兼容性、扩展 RGB 降噪器到光谱域或提出快速光谱降噪器。目前对光谱图像降噪的担忧只针对预测渲染;娱乐用途若需光谱特征,可用非预测友好降噪:如 Liu 等 \[15\] 能高效降噪仅 1–2 rays\/pixel 的渲染,但通过调整光传输积分内建降噪引入数学偏差;这类方法对光谱友好(集成在光传输中)但因偏差非预测精确。], image("../figures/ch42_fig18.png", width: 12.38cm))
#note([图 42-13 图 42-11 场景,示龙、Lucy 塑像与探针的强光谱依赖;这些尖锐分布可能需预处理以更高效存于 GPU,尤其若空间变化。])

#heading(level: 2)[42.7　结论与展望]
本章介绍光谱渲染,说明在需颜色准确或处理特定物理效果(色散、偏振、荧光)时的用途;说明三刺激光传输局限;给出 GPU 上高效光谱渲染管线,限制内存使用与设备-主机交换;给出在保留预测性同时提高交互的优化。因采用仍早,光谱渲染在娱乐业仍是小众,但近年因计算能力与内存增长日益流行;我们相信尽管有内存与带宽挑战,光谱渲染会在 GPU 渲染中引起更多兴趣,GPU 渲染为预测渲染提供光谱与交互兼备的高效途径,近期学术光谱渲染器已领先。

#heading(level: 2)[致谢]
本工作由法国国家研究署 VIDA 项目(ANR-17-CE23-0017)与新阿基坦大区 SIMOREVA-360 资助。HDR 环境贴图由 HDRI Haven \[27\] 免费提供并用自研工具转光谱 HDR 图;原浴室场景由 McGuire \[17\] 建模,材质经调整修改把 RGB 场景转光谱;龙模型免费取自 Bitterli 资源 \[2\]。

#heading(level: 2)[参考文献]
#refentry("[1]", [Antwerpen, D. v., Seibert, D., and Keller, A. A simple load-balancing scheme with high scaling efficiency. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 127–133. Apress, 2019. DOI: 10.1007\/978-1-4842-4427-2\_10.])
#refentry("[2]", [Bitterli, B. Rendering resources. https:\/\/benedikt-bitterli.me\/resources\/, 2016.])
#refentry("[3]", [Blender Foundation. Cycles. https:\/\/www.cycles-renderer.org\/, 2021.])
#refentry("[4]", [Caredda, C., Mahieu-Williame, L., Sablong, R., Sdika, M., Guyotat, J., and Montcel, B. Optimal spectral combination of a hyperspectral camera for intraoperative hemodynamic and metabolic brain mapping. Applied Sciences, 10(15):5158:1–5158:23, 2020. DOI: 10.3390\/app10155158.])
#refentry("[5]", [Dufay, A., Murray, D., Pacanowski, R., et al. The Malia rendering framework. https:\/\/pacanows.gitlabpages.inria.fr\/MRF, 2019.])
#refentry("[6]", [Evans, G. F. and McCool, M. D. Stratified wavelength clusters for efficient spectral Monte Carlo rendering. In Proceedings of the Graphics Interface 1999 Conference, June 2-4, 1999, Kingston, Ontario, Canada, pages 42–49, 1999. http:\/\/graphicsinterface.org\/wp-content\/uploads\/gi1999-7.pdf.])
#refentry("[7]", [Fascione, L., Hanika, J., Fajardo, M., Christensen, P., Burley, B., and Green, B. Path tracing in production—Part 1: Production renderers. In ACM SIGGRAPH 2017 Courses, 13:1–13:39, 2017. DOI: 10.1145\/3084873.3084904.])
#refentry("[8]", [Fascione, L., Hanika, J., Leone, M., Droske, M., Schwarzhaupt, J., Davidovic, T., Weidlich, A., and Meng, J. Manuka: A batch-shading architecture for spectral path tracing in movie production. ACM Transactions on Graphics, 37(3):31:1–31:18, 2018. DOI: 10.1145\/3182161.])
#refentry("[9]", [Guo, J. J., Bauszat, P., Bikker, J., and Eisemann, E. Primary sample space path guiding. In Proceedings of the Eurographics Symposium on Rendering: Experimental Ideas and Implementations, pages 73–82, 2018. DOI: 10.2312\/sre.20181174.])
#refentry("[10]", [Hecht, E. Optics. Pearson, 5th edition, 2016.])
#refentry("[11]", [Jakob, W. Mitsuba 2: Physically based renderer. http:\/\/www.mitsuba-renderer.org, 2010.])
#refentry("[12]", [Jakob, W. and Hanika, J. A low-dimensional function space for efficient spectral upsampling. Computer Graphics Forum (Proceedings of Eurographics), 38(2):147–155, Mar. 2019. DOI: 10.1111\/cgf.13626.])
#refentry("[13]", [Joannopoulos, J. D., Johnson, S. G., Winn, J. N., and Meade, R. D. Photonic Crystals: Molding the Flow of Light. Princeton University Press, 2nd edition, 2008.])
#refentry("[14]", [Keller, A., Wächter, C., Raab, M., Seibert, D., van Antwerpen, D., Korndörfer, J., and Kettner, L. The iray light transport simulation and rendering system. In ACM SIGGRAPH 2017 Talks, 34:1–34:2, 2017. DOI: 10.1145\/3084363.3085050.])
#refentry("[15]", [Liu, E., Llamas, I., Cañada, J., and Kelly, P. Cinematic rendering in UE4 with real-time ray tracing and denoising. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 289–319. Apress, 2019. DOI: 10.1007\/978-1-4842-4427-2\_19.])
#refentry("[16]", [Mayerhöfer, T. G., Pahlow, S., and Popp, J. The Bouguer–Beer–Lambert law: Shining light on the obscure. ChemPhysChem, 21(18):2029–2046, 2020. DOI: https:\/\/doi.org\/10.1002\/cphc.202000464.])
#refentry("[17]", [McGuire, M. Computer graphics archive. https:\/\/casual-effects.com\/data, 2017.])
#refentry("[18]", [Nimier-David, M., Vicini, D., Zeltner, T., and Jakob, W. Mitsuba 2: A retargetable forward and inverse renderer. ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia), 38(6):203:1–203:17, Dec. 2019. DOI: 10.1145\/3355089.3356498.])
#refentry("[19]", [Otsu, H., Yamamoto, M., and Hachisuka, T. Reproducing spectral reflectances from tristimulus colours. Computer Graphics Forum, 37(6):370–381, 2018. DOI: https:\/\/doi.org\/10.1111\/cgf.13332.])
#refentry("[20]", [Parker, S. G., Bigler, J., Dietrich, A., Friedrich, H., Hoberock, J., Luebke, D., McAllister, D., McGuire, M., Morley, K., Robison, A., and Stich, M. OptiX: A general purpose ray tracing engine. ACM Transactions on Graphics, 29(4):66:1–66:13, July 2010. DOI: 10.1145\/1778765.1778803.])
#refentry("[21]", [Peters, C., Merzbach, S., Hanika, J., and Dachsbacher, C. Using moments to represent bounded signals for spectral rendering. ACM Transactions on Graphics, 38(4):136:1–136:14, July 2019. DOI: 10.1145\/3306346.3322964.])
#refentry("[22]", [Pharr, M. PBRT version 4. https:\/\/github.com\/mmp\/pbrt-v4, 2020.])
#refentry("[23]", [Pharr, M., Jakob, W., and Humphreys, G. Physically Based Rendering: From Theory to Implementation. Morgan Kaufmann, 3rd edition, 2016.])
#refentry("[24]", [Subtil, N. and Werness, E. NVIDIA RTX: Enabling Ray Tracing in Vulkan. Presentation at GPU Technology Conference, https:\/\/on-demand.gputechconf.com\/gtc\/2018\/presentation\/s8521-advanced-graphics- extensions-for-vulkan.pdf, March 27, 2018.])
#refentry("[25]", [The ART development team. The Advanced Rendering Toolkit. https:\/\/cgg.mff.cuni.cz\/ART, 2018.])
#refentry("[26]", [Wilkie, A., Nawaz, S., Droske, M., Weidlich, A., and Hanika, J. Hero wavelength spectral sampling. In Proceedings of the 25th Eurographics Symposium on Rendering, pages 123–131, 2014. DOI: 10.1111\/cgf.12419.])
#refentry("[27]", [Zaal, G., Majboroda, S., and Mischok, A. HDRI Haven. https:\/\/hdrihaven.com\/.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
