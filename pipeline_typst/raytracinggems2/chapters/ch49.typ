// 第 49 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(49, [ReBLUR：一种分层递归降噪器])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Dmitry Zhdan NVIDIA
]
#heading(level: 2)[摘要]
本章介绍 ReBLUR:一种分层递归降噪器,已用于近期 RTX 游戏(如《赛博朋克 2077》与《看门狗:军团》)。通过空间与时域激进复用信息,仅用每像素少量样本即可生成无噪图像。本章详述内部结构,希望其基本模块有助改进未来降噪器。

#heading(level: 2)[49.1　引言]
光追在实时渲染中日益流行;为保持高帧率,每像素射线数(rpp)很低(如棋盘模式每像素一条即 0.5 rpp),生成图像常含显著噪声。常用降噪通道从含噪信号重建高质量最终图像,通常借助 G-buffer 特征引导。实时光追中降噪器须支持低 rpp、最小时域滞后、大分辨率下数毫秒运行并收敛到接近真值。为此时域累积必不可少,结合准确镜面重投影(镜面运动不随表面运动);为避免过度\/不足模糊须谨慎选空间滤波权重;还需为历史被拒设计回退(输入需重度处理以免退回纯 1 rpp 噪声)。时域分量引入滞后,场景快速变化(如光照或几何变化)时可见。

#fig([图 49-1], [《赛博朋克 2077》光追。左:漫反射(1 rpp)与镜面(0.5 rpp)含噪输入;右:ReBLUR 降噪结果。], image("../figures/ch49_fig01.png", width: 11.98cm))
为对抗滞后需抗滞后方案,显式控制累积帧数并在检测到变化时调整累积速度。NVIDIA 开发了两种时空降噪算法:ReBLUR 基于递归模糊,对同一纹理递归做跨双边空间滤波;ReLAX 是时空方差引导滤波(SVGF)的高级版,主特性为钳制到快速历史,面向 RTXDI 生成信号。两者目标相同:在游戏中交付最佳降噪,均属 NVIDIA Real-Time Denoisers 库(NRD)\[3\]。本章讲 ReBLUR,图 49-1 为《赛博朋克 2077》效果,下文概述原理。


#heading(level: 2)[49.2　定义与缩写]
uv 屏幕坐标(归一化 \[0,1\]);n 世界空间表面法线;roughness 线性粗糙度;X 相机相对空间世界位置;Xprev 上帧世界位置;Xv 视图空间位置;v 从表面指向外的视图向量;r 反射向量 reflect(−v,n);viewZ 线性化视图深度;A 累积帧数;n·v 法线与视图点积 NoV;dGGX 镜面主导方向。

#heading(level: 2)[49.3　原理]
ReBLUR 基于递归时空滤波 \[8\]:上帧降噪结果作当前帧历史缓冲,即空间通道结果回到时域反馈环,在下一次迭代与输入累积。这允许把空间滤波在时间上重新分配,每次空间通道用更少样本。ReBLUR 是分层降噪器:从非常模糊结果开始,随时间快速收敛。空间滤波在世界空间用随机旋转 Poisson 盘采样;滤波器适应累积帧数并随时间变得不那么激进,直到发现去遮挡或内部抗滞后使历史失效。图 49-2 为高反射 Lumberyard Bistro 场景。

#fig([图 49-2], [带光追钴材质的 Lumberyard Bistro。左:含噪输入(0.5 rpp);右:ReBLUR 降噪结果。], image("../figures/ch49_fig02.png", width: 11.98cm))
#heading(level: 2)[49.4　输入]
ReBLUR 面向现代游戏,每像素需以下输入(清单 49-1):n 世界法线;viewZ 线性视图深度(重建主命中位置);roughness 线性粗糙度;motion vector 世界空间表面运动 Xprev=X+motion vector;c\_diffuse 含噪漫反射;c\_specular 含噪镜面;hitT 命中距离,控制空间通道滤波半径及镜面重投影。注意 ReBLUR 的世界位置重建与 Primary Surface Replacement(路径追踪游戏渲染完美反射折射 \[4\])不兼容,因真实首次主命中被经真镜面潜在无限次反弹替代,无法用 viewZ 重建,需显式逐像素世界位置。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 49-1　从线性化视图深度重建视图空间位置。]
```
    float3 ReconstructViewPosition( float2 uv, float4 cameraFrustum , float viewZ
       , float isOrtho = 0.0 )
    {
       float3 p;
       p.xy = uv * cameraFrustum.zw + cameraFrustum.xy;
       //isOrtho = { 0 - perspective , -1 - right handed ortho, 1 - left handed
          ortho }
       p.xy *= viewZ * ( 1.0 - abs( isOrtho ) ) + isOrtho;
       p.z = viewZ;

       return p;
    }
```
#fig([图 49-3], [管线概览。], image("../figures/ch49_fig03.png", width: 12.47cm))
#heading(level: 2)[49.5　管线概览]
漫反射与镜面降噪器共用同一管线:图 49-3 的通道序列。

#heading(level: 3)[49.5.1　预模糊]
所有模糊通道类似,预模糊主旨是模糊离群值;ReBLUR 不抑制它们而尝试重新分配能量。

此外该通道处理棋盘半分辨率输入:若像素中心落入黑格(无有效数据),对左右两候选做双边滤波重建;空间样本遇到此情况时按顺序左或右移样本。

#heading(level: 3)[49.5.2　时域累积]
时域累积通道每像素递增累积帧数 A,发现去遮挡则置 0;预模糊后较少噪声的输入按帧数与重投影历史缓冲累积:

#heading(level: 3)[49.5.3　MIP 生成]
对累积的漫反射、镜面、viewZ 纹理生成前四级 mip,供后面历史修复通道在历史被丢弃区域做分层重建。

#heading(level: 3)[49.5.4　历史修复]
历史缓冲被丢弃区域只有原始 1 rpp 信号,需避免最终噪声;很宽空间滤波是好选择但昂贵,可用 mip 以分辨率换虚拟高 rpp:级别 0(基础)1(真实)1 像素;1 4(虚拟)2×2 像素;2 16(虚拟)4×4;3 64(虚拟)8×8。

(表格)

#fig([图 49-4], [环境光遮蔽示例上的历史修复:上为输入前四级(最左为输入)用简单双线性上采样(色渗明显);下为同四级双边上采样。], image("../figures/ch49_fig04.png", width: 11.98cm))
#note([无渗色上采样。])
历史重建从粗级开始(依镜面粗糙度),迅速收敛回基础级;为避免色渗用分层重建滤波:按像素粗糙度从最粗 mip 开始做 3×3 跨双边滤波(图 49-4);足迹每样本权重比较基础级真实 viewZ 与当前级插值 viewZ\_mip;若权重和接近零,说明当前级数据过度平均与当前像素 viewZ 不匹配,切换下一更细级,重复至权重和超阈值。历史修复为性能不使用法线\/粗糙度等其他权重。完整重建仅在新出现区域持续 1–3 帧(依粗糙度);之后模糊通道按材质属性重新分配能量;历史重置后下一帧先前模糊信号仍在时域累积中与当前输入混合,历史修复切到更细级。

该通道还做基于方差的颜色钳制,以更快跟踪历史(更少累积帧)提高响应,及基于 Rank Conditioned Rank Selection 滤波 \[1\] 的抗萤火虫滤波。

#heading(level: 3)[49.5.5　模糊]
模糊通道是唯一用逐像素随机旋转 Poisson 盘的空间滤波;其他滤波用静态 Poisson 盘(编译器内联到着色器汇编)。本通道用同分布但每像素随机旋转,旋转可随机角,ReBLUR 用随时动画的 4×4 Bayer 抖动;为避免可能依赖纹理加载,逐像素旋转仅用 ALU 指令。各模糊通道类似:按累积帧数、材质粗糙度、命中距离算半径(最大半径用户可控);设置几何基(49.9 节)因采样在世界空间;设置采样时几何、法线、粗糙度、命中距离权重参数;最后用 8 采样 Poisson 盘跨双边滤波(低样本数在质量与性能间平衡)。

#heading(level: 3)[49.5.6　后模糊]
前一通道不足以空间滤波,故设计后模糊做清理:大致相同但有一大差别——半径与模糊通道输出(49.5.5)和时域累积通道输出(49.5.2)的差成正比缩放。后模糊结果作下帧历史缓冲;动态调整半径使递归模糊的颜色偏差最小。

#heading(level: 3)[49.5.7　时域稳定]
ReBLUR 只有一个时域累积通道;时域稳定通道不同,主要目的是稳定降噪器输出,

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 49-2　。]
```

```
它有自己从不进入时域反馈环的历史,逻辑上接近带方差颜色钳制的时域超采样 \[5\]。镜面时域稳定需准确重投影,仅表面运动无法做到;如时域累积,用两种重投影得历史候选(49.8 节),二者插值因子由时域累积通道提供。另一重要任务是抗滞后:ReBLUR 设计为即使累积因子很慢也能准确重投影漫反射与镜面信号,但需对与相机运动无关的快速环境变化(动态对象\/灯光)有反应。

#heading(level: 2)[49.6　去遮挡处理]
无论信号类型,时域累积发现去遮挡时累积帧数置 0。去遮挡是像素中新出现、上帧被遮挡的场景部分,历史缓冲中不存在,使历史对该像素无效。可通过测量平面 {Xprev,n} 与由上帧重建的另一上帧位置间平面距离检测,归一化到相机到点距离后与阈值(约 0.5–1.5%)比较;2×2 双线性足迹可按清单 49-2 算去遮挡。

注意 n 与 nprev 可在对应 2×2 双线性足迹内平均;这对轮廓效果更好,尤其像素法线与屏幕法线共面时。用几何法线代替逐像素法线可略改善质量,但用平均法线后相关性降低。该方法适合子像素抖动输入。

#heading(level: 2)[49.7　漫反射累积]
漫反射累积用双三次 Catmull–Rom 滤波把累积历史重投影回当前帧,避免慢速像素运动下模糊;该滤波阶数更高,需在 4×4 区域检测去遮挡。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 49-2　去遮挡处理。]
```
  // N = surface normal for the current frame
  // Nprev = surface normal for the previous frame
  // prevViewZ = viewZ in the 2x2 footprint for the previous frame
  float4 ComputeDisocclusion2x2( float threshold, float isInScreen, float4x4
      mWorldToViewPrev , float3 Xprev, float3 N, float3 Nprev, float
      invDistToPoint , float4 prevViewZ )
  {
     // Out-of-screen = occlusion
     threshold = lerp(-1.0, threshold, isInScreen);

     float NoXprev1 = abs( dot( Xprev, N ) );
     float NoXprev2 = abs( dot( Xprev, Nprev ) );
     float NoXprev = max( NoXprev1, NoXprev2 ) * invDistToPoint;
     float Zprev = mul( mWorldToViewPrev , float4( Xprev, 1.0 ) ).z;
     float NoVprev = NoXprev / abs( Zprev );
     float4 relativePlaneDist = abs(NoVprev * abs(prevViewZ) - NoXprev);

     return step( relativePlaneDist , threshold );
  }
```
仅当整个足迹有效才用双三次,否则退回 2×2 双线性;双线性用自定义权重避免使用被拒样本(如去遮挡处理拒绝或法线背向样本:平面距离近 0 但法线反向)。只要足迹至少一个样本对当前帧有效,累积帧数加 1(A+=1)。此阶段还做最终棋盘解算。

#heading(level: 2)[49.8　镜面累积]
镜面累积同漫反射步骤:去遮挡跟踪、递增累积帧数、棋盘解算;但因镜面重投影一般不能仅靠表面运动,ReBLUR 中为表面运动与虚拟运动重投影的组合。

#heading(level: 3)[49.8.1　基于表面运动的镜面重投影]
用常规表面运动向量重投影镜面历史;若累积因子固定,对低\/中粗糙度、掠射角、高视差无效。视差是相机

#fig([图 49-5], [两帧间当前与上帧位置视差。], image("../figures/ch49_fig05.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 49-3　计算视差。]
```
    float ComputeParallax( float3 X, float3 Xprev, float3 cameraDelta )
    {
       float3 V = normalize(X);
       float3 Vprev = normalize(Xprev - cameraDelta);
       float cosa = saturate( dot(V, Vprev) );
       float parallax = sqrt( 1.0 - cosa * cosa ) / max(cosa, 1e-6);
       parallax *= 60; // Optionally normalized to 60 FPS

       return parallax;
    }
```
运动向量投影与到点距离之比,即新观察方向相对上帧的变化(图 49-5)。视差重要性质:相机只旋转不移动时全帧视差 0,此时可无瑕疵重投影上帧(静态世界),因简单重投影保持观察向量。视差可用清单 49-3 计算,用于估计表面镜面运动(常规 MV)置信度:；调整累积速度(视差大则更快累积);；按视差钳制重投影历史(视差大则多钳制)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 49-4　估计镜面累积。]
```
  // MAX_ACCUM_FRAME_NUM = 32-64
  // SPEC_ACCUM_BASE_POWER = 0.5-1.0 (greater values lead to less aggressive
      accumulation)
  // SPEC_ACCUM_CURVE = 1.0 (aggressiveness of history rejection depending on
      viewing angle: 1 = low, 0.66 = medium, 0.5 = high)
  float GetSpecAccumSpeed(float Amax, float roughness, float NoV, float
      parallax)
  {
     float acos01sq = 1.0 - NoV; // Approximation of acos^2 in normalized
                          // form
     float a = pow(saturate(acos01sq), IsReference() ? 0.5 : SPEC_ACCUM_CURVE
         );
     float b = 1.1 + roughness * roughness;
     float parallaxSensitivity = (b + a) / (b - a);
     float powerScale = 1.0 + parallax * parallaxSensitivity;
     float f = 1.0 - exp2(-200.0 * roughness * roughness);
     f *= pow(saturate(roughness), SPEC_ACCUM_BASE_POWER * powerScale);
     float A = MAX_ACCUM_FRAME_NUM * f;

     return min(A, Amax);
  }
```
后者 ReBLUR 未用,因预模糊空间滤波不足以保证充分降噪,高局部方差妨碍时域累积用宽方差颜色钳制(若输入较干净仍可用)。可定义 A=f(A,n·v,parallax) 估计不增加时域滞后的最大允许累积帧数;f 应:低粗糙度更小;|n·v| 小更小(Fresnel 不随表面运动);视差大(两帧视角变化大)更小。经验发现清单 49-4 效果良好。最终仅用表面运动重投影合并历史的步骤:

#fig([图 49-6], [反射虚拟位置。], image("../figures/ch49_fig06.png", width: 11.98cm))
1. parallax=ComputeParallax(X,Xprev,cameraDelta)(清单 49-3);2. A\_surf=#h(0pt, weak: true);GetSpecAccumSpeed#h(0pt, weak: true);(A,roughness,NoV,parallax)(清单 49-4);3. 用表面运动重投影镜面历史;4. current=lerp(history,input,1\/(1+A\_surf))。

#heading(level: 3)[49.8.2　基于虚拟运动的镜面重投影]
虚拟运动重投影对镜面反射有效:反射世界有自己的运动,基于反射虚拟位置运动(图 49-6)。着色器中基于虚拟运动投影到上帧可计算为(假设 v 指向表面外):

```
    float3 Xvirtual = X - V * hitDist;
    float2 pixelUvVirtualPrev = GetScreenUv( gWorldToClipPrev , Xvirtual );
```
结果纹理坐标取重投影历史;直接用只对纯镜面(roughness=0)有效,一般镜面瓣可"压平",使反射"视觉上"更靠近表面;直觉虚拟运动在 roughness=1 时应解为表面运动(图 49-7)。良好数学近似

#fig([图 49-7], [粗糙度与镜面反射。], image("../figures/ch49_fig07.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 49-5　镜面主导因子。]
```
  float GetSpecularDominantFactor(float NoV, float roughness)
  {
     float a = 0.298475 * log(39.4115 - 39.0029 * roughness);
     float f = pow(saturate(1.0 - NoV), 10.8649)*(1.0 - a) + a;

     return saturate(f);
  }
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 49-6　反射世界中的虚拟位置。]
```
  float3 GetXvirtual(float3 X, float3 V, float NoV, float roughness, float
      hitDist)
  {
     float f = GetSpecularDominantFactor(NoV, roughness);
     return X - V * hitDist * f;
  }
```
基于镜面主导方向计算,定义主导方向 dGGX 多接近法线 n 或反射向量 r(清单 49-5;实现详 Lagarde 与 de Rousiers \[2, p.69\])。虚拟位置计算如清单 49-6,引入缩放因子 f 表示依当前粗糙度、法线、视图向量虚拟位置应多接近表面位置;因子接近 0(dGGX 近 n 且粗糙度高)时解为表面位置。但加入后虚拟运动仍留很多瑕疵与鬼影,

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 49-7　虚拟运动置信度。]
```
       // Out of screen
       float isInScreenVirtual = float(all(saturate(pixelUvVirtualPrev) ==
          pixelUvVirtualPrev));
       float virtualHistoryConfidence = isInScreenVirtual;

       // Normal
       virtualHistoryConfidence *= GetNormalWeight(roughness, N,
          prevNormalVirtual);

       // Roughness
       virtualHistoryConfidence *= GetRoughnessWeight(roughness,
          prevRoughnessVirtual);

       // Hit distance
       float hitDistMax = max(hitDistVirtual , hitDist);
       float hitDistDelta = abs(hitDistVirtual - hitDist) / (hitDistMax + viewZ
          );
       float thresholdMin = 0.02 * smoothstep(0.2, 0.01, parallax);
       float thresholdMax = lerp(0.01, 0.25, roughness * roughness) +
          thresholdMin;
       virtualHistoryConfidence *= smoothstep(thresholdMax , thresholdMin ,
          hitDistDelta);
```
因需考虑反射世界中去遮挡等因素;多个因素相乘以得聚合参数"虚拟运动置信度"(清单 49-7),用于:按方差颜色钳制把重投影历史钳到输入的程度;置信度低时加速历史累积。基于命中距离的置信修正需较干净命中距离,故 ReBLUR 也降噪命中距离;输入命中距离太吵,将输入命中距离与表面视差修正重投影(快累积)混合降噪。镜面主导因子用于混合表面运动与虚拟运动重投影——第二要素可称虚拟运动量。因虚拟运动只对平面正确,局部曲率可解透镜方程调整虚拟点位置\/虚拟运动量。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 49-8　镜面累积组合方案。]
```
  // Reproject history using surface motion.
  float2 uvPrev = GetScreenUv(gWorldToClipPrev , Xprev);
  float4 historySurf = ApplyBilinearFilterWithCustomWeights(historyTexture ,
      uvPrev, occlusion2x2); // (Listing 49-2)

  // Find surface motion-based accumulation speed (Listing 49-4).
  float Asurf = GetSpecAccumSpeed(A, roughness, NoV, parallax);

  // Combine surface motion-based reprojected
  // history with the noisy input.
  float Ahitdist = min(Asurf, maxHitDistAccumulatedFrameNum);
  float4 currentSurf;
  currentSurf.xyz = lerp(historySurf.xyz, input.xyz, 1/(1 + Asurf));
  currentSurf.w = lerp(historySurf.w, input.w, 1/(1 + Ahitdist));

  // Find Xvirtual (Listing 49-6).
  float3 Xvirt = GetXvirtual(X, V, NoV, roughness, currentSurf.w);

  // Reproject history using virtual motion.
  float2 uvPrevVirt = GetScreenUv(gWorldToClipPrev , Xvirt);
  float4 historyVirt = ApplyBilinearFilter(historyTexture , uvPrevVirt);

  // Estimate virtual motion confidence (Listing 49-7).
  float confidence = isInScreenVirtual;
  confidence *= GetNormalWeight(...);
  confidence *= GetRoughnessWeight(...);
  confidence *= GetHitDistanceWeight(...);

  // Compute amount of virtual motion.
  float amount = GetSpecularDominantFactor(NoV, roughness);
  amount *= isInScreenVirtual;
  amount *= GetNormalWeight(...); // optional

  // Apply optional wide variance clamping to the virtually
  // reprojected history if confidence is low.
  float4 historyVirtClamped = ApplyVarianceClamping(historyVirt);
  float f = lerp(confidence, 1, roughness * roughness);
  historyVirt = lerp(historyVirtClamped , historyVirt , f);

  // Find virtual motion-based accumulation speed.
  float Avirt = GetSpecAccumSpeed(A, roughness, NoV, 0);

  // Adjust virtual motion-based accumulation speed for low confidence.
  float Amin = min(Avirt, MIP_NUM * sqrt( roughness )); // MIP_NUM = 3-4
  float a = lerp( 1/(1 + Amin), 1/(1 + Avirt), confidence );
  Avirt = 1.0 / a - 1.0;
```
#heading(level: 3)[49.8.3　组合方案]
把各部分组合成重投影上帧镜面历史纹理的完整方案(清单 49-8);《赛博朋克 2077》应用示例见图 49-8。

#fig([图 49-8], [《赛博朋克 2077》光追。左:降噪前;右:降噪后。], image("../figures/ch49_fig08.png", width: 12.02cm))
#heading(level: 2)[49.9　采样空间]
ReBLUR 基于世界空间核收集图像样本:漫反射围绕像素法线构建采样基;镜面围绕反射 dGGX(图 49-9);切向量垂直于像素法线,允许依视角缩放以实现真实镜面拉长。清单 49-9 计算 Poisson 盘样本分布平面。

#fig([图 49-9], [采样空间。], image("../figures/ch49_fig09.png", width: 12.01cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 49-9　获取核基。]
```
  float2x3 GetKernelBasis( float3 V, float3 N, float roughness = 1.0 )
  {
     float3x3 basis = ConstructBasis( N );
     float3 T = basis[ 0 ];
     float3 B = basis[ 1 ];

     float NoV = abs( dot( N, V ) );
     float f = GetSpecularDominantFactor( NoV, roughness );
     float3 R = reflect( -V, N );
     float3 D = normalize( lerp( N, R, f ) );
     float NoD = abs( dot( N, D ) );

     if( NoD < 0.999 && roughness != 1.0 )
     {
        float3 Dreflected = reflect( -D, N );
        T = normalize( cross( N, Dreflected ) );
        B = cross( Dreflected , T );

        float NoV = abs( dot( N, V ) );
        float acos01sq = saturate( 1.0 - NoV );
        float skewFactor = lerp( 1.0, roughness, sqrt( acos01sq ) );
        T *= skewFactor;
     }

     return float2x3( T, B );
  }
```
#heading(level: 2)[49.10　空间滤波]
空间滤波用 8 tap Poisson 盘随机采样;最终样本权重为若干权重乘积:


```
    float GetSpecularLobeHalfAngle( float linearRoughness , float percentOfVolume
        = 0.75 )
    {
       float m = linearRoughness * linearRoughness;
       return atan( m * percentOfVolume / ( 1.0 - percentOfVolume ) );
    }
```
#h(0pt, weak: true);GetSpecularLobeHalfAngle#h(0pt, weak: true); 实现详见 \[2, p.72\]。

#heading(level: 2)[49.11　抗滞后]
时域稳定通道有自己历史,在钳到当前帧前比时域累积历史更慢;抗滞后基于慢(时域累积)与更慢(时域稳定)历史的相对差。分基于命中距离与基于强度两类;差大则减少累积帧数,下帧从此新值继续累积。


#heading(level: 2)[49.12　局限]
ReBLUR 处理来自特定方向的纯辐射度,空间滤波可把能量重分配到邻像素;若传辐照度(含材质信息)则可能模糊很多细节,故 BRDF 材质应在降噪后应用。ReBLUR 空间滤波基于镜面主导方向,使漫反射降噪成为 roughness=1 的镜面降噪特例;这意味着对非朗伯漫反射、逆反射、各向异性镜面(扩展支持不难)、多瓣镜面或多层材质不够准确;多层\/多瓣材质当前实现可逐层(逐瓣)降噪。

#heading(level: 2)[49.13　性能]
降噪器有三种变体:仅漫反射、仅镜面、漫反射-镜面组合。下表为组合版在 RTX 3090、2560×1440 原生分辨率的逐通道性能:

通道\/耗时(ms):预模糊 0.48;时域累积 0.59;mip 生成 0.10;历史修复 0.30;模糊 0.40;后模糊 0.44;时域稳定 0.41;总计 2.72。

#heading(level: 2)[49.14　未来工作]
未来计划支持各向异性粗糙度,研究推导镜面反射所需虚拟运动向量的替代方法;比较 ReBLUR 的 Poisson 盘采样与 Á-Trous(如 ReLAX、SVGF \[6\] 的分层空间滤波),探索结合两者。

#heading(level: 2)[参考文献]
#refentry("[1]", [Hardie, R. C. and Barner, K. E. Rank conditioned rank selection filters for signal restoration. IEEE Transactions on Image Processing, 3(2):192–206, 1994. DOI: 10.1109\/83.277900.])
#refentry("[2]", [Lagarde, S. and de Rousiers, C. Moving Frostbite to physically based rendering. SIGGRAPH Course, https:\/\/seblagarde.files.wordpress.com\/2015\/07\/course\_notes\_ moving\_frostbite\_to\_pbr\_v32.pdf, 2014.])
#refentry("[3]", [NVIDIA. NVIDIA real-time denoisers. https:\/\/developer.nvidia.com\/nvidia-rt-denoiser, 2021.])
#refentry("[4]", [Panteleev, A. Rendering perfect reflections and refractions in path-traced games. NVIDIA Developer Blog, https:\/\/developer.nvidia.com\/blog\/rendering-perfect-reflections-and- refractions-in-path-traced-games\/, August 13, 2020. Accessed February 10, 2021.])
#refentry("[5]", [Salvi, M. An excursion in temporal supersampling. Presentation at Game Developers Conference, https: \/\/www.dropbox.com\/sh\/dmye840y307lbpx\/AAAQpC0MxMbuOsjm6XmTPgFJa?dl=0, 2016. Accessed February 10, 2021.])
#refentry("[6]", [Schied, C., Kaplanyan, A., Wyman, C., Patney, A., Chaitanya, C. R. A., Burgess, J., Liu, S., Dachsbacher, C., Lefohn, A., and Salvi, M. Spatiotemporal variance-guided filtering: real-time reconstruction for path-traced global illumination. In Proceedings of High Performance Graphics, 2:1–2:12, 2017. DOI: 10.1145\/3105762.3105770.])
#refentry("[7]", [Shyshkovtsov, O., Archard, B., Karmalsky, S., and Zhdan, D. Exploring the ray traced future in Metro Exodus. Presentation at Game Developers Conference, https:\/\/www.gdcvault.com\/play\/1026159\/Exploring-the-Ray-Traced-Future, 2019. Accessed February 10, 2021.])
#refentry("[8]", [Zhdan, D. Fast denoising with self stabilizing recurrent blurs. Presentation at Game Developers Conference, https:\/\/www.gdcvault.com\/play\/1026701\/Fast-Denoising-With-Self-Stabilizing, 2020. Accessed February 10, 2021.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
