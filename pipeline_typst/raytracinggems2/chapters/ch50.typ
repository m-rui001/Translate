// 第 50 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(50, [Unreal Engine 4 中光线追踪内容兼容性的实用方案])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Evan Hart NVIDIA
]
Evan Hart NVIDIA

#heading(level: 2)[摘要]
现代图形硬件为实时光线追踪提供特性与性能,但游戏等消费级应用必须面向旧硬件以服务庞大装机量。本章讨论在此类旧内容中使用光线追踪的若干挑战与解决方案,尤其展示混合光栅\/光线追踪半透明方案,以及一套动画植被方案。

#note([UE4 Marketplace \[4\]。])
#heading(level: 2)[50.1　引言]
光线追踪带来许多此前对游戏等实时应用困难或不实际的图形效果,但消费级应用负担沉重的旧硬件兼容。效果与美术必须面向发布时占绝大多数装机量的平台创作,故开发重点必须放在为光栅化调优的内容上,留给专门光线追踪调优的周期有限。个人年计的资产开发难以重写,当前实时游戏中启用光线追踪的途径是让光线追踪适应已为光栅化创作的内容。本章给出解决半透明与植被两种常见渲染情境挑战的技术,已在上市游戏中成功启用光线追踪效果;算法虽在 Unreal Engine 中实现,但广泛适用。NVIDIA 的 UE4 定制分支 NvRTX(可在 GitHub https:\/\/github.com\/NvRTX\/UnrealEngine 获取)演示了这些技术及更多实现。

#heading(level: 2)[50.2　混合半透明]
游戏中半透明通常指任何非不透明之物;光栅化中即对其他几何做 alpha 混合。涵盖玻璃、水及烟雾火焰等粒子效果,半透明对象因大量重叠表面带来特殊着色与合成挑战。

#heading(level: 3)[50.2.1　动机]
UE4 中光线追踪半透明的标准实现在单个通道处理所有半透明效果:从观察者追踪主射线到最近不透明表面前方(深度缓冲提供最大距离),射线对最近命中着色(含反射反弹与必要阴影射线),再发射续行射线。

#fig([图 50-2], [光线追踪半透明在着色上带来显著提升,但美术通常按光栅化创作内容。本场景为 Amazon Lumberyard Bistro \[1\] 的变体。], image("../figures/ch50_fig02.png", width: 11.98cm))
依设置与材质类型,续行射线可能折射;正确设置与内容下算法质量很高:半透明交互完美排序,着色显著优于光栅半透明(图 50-2),原生支持折射。但达成此结果需内容适当配置;缺少调优常出现性能与图形瑕疵。完全光线追踪半透明最直接的性能挑战来自按光栅化创作的粒子效果:粒子系统常用多个 sprite 重叠在同一像素产生体积效果,每层完整光线追踪需额外射线与一次着色;即使 8 层光线追踪交互对简单火焰烟雾粒子系统也过少,射线过早终止会出现明显空洞;更严重的是,该重叠级别追踪成本约是光栅化的 10 倍。粒子系统虽最常见,性能挑战不限于它们:美术可能在餐厅放几十个小玻璃杯,本无意让其显著影响画面。由于合成依赖顺序,不能混搭半透明渲染方法:完全光线追踪半透明是全有或全无,只能为所有半透明付成本或完全放弃增强。

完全光线追踪半透明的质量挑战更多样:粒子仍是首位,UE4 中许多旧内容依赖旧粒子系统 Cascade(而非较新 Niagara),Cascade 完全不支持光线追踪,启用完整光线追踪半透明会使所有 Cascade 粒子消失,开发者只能在重写系统或放弃半透明光线追踪间选择。即便支持所有粒子系统,按屏幕对齐公告板创作的方式在新渲染方法下未必成立。下一挑战是折射与畸变:光栅半透明通常只把畸变作为精心放置的特效;光线追踪半透明通过折射自然完成,要求要么禁用折射,要么把所有材质的折射率配置正确——在非为光线追踪设计的内容中折射参数配置错误很常见。例如游戏通常用双面四边形表示窗户,即便折射率对基于物理渲染正确,缺少表示玻璃背面的第二个四边形也会导致畸变:射线会像进入实心玻璃块一样沿折射方向继续。最后,最佳性能调优参数(限制追踪层数)也带来图像瑕疵:超出限制的半透明表面不渲染,尽管前面一两层影响最大,对象完全消失仍不理想(图 50-3)。

#fig([图 50-3], [只有单层半透明时,重叠玻璃会在重叠区域使较远玻璃消失。], image("../figures/ch50_fig03.png", width: 11.98cm))
#heading(level: 3)[50.2.2　我们的混合方法]
混合半透明在光线追踪半透明与光栅半透明间架桥:适合光栅化的效果走光栅化,光线追踪着色用于窗玻璃等更重要表面。混合半透明把光线追踪结果放入离屏缓存,解决前述排序问题:缓存独立捕获各半透明层的辐射度而非合成,使光栅半透明阶段可查询缓存着色结果替换光栅化着色值。所有希望获得光线追踪效果的光栅半透明图元渲染两次(光追一次、光栅一次)。因用光栅化合成一切,混合半透明不能提供完全光追半透明的顺序无关透明优势,但它面向已处理该挑战的旧内容;折射与畸变沿用光栅化方法,效果不比光栅化好但无需美术专门调优即可一致工作。结果是与已有内容调优的光栅系统性能和功能一致,同时以很低资产管线成本显著改善窗户等着色(图 50-4)。混合半透明的光线追踪着色缓存把样本存于屏幕空间纹理数组,帧缓冲每像素含最多 N 层着色半透明表面(事件),每个事件存反射辐照度与到视点距离,不合成透射——透射由合成时的混合操作施加。创建缓存只需对标准光追透明算法做简单修改:每像素从眼睛向场景追踪射线,最大距离受已写入帧缓冲的不透明几何限制;对最近命中着色并写入第一层,再前进步进并再次追踪记录更多事件(必要时)。清单 50-1 为光线生成伪代码。缓存创建后,光线追踪结果须按光栅透明顺序合成。半透明材质着色器增加检查缓存的代码:先查第 0 层看该像素是否写有光追数据,若有则将到视点距离与缓存比较,在阈值内则使用缓存着色数据;不支持光追的对象用一致分支跳过查找。清单 50-2 为应用缓存数据的代码。合成阶段保留原本会应用的着色功能,因此无论多少层半透明都能给出合理结果。

#fig([图 50-4], [混合半透明复现完全光线追踪最重要的视觉增强,同时继续支持光栅化元素。], image("../figures/ch50_fig04.png", width: 11.98cm))

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 50-1　光线生成伪代码。]
```
    GBufferData OpaqueData = ReadGBufferForPixel();

    FarPosition = ReconstructionPosition(OpaqueData);

    RayDescription Ray;
    Ray.Origin = ViewerPosition;
    Ray.Direction = normalize(FarPosition - ViewerPosition);
    Ray.MinT = 0.0;
    Ray.MaxT = length(FarPosition - ViewerPosition) - Epsilon;

    for(int Event = 0; Event < MaxEvents; Event++)
    {
       Payload HitData = Trace(Ray);
       if(!HitData.IsHit)
       {
          Break;
       }
       else
       {
          Color = ShadeHit(HitData);
          Distance = HitData.Distance;
          RecordLayer(Event, Color, Distance);
       }

       // Step forward for next search.
       Ray.MinT += HitData.Distance + Epsilon;
    }
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 50-2　半透明缓存查找伪代码。]
```
    Color = ComputeShadingForTranslucentPixel();

    if (SupportRayTracing)
    {
       // Check if any layers were captured.
       if (Layers[pixel][0].Distance > 0)
       {
          Distance = Length(WorldPosition - ViewPosition);

          for(Layer = 0 : NumLayers - 1)
          {
             LayerDist = Layers[Pixel][Layer].Distance;
             Delta = abs(Distance - LayerDistance);

             if (Delta/Distance < Threshold)
             {
                // Surface matches the cached data.
                Color = Layers[pixel][Layer].Color;
                break; // Exit the loop.
             }
          }
       }
    }
```
#fig([图 50-5], [混合半透明可平滑回退到光栅效果,而内容在多数系统中本就依赖该效果。], image("../figures/ch50_fig05.png", width: 11.98cm))
顶部 N 层获得光追着色,更深层回退到光栅效果(图 50-5)。最顶层对图像贡献最大,通常追踪单层半透明即足够。

#heading(level: 3)[50.2.3　与顺序无关透明的关系]
混合半透明明确避免解决半透明表面顺序问题,但有相似之处:深度剥离 \[3\] 把半透明转为层以按深度合成,A-buffer \[2\] 生成逐像素排序透明表面列表。这些概念与混合半透明使用的有序样本缓存相关;与之不同,该结构仅确保捕获最近事件并优化缓存查找。混合算法不排除合成阶段使用 OIT 方法:它依赖用于合成标准光栅透明的方法,关键要求是光栅与光追分量使用同一种排序方法。

#heading(level: 3)[50.2.4　性能]
如所有高级视觉效果,管理并扩展性能很重要。如前所述,混合半透明可通过减少参与光追半透明的对象及限制捕捉层数来减少着色量。

#fig([图 50-6], [此场景中混合半透明以三分之一成本获得更好整体质量。注意纯光追版本中许多玻璃器皿因折射事件数耗尽而不完整。所有计时在 RTX 3090、1920×1080 下取得。], image("../figures/ch50_fig06.png", width: 11.98cm))
#align(center, image("../figures/ch50_eq07.png", width: 3.00cm))
更平滑退化是混合半透明性能优势的核心:相同着色事件数下,混合版追踪成本与纯光追几乎相同——复杂测试场景着色两层折射射线,纯光追 16.1 ms,混合光追 16.2 ms(图 50-6a),混合法另需 1.5 ms 光栅化半透明(均在 RTX 3090、1920×1080 测试)。但纯光追场景即使两层事件仍有半透明对象消失,混合场景无对象消失,且可降到单层几乎无视觉影响,成本降至 7.9 ms;混合的着色缓存层还可用棋盘格\/交错方式以半分辨率渲染并在合成时上采样,样本减半使光追成本减半至 4 ms(图 50-6b)。此外,所有光追半透明都可借光栅化为屏幕计算潜在透明像素掩码:把少数参与光追的半透明对象针对深度缓冲光栅化,可快速标记可能产生半透明命中的像素,光线生成着色器对无覆盖区域可直接不发射射线。多数场景可省下数十万条射线,成本常低于 0.1 ms;收益取决于场景半透明量。

#heading(level: 2)[50.3　植被]
植被几乎是所有游戏户外环境不可或缺的部分,涵盖大树到草。UE4 与多数游戏一样,大部分植被由专门系统处理以允许所需高密度:系统复制数十到数百个网格实例(不同变换)形成丰富环境;除静态变换外,通常还有顶点着色器动画(哪怕只是正弦波摆动草),为场景带来生机。

#heading(level: 3)[50.3.1　表示动画植被]
游戏光线追踪中支持植被的关键是数据管理。利用植被实例化是控制成本第一步:把植被作为实例放入 TLAS 并共享 SBT 条目,可控制成千上万对象成本。UE4 中一个中等森林场景,若独立设置光追实例耗 CPU 超过 6 ms,共享设置仅 0.6 ms。甚至可能值得放弃多级细节,因为管理多级细节成本可能超过收益。管理实例的一方面是高效剔除:光追使剔除更难,因反射射线难计入;好的方案是从视点把包围球投影为立体角剔除,1–2 度剔除角可在绝大多数情况下尊重对象影响屏幕面积,高树准确投长影并在反射中显著,而数千小草丛影响最小。植被环境运动大幅放大数据管理问题并引入自身成本:每个不同变形都需唯一 BLAS,即给场景所有植被加环境运动的简单顶点着色器在光追看来产生数千个唯一网格。朴素方案需对每个实例运行计算着色器更新顶点,再每帧重新拟合或重建 BLAS;UE4 简单森林测试显示即使限制每类 256 实例,在 RTX 3090 上也耗超 50 ms GPU 处理,实时不可行。更实际回退是跳过环境运动,保持实例中性姿态:仅把静态对象实例放入 TLAS,对许多游戏场景已相当合理,保证植被大小与大致位置准确;光追表示只在次级效果中被观察,反射显示位置正确、光照正确的植被,不细看时缺少运动常被忽略(大而近完美的镜反射不常见)。阴影与环境光遮蔽等遮挡效果常可接受缺少运动,尤其投射到移动对象时,可接受程度依内容而定;静止对象上的静止叶影有时显眼,尤其阴影贴图产生的阴影在动时。无需前述 50 ms 完整精确运动:只要阴影运动大致与观察者所见植被行为一致即可令人信服。在多个实例间复用动画可使阴影行为与植被运动一致,且无需精确匹配:共享动画是独立变形网格模拟的简单扩展,只需结果保持与原始网格相同的中性坐标帧,实例的平移、旋转、缩放仍生效以产生可信动画实例。最小化模拟实例数很重要:通常每种不同植被网格仅模拟一个实例即可。


#heading(level: 3)[50.3.2　不精确遮挡]
纯静态植被或复制动画对反射及向其他对象投影阴影相当好,但植被自身遮挡(self-occlusion)需更多注意。因为顶点

#fig([图 50-7], [精确阴影测试显示明显硬阴影瑕疵:用于投射阴影射线的几何与测试阴影射线的几何不一致。仅对已知有该问题的像素施加随机偏移可隐藏瑕疵并保留……], image("../figures/ch50_fig08.png", width: 11.98cm))
#note([整体外观。])
着色器动画与 BVH 中植被实例的动画不精确匹配,很可能出现不正确自遮挡。最易观察的是 BVH 中无动画植被与光栅场景中动画植被测试:植被运动进出静态表示时会出现切片状条纹阴影(图 50-7a)。与多数植被挑战一样,好方案是拥抱已有近似:植被渲染用多个公告板和叶片卡片表示植物叶体积,渲染空间可视为体积,遮挡测试也可视为体积,可用统计采样近似体积内阴影(图 50-7b)。对阴影射线最小命中距离 TMin 施加随机偏移即可实现(图 50-8),效果如在光源方向植被上方评估一团样本。随机化会产生噪声阴影,但阴影本就依赖降噪与时域反走样产生柔和抗锯齿结果;把偏移放在 TMin 而非射线起点会增加仍返回阴影结果的射线报告距离,有助于降噪(降噪锐度与报告命中距离关联)。见清单 50-3。

#fig([图 50-8], [紫色与蓝色表面逻辑上相同,但光追(紫)与光栅(蓝)表示不同。因不匹配,从蓝色表面直接发射的射线会处于阴影中;对射线施加随机偏移可使若干样本……], image("../figures/ch50_fig09.png", width: 11.98cm))
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 50-3　不精确阴影射线设置。]
```
    RayDesc Ray = GenerateOcclusionRay(
       LightParameters ,
       WorldPosition , WorldNormal ,
       RandSample);

    // Apply standard bias to avoid depth fighting artifacts.
    ApplyCameraRelativeDepthBias(Ray, PixelCoord , DeviceZ, WorldNormal ,
       NormalBias);

    // If using inexact occlusion tests, apply bias to TMin.
    if (NeedsInexactOcclusion())
    {
       Ray.TMin += GetRandomOffset() * MaxBiasForInexactGeometry;
    }
```
#note([避免自遮挡。])

最后,不精确阴影测试只宜用于需要该测试的对象与材质。已部署两种解决:第一,植被是主要用例,G-buffer 属性(如着色模型)可识别希望获得该效果的几何,对 UE4 的 #h(0pt, weak: true);TWO\_SIDED\_FOLIAGE#h(0pt, weak: true); 着色模型应用可覆盖最常见情况,缺点是树枝等对象不参与;更精确方案是显式标记目标几何,可在 G-buffer 有空余位时加一位;更一般地,额外运行仅模板通道也是好方案:G-buffer 中已有几何在深度缓冲,该通道可跳过像素着色器产生 alpha 混合,并依靠把深度函数设为 equal 处理 alpha 测试裁掉的像素。


#heading(level: 2)[50.4　小结]
本章混合半透明与植被技术单独不足以处理把光线追踪加入光栅内容时的全部挑战,但它们是工具箱中的方法;与 UE4 等引擎中其他工具结合可产生出色结果。

#heading(level: 2)[参考文献]
#refentry("[1]", [Amazon Lumberyard. Amazon Lumberyard Bistro. Open Research Content Archive (ORCA), http:\/\/developer.nvidia.com\/orca\/amazon-lumberyard-bistro, 2017.])
#refentry("[2]", [Carpenter, L. The A-buffer, an antialiased hidden surface method. ACM SIGGRAPH Computer Graphics, 18(3):103–108, 1984. DOI: 10.1145\/800031.808585.])
#refentry("[3]", [Everitt, C. Interactive order-independent transparency. http:\/\/developer.download. nvidia.com\/assets\/gamedev\/docs\/OrderIndependentTransparency.pdf, 2001.])
#refentry("[4]", [Nature Manufacture. Forest - environment set. Unreal Engine Marketplace, https:\/\/www.unrealengine.com\/marketplace\/en-US\/product\/forest-environment-set, 2019.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
