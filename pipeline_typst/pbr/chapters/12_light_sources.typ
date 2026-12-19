// 12 Light Sources
#import "../cetz_figs.typ": *
= 第 12 章 光源

为了使场景中的物体可见，必须有一个照明来源，使得一些光从它们反射到相机传感器。为此，本章首先介绍 #raw("Light") 接口，它允许指定各种类型的光源。（在阅读本章之前，你可能希望复习 4.4 节，该节描述了光发射背后的物理过程。）

随后是若干有用光源的实现。因为不同类型光源的实现都隐藏在一个精心设计的接口之后，第 13 章到第 15 章中的光传输例程通常可以在不知道场景中存在哪些特定类型光源的情况下运行，类似于加速结构可以容纳不同类型图元的集合而无需了解其实际表示的细节。

本章介绍多种多样的光源模型，尽管其多样性由于 #raw("pbrt") 基于物理的设计而略受限制。许多非物理的光源模型已被开发用于计算机图形学，它们包含对诸如光随距离衰减的速率、哪些物体被光照明、哪些物体由光产生阴影等属性的控制。这些类型的控制与基于物理的光传输算法不兼容，因此无法在此处的模型中提供。

作为这类照明控制所带来的问题的一个例子，考虑一个不投射阴影的光：随着更多表面的加入，到达场景中表面的总能量无限制地增长。考虑围绕这样一个光的一系列同心球壳；如果忽略遮挡，每加入一个球壳都会增加总接收能量。这直接违反了以下原则：到达被光照明的表面的总能量不能大于该光发射的总能量。

在具有许多光源的场景中，在每个被着色的点处考虑来自所有光源的照明是不切实际的。幸运的是，这个问题又是一个可以随机处理的问题。给定一个合适的加权因子，通过仅考虑其中的少数几个、甚至仅一个，就可以计算出来自所有光源照明效果的无偏估计。因此，本章的最后一节介绍 #raw("LightSampler")，它定义了选择此类光源的接口以及该接口的若干实现。

== 12.1 光源接口

#raw("Light") 类定义了光源必须实现的接口。它定义在文件 #raw("base/light.h") 中，以下各节中的所有光源实现都在文件 #raw("lights.h") 和 #raw("lights.cpp") 中。

```
<<Light Definition>>=
class Light : public TaggedPointer<<<Light Source Types>> > {
  public:
    <<Light Interface>>
};
```

本章将描述以下全部 9 种类型的光源。

```
<<Light Source Types>>=
PointLight, DistantLight, ProjectionLight, GoniometricLight, SpotLight,
DiffuseAreaLight, UniformInfiniteLight, ImageInfiniteLight,
PortalImageInfiniteLight
```

所有光源都必须能够返回它们发射的总功率 $upright(Phi)$。除其他用途外，这使得在即将介绍的 #raw("PowerLightSampler") 中能够根据光源的相对功率对光源进行采样。将更多样本分配给贡献最大的光源可以显著提高渲染效率。

```
<<Light Interface>>=
SampledSpectrum Phi(SampledWavelengths lambda) const;
```

#raw("Light") 接口并没有完全抽象掉不同类型光源之间的所有差异。虽然原则上这样做是可取的，但在实践中 #raw("pbrt") 的积分器有时需要对不同类型的光源进行不同的处理，既是为了效率也是为了正确性。我们在 1.3.6 节的 #raw("RandomWalkIntegrator") 中已经看到了这个问题的一个例子。在那里，“无限”光源得到了特殊处理，因为必须为那些未命中任何几何体而逸出场景的光线考虑它们。

另一个例子是从光源采样的蒙特卡洛算法需要知道哪些光源由 delta 分布描述，因为这会影响它们的某些计算。因此，光源将自己归类为几种不同的类型之一；#raw("Type()") 方法返回某光源属于哪一类。

```
<<Light Interface>>+=
LightType Type() const;
```

有四种不同的光源类别：

- #raw("DeltaPosition")：仅从空间中一个点发射的光。（“Delta”指这类光可以用狄拉克 delta 分布来描述。）

- #raw("DeltaDirection")：沿单一方向发射辐射的光。

- #raw("Area")：从几何形状表面发射辐射的光。

- #raw("Infinite")：“位于无穷远处”的光，它们没有相关联的几何体，但为逸出场景的光线提供辐射。



```
<<LightType Definition>>=
enum class LightType { DeltaPosition, DeltaDirection, Area, Infinite };
```

一个辅助函数检查某光源是否使用狄拉克 delta 分布定义。

```
<<Light Inline Functions>>=
bool IsDeltaLight(LightType type) {
    return (type == LightType::DeltaPosition ||
            type == LightType::DeltaDirection);
}
```

能够在可能接收入射光照的点上采样方向，是渲染中一项重要的采样操作。考虑一个由小型球形面光源照亮的漫反射表面（图 12.1）：使用 BSDF 的采样分布来采样方向很可能效率很低，因为从该点看去，光源只在一小锥角的方向范围内可见。更好的做法是改用基于光源的采样分布。在这种情况下，采样例程应当只从球体可能可见的那些方向中进行选择。

#figure(
  [
#image("/figures/Light_Sources__pha12f01.png", width: 455.0pt)
  ],
  caption: [图 12.1：对于直接光照计算，从某一点选择入射方向的一种有效采样策略，是让光源相对于该点的立体角定义一个方向分布。这里，一个小型球形光源正在照亮该点。例如，球体所张成的方向锥远比半球上的均匀分布更适合作为采样分布。],
  numbering: none,
  gap: 8pt,
)

这项重要任务由 #raw("SampleLi()") 方法的实现负责。其调用者传入一个 #raw("LightSampleContext")，提供场景中参考点的信息；光源则可以选择返回一个 #raw("LightLiSample")，其中封装了入射辐射亮度、发射位置信息，以及所采样点的概率密度函数（PDF）值。如果光线无法到达参考点，或者不存在与 #raw("u") 关联的有效光源样本，则可以返回无效样本。最后，#raw("allowIncompletePDF") 指示采样例程是否可以跳过为光源贡献较小的方向生成样本。采用 MIS 补偿的积分器会使用这一能力（第 2.2.3 节）。

```
<<Light Interface>>+=
pstd::optional<LightLiSample>
SampleLi(LightSampleContext ctx, Point2f u, SampledWavelengths lambda,
         bool allowIncompletePDF = false) const;
```

#raw("LightSampleContext") 承担通常的角色，即仅封装各种采样例程所需的、关于接收光照的点的信息。

```
<<LightSampleContext Definition>>=
class LightSampleContext {
public:
    <<LightSampleContext Public Methods>>
    <<LightSampleContext Public Members>>
};
```

该上下文只存储场景中的一个点、一个表面法线和一个着色法线。该点以 #raw("Point3fi") 的形式提供，从而可以在计算出的光线交点周围包含误差界限。下面的一些采样例程在采样过程中需要这些信息。如果该点位于散射介质中而不在表面上，则两个法线都保持其默认的 $(0 , 0 , 0)$ 值。

注意，该上下文不包含时间——#raw("pbrt") 的光源不支持动画变换。本章末尾的一道习题将讨论把光源扩展为支持动画变换所涉及的问题。

```
<<LightSampleContext Public Members>>=
Point3fi pi;
Normal3f n, ns;
```

与其他 #raw("Context") 类一样，多种构造函数使创建 #raw("LightSampleContext") 变得容易。

```
<<LightSampleContext Public Methods>>=
LightSampleContext(const SurfaceInteraction &si)
    : pi(si.pi), n(si.n), ns(si.shading.n) {}
LightSampleContext(const Interaction &intr) : pi(intr.pi) {}
LightSampleContext(Point3fi pi, Normal3f n, Normal3f ns)
    : pi(pi), n(n), ns(ns) {}
```

一个便捷方法以普通的 #raw("Point3f") 形式提供该点，供那些更愿意以这种形式访问它的例程使用。

```
<<LightSampleContext Public Methods>>+=
Point3f p() const { return Point3f(pi); }
```

#figure(
  [
#image("/figures/Light_Sources__pha12f02.png", width: 455.0pt)
  ],
  caption: [图 12.2：#raw("Light::SampleLi()") 方法返回光源在某点处的入射辐射亮度，同时返回方向向量 $omega_(upright(i))$，该向量给出辐射亮度到达的方向。],
  numbering: none,
  gap: 8pt,
)

光源样本被封装在 #raw("LightLiSample") 结构的实例中。辐射亮度 #raw("L") 是光源朝接收点离开的辐射亮度；它不包括参与介质造成的消光，也不包括光源与接收点之间存在物体时造成的遮挡。#raw("wi") 给出光线沿其到达通过 #raw("LightSampleContext") 指定的点的方向（见图 12.2），而光线发射自的点由 #raw("pLight") 提供。最后，光源样本的 PDF 值在 #raw("pdf") 中返回。该 PDF 应当相对于接收点处的立体角进行度量。

```
<<LightLiSample Definition>>=
struct LightLiSample {
    <<LightLiSample Public Methods>>
SampledSpectrum L;
    Vector3f wi;
    Float pdf;
    Interaction pLight;
};
```

正如我们在 BSDF 中看到完美镜面反射和透射时一样，以 delta 分布定义的光源可以自然地纳入这一采样框架，不过调用其采样方法的例程需要谨慎处理，因为它们返回的辐射亮度和 PDF 值中隐含着 delta 分布。在大多数情况下，评估估计量时这些 delta 分布会自然抵消，但多重重要性采样代码必须像处理 BSDF 时一样意识到这种情况。对于从 delta 分布光源取得的样本，返回的 #raw("LightLiSample") 中的 #raw("pdf") 值应当设为 1。

与此相关，#raw("PDF_Li()") 方法返回从由 #raw("ctx") 表示的点采样给定方向 #raw("wi") 时的 PDF 值。该方法在多重重要性采样（MIS）的语境中特别有用：例如，BSDF 可能已经采样了一个方向，而我们需要计算光源采样该方向时的 PDF，以便计算 MIS 权重。该方法的实现可以假定从 #raw("ctx") 沿方向 #raw("wi") 发出的光线已经与光源相交；并且与 #raw("SampleLi()") 一样，PDF 应当相对于立体角进行度量。这里，如果光源由狄拉克 delta 分布描述，则返回的 PDF 值应为 0。

```
<<Light Interface>>+=
Float PDF_Li(LightSampleContext ctx, Vector3f wi,
             bool allowIncompletePDF = false) const;
```

如果光线恰好与面光源相交，就需要求出沿该光线反向发射的辐射亮度。这项任务由 #raw("L()") 方法处理，该方法接收关于交点和出射方向的局部信息。对于任何没有关联几何体的光源，都不应调用此方法。

```
<<Light Interface>>+=
SampledSpectrum L(Point3f p, Normal3f n, Point2f uv, Vector3f w,
                  const SampledWavelengths &lambda) const;
```

另一个仅适用于某些类型光源的接口方法是 #raw("Le()")。它使无限面光源能够为未击中场景中任何几何体的光线贡献辐射亮度。只有当光源报告其类型为 #raw("LightType::Infinite") 时，才应调用此方法。

```
<<Light Interface>>+=
SampledSpectrum Le(const Ray &ray, const SampledWavelengths &lambda) const;
```

最后，#raw("Light") 接口包含一个在渲染前调用的 #raw("Preprocess()") 方法。它以场景的渲染空间边界作为参数。有些光源需要知道这些边界，而在最初创建光源时这些信息并不可用，因此该方法将边界提供给它们。

```
<<Light Interface>>+=
void Preprocess(const Bounds3f &sceneBounds);
```

还有三个光源接口方法将在后面、靠近使用它们的代码处定义。#raw("Light::Bounds()") 提供用于界定光源空间发射分布和方向发射分布的信息；它的一个用途是为光源采样构建加速层次结构，第 12.6.3 节正是这样做的。#raw("Light::SampleLe()") 和 #raw("Light::PDF_Le()") 用于按照光源的发射分布对离开光源的光线进行采样。它们是双向光传输算法的基石，本书在线版中将在使用它们的算法旁对其进行定义。

=== 12.1.1 光度学光源规范

#raw("pbrt") 以辐射度量学作为其光传输模型的基础。不过，光源通常使用光度学单位来描述——例如，灯泡包装上可能标明它发出 1,000 流明的光。除了这些单位更为人熟知之外，使用光度学描述光发射还有一个优点，即它们考虑了人眼视觉响应随波长的变化。此外，用光源发出的可见光功率而不是它在发光过程中消耗的功率来描述光源，也更直观。（与这一主题相关的内容，可回顾第 4.4 节对发光效能的讨论。）

因此，#raw("pbrt") 的场景描述文件中的光源可以用其发出的光通量来指定。随后，初始化场景表示的代码会将这些规格转换为辐射度量量。接着，辐射度量值会被传给本章中各 #raw("Light") 实现的构造函数，通常采用基础光谱分布加一个缩放因子的形式。

=== 12.1.2 LightBase 类

正如 #raw("Camera") 和 #raw("Film") 的实现分别有 #raw("CameraBase")、#raw("FilmBase") 这样的类一样，#raw("pbrt") 的所有光源都继承自一个 #raw("LightBase") 类。#raw("LightBase") 保存了 #raw("pbrt") 的所有光源共有的一些值，因此能够实现 #raw("Light") 接口中的部分方法。#raw("pbrt") 中的 #raw("Light") 并不一定要继承 #raw("LightBase")，但如果不继承，就必须额外实现几个 #raw("Light") 方法。

```
<<LightBase Definition>>=
class LightBase {
  public:
    <<LightBase Public Methods>>
  protected:
    <<LightBase Protected Methods>>
    <<LightBase Protected Members>>
};
```

以下三个值会传给 #raw("LightBase") 的构造函数，并由它保存在这些成员变量中：

- #raw("type") 表征光源的类型。

- #raw("renderFromLight") 是一个变换，用于定义光源坐标系相对于渲染空间的位置和朝向。与形状一样，实现光源时如果可以假定一个特定的坐标系，往往会很方便（例如，假定聚光灯始终位于其光源空间的原点，并沿 $+ z$ 轴向下照射）。从光源空间到渲染空间的变换使这类光源能够以任意位置和朝向放置在场景中。

- #raw("MediumInterface") 描述光源内部和外部的参与介质。对于没有“内部”和“外部”之分的光源（例如点光源），#raw("MediumInterface") 会在两侧保存相同的 #raw("Medium")。



```
<<LightBase Protected Members>>=
LightType type;
Transform renderFromLight;
MediumInterface mediumInterface;
```

因此，#raw("LightBase") 可以负责提供 #raw("Type()") 接口方法的实现。

```
<<LightBase Public Methods>>=
LightType Type() const { return type; }
```

它还为 #raw("L()") 和 #raw("Le()") 提供了默认实现，因此，非面光源和非无限光源无需自行实现这些方法。

```
<<LightBase Public Methods>>+=
SampledSpectrum L(Point3f p, Normal3f n, Point2f uv, Vector3f w,
                  const SampledWavelengths &lambda) const {
    return SampledSpectrum(0.f);
}
```

```
<<LightBase Public Methods>>+=
SampledSpectrum Le(const Ray &, const SampledWavelengths &) const {
    return SampledSpectrum(0.f);
}
```

接下来的大多数 #raw("Light") 实现都会在构造函数中接受一个 #raw("Spectrum") 值，用以指定光源的光谱发射，但随后会将其转换为 #raw("DenselySampledSpectrum") 并保存在成员变量中。这样做既能利用光谱表格化所带来的高效采样操作，也能避免调用 #raw("Spectrum") 方法时所需的动态分派，从而获得一定的性能提升。

然而，一个覆盖可见光波段的 #raw("DenselySampledSpectrum") 大约需要 2 kB 的存储空间；对于包含数百万个光源的场景，所需内存可能相当可观。因此，#raw("LightBase") 提供了一个 #raw("LookupSpectrum()") 方法，通过消除同一 #raw("DenselySampledSpectrum") 的冗余副本来减少内存占用。它使用第 B.4.2 节中的 #raw("InternCache") 来实现这一点，因此对于所提供的每个 #raw("DenselySampledSpectrum")，只会为一个实例分配存储空间。如果许多光源具有相同的光谱发射分布，节省的内存可能会非常可观。

```
<<LightBase Method Definitions>>=
const DenselySampledSpectrum *LightBase::LookupSpectrum(Spectrum s) {
    <<Initialize spectrumCache on first call>>
    <<Return unique DenselySampledSpectrum from intern cache for s>>
}
```

这里未列出的 \<\<首次调用时初始化 #raw("spectrumCache")\>\> 代码片段负责处理初始化 #raw("spectrumCache") 的各项细节，包括在多个线程并发调用 #raw("LookupSpectrum()") 时确保互斥，以及选用适当的内存分配器——尤其是在启用 GPU 渲染时，选用会在 GPU 上分配内存的分配器。

随后，#raw("LookupSpectrum()") 会调用接受回调函数的 #raw("InternCache::Lookup()") 方法，以创建要存入缓存的对象。通过这种方式，它能够把所提供的分配器传给 #raw("DenselySampledSpectrum") 的构造函数，而后者又会确保使用该分配器来分配其光谱样本所需的存储空间。

```
<<Return unique DenselySampledSpectrum from intern cache for s>>=
auto create = [](Allocator alloc, const DenselySampledSpectrum &s) {
    return alloc.new_object<DenselySampledSpectrum>(s, alloc);
};
return spectrumCache->Lookup(DenselySampledSpectrum(s), create);
```

```
<<LightBase Protected Members>>+=
static InternCache<DenselySampledSpectrum> *spectrumCache;
```

== 12.2 点光源

许多有趣的光源都可以描述为从空间中的单一点发光，并且出射光的分布可能随角度而变化。本节将介绍其中若干种光源的实现，首先是 #raw("PointLight")，它表示在所有方向上发出相同光量的各向同性点光源。（图 12.3 展示了一个使用点光源渲染的场景。）以此为基础，随后还将介绍若干更复杂的点光源，包括聚光灯，以及一种将图像投射到场景中的光源。

#figure(
  [
#image("/figures/Light_Sources__dragon-point-light.jpg", width: 455.0pt)
  ],
  caption: [图 12.3：使用点光源渲染的场景。注意这类光源产生的硬阴影边界。#emph[（龙模型由斯坦福计算机图形实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

```
<<PointLight Definition>>=
class PointLight : public LightBase {
  public:
    <<PointLight Public Methods>>
  private:
    <<PointLight Private Members>>
};
```

#raw("PointLight") 在光源坐标系中位于原点。若要将它们放置在其他位置，应相应地设置从光源空间到渲染空间的变换。除了将通用光源参数传给 #raw("LightBase") 之外，构造函数还会传入 #raw("LightType::DeltaPosition") 作为光源类型，因为点光源表示仅从单一位置发光的奇点。构造函数还会保存光源的辐射强度（见第 4.1.1 节）。

```
<<PointLight Public Methods>>=
PointLight(Transform renderFromLight, MediumInterface mediumInterface,
           Spectrum I, Float scale)
    : LightBase(LightType::DeltaPosition, renderFromLight, mediumInterface),
      I(LookupSpectrum(I)), scale(scale) {}
```

与 #raw("HomogeneousMedium") 和 #raw("GridMedium") 处理光谱散射系数的方式一样，#raw("PointLight") 使用 #raw("DenselySampledSpectrum") 而不是 #raw("Spectrum") 来表示光谱强度，以更多的存储空间换取更高效的光谱采样操作。

```
<<PointLight Private Members>>=
const DenselySampledSpectrum *I;
Float scale;
```

严格来说，用辐射亮度的单位来描述点光源到达某一点的光是不正确的。如第 4.1 节所述，辐射强度才是描述点光源发射的恰当单位。不过，在这里的光源接口中，我们会沿用并不严谨的术语，对所有类型的光源都使用 #raw("SampleLi()") 方法来报告到达某一点的入射光，并将辐射强度除以到点 $upright(p)$ 的距离平方来转换单位。归根结底，这种权宜处理不会影响计算的正确性，而且免去了针对不同类型的光源使用不同接口的麻烦，从而使光传输算法的实现更加直接。

点光源由 δ 分布描述，因此只会从一个方向照亮接收点。于是，采样问题是确定性的，不会使用随机样本 #raw("u")。我们求出光源在渲染坐标系中的位置 #raw("p")，并在给定波长处对其光谱发射进行采样。注意，#raw("LightLiSample") 中返回的 PDF 值为 1：辐射亮度和 PDF 中都隐含着一个狄拉克 δ 分布，在计算蒙特卡洛估计量时二者会相互抵消。

```
<<PointLight Public Methods>>+=
pstd::optional<LightLiSample>
SampleLi(LightSampleContext ctx, Point2f u, SampledWavelengths lambda,
         bool allowIncompletePDF) const {
    Point3f p = renderFromLight(Point3f(0, 0, 0));
    Vector3f wi = Normalize(p - ctx.p());
    SampledSpectrum Li = scale * I->Sample(lambda) /
                         DistanceSquared(p, ctx.p());
    return LightLiSample(Li, wi, 1, Interaction(p, &mediumInterface));
}
```

由于存在 δ 分布，#raw("PointLight::PDF_Li()") 方法返回 0。该值反映出，其他某个采样过程随机生成的方向恰好与无穷小光源相交的概率为零。

```
<<PointLight Public Methods>>+=
Float PDF_Li(LightSampleContext, Vector3f, bool allowIncompletePDF) const {
    return 0;
}
```

光源发射的总功率可以通过对整个方向球面上的强度进行积分来求得：

#align(center)[$ upright(Phi) = integral_(cal(S)^(2)) I upright(d) omega = I integral_(cal(S)^(2)) upright(d) omega = 4 pi I . $]

#raw("Phi()") 方法返回的是辐射功率，而不是可能用于指定光源的光度学功率。

```
<<PointLight Method Definitions>>=
SampledSpectrum PointLight::Phi(SampledWavelengths lambda) const {
    return 4 * Pi * scale * I->Sample(lambda);
}
```

=== 12.2.1 聚光灯

聚光灯是点光源的一种实用变体；它不是向所有方向照射，而是从其位置沿一个锥形方向范围发射光。为简单起见，我们将聚光灯定义在光源坐标系中，始终位于位置 $(0 , 0 , 0)$ 并朝向 $+ z$ 轴方向。若要将其放置或定向到场景中的其他位置，应相应地设置从光源出发的渲染变换。图 12.4 展示了与图 12.3 相同的场景，但改用聚光灯而非点光源进行照明。

#figure(
  [
#image("/figures/Light_Sources__dragon-spot-light.jpg", width: 455.0pt)
  ],
  caption: [图 12.4：使用聚光灯渲染的场景。聚光灯的锥形范围在超过用户指定的、相对光源中心轴的角度后平滑地切断照明。#emph[（龙模型由斯坦福大学计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

```
<<SpotLight Definition>>=
class SpotLight : public LightBase {
  public:
    <<SpotLight Public Methods>>
  private:
    <<SpotLight Private Members>>
};
```

#figure(
  [
#image("/figures/Light_Sources__pha12f05.svg", width: 288.0pt)
  ],
  caption: [图 12.5：聚光灯由两个角度定义：falloffStart 和 totalWidth，它们都是相对于光源空间中的 $z$ 轴度量的。位于内锥角范围内（即不超过 #emph[falloffStart]）的物体被光源完全照亮。#emph[falloffStart] 与 #emph[totalWidth] 之间的方向是一个过渡区域，照明从完全照亮逐渐衰减到完全不照亮，因此位于 #emph[totalWidth] 锥体之外的点完全不会被照亮。指向某点 $upright(p)$ 的向量与聚光灯轴之间的夹角 $theta$ 的余弦可以很容易地用点积计算出来。],
  numbering: none,
  gap: 8pt,
)

#raw("SpotLight") 的构造函数没有什么特别之处，因此这里不再列出。它接收用于设定 #raw("SpotLight") 锥体范围的角度——锥体的整体角宽度以及开始衰减的角度（图 12.5）——但它存储的是这些角度的余弦值，因为在 #raw("SpotLight") 的各个方法中直接使用余弦值更为方便。

```
<<SpotLight Private Members>>=
const DenselySampledSpectrum *Iemit;
Float scale, cosFalloffStart, cosFalloffEnd;
```

#raw("SpotLight::SampleLi()") 方法的形式与 #raw("PointLight::SampleLi()") 类似，只是当接收点位于聚光灯外锥之外、因而接收到的辐射亮度为零时，会返回一个未设置的采样。

```
<<SpotLight Public Methods>>=
pstd::optional<LightLiSample>
SampleLi(LightSampleContext ctx, Point2f u, SampledWavelengths lambda,
         bool allowIncompletePDF) const {
    Point3f p = renderFromLight(Point3f(0, 0, 0));
    Vector3f wi = Normalize(p - ctx.p());
    <<Compute incident radiance Li for SpotLight>>
    if (!Li) return {};
    return LightLiSample(Li, wi, 1, Interaction(p, &mediumInterface));
}
```

#raw("I()") 方法在计算光照分布时会考虑聚光灯的锥形范围。这一计算被封装在一个单独的方法中，因为其他 #raw("SpotLight") 方法也需要执行它。

```
<<Compute incident radiance Li for SpotLight>>=
Vector3f wLight = Normalize(renderFromLight.ApplyInverse(-wi));
SampledSpectrum Li = I(wLight, lambda) / DistanceSquared(p, ctx.p());
```

与点光源一样，#raw("SpotLight") 的 #raw("PDF_Li()") 方法总是返回零，这里不再列出。

为了计算聚光灯沿某个离开光源方向的强度，第一步是计算该方向与聚光灯锥体中心轴方向向量之间夹角的余弦。由于聚光灯被定向为沿 $+ z$ 轴方向照射，因此可以使用 #raw("CosTheta()") 函数来完成这一计算。

然后使用 #raw("SmoothStep()") 函数根据角度余弦对发射进行调制：若给定值低于 #raw("cosFalloffEnd") 则返回 0，高于 #raw("cosFalloffStart") 则返回 1，对于中间值则用一条三次曲线在 0 和 1 之间插值。（要理解其用法，请记住对于 $theta ∈ [0 , pi]$，正如本例中的情形，若 $theta > theta'$，则 $cos theta < cos theta'$。）

```
<<SpotLight Method Definitions>>=
SampledSpectrum SpotLight::I(Vector3f w, SampledWavelengths lambda) const {
    return SmoothStep(CosTheta(w), cosFalloffEnd, cosFalloffStart) *
           scale * Iemit->Sample(lambda);
}
```

要计算聚光灯发射的功率，需要对衰减函数在球面上进行积分。在球坐标中，$theta$ 和 $phi.alt$ 是可分离的，因此只需对 $theta$ 积分，再将结果乘以 $2 pi$。对于位于满功率内锥之内的部分，我们有

#align(center)[$ integral_(0)^(theta_(upright("start"))) sin theta upright(d) theta = 1 - cos theta_(upright("start")) . $]

衰减区域的计算也很简单，这部分归功于 #raw("SmoothStep()") 是一个多项式。

#align(center)[$ integral_(theta_(upright("start")))^(theta_(upright("end"))) upright("smoothstep") (cos theta , theta_(upright("end")) , theta_(upright("start"))) sin theta upright(d) theta = frac(cos theta_(upright("start")) - cos theta_(upright("end")), 2) . $]

```
<<SpotLight Method Definitions>>+=
SampledSpectrum SpotLight::Phi(SampledWavelengths lambda) const {
    return scale * Iemit->Sample(lambda) * 2 * Pi *
           ((1 - cosFalloffStart) + (cosFalloffStart - cosFalloffEnd) / 2);
}
```

=== 12.2.2 纹理投影光源

另一种有用的光源 behaves 像一台幻灯机：它接收一张图像贴图，并将其图像投射到场景中。#raw("ProjectionLight") 类使用投影变换，根据构造函数给定的视场角，将场景中的点投影到光源的投影平面上（图 12.6）。

#figure(
  [
#image("/figures/Light_Sources__pha12f06.svg", width: 152.3pt)
  ],
  caption: [图 12.6：投影光源的基本设置。光源坐标系中的点 $upright(p)$ 通过光源的投影矩阵被投影到图像平面上。],
  numbering: none,
  gap: 8pt,
)

图 12.7 展示了该光源在光照示例场景中的使用。

#figure(
  [
#image("/figures/Light_Sources__dragon-projection-light.jpg", width: 455.0pt)
  ],
  caption: [图 12.7：使用网格图像的投影光源渲染的场景。投影光源就像一台幻灯机，将图像投射到场景中的物体上。#emph[（龙模型由斯坦福大学计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

```
<<ProjectionLight Definition>>=
class ProjectionLight : public LightBase {
  public:
    <<ProjectionLight Public Methods>>
  private:
    <<ProjectionLight Private Members>>
};
```

这种光源本可以使用 #raw("Texture") 来表示光的投影分布，从而可以使用程序化生成的投影图案。然而，将投影函数表示成表格形式，使得按与投影函数成正比的概率进行采样更加容易。因此，使用 #raw("Image") 类来指定投影图案。

```
<<ProjectionLight Method Definitions>>=
ProjectionLight::ProjectionLight(
        Transform renderFromLight, MediumInterface mediumInterface,
        Image im, const RGBColorSpace *imageColorSpace, Float scale,
        Float fov, Allocator alloc)
    : LightBase(LightType::DeltaPosition, renderFromLight, mediumInterface),
      image(std::move(im)), imageColorSpace(imageColorSpace), scale(scale),
      distrib(alloc) {
    <<ProjectionLight constructor implementation>>
}
```

存储图像的颜色空间，以便能够将图像的 RGB 值转换为光谱。

```
<<ProjectionLight Private Members>>=
Image image;
const RGBColorSpace *imageColorSpace;
Float scale;
```

这个构造函数比我们目前见过的那些要做更多的工作，包括初始化投影矩阵以及计算投影图像在投影平面上的面积。

```
<<ProjectionLight constructor implementation>>=
<<Initialize ProjectionLight projection matrix>>
<<Compute projection image area A>>
<<Compute sampling distribution for ProjectionLight>>
```

首先，与 #raw("PerspectiveCamera") 类似，#raw("ProjectionLight") 构造函数计算投影矩阵以及投影在 $z = 1$ 平面上的屏幕空间范围。

```
<<Initialize ProjectionLight projection matrix>>=
Float aspect = Float(image.Resolution().x) / Float(image.Resolution().y);
if (aspect > 1)
    screenBounds = Bounds2f(Point2f(-aspect, -1), Point2f(aspect, 1));
else
    screenBounds = Bounds2f(Point2f(-1, -1/aspect), Point2f(1, 1/aspect));
screenFromLight = Perspective(fov, hither, 1e30f /* yon */);
lightFromScreen = Inverse(screenFromLight);
```

由于没有必要让 #raw("ProjectionLight") 保持紧凑，两个屏幕–光源变换都被显式地存储起来，这使得后续使用它们的代码更加简洁。

```
<<ProjectionLight Private Members>>+=
Bounds2f screenBounds;
Float hither = 1e-3f;
Transform screenFromLight, lightFromScreen;
```

在接下来的若干方法中，我们需要图像在 $z = 1$ 平面上的光源空间面积。一种求法是利用投影的视场角计算出矩形两条边长之一的一半，并利用该平面与相机位置距离为 1 这一事实。将其加倍即得到一条边长，另一条边长则可通过基于纵横比的因子求得；见图 12.8。

#figure(
  [
#image("/figures/Light_Sources__pha12f08.svg", width: 143.7pt)
  ],
  caption: [图 12.8：计算图像在 $z = 1$ 投影平面上的光源空间面积的第一步，是求出图中所示的长度 #raw("opposite")。利用基本三角学即可轻松求得。],
  numbering: none,
  gap: 8pt,
)

```
<<Compute projection image area A>>=
Float opposite = std::tan(Radians(fov) / 2);
A = 4 * Sqr(opposite) * (aspect > 1 ? aspect : (1 / aspect));
```

```
<<ProjectionLight Private Members>>+=
Float A;
```

#raw("ProjectionLight::SampleLi()") 的形式与 #raw("SpotLight::SampleLi()") 相同，只是它使用下面的 #raw("I()") 方法来计算投影图像的光谱强度。因此这里略过其实现。我们也不会列出 #raw("PDF_Li()") 方法的实现，因为它同样返回 0。

传给 #raw("I()") 方法的方向应当已归一化，并且已变换到光源坐标系中。

```
<<ProjectionLight Method Definitions>>+=
SampledSpectrum ProjectionLight::I(Vector3f w,
        const SampledWavelengths &lambda) const {
    <<Discard directions behind projection light>>
    <<Project point onto projection plane and compute RGB>>
    <<Return scaled wavelength samples corresponding to RGB>>
}
```

由于投影变换具有将投影中心之后的点投影到其前方的性质，因此必须丢弃 $z$ 值为负的点。所以，投影代码会立即对位于投影近裁剪平面之后的投影点返回无照明。如果不做这一检查，就无法判断一个被投影的点原本是在光源后方（因此不被照亮）还是在光源前方。

```
<<Discard directions behind projection light>>=
if (w.z < hither)
    return SampledSpectrum(0.f);
```

被投影到投影平面之后，坐标值位于屏幕窗口之外的点会被丢弃。通过这一测试的点会被变换得到 $[0 , 1]^(2)$ 范围内的纹理坐标，用于在图像中进行查找。

需要注意，这里使用的是“最近邻”查找，而不是例如对图像样本进行双线性插值。尽管双线性插值能带来更平滑的结果，对于低分辨率图像贴图尤其如此，但采用最近邻查找可使投影函数与光源发射采样方法中用于重要性采样的分段常数分布完全一致。此外，这里的代码假定图像的前三个通道分别存储红、绿、蓝；创建 #raw("ProjectionLight") 的代码会确保这一点。

```
<<Project point onto projection plane and compute RGB>>=
Point3f ps = screenFromLight(Point3f(w));
if (!Inside(Point2f(ps.x, ps.y), screenBounds))
    return SampledSpectrum(0.f);
Point2f uv = Point2f(screenBounds.Offset(Point2f(ps.x, ps.y)));
RGB rgb;
for (int c = 0; c < 3; ++c)
    rgb[c] = image.LookupNearestChannel(uv, c);
```

必须使用 #raw("RGBIlluminantSpectrum") 将 RGB 值转换为光谱样本，而不能例如使用 #raw("RGBUnboundedSpectrum")。这样可以确保例如 $(1 , 1 , 1)$ 的 RGB 值对应于该色彩空间的光源，而不是恒定的光谱分布。

```
<<Return scaled wavelength samples corresponding to RGB>>=
RGBIlluminantSpectrum s(*imageColorSpace, ClampZero(rgb));
return scale * s.Sample(lambda);
```

总发射功率通过对整个方向球面上的辐射强度积分得到（式 (4.2)），不过这里的投影函数是在一个二维平面区域上以表格形式表示的。因此，可以对图像区域积分并乘以变量替换因子 $upright(d) omega / upright(d) A$ 来计算功率：

#align(center)[$ upright(Phi) = integral_(cal(S)^(2)) I (omega) upright(d) omega = integral_(A) I (upright(p)) frac(upright(d) omega, upright(d) A) upright(d) A . $]

```
<<ProjectionLight Method Definitions>>+=
SampledSpectrum ProjectionLight::Phi(SampledWavelengths lambda) const {
    SampledSpectrum sum(0.f);
    for (int y = 0; y < image.Resolution().y; ++y)
        for (int x = 0; x < image.Resolution().x; ++x) {
            <<Compute change of variables factor dwdA for projection light pixel>>
            <<Update sum for projection light pixel>>
        }
    <<Return final power for projection light>>
}
```

回顾第 4.2.3 节，微分面积 $upright(d) A$ 乘以 $cos theta$ 因子并除以距离的平方后，便可转换为微分立体角 $upright(d) omega$。由于积分所在的平面位于 $z = 1$，从原点到平面上一点的距离等于 $1 / cos theta$，因此总因子为 $cos^(3) theta$；参见图 12.9。

#figure(
  [
#image("/figures/Light_Sources__pha12f09.svg", width: 143.6pt)
  ],
  caption: [图 12.9：为了求点光源的功率，通常需要在光源周围各个方向上对辐射强度积分。对于 #raw("ProjectionLight")，我们改为在 $z = 1$ 平面上积分，此时需要考虑变量替换，同时乘以 $cos theta$ 和 $1 / r^(2)$ 因子。],
  numbering: none,
  gap: 8pt,
)

```
<<Compute change of variables factor dwdA for projection light pixel>>=
Point2f ps = screenBounds.Lerp(Point2f((x + 0.5f) / image.Resolution().x,
                                       (y + 0.5f) / image.Resolution().y));
Vector3f w = Vector3f(lightFromScreen(Point3f(ps.x, ps.y, 0)));
w = Normalize(w);
Float dwdA = Pow<3>(CosTheta(w));
```

出于与 #raw("Project()") 方法相同的原因，这里使用 #raw("RGBIlluminantSpectrum") 将每个 RGB 值转换为光谱样本。

```
<<Update sum for projection light pixel>>=
RGB rgb;
for (int c = 0; c < 3; ++c)
    rgb[c] = image.GetChannel({x, y}, c);
RGBIlluminantSpectrum s(*imageColorSpace, ClampZero(rgb));
sum += s.Sample(lambda) * dwdA;
```

最终积分值包含所积分区域的面积因子 #raw("A")，并除以像素总数。

```
<<Return final power for projection light>>=
return scale * A * sum / (image.Resolution().x * image.Resolution().y);
```

=== 12.2.3 配光图光源

#emph[配光图]描述点光源亮度在各个方向上的分布，广泛用于照明工程中表征光源的特性。图 12.10 给出了一个二维配光图示例。本节将实现一种光源，它使用编码在二维图像贴图中的配光图来描述光源的发射分布。

#figure(
  [
#image("/figures/Light_Sources__pha12f10.svg", width: 85.2pt)
  ],
  caption: [图 12.10：用二维配光图指定点光源出射光分布的示例。发射强度定义在单位球面上的一组固定方向上，而给定出射方向 $omega$ 的强度则通过对相邻样本的强度进行插值得到。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Light_Sources__pha12f11.svg", width: 336.0pt)
  ],
  caption: [图 12.11：真实光源的配光图。这些图像采用等面积参数化进行编码（第 3.8.3 节）。(a) 主要向上方照明、仅向下方提供少量照明的光源。(b) 主要向下方照明的光源。(c) 同时向上方和下方投射照明的光源。],
  numbering: none,
  gap: 8pt,
)

图 12.11 展示了几幅编码为图像贴图的配光图，图 12.12 则展示了一个场景，其中的光源使用其中一幅图像来调制其照明方向分布。#raw("GoniometricLight") 使用第 3.8.3 节介绍的球面等面积参数化，因此图像中心对应于“向上”方向。

#figure(
  [
#image("/figures/Light_Sources__dragon-gonio-light.jpg", width: 455.0pt)
  ],
  caption: [图 12.12：使用图 12.11(b) 中的配光图渲染的场景。尽管这种光源以点光源为基础，但加入真实光源的方向变化后，渲染图像的视觉真实感得到了提升。#emph[（龙模型由斯坦福计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

```
<<GoniometricLight Definition>>=
class GoniometricLight : public LightBase {
  public:
    <<GoniometricLight Public Methods>>
  private:
    <<GoniometricLight Private Members>>
};
```

#raw("GoniometricLight") 构造函数接受一个基础强度、一个根据光的角度分布缩放强度的图像贴图，以及通常的变换和介质接口；这些参数存储在下面的成员变量中。在下面的方法中，仅使用图像贴图的第一个通道来缩放光源强度：#raw("GoniometricLight") 不支持通过图像指定颜色。调用代码负责在将图像传给这里的构造函数之前，把 RGB 图像转换为亮度或其他合适的标量值。

```
<<GoniometricLight Private Members>>=
const DenselySampledSpectrum *Iemit;
Float scale;
Image image;
```

#raw("SampleLi()") 方法与 #raw("SpotLight") 和 #raw("ProjectionLight") 的形式相同，因此这里不再列出。它使用下面的方法计算给定方向上的辐射强度。

```
<<GoniometricLight Public Methods>>=
SampledSpectrum I(Vector3f w, const SampledWavelengths &lambda) const {
    Point2f uv = EqualAreaSphereToSquare(w);
    return scale * Iemit->Sample(lambda) * image.LookupNearestChannel(uv, 0);
}
```

由于它使用从图像到球面的等面积映射，图像中的每个像素都对应相等的立体角，因此在对方向球面积分时，所有像素的变量替换因子都相同。其值为 $4 pi$，即单位球面面积与单位正方形面积之比。

```
<<GoniometricLight Method Definitions>>=
SampledSpectrum GoniometricLight::Phi(SampledWavelengths lambda) const {
    Float sumY = 0;
    for (int y = 0; y < image.Resolution().y; ++y)
        for (int x = 0; x < image.Resolution().x; ++x)
            sumY += image.GetChannel({x, y}, 0);
    return scale * Iemit->Sample(lambda) * 4 * Pi * sumY /
           (image.Resolution().x * image.Resolution().y);
}
```

== 12.3 远距离光源

另一种有用的光源类型是#emph[远距离光源]，也称为#emph[方向光]。它描述的是一种在空间中每一点都从相同方向投射照明的发光体。这种光源也称为位于“无穷远处”的点光源，因为点光源距离越远，其行为就越接近方向光。例如，太阳（从地球上看）就可以视为方向光源。虽然它实际上是一个面光源，但由于距离极其遥远，照射到地球的光线实际上近似平行。

```
<<DistantLight Definition>>=
class DistantLight : public LightBase {
  public:
    <<DistantLight Public Methods>>
  private:
    <<DistantLight Private Members>>
};
```

#raw("DistantLight") 构造函数不接受 #raw("MediumInterface") 参数；远距离光源唯一合理的介质就是真空——如果它自身处于某种会吸收任何光线的介质中，那么由于它被建模为位于无穷远处，其所有发射光都会被吸收。

```
<<DistantLight Public Methods>>=
DistantLight(const Transform &renderFromLight, Spectrum Lemit,
             Float scale)
    : LightBase(LightType::DeltaDirection, renderFromLight, {}),
      Lemit(LookupSpectrum(Lemit)), scale(scale) {}
```

```
<<DistantLight Private Members>>=
const DenselySampledSpectrum *Lemit;
Float scale;
```

有些 #raw("DistantLight") 方法需要知道场景的边界。由于 #raw("pbrt") 在创建场景几何体之前就创建光源，因此执行 #raw("DistantLight") 构造函数时这些边界尚不可用。因此，#raw("DistantLight") 实现了可选的 #raw("Preprocess()") 方法，将场景的 #raw("Bounds3f") 转换为包围球；在下文中，这种表示方式更便于使用。

```
<<DistantLight Public Methods>>+=
void Preprocess(const Bounds3f &sceneBounds) {
    sceneBounds.BoundingSphere(&sceneCenter, &sceneRadius);
}
```

```
<<DistantLight Private Members>>+=
Point3f sceneCenter;
Float sceneRadius;
```

远距离光源在点 $upright(p)$ 处产生的入射辐射亮度可以用狄拉克 delta 分布描述，

#align(center)[$ L_(upright(i)) (upright(p) , omega) = L_(upright(e)) delta (omega - omega_(upright(l))) , $]

其中光源方向为 $omega_(upright(l))$。根据这一定义，#raw("SampleLi()") 方法的实现非常直接：入射方向和辐射亮度始终相同。唯一值得注意的地方是初始化 #raw("Interaction")，它为之后的阴影光线提供第二个端点。该点沿远距离光源的入射方向设置，距离为场景包围球半径的两倍，从而保证第二个端点位于场景边界之外（图 12.13）。

#figure(
  [
#image("/figures/Light_Sources__pha12f13.svg", width: 115.4pt)
  ],
  caption: [图 12.13：计算 #raw("DistantLight") 阴影光线的第二个端点。给定一个包围场景的球体（虚线所示），其半径为 $r$，并给定场景中的某一点 $upright(p)$，若从 $upright(p)$ 出发沿任意向量移动距离 $2 r$，所得的点必定位于场景包围球之外。如果指向这样一个点的阴影光线未被遮挡，那么我们可以确定点 $upright(p)$ 会沿该向量方向接收到来自远处光源的光照。],
  numbering: none,
  gap: 8pt,
)

```
<<DistantLight Public Methods>>+=
pstd::optional<LightLiSample>
SampleLi(LightSampleContext ctx, Point2f u, SampledWavelengths lambda,
         bool allowIncompletePDF) const {
    Vector3f wi = Normalize(renderFromLight(Vector3f(0, 0, 1)));
    Point3f pOutside = ctx.p() + wi * (2 * sceneRadius);
    return LightLiSample(scale * Lemit->Sample(lambda), wi, 1,
                         Interaction(pOutside, nullptr));
}
```

远处光源与我们目前见过的光源不同之处在于，它发射的功率大小与场景的空间范围相关。实际上，它与接收光照的场景面积成正比。要理解原因，可以考虑一个面积为 $A$ 的圆盘，被一个发射辐射亮度为 $L$ 的远处光源照亮，入射光沿圆盘法线方向到达。到达圆盘的总功率为 $upright(Phi) = A L$。当接收表面的大小变化时，功率也随之成比例变化。

要计算 #raw("DistantLight") 的发射功率，计算光源可见物体的总表面积是不切实际的。因此，我们用一个位于场景包围球内部、朝向光源方向的圆盘来近似这一面积（图 12.14）。这总是会高估实际面积，但对于系统中其他地方的代码需求而言已经足够。

#figure(
  [
#image("/figures/Light_Sources__pha12f14.svg", width: 202.8pt)
  ],
  caption: [图 12.14：远处光源发射到给定场景中的功率近似值可以这样求得：找到包围场景的球体，计算其内切圆盘的面积，再计算到达该圆盘表面的功率。],
  numbering: none,
  gap: 8pt,
)

```
<<DistantLight Method Definitions>>=
SampledSpectrum DistantLight::Phi(SampledWavelengths lambda) const {
    return scale * Lemit->Sample(lambda) * Pi * Sqr(sceneRadius);
}
```

== 12.4 面光源

面光源由一个 #raw("Shape") 与其表面上每一点处辐射亮度的方向分布共同定义。一般而言，计算与面光源相关的辐射度量学量需要对光源表面进行积分，这些积分通常无法以闭式形式求解，不过它们非常适合用蒙特卡洛积分来处理。这种复杂性（以及计算开销）换来的回报是柔和的阴影和更真实的光照效果，而不是点光源带来的生硬阴影和刻板光照。（参见图 12.15，它展示了改变用于照亮龙模型的面光源尺寸所产生的效果；请将其柔和的外观与图 12.3 中点光源的光照进行比较。）

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__dragon-area-small.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 小圆盘])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__dragon-area-large.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 大圆盘])),
)
  ],
  caption: [图 12.15：由圆盘面光源照亮的龙模型。(a) 圆盘半径相对较小；阴影具有柔和的半影，但除此之外图像看起来与使用点光源时相似。(b) 使用大得多的圆盘时的效果：不仅半影变得大得多——例如大到几乎消除了尾巴的阴影——而且注意身体上的着色也更加平滑，由于光照来自更宽的方向范围，镜面高光变得不那么明显。#emph[（龙模型由斯坦福大学计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

#raw("DiffuseAreaLight") 类定义了一种面光源，其表面上每一点的发射都具有均匀的方向分布。

```
<<DiffuseAreaLight Definition>>=
class DiffuseAreaLight : public LightBase {
  public:
    <<DiffuseAreaLight Public Methods>>
  private:
    <<DiffuseAreaLight Private Members>>
    <<DiffuseAreaLight Private Methods>>
};
```

其构造函数（此处未收录）根据传入的参数设置以下成员变量。如果已为该形状关联了一个 #raw("alpha") 纹理以裁掉其表面的某些部分，这里会使用该纹理，使形状的这些部分不产生光照。#footnote[作为一种特殊情况，#raw("pbrt") 还（勉强）支持一种技巧：通过为光源指定值为零的 alpha 纹理来创建不可见的光源。虽然这不符合物理规律，但这类光源在艺术表现上可能很有用。在本书未收录的代码中，#raw("DiffuseAreaLight") 构造函数将它们标记为 #raw("LightType::DeltaPosition")，这使得即使光线永远无法与它们相交，光照积分例程也能正确地处理它们。]（回忆一下，alpha 遮罩在 7.1.1 节中介绍过。）发射性的 #raw("Shape") 的面积在后面的多个方法中都会用到，因此被缓存在一个成员变量中。

```
<<DiffuseAreaLight Private Members>>=
Shape shape;
FloatTexture alpha;
Float area;
```

若干参数用于指定 #raw("DiffuseAreaLight") 的发射。默认情况下，发射只发生在表面法线朝外的一侧。可以使用翻转法线的缩放变换，或场景描述文件中的 #raw("ReverseOrientation") 指令，使发射发生在表面的另一侧。若 #raw("twoSided") 为真，则光源从两侧发射。

随表面位置变化的发射可以用一个 #raw("Image") 来定义；如果向构造函数提供了该纹理，表面将具有由其颜色值定义的空间变化的发射。否则，空间均匀的发射光谱辐亮度由提供的 #raw("Lemit") 光谱给出。对于这两种指定发射的方式，#raw("scale") 中的额外缩放因子都会作用于返回的辐射亮度。

```
<<DiffuseAreaLight Private Members>>+=
bool twoSided;
const DenselySampledSpectrum *Lemit;
Float scale;
Image image;
const RGBColorSpace *imageColorSpace;
```

回忆 12.1 节，#raw("Light") 接口包含一个 #raw("L()") 方法，面光源必须实现该方法以提供其表面上指定点处的发射辐射亮度。例如，当一条光线恰好与发射表面相交时，就会调用该方法。#raw("DiffuseAreaLight") 的实现首先检查几种没有发射辐射亮度的情况，然后使用 #raw("Image")（如果提供了的话）计算发射，否则使用指定的常量辐射亮度。

```
<<DiffuseAreaLight Public Methods>>=
SampledSpectrum L(Point3f p, Normal3f n, Point2f uv, Vector3f w,
                  const SampledWavelengths &lambda) const {
    <<Check for zero emitted radiance from point on area light>>
    if (image) {
        <<Return DiffuseAreaLight emission using image>>
    } else
        return scale * Lemit->Sample(lambda);
}
```

有两种情况可以立即返回无发射辐射亮度：第一种是光源为单面发射且出射方向 $omega$ 背离表面法线；第二种是光源表面上的该点已被 alpha 纹理裁掉。

```
<<Check for zero emitted radiance from point on area light>>=
if (!twoSided && Dot(n, w) < 0)
    return SampledSpectrum(0.f);
if (AlphaMasked(Interaction(p, uv)))
    return SampledSpectrum(0.f);
```

#raw("AlphaMasked()") 方法对光源上的一个点执行随机 alpha 测试。

```
<<DiffuseAreaLight Private Methods>>=
bool AlphaMasked(const Interaction &intr) const {
    if (!alpha) return false;
    Float a = UniversalTextureEvaluator()(alpha, intr);
    if (a >= 1) return false;
    if (a <= 0) return true;
    return HashFloat(intr.p()) > a;
}
```

如果提供了 #raw("Image") 来指定发射，则通过查找一个 RGB 值并将其转换为所需的光谱采样来得到发射辐射亮度。注意，$v$ 坐标在传入 #raw("BilerpChannel()") 之前会被反转；这样，该参数化就与 10.4.2 节中描述的图像纹理坐标约定相匹配。（图 6.26 展示了一个使用图像定义发射的面光源的场景。）

```
<<Return DiffuseAreaLight emission using image>>=
RGB rgb;
uv[1] = 1 - uv[1];
for (int c = 0; c < 3; ++c)
    rgb[c] = image.BilerpChannel(uv, c);
RGBIlluminantSpectrum spec(*imageColorSpace, ClampZero(rgb));
return scale * spec.Sample(lambda);
```

为方便起见，我们将在 #raw("SurfaceInteraction") 类中添加一个方法，以便轻松计算被光线相交的表面点处的发射辐射亮度。

```
<<SurfaceInteraction Method Definitions>>+=
SampledSpectrum SurfaceInteraction::Le(Vector3f w,
        const SampledWavelengths &lambda) const {
    return areaLight ? areaLight.L(p(), n, uv, w, lambda)
                     : SampledSpectrum(0.f);
}
```

到目前为止，#raw("SampleLi()") 的所有方法都是确定性的：因为前面所有的光源模型都以位置或方向的狄拉克 δ 分布来定义，所以在任意点处光照只沿唯一的入射方向到达。面光源则不再如此，我们终于要用到均匀 2D 采样 #raw("u") 了。

```
<<DiffuseAreaLight Method Definitions>>=
pstd::optional<LightLiSample>
DiffuseAreaLight::SampleLi(LightSampleContext ctx, Point2f u,
         SampledWavelengths lambda, bool allowIncompletePDF) const {
    <<Sample point on shape for DiffuseAreaLight>>
    <<Check sampled point on shape against alpha texture, if present>>
    <<Return LightLiSample for sampled point on shape>>
}
```

#raw("Shape::Sample()") 的第二个变体接收一个接收点，返回形状上的一个点以及以接收点处立体角表示的 PDF，它与 #raw("Light") #raw("SampleLi()") 接口完全匹配。因此，该实现首先调用那个方法。

敏锐的读者会注意到，如果用图像来定义光源的发射，那么仅由形状负责采样可能并不理想。然而，扩展 #raw("Shape") 的采样接口，使其可选地接受对 #raw("Image") 或其他空间变化发射表示的引用，又会显得十分笨拙。#raw("pbrt") 对这个问题的解决方案是：只有 #raw("BilinearPatch") 形状允许指定一幅用于采样的图像。诚然，在场景描述中必须重复指定这一信息并不理想，但这足以解决使用图像的四边形发光体这一常见情况。

```
<<Sample point on shape for DiffuseAreaLight>>=
ShapeSampleContext shapeCtx(ctx.pi, ctx.n, ctx.ns, 0 /* time */);
pstd::optional<ShapeSample> ss = shape.Sample(shapeCtx, u);
if (!ss || ss->pdf == 0 || LengthSquared(ss->intr.p() - ctx.p()) == 0)
    return {};
ss->intr.mediumInterface = &mediumInterface;
```

如果采样点被 alpha 纹理遮蔽，则返回一个无效样本。

```
<<Check sampled point on shape against alpha texture, if present>>=
if (AlphaMasked(ss->intr))
    return {};
```

如果形状生成了有效样本，下一步就是计算该采样点处的发射辐射亮度。如果得到的是零值光谱，就返回一个未设置的样本值；这样调用代码便可以避免追踪一条不必要的阴影光线。

```
<<Return LightLiSample for sampled point on shape>>=
Vector3f wi = Normalize(ss->intr.p() - ctx.p());
SampledSpectrum Le = L(ss->intr.p(), ss->intr.n, ss->intr.uv, -wi, lambda);
if (!Le) return {};
return LightLiSample(Le, wi, ss->pdf, ss->intr);
```

从接收点对给定方向进行采样的概率密度函数也很容易处理，这同样得益于 #raw("Shape") 提供了相应的方法。

```
<<DiffuseAreaLight Method Definitions>>+=
Float DiffuseAreaLight::PDF_Li(LightSampleContext ctx, Vector3f wi,
                               bool allowIncompletePDF) const {
    ShapeSampleContext shapeCtx(ctx.pi, ctx.n, ctx.ns, 0 /* time */);
    return shape.PDF(shapeCtx, wi);
}
```

对于表面各处的发射辐射亮度均相同的面光源，其发射功率可以用闭式计算：由式 (4.1) 可知，它等于 $pi$ 乘以表面积，再乘以发射辐射亮度。如果为发射指定了图像，则会在一个此处未收录的代码片段中计算该图像的平均值。该计算忽略了任何 alpha 纹理的影响，并且实际上假定表面的 $(u , v)$ 参数化不存在畸变。如果这些条件不成立，$upright(Phi)$ 的值就会产生误差。

```
<<DiffuseAreaLight Method Definitions>>+=
SampledSpectrum DiffuseAreaLight::Phi(SampledWavelengths lambda) const {
    SampledSpectrum L(0.f);
    if (image) {
        <<Compute average light image emission>>
    } else
        L = Lemit->Sample(lambda) * scale;
    return Pi * (twoSided ? 2 : 1) * area * L;
}
```

== 12.5 无限面光源

另一种很有用的光源是位于无限远处、包围整个场景的面光源。可以把这种光源想象成一个巨大的球体，从各个方向向场景投射光线。无限面光源的一个重要用途是#emph[环境光照]：利用一幅记录环境中光照情况的图像来照亮合成物体，使它们看起来仿佛处于该环境中。图 12.16 对比了使用标准面光源照亮汽车模型，以及使用两幅模拟一天中不同时刻天空光照的环境贴图照亮该模型的效果。真实感的提升十分显著。

#figure(
  [
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__sportscar-light-comparisons-area.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 面光源])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__sportscar-light-comparisons-env-sunflowers.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 正午天光])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__sportscar-light-comparisons-env-fire.jpg", width: 100%)), align(center, text(size: 8pt)[(c) 日落])),
)
  ],
  caption: [图 12.16：汽车模型：(a) 使用若干面光源照明；(b) 使用环境贴图提供的正午天光照明；(c) 使用日落环境贴图照明。#emph[（模型由 Yasutoshi Mori 提供。）]],
  numbering: none,
  gap: 8pt,
)

#raw("pbrt") 提供了三种复杂程度逐步增加的无限面光源实现。第一种描述发射辐射亮度均匀的无限光源；第二种则使用一幅图像表示发射辐射亮度的方向分布；第三种增加了剔除图像中在参考点处被遮挡部分的能力，这可以显著提高采样效率。

=== 12.5.1 均匀无限光源

均匀无限光源相当容易实现；其中的一些细节将有助于理解后面介绍的各种无限光源变体。

```
<<UniformInfiniteLight Definition>>=
class UniformInfiniteLight : public LightBase {
  public:
    <<UniformInfiniteLight Public Methods>>
  private:
    <<UniformInfiniteLight Private Members>>
};
```

发射辐射亮度照常由一个光谱和一个独立的缩放因子指定。（用于初始化这些量的直接构造函数未收录在正文中。）

```
<<UniformInfiniteLight Private Members>>=
const DenselySampledSpectrum *Lemit;
Float scale;
```

包括 #raw("UniformInfiniteLight") 在内的所有无限光源都会存储一个场景包围球，用于计算总功率以及对离开光源的光线进行采样。

```
<<UniformInfiniteLight Private Members>>+=
Point3f sceneCenter;
Float sceneRadius;
```

无限光源必须实现以下 #raw("Le()") 方法，以返回给定光线对应的发射辐射亮度。由于 #raw("UniformInfiniteLight") 对所有光线都发射相同的量，因此其实现非常简单。

```
<<UniformInfiniteLight Method Definitions>>=
SampledSpectrum
UniformInfiniteLight::Le(const Ray &ray,
                         const SampledWavelengths &lambda) const {
    return scale * Lemit->Sample(lambda);
}
```

我们第一次在 #raw("SampleLi()") 方法中看到 #raw("allowIncompletePDF") 参数的用法。如果它是 #raw("true")，那么 #raw("UniformInfiniteLight") 会立即返回一个未设置的样本。（稍后介绍的 #raw("PDF_Li()") 方法则会对所有方向返回零概率密度。）要理解这样实现的原因，可以考虑直接光照积分

#align(center)[$ integral_(cal(S)^(2)) f (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) . $]

对于均匀无限光源，入射辐射亮度函数是一个常数与可见性项的乘积；该常数可以移到积分号外，得到

#align(center)[$ c integral_(cal(S)^(2)) f (upright(p) , omega_(upright(o)) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) . $]

光源没有理由参与这个积分的采样，因为 BSDF 采样能够很好地处理其余因子。此外，回顾第 2.2.3 节可知，当一种采样技术的效果远好于其他技术时，多重重要性采样（MIS）反而可能增大方差。这里正是这种情况，因此只要调用代码正在对 BSDF 进行采样并使用 MIS，这里就不应生成样本。（这是第 2.2.3 节所介绍的 MIS 补偿的一种应用。）

```
<<UniformInfiniteLight Method Definitions>>+=
pstd::optional<LightLiSample>
UniformInfiniteLight::SampleLi(LightSampleContext ctx, Point2f u,
        SampledWavelengths lambda, bool allowIncompletePDF) const {
    if (allowIncompletePDF) return {};
    <<Return uniform spherical sample for uniform infinite light>>
}
```

如果要执行采样，光源仍会生成一个样本，以便能够得到有效的蒙特卡洛估计。这个任务很简单——所有方向都以均匀概率采样。请注意，阴影光线的终点设置方式与 #raw("DistantLight") 相同：计算一个必定位于场景包围范围之外的点。

```
<<Return uniform spherical sample for uniform infinite light>>=
Vector3f wi = SampleUniformSphere(u);
Float pdf = UniformSpherePDF();
return LightLiSample(scale * Lemit->Sample(lambda), wi, pdf,
    Interaction(ctx.p() + wi * (2 * sceneRadius), &mediumInterface));
```

#raw("PDF_Li()") 方法必须考虑 #raw("allowIncompletePDF") 的值，使其返回的概率密度值与自身的采样方法保持一致。

```
<<UniformInfiniteLight Method Definitions>>+=
Float UniformInfiniteLight::PDF_Li(LightSampleContext ctx, Vector3f w,
                                   bool allowIncompletePDF) const {
    if (allowIncompletePDF) return 0;
    return UniformSpherePDF();
}
```

无限光源的总功率可以通过将所有方向上的入射辐射亮度积分与圆盘面积上的积分相乘来求得，其形式类似于 #raw("DistantLight::Phi()")。

```
<<UniformInfiniteLight Method Definitions>>+=
SampledSpectrum
UniformInfiniteLight::Phi(SampledWavelengths lambda) const {
    return 4 * Pi * Pi * Sqr(sceneRadius) * scale * Lemit->Sample(lambda);
}
```

=== 12.5.2 图像无限光源

#raw("ImageInfiniteLight") 是一种很有用的无限光源变体，它使用 #raw("Image") 定义发射辐射亮度的方向分布。给定一幅表示真实世界环境中入射辐射亮度分布的图像（有时称为#emph[环境贴图]），这种光源便可在相同的光照条件下渲染物体。这对于电影视觉特效等应用尤其有用，因为这类应用经常需要将渲染出的物体与实拍镜头合成。（有关从真实环境中采集此类光照数据的技术，请参见“延伸阅读”部分。）图 12.17 展示了图 12.16 中使用的图像辐射亮度贴图。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__env-midday-sunflowers.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 正午])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__env-sunset-fire.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 日落])),
)
  ],
  caption: [图 12.17：图 12.16 中用于照明的环境贴图。所有贴图均采用第 3.8.3 节介绍的八面体映射和球面等面积参数化。(a) 正午天空；(b) 日落天空。#emph[（正午环境贴图由 Sergej Majboroda 提供，日落环境贴图由 Greg Zaal 提供，二者均来自 Poly Haven。）]],
  numbering: none,
  gap: 8pt,
)

```
<<ImageInfiniteLight Definition>>=
class ImageInfiniteLight : public LightBase {
  public:
    <<ImageInfiniteLight Public Methods>>
  private:
    <<ImageInfiniteLight Private Methods>>
    <<ImageInfiniteLight Private Members>>
};
```

指定发射分布的图像应采用第 3.8.3 节定义的八面体方向等面积参数化。可以使用 #raw("LightBase::renderFromLight") 变换来调整环境贴图的朝向。

```
<<ImageInfiniteLight Private Members>>=
Image image;
const RGBColorSpace *imageColorSpace;
Float scale;
```

与 #raw("UniformInfiniteLight") 一样，#raw("ImageInfiniteLight") 也需要场景包围信息；这里同样由 #raw("Preprocess()") 方法（此处未收录在正文中）在所有场景几何体创建完成后存储场景的包围球。

```
<<ImageInfiniteLight Private Members>>+=
Point3f sceneCenter;
Float sceneRadius;
```

#raw("ImageInfiniteLight") 构造函数包含相当多的样板代码，我们在此略过。（例如，它会验证所提供的图像是否具有名为 “R”、“G” 和 “B” 的通道，若没有则报错。）其中有趣的部分汇总在下面的代码片段中。

```
<<ImageInfiniteLight constructor implementation>>=
<<Initialize sampling PDFs for image infinite area light>>
<<Initialize compensated PDF for image infinite area light>>
```

与 #raw("ImageInfiniteLight") 一起使用的图像映射通常在不同方向上存在显著变化：例如，考虑白天的天空环境映射，太阳所张的相对较少的方向比其余方向的亮度高出数千倍。因此，为 #raw("ImageInfiniteLight") 实现一种与光照分布相匹配的采样方法，与均匀采样方向相比，可以显著降低渲染图像中的方差。为此，构造函数会初始化一个与图像像素值成正比的 #raw("PiecewiseConstant2D") 分布。

```
<<Initialize sampling PDFs for image infinite area light>>=
Array2D<Float> d = image.GetSamplingDistribution();
Bounds2f domain = Bounds2f(Point2f(0, 0), Point2f(1, 1));
distribution = PiecewiseConstant2D(d, domain, alloc);
```

```
<<ImageInfiniteLight Private Members>>+=
PiecewiseConstant2D distribution;
```

第二个采样分布基于图像的阈值化版本计算，其中从每个像素的采样权重中减去平均像素值。这两个采样分布的用法将在稍后结合 #raw("SampleLi()") 方法的实现更详细地讨论。

```
<<Initialize compensated PDF for image infinite area light>>=
Float average = std::accumulate(d.begin(), d.end(), 0.) / d.size();
for (Float &v : d)
    v = std::max<Float>(v - average, 0);
compensatedDistribution = PiecewiseConstant2D(d, domain, alloc);
```

```
<<ImageInfiniteLight Private Members>>+=
PiecewiseConstant2D compensatedDistribution;
```

在介绍采样方法之前，我们先实现 #raw("Le()") 方法，这是 #raw("Light") 接口对无限光源的要求。在计算出所提供光线方向在图像坐标中的二维坐标后，它会转交给 #raw("ImageLe()") 方法处理。

```
<<ImageInfiniteLight Public Methods>>=
SampledSpectrum Le(const Ray &ray, const SampledWavelengths &lambda) const {
    Vector3f wLight = Normalize(renderFromLight.ApplyInverse(ray.d));
    Point2f uv = EqualAreaSphereToSquare(wLight);
    return ImageLe(uv, lambda);
}
```

#raw("ImageLe()") 返回图像中给定点的发射辐射亮度。

```
<<ImageInfiniteLight Private Methods>>=
SampledSpectrum ImageLe(Point2f uv,
                        const SampledWavelengths &lambda) const {
    RGB rgb;
    for (int c = 0; c < 3; ++c)
        rgb[c] = image.LookupNearestChannel(uv, c,
                                            WrapMode::OctahedralSphere);
    RGBIlluminantSpectrum spec(*imageColorSpace, ClampZero(rgb));
    return scale * spec.Sample(lambda);
}
```

根据光源的发射辐射亮度在参考点处采样一个入射方向，则需要做更多的工作。

```
<<ImageInfiniteLight Public Methods>>+=
pstd::optional<LightLiSample>
SampleLi(LightSampleContext ctx, Point2f u, SampledWavelengths lambda,
         bool allowIncompletePDF) const {
    <<Find
left-parenthesis u comma v right-parenthesis














 sample coordinates in infinite light texture>>
    <<Convert infinite light sample point to direction>>
    <<Compute PDF for sampled infinite light direction>>
    <<Return radiance value for infinite light direction>>
}
```

第一步是生成一个概率与图像像素值成正比的图像采样，这一任务由 #raw("PiecewiseConstant2D") 的 #raw("Sample()") 方法处理。如果 #raw("SampleLi()") 被调用时 #raw("allowIncompletePDF") 为 #raw("true")，则使用基于阈值化图像的第二个采样分布。这样做的动机与 #raw("UniformInfiniteLight::SampleLi()") 在该情况下完全不生成采样相同：此时，没有理由把采样花费在贡献相对较低的图像部分。更好的做法是让其他采样技术（例如 BSDF 采样）在这些方向真正对被积的完整函数很重要时才生成采样。这样，光源采样就被分配到图像中较亮的部分，在那里它们更有用。

```
<<Find left-parenthesis u comma v right-parenthesis sample coordinates in infinite light texture>>=
Float mapPDF = 0;
Point2f uv;
if (allowIncompletePDF)
    uv = compensatedDistribution.Sample(u, &mapPDF);
else
    uv = distribution.Sample(u, &mapPDF);
if (mapPDF == 0)
    return {};
```

将图像坐标转换为渲染空间方向 #raw("wi") 很简单。

```
<<Convert infinite light sample point to direction>>=
Vector3f wLight = EqualAreaSquareToSphere(uv);
Vector3f wi = renderFromLight(wLight);
```

#raw("PiecewiseConstant2D::Sample()") 返回的 PDF 是相对于图像的 $[0 , 1]^(2)$ 域的。要得到相对于方向的对应 PDF，必须应用从单位正方形到单位球面的变量替换因子 $1 / (4 pi)$。

```
<<Compute PDF for sampled infinite light direction>>=
Float pdf = mapPDF / (4 * Pi);
```

最后，与 #raw("DistantLight") 和 #raw("UniformInfiniteLight") 一样，阴影光线的第二个点通过沿 #raw("wi") 方向偏移足够远来求得，直到所得的点必定位于场景边界之外。

```
<<Return radiance value for infinite light direction>>=
return LightLiSample(ImageLe(uv, lambda), wi, pdf,
    Interaction(ctx.p() + wi * (2 * sceneRadius), &mediumInterface));
```

图 12.18 展示了对图像无限光源进行良好采样能减少多少误差。它比较了由图 12.17 的清晨天光环境映射照亮的一个龙模型的三幅图像。第一幅图像使用简单的均匀球面采样分布来选择入射光照方向，第二幅使用完整的基于图像的采样分布，第三幅使用补偿后的分布——所有图像均以每像素 32 个采样渲染。在采样数量相同且额外计算开销可忽略的情况下，两种重要性采样方法都给出了方差低得多的更好结果。

#figure(
  [
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__dragon-env-sample-uniform.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 均匀采样])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__dragon-env-sample-non-compensated.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 重要性采样])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__dragon-env-sample-compensated.jpg", width: 100%)), align(center, text(size: 8pt)[(c) 补偿重要性采样])),
)
  ],
  caption: [图 12.18：由清晨天光环境映射照亮的龙模型。所有图像均以每像素 32 个采样渲染。(a) 使用均匀采样分布渲染。(b) 采样按环境映射图像像素分布进行渲染。(c) 使用补偿后的分布渲染，跳过了图像中不重要的部分。所有图像的渲染时间基本相同，但 (b) 的 MSE 比 (a) 低 38000 多倍，(c) 又将 MSE 进一步降低了 1.52 倍。#emph[（龙模型由斯坦福大学计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

计算给定方向的 PDF 的大部分工作由 #raw("PiecewiseConstant2D") 分布完成。同样，它返回的 PDF 值要除以 $4 pi$，以考虑单位球面的面积。

```
<<ImageInfiniteLight Method Definitions>>=
Float ImageInfiniteLight::PDF_Li(LightSampleContext ctx, Vector3f w,
                                 bool allowIncompletePDF) const {
    Vector3f wLight = renderFromLight.ApplyInverse(w);
    Point2f uv = EqualAreaSphereToSquare(wLight);
    Float pdf = 0;
    if (allowIncompletePDF)
        pdf = compensatedDistribution.PDF(uv);
    else
        pdf = distribution.PDF(uv);
    return pdf / (4 * Pi);
}
```

#raw("ImageInfiniteLight::Phi()") 方法（此处未列出）通过对所有图像像素进行循环求和来对球面上的入射辐射亮度进行积分，然后乘以因子 $4 pi$ 以考虑单位球面的面积，再乘以半径为 #raw("sceneRadius") 的圆盘的面积。

=== 12.5.3 门户图像无限光源

#raw("ImageInfiniteLight") 提供了一种很方便的光源，不过该类实现的一个缺点是其采样例程没有考虑可见性。它生成的采样中，最终被遮挡的那些远不如那些确实将光照带到参考点的采样有用。虽然要完全考虑可见性必须付出光线追踪的代价，但在光源采样中哪怕只考虑部分可见性效应，也能显著降低误差。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__watercolor-noportal.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 无门户采样])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__watercolor-portal.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 门户采样])),
)
  ],
  caption: [图 12.19：#emph[水彩]场景由白天天空环境映射照亮。这是一个难以渲染的场景，因为直接光照计算只有在采样到穿过窗户的光线时才能找到光照。(a) 使用 #raw("ImageInfiniteLight") 并以每像素 16 个采样渲染时，误差很高，因为环境映射中包含明亮的太阳，但太阳并未照亮房间的所有部分。对于这些点，朝向太阳采样的众多采样中没有任何一个有贡献。(b) 使用 #raw("PortalImageInfiniteLight") 渲染时，在相同采样数量下结果好得多，因为光源能够只采样通过窗户可见的那部分环境映射。在此例中，MSE 降低了 2.82 倍。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

考虑图 12.19 所示的场景，其中所有光照都来自只能透过窗户看到的天光环境映射。场景的一部分被太阳直接照亮，但大部分并非如此。其他部分仍然被照亮，只是来自亮度低得多的蓝天区域。然而，由于太阳非常明亮，#raw("ImageInfiniteLight") 最终会朝它的方向取很多采样，而其中所有透过窗户看不到太阳的采样都会被浪费。在场景的这些区域中，光源采样偶尔会选择透过窗户可见的一部分天空，BSDF 采样也偶尔会找到一条通过窗户到达光源的路径，因此结果在期望意义上仍然是正确的，但可能需要大量采样才能获得高质量的结果。

#raw("PortalImageInfiniteLight") 旨在更有效地处理这种情况。给定用户指定的#emph[入口]，即环境贴图可能透过它可见的四边形区域，它会在每个着色点生成一个自定义采样分布，从而按照透过入口可见的环境贴图区域进行采样。如图 12.19(b) 所示，在样本数相同的情况下，这种方法可能比 #raw("ImageInfiniteLight") 的方法有效得多。

```
<<PortalImageInfiniteLight Definition>>=
class PortalImageInfiniteLight : public LightBase {
  public:
    <<PortalImageInfiniteLight Public Methods>>
  private:
    <<PortalImageInfiniteLight Private Methods>>
    <<PortalImageInfiniteLight Private Members>>
};
```

#figure(
  [
#image("/figures/Light_Sources__pha12f20.svg", width: 144.6pt)
  ],
  caption: [图 12.20：对于带有入口（盒子上的开口）的场景，我们可以为场景中的每个点找出所有穿过入口的方向。为了高效地采样照明，我们希望只对环境贴图中相应的可见区域（球面上的粗线段）进行采样。],
  numbering: none,
  gap: 8pt,
)

给定一个入口和场景中的一个点，从该点出发有一组方向会穿过入口。如果能找到环境贴图中对应的区域，那么我们的任务就是依据环境贴图的发射对该区域进行采样。图 12.20 展示了这一思路。采用等面积映射时，从给定点看到的环境贴图可见区域可能具有复杂的形状。图 12.21(a) 展示了这一问题，其中可视化了图 12.19 所示场景中两个点对应的可见区域。

#figure(
  [
#image("/figures/Light_Sources__pha12f21.svg", width: 323.5pt)
  ],
  caption: [图 12.21：透过入口看到的环境贴图可见区域的形状。这些图像展示了在图 12.19 的场景中，从地板上的一点和墙上某幅画上的一点透过窗口看到的环境贴图可见区域。(a) #raw("ImageInfiniteLight") 所用的等面积映射便于对整个环境贴图进行采样，但会导致透过入口可见的区域形状复杂。(b) 采用 #raw("PortalImageInfiniteLight") 的方向参数化后，可见区域始终是矩形，因此可以只对其中这一部分进行采样。#emph[（环境贴图由 Sergej Majboroda 提供，来自 Poly Haven。）]],
  numbering: none,
  gap: 8pt,
)

因此，#raw("PortalImageInfiniteLight") 采用了另一种方向参数化方式，使透过入口看到的可见区域始终为矩形。本节稍后将介绍这一性质如何实现高效采样。

#raw("PortalImageInfiniteLight") 所用的方向参数化基于一个坐标系，其中 $x$ 轴和 $y$ 轴与入口的边对齐。请注意，定义该坐标系时并不使用入口的位置，而只使用其各条边的方向。作为这一思路切实可行的初步迹象，可以考虑从场景中某一点指向入口四个角点的向量，并将它们变换到该坐标系中。应该不难看出，在这一坐标系中，指向入口相邻顶点的向量仅在 $x$ 或 $y$ 坐标值中的一个上有所不同，因此这四个方向在 $x y$ 中张成一个矩形区域。（如果这一点不清楚，值得停下来推导一下。）我们将具有这一性质的方向表示称为#emph[矩形化]表示。

在该坐标系中，向量的 $x y$ 分量仍会跨越 $(-∞ , ∞)$，因此如果要用图像表示环境贴图，就必须将它们映射到有限的二维域中。重要的是，该映射不能破坏入口各边的轴对齐性，并且必须保持矩形化性质。这一要求排除了多种方案，包括等距柱状映射和等面积映射。即便先对向量归一化，再取所得单位向量的 $x$ 和 $y$ 坐标，也不满足这一要求。

一种可行的映射基于角度 $alpha$ 和 $beta$，即向量的 $x$ 和 $y$ 坐标分别与 $z$ 轴形成的夹角，如图 12.22 所示。这些角度由下式给出：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ (alpha , beta) = (arctan frac(x, z) , arctan frac(y, z)) . $, text(size: 8.5pt)[( 12.1 )])

我们可以忽略在矩形化坐标系中 $z$ 分量为负的向量：它们背向入口，因此不会接收到任何照明。随后，$alpha$ 和 $beta$ 各自跨越 $[-pi / 2 , pi / 2]$ 的范围，并且二者可以很容易地映射到 $[0 , 1]^(2)$ 和 $(u , v)$ 图像坐标。图 12.21(b) 展示了重采样到这种参数化形式后的环境贴图，其中标出了场景中同样两个点对应的可见区域。

#figure(
  [
#image("/figures/Light_Sources__pha12f22.svg", width: 249.1pt)
  ],
  caption: [图 12.22：入口坐标系中的向量可以用一对角度 $(alpha , beta)$ 表示，它们分别度量 $x$ 或 $y$ 分量与 $z$ 轴之间的夹角。],
  numbering: none,
  gap: 8pt,
)

我们将从 #raw("PortalImageInfiniteLight") 的 #raw("ImageFromRender()") 方法开始实现它，该方法会把这种映射应用于渲染坐标系中的向量 #raw("wRender")。（本节稍后将介绍如何在 #raw("PortalImageInfiniteLight") 构造函数中初始化 #raw("portalFrame") 成员变量。）该方法使用 #raw("pstd::optional") 作为返回类型，以便在向量与入口共面或背向入口时返回无效结果。

```
<<PortalImageInfiniteLight Private Methods>>=
pstd::optional<Point2f> ImageFromRender(Vector3f wRender,
                                        Float *duv_dw = nullptr) const {
    Vector3f w = portalFrame.ToLocal(wRender);
    if (w.z <= 0) return {};
    <<Compute Jacobian determinant of mapping
normal d left-parenthesis u comma v right-parenthesis slash normal d omega





















 if needed>>
    Float alpha = std::atan2(w.x, w.z), beta = std::atan2(w.y, w.z);
    return Point2f(Clamp((alpha + Pi / 2) / Pi, 0, 1),
                   Clamp((beta + Pi / 2) / Pi, 0, 1));
}
```

我们会发现，将采样密度从图像的 $(u , v)$ 参数化转换到相对于单位球面上立体角的密度是很有用的。可以按照通常的做法求出相应的因子：计算基于式 (12.1) 的映射函数的雅可比行列式，然后将坐标重新缩放为 $[0 , 1]^(2)$ 中的图像坐标。用 $omega$ 表示时，结果是一个很简单的表达式：

#align(center)[$ frac(upright(d) (u , v), upright(d) omega) = pi^(2) frac((1 - omega_(x)^(2)) (1 - omega_(y)^(2)), omega_(z)) . $]

如果传给该方法的 #raw("duv_dw") 参数不是 #raw("nullptr")，则返回这一因子。

```
<<Compute Jacobian determinant of mapping normal d left-parenthesis u comma v right-parenthesis slash normal d omega if needed>>=
if (duv_dw)
    *duv_dw = Sqr(Pi) * (1 - Sqr(w.x)) * (1 - Sqr(w.y)) / w.z;
```

逆向变换可以通过反向推导得到。它在 #raw("RenderFromImage()") 中实现，并且还可以选择返回相同的变量变换因子。

```
<<PortalImageInfiniteLight Private Methods>>+=
Vector3f RenderFromImage(Point2f uv, Float *duv_dw = nullptr) const {
    Float alpha = -Pi / 2 + uv[0] * Pi, beta = -Pi / 2 + uv[1] * Pi;
    Float x = std::tan(alpha), y = std::tan(beta);
    Vector3f w = Normalize(Vector3f(x, y, 1));
    <<Compute Jacobian determinant of mapping
normal d left-parenthesis u comma v right-parenthesis slash normal d omega





















 if needed>>
    return portalFrame.FromLocal(w);
}
```

由于该映射是矩形化的，我们只需利用入口两个相对角点的坐标，就能找出从给定点看到的环境贴图可见区域在图像空间中的包围盒。出于与 #raw("ImageFromRender()") 相同的原因，该方法也会返回一个可选值。

```
<<PortalImageInfiniteLight Private Methods>>+=
pstd::optional<Bounds2f> ImageBounds(Point3f p) const {
    pstd::optional<Point2f> p0 = ImageFromRender(Normalize(portal[0] - p));
    pstd::optional<Point2f> p1 = ImageFromRender(Normalize(portal[2] - p));
    if (!p0 || !p1) return {};
    return Bounds2f(*p0, *p1);
}
```

#raw("PortalImageInfiniteLight") 构造函数的大部分内容都是根据传入的参数值直接初始化成员变量、检查所提供的图像是否具有 RGB 通道，诸如此类。这些内容均未在本文中列出。不过，我们将讨论在构造函数末尾运行的以下三个代码片段。

```
<<PortalImageInfiniteLight constructor conclusion>>=
<<Compute frame for portal coordinate system>>
<<Resample environment map into rectified image>>
<<Initialize sampling distribution for portal image infinite light>>
```

入口本身由四个顶点指定，这些顶点均以渲染坐标系表示。另有未在此处展示的代码负责检查它们是否描述了一个平面四边形。入口坐标系的 #raw("Frame") 可以利用入口两条相邻边向量的归一化形式，通过 #raw("Frame::FromXY()") 方法求得。

```
<<Compute frame for portal coordinate system>>=
Vector3f p01 = Normalize(portal[1] - portal[0]);
Vector3f p03 = Normalize(portal[3] - portal[0]);
portalFrame = Frame::FromXY(p03, p01);
```

```
<<PortalImageInfiniteLight Private Members>>=
pstd::array<Point3f, 4> portal;
Frame portalFrame;
```

构造函数还会以相同的分辨率将所提供的等面积图像重采样为矩形化表示。由于矩形化图像取决于入口的几何形状，因此在构造函数中接收等面积图像并对其重采样，要优于要求用户提供已经矩形化的图像。这样一来，用户只需在场景描述文件中修改入口的坐标，就可以轻松更改入口的规格。

```
<<Resample environment map into rectified image>>=
image = Image(PixelFormat::Float, equalAreaImage.Resolution(),
              {"R", "G", "B"}, equalAreaImage.Encoding(), alloc);
ParallelFor(0, image.Resolution().y, [&](int y) {
    for (int x = 0; x < image.Resolution().x; ++x) {
        <<Resample equalAreaImage to compute rectified image pixel
left-parenthesis x comma y right-parenthesis














>>
    }
});
```

```
<<PortalImageInfiniteLight Private Members>>+=
Image image;
```

在校正图像的每个像素处，实现首先计算对应的光源空间方向，并从等面积图像中查找双线性插值后的数值。不再进行其他滤波。更好的实现会在此处使用空间变化的滤波器，以确保不会因源图像采样不足而引入锯齿。

```
<<Resample equalAreaImage to compute rectified image pixel left-parenthesis x comma y right-parenthesis >>=
<<Find
left-parenthesis u comma v right-parenthesis














 coordinates in equal-area image for pixel>>
for (int c = 0; c < 3; ++c) {
    Float v = equalAreaImage.BilerpChannel(uvEqui, c,
                                           WrapMode::OctahedralSphere);
    image.SetChannel({x, y}, c, v);
}
```

可以通过确定校正图像中当前像素对应的方向向量，再找出该方向映射到的等面积图像坐标，来获得等面积图像中的图像坐标。

```
<<Find left-parenthesis u comma v right-parenthesis coordinates in equal-area image for pixel>>=
Point2f uv((x + 0.5f) / image.Resolution().x,
           (y + 0.5f) / image.Resolution().y);
Vector3f w = RenderFromImage(uv);
w = Normalize(renderFromLight.ApplyInverse(w));
Point2f uvEqui = EqualAreaSphereToSquare(w);
```

给定校正图像后，下一步是初始化一个 #raw("WindowedPiecewiseConstant2D") 数据结构实例，由它执行采样操作。（该结构在 A.5.6 节中定义。）顾名思义，它扩展了 #raw("PiecewiseConstant2D") 类的功能，允许调用者指定一个窗口来限制采样区域。

在图像采样分布的每个像素处纳入变量变换因子 $upright(d) (u , v) / upright(d) omega$ 是值得的。这样做会使图像样本对应的权重更加均匀，因为该因子几乎会与计算样本概率密度函数时出现的同一因子相抵消。（这种抵消并不精确，因为这里的因子是在每个像素的中心计算的，而概率密度函数中的因子是在样本的精确位置计算的。）

```
<<Initialize sampling distribution for portal image infinite light>>=
auto duv_dw = [&](Point2f p) {
    Float duv_dw;
    (void)RenderFromImage(p, &duv_dw);
    return duv_dw;
};
Array2D<Float> d = image.GetSamplingDistribution(duv_dw);
distribution = WindowedPiecewiseConstant2D(d, alloc);
```

```
<<PortalImageInfiniteLight Private Members>>+=
WindowedPiecewiseConstant2D distribution;
```

光源的总功率可以通过对透过入口可见的半球方向上的辐射亮度积分，再乘以入口面积来求得，因为所有到达场景的光都经过该入口。这里没有给出相应的 #raw("PortalImageInfiniteLight::Phi()") 方法，因为其本质只是遍历所有像素，应用变量变换因子以计入单位球面上的积分，然后将积分得到的辐射亮度乘以入口面积。

为了计算离开场景的光线的辐射亮度，首先计算图像中与该光线方向对应的 $(u , v)$ 坐标。如果这些坐标位于光线原点所对应入口的边界内，就返回与这些坐标对应的辐射亮度；否则返回值为零的光谱。（原则上，#raw("Le()") 方法只应对离开场景的光线调用，因此入口检查理应总是通过；但考虑到场景模型中的几何误差偶尔会导致光线逃出场景，这项检查仍然值得保留。这样一来，这些光线最终不会携带任何辐射亮度，也不会造成漏光。）

```
<<PortalImageInfiniteLight Method Definitions>>=
SampledSpectrum
PortalImageInfiniteLight::Le(const Ray &ray,
                             const SampledWavelengths &lambda) const {
    pstd::optional<Point2f> uv = ImageFromRender(Normalize(ray.d));
    pstd::optional<Bounds2f> b = ImageBounds(ray.o);
    if (!uv || !b || !Inside(*uv, *b))
        return SampledSpectrum(0.f);
    return ImageLookup(*uv, lambda);
}
```

#raw("ImageLookup()") 方法返回给定图像 $(u , v)$ 和波长处的辐射亮度。我们将这一功能封装为独立的方法，因为在光源实现的其余部分中会反复用到它。

```
<<PortalImageInfiniteLight Method Definitions>>+=
SampledSpectrum PortalImageInfiniteLight::ImageLookup(
        Point2f uv, const SampledWavelengths &lambda) const {
    RGB rgb;
    for (int c = 0; c < 3; ++c)
        rgb[c] = image.LookupNearestChannel(uv, c);
    RGBIlluminantSpectrum spec(*imageColorSpace, ClampZero(rgb));
    return scale * spec.Sample(lambda);
}
```

与前面一样，必须知道图像的色彩空间，才能将其 RGB 值转换为光谱。

```
<<PortalImageInfiniteLight Private Members>>+=
const RGBColorSpace *imageColorSpace;
Float scale;
```

#raw("SampleLi()") 能够充分利用校正图像表示与 #raw("WindowedPiecewiseConstant2D") 的能力：后者可以根据入口上辐射亮度的方向分布，从指定点采样一个穿过入口的方向。

```
<<PortalImageInfiniteLight Method Definitions>>+=
pstd::optional<LightLiSample>
PortalImageInfiniteLight::SampleLi(LightSampleContext ctx, Point2f u,
        SampledWavelengths lambda, bool allowIncompletePDF) const {
    <<Sample
left-parenthesis u comma v right-parenthesis














 in potentially visible region of light image>>
    <<Convert portal image sample point to direction and compute PDF>>
    <<Compute radiance for portal light sample and return LightLiSample>>
}
```

#raw("WindowedPiecewiseConstant2D") 的 #raw("Sample()") 方法接受一个 #raw("Bounds2f") 来指定采样区域。使用 #raw("ImageBounds()") 方法可以轻松提供该参数。它可能无法生成有效样本，例如当该点位于入口外侧或入口平面上时。在这种情况下，会返回一个未设置的样本。

```
<<Sample left-parenthesis u comma v right-parenthesis in potentially visible region of light image>>=
pstd::optional<Bounds2f> b = ImageBounds(ctx.p());
if (!b) return {};
Float mapPDF;
pstd::optional<Point2f> uv = distribution.Sample(u, *b, &mapPDF);
if (!uv) return {};
```

将图像 $(u , v)$ 坐标转换为方向后，该方法会计算相对于 #raw("ctx") 所表示参考点处立体角的采样概率密度函数。这只需应用 #raw("RenderFromImage()") 返回的变量变换因子。

```
<<Convert portal image sample point to direction and compute PDF>>=
Float duv_dw;
Vector3f wi = RenderFromImage(*uv, &duv_dw);
if (duv_dw == 0) return {};
Float pdf = mapPDF / duv_dw;
```

至此，其余部分都很简单：#raw("ImageLookup()") 提供采样方向上的辐射亮度，而阴影光线终点的求法与其他无限远光源相同。

```
<<Compute radiance for portal light sample and return LightLiSample>>=
SampledSpectrum L = ImageLookup(*uv, lambda);
Point3f pl = ctx.p() + 2 * sceneRadius * wi;
return LightLiSample(L, wi, pdf, Interaction(pl, &mediumInterface));
```

与其他无限远光源一样，场景包围球的半径会在调用这里未列出的 #raw("Preprocess()") 方法时存储。

```
<<PortalImageInfiniteLight Private Members>>+=
Float sceneRadius;
```

求指定方向的概率密度函数时，遵循与采样方法中计算概率密度函数相同的方式。

```
<<PortalImageInfiniteLight Method Definitions>>+=
Float PortalImageInfiniteLight::PDF_Li(LightSampleContext ctx, Vector3f w,
                                       bool allowIncompletePDF) const {
    <<Find image
left-parenthesis u comma v right-parenthesis














 coordinates corresponding to direction w>>
    <<Return PDF for sampling
left-parenthesis u comma v right-parenthesis














 from reference point>>
}
```

首先，#raw("ImageFromRender()") 给出指定方向在入口图像中的 $(u , v)$ 坐标。

```
<<Find image left-parenthesis u comma v right-parenthesis coordinates corresponding to direction w>>=
Float duv_dw;
pstd::optional<Point2f> uv = ImageFromRender(w, &duv_dw);
if (!uv || duv_dw == 0) return 0;
```

与其 #raw("Sample()") 方法一样，#raw("WindowedPiecewiseConstant2D::PDF()") 方法也接受一个二维包围盒来限定函数的作用范围。它返回的概率密度函数值相对于这些边界进行了归一化；如果给定点位于边界之外，则返回零。应用变量变换因子后，即可得到相对于立体角的最终概率密度函数。

```
<<Return PDF for sampling left-parenthesis u comma v right-parenthesis from reference point>>=
pstd::optional<Bounds2f> b = ImageBounds(ctx.p());
if (!b) return 0;
Float pdf = distribution.PDF(*uv, *b);
return pdf / duv_dw;
```

== 12.6 光源采样

由于辐射度量学中的线性假设，在包含多个光源的场景中，某一点处的照明可以通过累加各个光源的独立贡献来计算。然而，正如前面所见，仅有正确性并不总是足够——如果足够，我们就可以建议对 #raw("ImageInfiniteLight") 进行均匀采样，并在每个像素处采集数千个样本，直到误差充分减小为止。尤其是在包含数千个乃至更多独立光源的场景中，考虑所有光源会带来过高的性能开销。

幸运的是，这里同样可以应用随机采样。对于各项之和 $f_(i)$，其无偏估计量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ sum_(i)^(n) f_(i) ≈ frac(f_(j), p (j)) , $, text(size: 8.5pt)[( 12.2 )])

其中，对于任何满足 $f_(j)$ 非零且满足 $j ∼ p$ 的项，概率质量函数（PMF）为 $p (j) > 0$。这是积分蒙特卡洛估计量，即式（2.7）的离散对应形式。因此，我们可以将遍历场景中所有光源的求和替换为仅对其中一个或少数几个光源求和，并将各项贡献按所选光源采样概率的倒数加权。

图 12.23 是包含 8,878 个光源的场景渲染图。若干观察结果启发了接下来的一些光源采样算法。在场景中的任意给定点处，有些光源背向该点，有些则被遮挡。理想情况下，这些光源的采样概率应为零。此外，许多光源通常既远离给定点，功率又相对较低；这类光源被采样的概率应该较低。（例如，可以考虑嵌在机械装置中的黄色小灯。）当然，即使光源很小、很暗，对于靠近它的点而言仍然很重要。因此，最有效的光源采样概率会随场景中的位置、表面法线、BSDF 等因素而变化。

#figure(
  [
#image("/figures/Light_Sources__zero-day-frame35.jpg", width: 455.0pt)
  ],
  caption: [图 12.23：#emph[Zero Day] 场景，包含 8,878 个光源。在计算表面某一点处的反射辐射亮度时，考虑每个光源是不可行的，因此需要使用本节介绍的光源采样方法，才能高效渲染该场景。#emph[（场景由 Beeple 提供。）]],
  numbering: none,
  gap: 8pt,
)

#raw("LightSampler") 类定义了用于采样光源的 #raw("LightSampler") 接口。#footnote[诚然，我们对“采样光源”一词的使用有些一词多义：它既可以指在光源表面上采样一个点或朝光源采样一个方向，也可以指选择一个单独的光源。其具体含义应能根据上下文始终明确。] 该类定义在文件 #raw("base/lightsampler.h") 中。#raw("LightSampler") 的实现可以在 #raw("lightsamplers.h") 和 #raw("lightsamplers.cpp") 中找到。

```
<<LightSampler Definition>>=
class LightSampler :
    public TaggedPointer<UniformLightSampler, PowerLightSampler,
                         BVHLightSampler> {
  public:
    <<LightSampler Interface>>
};
```

关键的 #raw("LightSampler") 方法是 #raw("Sample()")，它接收一个均匀的一维样本，以及以 #raw("LightSampleContext") 形式提供的参考点信息。采样成功时，该方法返回一个 #raw("SampledLight")；否则，可选值将保持未设置状态，例如当光源采样器能够确定没有任何光源照亮给定点时，就会出现这种情况。

```
<<LightSampler Interface>>=
pstd::optional<SampledLight> Sample(const LightSampleContext &ctx,
                                    Float u) const;
```

#raw("SampledLight") 只是封装了一个光源，以及该光源被采样时的离散概率。

```
<<SampledLight Definition>>=
struct SampledLight {
    Light light;
    Float p = 0;
};
```

当光线碰巧击中光源时，为了计算 MIS 权重项，需要能够求得采样某个特定光源的概率质量函数值。这项工作由 #raw("PMF()") 方法的实现负责。

```
<<LightSampler Interface>>+=
Float PMF(const LightSampleContext &ctx, Light light) const;
```

各个 #raw("LightSampler") 还必须提供一些方法，用于在不依赖特定受照点的情况下采样光源并返回相应概率。这些方法对于双向路径追踪等从光源出发生成路径的光传输算法很有用。

```
<<LightSampler Interface>>+=
pstd::optional<SampledLight> Sample(Float u) const;
Float PMF(Light light) const;
```

=== 12.6.1 均匀光源采样

#raw("UniformLightSampler") 是最简单的一种光源采样器：它以均匀概率采样所有光源。在实践中，更复杂的采样算法通常有效得多，但这种方法易于实现，并为比较各种光源采样技术提供了有用的基准。

```
<<UniformLightSampler Definition>>=
class UniformLightSampler {
  public:
    <<UniformLightSampler Public Methods>>
  private:
    <<UniformLightSampler Private Members>>
};
```

与所有光源采样器一样，构造函数会接收一个包含场景中所有光源的数组；#raw("UniformLightSampler") 会将这些光源复制到一个成员变量中。

```
<<UniformLightSampler Public Methods>>=
UniformLightSampler(pstd::span<const Light> lights, Allocator alloc)
    : lights(lights.begin(), lights.end(), alloc) {}
```

```
<<UniformLightSampler Private Members>>=
pstd::vector<Light> lights;
```

由于光源采样概率不依赖于查找点，这里只给出不接收 #raw("LightSampleContext") 的 #raw("Sample()") 和 #raw("PMF()") 变体。接收上下文参数的这些方法版本只需调用相应的不接收上下文的版本。采样时，将提供的均匀样本乘以数组大小，并返回对应的光源。

```
<<UniformLightSampler Public Methods>>+=
pstd::optional<SampledLight> Sample(Float u) const {
    if (lights.empty()) return {};
    int lightIndex = std::min<int>(u * lights.size(), lights.size() - 1);
    return SampledLight{lights[lightIndex], 1.f / lights.size()};
}
```

在均匀采样概率下，PMF 的值始终等于光源数量的倒数。

```
<<UniformLightSampler Public Methods>>+=
Float PMF(Light light) const {
    if (lights.empty()) return 0;
    return 1.f / lights.size();
}
```

=== 12.6.2 按功率采样光源

#raw("PowerLightSampler") 根据每个光源的功率设置其采样概率。这样做通常比均匀采样效果更好，但采样概率缺乏空间变化，限制了它的有效性。（本节末尾将回到这一话题，并比较这两种技术。）

```
<<PowerLightSampler Definition>>=
class PowerLightSampler {
  public:
    <<PowerLightSampler Public Methods>>
  private:
    <<PowerLightSampler Private Members>>
};
```

它的构造函数同样会复制所提供的光源，但还会初始化一些额外的数据结构。

```
<<PowerLightSampler Method Definitions>>=
PowerLightSampler::PowerLightSampler(pstd::span<const Light> lights,
                                     Allocator alloc)
    : lights(lights.begin(), lights.end(), alloc), lightToIndex(alloc),
      aliasTable(alloc) {
    if (lights.empty()) return;
    <<Initialize lightToIndex hash table>>
    <<Compute lights’ power and initialize alias table>>
}
```

```
<<PowerLightSampler Private Members>>=
pstd::vector<Light> lights;
```

为了高效返回给定光源的 PMF 值，需要能够在 #raw("lights") 数组中找到一个给定光源的索引。因此，构造函数还会初始化一个哈希表，将 #raw("Light") 映射到索引。

```
<<Initialize lightToIndex hash table>>=
for (size_t i = 0; i < lights.size(); ++i)
    lightToIndex.Insert(lights[i], i);
```

```
<<PowerLightSampler Private Members>>+=
HashMap<Light, size_t> lightToIndex;
```

#raw("PowerLightSampler") 使用 #raw("AliasTable") 进行采样。这里使用每个光源的 #raw("Phi()") 方法所返回的发射功率作为权重来初始化它。请注意，如果光源的发射分布呈尖峰状（例如许多荧光灯就是如此），那么一旦漏掉某个尖峰，就有可能低估其功率。不过，我们在实践中并未发现这是一个问题。

```
<<Compute lights’ power and initialize alias table>>=
pstd::vector<Float> lightPower;
SampledWavelengths lambda = SampledWavelengths::SampleVisible(0.5f);
for (const auto &light : lights) {
    SampledSpectrum phi = SafeDiv(light.Phi(lambda), lambda.PDF());
    lightPower.push_back(phi.Average());
}
aliasTable = AliasTable(lightPower, alloc);
```

```
<<PowerLightSampler Private Members>>+=
AliasTable aliasTable;
```

有了别名表，采样就很容易了。

```
<<PowerLightSampler Public Methods>>=
pstd::optional<SampledLight> Sample(Float u) const {
    if (!aliasTable.size()) return {};
    Float pmf;
    int lightIndex = aliasTable.Sample(u, &pmf);
    return SampledLight{lights[lightIndex], pmf};
}
```

计算 PMF 时，先通过哈希表得到该光源在光源数组中的索引。随后，别名表为相应条目返回的 PMF 就是采样该光源的概率。

```
<<PowerLightSampler Public Methods>>+=
Float PMF(Light light) const {
    if (!aliasTable.size()) return 0;
    return aliasTable.PMF(lightToIndex[light]);
}
```

与 #raw("UniformLightSampler") 一样，接收 #raw("LightSampleContext") 的 #raw("Sample()") 和 #raw("PMF()") 方法只需调用相应的不接收该参数的方法。

根据功率采样光源通常效果很好。图 12.24 使用 #emph[Zero Day] 场景比较了这两种采样方法。对于这个场景，按功率采样时噪声明显减少，均方误差（MSE）改善了 12.4 倍。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__zero-day-uniform.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 均匀采样])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__zero-day-power.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 按功率采样])),
)
  ],
  caption: [图 12.24：在 #emph[Zero Day] 场景中按均匀方式与按发射功率采样光源。（a）使用均匀光源采样渲染。（b）按功率采样光源渲染。两幅图像均以每像素 16 个样本渲染，渲染时间几乎相同。对于这个场景，按功率采样光源使 MSE 降低了 12.4 倍。#emph[（场景由 Beeple 提供。）]],
  numbering: none,
  gap: 8pt,
)

尽管按功率采样通常效果良好，但它并非最优。与均匀采样一样，它没有考虑发射体的几何形状以及发射体与接收点之间的关系，因此受到限制。较暗的光源反而可能对场景的视觉效果贡献最大，尤其是当较亮的光源距离很远、大部分被遮挡或完全不可见时。

作为按功率采样所存在问题的极端示例，考虑一个发出少量辐射亮度的大型三角形光源。通过缩放该三角形来增大其总面积，可以使其发射功率变得任意大。然而，在场景中的任意一点看来，这个三角形最多只能张成一个半球，这限制了它对该点总入射辐射亮度的影响。按功率采样可能会将过多样本分配给这类光源。

=== 12.6.3 BVH 光源采样

根据着色点改变光源采样概率可以是一种有效的光源采样策略，但如果光源不止少数几个，就需要某种数据结构来避免在每个着色点都考虑所有光源。一种广泛使用的方法是在光源之上构建层次结构，并将多个光源的影响聚合到层次结构的较高层节点中。这种表示方式使得遍历层次结构以找出给定点附近的重要光源成为可能。

有了良好的光源层次结构，渲染包含数十万乃至数百万个光源的场景，其效率几乎可以与只包含一个光源的场景相当。本节将介绍 #raw("BVHLightSampler") 的实现，它将层次包围盒应用于这项任务。

==== 光源包围

在第 7.3 节中将层次包围盒（BVH）用作求交加速结构时，有必要屏蔽所存储的各种图元类型及其底层形状的细节，使 #raw("BVHAggregate") 不必显式了解其中每一种类型。在那里，我们使用图元在渲染空间中的包围盒来构建层次结构。尽管在某些情况下，利用特定形状的信息可以提高加速结构的质量（例如，如果加速结构知道那些细长的斜向三角形，其包围盒相对于三角形面积而言很大），但采用这种方法大大简化了 #raw("BVHAggregate") 的实现。

我们希望对 #raw("BVHLightSampler") 也能实现类似的解耦，尽管正确的抽象是什么并不那么明显。例如，我们可能想知道聚光灯只在一个特定锥体内发射光，这样采样器就不会为锥体之外的点选择它。类似地，我们可能想知道单侧面光源只照亮某个特定平面的一侧。对于所有类型的光源，知道它们的总功率会很有帮助，这样较亮的光源就可以被优先采样，而不是较暗的光源。当然，功率并不能说明全部问题，因为光源的空间范围及其与接收点的关系会影响该点可能接收到的功率大小。

#raw("LightBounds") 结构提供了 #raw("pbrt") 用于上述目的的抽象。它存储了多种值，使得能够表示各种类型光的发射分布。

```
<<LightBounds Definition>>=
class LightBounds {
public:
    <<LightBounds Public Methods>>
    <<LightBounds Public Members>>
};
```

显然，光源的空间边界及其发射功率将是有用的量，因此它们被包含在 #raw("LightBounds") 中。然而，这种表示排除了位于无穷远处的光源，例如 #raw("DistantLight") 和各种无限远光源。不过这一限制是可以接受的，因为无论如何，这类光源如何存储在 BVH 中本身也不明确。（因此 #raw("BVHLightSampler") 会单独处理这些类型的光。）

```
<<LightBounds Public Members>>=
Bounds3f bounds;
Float phi = 0;
```

如前所述，对光的方向性发射分布进行包围对于有效采样光源非常重要。这里使用的表示基于一个单位向量 $omega$，它指定发射体表面法线的主方向，以及两个指定其变化范围的角度。首先，$theta_(upright(o))$ 指定发射体表面法线相对于主法线方向 $omega$ 的最大偏转角。其次，$theta_(upright(e))$ 指定超出 $theta_(upright(o))$ 之后仍可能存在发射的角度范围（见图 12.25）。因此，与 $omega$ 的夹角不超过 $theta_(upright(o)) + theta_(upright(e))$ 的方向可能接收到来自该光的照射，而夹角更大的方向则肯定不会。

#figure(
  [
#image("/figures/Light_Sources__pha12f25.svg", width: 57.5pt)
  ],
  caption: [图 12.25：光潜在发射方向的规格说明。光源指定其表面法线分布的主方向 $omega$，以及两个角度 $theta_(upright(o))$ 和 $theta_(upright(e))$。第一个角度限制了表面法线相对于 $omega$ 的变化范围，第二个角度给出了超出该范围之后仍可能发射的额外角度。],
  numbering: none,
  gap: 8pt,
)

虽然这种表示看起来似乎过于专门针对发射形状，但它对 #raw("pbrt") 的所有（非无限远）光源类型都适用。例如，点光源可以用任意的平均法线 $omega$ 以及 $theta_(upright(o))$ 取值为 $pi$ 的角度来表示。聚光灯可以用它朝向的方向作为 $omega$，用其中心锥角作为 $theta_(upright(o))$，用其衰减区的角度宽度作为 $theta_(upright(e))$。

我们的实现存储这些角度的余弦值而非角度本身；这种表示使得在后续计算中可以避免求值多个三角函数的开销。

```
<<LightBounds Public Members>>+=
Vector3f w;
Float cosTheta_o, cosTheta_e;
```

光源发射边界的最后一部分是一个 #raw("twoSided") 标志，它指示是否应将方向 $omega$ 取反，以指定一个使用同一对角度的第二个锥体。

```
<<LightBounds Public Members>>+=
bool twoSided;
```

#raw("LightBounds") 构造函数接受相应的参数并初始化成员变量。其实现非常直白，因此这里不再列出。

```
<<LightBounds Public Methods>>=
LightBounds(const Bounds3f &b, Vector3f w, Float phi, Float cosTheta_o,
            Float cosTheta_e, bool twoSided);
```

为了将光源聚合成一个层次结构，我们需要能够找到包围两个指定 #raw("LightBounds") 对象的边界。这一能力由 #raw("Union()") 函数提供。

```
<<LightBounds Inline Methods>>=
LightBounds Union(const LightBounds &a, const LightBounds &b) {
    <<If one LightBounds has zero power, return the other>>
    <<Find average direction and updated angles for LightBounds>>
    <<Return final LightBounds union>>
}
```

值得首先检查一种简单情况：两个指定的 #raw("LightBounds") 中有一个功率为零。在这种情况下，可以立即返回另一个。

```
<<If one LightBounds has zero power, return the other>>=
if (a.phi == 0) return b;
if (b.phi == 0) return a;
```

否则，必须计算新的平均法线方向以及更新后的角度 $theta_(upright(o))$ 和 $theta_(upright(e))$。其中大部分工作由 #raw("DirectionCone") 的 #raw("Union()") 方法处理，该方法接受一对方向锥并返回一个包围二者的方向锥。新角度 $theta_(upright(o))$ 的余弦值则由该方向锥的扩展角的余弦给出。

$theta_(upright(e))$ 的值应为两个方向锥的 $theta_(upright(e))$ 值中的最大值。然而，由于 #raw("LightBounds") 存储的是角度的余弦值，且余弦函数在可能的 $theta$ 值范围 $[0 , pi]$ 内单调递减，因此我们取两个角度余弦中的最小值。

```
<<Find average direction and updated angles for LightBounds>>=
DirectionCone cone = Union(DirectionCone(a.w, a.cosTheta_o),
                           DirectionCone(b.w, b.cosTheta_o));
Float cosTheta_o = cone.cosTheta;
Float cosTheta_e = std::min(a.cosTheta_e, b.cosTheta_e);
```

#raw("LightBounds") 构造函数其余参数的值可以很容易地由提供的两个 #raw("LightBounds") 计算得出。

```
<<Return final LightBounds union>>=
return LightBounds(Union(a.bounds, b.bounds), cone.w, a.phi + b.phi,
                   cosTheta_o, cosTheta_e, a.twoSided | b.twoSided);
```

一个工具方法返回空间边界的质心；在构建光源 BVH 时这个值会很有用。

```
<<LightBounds Public Methods>>+=
Point3f Centroid() const { return (bounds.pMin + bounds.pMax) / 2; }
```

#raw("Importance()") 方法提供了关键的 #raw("LightBounds") 功能：它返回一个标量值，用于估计 #raw("LightBounds") 中所表示的一个或多个光源在给定点处的贡献。如果提供的法线是非退化的，则假定它是接收点处的表面法线。参与介质中的散射点则传入零值的 #raw("Normal3f")。

```
<<LightBounds Method Definitions>>=
Float LightBounds::Importance(Point3f p, Normal3f n) const {
    <<Return importance for light bounds at reference point>>
}
```

在给定 #raw("LightBounds") 的情况下估计到达某一点的光量时，需要做出若干假设。虽然可以利用诸如接收功率随与发射体距离的平方衰减、或表面上入射辐照度按朗伯定律变化等原理，但由于采用 #raw("LightBounds") 表示会丢失具体细节，一些近似是不可避免的。

```
<<Return importance for light bounds at reference point>>=
<<Compute clamped squared distance to reference point>>
<<Define cosine and sine clamped subtraction lambdas>>
<<Compute sine and cosine of angle to vector w,
theta Subscript normal w








>>
<<Compute
cosine theta Subscript normal b


















 for reference point>>
<<Compute
cosine theta prime
















 and test against
cosine theta Subscript normal e
















>>
<<Return final importance at reference point>>
```

即使计算接收功率衰减所需的平方距离也具有挑战性，如果 #raw("bounds") 不是退化的：应该计算到 #raw("bounds") 中哪个点的距离？从点 #raw("p") 到边界的最小距离似乎是一个安全的选择，但这意味着靠近边界的点距离非常小，而边界内部的点距离为零。这两种情况都会导致非常大的 $1 / r^(2)$ 因子，并且由于对这样的 #raw("LightBounds") 给予了过多偏好而可能产生很高的误差。此外，当某个点同时位于一个节点的两个子 #raw("LightBounds") 内部时，将无法在二者之间做出选择，因为每个的权重都是无穷大。

因此，我们的第一个权宜之计是计算从包围盒中心出发的距离，并进一步确保平方距离相对于包围盒对角线长度不会太小。这样，对于较大的包围盒（其对发射的实际空间分布存在相应的不确定性），距离平方倒数因子就不会变得过大。

```
<<Compute clamped squared distance to reference point>>=
Point3f pc = (bounds.pMin + bounds.pMax) / 2;
Float d2 = DistanceSquared(p, pc);
d2 = std::max(d2, Length(bounds.Diagonal()) / 2);
```

在接下来的计算中，我们需要生成形如 $cos (max (0 , theta_(upright(a)) - theta_(upright(b))))$ 和 $sin (max (0 , theta_(upright(a)) - theta_(upright(b))))$ 的一系列值。给定 $theta_(upright(a))$ 和 $theta_(upright(b))$ 的正弦和余弦，就可以在不求值任何三角函数的情况下完成。要理解其原理，先考虑余弦：$theta_(upright(a)) - theta_(upright(b)) < 0$ 意味着 $theta_(upright(a)) < theta_(upright(b))$，因此 $cos theta_(upright(a)) > cos theta_(upright(b))$。所以我们首先检查这种情况，若成立则返回 $cos 0 = 1$。否则剩下的是 $cos (theta_(upright(a)) - theta_(upright(b)))$，可以利用三角恒等式 $cos theta_(upright(a) cos theta_(upright(b) + sin theta_(upright(a) sin theta_(upright(b)))))$ 用两个角度的正弦和余弦来表示。正弦的情形可类似推导。

两个简单的 lambda 函数提供了这些功能。（正文中只包含余弦的那个，因为 #raw("sinSubClamped") 的形式与之类似。）

```
<<Define cosine and sine clamped subtraction lambdas>>=
auto cosSubClamped = [](Float sinTheta_a, Float cosTheta_a,
                        Float sinTheta_b, Float cosTheta_b) -> Float {
    if (cosTheta_a > cosTheta_b)
        return 1;
    return cosTheta_a * cosTheta_b + sinTheta_a * sinTheta_b;
};
```

重要性计算中涉及多个角度。除了指定方向性发射范围的 $theta_(upright(o))$ 和 $theta_(upright(e))$ 之外，我们首先计算 $theta_(upright(w))$ 的正弦和余弦，即主法线方向与从光源包围盒中心指向参考点的向量之间的夹角（图 12.26(a)）。

#figure(
  [
#image("/figures/Light_Sources__pha12f26.svg", width: 174.6pt)
  ],
  caption: [图 12.26：(a) $theta_(upright(w))$ 度量主法线方向 $omega$ 与从包围盒中心指向参考点的向量之间的夹角。(b) $theta_(upright(b))$ 是 #raw("LightBounds") 的包围盒 #raw("bounds") 相对于参考点所张的角度。],
  numbering: none,
  gap: 8pt,
)

```
<<Compute sine and cosine of angle to vector w, theta Subscript normal w >>=
Vector3f wi = Normalize(p - pc);
Float cosTheta_w = Dot(Vector3f(w), wi);
if (twoSided)
    cosTheta_w = std::abs(cosTheta_w);
Float sinTheta_w = SafeSqrt(1 - Sqr(cosTheta_w));
```

为了界定包围盒范围内各种角度的变化，我们还会用到包围盒相对于参考点所张的角度（见图 12.26(b)）。我们将这个角度记为 $theta_(upright(b))$。已有的 #raw("DirectionCone::BoundSubtendedDirections()") 函数负责计算其余弦，其正弦可直接得出。

```
<<Compute cosine theta Subscript normal b for reference point>>=
Float cosTheta_b = BoundSubtendedDirections(bounds, p).cosTheta;
Float sinTheta_b = SafeSqrt(1 - Sqr(cosTheta_b));
```

我们要用到的最后一个角度是发射器法线与指向参考点的向量之间的最小角度。我们将其记为 $theta'$，其值为

#align(center)[$ theta' = max (0 , theta_(upright(w)) - theta_(upright(o)) - theta_(upright(b))) ; $]

见图 12.27。与其他角度一样，我们只需要它的正弦和余弦，每次只需一次减法即可算出。

#figure(
  [
#image("/figures/Light_Sources__pha12f27.svg", width: 173.3pt)
  ],
  caption: [图 12.27：$theta'$ 是发射器与指向参考点的向量之间的最小角度。],
  numbering: none,
  gap: 8pt,
)

如果这个角度大于 $theta_(upright(e))$（或者在这里，如果其余弦小于 $cos theta_(upright(e))$），那么可以确定这些包围盒所代表的光源不会照亮参考点，可以立即返回重要性值 0。

```
<<Compute cosine theta prime and test against cosine theta Subscript normal e >>=
Float sinTheta_o = SafeSqrt(1 - Sqr(cosTheta_o));
Float cosTheta_x =
    cosSubClamped(sinTheta_w, cosTheta_w, sinTheta_o, cosTheta_o);
Float sinTheta_x =
    sinSubClamped(sinTheta_w, cosTheta_w, sinTheta_o, cosTheta_o);
Float cosThetap =
    cosSubClamped(sinTheta_x, cosTheta_x, sinTheta_b, cosTheta_b);
if (cosThetap <= cosTheta_e)
    return 0;
```

现在可以计算重要性值了。它从光源功率、考虑发射器处余弦的 $cos theta'$ 因子以及距离平方倒数三者的乘积开始。

```
<<Return final importance at reference point>>=
Float importance = phi * cosThetap / d2;
<<Account for
cosine theta Subscript normal i
















 in importance at surfaces>>
return importance;
```

在表面上，重要性还会考虑该处入射余弦因子的一个保守估计。我们有 #raw("wi")，即从参考点指向 #raw("LightBounds") 中心的单位向量，但希望基于整个包围盒上入射余弦的最大值来保守地设置重要性。与表面法线对应的最小角度由 $max (0 , theta_(upright(i)) - theta_(upright(b)))$ 给出（见图 12.28）。

#figure(
  [
#image("/figures/Light_Sources__pha12f28.svg", width: 177.8pt)
  ],
  caption: [图 12.28：可以通过从 $theta_(upright(i))$（表面法线与指向包围盒中心的向量之间的角度）中减去 $theta_(upright(b))$（包围盒相对于参考点 $upright(p)$ 所张的角度），得到一个对入射光照方向与表面法线之间角度给出下界的角度 $theta'_(upright(i))$。],
  numbering: none,
  gap: 8pt,
)

我们对这一计算的实现使用前面介绍的 #raw("cosSubClamped()") lambda 函数，利用两个相关角度的正弦和余弦直接计算角度 $theta'_(upright(i))$ 的余弦。

```
<<Account for cosine theta Subscript normal i in importance at surfaces>>=
if (n != Normal3f(0, 0, 0)) {
    Float cosTheta_i = AbsDot(wi, n);
    Float sinTheta_i = SafeSqrt(1 - Sqr(cosTheta_i));
    Float cosThetap_i = cosSubClamped(sinTheta_i, cosTheta_i,
                                      sinTheta_b, cosTheta_b);
    importance *= cosThetap_i;
}
```

==== 光源实现的边界

给定 #raw("LightBounds") 的定义，我们将在 #raw("Light") 接口中添加另一个方法，让光源返回其发射的边界。

```
<<Light Interface>>+=
pstd::optional<LightBounds> Bounds() const;
```

位于无穷远的光源返回一个未设置的 #raw("optional") 值。例如，下面是 #raw("ImageInfiniteLight") 对该方法的实现。其他无穷远光源和 #raw("DistantLight") 也照此办理。

```
<<ImageInfiniteLight Public Methods>>+=
pstd::optional<LightBounds> Bounds() const { return {}; }
```

#raw("PointLight") 的实现只有几行代码，与这种光源类型的简单性相称。空间边界由光源的渲染空间位置给出，总发射功率可以按照 #raw("PointLight::Phi()") 中的方法轻松计算。由于这种光源向所有方向发光，平均法线方向是任意的，$theta_(upright(o))$ 为 $pi$，对应于完整的方向球。

```
<<PointLight Method Definitions>>+=
pstd::optional<LightBounds> PointLight::Bounds() const {
    Point3f p = renderFromLight(Point3f(0, 0, 0));
    Float phi = 4 * Pi * scale * I->MaxValue();
    return LightBounds(Bounds3f(p, p), Vector3f(0, 0, 1), phi, std::cos(Pi),
                       std::cos(Pi / 2), false);
}
```

#raw("SpotLight") 的边界方法则更有意思一些：此时平均法线向量变得有意义了，这里将其设置为光源的方向。$theta_(upright(o))$ 范围被设置为光源内锥的角度宽度，$theta_(upright(e))$ 对应于其边缘衰减的宽度。虽然这种衰减与 #raw("LightBounds::Importance()") 方法中使用的余弦加权衰减并不完全一致，但对于这些用途来说已经足够接近了。

为这种光源计算 #raw("phi") 时有一个微妙之处：它的计算方式如同光源是一个各向同性的点光源，而不像 #raw("SpotLight::Phi()") 中的计算那样受聚光灯锥角的影响。要理解其中的原因，可以考虑两个辐射强度相同的聚光灯，一个锥角非常窄，一个锥角很宽，两者都照亮场景中的某个点。前者发射的总功率远小于后者，但对于位于两者锥体内部的点，两者应以相同的概率被采样——实际上，锥角已经在光源重要性函数中考虑了，因此不应包含在此处提供的 #raw("phi") 值中。

```
<<SpotLight Method Definitions>>+=
pstd::optional<LightBounds> SpotLight::Bounds() const {
    Point3f p = renderFromLight(Point3f(0, 0, 0));
    Vector3f w = Normalize(renderFromLight(Vector3f(0, 0, 1)));
    Float phi = scale * Iemit->MaxValue() * 4 * Pi;
    Float cosTheta_e = std::cos(std::acos(cosFalloffEnd) -
                                std::acos(cosFalloffStart));
    return LightBounds(Bounds3f(p, p), w, phi, cosFalloffStart,
                       cosTheta_e, false);
}
```

我们将跳过 #raw("ProjectionLight") 和 #raw("GoniometricLight") 的 #raw("Bounds()") 方法的实现，它们与前面的做法类似。

#raw("DiffuseAreaLight") 的 #raw("Bounds()") 实现与前几种不同。现在可以更好地体会 #raw("Shape::NormalBounds()") 方法的用处了：它返回的方向锥给出了平均法线方向 $omega$ 及其扩展角 $theta_(upright(o))$。对于面光源，$theta_(upright(e)) = pi / 2$，因为光照是在每个表面法线周围的整个半球内发射的。

```
<<DiffuseAreaLight Method Definitions>>+=
pstd::optional<LightBounds> DiffuseAreaLight::Bounds() const {
    <<Compute phi for diffuse area light bounds>>
DirectionCone nb = shape.NormalBounds();
    return LightBounds(shape.Bounds(), nb.w, phi, nb.cosTheta,
                       std::cos(Pi / 2), twoSided);
}
```

#raw("phi") 值是通过对光源面积积分求得的。对于使用 #raw("Image") 实现空间变化发射的光源，\<\<Compute average #raw("DiffuseAreaLight") image channel value\>\> 片段（此处未列出）会计算其平均值。由于 #raw("LightBounds") 已经考虑了发射器是单面还是双面，因此如果形状是双面的，切记不要将形状面积加倍；该因子已包含在重要性计算中。（这一微妙之处类似于 #raw("SpotLight") 的 #raw("phi") 值的情况。）图 12.29 展示了这一细节为何会产生影响。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__dragon-blp-twosided-bad.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 不正确的边界])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__dragon-blp-twosided-good.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 精确的边界])),
)
  ],
  caption: [图 12.29：带两个面光源的简单场景。右侧的四边形从两侧发光，而左侧的只从正面发光。(a) 如果 #raw("DiffuseAreaLight::Bounds()") 方法为双面光源的重要性额外乘以因子 2，那么它会收到比应得更多的样本。(b) 不含该因子时，光源重要性值更加准确，从而带来可见的误差降低。MSE 改善了 1.42 倍。],
  numbering: none,
  gap: 8pt,
)

```
<<Compute phi for diffuse area light bounds>>=
Float phi = 0;
if (image) {
    <<Compute average DiffuseAreaLight image channel value>>
} else
    phi = Lemit->MaxValue();
phi *= scale * area * Pi;
```

==== 光源的紧凑边界

#raw("LightBounds") 类占用 52 字节的存储空间。就场景中光源消耗的内存总量而言这不是问题，但它占用的缓存空间确实会影响性能。对于拥有数千个光源的场景，遍历光源 BVH 时会访问多个 #raw("LightBounds") 实例，因此最小化其存储需求可以改善缓存性能，进而提升整体性能。（在 GPU 上尤其如此，因为每个处理器上有许多线程并发运行，而每个线程通常会沿光源 BVH 中不同的路径遍历，从而访问不同的 #raw("LightBounds") 实例。）

因此，我们还实现了一个 #raw("CompactLightBounds") 类，它应用了多种技术来减少 #raw("LightBounds") 信息的存储需求。它仅使用 24 字节的存储空间。我们在 #raw("pbrt") 中同时使用这两个类：未压缩的 #raw("LightBounds") 便于光源从其 #raw("Bounds()") 方法中返回，也是构建光源 BVH 时的一种良好表示。#raw("CompactLightBounds") 仅用于光源 BVH 节点的内存表示，在这种情况下，最小化尺寸有利于提升性能。

```
<<CompactLightBounds Definition>>=
class CompactLightBounds {
public:
    <<CompactLightBounds Public Methods>>
private:
    <<CompactLightBounds Private Methods>>
    <<CompactLightBounds Private Members>>
};
```

它的构造函数接受一个 #raw("LightBounds") 实例和一个必须完全包围 #raw("LightBounds::bounds") 的包围盒 #raw("allb")。该包围盒用于计算量化后的包围盒顶点位置，以减少其存储需求。

```
<<CompactLightBounds Public Methods>>=
CompactLightBounds(const LightBounds &lb, const Bounds3f &allb)
    : w(Normalize(lb.w)), phi(lb.phi),
      qCosTheta_o(QuantizeCos(lb.cosTheta_o)),
      qCosTheta_e(QuantizeCos(lb.cosTheta_e)), twoSided(lb.twoSided) {
   <<Quantize bounding box into qb>>
}
```

3.8.3 节中的 #raw("OctahedralVector") 类用 4 字节存储一个单位向量，比 #raw("LightBounds") 中使用的 #raw("Vector3") 节省了 8 字节。然后，两个余弦值和 #raw("twoSided") 标志通过位域打包进另外 4 字节，又节省了 8 字节。我们没有改动 #raw("phi")，因为已实现的各种压缩对于 #raw("pbrt") 当前的需求来说已经足够了。

```
<<CompactLightBounds Private Members>>=
OctahedralVector w;
Float phi = 0;
struct {
    unsigned int qCosTheta_o: 15;
    unsigned int qCosTheta_e: 15;
    unsigned int twoSided: 1;
};
```

#raw("QuantizeCos()") 将传入的值（预期是某个角度的余弦值，因而介于 $-1$ 和 1 之间）映射为一个 15 位无符号整数。在将其重新映射到 $[0 , 1]$ 之后，乘以可表示的最大 15 位无符号整数 $2^(15) - 1 = 32,767$，即可得到一个覆盖有效范围的值。

注意在返回量化余弦值之前使用 #raw("pstd::floor()") 将其向下取整：这比四舍五入到最近的整数更可取，因为它确保任何量化误差都会使对应的角度略微增大，而不是减小。（减小角度可能导致错误地判定光源没有照亮某个实际上被照亮的点。）

```
<<CompactLightBounds Private Methods>>=
static unsigned int QuantizeCos(Float c) {
    return pstd::floor(32767.f * ((c + 1) / 2));
}
```

包围盒的角点也被量化了。每个角点的每个坐标占 16 位，全部存储在 #raw("qb") 成员变量中。这将包围盒的存储从之前的 24 字节降至 12 字节。这里的量化同样是保守的：在范围的下端向下取整，在上端向上取整。

```
<<Quantize bounding box into qb>>=
for (int c = 0; c < 3; ++c) {
    qb[0][c] = pstd::floor(QuantizeBounds(lb.bounds[0][c],
                                          allb.pMin[c], allb.pMax[c]));
    qb[1][c] = pstd::ceil(QuantizeBounds(lb.bounds[1][c],
                                         allb.pMin[c], allb.pMax[c]));
}
```

```
<<CompactLightBounds Private Members>>+=
uint16_t qb[2][3];
```

#raw("QuantizeBounds()") 将介于 #raw("min") 和 #raw("max") 之间的坐标值 #raw("c") 重新映射到 $[0 , 2^(16) - 1]$ 范围，即无符号 16 位整数所能存储的值的范围。

```
<<CompactLightBounds Private Methods>>+=
static Float QuantizeBounds(Float c, Float min, Float max) {
    if (min == max) return 0;
    return 65535.f * Clamp((c - min) / (max - min), 0, 1);
}
```

一些便捷方法用于获取各成员变量的值。对于两个量化余弦值，会执行 #raw("QuantizeCos()") 的逆运算。

```
<<CompactLightBounds Public Methods>>+=
bool TwoSided() const { return twoSided; }
Float CosTheta_o() const { return 2 * (qCosTheta_o / 32767.f) - 1; }
Float CosTheta_e() const { return 2 * (qCosTheta_e / 32767.f) - 1; }
```

#raw("Bounds()") 方法返回 #raw("CompactLightBounds") 的 #raw("Bounds3f")。必须向它传入与最初传给构造函数相同的 #raw("Bounds3f")，才能返回正确的结果。

```
<<CompactLightBounds Public Methods>>+=
Bounds3f Bounds(const Bounds3f &allb) const {
    return {Point3f(Lerp(qb[0][0] / 65535.f, allb.pMin.x, allb.pMax.x),
                    Lerp(qb[0][1] / 65535.f, allb.pMin.y, allb.pMax.y),
                    Lerp(qb[0][2] / 65535.f, allb.pMin.z, allb.pMax.z)),
            Point3f(Lerp(qb[1][0] / 65535.f, allb.pMin.x, allb.pMax.x),
                    Lerp(qb[1][1] / 65535.f, allb.pMin.y, allb.pMax.y),
                    Lerp(qb[1][2] / 65535.f, allb.pMin.z, allb.pMax.z))};
}
```

最后，#raw("CompactLightBounds()") 还提供了一个 #raw("Importance()") 方法。它的实现同样需要提供原始的 #raw("Bounds3f")，以便调用 #raw("Bounds()") 方法。在通过命名恰当的局部变量获得未量化的包围盒和余弦值之后，实现的其余部分可以复用 #raw("LightBounds::Importance()") 实现中所使用的相同代码片段。

```
<<CompactLightBounds Public Methods>>+=
Float Importance(Point3f p, Normal3f n, const Bounds3f &allb) const {
    Bounds3f bounds = Bounds(allb);
    Float cosTheta_o = CosTheta_o(), cosTheta_e = CosTheta_e();
    <<Return importance for light bounds at reference point>>
}
```

==== 光源层次包围盒

有了对光源进行包围的方法以及这些包围信息的紧凑表示之后，我们就可以着手实现 #raw("BVHLightSampler") 了。这个光源采样器是 #raw("pbrt") 中大多数积分器的默认选择。它不仅能在大量光源集合中高效采样，甚至在只有少量光源的简单场景中也能降低误差。图 12.30 和图 12.31 展示了两个例子。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__dragon-two-blps-power.jpg", width: 100%)), align(center, text(size: 8pt)[(a) PowerLightSampler])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__dragon-two-blps-bvh.jpg", width: 100%)), align(center, text(size: 8pt)[(b) BVHLightSampler])),
)
  ],
  caption: [图 12.30：包含两个光源的简单场景。（a）使用 #raw("PowerLightSampler") 以每像素 1 个样本渲染。（b）使用 #raw("BVHLightSampler") 以每像素 1 个样本渲染。即使光源数量很少，采用随空间变化的采样概率的采样器——因为它能以更高的概率选择附近的明亮光源——误差也明显更低。在此例中，MSE 降低了 2.72 倍。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__zero-day-power.jpg", width: 100%)), align(center, text(size: 8pt)[(a) PowerLightSampler])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Sources__zero-day-bvh.jpg", width: 100%)), align(center, text(size: 8pt)[(b) BVHLightSampler])),
)
  ],
  caption: [图 12.31：#emph[Zero Day] 场景，包含 8,878 个面光源。（a）使用 #raw("PowerLightSampler") 渲染。（b）使用 #raw("BVHLightSampler") 渲染。两幅图像均以每像素 16 个样本渲染。对于这种复杂度的场景，高效的光源采样算法至关重要。#raw("BVHLightSampler") 在渲染时间仅增加 5.8% 的情况下，将 MSE 改善了 2.37$×$。蒙特卡洛效率提升了 2.25 倍。#emph[（场景由 Beeple 提供。）]],
  numbering: none,
  gap: 8pt,
)

```
<<BVHLightSampler Definition>>=
class BVHLightSampler {
  public:
    <<BVHLightSampler Public Methods>>
  private:
    <<BVHLightSampler Private Methods>>
    <<BVHLightSampler Private Members>>
};
```

它的构造函数首先复制传入的光源数组，然后开始初始化 BVH 和其他数据结构。

```
<<BVHLightSampler Method Definitions>>=
BVHLightSampler::BVHLightSampler(pstd::span<const Light> lights,
                                 Allocator alloc)
    : lights(lights.begin(), lights.end(), alloc), infiniteLights(alloc),
      nodes(alloc), lightToBitTrail(alloc) {
    <<Initialize infiniteLights array and light BVH>>
}
```

```
<<BVHLightSampler Private Members>>=
pstd::vector<Light> lights;
```

由于 BVH 无法存储位于无穷远处的光源，第一步是将光源划分为可以存入 BVH 的和不能存入 BVH 的。这通过对所有传入光源的循环来处理，之后构建 BVH。

```
<<Initialize infiniteLights array and light BVH>>=
std::vector<std::pair<int, LightBounds>> bvhLights;
for (size_t i = 0; i < lights.size(); ++i) {
   <<Store
i






th light in either infiniteLights or bvhLights>>
}
if (!bvhLights.empty())
    buildBVH(bvhLights, 0, bvhLights.size(), 0, 0);
```

无法提供 #raw("LightBounds") 的光源会被加入 #raw("infiniteLights") 数组，并与存储在 BVH 中的光源相互独立地采样。只要发射功率非零，其余光源就会被加入 #raw("bvhLights") 数组，该数组在 BVH 构建过程中使用。在此过程中，#raw("allLightBounds") 中会维护一个 encompassing 所有 BVH 光源包围盒的包围盒；这个包围盒将被传给 #raw("CompactLightBounds")，用于量化各个光源的空间范围。

```
<<Store i th light in either infiniteLights or bvhLights>>=
Light light = lights[i];
pstd::optional<LightBounds> lightBounds = light.Bounds();
if (!lightBounds)
    infiniteLights.push_back(light);
else if (lightBounds->phi > 0) {
    bvhLights.push_back(std::make_pair(i, *lightBounds));
    allLightBounds = Union(allLightBounds, lightBounds->bounds);
}
```

```
<<BVHLightSampler Private Members>>+=
pstd::vector<Light> infiniteLights;
Bounds3f allLightBounds;
```

光源 BVH 用一个 #raw("LightBVHNode") 结构实例表示每个树节点，包括内部节点和叶节点。它总共占用 28 字节的存储空间，比 #raw("CompactLightBounds") 使用的 24 字节只多 4 字节，不过其声明指定了 32 字节对齐，确保在 CPU 上其中 2 个能恰好放入一个典型的 64 字节缓存行，而在 GPU 上其中 4 个能放入一个 128 字节的缓存行。

```
<<LightBVHNode Definition>>=
struct alignas (32) LightBVHNode {
    <<LightBVHNode Public Methods>>
    <<LightBVHNode Public Members>>
};
```

自然地，每个 #raw("LightBVHNode") 存储单个光源或一组光源的 #raw("CompactLightBounds")。与 #raw("BVHAggregate") 的 BVH 类似，光源 BVH 在内存中的布局使得每个内部节点的第一个子节点紧跟在它之后。因此，只需在 #raw("LightBVHNode") 中存储第二个子节点位置的信息。#raw("BVHLightSampler") 将所有节点存储在一个连续数组中，所以一个索引就足够了，无需完整的指针。

```
<<LightBVHNode Public Members>>=
CompactLightBounds lightBounds;
struct {
    unsigned int childOrLightIndex:31;
    unsigned int isLeaf:1;
};
```

```
<<BVHLightSampler Private Members>>+=
pstd::vector<LightBVHNode> nodes;
```

两个对象创建方法返回指定类型的 #raw("LightBVHNode")。

```
<<LightBVHNode Public Methods>>=
static LightBVHNode MakeLeaf(unsigned int lightIndex,
                             const CompactLightBounds &cb) {
    return LightBVHNode{cb, {lightIndex, 1}};
}
```

```
<<LightBVHNode Public Methods>>+=
static LightBVHNode MakeInterior(unsigned int child1Index,
                                 const CompactLightBounds &cb) {
    return LightBVHNode{cb, {child1Index, 0}};
}
```

#raw("buildBVH()") 方法通过递归划分光源来构建 BVH，直到只剩单个光源，此时构建一个叶节点。它的实现 closely 遵循 #raw("BVHAggregate::buildRecursive()") 方法中实现的方案：沿每个维度，根据光源包围的中心点将光源包围信息分配到固定数量的桶中。接着，对在每个桶边界处划分光源的代价模型进行求值。选择代价最小的划分，将光源分成两个集合，每个集合传给 #raw("buildBVH()") 的一次递归调用。

由于这两个方法非常相似，这里我们只给出 #raw("BVHLightSampler") 有实质性差异的代码片段——即节点初始化方式以及用于评估候选划分的代价模型。

```
<<BVHLightSampler Private Methods>>=
std::pair<int, LightBounds> buildBVH(
    std::vector<std::pair<int, LightBounds>> &bvhLights, int start, int end,
    uint32_t bitTrail, int depth);
```

当以对应单个光源的范围调用该方法时，会初始化一个叶节点并终止递归。使用所有光源包围信息的包围盒创建一个 #raw("CompactLightBounds") 来初始化其量化包围盒坐标，然后即可将 BVH 树节点加入 #raw("nodes") 数组。

```
<<Initialize leaf node if only a single light remains>>=
if (end - start == 1) {
    int nodeIndex = nodes.size();
    CompactLightBounds cb(bvhLights[start].second, allLightBounds);
    int lightIndex = bvhLights[start].first;
    nodes.push_back(LightBVHNode::MakeLeaf(lightIndex, cb));
    lightToBitTrail.Insert(lights[lightIndex], bitTrail);
    return {nodeIndex, bvhLights[start].second};
}
```

为了实现 #raw("PMF()") 方法，需要针对给定光源沿着 BVH 从根节点一直走到叶节点。我们使用#emph[位路径]来编码这些路径：位路径是一些整数，其中每一位表示在树的每一层应访问两个子节点中的哪一个，才能到达该光源的叶节点。最低位表示经过根节点后应访问哪个子节点，依此类推。这些值在构建 BVH 时计算，并存储在一个以 #raw("Light") 为键的哈希表中。

```
<<BVHLightSampler Private Members>>+=
HashMap<Light, uint32_t> lightToBitTrail;
```

当需要考虑多个光源时，对于每个划分候选，都会调用 #raw("EvaluateCost()") 方法来评估两个 #raw("LightBounds") 的代价模型。除了要为其计算代价的 #raw("LightBounds") 之外，它还接受传入当前 #raw("buildBVH()") 调用的所有光源的包围盒，以及执行划分的维度。

```
<<BVHLightSampler Private Methods>>+=
Float EvaluateCost(const LightBounds &b, const Bounds3f &bounds,
                   int dim) const {
    <<Evaluate direction bounds measure for LightBounds>>
    <<Return complete cost estimate for LightBounds>>
}
```

#figure(
  [
#image("/figures/Light_Sources__pha12f32.svg", width: 108.8pt)
  ],
  caption: [图 12.32：方向边界度量通过对中心锥在 $theta_(upright(o))$ 以内的立体角进行积分来求得，然后对额外的 $theta_(upright(e))$ 角度施加余弦加权。],
  numbering: none,
  gap: 8pt,
)

主表面法线方向以及存储在 #raw("LightBounds") 中的角度 $theta_(upright(o))$ 和 $theta_(upright(e))$ 值得纳入光源 BVH 的代价函数。这样做可以促使图元被划分为朝不同方向发光的组，从而有助于剔除不会照亮给定受光点的一组光源。为了计算这些代价，#raw("pbrt") 使用方向边界所张立体角的加权度量。中心锥在 $theta_(upright(o))$ 以内的所有方向权重均为 1，而直到 $theta_(upright(e))$ 的其余方向则按照前面的重要性计算方式采用余弦加权。（见图 12.32。）对相关方向积分即可得到方向边界度量，

#align(center)[$ M_(upright(Omega)) = 2 pi (integral_(0)^(theta_(upright(o))) sin theta' upright(d) theta' + integral_(theta_(upright(o)))^(min (theta_(upright(o)) + theta_(upright(e)) , pi)) cos (theta' - theta_(upright(o))) sin theta' upright(d) theta') . $]

第一项的积分结果为 $1 - cos theta_(upright(o))$，第二项具有简单的解析形式，并在下面 #raw("M_omega") 初始化器的第二项中求值。

```
<<Evaluate direction bounds measure for LightBounds>>=
Float theta_o = std::acos(b.cosTheta_o), theta_e = std::acos(b.cosTheta_e);
Float theta_w = std::min(theta_o + theta_e, Pi);
Float sinTheta_o = SafeSqrt(1 - Sqr(b.cosTheta_o));
Float M_omega = 2 * Pi * (1 - b.cosTheta_o) +
    Pi / 2 * (2 * theta_w * sinTheta_o - std::cos(theta_o - 2 * theta_w) -
              2 * theta_o * sinTheta_o + b.cosTheta_o);
```

完整的代价估计还包含另外三个因素：

- 功率估计值 #raw("phi")：一般而言，#raw("LightBounds") 中光源的功率越高，就越有必要尽量缩小空间边界和方向边界等因素。

- 一个正则化因子 #raw("Kr")，用于抑制细长的包围盒。

- #raw("LightBounds") 的包围盒表面积。



在代价度量中使用表面积这一点值得注意：对于 #raw("BVHAggregate")，表面积启发式方法以几何概率为基础，因为凸物体的表面积与随机光线与其相交的概率成正比。而在这里并没有追踪任何光线。可以说，在这种情况下，尽量减小边界的体积是更合适的做法。但在实践中，表面积似乎更为有效——原因之一是，它会惩罚在两个维度上跨度很大、而在第三个维度上跨度很小或为零的包围盒。这类包围盒并不理想，因为它们可能张成很大的立体角，从而给重要性估计带来更多不确定性。

```
<<Return complete cost estimate for LightBounds>>=
Float Kr = MaxComponentValue(bounds.Diagonal()) / bounds.Diagonal()[dim];
return b.phi * M_omega * Kr * b.bounds.SurfaceArea();
```

完成光源划分后，两个代码片段负责递归初始化子节点，随后初始化内部节点。第一步是在 #raw("nodes") 数组中为内部节点取得一个位置；必须在初始化子节点之前占用这个位置，以确保第一个子节点在数组中紧跟在该内部节点之后。随后通过两次递归调用 #raw("buildBVH()") 来初始化两个子节点。这里主要需要注意的是维护向下传入每次调用的 #raw("bitTrail") 值。对于第一个子节点，相应的位应置为零。#raw("bitTrail") 在首次调用 #raw("buildBVH()") 时被初始化为零，因此它已经具有该值，无须额外处理。对于第二次调用，则将当前树深度对应的位置为 1。

```
<<Allocate interior LightBVHNode and recursively initialize children>>=
int nodeIndex = nodes.size();
nodes.push_back(LightBVHNode());
std::pair<int, LightBounds> child0 =
    buildBVH(bvhLights, start, mid, bitTrail, depth + 1);
std::pair<int, LightBounds> child1 =
    buildBVH(bvhLights, mid, end, bitTrail | (1u << depth), depth + 1);
```

子节点初始化完成后即可初始化内部节点。其光源边界由两个子节点的边界并集给出，因此可以先初始化 #raw("CompactLightBounds")，再初始化 #raw("LightBVHNode") 本身。

```
<<Initialize interior node and return node index and bounds>>=
LightBounds lb = Union(child0.second, child1.second);
CompactLightBounds cb(lb, allLightBounds);
nodes[nodeIndex] = LightBVHNode::MakeInterior(child1.first, cb);
return {nodeIndex, lb};
```

有了 BVH，现在就可以实现 #raw("Sample()") 方法：给定 #raw("LightSampleContext") 中的参考点，对光源进行采样。

```
<<BVHLightSampler Public Methods>>=
pstd::optional<SampledLight>
Sample(const LightSampleContext &ctx, Float u) const {
    <<Compute infinite light sampling probability pInfinite>>
    if (u < pInfinite) {
        <<Sample infinite lights with uniform probability>>
    } else {
        <<Traverse light BVH to sample light>>
    }
}
```

首先要决定是采样无限光源，还是使用光源 BVH 选择非无限光源。#raw("BVHLightSampler") 为采样每个无限光源和采样 BVH 分配相等的概率，因此可以直接得出采样无限光源的概率。

```
<<Compute infinite light sampling probability pInfinite>>=
Float pInfinite = Float(infiniteLights.size()) /
    Float(infiniteLights.size() + (nodes.empty() ? 0 : 1));
```

如果要采样无限光源，就重新缩放随机样本 #raw("u")，生成一个新的均匀随机样本，并用它在 #raw("infiniteLights") 数组中建立索引。

```
<<Sample infinite lights with uniform probability>>=
u /= pInfinite;
int index = std::min<int>(u * infiniteLights.size(),
                          infiniteLights.size() - 1);
Float pmf = pInfinite / infiniteLights.size();
return SampledLight{infiniteLights[index], pmf};
```

否则，通过遍历 BVH 来采样光源。在每个内部节点，根据 #raw("LightBounds") 针对参考点返回的重要性值，计算采样两个子节点各自的概率。然后按照这些概率随机选择一个子节点。最终，选择某个叶节点的概率等于从根节点到该叶节点路径上各概率的乘积（见图 12.33）。采用这种遍历方案，无须像 #raw("BVHAggregate") 那样维护待处理节点的栈——只需沿着树从根节点到叶节点走一条路径。

#figure(
  [
#image("/figures/Light_Sources__pha12f33.png", width: 455.0pt)
  ],
  caption: [图 12.33：采样光源 BVH。在树的每个非叶节点处，我们计算采样各子节点的离散概率 $p_(i)$ 和 $1 - p_(i)$，然后据此随机选择一个子节点。采样每个叶节点的概率，是从树根到该叶节点路径上各概率的乘积。图中突出显示了被访问的节点，以及采样三角形光源所对应的概率。],
  numbering: none,
  gap: 8pt,
)

```
<<Traverse light BVH to sample light>>=
if (nodes.empty())
    return {};
<<Declare common variables for light BVH traversal>>
while (true) {
    <<Process light BVH node for light sampling>>
}
```

在下面遍历 BVH 的过程中，有几个值会很有用。其中包括均匀样本 #raw("u")，它会被重新映射为 $[0 , 1)$ 中新的均匀随机样本。#raw("pmf") 初始值为采样 BVH 的概率；此后每当随机采样树的一个子节点，就将它乘以该采样选择的离散概率，因此最终它会保存采样该光源的完整概率。

```
<<Declare common variables for light BVH traversal>>=
Point3f p = ctx.p();
Normal3f n = ctx.ns;
u = std::min<Float>((u - pInfinite) / (1 - pInfinite), OneMinusEpsilon);
int nodeIndex = 0;
Float pmf = 1 - pInfinite;
```

在每个内部节点处，都会随机采样一个子节点。到达叶节点后，就得到了所采样的光源。

```
<<Process light BVH node for light sampling>>=
LightBVHNode node = nodes[nodeIndex];
if (!node.isLeaf) {
    <<Compute light BVH child node importances>>
    <<Randomly sample light BVH child node>>
} else {
    <<Confirm light has nonzero importance before returning light sample>>
}
```

在内部节点处的第一步，是计算两个子节点的重要性值。它们可能都为 0，这表示两个子节点都不会照亮参考点。我们最终可能遇到这种情况或许令人意外：既然如此，为什么一开始会选择访问这个节点呢？这种情况是光源边界精度沿树向下逐渐提高的自然结果；随着精度提高，光源边界能够更好地区分各自子树会照亮和不会照亮的区域。

```
<<Compute light BVH child node importances>>=
const LightBVHNode *children[2] = {&nodes[nodeIndex + 1],
                                   &nodes[node.childOrLightIndex] };
Float ci[2] = { children[0]->lightBounds.Importance(p, n, allLightBounds),
                children[1]->lightBounds.Importance(p, n, allLightBounds)};
if (ci[0] == 0 && ci[1] == 0)
    return {};
```

只要至少有一个重要性值非零，#raw("SampleDiscrete()") 就会负责选择一个子节点。它返回的采样 PMF 会乘入不断累积的 #raw("pmf") 乘积中。我们还利用它将样本 #raw("u") 重新映射为 $[0 , 1)$ 中新的均匀样本，从而可以在后续循环迭代中复用 #raw("u") 变量。

```
<<Randomly sample light BVH child node>>=
Float nodePMF;
int child = SampleDiscrete(ci, u, &nodePMF, &u);
pmf *= nodePMF;
nodeIndex = (child == 0) ? (nodeIndex + 1) : node.childOrLightIndex;
```

到达叶节点时，我们就找到了一个光源。但只有当该光源的重要性值非零时才应返回它：如果重要性为零，那么不返回任何光源比返回一个光源更好，否则调用者还得做额外的工作去采样它，最后才发现它没有任何贡献。大多数情况下，在遍历 BVH 时对节点采样，我们就已经确定该节点的光源包围盒具有非零的重要性值。因此，只有当 BVH 仅含单个节点且其中只存储了一个光源时，才需要在这里执行这一测试。

```
<<Confirm light has nonzero importance before returning light sample>>=
if (nodeIndex > 0 ||
    node.lightBounds.Importance(p, n, allLightBounds) > 0)
    return SampledLight{lights[node.childOrLightIndex], pmf};
return {};
```

计算采样指定光源的 PMF 所需的一系列计算与采样方法类似：如果该光源是无限远光源，则返回无限远光源的采样概率；否则遍历 BVH 来计算该光源的采样概率。在这种情况下，BVH 遍历不是随机的，而是由给定光源的位轨迹（bit trail）决定的，该轨迹编码了通往存储该光源的叶节点的路径。

```
<<BVHLightSampler Public Methods>>+=
Float PMF(const LightSampleContext &ctx, Light light) const {
    <<Handle infinite light PMF computation>>
    <<Initialize local variables for BVH traversal for PMF computation>>
    <<Compute light’s PMF by walking down tree nodes to the light>>
}
```

如果给定的光源不在位轨迹哈希表中，那么它没有存储在 BVH 中，因此必然是无限远光源。采样它的概率是无限远光源总数分之一，若存在光源 BVH 则再加上一。

```
<<Handle infinite light PMF computation>>=
if (!lightToBitTrail.HasKey(light))
    return 1.f / (infiniteLights.size() + (nodes.empty() ? 0 : 1));
```

在遍历树的过程中，有一些值会很有用，包括指向正确叶节点的位轨迹、到目前为止所走路径的 PMF，以及当前正在访问的节点的索引——这里从根节点开始。

```
<<Initialize local variables for BVH traversal for PMF computation>>=
uint32_t bitTrail = lightToBitTrail[light];
Point3f p = ctx.p();
Normal3f n = ctx.ns;
<<Compute infinite light sampling probability pInfinite>>
Float pmf = 1 - pInfinite;
int nodeIndex = 0;
```

对于存储在 BVH 中的光源，其采样概率同样计算为通往其叶节点的路径上每一步采样子节点的离散概率的乘积。

```
<<Compute light’s PMF by walking down tree nodes to the light>>=
while (true) {
    const LightBVHNode *node = &nodes[nodeIndex];
    if (node->isLeaf)
        return pmf;
    <<Compute child importances and update PMF for current node>>
    <<Use bitTrail to find next node index and update its value>>
}
```

#raw("bitTrail") 的最低位编码了在通往光源叶节点的路径上访问该节点两个子节点中的哪一个。据此，可以根据两个子节点的重要性值计算出采样该节点的概率。

```
<<Compute child importances and update PMF for current node>>=
const LightBVHNode *child0 = &nodes[nodeIndex + 1];
const LightBVHNode *child1 = &nodes[node->childOrLightIndex];
Float ci[2] = { child0->lightBounds.Importance(p, n, allLightBounds),
                child1->lightBounds.Importance(p, n, allLightBounds) };
pmf *= ci[bitTrail & 1] / (ci[0] + ci[1]);
```

#raw("bitTrail") 的低位还指出了沿树向下接下来要访问哪个节点。在 #raw("nodeIndex") 更新之后，#raw("bitTrail") 右移一位，使得其最低位编码在树的下一层要做的选择。

```
<<Use bitTrail to find next node index and update its value>>=
nodeIndex = (bitTrail & 1) ? node->childOrLightIndex : (nodeIndex + 1);
bitTrail >>= 1;
```

当未指定参考点时，基本的 #raw("Sample()") 和 #raw("PMF()") 方法会均匀采样所有光源，因此这里不再列出，因为它们与 #raw("UniformLightSampler") 中的实现是平行的。

== 延伸阅读

==== 光源发射描述

Warn（1983）较早地开发了具有非各向同性发射分布的光源模型，包括本章所使用的聚光灯模型。Verbeck 和 Greenberg（1984）也描述了多种光源建模技术，如今已成为光照建模工具箱中的经典部分。Barzel（1997）描述了一个高度参数化的光源模型，包括用于控制衰减速率、被照亮空间区域等多个参数。Bjorke（2001）描述了若干用于塑造光照以实现艺术效果的额外技术。（不过 Barzel 和 Bjorke 方法中的许多部分并非基于物理。）

测角光度法的光源近似在照明工程领域被广泛用于建模面光源。那里的经验法则是：一旦参考点与面光源的距离达到其半径的五倍，点光源近似对大多数应用而言就具有足够的精度。针对这些应用，已经制定了用于编码测角光度图（goniophotometric diagram）的文件格式标准（Illuminating Engineering Society of North America 2002）。许多灯具制造商在其网站上提供这些格式的数据。

Ashdown（1993）提出了一种比测角光度法更精细的光源模型：他在光源周围的大量点上测量了发射辐射亮度的方向分布，并描述了如何使用所得到的 4D 表来计算其他点上的接收辐射亮度分布。Heidrich 等人（1998）提出了对测角光源的另一种推广，他们将光源表示为 4D 的出射#emph[光场]（lightfield）——本质上是位置和方向的函数——并展示了如何使用这种表示进行渲染。该领域的其他工作由 Goesele 等人（2003）和 Mas 等人（2008）完成，他们引入了更节省空间的表示并提高了渲染效率。

Peters（2021a）针对由线（即无限细的圆柱体）定义的光源开发了高效的采样技术，并展示了如何使用线性变换余弦（Heitz et al. 2016a）对光照与 BRDF 的乘积进行采样。

现实世界中的光源往往相当复杂，包含精心设计的反射镜和透镜系统，用以塑造光源发射的光的分布。（例如汽车的前照灯，重要的是均匀照亮路面，同时不把太多光照射到来车司机的眼睛里。）所有相应的镜面反射和透射对光传输算法而言都是挑战。因此，值得进行一些预计算，为光源经过所有这些散射之后的最终发射分布创建一种表示，然后将其用作渲染的光源模型。为此，Kniep 等人（2009）提出对从光源灯丝发出的光子路径进行追踪，直到它们击中光源周围的包围面。然后他们记录出射光子的位置和方向，并在计算场景中各点的光照时使用这些信息。Velázquez-Armendáriz 等人（2015）展示了如何计算一组具有随方向变化的发射分布的点光源，以建模复杂光源的发射辐射亮度，然后使用球谐函数近似光源内部的辐射亮度分布。最近，Zhu 等人（2021）将神经表示应用于复杂光源，在神经网络中编码光源的辐射亮度分布以及依赖视角的采样分布和不透明度。

==== 环境贴图带来的光照

Blinn 和 Newell（1976）最早提出了环境贴图的概念及其在模拟光照中的应用，不过他们只考虑了镜面物体的光照。Greene（1986）进一步改进了这些想法，考虑了抗锯齿以及环境贴图的不同表示。Nishita 和 Nakamae（1986）开发了高效渲染被半球形天窗照亮的物体的算法，并生成了一些最早展示这种独特光照效果的图像。Miller 和 Hoffman（1984）最早考虑使用任意环境贴图来照亮具有漫反射和光泽 BRDF 的物体。Debevec（1998）后来扩展了这项工作，并研究了与捕捉真实环境图像相关的问题。

表示来自太阳和天空的照明是无限光源一个尤其重要的应用；第 14 章的“延伸阅读”部分列出了多篇与模拟天空光散射相关的参考文献。直接测量来自天空的照明也是获得准确天空光照明的有效方法；Kider 等人（2014）介绍了为实现这一目标而构建的系统。

#raw("pbrt") 的无限面光源模型将来自光源的入射辐射亮度完全建模为方向的函数。对于室内场景而言，这一假设可能相当不准确，因为位置同样会产生影响。Unger 等人（2003）在真实场景中的许多不同位置采集了入射辐射亮度随方向变化的函数，并使用这种表示进行渲染。Unger 等人（2008）改进了这项工作，并展示了如何精简样本，以减少存储需求，同时不引入过多误差。Lu 等人（2015）提出了对这些光源高效进行重要性采样的技术。

在存在多重重要性采样的情况下，使用 #raw("allowIncompletePDF") 参数来避免从无限光源生成低概率样本，是 Karlík 等人（2019）提出的 MIS 补偿的一种应用。

Subr 和 Arvo（2007b）提出了一种对环境贴图光源进行高效采样的技术，该技术不仅考虑了散射方程中的 $cos theta$ 项，而且只在表面法线周围的半球内生成样本。最近，Conty Estevez 和 Lecocq（2018）提出了一种按照 BSDF 与环境贴图之积进行采样的技术：先将环境贴图离散为粗粒度的像素网格，保守地计算 BSDF 在相应方向集合上的最大值，然后根据 BSDF 与像素值的乘积选择环境贴图中的一个区域。选定网格单元后，再采用常规的环境贴图采样方法。（有关光源与 BSDF 乘积采样算法的更多参考文献，另见第 13 章的“延伸阅读”部分。）

使用环境贴图照亮室内场景时，许多入射方向可能会被建筑结构遮挡。Bitterli 等人（2015）针对这一问题提出了环境贴图校正方法，我们已在 #raw("PortalImageInfiniteLight") 中实现了该方法。Bitterli 等人的方法有一个缺点：对于每个包含门户的平面，都必须对图像进行一次校正。Ogaki（2020）通过使用 Conty Estevez 和 Kulla 的光源 BVH（2018）在门户上构建 BVH 来解决这一问题，随后将门户分解为三角形，以便根据环境贴图对特定方向进行采样。

基于采样的方法也可用于处理环境贴图的可见性。Bashford-Rogers 等人（2013）提出了一种两遍算法：第一遍从相机出发，找出能够到达环境贴图的方向；这些信息随后用于创建采样分布，以供第二遍渲染使用。Atanasov 等人（2018）也针对这一任务采用了两遍算法，并进一步对场景区域进行离散化，以考虑环境贴图的不同部分在场景不同区域中的可见性差异。

==== 优化可见性测试

如第 6 章所述，减少追踪阴影光线所耗时间的一种方法是采用类似 #raw("Shape::IntersectP()") 和 #raw("Primitive::IntersectP()") 的方法：它们只检查光线上是否存在任何遮挡，而不去计算交点处的几何信息。

另一种针对阴影光线优化光线追踪的方法是#emph[阴影缓存]：每个光源保存一个指针，指向最近一次遮挡通往该光源的阴影光线的图元。在将后续阴影光线送入加速结构之前，先检查该图元是否遮挡了这些光线（Haines 和 Greenberg，1986）。Pearce（1991）指出，如果场景包含精细细分后的几何体，阴影缓存的效果并不好；例如，缓存包含最近遮挡物的 BVH 节点可能会更好。（当场景存在多层反射和折射，或者使用蒙特卡洛光线追踪技术时，阴影缓存同样可能失效。）Hart 等人（1999）提出了阴影缓存的一种推广方法，该方法跟踪哪些物体会遮挡来自特定光源的光，并将这些物体的几何体与光源几何体进行裁剪，从而无需朝光源中确定会被遮挡的部分追踪阴影光线。

Haines 和 Greenberg（1986）描述了一种相关技术，即用于点光源的#emph[光源缓冲区]：光源将其周围的方向离散化，并确定沿每组方向可见的物体，这些物体因而可能成为阴影光线的遮挡物。另一种相关优化是#emph[光柱剔除]，它利用沿一组相近方向追踪的多条光线之间的一致性，例如从同一点射向面光源上各点的阴影光线。使用光柱剔除时，会先计算一个包围一组光线的光柱，然后找出场景中穿入该光柱的物体。对于光柱内的所有光线，只需检查它们是否与那些和光柱相交的物体相交，从而避免为每条光线遍历光线求交加速结构所需的开销（Haines 和 Wallace，1994）。

Woo 和 Amanatides（1990）对场景不同区域中哪些光源可见、不可见或部分可见进行了分类，并将这些信息存储在基于体素的三维数据结构中，利用这些信息减少阴影光线测试。Fernandez、Bala 和 Greenberg（2002）提出了一种基于空间分解的类似方法，在每个体素中存储重要遮挡物的引用，并在渲染期间按需构建这些信息。另一种降低阴影光线开销的相关方法是可见性缓存，即针对场景表面上若干点簇，缓存点到点可见性函数的值（Clarberg 和 Akenine-Möller，2008b；Popov 等人，2013）。

对于复杂模型，可以使用其几何的简化版本进行阴影光线求交。例如，Cohen 等人（1996）描述的简化包络可以生成一个简化网格，从内部和外部同时包围给定网格。如果一条光线未命中从外部包围复杂模型的网格，或者命中了从内部包围该模型的网格，那么就不需要进一步进行阴影处理。只有其余不确定的情况才需要与完整几何求交。Lukaszewski（2001）描述了一种相关技术，他使用闵可夫斯基和有效地扩张场景中的图元（或图元的包围体），从而只需将一条光线与其中一个图元求交，就能判断一组光线中是否可能有光线与实际图元相交。

追踪通向光源的阴影光线可能开销巨大；为此，人们开发了多种技术来提高渲染计算中这一部分的效率。Billen 等人（2013）只对潜在遮挡物的一个随机子集进行求交测试，并通过一个补偿项确保结果无偏。后续工作展示了如何在某些阴影测试中使用简化几何，同时仍能保证整体计算结果正确（Billen 等人，2014）。

==== 多光源采样

人们已经开发出多种方法，用于高效渲染包含数百甚至数千个光源的场景。Ward（1991）和 Shirley 等人（1996）较早开展了这一问题的研究。

Wald 等人（2003）建议以极低的采样率（例如每个像素一条路径）使用路径追踪渲染图像，同时记录哪些光源对图像有贡献。随后利用这些信息设置各个光源的采样概率。Donikian 等人（2006）通过一个迭代过程自适应地寻找光源采样的概率密度函数：采集若干光源样本，记录其中哪些样本有效，并在相邻像素处复用这些信息。第 13 章“延伸阅读”一节中描述的“lightcuts”算法也解决了这个问题。

Tokuyoshi 和 Harada（2016）将光源组织成包围球树，并在着色时对它们进行随机剔除。Conty Estevez 和 Kulla（2018）将光源组织成 BVH，并提出了构建光源 BVH 以及从中采样光源的有效方法。#raw("pbrt") 的 #raw("BVHLightSampler") 直接基于他们的方法。（#emph[Iray] 渲染器也以类似方式使用 BVH 进行光源采样（Keller 等人，2017）。）随后，Liu 等人（2019b）进一步改进了 Conty Estevez 和 Kulla 的方法，将 BSDF 纳入了采样权重的计算。

将光源可见性纳入采样过程可以显著改善结果。Vévoda 等人（2018）对光源进行聚类并跟踪其可见性，利用贝叶斯回归学习如何有效地采样光源。Guo 等人（2020）在场景的一种离散化表示中缓存了体素到体素的可见性信息，这些信息既可用于俄罗斯轮盘赌，也可用于光源重要性采样。Bitterli 等人（2020）展示了如何对包含可见性的光源样本进行空间与时间重采样，从而仅用每像素少量阴影光线便获得高质量结果。

用于编码从根节点到 #raw("pbrt") 的 #raw("BVHLightSampler") 叶节点中各个光源的路径的“位轨迹”技术归功于 Laine（2010）。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ashdown, I. 1993. Near-field photometry: A new approach. #emph[Journal of the Illuminating Engineering Society] #emph[22] (1), 163–80.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Atanasov, A., V. Koylazov, B. Taskov, A. Soklev, V. Chizhov, and J. Křivánek. 2018. Adaptive environment sampling on CPU and GPU. In #emph[ACM SIGGRAPH 2018 Talks], 68:1–2.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Barzel, R. 1997. Lighting controls for computer cinematography. #emph[Journal of Graphics Tools] #emph[2] (1), 1–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bashford-Rogers, T., K. Debattista, and A. Chalmers. 2013. Importance driven environment map sampling. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[20] (6), 907–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Billen, N., A. Lagae, and P. Dutré. 2014. Probabilistic visibility evaluation using geometry proxies. #emph[Computer Graphics Forum (Proceedings of the 2014 Eurographics Symposium on Rendering)] #emph[33] (4), 143–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Billen, N., B. Engelen, A. Lagae, and P. Dutré. 2013. Probabilistic visibility evaluation for direct illumination. #emph[Computer Graphics Forum (Proceedings of the 2013 Eurographics Symposium on Rendering)] #emph[32] (4), 39–47.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bitterli, B., C. Wyman, M. Pharr, P. Shirley, A. Lefohn, and W. Jarosz. 2020. Spatiotemporal reservoir resampling for real-time ray tracing with dynamic direct lighting. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[39] (4), 148:1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bitterli, B., J. Novák, and W. Jarosz. 2015. Portal-masked environment map sampling. #emph[Computer Graphics Forum (Proceedings of the 2015 Eurographics Symposium on Rendering)] #emph[34] (4), 13–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bjorke, K. 2001. Using Maya with RenderMan on Final Fantasy: The Spirits Within. #emph[SIGGRAPH 2001 RenderMan Course Notes.]]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blinn, J. F., and M. E. Newell. 1976. Texture and reflection in computer generated images. #emph[Communications of the ACM] #emph[19], 542–46.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Clarberg, P., and T. Akenine-Möller. 2008b. Exploiting visibility correlation in direct illumination. #emph[Computer Graphics Forum (Proceedings of the 2008 Eurographics Symposium on Rendering)] #emph[27] (4), 1125–36.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cohen, J., A. Varshney, D. Manocha, G. Turk, H. Weber, P. Agarwal, F. P. Brooks Jr., and W. Wright. 1996. Simplification envelopes. In #emph[Proceedings of SIGGRAPH ’96], Computer Graphics Proceedings, Annual Conference Series, 119–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Conty Estevez, A., and C. Kulla. 2018. Importance sampling of many lights with adaptive tree splitting. #emph[Proceedings of the ACM on Computer Graphics and Interactive Techniques] #emph[1] (2), 25:1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Conty Estevez, A., and P. Lecocq. 2018. Fast product importance sampling of environment maps. #emph[ACM SIGGRAPH 2018 Talks] 69, 1–2.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Debevec, P. 1998. Rendering synthetic objects into real scenes: Bridging traditional and image-based graphics with global illumination and high dynamic range photography. In #emph[Proceedings of SIGGRAPH ’98], 189–98.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Donikian, M., B. Walter, K. Bala, S. Fernandez, and D. P. Greenberg. 2006. Accurate direct illumination using iterative adaptive sampling. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[12] (3), 353–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dorsey, J. O., F. X. Sillion, and D. P. Greenberg. 1991. Design and simulation of opera lighting and projection effects. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’91)] #emph[25], 41–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fernandez, S., K. Bala, and D. P. Greenberg. 2002. Local illumination environments for direct lighting acceleration. #emph[Rendering Techniques 2002: 13th Eurographics Workshop on Rendering], 7–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Goesele, M., X. Granier, W. Heidrich, and H.-P. Seidel. 2003. Accurate light source acquisition and rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2003)] #emph[22] (3), 621–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Greene, N. 1986. Environment mapping and other applications of world projections. #emph[IEEE Computer Graphics and Applications] #emph[6] (11), 21–29.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Guo, J. J., M. Eisemann, and E. Eisemann. 2020. Next event estimation++: Visibility mapping for efficient light transport simulation. #emph[Computer Graphics Forum] #emph[39] (7), 205–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Haines, E. A., and D. P. Greenberg. 1986. The light buffer: A shadow testing accelerator. #emph[IEEE Computer Graphics and Applications] #emph[6] (9), 6–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Haines, E. A., and J. R. Wallace. 1994. Shaft culling for efficient ray-traced radiosity. #emph[Second Eurographics Workshop on Rendering (Photorealistic Rendering in Computer Graphics)], 122–38. Also in #emph[SIGGRAPH 1991 Frontiers in Rendering Course Notes.]]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hart, D., P. Dutré, and D. P. Greenberg. 1999. Direct illumination with lazy visibility evaluation. #emph[Proceedings of SIGGRAPH ’99], Computer Graphics Proceedings, Annual Conference Series, 147–54.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heidrich, W., J. Kautz, P. Slusallek, and H.-P. Seidel. 1998. Canned lightsources. In #emph[Rendering Techniques ’98: Proceedings of the Eurographics Rendering Workshop], 293–300.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E., J. Dupuy, S. Hill, and D. Neubelt. 2016a. Real-time polygonal-light shading with linearly transformed cosines. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[35] (4), 41:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Illuminating Engineering Society of North America. 2002. IESNA standard file format for electronic transfer of photometric data. BSR/IESNA Publication LM-63-2002. www.iesna.org.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Karlík, O., M. Šik, P. Vévoda, T. Skřivan, and J. Křivánek. 2019. MIS compensation: Optimizing sampling techniques in multiple importance sampling. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[38] (6), 151:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Keller, A., C. Wächter, M. Raab, D. Seibert, D. van Antwerpen, J. Korndörfer, and L. Kettner. 2017. The Iray light transport simulation and rendering system. arXiv:1705.01263 \[cs.GR\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kider Jr., J. T., D. Knowlton, J. Newlin, Y. K. Li, and D. P. Greenberg. 2014. A framework for the experimental comparison of solar and skydome illumination. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2014)] #emph[33] (6), 180:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kniep, S., S. Häring, and M. Magnor. 2009. Efficient and accurate rendering of complex light sources. #emph[Computer Graphics Forum (Proceedings of the 2009 Eurographics Symposium on Rendering)] #emph[28] (4), 1073–81.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Laine, S. 2010. Restart trail for stackless BVH traversal. In #emph[Proceedings of High Performance Graphics 2010], 107–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Liu, Y., K. Xu, and L.-Q. Yan. 2019b. Adaptive BRDF-oriented multiple importance sampling of many lights. #emph[Computer Graphics Forum] #emph[38] (4), 123–33.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lu, H., R. Pacanowski, and X. Granier. 2015. Position-dependent importance sampling of light field luminaires. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[21] (2), 241–51.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lukaszewski, A. 2001. Exploiting coherence of shadow rays. In #emph[AFRIGRAPH 2001], 147–50. ACM SIGGRAPH.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mas, A., I. Martín, and G. Patow. 2008. Compression and importance sampling of near-field light sources. #emph[Computer Graphics Forum] #emph[27] (8), 2013–27.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Miller, G. S., and C. R. Hoffman. 1984. Illumination and reflection maps: Simulated objects in simulated and real environments. #emph[Course Notes for Advanced Computer Graphics Animation, SIGGRAPH ’84.]]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nishita, T., and E. Nakamae. 1986. Continuous tone representation of three-dimensional objects illuminated by sky light. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’86)], Volume 20, 125–32.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ogaki, S. 2020. Generalized light portals. #emph[Proceedings of the ACM on Computer Graphics and Interactive Techniques] #emph[3] (2), 10:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pearce, A. 1991. A recursive shadow voxel cache for ray tracing. In J. Arvo (ed.), #emph[Graphics Gems II], 273–74. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peters, C. 2021a. BRDF importance sampling for linear lights. #emph[Computer Graphics Forum (Proceedings of High Performance Graphics)] #emph[40] (8), 31–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Popov, S., I. Georgiev, P. Slusallek, and C. Dachsbacher. 2013. Adaptive quantization visibility caching. #emph[Computer Graphics Forum (Proceedings of Eurographics 2013)] #emph[32] (2), 399–408.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P., C. Y. Wang, and K. Zimmerman. 1996. Monte Carlo techniques for direct lighting calculations. #emph[ACM Transactions on Graphics] #emph[15] (1), 1–36.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Subr, K., and J. Arvo. 2007b. Steerable importance sampling. #emph[IEEE Symposium on Interactive Ray Tracing], 133–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tokuyoshi, Y., and T. Harada. 2016. Stochastic light culling. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[5] (1), 35–60.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Unger, J., A. Wenger, T. Hawkins, A. Gardner, and P. Debevec. 2003. Capturing and rendering with incident light fields. In #emph[Proceedings of the Eurographics Rendering Workshop 2003], 141–49.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Unger, J., S. Gustavson, P. Larsson, and A. Ynnerman. 2008. Free form incident light fields. #emph[Computer Graphics Forum (Proceedings of the 2008 Eurographics Symposium on Rendering)] #emph[27] (4), 1293–1301.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vévoda, P., I. Kondapaneni, and J. Křivánek. 2018. Bayesian online regression for adaptive direct illumination sampling. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[37] (4), 125:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Velázquez-Armendáriz, E., Z. Dong, B. Walter, and D. P. Greenberg. 2015. Complex luminaires: Illumination and appearance rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2015)] #emph[34] (3), 26:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Verbeck, C. P., and D. P. Greenberg. 1984. A comprehensive light source description for computer graphics. #emph[IEEE Computer Graphics and Applications] #emph[4] (7), 66–75.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., C. Benthin, and P. Slusallek. 2003. Interactive global illumination in complex and highly occluded environments. In #emph[Eurographics Symposium on Rendering: 14th Eurographics Workshop on Rendering], 74–81.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ward, G. 1991. Adaptive shadow testing for ray tracing. In #emph[Second Eurographics Workshop on Rendering].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Warn, D. R. 1983. Lighting controls for synthetic images. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’83)], Volume 17, 13–21.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Woo, A., and J. Amanatides. 1990. Voxel occlusion testing: A shadow determination accelerator for ray tracing. In #emph[Proceedings of Graphics Interface 1990], 213–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhu, J., Y. Bai, Z. Xu, S. Bako, E. Velázquez-Armendáriz, L. Wang, P. Sen, M. Hašan, and L.-Q. Yan. 2021. Neural complex luminaires: Representation and rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 57:1–12.]]

#v(0.25em)

== 习题

+ #raw("SpotLight") 的功能可以通过将合适的图像与 #raw("ProjectionLight") 或 #raw("GoniometricLight") 结合使用来复现。讨论通过 #raw("SpotLight") 类单独提供这一特定功能的优点和缺点。

+ 修改 #raw("ProjectionLight")，使其也支持正交投影。即使没有图像贴图，这一变体也特别有用，因为它能生成光束范围由用户定义的方向光源。

+ 当前的光源实现不支持动画变换。修改 #raw("pbrt") 以加入这一功能，并渲染图像来展示对光源位置进行动画的效果。请注意，如果想对动画光源使用 #raw("BVHLightSampler")，则需要进行大量修改。

+ 实现一种面光源，将 #raw("DiffuseAreaLight") 推广为支持随方向变化的发射辐射亮度。例如，可以通过计算出射方向与表面法线夹角的余弦并将其提升到某个幂次，使光线聚焦。推导一个模型，使光源的总功率在发射辐射亮度的方向分布发生变化时保持不变，并更新该光源用于对离开光源的光线进行采样的 #raw("SampleLe()") 方法，使其考虑发射分布。讨论你的方法对通过 #raw("SampleLi()") 进行采样意味着什么；该方法是否应当感知变化后的方向分布？

+ 阅读“延伸阅读”一节中讨论阴影缓存的部分论文，并将这一优化加入 #raw("pbrt")。针对多种场景测量它能使系统加速多少。在存在多次反射的情况下，你能想出哪些技术使它表现得更好？

+ 辐射度量学中线性假设的一个优点是，场景的最终图像等同于分别考虑每个光源贡献所得图像之和（前提是使用不会截断像素辐射亮度值的浮点图像文件格式）。这一性质意味着，如果渲染器为每个光源分别生成一幅图像，就可以编写交互式灯光设计工具，使用户无需从头重新渲染，便能快速查看缩放场景中各个光源贡献所产生的效果。具体而言，可以缩放某个光源的单独图像，然后再次对所有光源图像求和来重新生成最终图像。（Dorsey、Sillion 和 Greenberg（1991）首先将这项技术应用于歌剧灯光设计。）修改 #raw("pbrt")，为场景中的每个光源输出一幅单独的图像，并以此方式编写一个交互式灯光设计工具。

+ 阅读 Velázquez-Armendáriz 等人（2015）的论文，并实现他们提出的高效渲染复杂光源场景的方法。创建或寻找若干复杂光源模型，其中包含许多表现出镜面反射或透射的形状，以评估你的实现。

+ 扩展 #raw("PortalImageInfiniteLight")，使其能够指定多个入口。请注意，多个共面入口可以在不重新采样环境贴图的情况下得到支持，但非共面入口则需要多份环境贴图副本。正如 Bitterli 等人（2015）所指出的，求和面积表表示可以方便地计算从某个接收点出发穿过一个入口的总功率。修改你的实现，使用多个入口的相对功率作为采样分布来选择要采样的入口。渲染图像以展示这一改进带来的好处。

+ 根据 XYZ 匹配函数对波长进行采样，对许多场景而言都是一种合理的方法。不过，如果场景中的光源具有峰值很高的光谱（例如许多荧光灯），那么改为根据光源的光谱分布对波长进行采样，可能会减小误差。请实现这种方法，并使用多种光谱发射分布将其结果与 #raw("pbrt") 当前的波长采样实现进行比较。在最佳情况和最坏情况下，这种替代采样策略分别能带来多大帮助？能否通过应用多重重要性采样进一步改善结果？

+ Conty Estevez 和 Kulla（2018）所描述的 BVH 采样方案中有若干功能尚未在 #raw("BVHLightSampler") 中实现，其中包括专为参与介质设计的重要性因子，以及自适应分裂。后者会在树的较高层难以判断哪个子节点更优时，允许采样操作返回多个光源。请阅读他们的论文并改进 #raw("pbrt") 的实现。蒙特卡洛效率有何变化？误差的降低是否足以证明增加的计算量是合理的？

+ 当前 #raw("BVHLightSampler") 实现的另一个不足是，它没有考虑参考点处的 BSDF，而是实际上假定该处为漫反射表面。请阅读 Liu 等人（2019b）的论文，并采用他们的方法将这一因子纳入 BVH 光源采样器的实现，从而对其进行改进。请在多种场景中测量这一改进所带来的 MSE 变化。


