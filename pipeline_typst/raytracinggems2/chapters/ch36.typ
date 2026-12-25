// 第 36 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(36, [弯曲射线遍历])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Christiaan Gribble SURVICE Engineering
]
#heading(level: 2)[摘要]
我们给出穿过空间变化折射率体积的弯曲射线遍历实现,动机来自梯度场断层成像问题(未知可压缩流的模拟、重建与可视化)。重建尤其需要计算、存储并稍后取回每条射线上的采样点,因而需多通道遍历算法克服潜在繁重内存需求。实现该算法的数据结构与函数也支持直接可视化,包括不同折射率对象的渲染。我们突出 OWL(OptiX 7 封装库)中的 GPU 实现,演示重建采样与折射对象交互渲染,并以宽松开源许可提供源码。

#heading(level: 2)[36.1　引言]
几何光学(射线光学)把光传播建模为独立射线,按一组几何原理穿过并作用于不同光学介质。射线是垂直于传播波前的直线或曲线。假设:；均匀介质中沿直线;；折射率变化介质中沿曲线;；在两介质界面弯曲(有时分裂);；传播中可被介质散射或吸收。

#fig([图 36-1], [弯曲射线遍历。我们给出穿过空间变化折射率体积的多通道弯曲射线遍历算法,用于未知可压缩流模拟、重建与可视化(左图)及……], image("../figures/ch36_fig01.png", width: 11.98cm))
#note([折射对象的交互渲染(右图)。])
许多图形算法用几何光学捕捉成像、反射、折射等光照效果;这里用其实现弯曲射线遍历,并应用于梯度场断层成像与交互渲染,探索工业成像应用(可压缩流模拟\/重建\/可视化)近实时决策。重建需计算、存储、稍后取回每条射线采样点,故需多通道遍历。图 36-1 为渲染图。下文简要回顾物理基础,突出重建采样与折射对象交互渲染用途,再回顾 OWL \[24\] 中的多通道 GPU 实现,并提供完整源码 \[5\]。

#fig([图 36-2], [费马原理与折射定律示意。费马原理:光在两点 A、B 间沿耗时最短路径传播。(a) 两不同均匀折射率介质中,点 P 为……], image("../figures/ch36_fig02.svg", width: 12.47cm))
#heading(level: 2)[36.2　背景]
用弯曲射线遍历解决梯度场断层成像与交互渲染;交互渲染高质量图像的能力源自同一物理原理:光穿过并作用于不同光学介质的传播。

#heading(level: 3)[36.2.1　折射]
介质折射由费马原理 \[3\] 支配,连接几何光学与波动光学:光在两点间沿耗时最短路径。考虑两不同均匀折射率介质(图 36-2a),点 A 在第一介质、B 在第二介质,发生折射的点 P 使光沿路径 AB 时间最小。由折射定律(斯涅尔定律):

#align(center, image("../figures/ch36_eq03.svg", width: 11.84cm))
#note([空间变化,如可压缩流场。])
#fig([图 36-3], [PowerFlow3D 管线。PowerFlow3D 是采集、处理与可视化实验流三维结构的原型系统,结合现代高性能计算与现有采集、重建……], image("../figures/ch36_fig04.svg", width: 11.98cm))
#note([三维流动特征可视化,帮助揭示未知流底层结构的关键信息。])
但对折射率空间变化介质,路径 AB 自身连续变化(图 36-2b),折射光沿曲线;这体现在光穿过可压缩流场,每点折射率随流体密度变化。

#heading(level: 3)[36.2.2　梯度场断层成像]
多通道弯曲射线遍历支持 PowerFlow3D \[6\]——端到端采集、重建、可视化未知流结构的原型系统,基于 Atcheson 等 \[1\]:用摄像机阵列测可压缩流折射率(二维偏转传感)及计算三维折射率梯度场(三维断层重建)的方法。管线见图 36-3。二维偏转传感与三维重建基于背景导向纹影(BOS)成像过程 \[20\],由光学非均匀介质连续折射支配;光传播由几何光学射线方程描述:

其中 n 为折射率场,x 为光子位置,ds 为沿射线微分路径长。

其中 c 为曲线路径$,d_("in")$ 与 $d_("out")$ 为进出介质方向。


#fig([图 36-4], [梯度场断层成像:重建。], image("../figures/ch36_fig05.svg", width: 11.98cm))
通常迭代至终止条件;最后积分梯度场 ∇n 得折射率场 n,类比由法线计算曲面,用离散拉普拉斯:∆n=∇·∇n (36.8),左端离散,右端由恢复的 ∇n 算,解泊松方程得 n。流程见图 36-4;高性能内存高效弯曲射线遍历(步骤 3)是关键。我们用 Eigen \[7, 12\] 做 PowerFlow3D 数值处理(线性系统求解、泊松积分);Eigen 是 C++ 模板线性代数\/矩阵\/向量\/数值求解库,用 SIMD、避免动态分配、展开循环、缓存友好。重建可行性依赖 S 稀疏:矩阵元素是沿基函数的线积分$(36.9),N_(m)$ 为所有视图同时偏转测量数$,N_(b)$ 为基函数数$;N_(m)="width" × "height" × N_(v),N_(b)=N_(x) × N_(y) × N_(z);$稠密 64 位双精度下 S 需数 PB 内存。沿用 Atcheson 等 \[1\] 用有限支撑基函数施加稀疏:径向对称线性基 $Φ_(i)=max(0,1− r),$保持稀疏并允许三维解空间插值;基函数对齐规则网格,排除支撑完全在保守视觉外壳外的;这种视觉外壳受限断层成像为火焰重建引入 \[10\],对稀疏输入视图以合理资源重建梯度必要。构造并高效求解稀疏线性系统(步骤 4–5)用 Eigen 稀疏最小二乘共轭梯度(LSCG);Eigen 单次求解只用 SIMD,我们在步骤 5 多线程同时跑三个求解实例(每梯度分量一个)。同样用 Eigen 超节点 LU 分解解泊松方程(步骤 6)。当前原型运行时间受步骤 5 限制,而非步骤 3\/4\/6;详见 Gribble 等 \[6\]。

这里左端离散,右端由恢复的 ∇n 计算,解泊松方程得 n。

基函数 $Φ_(i)$ 上的线积分构成矩阵 S 的元素。

#fig([图 36-5], [三维折射率梯度场直接可视化。除重建外,还用弯曲射线遍历交互可视化与高保真模拟数据捕获;(a) 直接可视化揭示……], image("../figures/ch36_fig06.png", width: 11.98cm))
利用显式多线程;不过当前 PowerFlow3D 总体运行时间受步骤 5 限制。

#heading(level: 3)[36.2.3　交互渲染]
多通道弯曲射线遍历不仅支持重建,也支持三维折射率梯度场直接可视化;PowerFlow3D 中用于交互可视化与高保真模拟数据捕获:前者揭示复杂流结构(图 36-5a);后者生成重建研发的真值数据并定性评估实际采集装置与理想虚拟装置的差异(图 36-5b)。同时,复杂光学性质对象的交互渲染是真实感图像合成中心主题。如 Ihrke 等 \[11\]:光与不同介质的相互作用带来环境视觉美:

#note([复杂流场,例如用梯度幅值伪彩色映射(如图);(b) 直接可视化也支持高保真模拟数据捕获,用于生成开发、调试与验证的真值数据;比较实际采集图(左)与模拟器生成图(右)可定性评估实际装置潜在对齐偏差。])
#fig([图 36-6], [折射对象交互渲染。模拟复杂光学对象视觉品质的能力源自支配梯度场断层成像的同一物理原理……], image("../figures/ch36_fig07.svg", width: 11.98cm))
#note([不同光学介质;此处用支持 PowerFlow3D 直接可视化的同一应用,以完整路径追踪交互渲染折射对象。])

"(这种美)物理上源于光\/物质相互作用过程的相互作用:光穿过材料边界、在对象内部传播、乃至与对象周围环境作用时。"

图 36-6 显示 PowerFlow3D 直接可视化同一应用可交互渲染折射对象(此处用路径追踪 \[13\])。虽断层重建只需主可见性,算法支持路径追踪,可与典型射线渲染器集成。36.3 节中体积范围用立方体作包围(代理)几何,含 12 三角形图元,利用 RTX GPU 初始射线\/体积求交硬件加速 \[16\]。弯曲射线遍历及下一节多通道算法捕捉光与不同介质复杂作用,在梯度场断层成像与交互渲染中起关键作用。

#heading(level: 2)[36.3　实现]
用 OWL \[24\](OptiX 7 封装库)实现多通道算法。近年 OptiX 等高性能图形 API 转向低层控制 \[14\],让有经验开发者保留完全控制并利用优化 API,但增加应用复杂度;OWL 用高层接口封装 CUDA 中心 OptiX 7,提供经典 OptiX 便利性,便于移植与快速实验。设备侧数据结构与射线追踪程序可适配其他 GPU\/CPU 框架。

#heading(level: 3)[36.3.1　概述]
断层重建需计算、存储、取回曲线路径采样点;每条射线采样数未知(路径逐迭代更精确)。为避免设备端动态分配(昂贵)与故意过量配置(浪费且未必覆盖所有情况),对每射线用预分配固定大小缓冲收集样本,并实现图 36-7 多通道算法:按用户运行时参数指定单通道每射线最大样本数;若某射线需更多样本,执行另一通道(通道间不共享未用条目);只有未完成射线执行后续通道,但每次仍有通道建立\/拆除开销。

#fig([图 36-7], [多通道弯曲射线遍历。], image("../figures/ch36_fig08.svg", width: 11.98cm))
这不平衡射线间样本,而确保遍历总完成且遵守内存限制。更复杂内存管理或许可用,但采样目前非 PowerFlow3D 瓶颈,复杂方案能否减少足够通道超越现方案尚不清楚,留作未来工作。关键能力是射线中途推迟并恢复(样本缓冲满时)。先讲核心数据结构(36.3.2),再讲利用它们的 OptiX 7 程序与辅助函数(36.3.3)。交互渲染的弯曲射线遍历不需多通道(采样点不存后续处理),内存管理效率问题不尖锐;但同样数据结构与程序也支持交互渲染,为同时需采样与直接可视化的应用提供高性能内存高效基础。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-1　。]
```

```
实践中用静态与动态多态调用算法变体:采样时特化类型与行为;差异在 36.3.3 节程序中最明显,部分数据结构含仅重建采样用元素。理论上有更优化版本只支持交互渲染;我们以采样重建为主讨论。即便多通道实现,在单块 NVIDIA Quadro RTX 8000、体积达 224×224×224 体素、帧缓冲达 768×768 时达每秒超 1200 万采样(近 7 帧\/秒)。仅交互渲染的额外优化留作练习。

#heading(level: 3)[36.3.2　核心数据结构]
下面概述图 36-7 多通道算法核心数据结构;只列最相关数据成员,完整源码在线。

#heading(level: 2)[VOLUMEGEOMDATA 结构]
折射率梯度编码于 (x,y,z) 三元组三维直线网格 VolumeGeomData,并编码遍历用辅助信息,

体积范围用立方体代理几何(12 三角形),

#note([收集体积采样数据再把特定元素映射为像素颜色;与重建采样一样,此颜色映射多通道算法变体用静态与动态多态实现,为清晰从略。])
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-1　VolumeGeomData 结构。]
```
    struct VolumeGeomData {
     box3f bounds;
     vec3i dims;

     vec3f* vertex;
     vec3i* index;

     vec3f* gradient;
     int* ior_mask;
    };
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-2　TraversalData 结构。]
```
    struct TraversalData {
     Random random;

     int pidx;
     int depth;

     Interaction::Event event;

     vec3f org;
     vec3f dir;
     vec3f atten;

     const VolumeGeomData* vptr;

     float eta;
     int ndata;
     float distance;
    };
```
RTX GPU 上三角形表示获硬件加速,也允许扩展到任意包围几何 \[22,11,23\] 给交互渲染更紧的射线\/体积界。OptiX 7 最近命中程序把射线\/三角形交信息转为体积入口并启动遍历(36.3.3)。

#heading(level: 2)[TRAVERSALDATA 结构]
为推迟并恢复路径遍历,须在通道间保存\/加载未完成路径遍历状态,编码于逐路径 TraversalData(清单 36-2),含一般遍历状态与体积遍历专用元素;每通道开始初始化\/加载并遍历中更新(36.3.3)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-3　PerRayData 结构;SAMPLEDATA 结构:样本缓冲存 SampleData(清单 36-4),每项含……]
```
  struct PerRayData {
    TraversalData& tdata;
    Random& random;

    vec3f atten;

    struct {
     Path::Status status;
     vec3f org;
     vec3f dir;
     vec3f atten;
    } out;
  };
SAMPLEDATA STRUCTURE
The samples buffer in Figure 36-7 stores SampleData elements; this structure
is defined in Listing 36-4. As can be seen, each SampleData entry comprises a
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-4　SampleData 结构。]
```
  struct SampleData {
    vec3f pt;
    int ndata;
  };
For each pass and for each ray path, at most Ns < MaxSampleCount samples
are stored, where MaxSampleCount is the user-controlled maximum per-ray
```
#heading(level: 2)[PERRAYDATA 结构]
附加逐射线数据(路径衰减、遍历输出)存 PerRayData(清单 36-3),并持 TraversalData 与随机数生成器引用;与跨通道持久 TraversalData 不同,每通道初始化新 PerRayData。

3D 样本位置及当前实现中遍历体积时遇到的折射率梯度元素计数(用于直接可视化);数据结构简单但可扩展存额外逐样本数据,如初始调试时只改局部代码即可收集样本状态。

每通道样本数;宽×高帧中样本缓冲含 width×height×MaxSampleCount 项以防动态分配;仍可能过量配置(MaxSampleCount 超出实际需求),但用户可完全控制 MaxSampleCount 从而控制内存需求,并可在处理时间与内存间权衡。任何需 $N_(s)>"MaxSampleCount"$ 的路径在缓冲满时被推迟并引发额外通道(36.3.3)。


#heading(level: 2)[其他元素]
样本缓冲把设备结果传给主机后续处理(如采样重建中每通道样本填充主机数据结构传下游);当前实现存完整路径(体积内样本点及初始原点与路径上所有射线\/图元交点),主机处理丢弃非体积样本。done 缓冲关键:向主机传达遍历进度,存 int 每元素为标志表示路径 c 是否完成;更紧凑表示(每位)可用但选 int 简单。每路径标志 $"done"_(c)$ 初始化\/加载为完成$("done"_(c)←1),$仅当路径中途被推迟置未完成(0);对 done 求和归约得完成路径数,作为多通道终止条件;归约当前主机侧用 OpenMP \[4,18\],设备侧也可(CUDA\/Thrust)。

示例应用还用过可视化与结果验证结构及常规光追组件(帧缓冲、累积缓冲、窗口等),从略;见一般光追资料 \[21,9,19\]、OWL\/OptiX 7 资料 \[24,14,15\] 与源码。

#heading(level: 3)[36.3.3　光线追踪程序]
OptiX 7 让应用完全控制旧版由库管理的操作;OWL 隐藏部分低层操作,提供类经典 OptiX 高层接口。OptiX 设备代码组织为若干光追程序,连同内部调度与 BVH 遍历构成完整内核;本节突出程序与关键辅助函数,假设读者了解 OptiX 7 编程模型(综述见 Morley \[14\])。多通道算法实现在支持渐进渲染的暴力路径追踪内核中;路径追踪器当前支持 Lambert 表面与 Beer 定律衰减的空间变化折射体积,易扩展更多材质。缓冲与参数通过 LaunchParams optixLaunchParams 传递,含帧缓冲、累积缓冲、samples\/done\/TraversalData 缓冲、渲染模式与通道。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-5　OptiX 7 光线生成程序。]
```
    OPTIX_RAYGEN_PROGRAM(rayGen)() {
     switch (optixLaunchParams.rmode) {
     case Render::Mode::Normal:
       rayGenFcn<Render::Mode::Normal >::run();
       break;

     case Render::Mode::Sample:
       rayGenFcn<Render::Mode::Sample >::run();
       break;
     }
    }
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-6　rayGenFcn\<Render::Mode::Sample\> 类模板特化。]
```
    class rayGenFcn<Render::Mode::Sample> {
    public:

     static __device__ void run() {
       const RayGenData& self = owl::getProgramData <RayGenData >();
       const vec2i pixelID = owl::getLaunchIndex();

       const vec2i& fbSize = optixLaunchParams.fbSize;
       const int pidx = pixelID.y*fbSize.x + pixelID.x;

       const int& pass = optixLaunchParams.pass;
       if (pass == 0) {
        int& nsamples = optixLaunchParams.nsamplesBuffer[pidx];
        int& done = optixLaunchParams.doneBuffer [pidx];
        TraversalData& tdata = optixLaunchParams.tdataBuffer [pidx];
        PerRayData prd(tdata);
```
#heading(level: 2)[光线生成程序]
光线生成程序是 OptiX 7 内核入口;此处由启动图 36-7 设备渲染内核调用。如清单 36-5,实际程序分派到按当前渲染模式枚举模板化的 rayGenFcn::run;提供两个变体:交互渲染与重建采样。交互渲染把启动索引映射到像素内随机样本,从相机追踪射线并累积路径衰减。

采样变体(清单 36-6)实现图 36-7 设备处理:每通道初始化\/加载路径,追踪或恢复遍历;辅助函数 tracePath 与 resumePath 实现这些操作。

```

       // Clear values and ...
       tdata = TraversalData(pidx);
       tdata.random.init(pixelID.x, pixelID.y);

       nsamples = 0;
       done = 1;

       // ... trace ray.
       const vec2f screen = (vec2f(pixelID) +
                       vec2f(0.5f, 0.5f))/vec2f(fbSize);

       const vec3f org = self.camera.origin;
       const vec3f dir
        = self.camera.lower_left_corner
        + screen.u*self.camera.horizontal
        + screen.v*self.camera.vertical
        - self.camera.origin;

       Ray ray(org, normalize(dir), T_MIN, T_MAX);
       tracePath<Render::Mode::Sample>(self, ray, prd);
     }
     else {
       int& done = optixLaunchParams.doneBuffer [pidx];
       int& nsamples = optixLaunchParams.nsamplesBuffer[pidx];
       if (done) {
        nsamples = 0;
        return;
       }

       // Load traversal data.
       TraversalData& tdata = optixLaunchParams.tdataBuffer[pidx];

       Ray ray(tdata.org, tdata.dir, T_MIN, T_MAX);
       PerRayData prd(tdata);

       // Clear values and ...
       nsamples = 0;
       done = 1;

       // ... resume tracing.
       resumePath(self, ray, prd);
     }
    }
  };
```
#heading(level: 2)[TRACEPATH 辅助函数]
清单 36-7 的 tracePath 实现图 36-7 步骤 3 迭代路径追踪循环:对每条新射线更新对应 TraversalData\/PerRayData 并存样本点;若样本缓冲满则推迟射线返回;否则调用 owl::traceRay 执行 OptiX 7 管线(含加速结构遍历、三角形求交、最近命中处理)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-7　tracePath 辅助函数。]
```
    template<Render::Mode Mode>
    inline __device__
    vec3f tracePath(const RayGenData& rgd, Ray& ray, PerRayData& prd) {
     TraversalData& tdata = prd.tdata;
     tdata.org = ray.origin;
     tdata.dir = ray.direction;

     vec3f& atten = prd.atten;
     int& depth = tdata.depth;

     int MaxDepth = MAX_DEPTH;

     while (depth < MaxDepth) {
       if (Mode == Render::Mode::Sample) {
        if (!storeSample(prd))
          return vec3f(0.f);
       }

       owl::traceRay(rgd.world, ray, prd);

       if (prd.out.status == Path::Status::Cancelled ||
          prd.out.status == Path::Status::Postponed)
        return vec3f(0.f);
       else if (prd.out.status == Path::Status::Missed) {
        atten *= missColor(ray);
        return atten;
       }
       else if (prd.out.status == Path::Status::Bounced)
        atten *= prd.out.atten;

       // Trace another ray.
       const vec3f& org = prd.out.org;
       const vec3f dir = normalize(prd.out.dir);

       ray = Ray(org, dir, T_MIN, T_MAX);

       tdata.org = org;
       tdata.dir = dir;

       prd.out.status = Path::Status::Invalid;

       ++depth;
     }

     return atten;
    }
```
加速结构遍历、场景几何求交与最近命中处理。

tracePath 依输出决定下一步:

#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [Path::Status::Cancelled:路径取消;当前实现仅非主射线与体积几何交互时取消,模拟体积代理完全不透明遮蔽;扩展材质后可因 BRDF 采样取消。；Path::Status::Postponed:需 $N_(s)>"MaxSampleCount"$ 样本,存第 MaxSampleCount+1 个失败,路径推迟引发额外通道。；Path::Status::Missed:路径逃逸到环境,更新并返回衰减。；Path::Status::Bounced:射线命中有效场景几何应继续;最近命中已记录交互事件(对体积几何完成弯曲遍历),更新衰减并继续下一段。循环直至取消\/推迟\/未命中或达 `MAX_DEPTH`,后者终止并返回吞吐。],
  )
]
#heading(level: 2)[RESUMEPATH 辅助函数]
清单 36-8 的 resumePath 实现图 36-7 步骤 8 恢复被推迟路径:从上一通道保存的 TraversalData 恢复状态并继续;依上通道记录的交互事件决定动作:；Interaction::Event::Exit:路径在完成体积遍历后被推迟,直接落入 tracePath 继续传播。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-8　resumePath 辅助函数。]
```
    inline __device__
    void resumePath(const RayGenData& rgd,
                    Ray& ray,
                    PerRayData& prd) {
     if (prd.tdata.event == Interaction::Event::Exit) {
       // Postponed from previous traverse(...) call but after exiting
       // volume, so just fall through to continue tracing.
     }
     else if (prd.tdata.event == Interaction::Event::Miss) {
       // Postponed when attempting to store path end point, so store
       // endpoint and return.
       storeSample(prd);
       return;
     }
     else if (prd.tdata.event == Interaction::Event::Traverse) {
       // Postponed mid-traversal from previous traverse(...) call, so
       // resume traversal.
       const VolumeGeomData& volume = *(prd.tdata.vptr);
       traverse<Render::Mode::Sample>(volume, prd);

       if (prd.out.status == Path::Status::Postponed) {
        // Did not finish traversing volume, so return to caller
        // (through rayGen()) for another pass.
        return;
       }

       // Finished traversing volume, so initialize next ray, increment
       // depth, and ...
       ray = Ray(prd.tdata.org, prd.tdata.dir, T_MIN, T_MAX);
       prd.out.status = Path::Status::Invalid;
       ++prd.tdata.depth;

       // ... fall though to continue tracing.
     }

     // Continue propagation.
     tracePath<Render::Mode::Sample>(rgd, ray, prd);
    }
```
#block(width: 100%, above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.35em, justify: true)
  #grid(columns: (1.1em, 1fr), column-gutter: 0.15em, row-gutter: 0.35em, align: (left + top, left + top),
    [#text(fill: accent)[•]], [Interaction::Event::Miss:在 tracePath 中未命中后尝试存端点时被推迟,只需存端点返回,路径完成。],
    [#text(fill: accent)[•]], [Interaction::Event::Traverse:在体积遍历中被推迟,TraversalData 的体积专用元素有效并编码路径在体积内状态;直接调体积 traverse 继续;返回后若又被推迟则已更新状态并返回调用者;若完成则初始化下一段射线、递增深度并落入 tracePath。tracePath 与 resumePath 一起实现图 36-7 核心路径追踪循环;无论从主射线开始还是从上一通道恢复,最终调用 tracePath,再调 owl::traceRay 执行 OptiX 7 管线:加速结构遍历与三角形场景求交由 OptiX 7 运行时(含 RTX 硬件加速)封装,而最近命中处理开放给用户;我们用体积专属最近命中程序实现按几何光学射线方程的体积内光传播(36.2 节)。],
  )
]

#heading(level: 2)[最近命中程序]
射线遍历与几何求交后,最近命中程序对最近交点执行:通常计算射线\/图元交数据、着色、把结果返回光线生成。此处体积对象最近命中程序分派按渲染模式模板化的 intersect;与光线生成不同无需特化,只把射线\/三角形交数据转为体积入口、初始化 TraversalData 成员并调体积遍历。清单 36-9 示程序与模板。

#heading(level: 2)[TRAVERSE 辅助函数]
回忆空间变化折射率体积内弯曲遍历由几何光学射线方程支配(36.2 节)。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-9　OptiX 7 最近命中程序。]
```
    OPTIX_CLOSEST_HIT_PROGRAM(Volume)() {
     PerRayData& prd = owl::getPRD<PerRayData >();

     switch (optixLaunchParams.rmode) {
     case Render::Mode::Normal:
       intersect<Render::Mode::Normal>(prd);
       break;

     case Render::Mode::Sample:
       intersect<Render::Mode::Sample>(prd);
       break;
     }
    }

    template<Render::Mode Mode>
    inline __device__
    void intersect(PerRayData& prd) {
     // Compute hit point.
     const vec3f org = optixGetWorldRayOrigin();
     const vec3f dir = optixGetWorldRayDirection();
     const float thit = optixGetRayTmax();
     const vec3f hitP = org + thit*dir;

     // Prepare traversal data.
     const VolumeGeomData& self = owl::getProgramData <VolumeGeomData >();
          TraversalData& tdata = prd.tdata;

     tdata.org = hitP + (1e-6f)*dir;
     tdata.dir = dir;
     tdata.vptr = &self;
     tdata.eta = self.eta0;

     // Traverse volume.
     traverse<Mode>(self, prd);
    }
```
清单 36-10 的 traverse 实现描述光在光学非均匀介质(体积对象)传播的离散化一阶微分方程:在射线路径样本点位于体积界内时计算并更新 TraversalData;每点三线性插值折射率梯度后步进;重建采样时存对应非零梯度的样本点,缓冲满时推迟并在下通道恢复。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-10　traverse 辅助函数。]
```
  template<Render::Mode Mode>
  inline __device__
  void traverse(const VolumeGeomData& self, PerRayData& prd) {
    const vec3i& dims = self.dims;
    const float ds = 2.f*self.step;

    // Begin volume traversal event.
    TraversalData& tdata = prd.tdata;
    tdata.event = Interaction::Event::Traverse;

    vec3f& org = tdata.org;
    vec3f& dir = tdata.dir;

    while (self.bounds.contains(org)) {
     // Fetch gradient.
     const vec3i cell = getCell(self, org);
     const vec3f weight = org - vec3f(cell);
     const vec3f grad = fetchGradient(self.gradient, cell, dims, weight);

     // Store sample (if necessary).
     if (Mode == Render::Mode::Sample) {
       if (length(grad) > 0.f) {
        if (!storeSample(prd))
          return;
       }
     }

     // Step to next sample.
     const vec3f porg = org;

     float& eta = tdata.eta;
     vec3f& atten = tdata.atten;
     int& ndata = tdata.ndata;
     float& distance = tdata.distance;

     org += (ds/eta)*dir;
     dir += ds*grad;
     eta += dot(grad, org - porg);

     const float len = length(org - porg);
     distance += len;

     if (self.ior_mask == nullptr || getMaskValue(self, cell)) {
       atten *= attenuate(self.absorb, len);
       ++ndata;
     }
    }

    // End volume traversal event.
    tdata.event = Interaction::Event::Exit;

    prd.out.status = Path::Status::Bounced;
    prd.out.org = org;
    prd.out.dir = normalize(dir);
    prd.out.atten = self.albedo*tdata.atten;
  }
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-11　storeSample 辅助函数。]
```
    inline __device__
    bool storeSample(PerRayData& prd) {
     const int& MaxSampleDepth = optixLaunchParams.msd;

     const int& pidx = prd.tdata.pidx;
          int& nsamples = optixLaunchParams.nsamplesBuffer[pidx];
     if (nsamples >= MaxSampleDepth) {
       prd.out.status = Path::Status::Postponed;
       optixLaunchParams.doneBuffer[pidx] = 0;

       return false;
     }

     // Store sample point.
     const vec2i& fbSize = optixLaunchParams.fbSize;
     const int sidx = nsamples*fbSize.y*fbSize.x + pidx;
          SampleData& sample = optixLaunchParams.sdataBuffer[sidx];

     sample = SampleData(prd.tdata);
     ++nsamples;

     return true;
    }
Recall that, for each pass and for each ray path, at most Ns < MaxSampleCount
samples are stored, where MaxSampleCount is the user-controlled maximum
```
射线路径也衰减(并计样本以支持直接可视化颜色映射),依可选数据掩码;路径出体积界后更新 TraversalData 并存储逐射线输出供外层路径追踪着色。

#heading(level: 2)[STORESAMPLE 辅助函数]
如 36.3.1 节,中途推迟能力对多通道算法关键;清单 36-11 的 storeSample 实现。

有缓冲空位的路径存样本、递增计数并返回 true;对当前通道需 $N_(s)>"MaxSampleCount"$ 的路径必须推迟:遍历状态置 postponed、done 标志置未完成并返回 false。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-12　。]
```

```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 36-12　OptiX 7 未命中程序。]
```
  OPTIX_MISS_PROGRAM(miss)() {
    PerRayData& prd = owl::getPRD<PerRayData >();
    prd.out.status = Path::Status::Missed;

    // Store path endpoint (if necessary).
    if (optixLaunchParams.rmode == Render::Mode::Sample) {
     const vec3f org = optixGetWorldRayOrigin();
          vec3f dir = optixGetWorldRayDirection();

     dir = normalize(dir);

     prd.tdata.org = org + dir;
     prd.tdata.dir = dir;
     prd.tdata.event = Interaction::Event::Miss;

     storeSample(prd);
    }
  }
```
控制返回调用者继续处理。

#heading(level: 2)[未命中程序]
遍历未找到交时执行未命中程序;此处设置路径遍历状态并按需更新 TraversalData(清单 36-12)。

#heading(level: 2)[其他元素]
示例应用还含驱动程序与基础设施、结果验证测试脚本、实用程序等,从略;见源码。综上,多通道弯曲射线遍历实现提供灵活可扩展高效框架,支持梯度场断层成像与交互渲染。

#heading(level: 2)[36.4　结论]
我们给出用 OWL(OptiX 7 封装库)实现穿过空间变化折射率体积的多通道弯曲射线遍历。

弯曲射线遍历由光学非均匀介质连续折射支配,按几何光学射线方程建模光传播;射线方程自然包含直线与曲线路径模拟反射折射。用两个应用展示其实用性:重建采样与变化折射率对象交互渲染。多通道变体动机来自梯度场断层成像(采样需计算、存储、取回每条射线样本点);用多通道避免设备端昂贵动态分配及可能浪费\/不足的过量配置。数据结构、程序与辅助函数不仅支持未知可压缩流模拟\/重建\/可视化,也支持直接可视化含折射对象交互渲染。完整源码以宽松开源许可提供;这一基础灵活高效实现可扩展:更复杂体积代理几何、手优化仅交互渲染代码路径、更复杂内存管理、更多材质模型与多体积几何支持。

#heading(level: 2)[参考文献]
#refentry("[1]", [Atcheson, B., Ihrke, I., Heidrich, W., Tevs, A., Bradley, D., Magnor, M., and Seidel, H.-P. Time-resolved 3D capture of non-stationary gas flows. ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia), 27(5):132:1–132:9, 2008. DOI: 10.1145\/1457515.1409085.])
#refentry("[2]", [Bell, N. and Hoberock, J. Thrust: A productivity-oriented library for CUDA. In W.-M. Hwu, editor, GPU Computing Gems, pages 359–371. Morgan Kaufmann, 2012.])
#refentry("[3]", [Born, M. and Wolf, E. Principles of Optics. Cambridge University Press, 2019.])
#refentry("[4]", [Dagum, L. and Menon, R. OpenMP: An industry standard API for shared-memory programming. IEEE Computational Science and Engineering, 5(1):46–55, 1998. DOI: 10.1109\/99.660313.])
#refentry("[5]", [Gribble, C. Curved ray traversal—Source code. http:\/\/www.rtvtk.org\/\~cgribble\/research\/crt-rtg2\/. Last accessed April 5, 2021.])
#refentry("[6]", [Gribble, C., Eijkhout, V., and Navratil, P. Implementing a prototype system for 3D reconstruction of compressible flow. In Practice and Experience in Advanced Research Computing, pages 198–206, 2020.])
#refentry("[7]", [Guennebaud, G. Eigen: A C++ linear algebra library. Presentaion at First Plafrim Scientific Day, Bordeaux, France, May 31, 2011. Slides available at http:\/\/downloads.tuxfamily.org\/eigen\/eigen\_plafrim\_may\_2011.pdf.])
#refentry("[8]", [Gutierrez, D., J.Seron, F., Munoz, A., and Anson, O. Simulation of atmospheric phenomena. Computers & Graphics, 30(6):994–1010, 2006. DOI: 10.1016\/j.cag.2006.05.002.])
#refentry("[9]", [E. Haines and T. Akenine-Möller, editors. Ray Tracing Gems: High-Quality and Real-Time Rendering with DXR and Other APIs. Apress, 2019.])
#refentry("[10]", [Ihrke, I. and Magnor, M. Image-based tomographic reconstruction of flames. In Proceedings of Eurographics\/ACM SIGGRAPH Symposium on Computer Animation, pages 365–373, 2004.])
#refentry("[11]", [Ihrke, I., Ziegler, G., Tevs, A., Theobalt, C., Magnor, M., and Seidel, H.-P. Eikonal rendering: Efficient light transport in refractive objects. ACM Transactions on Graphics, 26(3):59:1–59:10, 2007. DOI: 10.1145\/1276377.1276451.])
#refentry("[12]", [Jacob, B. and Guennebaud, G. Eigen. https:\/\/eigen.tuxfamily.org\/index.php?title=Main\_Page. Last accessed April 5, 2021.])
#refentry("[13]", [Kajiya, J. T. The rendering equation. In SIGGRAPH ’86: Proceedings of the 13th Annual Conference on Computer Graphics and Interactive Techniques, pages 143–150, 1986.])
#refentry("[14]", [Morley, K. How to get started with OptiX 7. https:\/\/developer.nvidia.com\/blog\/how-to-get-started-with-optix-7\/, November 20, 2019. Last accessed April 5, 2021.])
#refentry("[15]", [NVIDIA. NVIDIA OptiX 7.2—Programming guide. https:\/\/raytracing-docs.nvidia.com\/optix7\/guide\/index.html. Last accessed April 5, 2021.])
#refentry("[16]", [NVIDIA. NVIDIA RTX platform. http:\/\/developer.nvidia.com\/rtx. Last accessed April 5, 2021.])
#refentry("[17]", [NVIDIA. Thrust. https:\/\/developer.nvidia.com\/thrust. Last accessed April 5, 2021.])
#refentry("[18]", [OpenMP Architecture Review Board. OpenMP application program interface. https:\/\/www.openmp.org\/wp-content\/uploads\/openmp-4.5.pdf, 2015. Last accessed April 5, 2021.])
#refentry("[19]", [Pharr, M., Jakob, W., and Humphreys, G. Physically Based Rendering: From Theory to Implementation. Morgan Kaufmann, 3rd edition, 2017.])
#refentry("[20]", [Raffel, M. Background-oriented schlieren (BOS) techniques. Experiments in Fluids, 56:60:1–60:17, 2015. DOI: 10.1007\/s00348-015-1927-5.])
#refentry("[21]", [Shirley, P. Ray Tracing in One Weekend. 2016. https:\/\/raytracing.github.io. Last accessed April 5, 2021.])
#refentry("[22]", [Stam, J. and Langénou, E. Ray tracing in non-constant media. In Eurographics Workshop on Rendering Techniques, pages 225–234, 1996.])
#refentry("[23]", [Sun, X., Zhou, K., Stollnitz, E., Shi, J., and Guo, B. Interactive relighting of dynamic refractive objects. ACM Transactions on Graphics, 27:35:1–35:9, 2008. DOI: 10.1145\/1399504.1360634.])
#refentry("[24]", [Wald, I. OWL—The OptiX 7 wrapper library. https:\/\/owl-project.github.io. Last accessed April 5, 2021.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
