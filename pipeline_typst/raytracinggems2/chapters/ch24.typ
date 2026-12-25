// 第 24 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(24, [用蓝噪声实现光线追踪软阴影])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Alan Wolfe NVIDIA
]
#heading(level: 2)[摘要]
光线追踪几乎与噪声同义。重要性采样与低差异序列可加速收敛减少噪声,降噪器可事后去噪,但有时仍负担不起所需射线数。若不能增加射线,次优选择是让噪声更难看见、更易去除。本章讨论在光线追踪软阴影中用蓝噪声实现这些目标,概念也可推广到几乎所有光追技术。

#heading(level: 2)[24.1　引言]
硬件加速光追早期,射线预算处于最低点;即使预算增长,也会被更新技术吃掉。低样本光追将长期热门。虽有许多充分利用每条射线的技术(重要性采样、低差异序列),蓝噪声独特之处在于目标不是减少噪声,而是让它更难看见、更易去除。蓝噪声与低差异序列是近亲,都旨在把样本点均匀分布到采样域,与白噪声的团块与空洞相对(图 24-1):团块给冗余数据,空洞缺数据;蓝噪声通过空间上大致均匀避免团块与空洞。两者非互斥,但本章聚焦蓝噪声;更全面理解现代采样技术也应考虑低差异序列。规则网格覆盖看似好,但点间对角距离比非对角长约 40%,各向异性,结果依赖被采样对象朝向;改为蜂窝六边形晶格仍可能走样,且收敛未必优于规则网格。蓝噪声收敛率约同白噪声但起始误差更低(图 24-2)。其威力不在于消除误差,而在于让误差更难看见、更易去除:走样低,随机化(噪声)只在高频(图 24-3)。

#fig([图 24-1], [1024 个样本数组。从左到右:规则网格、白噪声、蓝噪声、Halton 序列。样本团块冗余,间隙丢失信息,图案造成走样。], image("../figures/ch24_fig01.svg", width: 11.98cm))
#fig([图 24-2], [用 256 样本积分两个函数,绝对误差对 1000 次运行平均。左:高斯函数裁剪;右:对角阶跃函数。规则与六边形网格非渐进,只画最终误差。], image("../figures/ch24_fig02.png", width: 12.01cm))
现代采样技术也应考虑低差异序列。你可能认为规则网格覆盖好……

#fig([图 24-3], [1024 个点:蓝噪声样本(左)与离散傅里叶变换(DFT,中左)显示低频衰减;白噪声样本(中右)与 DFT(右)含全部频率。], image("../figures/ch24_fig03.svg", width: 12.47cm))
与其他序列相比更易去除。它通过低走样和仅在高频随机化实现。

#heading(level: 2)[24.2　概述]
24.3 节详述蓝噪声样本,24.4 节蓝噪声掩码,24.6 节从数字信号处理角度看蓝噪声,24.7 节用样本与掩码做光追软阴影;24.8 节比较 Jimenez \[21\] 专为 TAA \[23\] 设计的交错梯度噪声(IGN),24.9 节用 FLIP 感知误差度量比较。

#heading(level: 2)[24.3　蓝噪声样本]
二维蓝噪声样本是方形内随机但填充良好、大致均匀(常为环面)的点(图 24-3),也可在其他域分布,如球面上覆盖全球面的随机均匀点,亦可视为蓝噪声分布的单位向量,向量相似度为负点积而非表面距离。

#fig([图 24-4], [Mitchell 最佳候选算法。ToroidalDistance() 为所用相似度度量。], image("../figures/ch24_fig04.svg", width: 11.98cm))
一般而言蓝噪声样本可视为 v=f(N) 形式,N 为样本整数索引,v 可为标量、点、向量或任何定义了相似度度量的采样域内对象。Mitchell 最佳候选算法 \[15\] 能生成高质量蓝噪声样本,只需能生成均匀随机样本并定义样本对相似度度量(伪代码见图 24-4);更现代算法见 de Goes 等 \[5\]。生成蓝噪声样本点通常计算昂贵,故常预计算作为运行时常量;预计算可花更多时间做更好样本而运行时低成本。更快的 dart throwing 算法与 Mitchell 最佳候选比较见图 24-5,结果不等价。最佳候选生成渐进蓝噪声,即从索引 0 起任意长度都是蓝噪声。

#fig([图 24-5], [1024 样本、100 次平均 DFT:最佳候选(左)与 dart throwing(右)。dart throwing 视觉上类似最佳候选(左半),但频率分析(右半)显示显著不同。], image("../figures/ch24_fig05.svg", width: 11.98cm))
更现代算法通常非渐进(需用全部样本才成蓝噪声),但可在生成后转为渐进;24.5 节 void and cluster 算法在流程中做到。渐进样本适用于运行时不知道要采多少样本(如方差大处多采):生成最大数量后运行时决定用多少。Reinert 等 \[19\] 的投影蓝噪声改进:二维蓝噪声单独看 x 或 y 值像白噪声;若采样竖直墙投影, y 值无关,只有 x 起作用;投影蓝噪声使所有轴对齐子空间投影也是蓝噪声。蓝噪声经重要性采样等变换后比其他序列更好保持性质 \[13\],如具有蓝噪声投影的 Sobol 序列 \[16\]。其他进展包括结合低差异序列积分速度与蓝噪声误差图案的工作 \[1, 10, 2, 12, 4\]。

#fig([图 24-6], [蓝噪声掩码(左)与 DFT(中左)显示低频衰减;白噪声掩码(中右)与 DFT(右)含全部频率。], image("../figures/ch24_fig06.svg", width: 11.98cm))

#heading(level: 2)[24.4　蓝噪声掩码]
另一类蓝噪声是蓝噪声掩码,常称蓝噪声纹理:相邻像素差异很大的图像(图 24-6)。最常见是每像素存单值的二维图,但不限于此,如每像素存单位向量的三维体积纹理等。一般形式 v=f(u),u 为任意维离散值,v 可为标量、点、向量等。可用 void and cluster 算法 \[22\] 生成(24.5 节详述),也可下载其制作纹理 \[17\]。蓝噪声纹理通常预生成、作普通纹理资产发布、运行时着色器读取,原因同样本:生成昂贵,预计算可更高质量且运行时低开销。

其他生成算法:Georgiev 与 Fajardo \[7\] 把纹理初始化为白噪声,若交换像素值能降低能量函数则交换,用模拟退火帮助达更好局部最优;可生成向量值蓝噪声,而 void and cluster 只限标量。另一种从白噪声高通滤波开始,但滤波后直方图不均,修正直方图又损害频率内容;可反复滤波并修直方图。这些替代法纹理与频域看似正确,但缺少 void and cluster 的重要性质:在任意阈值(如 10%)二值化后,留下的像素构成蓝噪声样本图案;这适合随机透明度,使通过 alpha 测试的像素呈蓝噪声分布。使用蓝噪声掩码时把纹理平铺屏幕作为逐像素随机数来源,相邻像素随机数差异大、结果差异大即蓝噪声;因无低频结构,平铺效果好。应用如量化到低比特深度:量化前加噪声可把色带瑕疵转为噪声更自然;用蓝噪声比白噪声更不显眼易去除,适用于 HDR 显示降位深及 G-buffer 字段(反照率颜色、法线等非颜色数据)量化。Kopf 等 \[14\] 有让蓝噪声分层一致缩放的技术;其他细节见《INSIDE 的渲染》\[8\],包括三角分布蓝噪声使误差图案更独立于信号、动画蓝噪声及处理高低端钳制区抖动的技巧。

Kopf 等 \[14\] 有让蓝噪声分层一致缩放的技术;其他细节见《INSIDE 的渲染》\[8\]。

#heading(level: 2)[24.5　VOID AND CLUSTER 算法]
该算法生成蓝噪声掩码,且阈值化后留下的像素构成蓝噪声样本点分布。步骤:1. 初始二值图案;2. 阶段 I:使图案渐进;3. 阶段 II:前半像素;4. 阶段 III:后半像素;5. 最终化纹理。算法需为每像素存是否开启及整数排序值,初始全关且排序无效。void 为低能量区(空隙),cluster 为高能量区;每个开启像素 p 按

可用多线程计算能量场加速(N 为纹理边长时计算全部像素为 O(N⁴));还可用纹理作能量场查找表,随像素开关迭代更新;且可忽略超过某半径的微小能量:按 σ 和阈值 t 算核直径(如 t=0.005 覆盖 99.5% 能量):

#heading(level: 3)[24.5.1　初始二值图案]
先生成开启不超过一半像素的初始二值图案(可用白噪声或几乎任何图案),再反复关闭能量最大 cluster 像素、开启能量最小 void 像素,直到两操作找到同一像素即收敛,初始图案成为蓝噪声分布。不超过一半是因为处理后半像素的逻不同于前半:前半逻辑适合稀疏点,后半适合密集点。

#heading(level: 3)[24.5.2　阶段 I:使图案渐进]
初始图案虽蓝噪声分布但无排序,需转为渐进序列:反复移除能量最高像素(最大 cluster),并给它排序为关闭后剩余开启像素数。完成后把初始图案像素重新开启;此时这些像素已有排序,构成有序渐进蓝噪声采样序列,准备进入阶段 II。


#heading(level: 3)[24.5.3　阶段 II:前半像素]
逐个开启像素直到一半像素开启:找能量最低像素(最小 void)开启,其排序为开启前已开启的像素数。

#heading(level: 3)[24.5.4　阶段 III:后半像素]
此时反转所有像素状态(开变关、关变开);反复找能量最大 cluster 关闭,排序为关闭前已关闭的像素数。当无关闭像素时结束,所有像素均有排序。

#heading(level: 3)[24.5.5　最终化纹理]
把所有排序值转为输出图像像素值:256×256 时排序 0–65535,8 位图像需重映射到 0–255,会产生重复值但每个像素值数量相等(各 256 次),即得高质量蓝噪声掩码纹理。

#heading(level: 2)[24.6　蓝噪声滤波]
渲染未收敛就停止会在图像中留下误差,用白噪声或蓝噪声等随机采样时误差为随机噪声图案,通常希望尽量去除。最常见去除噪声是模糊图像:数字信号处理中是低通滤波,让低频通过而削弱\/去除高频细节;最常见是用模糊核对图像卷积,等价于在频域把图像与核相乘再变回。图 24-7 中白噪声存在于所有频率,蓝噪声只在高频;图 24-8 为各模糊\/低通核的频域形状,模糊噪声即二者在频域相乘。

#fig([图 24-7], [噪声样本与掩码的噪声及 DFT。上:白噪声;下:蓝噪声。], image("../figures/ch24_fig07.svg", width: 11.98cm))
#fig([图 24-8], [各模糊\/低通滤波核的 DFT。从左上顺时针:box、à trous、disk、circular sinc、sinc、Gaussian。], image("../figures/ch24_fig08.png", width: 11.98cm))
白噪声乘任意核会留下呈该滤波器形状的白噪声,残余这些频率;要完全去除白噪声只能去除所有频率,渲染也什么都不剩。而蓝噪声乘高斯或 sinc 核可无噪,因为核白处蓝噪声黑、无重叠。含噪渲染是数据与噪声混合,低通去蓝噪声时也会削弱占据同频段的数据,但比存在于所有频率的白噪声好得多。二维理想各向同性低通是 circular sinc,但从蓝噪声滤波角度,理想核应像蓝噪声缺失频率部分:低频中心亮,向外圆形淡出到蓝噪声满幅边界。这些核中高斯模糊似乎最佳,其他模糊可能保留不应保留或去除不需去除的频率。高斯模糊 σ 应使频域滤波器大小约等于蓝噪声频率空洞:太小会残留团块状蓝噪声,太大会去除过多细节;也可选择保留一些蓝噪声残余以保存所关心的锐利细节。


#heading(level: 2)[24.7　软阴影的蓝噪声]
现在把所有内容组合成渲染技术。

#heading(level: 3)[24.7.1　光源与阴影]
光追阴影用射线回答表面给定点能否看见光源给定点;能则加光照贡献。

#fig([图 24-9], [左:离散光源阴影无噪但每像素一射线时硬;右:面光源柔和,16 个白噪声样本\/像素时半影有噪。], image("../figures/ch24_fig09.png", width: 11.98cm))
经典实时光源多为离散光源(无限小):位置光、平行光、聚光灯。可见性测试只有单一射线方向得布尔结果,故离散光源一 spp 完全无噪但阴影边缘硬(图 24-9 左)。近年实时图形转向面光源(有面积体积):仍有位置\/平行\/聚光灯,还含胶囊光、线光、网格光、纹理光等,更多样真实。因有体积,阴影不简单:答案非布尔可见性,需对光源所有可见部分与表面 BRDF 积分;表面在不同角度反应不同,光源不同位置\/方向颜色强度也可不同。Heitz 等 \[11\] 讨论正确处理,本章简化:用光追求表面点可见光源的百分比,作为该光源着色的阴影乘子。做法是从着色表面向光源随机点投射射线,计算命中比例。示例限于球形位置光、球形聚光灯与圆形平行光,但适用其他形状类型。向光源不同位置投射多射线后,阴影边缘出现噪声,即半影(penumbra,拉丁语"几乎是阴影",图 24-9 右);仅半影有噪,其他区域完全受光或全暗(本影),所有射线可见性一致。半影大小取决于光源大小距离及遮挡物大小距离(图 24-10)。

#fig([图 24-10], [阴影几何。深灰为全阴影(本影),浅灰为部分阴影(半影)。], image("../figures/ch24_fig10.png", width: 11.98cm))

#heading(level: 3)[24.7.2　球形平行光]
太阳是典型球形平行光:发光球距离远到无论怎么移动,在天空中的位置、角度、方向都相同。

我们看到球为圆,故光追阴影向圆上点投射射线,看被遮挡百分比作为阴影项。定义到光方向与天空圆的立体角半径,下面 GLSL 得单次可见性测试的射线方向:

```
    // rect.x and rect.y are between 0 and 1.
    vec2 MapRectToCircle(in vec2 rect)
    {
     float radius = sqrt(rect.x);
     float angle = rect.y * 2.0 * 3.14159265359;
     return vec2(
       radius * cos(angle),
       radius * sin(angle)
     );
    }

    // rect.x and rect.y are between 0 and 1. direction is normalized direction
       to light. radius could be ~0.1.
    vec3 SphericalDirectionalLightRayDirection(in vec2 rect, in vec3 direction,
       in float radius)
    {
     vec2 point = MapRectToCircle(rect) * radius;
     vec3 tangent = normalize(cross(direction, vec3(0.0, 1.0, 0.0)));
     vec3 bitangent = normalize(cross(tangent, direction));
     return normalize(direction + point.x * tangent + point.y * bitangent);
    }
```
每像素 8 条阴影射线即生成 8 个随机 vec2,经函数得 8 个方向,以命中百分比乘光照。但并非所有随机数等价:先用方形蓝噪声样本代替白噪声;每像素用相同样本会产生图 24-11 的奇怪图案;通常用 Cranley–Patterson 旋转:用逐像素随机数修改样本。可用屏幕平铺蓝噪声掩码纹理作为逐像素随机数源;需两个值,读 (x,y) 与偏移 (x+13,y+41) 得两个 \[0,1\] 值,作为 (x,y) 偏移加到每个二维蓝噪声样本并用 fract 保持 \[0,1\]。偏移 (13,41) 较随意,但避免与上次读取太近,因蓝噪声小距离有相关。静止图看似好,但实时图形还有时间维:对做时域积分的算法(TAA、DLSS),每帧用相同蓝噪声不给新信息,图像质量未发挥。即使无时域积分,更好的时域采样也可能更悦目或被显示器隐式积分;单张截图若未时域滤波则不那么好。最直接动画方法是准备多个蓝噪声纹理(如 8 张),按 frameNumber%8 使用:每帧质量好,但单像素随时间变成白噪声,因各纹理独立生成。

#fig([图 24-11], [每一像素使用相同的 16 个采样。左：蓝噪声；右：白噪声。], image("../figures/ch24_fig11.png", width: 11.98cm))

#fig([图 24-12], [球形平行光示例。上:蓝噪声;下:白噪声。从左到右:原始、深度感知高斯模糊、TAA。注意白噪声高斯模糊后的半影比蓝噪声更块状。], image("../figures/ch24_fig12.png", width: 11.98cm))
#note([噪声频率不够低无法通过低通滤波,而白噪声可以。])
白噪声采样通常最差,可做得更好。另一种是每帧把纹理读取整体偏移(全局纹素偏移),如 INSIDE \[8\] 用 Halton 序列偏移;蓝噪声小距离相关而大距离不相关,用低差异序列偏移使时间上成白噪声,类似切多张纹理但只用一张,且翻转周期可达纹理像素数。另一种是读取蓝噪声纹理后加帧号×黄金比例再取模到 \[0,1\]:每像素在时间轴用黄金比例加性递推低差异序列,时间轴采样质量高;缺点是改变频率内容,空间质量略损,但总体净收益,本章采用;图 24-12 最右列可比较 TAA 下动画噪声与白噪声。


```
  float AnimateBlueNoise(in float blueNoise, in int frameIndex)
  {
    return fract(blueNoise + float(frameIndex % 32) * 0.61803399);
  }
```
你或许认为动画二维蓝噪声掩码应做三维体积蓝噪声纹理,但并非如此:三维蓝噪声的二维切片不是好蓝噪声 \[18\];滚动纹理也不行,因二维蓝噪声的一维切片也不是好一维蓝噪声,时间采样不好且滚动方向相关。除时域积分与好噪声图案,还可单帧降噪:图 24-12 中列先对光照贡献做深度感知高斯模糊再乘反照率。至此球形平行光在空间与时间上都有不错噪声特性。球形位置光为世界中发光球,移动时方向与距离衰减亮度都变(图 24-13)。从球形平行光代码只需改两处:光方向为表面到光心方向;光圆半径随距离变化。这也隐式处理距离衰减。下面代码前两行计算方向与半径而非作为参数,其余同前。

#fig([图 24-13], [球形位置光示例。上:蓝噪声;下:白噪声。从左到右:原始、深度感知高斯模糊、TAA。], image("../figures/ch24_fig13.png", width: 11.98cm))
#block(above: 0.5em, below: 0.5em, width: 88%)[#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#set text(size: 9.1pt)
图 24-14　。]
```
    // rect.x and rect.y are between 0 and 1. surfacePos and lightPos are in
       world space. worldRadius is in world units and could be ~5.
    vec3 SphericalPositionalLightRayDirection(in vec2 rect, in vec3 surfacePos ,
       in vec3 lightPos, in float worldRadius)
    {
     vec3 direction = normalize(lightPos - surfacePos);
     float radius = worldRadius / length(lightPos - surfacePos);

     vec2 point = MapRectToCircle(rect) * radius;
     vec3 tangent = normalize(cross(direction, vec3(0.0, 1.0, 0.0)));
     vec3 bitangent = normalize(cross(tangent, direction));
     return normalize(direction + point.x * tangent + point.y * bitangent);
    }
```
#heading(level: 3)[24.7.4　球形聚光灯]
球形聚光灯类似球形位置光,但不从所有角度发光。

修改代码,加入聚光灯照射方向参数控制照射位置,及余弦内\/外参数控制聚焦程度。

#fig([图 24-14], [球形聚光灯示例。上:蓝噪声;下:白噪声。左到右:原始、深度感知高斯模糊、TAA。], image("../figures/ch24_fig14.png", width: 11.98cm))
把光到表面方向与照射方向点积:小于内余弦为全亮,大于外余弦为全暗,之间用 smoothstep(三次样条)插值;亮度返回调用者,乘阴影样本结果(0\/1)后平均进最终结果。

```
  // rect.x and rect.y are between 0 and 1. surfacePos and lightPos are in
      world space. worldRadius is in world units and could be ~5. angleAtten
      will be between 0 and 1.
  vec3 SphericalSpotLightRayDirection(in vec2 rect, in vec3 surfacePos, in
      vec3 lightPos, in float worldRadius , in vec3 shineDir, in float
      cosThetaInner , in float cosThetaOuter , out float angleAtten)
  {
    vec3 direction = normalize(lightPos - surfacePos);
    float radius = worldRadius / length(lightPos - surfacePos);

    angleAtten = dot(direction, -shineDir);
    angleAtten = smoothstep(cosThetaOuter , cosThetaInner , angleAtten);

    vec2 point = MapRectToCircle(rect) * radius;
    vec3 tangent = normalize(cross(direction, vec3(0.0, 1.0, 0.0)));
    vec3 bitangent = normalize(cross(tangent, direction));
    return normalize(direction + point.x * tangent + point.y * bitangent);
  }
```
#heading(level: 3)[24.7.5　减少射线数]
减少阴影射线的方法:先发少量射线,若可见性一致就返回结果(猜测全亮或全暗);射线越多猜测越常正确也越贵;若不一致说明在半影,应多发射线。也可混合阴影贴图仅判断是否在半影:读阴影贴图值为全 0\/1 则直接用,否则发射线;但普通阴影贴图由离散光源生成,最佳需 PCSS 等 \[6\]。可减到 1 spp 仍有尚可结果(图 24-15);也可低于 1 spp:以低于全分辨率追踪阴影再滤波\/插值到各像素。

#heading(level: 3)[24.7.6　减少噪声]
阴影与受光区对比度高时噪声更明显。现实中阴影几乎不会全黑,含一定间接全局光照反弹;全局光照\/环境光可降低对比而不减噪声,从而减轻噪声外观。样本数也影响噪声对比:1 spp 结果只 0 或 1(全亮或全阴影),噪声也只有两值;2 spp 有全阴影、半阴影、全亮三值,对比降低;样本越多色调越多,色调数=射线数+1。虽一直讨论向光源均匀随机点投射,也有采样面光源使噪声更小的方法(如 Hart 等 \[9\]、Schutte \[20\]),再应用蓝噪声。降噪阴影时最好把反照率、漫反射光照、镜面光照放不同缓冲分别降噪,再乘反照率得最终渲染;若直接对最终渲染做深度感知高斯等简单降噪,也会模糊反照率中来自纹理的细节(它们本不噪声)。本章聚焦结合蓝噪声样本与掩码,但可独立使用;如每像素用其他采样序列提高收敛,再用蓝噪声掩码变化采样序列使屏幕误差图案为蓝噪声。噪声只在半影出现,小光源半影小,噪声太多可缩小光源;掠射角与太阳低垂等产生长半影\/大面积噪声,缩小半影即缩小噪声区。

#fig([图 24-15], [一 spp 阴影。上:原始;下:σ=2 深度感知高斯模糊。左:蓝噪声;右:白噪声。], image("../figures/ch24_fig15.png", width: 11.98cm))
噪声更小,然后再应用蓝噪声;可阅读 Hart 等 \[9\] 与 Schutte \[20\]。


#heading(level: 2)[24.8　与交错梯度噪声比较]
IGN 由 Jimenez \[21\] 提出,面向 TAA 定制,由 x、y 快速生成,无需预计算纹理或读取;与蓝噪声竞争,用途相同、快,且在某些情况有理想性质。

```
    float IGN(int x, int y) // x and y are in pixels.
    {
     return fract(52.9829189f * fract(0.06711056f*float(x)
                              + 0.00583715f*float(y)));
    }
```
多数现代 TAA 让像素采样 3×3 邻域得最小\/最大颜色立方体(可在 YCoCg 等其他空间),再把上帧颜色约束到立方体后向当前帧插值(可能用可逆色调映射 \[23\]),依历史与当前邻域差异保留\/拒绝历史。若对 1\/9 透明对象做随机透明度,G-buffer 填充时用逐像素随机值(白噪声)与透明度比较丢弃写入,1\/9 像素存活;希望每个 3×3 组恰有一个存活以准确表示颜色立方体。白噪声有团块与空洞,许多 3×3 组无存活像素,另一些多于一个:无时历史被错误拒绝,半透明像素不贡献最终颜色;多于一个时颜色过度代表,看起来比实际更不透明。用蓝噪声则存活像素大致均匀,常每 3×3 一个但不保证,有时多有时少。IGN 则保证:每个 3×3 块值约为 0\/9,1\/9,…8\/9,这是约束过多而无法求解的广义数独;IGN 允许微小数值漂移绕过,也使 IGN 值完全连续(蓝噪声常来自 U8 纹理仅 256 值)。随机透明度同样情况也出现在光追阴影:用 IGN 作逐像素随机值,每个 3×3 组结果直方图比白噪声更贴近实际可能直方图,历史接受拒绝更准确;若用 TAA 加邻域历史拒绝,可尝试用 IGN 替代蓝噪声掩码作逐像素随机数。

#fig([图 24-16], [TAA 下 16 spp 阴影,插图 +1 档曝光以显差异。左到右:白噪声、蓝噪声样本+蓝噪声掩码、蓝噪声样本+IGN 掩码。], image("../figures/ch24_fig16.svg", width: 12.49cm))

#fig([图 24-17], [平行光场景 FLIP 均值(插图数字)与热图(右图)。真值为一万白噪声样本。], image("../figures/ch24_fig17.png", width: 12.01cm))
#heading(level: 2)[24.9　感知误差评估]
不同误差排列会改变图像观感,即使误差量相同。用 FLIP 感知误差度量 \[3\] 比较(图 24-17):热图与均值(越低越好)。FLIP 显示蓝噪声所有情况最佳,IGN 略差,白噪声显著差;IGN 在 TAA 下未胜蓝噪声有点意外(看起来噪声像素更少),但分数很接近。类似地,TAA 总体比高斯模糊结果分数更好,尽管看起来噪声略大。FLIP 度量见第 19 章。

#heading(level: 2)[24.10　结论]
离线渲染在重要性采样与低差异序列方面有丰富知识可供实时借鉴,但实时预算低得多,故需更多思考每像素 4 样本、1 样本甚至不足 1 样本(离线少讨论);空间与时间都采样好很重要,噪声频率内容对滤波和感知也重要。蓝噪声是很好选择但非唯一工具,IGN 在 TAA 下也有效;若用白噪声则多半浪费潜力。未来该主题将继续发展,使我们用同样射线数榨出更多图像质量。

#heading(level: 2)[参考文献]
#refentry("[1]", [Ahmed, A. G. M., Perrier, H., Coeurjolly, D., Ostromoukhov, V., Guo, J., Yan, D.-M., Huang, H., and Deussen, O. Low-discrepancy blue noise sampling. ACM Transactions on Graphics, 35(6):247:1–247:13, Nov. 2016. DOI: 10.1145\/2980179.2980218.])
#refentry("[2]", [Ahmed, A. G. M. and Wonka, P. Screen-space blue-noise diffusion of Monte Carlo sampling error via hierarchical ordering of pixels. ACM Transactions on Graphics, 39(6):244:1–244:15, Nov. 2020. DOI: 10.1145\/3414685.3417881.])
#refentry("[3]", [Andersson, P., Nilsson, J., Akenine-Möller, T., Oskarsson, M., Åström, K., and Fairchild, M. D.FLIP: A difference evaluator for alternating images. Proceedings of the ACM on Computer Graphics and Interactive Techniques, 3(2):15:1–15:23, 2020. DOI: 10.1145\/3406183.])
#refentry("[4]", [Christensen, P., Kensler, A., and Kilpatrick, C. Progressive multi-jittered sample sequences. Computer Graphics Forum, 37(4):21–33, 2018. DOI: 10.1111\/cgf.13472.])
#refentry("[5]", [De Goes, F., Breeden, K., Ostromoukhov, V., and Desbrun, M. Blue noise through optimal transport. ACM Transactions on Graphics (SIGGRAPH Asia), 31:171:1–171:11, 6, 2012. DOI: 10.1145\/2366145.2366190.])
#refentry("[6]", [Fernando, R. Percentage-closer soft shadows. In ACM SIGGRAPH 2005 Sketches, 35–es, 2005. DOI: 10.1145\/1187112.1187153.])
#refentry("[7]", [Georgiev, I. and Fajardo, M. Blue-noise dithered sampling. In ACM SIGGRAPH 2016 Talks, 35:1, 2016. DOI: 10.1145\/2897839.2927430.])
#refentry("[8]", [Gjoel, M. and Svendsen, M. The rendering of INSIDE: High fidelity, low complexity. Game Developer’s Conference, https:\/\/www.gdcvault.com\/play\/1023002\/Low-Complexity-High-Fidelity-INSIDE, 2016.])
#refentry("[9]", [Hart, D., Pharr, M., Müller, T., Lopes, W., McGuire, M., and Shirley, P. Practical product sampling by fitting and composing warps. Eurographics Symposium on Rendering (EGSR’20), http:\/\/casual-effects.com\/research\/Hart2020Sampling\/index.html, 2020.])
#refentry("[10]", [Heitz, E., Belcour, L., Ostromoukhov, V., Coeurjolly, D., and Iehl, J.-C. A low-discrepancy sampler that distributes Monte Carlo errors as a blue noise in screen space. In ACM SIGGRAPH 2019 Talks, 68:1–68:2, 2019. DOI: 10.1145\/3306307.3328191.])
#refentry("[11]", [Heitz, E., Hill, S., and McGuire, M. Combining analytic direct illumination and stochastic shadows. In Proceedings of the ACM SIGGRAPH Symposium on Interactive 3D Graphics and Games, 2:1–2:11, 2018. DOI: 10.1145\/3190834.3190852.])
#refentry("[12]", [Jarosz, W., Enayet, A., Kensler, A., Kilpatrick, C., and Christensen, P. Orthogonal array sampling for Monte Carlo rendering. Computer Graphics Forum, 38(4):135–147, 2019. DOI: 10.1111\/cgf.13777.])
#refentry("[13]", [Keller, A., Georgiev, I., Ahmed, A., Christensen, P., and Pharr, M. My favorite samples. In ACM SIGGRAPH 2019 Courses, 15:1–15:271, 2019. DOI: 10.1145\/3305366.3329901.])
#refentry("[14]", [Kopf, J., Cohen-Or, D., Deussen, O., and Lischinski, D. Recursive Wang tiles for real-time blue noise. ACM Transactions on Graphics (Proceedings of SIGGRAPH 2006), 25(3):509–518, 2006. DOI: 10.1145\/1179352.1141916.])
#refentry("[15]", [Mitchell, D. P. Spectrally optimal sampling for distribution ray tracing. SIGGRAPH Computer Graphics, 25(4):157–164, July 1991. DOI: 10.1145\/127719.122736.])
#refentry("[16]", [Perrier, H., Coeurjolly, D., Xie, F., Pharr, M., Hanrahan, P., and Ostromoukhov, V. Sequences with low-discrepancy blue-noise 2-D projections. Computer Graphics Forum (Proceedings of Eurographics), 37(2):339–353, 2018. https:\/\/hal.archives-ouvertes.fr\/hal-01717945.])
#refentry("[17]", [Peters, C. Free blue noise textures. http:\/\/momentsingraphics.de\/BlueNoise.html, 2016. Accessed January 15, 2021.])
#refentry("[18]", [Peters, C. The problem with 3D blue noise. http:\/\/momentsingraphics.de\/3DBlueNoise.html, 2017. Accessed February 8, 2021.])
#refentry("[19]", [Reinert, B., Ritschel, T., Seidel, H.-P., and Georgiev, I. Projective blue-noise sampling. Computer Graphics Forum, 35(1):285–295, 2015. DOI: 10.1111\/cgf.12725.])
#refentry("[20]", [Schutte, J. Sampling the solid angle of area light sources. https:\/\/schuttejoe.github.io\/post\/arealightsampling\/, 2018. Accessed January 20, 2021.])
#refentry("[21]", [Tatarchuk, N., Karis, B., Drobot, M., Schulz, N., Charles, J., and Mader, T. Advances in real-time rendering in games, Part I. In ACM SIGGRAPH 2014 Courses, 10:1, 2014. DOI: 10.1145\/2614028.2615455.])
#refentry("[22]", [Ulichney, R. A. Void-and-cluster method for dither array generation. In J. P. Allebach and B. E. Rogowitz, editors, Human Vision, Visual Processing, and Digital Display IV, volume 1913 of Proceedings, pages 332–343. SPIE, 1993. DOI: 10.1117\/12.152707.])
#refentry("[23]", [Yang, L., Liu, S., and Salvi, M. A survey of temporal antialiasing techniques. Computer Graphics Forum, 39(2):607–621, 2020. DOI: https:\/\/doi.org\/10.1111\/cgf.14018.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
第四部分 着色与效果

#heading(level: 2)[第四部分 着色与效果]
光线追踪擅长辅助着色与各种渲染效果:射线遍历可按传统方式探索光路,也可作为查询场景信息的通用工具。本部分技术覆盖广泛主题:高效收集着色所需信息、主\/次级效果,以及把常见光栅渲染方法适配到光追框架。时域滤波是减少射线数、在当今 GPU 上高性能解析次级效果的关键;动态场景需运动向量访问上帧相关信息。第 25 章《更高时间可靠性的运动向量以更好利用时间信息》给出移动阴影、光泽反射与遮挡的专用运动向量。第 26 章《让光线追踪细节层次交叉淡化变得简单》描述支持光栅常见 LOD 技术的简单高效方法,对混合光追与光栅的渲染器尤其重要。第 27 章《光线追踪贴花》说明如何把三维游戏中常用的贴花融入光追,使其出现在反射等次级效果中。用替身表示渲染昂贵的复杂对象也是光栅常用技术;第 28 章《面向替身与体积效果的公告板光线追踪》说明如何用光追处理替身以替代高几何复杂度对象或体积介质。正确折射需要光追,虽图像空间折射可快速近似最多两次折射;第 29 章《混合光线追踪与图像空间折射》描述结合两方法以减少超过两次折射所需射线数,对水与玻璃等典型折射模型很重要。

高镜面对象聚焦反射与折射光形成焦散,计算昂贵。第 30 章《实时光线追踪焦散》提供高效光子方案,用时域信息提高下一帧样本密度。光追相对光栅的优势之一是处理复杂相机模型;第 31 章《用薄透镜模型做移轴渲染》描述模拟移轴镜头相机以实现期望透视畸变或任意不必然与视线对齐的焦平面。

Cem Yuksel

