// 第 30 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(30, [实时光线追踪焦散])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Xueqing Yang、Yaobin Ouyang NVIDIA
]
#heading(level: 2)[摘要]
我们给出两种实时光线追踪焦散渲染技术:一种聚焦多次反弹后金属与透明表面周围焦散,基于自适应光子散射,能精确描绘焦散细节;另一种针对水面一次反射或折射焦散,增强焦散贴图算法,随水波高度流动,覆盖大场景。两者成本低、高帧率、与动态环境完全交互,开箱即用,无需数据格式化或预处理。

#heading(level: 2)[30.1　引言]
水、金属或透明表面场景常见焦散,但当今实时渲染器常忽略或用贴花纹理等技巧粗略处理。虽然投射焦散的对象多数只占屏幕小部分,精细光学图案在有限时间预算下极难模拟。GPU 光追使实时光子映射 \[6\](目前最高效焦散模拟技术)成为可能。《光线追踪精粹》中 Hyuk Kim \[7\] 提出实时光子映射简单方案:追踪光子、直接混入屏幕空间缓冲、空间降噪得最终图案;虽易实现,但固定分辨率均匀发射限制大场景应用,混合-降噪易产生模糊或噪声。同书 Holger Gruen \[4\] 给出水下焦散改进贴图算法:从光栅化水网格追踪光子并在屏幕空间重建光照,虽消除早期多数瑕疵,仍难产生锐利无噪焦散。为用 GPU 光追实时模拟高质量焦散(图 30-1),本章给出两种技术:1. 自适应各向异性光子散射(AAPS,30.2 节)用于高光泽金属与透明对象周围焦散,把传统前向光子追踪与光子微分 \[5, 10\] 结合,以各向异性方法获更细散射质量与更高效率;受 \[1, 3, 11\] 启发,自适应处理光子发射以在局部生成高细节焦散并保持时域稳定,并提供面光源软焦散算法。2. 光线引导水面焦散(RGWC,30.3 节)用于水面上方与下方焦散,延续并改进 Gruen 工作 \[4\]:用光子差或程序化网格增强光学细节;支持多数光源类型及属性(包括纹理面光源);用级联焦散图覆盖大场景;用户可控偏差-方差权衡。

#fig([图 30-1], [实时光线追踪焦散截图。上:经典 "POV-Ray 眼镜"(由 Gilles Tran 提供),焦散与玻璃网格追踪最多 12 次折射反射;下:游戏《剑网 3 高清重制版》海底水面焦散。], image("../figures/ch30_fig01.png", width: 11.98cm))
#note([由金山世游工作室开发。])


#heading(level: 2)[30.2　自适应各向异性光子散射]
AAPS 通过改造光子泼溅(photon splatting,经典光子映射变体)模拟焦散。之前 GPU 方法 \[8\] 把光子射为各向同性粒子;AAPS 在命中反弹时估计光子微分,使粒子投影椭圆足迹,再用光栅管线对场景深度加性混合绘制,各向异性显著节省带宽并提升细节。此外还有两个新意:；负反馈环,自适应把光子分配到重要区域(靠近相机或屏幕中结果时域不稳定处)。；面光源投射的"软焦散",通过在发射阶段修改光子微分信息实现。维护缓冲:；任务缓冲:引导当前帧光子发射,含四叉树缓冲与光源 ID 缓冲(30.2.1)。；光子缓冲:结构化缓冲记录命中位置、足迹与强度。

#fig([图 30-2], [AAPS 工作流,编号圆圈对应正文编号列表。], image("../figures/ch30_fig02.png", width: 11.98cm))
#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [反馈缓冲:光空间中几组纹理,跟踪光子足迹平均屏幕面积、焦散方差、射线密度(30.2.3)。；焦散缓冲:屏幕空间泼溅光子的渲染目标。工作流四步(图 30-2):1. 按任务缓冲发射并追踪光子;命中不透明表面则在光子缓冲记录并把足迹面积加到反馈缓冲。2. 在焦散缓冲散射(泼溅):每个光子按场景深度绘制椭圆足迹,形状由光子微分算,强度由表面法线等算。3. 把焦散缓冲应用到场景(通常读 G-buffer 属性做延迟光照通道)。4. 合并上帧与当前反馈缓冲……],
  )
]
#fig([图 30-3], [光空间射线密度纹理。左:每像素射线计数;中:可视化射线分布及由此导出的初始光子足迹大小。对每像素取不超过计数的最近平方数作为射线数。], image("../figures/ch30_fig03.png", width: 11.99cm))

#heading(level: 3)[30.2.1　光子追踪]
为自适应发射,维护二维射线密度纹理引导分布,把所有光源光空间视图拼接,跟踪每像素应追踪射线数(图 30-3);展开为全局射线 ID 序列放入一维四叉树缓冲,内建四叉树加速查询并每帧更新;另建二维光源 ID 缓冲。追踪时每个光线生成线程追踪一条来自某光源的射线:查四叉树得光源 ID 与该射线在密度纹理的位置,位置映射到某光空间确定原点\/方向。图 30-4 示例:线程自树顶向下到 ID 范围包含线程 ID 的叶节点

#note([射线;右:按样本在纹理中的位置发射射线。])
#fig([图 30-4], [射线查询示例:四叉树缓冲中节点 ID 等于子树最大射线 ID,子树射线数等于其 ID 减前兄弟 ID。任务 ID 11 的线程从……], image("../figures/ch30_fig04.png", width: 11.98cm))

#note([从四个子树 3、13、20、41(分别含 4、10、7、21 条射线)搜索;进入含四个子树 4、8、12、13 的子树 13;再进入子树 12 找到匹配射线 ID 11;用 ID 11 的二维位置从光源 ID 缓冲取数据并生成 UV 参数采样光源。])
再用位置查光源 ID 缓冲确定光源,计算 UV 并变换到光空间;由该位置射线密度算光子足迹初始大小,建立射线追踪。四叉树查询代码:

```
  // taskId is calculated from thread ID.
  // sampleIdx is the task offset inside current quadtree node.
  uint2 pixelPos = 0;
  uint sampleIdx = taskId;
  uint4 value = RayCountQuadTree[0];

  // Discard threads that don't have a task.
  if (taskId >= value.w)
     return;

  // Traverse quadtree.
  for (int mip = 1; mip <= MipmapDepth; mip++)
  {
     pixelPos <<= 1;
     if (sampleIdx >= value.b)
     {
        pixelPos += int2(1, 1);
        sampleIdx -= value.b;
     }
```
```
       else if (sampleIdx >= value.g)
       {
          pixelPos += int2(0, 1);
          sampleIdx -= value.g;
       }
       else if (sampleIdx >= value.r)
       {
          pixelPos += int2(1, 0);
          sampleIdx -= value.r;
       }
       // Calculate linear index based on mipmap level and pixel position.
       int nodeOffset = GetTextureOffset(pixelPos, mip);
       value = RayCountQuadTree[nodeOffset];
    }

    // lightInfo = {light ID, range, anchor point X, anchor point Y}
    uint4 lightInfo = LightIDBuffer.Load(int3(pixelPos, 0));
    // Get pixel size from ray density texture.
    float2 pixelSize; uint2 lightAtlasCoord;
    GetRaySample(pixelPos, sampleIdx, lightAtlasCoord , pixelSize);
    // Calculate light UV for ray configuration and delta UV for footprint.
    float2 lightUV = (lightAtlasCoord - lightInfo.zw) / lightInfo.y;
    float2 deltaUV = pixelSize / lightInfo.y;
```
追踪中估计光子微分 \[10\]:设光源射线有位置参数 p=p(u,v)(平行光)或方向参数 d=d(u,v)(点光),光子在命中前位置 p′=p′(u,v);算法为每射线生成两个小扰动,命中表面时用链式法则更新,用位置扰动 Δp′=(∂p′\/∂u)Δu+(∂p′\/∂v)Δv (30.1) 确定新足迹大小。微分在最近命中着色器求值;到达可见、不透明、粗糙表面时把命中位置、强度、入射方向、最终足迹(由最后命中点偏导确定)记录到光子缓冲。

#heading(level: 3)[30.2.2　光子散射]
散射步骤根据微分构造四边形光子足迹,加性混合绘制到焦散缓冲;每个足迹光照由光子强度、入射角及从 G-buffer 取的命中点表面属性计算。

#fig([图 30-5], [光泽表面上的网格焦散,对每个光子足迹执行 GGX 着色。], image("../figures/ch30_fig05.png", width: 11.98cm))
图 30-5 示例中收集光子入射角\/强度、局部几何及 G-buffer 材质做 GGX。散射后计算着色器把当前屏幕像素反投影到上帧计算两帧间焦散方差,存入焦散缓冲 alpha 通道;方差用于射线密度计算,属反馈机制。

#heading(level: 3)[30.2.3　反馈缓冲]
AAPS 用负反馈环自适应确定光子分布:核心是光空间中的几组反馈缓冲纹理,每帧更新以评估追踪光子的时空重要性(图 30-6)。投影面积纹理含光子足迹平均屏幕面积:追踪结束时计算每光子最终足迹并把它在屏幕空间的面积加到该光子发射位置对应的光空间纹理位置。

#fig([图 30-6], [反馈缓冲机制。左上:追踪结束时计算每光子足迹屏幕面积并加到光空间投影面积纹理;左下:当前与上帧焦散方差存储……], image("../figures/ch30_fig06.png", width: 11.99cm))
#note([在焦散缓冲;光子追踪结束时每光子从焦散缓冲采方差并累积到光空间焦散方差纹理;右:投影面积与焦散方差合并生成射线密度。])
焦散方差纹理含光子覆盖屏幕像素的平均颜色方差:散射结束时每个光子从其足迹中心读焦散缓冲 alpha 的方差,写入该光子发射位置对应纹理像素:

```
    // At the end of photon tracing, calculate screen-space coordinates and
       footprint area.
    float3 screenCoord;
    float pixelArea = GetPhotonScreenArea(photon.position, photon.dPdx, photon.
       dPdy, screenCoord);
    // Read variance value from caustics buffer.
    float variance = GetVariance(screenCoord);
    // Write feedback buffers; lightAtlasCoord is the 2D coordinate in light
       space.
    uint dummy;
    InterlockedAdd(ProjectedArea[lightAtlasCoord], uint(pixelArea), dummy);
    InterlockedAdd(Variance[lightAtlasCoord], uint(variance), dummy);
    InterlockedAdd(PhotonCount[lightAtlasCoord], 1, dummy);
```
射线密度纹理通过合并上述两纹理计算下一帧建议射线密度 d′=d·(a\/a\_t)+v·g (30.2),d′ 为建议密度,d 为上帧密度,a 为平均屏幕投影面积,a\_t 为目标投影面积,v 为焦散方差,g 为方差增益。要更锐利细节可减小 a\_t 限制光子大小(图 30-7 比较两个 a\_t);抑制时域闪烁可增大 g。直接应用 d′ 若变化过陡会使局部小特征不稳定,故与邻域当前射线密度混合滤波:

#fig([图 30-7], [目标光子足迹投影面积设为 20(左上)与 80(右上)比较。第二行为光子点可视化;细节焦散图案均良好捕捉且无明显噪声。], image("../figures/ch30_fig07.png", width: 11.98cm))
指导每像素射线计数:d′=d a\/a\_t + v g (30.2),其中 d′ 为建议密度……

#fig([图 30-8], [通过棱镜的光色散。], image("../figures/ch30_fig08.png", width: 11.98cm))
#heading(level: 3)[30.2.4　色散]
精确模拟色散需如 Elek 等 \[2\] 计算光谱射线微分,外加光源发射光谱与材质吸收光谱;为避免复杂输入与巨大计算成本,我们采用基于扰动的方法:在每个折射点依线程 ID 算折射率扰动 Δi=(2t mod s\_d)\/(s\_d−1)−1 (30.4),范围为 \[−1,1\],t 为线程 ID,s\_d 为分离的单色数(图 30-9a 中 s\_d=7,白光分七色);用 Δi 修改 IOR 生成折射射线;追踪结束时用 Δi 算调制色 C\_f=saturate((−Δi, w\_g(1−|Δi|), Δi)) (30.5),w\_g 为绿色权重,保证调制色可合成为灰度:w\_g=(s\_d+1)\/(2s\_d−2) (30.6)。光子颜色乘调制色后色散呈彩色条带;抖动 Δi 可平滑颜色分布(图 30-9b)。

#fig([图 30-9], [单色分离:(a) 白光分七色带;(b) 带抖动的连续色分离。], image("../figures/ch30_fig09.png", width: 11.98cm))


#heading(level: 3)[30.2.5　软焦散]
AAPS 可模拟面光源软焦散。面光源光子位置与方向可独立变化,需基于四个扰动估计光子微分:设光子有位置参数 p=p(u,v) 与方向参数 d=d(p,q),最终命中点 p′=p′(u,v,p,q);对射线原点加位置或方向扰动都会使命中点偏移(图 30-10)。方案:把 Δu,Δv,Δp,Δq 视为独立标准正态随机变量,光子足迹取结果概率分布的显著区域。位置扰动

#fig([图 30-10], [射线原点加位置扰动 Δp 引起命中点位置扰动 Δp′。], image("../figures/ch30_fig10.png", width: 11.98cm))
#align(center, image("../figures/ch30_eq11.png", width: 12.34cm))

#align(center, image("../figures/ch30_eq12.png", width: 12.34cm))

#fig([图 30-11], [软焦散算法同时跟踪射线位置与方向微分,用卷积合并生成二维光子足迹。], image("../figures/ch30_fig13.png", width: 11.98cm))
#fig([图 30-12], [用软焦散模拟半透明软阴影。(a) softness=0 的彩色阴影;(b) softness=0.15 阴影变软,右侧金属圆柱焦散也变软。], image("../figures/ch30_fig14.png", width: 11.98cm))
位置光子扰动 Δp′=Δp′\_p+Δp′\_d,其中 Δp′\_p=(∂p′\/∂u)Δu+(∂p′\/∂v)Δv (30.7),Δp′\_d=(∂p′\/∂p)Δp+(∂p′\/∂q)Δq (30.8),均为局部 xy 框架二维向量。因输入正态,二者也正态,协方差 C\_p、C\_d 为雅可比乘积(30.9、30.10);两者独立,故 Δp′ 分布为卷积,仍是正态,协方差 C=C\_p+C\_d (30.11)。由 C 求 Δp1、Δp2 满足 C=\[Δp1 Δp2\]\[Δp1 Δp2\]^T (30.12);参数化不唯一,假设 Δp1 沿局部 x 轴求解 Δp2。总结:估计位置与方向扰动的微分→构造 C\_p、C\_d→相加得 C→算合并微分并应用。图 30-11 示流程,图 30-12 示有无软焦散场景。

#heading(level: 3)[30.2.6　结果]
AAPS 易达实时高帧率并产生准确无噪图像;高效自适应分布与各向异性足迹使总发射光子数远低于传统离线渲染器(相似画质)。图 30-13、30-14 两场景实时运行,光子数约 5–10 万。性能测试选两个场景:第一为经典 POV-ray 眼镜(图 30-1),所有透明对象启用反射与折射焦散,反弹最多 12 次;第二为《光明记忆:无限》碎玻璃瓶(图 30-14),焦散光子在落地前最多反弹 8 次;两场景除网格焦散外还有大量光追折射反射。在 1920×1080 与 2560×1440、选定 GPU 上测试,焦散全分辨率渲染无上采样。帧时间分解见图 30-15:通常焦散覆盖大视野时,性能 GPU(RTX 2060)成本约 3–4 ms,高端 GPU(RTX 3090)约 1–2 ms;焦散成本相对其他光追阶段很小——例如玻璃多次反射折射占帧时间 60% 以上且对画质必需。想更好性能可能需在透明材质外观上多下功夫而非调焦散参数。

#fig([图 30-13], [POV-ray 眼镜场景两视图。左:准确折射焦散;右:平面金属表面法线贴图产生的反射焦散。], image("../figures/ch30_fig15.png", width: 11.98cm))
#fig([图 30-14], [AAPS 实际应用:游戏《光明记忆:无限》过场动画中碎玻璃瓶投射的网格焦散。], image("../figures/ch30_fig16.png", width: 11.98cm))

#fig([图 30-15], [POV-ray 眼镜(图 30-1)与《光明记忆:无限》(图 30-14)场景在 1920×1080 与 2560×1440 的渲染时间分解。], image("../figures/ch30_fig17.png", width: 12.69cm))
#align(center, image("../figures/ch30_eq18.png", width: 9.36cm))

性能分析显示 AAPS 有两个计算热点:；光子追踪:POV-ray 眼镜场景约占焦散时间 60%,最多反弹 12 次;控制成本关键减少不必要光子,如排除只产生模糊焦散的材质、找最大可接受目标足迹面积、剔除低于能量阈值的光子等。

#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [光子散射:约 20% 焦散时间,把足迹混合到焦散缓冲;可把缓冲降为四分之一屏幕或考虑上采样(如 DLSS)提高帧率。],
  )
]
#heading(level: 3)[30.2.7　局限]
实现中光子追踪未物理准确使用粗糙度,粗糙表面焦散仍锐利(计算微分时假设零粗糙度);可按粗糙度修改微分缓解,主要挑战是良好近似反射折射瓣。反射与折射焦散在分离线程生成,同一对象两种都开几乎使追踪成本翻倍。色散非连续光谱,不物理准确。通过反射折射看到的焦散限于屏幕空间,如镜子附近只能经镜子看到落入当前主视口的焦散。面光源支持不光学精确:为性能,软焦散通过修改射线原点与方向微分实现,可能不像光追软阴影正确产生接触硬化。

#fig([图 30-16], [AAPS 扩展用途:模拟透明阴影;彩色玻璃窗彩色阴影为一次反弹折射焦散。], image("../figures/ch30_fig19.png", width: 11.98cm))
除玻璃金属表面常规焦散外,网格焦散也适用于透明阴影与带纹理窗户光斑;图 30-16 彩色玻璃场景中经窗光可高效模拟为一次反弹折射焦散,即使覆盖大屏幕成本也极小。

#heading(level: 2)[30.3　光线引导水面焦散]
水面焦散高度动态交互、覆盖大区域、只需一次反射或折射,故研究专用渲染。先回顾 Gruen \[4\]:主要两组缓冲——焦散图存从光源视图光栅化水几何(位置法线,实际可两张纹理),焦散缓冲在屏幕空间累积光子足迹。流程四步:1. 从光源视图把水面渲染到焦散图,记录位置法线(图 30-17)。

#fig([图 30-17], [从光源视图把水几何渲染到焦散图(引自 \[4\])。], image("../figures/ch30_fig20.png", width: 11.98cm))
2. 从焦散图记录位置生成射线,沿由法线算出的反射\/折射方向追踪;命中场景后记录命中点信息。3. 用命中点数据把焦散渲染到屏幕空间焦散缓冲。4. 对焦散缓冲降噪并与场景合成。改进聚焦步骤 2、3:步骤 2 除输出命中强度外,还统计有效命中数并记录位置方向等更多数据;步骤 3 开发两种更好生成焦散图案的方法:光子差散射(PDS,注意不是光子微分)把每命中点视为光子并对场景深度作贴花渲染;程序化焦散网格(PCM)把焦散网络重建为三角网格再与场景混合。二者各有优劣,用户可按性能\/质量偏好切换。另引入类比级联阴影图的级联焦散图(CCM)以多尺度渲染覆盖大水体。

#fig([图 30-18], [光子差散射。左:在射线命中点创建四边形光子足迹;中:等大小渲染足迹可视化的马赛克瑕疵;右:未降噪 PDS 渲染的水焦散。], image("../figures/ch30_fig21.png", width: 11.98cm))
#heading(level: 3)[30.3.1　光子差散射]
PDS 类似光子微分,用邻近射线有限差分算光子覆盖,比光子微分局部扰动更准确;且无需访问焦散接收体几何,更易在游戏引擎实现。PDS 以更稀疏射线达原贴图法质量,大幅提高光追性能;按足迹覆盖调亮度保证各入射角正确强度分布,而 Gruen 法某些斜角有瑕疵。PDS 把命中点作光子足迹,对场景深度渲染贴花 sprite(图 30-18 中固定大小足迹构成正确包络但有间隙)。为用紧凑四边形填满场景表面需合适大小;水面焦散每射线来自单次反射\/折射,可轻松回溯其在焦散图的源并访问邻近射线源与方向,用命中点周围射线数据估计合适大小(图 30-19)。初始大小由焦散图分辨率与用户精度决定,缩放因子由当前命中点与估计命中点算:Scale=TriangleArea(hit0,hit1,hit2)\/TriangleArea(pos0,pos1,pos2) (30.13),hit0 为当前命中点,hit1\/hit2 为邻近估计命中点,pos0\/1\/2 为焦散图中对应源位置。渲染前足迹强度、大小、朝向还按光子方向与表面法线调整:四边形垂直于射线方向再投影到不透明表面(图 30-20),因铺展在接收面,强度按入射角余弦加权;散射时用场景材质算光照。合适形状可显著改善质量:图 30-21 椭圆足迹优于矩形;图 30-18 右 PDS 未经降噪形成连续图案。

#fig([图 30-19], [结合射线源、方向、命中点与邻近射线源方向计算光子足迹大小;邻近射线命中点(红)由当前射线命中 T(绿)估计。], image("../figures/ch30_fig22.png", width: 11.98cm))
#fig([图 30-20], [四边形 sprite 的强度、大小、朝向还按光子方向与表面法线调整。], image("../figures/ch30_fig23.png", width: 11.98cm))

#fig([图 30-21], [焦散足迹比较:(b) 椭圆足迹比 (a) 矩形更锐利清晰。], image("../figures/ch30_fig24.png", width: 11.98cm))
#fig([图 30-22], [光子差散射用不同焦散图分辨率:左 2048×2048 覆盖 30m×30m;右 512×512 覆盖同区域。], image("../figures/ch30_fig25.png", width: 11.98cm))
#align(center, image("../figures/ch30_eq26.png", width: 10.72cm))
优点:PDS 低成本渲染高质量水焦散,易扩展多种光源(含面光源);缺点:对覆盖范围相关的焦散图分辨率敏感,低分辨率大范围会非常模糊(图 30-22)。

#heading(level: 3)[30.3.2　程序化焦散网格]
PCM 把命中点转为中间网格:每命中点映射为网格顶点,拓扑为映射焦散图规则网格的三角形列表。光追后用计算着色器取命中数据,按世界空间面积评估每图元贡献与强度,丢弃无效图元并生成索引缓冲;再光栅化渲染到焦散缓冲(图 30-23)。

#fig([图 30-23], [程序化焦散网格。左:折射焦散网格,注意阴影区已剔除;右:按场景材质调制的渲染网格。], image("../figures/ch30_fig27.png", width: 11.98cm))
#fig([图 30-24], [PCM 用不同焦散图分辨率:左 2048×2048 覆盖 30m×30m;右 512×512 同区域。], image("../figures/ch30_fig28.png", width: 11.98cm))
#align(center, image("../figures/ch30_eq29.png", width: 11.68cm))

每个水对象建两张程序化焦散网格(反射\/折射)。优点是即使焦散图分辨率很低也总产生锐利焦散(图 30-24);缺点是在对象角落网格三角形跨过剔除区时出现"黑边"瑕疵(图 30-25)。用户可按需选择:PDS 更灵活,适合泳池等受限水域;PCM 对湖海等大水体更高效。

#heading(level: 3)[30.3.3　级联焦散图]
为海洋等大水体生成焦散,实现类比 CSM 的级联焦散图(CCM):图 30-26 为四级配置,每级含用户选分辨率的焦散图。CCM 可配合 PDS 缓解有限光子预算下模糊,近处细节更多:最内级分配更多光子提升质量,外级更少保持成本。与 CSM 不同,光追管线中需确定发射线程数与数据分配方案;线程数:

#fig([图 30-25], [PCM 因图元剔除不准在场景几何不连续边处产生瑕疵(左);PDS 无此瑕疵(右)。], image("../figures/ch30_fig30.png", width: 11.98cm))
#fig([图 30-26], [左:四级 CCM 配置;右:CCM 渲染反射与折射焦散的海洋表面鸟瞰。], image("../figures/ch30_fig31.png", width: 11.98cm))

#fig([图 30-27], [CCM 数据分配给光线生成着色器线程:四级、每级 4×4、级间尺寸比例 2 的配置,灰色区域……], image("../figures/ch30_fig32.png", width: 11.98cm))
#fig([图 30-28], [平行光\/点光\/聚光灯每水面点只有一条射线命中;面光源下每点可被许多射线命中。], image("../figures/ch30_fig33.png", width: 12.47cm))
#align(center, image("../figures/ch30_eq34.png", width: 11.75cm))
#note([重叠;级联设置总共只派发 52 线程,均匀设置需 1024 线程。])

#heading(level: 3)[30.3.4　面光源软水焦散]
扩展 PDS 模拟面光源软水焦散,当前只支持纹理矩形灯,可易扩展到更复杂面光源:矩形灯用二维纹理定义表面强度并据此发射光子,可模拟任意平面灯具。与其他光源不同,面光源光子向所有方向发出(图 30-28),水焦散表现"柔和"

#fig([图 30-29], [RGWC 性能测试两场景:左为平行光照明的泳池;右为平行光与四级 CCM 的海滨小镇;均启用水上水下焦散,焦散缓冲全屏,焦散图 1024×1024。], image("../figures/ch30_fig35.png", width: 12.49cm))
为实时模拟,开发跨帧复用焦散图案的时域方法:1. 对当前帧焦散图每有效点,从矩形灯随机采样点选入射射线并穿过水面追踪;2. 用时间滤波累积若干帧输出软焦散。性能上,任意矩形灯产生可接受软水焦散的成本与其他光源几乎相同。

#heading(level: 3)[30.3.5　结果]
RGWC 把水网格光栅化到焦散图,避免光源与水表面间光追,极大提高效率;PDS\/PCM 两种重建允许高质量覆盖大水体;CCM 与软水焦散扩大适用性。RGWC 性能受焦散图\/缓冲分辨率、视野水覆盖、影响焦散的光源数等影响。我们进行了……

#align(center, image("../figures/ch30_eq36.png", width: 10.23cm))
#fig([图 30-30], [泳池(上)与海滨小镇(下)场景在 1920×1080、2560×1440 的水焦散渲染时间分解。], image("../figures/ch30_fig37.png", width: 14.31cm))
#align(center, image("../figures/ch30_eq38.png", width: 9.30cm))
图 30-30 上比较 PDS 与 PCM 在泳池场景(图 30-29 左)性能:一般 PCM 更快;分析显示 PCM 部分开销来自重建索引缓冲(依顶点数即焦散图大小,较少依赖焦散缓冲大小),且渲染网格避免 PDS 的重叠 sprite。图 30-30 下列 CCM 成本(海滨小镇,四级 1024×1024×4 覆盖 240×240m²):因 CCM 不与 PCM 配合,只列 PDS 数据。CCM 显著增加成本(四张焦散图都要光追),但海面鸟瞰用 PCM 难处理,CCM 是高质量大覆盖唯一选择。


#heading(level: 3)[30.3.6　局限]
实现只渲染光子首次反弹的反射折射焦散,未捕捉水波间多次反弹;CCM 只支持平行光且不支持 PCM;光追反射内看不到水面焦散,如水下时水面全内反射不显示水下焦散。

#heading(level: 2)[30.4　结论]
本章介绍两种焦散渲染技术:面向半透明\/金属对象与水面。AAPS 以合理每帧射线数高质量渲染焦散,保证游戏高性能,还可生成半透明对象(彩色玻璃窗)阴影。RGWC 高度专用模拟一次反弹水焦散,高效通用处理各类水体,且无需光子微分追踪光传播(那需所有材质的额外命中着色器代码),易集成商业产品。两者已集成 NVIDIA 定制 UE4 分支,源码见仓库 \[9\]。

#heading(level: 2)[致谢]
感谢 Nan Lin 提供参考并帮助编辑;Jiaqi Wang 创建润色测试场景、性能调优与质量控制;Tao Shi 测量各种硬件配置性能;Evan Hart 提供 CPU 侧性能优化建议。

#heading(level: 2)[参考文献]
#refentry("[1]", [Boksansky, J., Wimmer, M., and Bittner, J. Ray traced shadows: Maintaining real-time frame rates. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 159–182. Apress, 2019.])
#refentry("[2]", [Elek, O., Bauszat, P., Ritschel, T., Magnor, M., and Seidel, H.-P. Spectral ray differentials. 33(4):113–122, 2014. DOI: 10.1111\/cgf.12418.])
#refentry("[3]", [Estevez, A. C. and Kulla, C. Practical caustics rendering with adaptive photon guiding. In Special Interest Group on Computer Graphics and Interactive Techniques Conference Talks, pages 1–2, 2020.])
#refentry("[4]", [Gruen, H. Ray-guided volumetric water caustics in single scattering media with DXR. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 183–201. Apress, 2019.])
#refentry("[5]", [Igehy, H. Tracing ray differentials. In Proceedings of the 26th Annual Conference on Computer Graphics and Interactive Techniques, pages 179–186, 1999. DOI: 10.1145\/311535.311555.])
#refentry("[6]", [Jensen, H. W. Realistic Image Synthesis Using Photon Mapping. A K Peters, 2001.])
#refentry("[7]", [Kim, H. Caustics using screen-space photon mapping. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 543–555. Apress, 2019.])
#refentry("[8]", [Mara, M., Luebke, D., and McGuire, M. Toward practical real-time photon mapping: Efficient GPU density estimation. In Proceedings of the ACM SIGGRAPH Symposium on Interactive 3D Graphics and Games, pages 71–78, 2013. DOI: 10.1145\/2448196.2448207.])
#refentry("[9]", [NVIDIA. NVIDIA RTX experimental branch of Unreal Engine 4. https:\/\/github.com\/NVRTX\/UnrealEngine\/tree\/NvRTX\_Caustics-4.26, 2020. (Registration required to access link. See https:\/\/developer.nvidia.com\/unrealengine).])
#refentry("[10]", [Schjoth, L., Frisvad, J. R., Erleben, K., and Sporring, J. Photon differentials. In Proceedings of the 5th International Conference on Computer Graphics and Interactive Techniques in Australia and Southeast Asia, pages 179–186, 2007. DOI: 10.1145\/1321261.1321293.])
#refentry("[11]", [Wyman, C. and Nichols, G. Adaptive caustic maps using deferred shading. Computer Graphics Forum, 28(2):309–318, 2009. DOI: 10.1111\/j.1467-8659.2009.01370.x.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
