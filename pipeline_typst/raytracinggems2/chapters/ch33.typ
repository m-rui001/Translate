// 第 33 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(33, [复杂分形的实时渲染])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Vinícius da Silva、Tiago Novello、Hélio Lopes、Luiz Velho;里约热内卢天主教大学、纯粹与应用数学研究所
]
#heading(level: 2)[摘要]
本章描述如何用相交与最近命中着色器,基于距离函数实现复杂分形的实时可视化,以 Mandelbulb 与 Julia 集为例。

#heading(level: 2)[33.1　概述]
复动力系统分形具有有趣图案,可用于三维场景特效或氛围。Walt Disney Animation Studios 在《超能陆战队》\[12\] 中用 Mandelbulb 设计虫洞内部;Marvel Studios 在《奇异博士》\[20\] 中用 Mandelbulb 制作魔法神秘之旅场景,并在《银河护卫队 2》\[6\] 中用其他三维分形;《超体》\[13\] 与《湮灭》\[7\] 也有基于分形的效果。多数实现并不直接求交分形,而是转为点云或 VDB 体积 \[14\]。通过 DXR 自定义相交着色器,可让分形与三角形场景及路径追踪自动集成并享硬件加速。我们关注与多项式 f(Z)=Z^k+C 相关的三维复分形,其定义域需允许乘法以计算 Z^k;复数与四元数可以,产生二维与四维分形,但由 Frobenius 定理 \[1\],三维点无类似运算,故无天然三维复分形。可通过四元数三维切片或对三维点非正式定义乘法来克服。Julia 集与 Mandelbrot 集 \[5\] 是复分形热门例子,均可按上述两种方式三维渲染;三维非正式乘法所得分形分别称 Juliabulb 与 Mandelbulb \[16\]。本章覆盖两种方法:四维分形三维切片渲染 Julia 集,以及 Mandelbulb。

所述;三维空间非正式乘法所得分形称 Juliabulb 与 Mandelbulb。

#heading(level: 3)[33.1.1　JULIA 集]
Julia 集例子来自探究二次函数 f(Z)=Z²+C 迭代序列的收敛性:填充 Julia 集由复\/四元数中使序列 f^n(Z) 有有限极限的点 Z 组成(f^n 表示 f 复合 n 次)。改变 C 得不同 Julia 集;以复平面为定义域得传统二维 Julia 集图;Norton \[15\] 把这类分形推广到四维,以四元数 Q 为定义域,称四维 Julia 集或四元数 Julia 集。让实部为 0 即可渲染四元数 Julia 集的三维切片,即限制到 {ai+bj+ck+d∈Q | d=0}。可视化二维 Julia 集可检查复平面上点是否发散,只需计算 f^n(Z) 并看模增长多快;对图像像素应用该测试即得二维 Julia 集图像。图 33-1 中橙色区域为 f(Z)=Z²+C 迭代有有限极限的 Julia 集,圆周点示意方形点的迭代(轨道);蓝色序列发散,绿色收敛。此方法渲染四元数 Julia 集三维切片效率低,但关注分形"表面"时,光线追踪更合适。分形光线追踪可追溯到 Hart 等 \[11\],用距离估计量(见 \[15\])加速;最近 Quilez \[17\] 用像素着色器实时可视化三维切片,技术类似 \[11\]。受其启发,我们用 DXR 着色器渲染四元数 Julia 集三维切片;图 33-2 为被三维平面切割的一个切片。

#fig([图 33-1], [与映射 f(Z)=Z²+C 相关的二维 Julia 集(橙色),……], image("../figures/ch33_fig01.png", width: 11.98cm))
#fig([图 33-2], [被三维平面切割的四元数 Julia 集三维切片。限制在平面上的图像像二维 Julia 集(用本章着色器渲染)。], image("../figures/ch33_fig02.png", width: 11.98cm))
#heading(level: 3)[33.1.2　MANDELBULB]
与多项式 f(Z)=Z^k+C 相关的 Mandelbrot 集是使序列 f^n(0)(零元素轨道)有有限极限的点 C 集合,因此它是 Julia 集定义中常数 C 的接口:每个 Mandelbrot 点对应一个 Julia 集。

#fig([图 33-3], [用本章着色器按 f(P)=P^8+C 渲染的动画 Mandelbulb 两帧;动画通过随时间改变射线步进次数实现。], image("../figures/ch33_fig03.png", width: 11.98cm))
Mandelbulb 常用来三维表示 Mandelbrot 集,由 White \[21\] 与 Nylander \[16\] 构造:为三维点定义非正式 k 次幂以在三维空间求 f(P)=P^k+C,基于把复数乘法(与二维旋转相关)非正式推广到三维。此时与 Mandelbulb 中点 C 关联的 Julia 集是 Juliabulb。点 P∈R³ 的 k 次幂为

#heading(level: 2)[33.2　距离函数]
本节给出复分形距离函数的近似,沿用 Quilez \[19\] 的定义与记号,作非严格但直观讨论。距离函数 d 可用于渲染其零水平集 {P∈R³ | d(P)=0} 定义的对象;著名技术是球体

#fig([图 33-4], [用不同距离函数近似做球体追踪:非常接近的近似(左)、小于距离的函数(中)、大于距离的函数(右);中与右在性能和……上有问题。], image("../figures/ch33_fig04.png", width: 11.98cm))
#note([分别为正确性与……])
追踪 \[10, 11\]:设 P0、v 为射线起点与方向,通过迭代 P\_{n+1}=P\_n+v max{d(P\_n),ε} 逼近射线与 d 零水平集的交。图 33-4 用同一零水平集的几种近似演示该算法;近期工作 \[2, 8\] 改进了原算法。设 f(Z)=Z^k+C,目标是定义到使 f^n(Z) 有极限的点集的距离。Böttcher 映射 ϕ\_C(Z)=lim\_{n→∞}(f^n(Z))^{k^{-n}} 用于推导距离函数,它是对底空间的一种形变。直观说明:若 f^n(Z) 发散,则 |f^n(Z)|→∞,n 足够大时 f^n(Z) 远离分形且主导 C,可忽略 C 得 f^{n+1}(Z)≈(f^n(Z))^k,此时 f\_0(Z)=Z^k,逆推 (f^n(Z))^{k^{-n}}=Z,因此发散时 ϕ\_0(Z)=Z。由该性质,远离分形时 Böttcher 映射近似恒等 lim\_{Z→∞}ϕ\_C(Z)=Z。例如图 33-5 展示 f(Z)=Z²+C 的 Julia 集:远离区域(蓝框)形变小,靠近区域(绿框)形变大。

#fig([图 33-5], [Julia 集的 Böttcher 映射。蓝框为形变小、ϕ\_C(Z)≈Z 的区域;绿框为靠近 Julia 集、……], image("../figures/ch33_fig05.png", width: 11.98cm))
#align(center, image("../figures/ch33_eq06.png", width: 10.99cm))
#note([变形更强;彩色点可忽略(灰点为 C,其余为动力系统不动点;图像用 Iñigo Quilez 的 Shadertoy Complex Dynamics 着色器生成 \[18\])。])
基于 Böttcher 映射寻找近似距离的函数,定义

#fig([图 33-6], [基于距离函数近似的球体追踪迭代渲染:式 33.3(左)与 33.2(右)。], image("../figures/ch33_fig07.png", width: 11.98cm))
图 33-7 点 P(绿点)处梯度近似(绿箭头)。灰点为四面体顶点 P+h v\_i,蓝色虚线向量为 v\_i,其加权平均

#fig([图 33-7], [点 $P$ 处梯度的四面体近似。], image("../figures/ch33_fig08.png", width: 11.98cm))
#align(center, image("../figures/ch33_eq09.png", width: 7.37cm))
着色分形点 Z 需法向量近似。因 d(Z)=G(Z)\/|∇G(Z)| 近似距离函数,其梯度给出法线。可解析求梯度 ∇d=(∇G|∇G|−G∇|∇G|)\/|∇G|² (33.6),限制在分形上因 G=0 得 ∇d=∇G\/|∇G|。为方便我们采用简单数值方法:高效数值计算 f:R³→R 的梯度。设 v0=(1,−1,−1),v1=(−1,−1,1),v2=(−1,1,−1),v3=(1,1,1) 为四面体顶点(立方体 \[−1,1\]³ 顶点子集),梯度近似为

图 33-7 直观示出式 33.7。令 m:=Σ\_i v\_i f(P+h v\_i),用 Σ\_i v\_i=0 改写为 m=Σ\_i v\_i(f(P+h v\_i)−f(P));以 (f(P+h v\_i)−f(P))\\/h 近似方向导数 ∂\_{v\_i}f(P)=v\_i·∇f(P),得 m≈h Σ\_i v\_i v\_i·∇f(P)。考察 m 的 x 分量(其余类似):m\_x\/h≈Σ\_i (v\_i)\_x v\_i·∇f(P)=(4,0,0)·∇f(P) (33.8),其中第二等号用点积线性性,易验证 Σ\_i (v\_i)\_x v\_i=(4,0,0),于是 m\/(4h)≈∇f(P),即式 33.7。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 33-1　相交着色器。]
```
    [shader("intersection")]
    void IntersectionJulia()
    {
       Ray ray = GetRayInLocalSpace();
       float2 thit;
       ProceduralPrimitiveAttributes attr;
       float3 pos;
       bool test=IntersectionJuliaTest(ray.ori,ray.dir,attr.normal,thit);
       if (test && thit.x < RayTCurrent())
       {
          attr.normal = mul(attr.normal, (float3x3) WorldToObject3x4());
          attr.color = float4(thit, 0.f, 0.f);
          ReportHit(thit.x, /*hitKind*/ 0, attr);
       }
    }
```
#align(center, image("../figures/ch33_eq10.png", width: 12.34cm))


#heading(level: 2)[33.3　实现]
假设场景中有若干程序化对象,各带把世界空间变换到其 AABB 局部空间的矩阵。着色器用 HLSL 在 Proceduray 引擎 \[3\] 中实现;主机设置超出本章范围,指南见 \[3\]。

#heading(level: 3)[33.3.1　JULIA 集]
清单 33-1 为四元数 Julia 集三维切片的相交着色器。#h(0pt, weak: true);GetRayInLocalSpace#h(0pt, weak: true);() 计算底层 AABB 局部坐标下的起点与方向;射线传给 #h(0pt, weak: true);IntersectionJuliaTest#h(0pt, weak: true);()(清单 33-2)确定射线与 Julia 集的交点参数及法线。thit 为 float2,还含距离函数迭代次数,供最近命中着色器(清单 33-6)着色使用。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 33-2　IntersectionJuliaTest。]
```
  bool IntersectionJuliaTest(in float3 ro, in float3 rd,
     inout float3 normal, inout float2 resT)
  {
     resT = 1e20;
     float2 tn = JuliaSphereTracing(ro, rd);
     bool cond = (tn.x >= 0.0);
     if (cond)
     {
        float3 pos = (ro + (tn.x * rd));
        normal = CalcNormal(pos);
        resT = tn;
     }
     return cond;
  }
JuliaSphereTracing() (Listing 33-3) computes an approximation of the first
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 33-3　Julia 集球体追踪。]
```
  float2 JuliaSphereTracing(in float3 ro, in float3 rd)
  {
     float tmin = kPrecis; // kPrecis = 0.00025f
     float tmax = 7000.f;
     if (!CheckBoundaries(ro, rd, tmin, tmax))
        return float2(-2.0, 0.0);
     float2 res = { -1.0, -1.0 };
     float t = tmin;
     float lt = { 0.0 };
     float lh = { 0.0 };
     for (int i = 0; i < 1024; i++)
     {
        res = Dist(ro + (rd * t));
        if (res.x < kPrecis) break;
        lt = t;
        lh = res.x;
        t += min(res.x, 0.2);
        if (t > tmax) break;
     }
     res.x = (t < tmax) ? t : -1.0f;
     return res;
  }
```
#h(0pt, weak: true);IntersectionJuliaTest#h(0pt, weak: true);() 返回是否相交,并输出 resT 与 normal;它调用球体追踪距离函数(清单 33-3)与交点法线计算(清单 33-5)。

球体追踪算法先限定交点搜索区间(边界),再依据包围球与两个裁剪平面更新区间(用于切割 Julia 集,如图 33-2);追踪循环用 Dist()(清单 33-4)计算距离。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 33-4　Julia 集距离。]
```
    float2 Dist(in float3 p)
    {
       float4 z = float4(p, 0.0); // 3D slicing
       float dz2 = 1.0;
       float m2 = 0.0;
       float n = 0.0;
       for (int i = 0; i < 200; i++)
       {
          dz2 *= 9.0 * QuatLength2(QSquare(z));
          z = QuatCube(z) + kc; // f(z)=z^3+c
          m2 = QuatLength2(z);
          if (m2 > 256.0) break;
          n += 1.0;
       }
       float d = 0.25 * log(m2) * sqrt(m2 / dz2);
       return float2(d, n);
    }
CalcNormal() (Listing 33-5) implements Equation 33.7 to approximate the
```
#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 33-5　法线计算。]
```
    float3 CalcNormal(in float3 p)
    {
       float h = 0.5773f * kPrecis; // kPrecis = 0.00025f
       const float2 v = float2(1.0f, -1.0f) * h;
       return normalize(
          v.xyy * Dist(p + v.xyy).x + v.yyx * Dist(p + v.yyx).x +
          v.yxy * Dist(p + v.yxy).x + v.xxx * Dist(p + v.xxx).x );
    }
```
Dist() 实现式 33.4、33.5 以近似式 33.3 距离函数。z 为 float4 四元数,是式 33.4 递推的初始条件;令 z 最后分量为 0 实现三维切片。首行定义式 33.5 递推初值;循环迭代(式 33.4、33.5),当 z 序列发散时 break;最后用式 33.3 计算距离近似。该实现针对 f(Z)=Z³+C(C=(−2i+6j+15k−6)\/22∈Q)的 Julia 集,改变 C 与 Z 的指数可渲染其他 Julia 集。

CalcNormal()(清单 33-5)实现式 33.7 近似距离函数 d(式 33.3)的梯度 ∇d;∇d(P) 对齐 P 处等值面法向。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 33-6　最近命中着色器。]
```
  [shader("closesthit")]
  void ClosestHitJulia(inout RayPayload rayPayload ,
     in ProceduralPrimitiveAttributes attr)
  {
     // Albedo
     float3 hitPosition = HitWorldPosition();
     float3 pos = ObjectRayPosition();
     float3 dir = WorldRayDirection();
     float4 albedo = float4(3.5 * ColorSurface(pos, attr.color.xy), 1);
     if (rayPayload.recursionDepth == MAX_RAY_RECURSION_DEPTH - 1)
       albedo += 1.65 * step(0.0, abs(pos.y));

     // Reflection
     float4 reflectedColor = float4(0, 0, 0, 0);
     float reflecCoef = 0.1;
     Ray reflectionRay = { hitPosition ,
        reflect(WorldRayDirection(), attr.normal)};
     float4 reflectionColor = TraceRadianceRay(reflectionRay ,
        rayPayload.recursionDepth);
     float3 fresnelR = FresnelReflectanceSchlick(WorldRayDirection(),
        attr.normal, albedo.xyz);
     reflectedColor= reflecCoef * float4(fresnelR ,1) * reflectionColor;

     // Final color
     float4 phongColor = CalculatePhongLighting(albedo, attr.normal);
     float4 color = phongColor + reflectedColor;
     color += rayPayload.color;
     rayPayload.color = color;
  }
```
清单 33-6 展示 Julia 集最近命中着色器,用传统方法定义 Phong 反照率,结合反射颜色并与之前反射累加。

#heading(level: 3)[33.3.2　MANDELBULB]
33.1.2 节定义了多项式 f(P)=P^k+C 的 Mandelbulb,点 C∈R³ 属于 Mandelbulb 当递推 f^n(0)=(f^{n-1}(0))^k+C 不发散;分形界渲染最流行取 k=8。Mandelbulb 实现与 Julia 集非常相似,主要差异在 Dist():用式 33.1 迭代估计距离函数,如清单 33-7。对给定 C,循环用 f(P)=P^8+C 迭代 (0,0,0);P 的八次幂按式 33.1 计算;迭代不收敛则跳出;距离用式 33.3 公式(推导同样适用于 Mandelbulb)。用于着色的颜色参数在循环中也一并计算。清单 33-5 同样可用于近似 Mandelbulb 表面法向,只需把距离函数换成清单 33-7。Mandelbulb 的最近命中着色器用距离函数计算的颜色参数与法线;代码含若干经验参数调整,此处从略,详见完整着色器实现(链接见 33.4 节)。可创建同时含 Julia 集与 Mandelbulb 的程序化场景;每个分形视为位于一个 AABB 内。图 33-8 示例含 Julia 集、Mandelbulb、平行六面体与两个 CSG 吃豆人。

#block(above: 0.6em, below: 0.25em)[#set par(first-line-indent: 0pt, justify: false)
#set text(size: 9.2pt, weight: "bold")
清单 33-7　Mandelbulb 距离。]
```
    float Dist( in float3 c, out float4 resColor )
    {
       float3 w = c;
       float m = dot(w,w);
       float4 colorParams = float4(abs(w),m);
       float dz = 1.;
       for( int i=0; i<4; i++ )
       {
          dz = 8.0*pow(sqrt(m),7.0)*dz + 1.0;
          float r = length(w);
          float b = 8.0*acos( w.y/r);
          float a = 8.0*atan2( w.x, w.z );
          w = pow(r,8) * float3(sin(b)*sin(a),cos(b),sin(b)*cos(a)) + c;
          colorParams = min( colorParams , float4(abs(w),m) );
          m = dot(w,w);
          if(m > 256.0) break;
       }
       resColor = float4(m,colorParams.yzw);
       return 0.25*log(m)*sqrt(m)/dz;
    }
```

#fig([图 33-8], [示例场景:三角形平行六面体网格与若干程序化对象(两个吃豆人、四元数 Julia 集三维切片、一个 Mandelbulb)。], image("../figures/ch33_fig11.png", width: 11.98cm))
#heading(level: 2)[33.4　结论]
本章描述如何用 DXR 着色器实时渲染复杂分形:自定义相交着色器使含分形与三角形对象的场景可自动硬件加速路径追踪。工作也以简短直观方式整理了相关数学工具。其他复杂分形可用类似方法三维可视化,包括 Juliabulb 与四元数 Mandelbrot 集三维切片;探索八元数分形 \[9\] 的三维可视化也是有趣方向;为这些分形开发细节层次方法在性能上也有意义 \[4\]。完整着色器代码(含光线生成与未命中)见 github.com\/dsilvavinicius\/#h(0pt, weak: true);realtime\_rendering\_of\_complex\_fractals#h(0pt, weak: true);;主机代码设置见 Proceduray \[3\]。

#heading(level: 2)[致谢]
感谢 Iñigo Quilez 提供用于生成图 33-1 与 33-5 的着色器。

#heading(level: 2)[参考文献]
#refentry("[1]", [Artz, R. E. Scalar algebras and quaternions: An approach based on the algebra and topology of finite-dimensional real linear spaces, Part 1. https:\/\/www.math.cmu.edu\/\~wn0g\/qu1.pdf, April 23, 2009.])
#refentry("[2]", [Bálint, C. and Valasek, G. Accelerating sphere tracing. In Eurographics 2018—Short Papers, pages 29–32, 2018. DOI: 10.2312\/egs.20181037.])
#refentry("[3]", [Da Silva, V., Novello, T., Lopes, H., and Velho, L. Proceduray—A light-weight engine for procedural primitive ray tracing. Preprint, https:\/\/arxiv.org\/abs\/2012.10357, 2020. Engine available at https:\/\/github.com\/dsilvavinicius\/Proceduray.])
#refentry("[4]", [De Figueiredo, L. H., Nehab, D., Stolfi, J., and de Oliveira, J. B. S. Rigorous bounds for polynomial Julia sets. Journal of Computational Dynamics, 3(2):113, 2016.])
#refentry("[5]", [Douady, A. Julia sets and the Mandelbrot set. In H.-O. Peitgen and P. H. Richter, editors, The Beauty of Fractals, pages 161–174. Springer, 1986.])
#refentry("[6]", [Ebb, M., Sutherland, R., Heckenberg, D., and Green, M. Building detailed fractal sets for “Guardians of the Galaxy Vol. 2”. In ACM SIGGRAPH 2017 Talks, 12:1–12:2. 2017. DOI: 10.1145\/3084363.3085060.])
#refentry("[7]", [Failes, I. Mandelbulbs, mutations and motion capture: The visual effects of Annihilation. https:\/\/vfxblog.com\/2018\/03\/12\/mandelbulbs-mutations-and-motion-capture-the- visual-effects-of-annihilation\/, 2018.])
#refentry("[8]", [Galin, E., Guérin, E., Paris, A., and Peytavie, A. Segment tracing using local Lipschitz bounds. Computer Graphics Forum, 39(2):545–554, 2020. DOI: 10.1111\/cgf.13951.])
#refentry("[9]", [Griffin, C. and Joshi, G. C. Octonionic Julia sets. Chaos, Solitons & Fractals, 2(1):11–24, 1992. DOI: 10.1016\/0960-0779(92)90044-N.])
#refentry("[10]", [Hart, J. C. Sphere tracing: A geometric method for the antialiased ray tracing of implicit surfaces. The Visual Computer, 12(10):527–545, 1996.])
#refentry("[11]", [Hart, J. C., Sandin, D. J., and Kauffman, L. H. Ray tracing deterministic 3-D fractals. In Proceedings of the 16th Annual Conference on Computer Graphics and Interactive Techniques, pages 289–296, 1989.])
#refentry("[12]", [Hutchins, D., Riley, O., Erickson, J., Stomakhin, A., Habel, R., and Kaschalk, M. Big Hero 6: Into the portal. In ACM SIGGRAPH 2015 Talks, 52:1. 2015. DOI: 10.1145\/2775280.2792521.])
#refentry("[13]", [Kim, A., Ferreira, D. P., and Bevins, S. Capturing the infinite universe in “Lucy”: Fractal rendering in film production. In ACM SIGGRAPH 2014 Talks, 1:1, 2014. DOI: 10.1145\/2614106.2614166.])
#refentry("[14]", [Museth, K. VDB: High-resolution sparse volumes with dynamic topology. ACM Transactions on Graphics, 32(3):27:1–27:22, 2013. DOI: 10.1145\/2487228.2487235.])
#refentry("[15]", [Norton, A. Julia sets in the quaternions. Computers & Graphics, 13(2):267–278, 1989. DOI: 10.1016\/0097-8493(89)90071-X.])
#refentry("[16]", [Nylander, P. Hypercomplex fractals. http:\/\/www.bugman123.com\/Hypercomplex\/index.html, 2017.])
#refentry("[17]", [Quilez, I. 3D Julia sets. https:\/\/www.iquilezles.org\/www\/articles\/juliasets3d\/juliasets3d.htm, 2020.])
#refentry("[18]", [Quilez, I. Complex dynamics. https:\/\/www.shadertoy.com\/view\/MdX3zN, June 18, 2013.])
#refentry("[19]", [Quilez, I. Distance to fractals. https:\/\/www.iquilezles.org\/www\/articles\/distancefractals\/distancefractals.htm, 2004.])
#refentry("[20]", [Seymour, M. Doctor Strange’s Magical Mystery Tour in time. https:\/\/www.fxguide.com\/fxfeatured\/dr-stranges-magical-mystery-tour-in-time\/, November 14, 2016.])
#refentry("[21]", [White, D. The unravelling of the real 3D Mandelbulb. https:\/\/www.skytopia.com\/project\/fractal\/mandelbulb.html, August 11, 2009.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
