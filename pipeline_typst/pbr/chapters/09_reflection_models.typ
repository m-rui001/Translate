// 9 Reflection Models
#import "../cetz_figs.typ": *
= 第 9 章 反射模型

本章定义了一组类，用于描述光在表面处的散射方式。回顾第 4.3.1 节，我们引入了双向反射分布函数（BRDF）这一抽象来描述表面处的光反射，引入了双向透射分布函数（BTDF）来描述表面处的透射，并引入了涵盖这两种效应的双向散射分布函数（BSDF）。本章将首先为这些表面反射与透射函数定义一个通用接口。

表面反射模型有多种来源：

- #emph[实测数据：]许多现实世界表面的反射分布特性已经在实验室中测量过。这些数据既可以直接以表格形式使用，也可以用来计算一组基函数的系数。

- #emph[现象学模型：]试图描述现实世界表面定性特征的方程，在模拟这些表面时可能非常有效。这类 BSDF 往往特别易于使用，因为它们通常具有能够改变其行为的直观参数，例如“粗糙度”。

- #emph[模拟：]有时，我们知道表面组成的一些底层信息。例如，我们可能知道某种涂料由悬浮在介质中的、平均尺寸一定的有色颗粒组成，或者某种特定织物由两类具有已知反射特性的纱线组成。在这种情况下，可以通过预处理模拟光在微观结构中的行为，从而拟合出一个近似的 BSDF。也可以在渲染时进行模拟。

- #emph[物理（波动）光学：]有些反射模型是使用详细的光模型推导出来的，它们将光视为波，并通过求解麦克斯韦方程组来确定光如何从具有已知性质的表面上散射。当场景包含微米尺度的几何细节，使波动光学行为清晰可见时，这些模型主要能发挥作用，例如薄膜、涂层，以及 CD 和 DVD 等数字光学数据存储格式中的周期性结构。

- #emph[几何光学：]与模拟方法一样，如果已知表面的底层散射特性和几何特性，有时便可以直接从这些描述推导出闭式反射模型。几何光学使光与表面相互作用的建模更易于处理，因为可以忽略衍射等复杂的波动效应。



本章讨论其中若干模型的实现及相关理论。另见第 14.3 节，其中介绍了一种基于层状材料中光散射模拟的反射模型。本章末尾的“延伸阅读”一节提供了指向各种其他反射模型的参考资料。

表面外观的一个重要组成部分，是反射与透射特性在表面上的空间变化。第 10 章的纹理和材质类将处理这个问题，而这里介绍的抽象只考虑表面单个点处的散射。此外，BRDF 和 BTDF 明确只对从表面同一点进入并离开的光的散射进行建模。对于存在不可忽略的次表面光传输的表面，有必要对材料内部的光散射进行更完整的模拟，例如应用第 14 章的体积光传输算法。

==== 基本术语

现在介绍用于描述表面反射的基本术语。为了比较由此产生的视觉外观，我们将反射分为以下四大类：#emph[漫反射]、#emph[光泽镜面反射]、#emph[理想镜面反射]和#emph[逆反射]（图 9.1）。大多数真实表面都同时表现出这四种行为。漫反射表面将光均匀地散射到所有方向。虽然完美的漫反射表面在物理上无法实现，但接近漫反射的表面包括哑光黑板和哑光漆。塑料或高光漆等光泽镜面表面会优先将光散射到一组反射方向上，它们会呈现其他物体的模糊反射。理想镜面表面将入射光散射到单一出射方向，镜子和玻璃就是理想镜面表面的例子。最后，天鹅绒或月球表面等逆反射表面，主要将光沿入射方向散射回去。本章各处的图像将展示这些不同行为在渲染场景中的差异。

#figure(
  [
#image("/figures/Reflection_Models__pha09f01.svg", width: 450.6pt)
  ],
  caption: [图 9.1：表面反射通常可以根据反射光相对于入射方向（粗线）的分布来分类：（a）漫反射分布，（b）光泽镜面分布，（c）接近理想的镜面分布，以及（d）逆反射分布。],
  numbering: none,
  gap: 8pt,
)

对于特定的反射类别，其反射分布函数可以是#emph[各向同性]的，也可以是#emph[各向异性]的。对于各向同性材料，如果选择表面上的一点，并使该点绕其法线轴旋转，那么该点处的反射光分布不会改变。纸张或墙面涂料等漫反射材料通常都是各向同性的，这是由于木纤维或涂料颗粒的排列在方向上是随机的。

相比之下，各向异性材料以这种方式旋转时，反射的光量会发生变化。各向异性材料的例子包括头发和许多类型的布料。铣削、轧制、挤出和 3D 打印等工业加工过程也往往会产生高度各向异性的表面，拉丝金属就是一个极端的例子。

== 9.1 BSDF 表示

#raw("pbrt") 对 BSDF 的表示包含两个组成部分：#raw("BxDF") 接口及其实现（见第 9.1.2 节），以及 #raw("BSDF") 类（见第 9.1.5 节）。前者对表面处特定类型的散射进行建模，后者则为指向特定 #raw("BxDF") 实现的指针提供一个便捷的封装。#raw("BSDF") 类还集中实现了通用功能，使各个 #raw("BxDF") 实现无需分别处理这些功能，同时它会记录表面局部几何特性的相关信息。

=== 9.1.1 几何设置与约定

#raw("pbrt") 中的反射计算是在反射坐标系中执行的，其中着色点处的两个切向量和法向量分别与 $x$、$y$ 和 $z$ 轴对齐（图 9.2）。传递给 #raw("BxDF") 求值与采样例程以及由这些例程返回的所有方向向量，都是相对于该坐标系定义的。理解这个坐标系对于理解本章中的 #raw("BxDF") 实现至关重要。

3.8 节介绍了一系列实用函数——如 #raw("SinTheta()")、#raw("CosPhi()") 等——它们可以高效地计算以笛卡尔坐标表示的单位向量的三角函数，且坐标约定与本节一致。本章将大量使用这些函数，因为仰角的余弦之类的量在大多数反射率模型中起着核心作用。

#figure(
  [
#fig-bsdf()
  ],
  caption: [图 9.2：BSDF 的基本坐标设定。着色坐标系由正交归一化的基向量 $(bold(s) , bold(t) , bold(n))$ 定义。我们将这些向量的方向设定为沿该坐标系的 $x$、$y$ 和 $z$ 轴。在调用任何 BRDF 或 BTDF 方法之前，渲染空间中的方向向量 $omega$ 会先被变换到着色坐标系中。],
  numbering: none,
  gap: 8pt,
)

我们经常需要检查两个方向向量在 BSDF 坐标系中是否位于关于表面法线的同一半球内；#raw("SameHemisphere()") 函数执行这一检查。

```
<<Spherical Geometry Inline Functions>>+=
bool SameHemisphere(Vector3f w, Vector3f wp) {
    return w.z * wp.z > 0;
}
```

在阅读本章代码以及向 #raw("pbrt") 添加 BRDF 和 BTDF 时，还有一些额外的约定需要牢记：

- 入射光方向 $omega_(upright(i))$ 和出射观察方向 $omega_(upright(o))$ 在被变换到表面处的局部坐标系后，都会被归一化并#emph[朝外]。换句话说，这些方向并不模拟光的物理传播方向，这对以相反顺序生成光路径的双向渲染算法很有帮助。

- 在 #raw("pbrt") 中，表面法线 $bold(n)$ 始终指向物体的“外侧”，这使得判断光是进入还是离开透射物体变得容易：如果入射光方向 $omega_(upright(i))$ 与 $bold(n)$ 位于同一半球，则光正在进入；否则正在离开。因此，法线可能与 $omega_(upright(i))$ 和 $omega_(upright(o))$ 方向向量中的一个或两者位于表面的相反侧。与许多其他渲染器不同，#raw("pbrt") 不会翻转法线使其与 $omega_(upright(o))$ 位于同一侧。

- 用于着色的局部坐标系可能与第 6 章 #raw("Shape::Intersect()") 例程返回的坐标系不完全相同；它可能在求交与着色之间被修改过，以实现凹凸贴图之类的效果。关于这类修改的示例请参见第 10 章。



=== 9.1.2 BxDF 接口

各个 BRDF 和 BTDF 函数的接口由 #raw("BxDF") 定义，它位于文件 #raw("base/bxdf.h") 中。

```
<<BxDF Definition>>=
class BxDF
    : public TaggedPointer<
          DiffuseBxDF, CoatedDiffuseBxDF, CoatedConductorBxDF,
          DielectricBxDF, ThinDielectricBxDF, HairBxDF, MeasuredBxDF,
          ConductorBxDF, NormalizedFresnelBxDF> {
  public:
    <<BxDF Interface>>
};
```

#raw("BxDF") 接口提供了一个按照前述分类查询材质类型的方法，第 13 章至第 15 章中的某些光传输算法会利用它来特化自身的行为。

```
<<BxDF Interface>>=
BxDFFlags Flags() const;
```

#raw("BxDFFlags") 枚举列出了前面提到的类别，并进一步区分反射与透射。注意，在该列表中逆反射被归为光泽反射。

```
<<BxDFFlags Definition>>=
enum BxDFFlags {
    Unset = 0,
    Reflection = 1 << 0,
    Transmission = 1 << 1,
    Diffuse = 1 << 2,
    Glossy = 1 << 3,
    Specular = 1 << 4,
    <<Composite BxDFFlags definitions>>
};
```

这些常量还可以通过按位或运算组合起来，以刻画同时表现出多种特性的材质。为方便起见，许多常用的组合都有各自的名称：

```
<<Composite BxDFFlags definitions>>=
DiffuseReflection = Diffuse | Reflection,
DiffuseTransmission = Diffuse | Transmission,
GlossyReflection = Glossy | Reflection,
GlossyTransmission = Glossy | Transmission,
SpecularReflection = Specular | Reflection,
SpecularTransmission = Specular | Transmission,
All = Diffuse | Glossy | Specular | Reflection | Transmission
```

有几个实用函数封装了测试各种标志特性的逻辑。

```
<<BxDFFlags Inline Functions>>=
bool IsReflective(BxDFFlags f) { return f & BxDFFlags::Reflection; }
bool IsTransmissive(BxDFFlags f) { return f & BxDFFlags::Transmission; }
bool IsDiffuse(BxDFFlags f) { return f & BxDFFlags::Diffuse; }
bool IsGlossy(BxDFFlags f) { return f & BxDFFlags::Glossy; }
bool IsSpecular(BxDFFlags f) { return f & BxDFFlags::Specular; }
bool IsNonSpecular(BxDFFlags f) {
    return f & (BxDFFlags::Diffuse | BxDFFlags::Glossy); }
```

#raw("BxDF") 提供的关键方法是 #raw("f()")，它返回给定方向对所对应的分布函数值。所提供的方向必须用上一节介绍的局部反射坐标系表示。

该接口隐含地假设不同波长的光是解耦的——某个波长上的能量不会被反射到另一个波长上。在这种情况下，反射的效果可以用一个按波长给出的因子来描述，以 #raw("SampledSpectrum") 的形式返回。对于在波长之间重新分配能量的荧光材料，此方法需要返回一个 $n × n$ 矩阵，以编码 #raw("SampledSpectrum") 的 $n$ 个光谱样本之间的传递。

#raw("BxDF") 实现的构造函数和方法通常不会被告知 #raw("SampledSpectrum") 条目所对应的具体波长，因为它们不需要这一信息。

```
<<BxDF Interface>>+=
SampledSpectrum f(Vector3f wo, Vector3f wi, TransportMode mode) const;
```

该函数还接受一个 #raw("TransportMode") 枚举值，用于指示出射方向是朝向相机还是朝向光源（入射方向则相应相反）。这是处理散射非对称情形所必需的；这一微妙之处将在 9.5.2 节进一步讨论。

#raw("BxDF") 还必须提供一个方法，使用重要性采样从近似匹配散射函数形状的分布中抽取一个方向。这一操作不仅对光传输方程 (1.1) 的高效蒙特卡洛积分至关重要，而且是求值某些 BSDF 的唯一途径。例如，镜子、玻璃或水这类完美镜面物体只会把来自单一入射方向的光散射到单一出射方向。这类 #raw("BxDF") 最好用 #emph[Dirac delta 分布]（9.1.4 节将更详细地介绍）来描述，该分布除光被散射的那个单一方向外处处为零。它们的 #raw("f()") 和 #raw("PDF()") 方法总是返回零。

#raw("Sample_f()") 方法的实现应根据给定的出射方向 $omega_(upright(o))$ 确定入射光方向 $omega_(upright(i))$，并返回该方向对所对应的 #raw("BxDF") 值。它们通过 #raw("uc") 和 #raw("u") 参数接收 $[0 , 1)^(2)$ 范围内的三个均匀样本。实现可以随意使用这些样本，但通常最好用一维样本 #raw("uc") 在不同类型的散射（如反射或透射）之间做选择，用二维样本来选择具体方向。例如，用 #raw("uc") 和 #raw("u[0]") 来选择方向，其效果可能不如使用 #raw("u[0]") 和 #raw("u[1]")，因为 #raw("uc") 和 #raw("u[0]") 未必具有良好的联合分布。并非所有样本值都必须被使用，需要额外样本值的 #raw("BxDF") 必须自行生成。（14.3 节描述的 #raw("LayeredBxDF") 就是一个这样的例子。）

注意这个可能有些反直觉的方向约定：先给定出射方向 $omega_(upright(o))$，然后由实现采样一个入射方向 $omega_(upright(i))$。本书中的蒙特卡洛方法以#emph[相反]的顺序构建光路径——即与被传输量（辐射亮度或重要性）的传播方向相反——这正是这一选择的原因。

该方法的调用者必须做好采样失败的可能性准备，此时将返回一个未设置的 #raw("optional") 值。

```
<<BxDF Interface>>+=
pstd::optional<BSDFSample>
Sample_f(Vector3f wo, Float uc, Point2f u,
         TransportMode mode = TransportMode::Radiance,
         BxDFReflTransFlags sampleFlags = BxDFReflTransFlags::All) const;
```

样本生成可以通过 #raw("sampleFlags") 参数选择性地限制在反射或透射分量上。在无效情形下会发生采样失败——例如，调用者在不透明表面上请求透射样本。

```
<<BxDFReflTransFlags Definition>>=
enum class BxDFReflTransFlags {
    Unset = 0,
    Reflection = 1 << 0,
    Transmission = 1 << 1,
    All = Reflection | Transmission
};
```

如果采样成功，该方法返回一个 #raw("BSDFSample")，其中包含 BSDF #raw("f") 的值、采样得到的方向 #raw("wi")、以立体角为度量的概率密度函数（PDF），以及一个描述该样本特性的 #raw("BxDFFlags") 实例。#raw("BxDF") 应以局部反射坐标系指定方向 #raw("wi")，不过 #raw("BSDF::Sample_f()") 会在返回之前将该方向变换到渲染空间。

有些 #raw("BxDF") 实现（尤其是第 14.3 节介绍的 #raw("LayeredBxDF")）会沿着一条随机光路进行模拟来生成样本。逃逸路径的分布就是 #raw("BxDF") 的精确（概率）分布，但返回的 #raw("f") 和 #raw("pdf") 仅与各自的真实值成比例。（所幸的是，两者的比例相同！）这种情况需要在光传输算法中特殊处理，并由 #raw("pdfIsProportional") 字段标示。对于本章中的所有 #raw("BxDF")，可以将其保留为默认值 #raw("false")。

```
<<BSDFSample Definition>>=
struct BSDFSample {
    <<BSDFSample Public Methods>>
SampledSpectrum f;
    Vector3f wi;
    Float pdf = 0;
    BxDFFlags flags;
    Float eta = 1;
    bool pdfIsProportional = false;
};
```

```
<<BSDFSample Public Methods>>=
BSDFSample(SampledSpectrum f, Vector3f wi, Float pdf, BxDFFlags flags,
           Float eta = 1, bool pdfIsProportional = false)
    : f(f), wi(wi), pdf(pdf), flags(flags), eta(eta),
      pdfIsProportional(pdfIsProportional) {}
```

可以使用多个便捷方法，借助先前定义的 #raw("BxDFFlags::IsReflective()") 等函数来查询样本的各项特征。

```
<<BSDFSample Public Methods>>+=
bool IsReflection() const { return pbrt::IsReflective(flags); }
bool IsTransmission() const { return pbrt::IsTransmissive(flags); }
bool IsDiffuse() const { return pbrt::IsDiffuse(flags); }
bool IsGlossy() const { return pbrt::IsGlossy(flags); }
bool IsSpecular() const { return pbrt::IsSpecular(flags); }
```

#raw("PDF()") 方法返回给定方向对的 PDF 值，这对于多重重要性采样等需要比较多种策略获得给定样本的概率的技术很有用。

```
<<BxDF Interface>>+=
Float PDF(Vector3f wo, Vector3f wi, TransportMode mode,
          BxDFReflTransFlags sampleFlags = BxDFReflTransFlags::All) const;
```

=== 9.1.3 半球反射率

利用目前介绍的 #raw("BxDF") 方法，可以将蒙特卡洛估计量应用于式 (4.12) 和式 (4.13) 中的反射率定义，从而实现计算 #raw("BxDF") 反射率的方法。

#raw("BxDF::rho()") 的第一种变体用于计算反射率函数 $rho_(upright("hd"))$。调用者负责确定应采集多少个样本，并提供计算估计值所需的均匀样本值。因此，调用者可以根据具体情境控制采样过程以及返回估计值的质量。

```
<<BxDF Method Definitions>>=
SampledSpectrum BxDF::rho(Vector3f wo, pstd::span<const Float> uc,
                          pstd::span<const Point2f> u2) const {
    SampledSpectrum r(0.);
    for (size_t i = 0; i < uc.size(); ++i) {
        <<Compute estimate of
rho Subscript normal h normal d












>>
    }
    return r / uc.size();
}
```

估计量中的每一项

#align(center)[$ frac(1, n) sum_(j)^(n) frac(f_(upright(r)) (omega , omega_(j)) abs(cos theta_(j)), p (omega_(j))) $]

都很容易计算。

```
<<Compute estimate of rho Subscript normal h normal d >>=
pstd::optional<BSDFSample> bs = Sample_f(wo, uc[i], u2[i]);
if (bs)
    r += bs->f * AbsCosTheta(bs->wi) / bs->pdf;
```

半球到半球的反射率由第二个 #raw("BxDF::rho()") 方法计算，该方法对式 (4.13) 进行求值。与第一个 #raw("rho()") 方法一样，调用者负责传入均匀样本值——在这里一共需要五个维度的样本值。

```
<<BxDF Method Definitions>>+=
SampledSpectrum BxDF::rho(pstd::span<const Point2f> u1,
        pstd::span<const Float> uc, pstd::span<const Point2f> u2) const {
    SampledSpectrum r(0.f);
    for (size_t i = 0; i < uc.size(); ++i) {
        <<Compute estimate of
rho Subscript normal h normal h











>>
    }
    return r / (Pi * uc.size());
}
```

我们的实现首先在半球上均匀采样第一个方向 #raw("wo")。在此基础上，可以使用 #raw("BxDF::Sample_f()").#footnote[可以认为，#raw("BxDF") 采样接口的一个缺点是没有提供从 f(ω, ω') 的四维分布中进行采样的入口。不过，对于 #raw("pbrt") 预期的应用场景而言，这是一种相当罕见的情况。] 采样第二个方向。

```
<<Compute estimate of rho Subscript normal h normal h >>=
Vector3f wo = SampleUniformHemisphere(u1[i]);
if (wo.z == 0)
    continue;
Float pdfo = UniformHemispherePDF();
pstd::optional<BSDFSample> bs = Sample_f(wo, uc[i], u2[i]);
if (bs)
    r += bs->f * AbsCosTheta(bs->wi) * AbsCosTheta(wo) / (pdfo * bs->pdf);
```

=== 9.1.4 BSDF 中的 Delta 分布

本章中的若干 BSDF 模型使用狄拉克 delta 分布来表示与光滑金属或玻璃表面等理想镜面材质的相互作用。它们在实现中属于一种特殊的边界情况，因此我们先确立几项重要约定。

回顾第 8.1.1 节，狄拉克 delta 分布的定义满足

#align(center)[$ delta (x) = 0 "对所有" x ≠ 0 $]

以及

#align(center)[$ integral_(-∞)^(∞) delta (x) upright(d) x = 1 . $]

根据这些公式，$delta$ 可以解释为一个归一化密度函数，它对所有 $x ≠ 0$ 均为零。从这样的分布中生成样本非常简单，因为它只能取一个值。从这个意义上说，接下来涉及 delta 函数的 #raw("Sample_f()") 实现可以自然地纳入蒙特卡洛采样框架。

然而，仅有采样还不够：两个方法（#raw("Sample_f()") 和 #raw("PDF")）还会提供采样密度，而这里应该返回什么值就远没有那么明确了。严格来说，delta 分布并不是真正的函数，而是一列函数的极限——例如，一个面积为 1、宽度趋近于 0 的方框所对应的函数；详情参见 Bracewell (2000) 第 5 章。在极限情况下，$delta (0)$ 的值必然趋于无穷大。这一重要的理论认识很难直接落实到 C++ 代码中：显然，返回无穷大或非常大的 PDF 值不会让渲染器得到正确结果。

为了解决这一矛盾，BSDF 的 $f_(upright(r))$ 函数和 PDF 中只能包含相互匹配的 delta 函数对。例如，假设 PDF 可以分解为一个余项和一个涉及特定方向 $omega'$ 的 delta 函数：

#align(center)[$ p (omega_(upright(i))) = p^(upright("rem")) (omega_(upright(i))) delta (omega' - omega_(upright(i))) . $]

如果 $f_(upright(r))$ 也具有相同的形式，那么将 $f_(upright(r))$ 除以 PDF 的蒙特卡洛估计量就永远不需要计算 delta 函数：

#align(center)[$ frac(f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))), p (omega_(upright(i)))) = frac(delta (omega' - omega_(upright(i))) f_(upright(r))^(upright("rem")) (upright(p) , omega_(upright(o)) , omega_(upright(i))), delta (omega' - omega_(upright(i))) p^(upright("rem")) (omega_(upright(i)))) = frac(f_(upright(r))^(upright("rem")) (upright(p) , omega_(upright(o)) , omega_(upright(i))), p^(upright("rem")) (omega_(upright(i)))) . $]

因此，当 #raw("Sample_f()") 生成与 delta 函数相关联的方向时，理想镜面材质的实现将返回常数 PDF 值 1；这里约定 delta 函数会在估计量中相消。

相比之下，相应的 #raw("PDF()") 方法应当对所有方向都返回 0，因为其他采样方法随机找到 delta 分布中该方向的概率为零。#footnote[严格来说，情况并非总是如此：例如，另一个方法也可能包含一个具有匹配方向 ω' 的 delta 分布。#raw("pbrt") 没有考虑这种情况，这可能会在这个罕见的边界情况下造成轻微的采样效率损失。]

=== 9.1.5 BSDF

#raw("BxDF") 类的实现会在最适合完成该任务的局部着色坐标系中执行所有计算。相比之下，渲染算法工作在#emph[渲染空间]中（第 5.1.1 节）；因此，必须在某个位置执行这两个空间之间的变换。#raw("BSDF") 是围绕 #raw("BxDF") 的一个小型封装，负责处理这一变换。

```
<<BSDF Definition>>=
class BSDF {
  public:
    <<BSDF Public Methods>>
  private:
    <<BSDF Private Members>>
};
```

除了封装的 #raw("BxDF") 之外，#raw("BSDF") 还持有一个基于 #raw("Frame") 类的着色坐标框架。

```
<<BSDF Private Members>>=
BxDF bxdf;
Frame shadingFrame;
```

#figure(
  [
#image("/figures/Reflection_Models__pha09f03.svg", width: 110.1pt)
  ],
  caption: [图 9.3：由表面几何定义的几何法线 $bold(n)_(upright(g))$，以及由逐顶点法线和/或凹凸贴图给出的着色法线 $bold(n)_(upright(s))$，通常会为计算表面反射时对入射光照的积分界定不同的半球。必须谨慎处理这种不一致，否则可能会在图像中产生瑕疵。],
  numbering: none,
  gap: 8pt,
)

构造函数根据着色法线 $bold(n)_(upright(s))$ 和 $∂ upright(p) / ∂ u$，按照着色坐标系约定（图 9.3）初始化后者。

```
<<BSDF Public Methods>>=
BSDF() = default;
BSDF(Normal3f ns, Vector3f dpdus, BxDF bxdf)
    : bxdf(bxdf),
      shadingFrame(Frame::FromXZ(Normalize(dpdus), Vector3f(ns))) {}
```

默认构造函数会创建一个 #raw("BSDF")，其 #raw("bxdf") 的取值为 #raw("nullptr")；这对于表示本身不散射光的不同介质之间的界面很有用。#raw("operator bool()") 方法用于检查 #raw("BSDF") 是否表示真实的材质相互作用；若是如此，#raw("Flags()") 方法会进一步提供有关其高层属性的信息。

```
<<BSDF Public Methods>>+=
operator bool() const { return (bool)bxdf; }
BxDFFlags Flags() const { return bxdf.Flags(); }
```

#raw("BSDF") 提供了一些方法，用于转换到 #raw("BxDF") 所使用的反射坐标系，以及从该坐标系转换回来。

```
<<BSDF Public Methods>>+=
Vector3f RenderToLocal(Vector3f v) const { return shadingFrame.ToLocal(v); }
Vector3f LocalToRender(Vector3f v) const {
    return shadingFrame.FromLocal(v);
}
```

#raw("f()") 函数会执行所需的坐标框架转换，然后查询 #raw("BxDF")。当 #raw("wo") 方向恰好位于表面切平面内时，#raw("BxDF") 的实现中经常会产生非数值（NaN），这些值会继续传播，并最终可能污染渲染图像。#raw("BSDF") 通过立即返回取值为零的 #raw("SampledSpectrum") 来避免这种情况。

```
<<BSDF Public Methods>>+=
SampledSpectrum f(Vector3f woRender, Vector3f wiRender,
                  TransportMode mode = TransportMode::Radiance) const {
    Vector3f wi = RenderToLocal(wiRender), wo = RenderToLocal(woRender);
    if (wo.z == 0) return {};
    return bxdf.f(wo, wi, mode);
}
```

#raw("BSDF") 还提供了第二个模板化的 #raw("f()") 方法，其参数可以设为底层的 #raw("BxDF") 类型。如果调用者知道 #raw("BSDF::bxdf") 的具体类型，就可以直接调用这一变体，而无需使用上述方法中的动态方法分派。#raw("pbrt") 的波前渲染路径采用了这种方式：它会根据底层的 #raw("BxDF") 对求值进行分组，从而利用 GPU 上的向量化执行。这个专用版本的实现只需先将 #raw("BxDF") 转换为给定类型，然后调用其 #raw("f()") 方法。

```
<<BSDF Public Methods>>+=
template <typename BxDF>
SampledSpectrum f(Vector3f woRender, Vector3f wiRender,
                  TransportMode mode = TransportMode::Radiance) const {
    Vector3f wi = RenderToLocal(wiRender), wo = RenderToLocal(woRender);
    if (wo.z == 0) return {};
    const BxDF *specificBxDF = bxdf.CastOrNullptr<BxDF>();
    return specificBxDF->f(wo, wi, mode);
}
```

#raw("BSDF::Sample_f()") 方法同样会在将 $omega_(upright(o))$ 方向变换到局部坐标系后，把采样请求转发给 #raw("BxDF")。

```
<<BSDF Public Methods>>+=
pstd::optional<BSDFSample> Sample_f(
        Vector3f woRender, Float u, Point2f u2,
        TransportMode mode = TransportMode::Radiance,
        BxDFReflTransFlags sampleFlags = BxDFReflTransFlags::All) const {
    Vector3f wo = RenderToLocal(woRender);
    if (wo.z == 0 ||!(bxdf.Flags() & sampleFlags)) return {};
    <<Sample bxdf and return BSDFSample>>
}
```

如果 #raw("BxDF") 实现返回的采样值的 BSDF 或 PDF 为零，或者入射方向位于切平面内，那么该方法仍会返回一个未设置的采样值。这样，调用代码无需检查这些情况即可继续执行。

```
<<Sample bxdf and return BSDFSample>>=
pstd::optional<BSDFSample> bs = bxdf.Sample_f(wo, u, u2, mode, sampleFlags);
if (!bs || !bs->f || bs->pdf == 0 || bs->wi.z == 0)
    return {};
bs->wi = LocalToRender(bs->wi);
return bs;
```

#raw("BSDF::PDF()") 遵循相同的模式。

```
<<BSDF Public Methods>>+=
Float PDF(Vector3f woRender, Vector3f wiRender,
          TransportMode mode = TransportMode::Radiance,
          BxDFReflTransFlags sampleFlags = BxDFReflTransFlags::All) const {
    Vector3f wo = RenderToLocal(woRender), wi = RenderToLocal(wiRender);
    if (wo.z == 0) return 0;
    return bxdf.PDF(wo, wi, mode, sampleFlags);
}
```

我们省略了另外几个以 #raw("BxDF") 类型为参数的模板化 #raw("Sample_f()") 和 #raw("PDF()") 变体的定义。

最后，#raw("BSDF") 提供了一些 #raw("rho()") 方法来计算反射率，这些方法会将调用转发给其底层的 #raw("bxdf")。它们非常简单，因此这里不再给出。

== 9.2 漫反射

最简单的 BRDF 之一是兰伯特模型，它描述了一种将入射光照均匀散射到所有方向的完全漫反射表面。对于纸张或哑光漆等许多现实世界中的表面，这是一种合理的近似。兰伯特模型能够较好地刻画这类漫反射材料的行为，不过对于以掠射角入射的光，这种近似往往表现得更差，因为此时镜面反射会使实际反射明显偏离均匀分布。（第 9.6 节介绍的微表面模型可以解释这类效应。）

值得注意的是，由聚四氟乙烯（PTFE）粉末制成的表面是已知特别优秀的兰伯特反射体。正因如此，它们常用于实验室设备的校准。

```
<<DiffuseBxDF Definition>>=
class DiffuseBxDF {
  public:
    <<DiffuseBxDF Public Methods>>
  private:
    SampledSpectrum R;
};
```

构造函数接受一个取值范围为 $[0 , 1]$ 的反射率光谱 #raw("R")，用于指定入射光中被散射的比例。

```
<<DiffuseBxDF Public Methods>>=
DiffuseBxDF(SampledSpectrum R) : R(R) {}
```

反射分布函数只是一个常数，但它需要一个等于 $frac(1, pi)$ 的归一化因子，才能使总积分反射率等于 $R$。

#align(center)[$ integral_(cal(H)^(2) (bold(n))) f_(upright(r)) (upright(p) , omega_(upright(o)) , omega') cos theta' upright(d) omega' = integral_(0)^(2 pi) integral_(0)^(frac(pi, 2)) frac(R, pi) cos theta' sin theta' upright(d) theta' upright(d) phi.alt' = R . $]

经过这一修正后，#raw("f()") 的实现如下

```
<<DiffuseBxDF Public Methods>>+=
SampledSpectrum f(Vector3f wo, Vector3f wi, TransportMode mode) const {
    if (!SameHemisphere(wo, wi))
        return SampledSpectrum(0.f);
    return R * InvPi;
}
```

如果调用者指定不应对 BSDF 的反射分量进行采样，采样函数将返回无效的采样值。否则，它会从适当的分布中抽取一个方向，并通过一个 #raw("BSDFSample") 实例返回与采样相关的全部信息。

```
<<DiffuseBxDF Public Methods>>+=
pstd::optional<BSDFSample> Sample_f(
        Vector3f wo, Float uc, Point2f u, TransportMode mode,
        BxDFReflTransFlags sampleFlags = BxDFReflTransFlags::All) const {
    if (!(sampleFlags & BxDFReflTransFlags::Reflection))
        return {};
    <<Sample cosine-weighted hemisphere to compute wi and pdf>>
    return BSDFSample(R * InvPi, wi, pdf, BxDFFlags::DiffuseReflection);
}
```

在规范反射坐标系中工作可以大大简化核心采样步骤：具体而言，由 #raw("SampleCosineHemisphere()") 生成的方向可以直接使用，我们只需注意 #raw("wo") 和 #raw("wi") 位于同一个半球内，如 #raw("wo.z") 和 #raw("wi.z") 所示。

尽管兰伯特 BRDF 在整个半球上是均匀的，但 BSDF 是在光传输方程（1.1）的背景下进行采样的，其中 BSDF 会与入射辐射亮度以及一个余弦因子相乘。如果可能，#raw("BxDF") 最好在其采样分布中包含这个余弦因子；参见图 9.4，该图比较了针对 #raw("DiffuseBxDF") 的均匀半球采样与余弦加权半球采样。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__dragon-lambertian-uniform.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 均匀半球])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__dragon-lambertian-cosine.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 余弦半球])),
)
  ],
  caption: [图 9.4：兰伯特 BSDF 采样方法对比。两幅图像均使用每像素 4 个样本渲染。（a）均匀半球采样。（b）余弦加权半球采样。由于将余弦因子纳入了光传输方程的被积函数，在这个测试场景中，余弦加权半球采样在不增加计算成本的情况下，将均方误差（MSE）降低了 2.34 倍。],
  numbering: none,
  gap: 8pt,
)

```
<<Sample cosine-weighted hemisphere to compute wi and pdf>>=
Vector3f wi = SampleCosineHemisphere(u);
if (wo.z < 0) wi.z *= -1;
Float pdf = CosineHemispherePDF(AbsCosTheta(wi));
```

#raw("PDF()") 方法只需确保调用者已将反射纳入其感兴趣的散射类型，并且两个方向位于同一个半球内。

```
<<DiffuseBxDF Public Methods>>+=
Float PDF(Vector3f wo, Vector3f wi, TransportMode mode,
          BxDFReflTransFlags sampleFlags = BxDFReflTransFlags::All) const {
    if (!(sampleFlags & BxDFReflTransFlags::Reflection) ||
        !SameHemisphere(wo, wi))
        return 0;
    return CosineHemispherePDF(AbsCosTheta(wi));
}
```

== 9.3 镜面反射与透射

在讨论了具有完全均匀反射率的漫反射表面之后，我们现在转向另一个极端：只将光反射到一组离散方向中的镜面材料。本节将先回顾这类材料背后的物理原理，随后在第 9.4 节和第 9.5 节中介绍具体的 #raw("BxDF") 实现。

我们首先关注完全镜面表面。然而，许多现实世界中的材料在微观尺度上相当粗糙，这会对其反射行为产生深远影响。第 9.6 节和第 9.7 节将把我们对完全镜面情形的理解推广到这类粗糙表面微结构。

=== 9.3.1 物理原理

本书主要关注#emph[几何光学]，它描述辐射亮度沿光线的散射与传输。这是对光的波动本质的一种近似，尽管是一种非常出色的近似：可见光波的尺度（$∼ frac(1, 2) mu$m）与 #raw("pbrt") 中渲染的物体尺寸（$∼$ 毫米到米）相比可以忽略不计，因此波动现象通常不会在渲染图像中显现出来。

不过，为了理解和模拟光照射到表面时发生的事情，简要转向从波的角度对光进行更深入的认识是有帮助的。在整体的几何模拟中使用波动光学的结果通常是完全可行的，并且已经成为计算机图形学中的一种常见设计模式。

电磁理论将光描述为#emph[电场和磁场]的振荡。这是什么意思？这些术语指的是#emph[矢量场]，即一种方便的数学抽象，它为空间中的每个点赋予一个三维向量。这些向量描述了当这样的光波经过某个带电粒子周围时，该粒子会受到怎样的力。就我们的目的而言，只有电场值得关注，而会受到这种力影响的带电粒子是原子核周围的#emph[电子]。

当一束光到达表面时，它会激发构成该材料的原子中的电子，使它们开始快速振荡。这些运动的电荷会在电场中引发次级振荡，而这些振荡叠加后会发生相长干涉和相消干涉。这构成了原子反射光的主要机制，不过这一过程的具体细节会因原子类型以及原子与其他原子的结合方式不同而有很大差异。光的电磁理论将以下三类主要行为区分开来。

#emph[电介质]是一个庞大的类别，包括任何表现为电绝缘体的物质（无论是气态、液态还是固态），其中包括玻璃、水、矿物油和空气。在这类材料中，振荡的电子被牢固地束缚在各自的原子上。请注意，向水这样的液体中加入离子（例如食盐）可以使其具有导电性，但这与这种纯粹基于原子性质的分类无关。

第二类电#emph[导体]包括金属和金属合金，也包括石墨等半金属。部分电子可以在其原子晶格中自由移动；因此，入射电磁波引起的振荡可以使电子移动较长的距离。与此同时，电子在晶格中的迁移会以热的形式耗散一部分入射能量，导致光波在深入材料时被迅速吸收。完全吸收通常发生在材料顶部约 0.1 $mu$m 的范围内；因此只有极薄的金属薄膜才能透射可观的光量。我们在 #raw("pbrt") 中忽略这一效应，将金属表面视为不透明。

第三类#emph[半导体]，例如硅或锗，同时表现出电介质和导体的特性。例如，硅在可见光谱中呈现金属特性。同时，它在红外波段的透明性使其成为红外相机光学元件的绝佳材料。我们在 #raw("pbrt") 中并未显式考虑半导体，不过添加一个合适的 #raw("BxDF") 来处理它们相对容易。

=== 9.3.2 折射率

当入射光波激励一个电子时，该振荡会引发其自身的电磁振荡。这种再发射光的振荡相比原始波存在一个微小的延迟。固体材料中大量此类延迟的复合效应使得光波以低于原始光速的速度传播。

这种速度降低通常用#emph[折射率]（IOR）来概括。例如，折射率为 2 的材料以光速的一半传播光。常见材料的折射率在 1.0–2.5 之间，并且随光的波长而变化。我们将使用希腊字母 $eta$（读作“eta”）来表示这一量。

当光波遇到折射率发生突变的边界时，会产生显著的反射。例如，空气—金刚石界面的折射率差高达 2.42，会比折射率差约为 1.5 的空气—玻璃表面更具反射性。从这个意义上说，折射率为我们能够感知周围物体提供了主要的数学解释：这是因为它们的折射率与周围介质（例如空气）不同。$eta$ 的具体取值决定了表面的外观；因此，对该值的良好估计对于基于物理的渲染非常重要。

#figure(
  [
#text(size: 8.5pt)[
#table(
  columns: (1fr, 1fr,),
  align: (left + horizon,)*2,
  inset: 4pt,
  stroke: 0.4pt + luma(180),
  table.header([#strong[介质]], [#strong[折射率 $eta$]]),
  [真空], [1.0],
  [海平面处的空气], [1.00029],
  [冰], [1.31],
  [水（$20^(°)$C）], [1.333],
  [熔融石英], [1.46],
  [玻璃], [1.5–1.6],
  [蓝宝石], [1.77],
  [金刚石], [2.42],
)
]
  ],
  caption: [表 9.1：多种物体的折射率，即真空中的光速与介质中光速之比。这些量通常依赖于波长；表中数值是可见光波长范围内的平均值。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Reflection_Models__pha09f05.svg", width: 260.3pt)
  ],
  caption: [图 9.5：多种材料的波长相关折射率曲线图。在可见光波长范围内，它们的折射率变化都只有百分之几，但即便如此，在渲染图像中也是可见的。],
  numbering: none,
  gap: 8pt,
)

表 9.1 给出了若干电介质材料的折射率，图 9.5 展示了几种材料的波长相关折射率曲线。#raw("pbrt") 还包含多种材料的波长相关折射率，可以在场景描述文件中按名称引用；更多信息请参阅文件格式文档。

在下文中，我们假设所讨论表面两侧的折射率是已知的。我们首先回顾光在一次交互之后#emph[沿哪些方向]传播，这由镜面反射定律和斯涅尔定律描述。随后，我们讨论散射光中#emph[有多少]沿这些方向传播，这由菲涅耳方程给出。

=== 9.3.3 镜面反射定律

给定来自方向 $(theta_(upright(i)) , phi.alt_(upright(i)))$ 的入射光，它与完美镜面表面交互后的唯一反射方向 $(theta_(upright(r)) , phi.alt_(upright(r)))$ 很容易刻画：它与法线的夹角和入射方向相同，并绕法线旋转 $180^(°)$，即

#align(center)[$ theta_(upright(r)) = theta_(upright(i)) "且" phi.alt_(upright(r)) = phi.alt_(upright(i)) + pi . $]

这个方向也可以用向量运算而非角度来计算，这在后续实现中更为方便。为此，请注意表面法线、入射方向和出射方向都位于同一平面内。

我们可以把位于平面内的向量 $omega$ 分解为两个分量之和：一个平行于 $bold(n)$ 的分量，记作 $omega_(∥)$；另一个垂直于它的分量，记作 $omega_(⊤)$。这些向量很容易计算：如果 $bold(n)$ 和 $omega$ 已归一化，则 $omega_(∥)$ 为 $(cos theta) bold(n) = (bold(n) ⋅ omega) bold(n)$（图 9.6）。由于 $omega_(∥) + omega_(⊤) = omega$，

#align(center)[$ omega_(⊤) = omega - omega_(∥) = omega - (bold(n) ⋅ omega) bold(n) . $]

#figure(
  [
#image("/figures/Reflection_Models__pha09f06.svg", width: 154.8pt)
  ],
  caption: [图 9.6：向量 $omega$ 在法线 $bold(n)$ 上的平行投影由 $omega_(∥) = (cos theta) bold(n) = (bold(n) ⋅ omega) bold(n)$ 给出。垂直分量为 $omega_(⊤) = (sin theta) bold(n)$，但用 $omega_(⊤) = omega - omega_(∥)$ 计算更为简便。],
  numbering: none,
  gap: 8pt,
)

图 9.7 展示了计算反射方向 $omega_(upright(r))$ 的情形。可以看到，两个向量具有相同的 $omega_(∥)$ 分量，而 $omega_(upright(r) ⊤)$ 的值是 $omega_(upright(o) ⊤)$ 的相反数。因此，我们有

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, omega_(upright(r)) = omega_(upright(r) ⊤) + omega_(upright(r) ∥), = - omega_(upright(o) ⊤) + omega_(upright(o) ∥); , = - (omega_(upright(o)) - (bold(n) ⋅ omega_(upright(o))) bold(n)) + (bold(n) ⋅ omega_(upright(o))) bold(n); , = - omega_(upright(o)) + 2 (bold(n) ⋅ omega_(upright(o))) bold(n) .) $, text(size: 8.5pt)[( 9.1 )])

#figure(
  [
#image("/figures/Reflection_Models__pha09f07.svg", width: 180.0pt)
  ],
  caption: [图 9.7：由于角度 $theta_(upright(o))$ 和 $theta_(upright(r))$ 相等，完美反射方向 $omega_(upright(r) ∥)$ 的平行分量与入射方向的平行分量相同：$omega_(upright(r) ∥) = omega_(upright(o) ∥)$。其垂直分量就是入射方向垂直分量的相反数。],
  numbering: none,
  gap: 8pt,
)

#raw("Reflect()") 函数实现了这一计算。

```
<<Scattering Inline Functions>>=
Vector3f Reflect(Vector3f wo, Vector3f n) {
    return -wo + 2 * Dot(wo, n) * n;
}
```

=== 9.3.4 斯涅尔定律

在镜面界面上，方向为 $(theta_(upright(i)) , phi.alt_(upright(i)))$ 的入射光（相对于表面法线）会#emph[折射]为位于界面另一侧的唯一透射方向 $(theta_(upright(t)) , phi.alt_(upright(t)))$。这一过程的具体规律由#emph[斯涅尔定律]描述，它取决于界面两侧的方向和折射率 $eta_(upright(i))$ 与 $eta_(upright(t))$。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__dragon-specular-reflect.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 镜面反射])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__dragon-specular-transmit.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 镜面透射])),
)
  ],
  caption: [图 9.8：使用 (a) 完美镜面反射和 (b) 完美镜面透射渲染的龙模型。图 (b) 未包含外部和内部反射的效果；由此造成的能量损失产生了明显的暗区。#emph[（模型由 Christian Schüller 提供。）]],
  numbering: none,
  gap: 8pt,
)

斯涅尔定律指出

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ eta_(upright(i)) sin theta_(upright(i)) = eta_(upright(t)) sin theta_(upright(t)) "且" phi.alt_(upright(t)) = phi.alt_(upright(i)) + pi . $, text(size: 8.5pt)[( 9.2 )])

如果目标介质在光学上更致密（即 $eta_(upright(t)) > eta_(upright(i))$），这意味着折射光会向表面法线方向偏折。斯涅尔定律可以利用费马原理推导出来，本章末尾的一道练习将讨论这一推导。图 9.8 展示了理想镜面反射和透射的效果。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__transparent-machines-no-dispersion.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 恒定折射率])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__transparent-machines-dispersion.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 随波长变化的折射率])),
)
  ],
  caption: [图 9.9：渲染玻璃时的色散效应。(a) 使用恒定折射率渲染；(b) 使用根据玻璃测量数据得到的随波长变化的折射率渲染，这会使不同波长的光朝不同方向散射。因此，白色被分解开来，使其中各个波长的光变得清晰可辨。#emph[（场景由 Beeple 提供。）]],
  numbering: none,
  gap: 8pt,
)

折射率通常会随波长而变化；因此，由多个波长组成的光在两种不同介质的边界处会分裂成多个透射方向，这种效应称为#emph[色散]。棱镜将入射白光分解为各个光谱分量时，就可以看到这种效应。图 9.9 给出了一幅包含色散效果的渲染图像。

关于斯涅尔定律，一个有用的观察是：严格来说，它并不依赖于 $eta_(upright(i))$ 和 $eta_(upright(t))$ 的具体数值，而只依赖于它们的比值。换言之，该定律可以改写为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ sin theta_(upright(i)) = eta sin theta_(upright(t)) , $, text(size: 8.5pt)[( 9.3 )])

其中，#emph[相对折射率] $eta = frac(eta_(upright(t)), eta_(upright(i)))$ 表示光穿过界面时速度按何种比例降低。一般而言，我们将遵循这样的约定：相关定律和实现都基于这一相对量。

#figure(
  [
#image("/figures/Reflection_Models__pha09f10.svg", width: 167.0pt)
  ],
  caption: [图 9.10：镜面透射的几何关系。给定入射方向 $omega_(upright(i))$ 和表面法线 $bold(n)$，二者之间的夹角为 $theta_(upright(i))$，则镜面透射方向与表面法线之间的夹角为 $theta_(upright(t))$。这个方向 $omega_(upright(t))$ 可以通过斯涅尔定律求出其垂直分量 $omega_(upright(t) ⊤)$，再计算出 $omega_(upright(t) ∥)$ 以得到归一化结果 $omega_(upright(t))$。],
  numbering: none,
  gap: 8pt,
)

与镜面反射定律一样，下面推导这一关系更便于使用的向量形式，如图 9.10 所示。

上面的三角函数表达式与入射方向和透射方向的平行分量及垂直分量密切相关。例如，垂直分量的模等于相应仰角的正弦。由于这些方向都位于同一个反射平面内，式 (9.3) 可以改写为

#align(center)[$ omega_(upright(t) ⊤) = - frac(omega_(upright(i) ⊤), eta) . $]

等价地，由于 $omega_(⊤) = omega - omega_(∥)$，

#align(center)[$ omega_(upright(t) ⊤) = frac(- omega_(upright(i)) + (omega_(upright(i)) ⋅ bold(n)) bold(n), eta) . $]

平行分量指向 $- bold(n)$ 的方向，其模由 $cos theta_(upright(t))$ 给出，即

#align(center)[$ omega_(upright(t) ∥) = - cos theta_(upright(t)) bold(n) . $]

将以上各项结合起来，向量 $omega_(upright(t))$ 等于

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ omega_(upright(t)) = omega_(upright(t) ⊤) + omega_(upright(t) ∥) = - frac(omega_(upright(i)), eta) + [frac((omega_(upright(i)) ⋅ bold(n)), eta) - cos theta_(upright(t))] bold(n) . $, text(size: 8.5pt)[( 9.4 )])

函数 #raw("Refract()") 根据式 (9.4) 计算折射方向 #raw("wt")；其输入包括入射方向 #raw("wi")、与 #raw("wi") 位于同一半球的表面法线 #raw("n")，以及相对折射率 #raw("eta")。调整后的相对折射率可通过 #raw("*etap") 返回——稍后将讨论这一细节。该函数返回一个布尔值，用于指示是否成功计算出了折射方向。

```
<<Scattering Inline Functions>>+=
bool Refract(Vector3f wi, Normal3f n, Float eta, Float *etap,
             Vector3f *wt) {
    Float cosTheta_i = Dot(n, wi);
    <<Potentially flip interface orientation for Snell’s law>>
    <<Compute
cosine theta Subscript normal t
















 using Snell’s law>>
    *wt = -wi / eta + (cosTheta_i / eta - cosTheta_t) * Vector3f(n);
    <<Provide relative IOR along ray to caller>>
    return true;
}
```

该函数对相对折射率 #raw("eta") 的约定与前面的定义略有不同：它表示物体内部相对于外部的折射率之比，如表面法线 $bold(n)$ 所示；该法线为 $theta_(upright(i))$ 和 $theta_(upright(t))$ 等量的球坐标系提供了基准。

当入射光线位于物体#emph[内部]时，假设角度余弦为正，并使用关联入射光线与透射光线的相对折射率，那么这一约定就不再与我们之前对斯涅尔定律的使用方式兼容。我们会检测这种情况，并在需要时通过反转 #raw("n") 和 #raw("cosTheta_i") 的符号并交换折射率值来翻转界面，这等价于取相对折射率的倒数。图 9.11 展示了这一特殊情况。将这段逻辑直接包含在 #raw("Refract()") 中，可以方便它在渲染算法中的使用。

#figure(
  [
#image("/figures/Reflection_Models__pha09f11.svg", width: 148.1pt)
  ],
  caption: [图 9.11：方向 $omega$ 与几何表面法线之间夹角 $theta$ 的余弦，可用于判断该方向是指向表面外部（与法线位于同一半球）还是表面内部。在标准反射坐标系中，这项测试只需检查方向向量的 $z$ 分量。这里，$omega$ 位于上半球，其余弦为正值；而 $omega'$ 位于下半球。],
  numbering: none,
  gap: 8pt,
)

```
<<Potentially flip interface orientation for Snell’s law>>=
if (cosTheta_i < 0) {
    eta = 1 / eta;
    cosTheta_i = -cosTheta_i;
    n = -n;
}
```

有时，#raw("Refract()") 的调用者需要知道沿光线的相对折射率，同时处理光线从物体内部射入的情况。为了便于获取这一信息，如果提供了指针 #raw("etap")，我们会将更新后的 #raw("eta") 值存入其中。

```
<<Provide relative IOR along ray to caller>>=
if (etap)
    *etap = eta;
```

我们尚未解释应如何计算透射角 $theta_(upright(t))$ 的余弦。它可以由式 (9.3) 和恒等式 $sin^(2) theta + cos^(2) theta = 1$ 推导得到，结果为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ cos theta_(upright(t)) = sqrt(1 - frac(sin^(2) theta_(upright(i)), eta^(2))) . $, text(size: 8.5pt)[( 9.5 )])

下面的代码片段实现了这一计算。

```
<<Compute cosine theta Subscript normal t using Snell’s law>>=
Float sin2Theta_i = std::max<Float>(0, 1 - Sqr(cosTheta_i));
Float sin2Theta_t = sin2Theta_i / Sqr(eta);
<<Handle total internal reflection case>>
Float cosTheta_t = SafeSqrt(1 - sin2Theta_t);
```

我们必须处理一个潜在的复杂情况：当光射入光学上#emph[较不]致密的介质（即 $eta_(upright(t)) < eta_(upright(i))$）时，界面在某些角度下会变成理想反射面，从而没有光被透射。这种称为#emph[全内反射]的特殊情况出现在 $theta_(upright(i))$ 大于#emph[临界角] $theta_(upright(c)) = sin^(-1) (1 / eta)$ 时，此时式 (9.5) 中平方根函数的参数变为#emph[负数]。对于空气—玻璃界面，这大约发生在 $42^(°)$ 时。在游泳池内很容易亲身体验全内反射：从水下观察空气—水界面时，会看到一个醒目的圆形图案，它将外部的折射视图与泳池内部的纯反射视图分隔开来，而这个圆恰好对应于 $theta_(upright(c))$ 的观察角。

发生全内反射时，折射方向 #raw("*wt") 没有定义，函数会返回 #raw("false") 来表明这一点。

```
<<Handle total internal reflection case>>=
if (sin2Theta_t >= 1)
    return false;
```

=== 9.3.5 菲涅耳方程

前两个小节讨论了光与镜面材料相互作用后会传播到#emph[何处]。现在我们转向#emph[有多少]光会沿各个方向传播的问题。

在两种折射率不同的材料边界处，光通常既会被反射，也会被透射，不过对于导体，透射会迅速衰减。为了实现物理上准确的渲染，我们必须考虑反射光和透射光各自所占的比例；这一比例依赖于方向，因此无法用每个表面固定的缩放常数来表示。#emph[菲涅耳方程]是麦克斯韦方程组在光滑表面上的解，它给出了反射光所占的精确比例。

回想一下，我们在第 4.1 节中有意忽略了偏振效应。尽管如此，为了以电磁学框架中自然呈现的形式表达菲涅耳方程，我们仍须简要说明偏振是如何表示的。

在表面上，区分偏振垂直（“$⊤$”）或平行（“$∥$”）于入射面（包含入射方向和表面法线的平面）的波是很方便的做法。这样做不失一般性，因为任何入射波的偏振态都可以建模为这两种正交振荡的叠加。

菲涅耳方程将反射波的#emph[振幅]（$E_(upright(r))$）与已知振幅的入射波（$E_(upright(i))$）联系起来。这些振幅之比取决于镜面界面的属性，即由折射率值 $eta_(upright(i))$ 和 $eta_(upright(t))$ 以及入射光线的角度 $theta_(upright(i))$ 来指定。此外，平行偏振波和垂直偏振波的反射率不同，这正是存在#emph[两个]方程的原因：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, r_(∥), = frac(E_(upright(r))^(∥), E_(upright(i))^(∥)) = frac(eta_(upright(t)) cos theta_(upright(i)) - eta_(upright(i)) cos theta_(upright(t)), eta_(upright(t)) cos theta_(upright(i)) + eta_(upright(i)) cos theta_(upright(t))) ,; r_(⊤), = frac(E_(upright(r))^(⊤), E_(upright(i))^(⊤)) = frac(eta_(upright(i)) cos theta_(upright(i)) - eta_(upright(t)) cos theta_(upright(t)), eta_(upright(i)) cos theta_(upright(i)) + eta_(upright(t)) cos theta_(upright(t))) .) $, text(size: 8.5pt)[( 9.6 )])

（透射光的仰角 $theta_(upright(t))$ 由斯涅尔定律确定。）

与斯涅尔定律一样，只有#emph[相对折射率] $eta = frac(eta_(upright(t)), eta_(upright(i)))$ 才是重要的，因此我们更倾向于使用等价的表达式

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ r_(∥) = frac(eta cos theta_(upright(i)) - cos theta_(upright(t)), eta cos theta_(upright(i)) + cos theta_(upright(t))) , r_(⊤) = frac(cos theta_(upright(i)) - eta cos theta_(upright(t)), cos theta_(upright(i)) + eta cos theta_(upright(t))) . $, text(size: 8.5pt)[( 9.7 )])

在波动光学的框架下，我们关心的量是反射波的振幅和相位。相比之下，#raw("pbrt") 以几何方式模拟光，我们关心的是波所携带的总#emph[功率]，它由振幅的平方给出。

将这一变换与无偏振光的假设相结合，就得到了#emph[菲涅耳反射率]，它表示平行振荡和垂直振荡的平均值：

#align(center)[$ F_(upright(r)) = frac(1, 2) (r_(∥)^(2) + r_(⊤)^(2)) . $]

电介质、导体和半导体都遵循同样的菲涅耳方程。在常见的电介质情形下，还有额外的简化机会；因此先定义专门的电介质求值例程是合理的。我们将在 9.3.6 节讨论更一般的情形。

函数 #raw("FrDielectric()") 根据电介质界面的相对折射率 $eta$ 和角度余弦 $cos theta_(upright(i))$（分别通过参数 #raw("cosTheta_i") 和 #raw("eta") 提供），计算该界面的无偏振菲涅耳反射。

```
<<Fresnel Inline Functions>>=
Float FrDielectric(Float cosTheta_i, Float eta) {
    cosTheta_i = Clamp(cosTheta_i, -1, 1);
    <<Potentially flip interface orientation for Fresnel equations>>
    <<Compute
cosine theta Subscript normal t
















 for Fresnel equations using Snell’s law>>
    Float r_parl = (eta * cosTheta_i - cosTheta_t) /
                   (eta * cosTheta_i + cosTheta_t);
    Float r_perp = (cosTheta_i - eta * cosTheta_t) /
                   (cosTheta_i + eta * cosTheta_t);
    return (Sqr(r_parl) + Sqr(r_perp)) / 2;
}
```

回顾一下，我们对斯涅尔定律的数值实现中包含了一个代码片段 \<\<Potentially flip interface orientation for Snell’s law\>\>，用于实现如下约定：#raw("eta") 始终表示由表面法线确定的、从物体内部到外部的相对折射率。我们在 #raw("FrDielectric()") 中也加入了类似的步骤，以使这两个函数彼此保持一致。

```
<<Potentially flip interface orientation for Fresnel equations>>=
if (cosTheta_i < 0) {
    eta = 1 / eta;
    cosTheta_i = -cosTheta_i;
}
```

被省略的片段 \<\<Compute $cos theta_(upright(t))$ for Fresnel equations using Snell’s law\>\> 与之前讲解过的片段 \<\<Compute $cos theta_(upright(t))$ using Snell’s law\>\> 基本相同，只有一处小差别：在全内反射的情况下，前一个片段会返回计算折射方向失败。而在这里，我们必须改为返回反射率值 1，以表明所有散射都通过反射分量发生。

=== 9.3.6 导体的菲涅耳方程

刻画导体的反射行为还涉及一个额外的变化：折射率变成了复数！其实部如前所述描述光速的减慢。新加入的虚部则刻画光在深入材料内部时的衰减。这种衰减发生得非常迅速，以至于对反射分量也有显著影响；因此，即使我们对光的透射部分不感兴趣，也必须把它考虑进去。

复数的出现在这个阶段可能显得有违直觉。最好把它们视为在基于电磁学的推导中所使用的一种便利的数学工具；它们利用了虚指数运算会产生带正弦分量的复值这一性质：

#align(center)[$ upright(e)^(upright(i) x) = cos x + upright(i) sin x . $]

入射光和出射光通常用#emph[平面波]来建模，它描述了一个随时间和沿波传播方向的距离 $z$ 而变化的振荡电场。例如，这种波振幅的空间变化可以用指数函数 $E (z) = upright(e)^(- upright(i) alpha eta z)$ 来表示，其指数中包含虚数单位 $upright(i)$。值 $alpha$ 表示空间频率，$eta$ 是折射率。只有该场的实部才有意义，它等于 $frak(upright(R)) [E (z)] = cos (alpha eta z)$。换言之，平面波描述了一种在材料中不受阻碍地传播的正弦振荡，这正是透明电介质中的预期行为。

不过，请注意当加入一个负的虚部分量时会发生什么。按照标准约定，复折射率定义为 $eta - upright(i) k$，其中 $eta$ 保留原来的含义，而 $k > 0$ 项现在会导致随介质内深度 $z$ 增加的指数衰减，即 $frak(upright(R)) [E (z)] = upright(e)^(- alpha z k) cos (alpha eta z)$。因此，$k$ 被称为#emph[吸收系数]。尽管它表面上类似于 11.1 节中定义的体积吸收系数，但这两种过程发生的尺度截然不同，不应混淆。

#figure(
  [
#image("/figures/Reflection_Models__pha09f12.svg", width: 224.0pt)
  ],
  caption: [图 9.12：金的吸收系数与折射率。此图展示了金的吸收系数 $k$ 和折射率 $eta$ 随光谱变化的数值，其中横轴为以纳米为单位的波长。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Reflection_Models__killeroo-gold.jpg", width: 455.0pt)
  ],
  caption: [图 9.13：金色表面的 Killeroo。这里使用 #raw("ConductorBxDF") 渲染 killeroo 模型。关于决定其外观的吸收系数和折射率，请参见图 9.12 的曲线图。#emph[（Killeroo 模型由 headus/Rezard 提供。）]],
  numbering: none,
  gap: 8pt,
)

图 9.12 展示了金的折射率和吸收系数的曲线图；二者都是随波长变化的量。图 9.13 展示了使用金属材质渲染的模型。

菲涅耳方程的一个奇妙之处在于，这两个看似简单的公式涵盖了所有主要类别的材质行为，包括电介质、导体和半导体。在后两种情形下，只需使用复数运算来求值这些方程即可。#raw("FrComplex()") 函数实现了这一变化。它接受入射方向的角度余弦，以及通过复数除法得到的相对折射率 $eta = frac(eta_(upright(t)), eta_(upright(i)))$。

```
<<Fresnel Inline Functions>>+=
Float FrComplex(Float cosTheta_i, pstd::complex<Float> eta) {
    using Complex = pstd::complex<Float>;
    cosTheta_i = Clamp(cosTheta_i, 0, 1);
    <<Compute complex
cosine theta Subscript normal t
















 for Fresnel equations using Snell’s law>>
    Complex r_parl = (eta * cosTheta_i - cosTheta_t) /
                     (eta * cosTheta_i + cosTheta_t);
    Complex r_perp = (cosTheta_i - eta * cosTheta_t) /
                     (cosTheta_i + eta * cosTheta_t);
    return (pstd::norm(r_parl) + pstd::norm(r_perp)) / 2;
}
```

与 #raw("FrDielectric()") 相比，实现中的主要变化是将 #raw("Float") 的类型替换为 #raw("pstd::complex<Float>")。函数 #raw("pstd::norm(x)") 计算模的平方，即复平面上从原点到点 $mono("x")$ 的距离的平方。

使用斯涅尔定律计算 $cos theta_(upright(t))$ 揭示了另一个奇特的不同之处：由于对 $eta$ 的依赖，这个值现在通常带有虚部分量，从而失去了它原本作为透射角余弦的含义。

```
<<Compute complex cosine theta Subscript normal t for Fresnel equations using Snell’s law>>=
Float sin2Theta_i = 1 - Sqr(cosTheta_i);
Complex sin2Theta_t = sin2Theta_i / Sqr(eta);
Complex cosTheta_t = pstd::sqrt(1 - sin2Theta_t);
```

这在菲涅耳方程的情形下是符合预期的——在吸收材料中计算实际的透射角更为复杂，而我们在 #raw("pbrt") 中回避了这种情况（回想一下，导体被假定为不透明的）。

在对偏振建模时，复数在菲涅耳方程中发挥着更大的作用：回想一下，当平方根下的数变为负数时，我们据此判断发生了全内反射，而这在实数运算中是没有意义的。采用复数运算后，就可以成功计算这个虚数平方根。所得复数 $r_(∥)$ 和 $r_(⊤)$ 相对于复平面原点的角度编码了一个延迟（也称为#emph[相位]），它会影响平行偏振波与垂直偏振波叠加后反射波的偏振状态。还值得注意的是，存在多种不同的符号约定——例如，根据平面波定义的不同，导体折射率的虚部 #raw("k") 可以为正，也可以为负。有些资料还会改变 $r_(∥)$ 分量的符号。这些微妙细节是考虑偏振的渲染器中常见的错误来源，但对于 #raw("pbrt") 而言无需担心，因为它只需要反射波的振幅。

在使用前面几个小节中定义的辅助函数讨论 #raw("BxDF")s 之前，我们先围绕 #raw("FrComplex()") 定义一个便捷的包装函数。它接受一个随光谱变化的复折射率，该折射率被拆分为 #raw("eta") 和 #raw("k")，并对其进行 #raw("NSpectrumSamples") 次求值。

```
<<Fresnel Inline Functions>>+=
SampledSpectrum FrComplex(Float cosTheta_i, SampledSpectrum eta,
                          SampledSpectrum k) {
    SampledSpectrum result;
    for (int i = 0; i < NSpectrumSamples; ++i)
        result[i] = FrComplex(cosTheta_i,
                              pstd::complex<Float>(eta[i], k[i]));
    return result;
}
```

== 9.4 导体 BRDF

介绍完相关的物理原理后，我们现在来实现一种 BRDF，用于模拟电介质（例如空气或水）与导体（例如抛光金属表面）之间界面上的镜面反射。我们首先关注光滑情形，随后在第 9.6 节中将该实现推广到粗糙界面。

```
<<ConductorBxDF Definition>>=
class ConductorBxDF {
  public:
    <<ConductorBxDF Public Methods>>
  private:
    <<ConductorBxDF Private Members>>
};
```

#raw("ConductorBxDF") 的内部状态由折射率的实部（#raw("eta")）和虚部（#raw("k")）组成。此外，该实现还需要一个微表面分布，以统计方式描述其粗糙度。#raw("TrowbridgeReitzDistribution") 类负责处理这里的细节。此处未列出的构造函数以这些字段作为输入，并将它们存储在 #raw("ConductorBxDF") 实例中。

```
<<ConductorBxDF Private Members>>=
TrowbridgeReitzDistribution mfDistrib;
SampledSpectrum eta, k;
```

我们暂时避开所有关于微表面的讨论，本节只介绍#emph[ effectively smooth ]的情形，即表面完全光滑，或者足够接近完全光滑，因而可以按光滑表面建模。#raw("TrowbridgeReitzDistribution") 提供了一个 #raw("EffectivelySmooth()") 方法来指示这种情形，此时微表面分布不再发挥任何作用。#raw("ConductorBxDF::Flags()") 方法相应地返回 #raw("BxDFFlags")。

```
<<ConductorBxDF Public Methods>>=
BxDFFlags Flags() const {
    return mfDistrib.EffectivelySmooth() ? BxDFFlags::SpecularReflection :
        BxDFFlags::GlossyReflection;
}
```

导体 BRDF 建立在两个物理概念之上：镜面反射定律为每条光线指定一个特定的反射方向，而菲涅耳方程则确定反射光的占比。其余的光会折射进入导体，并在其中迅速被吸收并转化为热。

令 $F_(upright(r)) (omega)$ 表示给定方向 $omega$ 的非偏振菲涅耳反射率（它只取决于该方向与表面法线 $bold(n)$ 之间的夹角 $theta$）。由于镜面反射定律表明 $theta_(upright(r)) = theta_(upright(o))$，因此有 $F_(upright(r)) (omega_(upright(r))) = F_(upright(r)) (omega_(upright(o)))$。于是，我们需要一个满足以下条件的 BRDF $f_(upright(r))$

#align(center)[$ L_(upright(o)) (omega_(upright(o))) = integral_(cal(H)^(2) (bold(n))) f_(upright(r)) (omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) = F_(upright(r)) (omega_(upright(r))) L_(upright(i)) (omega_(upright(r))) , $]

其中，$omega_(upright(r)) = upright(R) (omega_(upright(o)) , bold(n))$ 是 $omega_(upright(o))$ 关于表面法线 $bold(n)$ 反射后的镜面反射向量。这样的 BRDF 可以利用狄拉克 δ 分布来构造，该分布表示一个无限尖锐的信号。回顾第 8.1 节，δ 分布具有如下有用性质

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral f (x) delta (x - x_(0)) upright(d) x = f (x_(0)) . $, text(size: 8.5pt)[( 9.8 )])

一种初步设想是使用 δ 函数，将入射方向限制为镜面反射方向 $omega_(upright(r))$。这会得到如下 BRDF

#align(center)[$ f_(upright(r)) (omega_(upright(o)) , omega_(upright(i))) = delta (omega_(upright(i)) - omega_(upright(r))) F_(upright(r)) (omega_(upright(i))) . $]

尽管这看起来很有吸引力，但将其代入散射方程，即式 (4.14)，会暴露出一个问题：

#align(center)[$ mat(delim: #none, align: #left, L_(upright(o)) (omega_(upright(o))), = integral_(cal(H)^(2) (bold(n))) delta (omega_(upright(i)) - omega_(upright(r))) F_(upright(r)) (omega_(upright(i))) L_(upright(i)) (omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)); , = F_(upright(r)) (omega_(upright(r))) L_(upright(i)) (omega_(upright(r))) abs(cos theta_(upright(r))) .) $]

这是不正确的，因为其中多出了一个因子 $cos theta_(upright(r))$。不过，我们可以除去这个因子，从而得到完美镜面反射的正确 BRDF：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) = F_(upright(r)) (omega_(upright(r))) frac(delta (omega_(upright(i)) - omega_(upright(r))), abs(cos theta_(upright(r)))) . $, text(size: 8.5pt)[( 9.9 )])

#raw("ConductorBxDF") 方法中的 #raw("Sample_f()") 方法实现了式 (9.9)。

```
<<ConductorBxDF Public Methods>>+=
pstd::optional<BSDFSample>
Sample_f(Vector3f wo, Float uc, Point2f u, TransportMode mode,
         BxDFReflTransFlags sampleFlags = BxDFReflTransFlags::All) const {
    if (!(sampleFlags & BxDFReflTransFlags::Reflection)) return {};
    if (mfDistrib.EffectivelySmooth()) {
        <<Sample perfect specular conductor BRDF>>
    }
    <<Sample rough conductor BRDF>>
}
```

注意，与标准函数相比，狄拉克 δ 分布需要特殊处理。尤其是，除非采样概率本身也是 δ 分布，否则成功在峰值处采得一个点的概率为零。换言之，必须使用该分布来确定采样位置。

由于在反射坐标系中表面法线 $bold(n)_(upright(g))$ 为 $(0 , 0 , 1)$，完美镜面反射方向的方程 (9.1) 可以大幅简化；只需取反 $x$ 和 $y$ 分量即可计算出该方向，而无需调用 #raw("Reflect()")（不过粗糙情形将需要使用此函数）。

```
<<Sample perfect specular conductor BRDF>>=
Vector3f wi(-wo.x, -wo.y, wo.z);
SampledSpectrum f = FrComplex(AbsCosTheta(wi), eta, k) / AbsCosTheta(wi);
return BSDFSample(f, wi, 1, BxDFFlags::SpecularReflection);
```

按照第 9.1.2 节中关于 δ 分布 BSDF 的讨论，返回的 #raw("BSDFSample") 中的 PDF 值被设为 1。遵循该节概述的其他约定，在光滑情形下 BRDF 求值始终返回零，因为其他采样方法无法到达镜面峰值。

```
<<ConductorBxDF Public Methods>>+=
SampledSpectrum f(Vector3f wo, Vector3f wi, TransportMode mode) const {
    if (!SameHemisphere(wo, wi)) return {};
    if (mfDistrib.EffectivelySmooth()) return {};
    <<Evaluate rough conductor BRDF>>
}
```

同样的约定也适用于 #raw("PDF()") 方法。

```
<<ConductorBxDF Public Methods>>+=
Float PDF(Vector3f wo, Vector3f wi, TransportMode mode,
          BxDFReflTransFlags sampleFlags) const {
    if (!(sampleFlags & BxDFReflTransFlags::Reflection)) return 0;
    if (!SameHemisphere(wo, wi)) return 0;
    if (mfDistrib.EffectivelySmooth()) return 0;
    <<Evaluate sampling PDF of rough conductor BRDF>>
}
```

缺失的三个片段——\<\<Sample rough conductor BRDF\>\>、\<\<Evaluate rough conductor BRDF\>\> 和 \<\<Evaluate sampling PDF of rough conductor BRDF\>\>——将在第 9.6 节中给出。

== 9.5 电介质 BSDF

在电介质情形下，相对折射率为实数，并且除了反射之外还必须考虑镜面透射。#raw("DielectricBxDF") 负责处理光滑界面和粗糙界面下的这种情况。

图 9.14 展示了一个抽象模型的图像，该模型使用 #raw("BxDF") 来模拟玻璃材质。

#figure(
  [
#image("/figures/Reflection_Models__transparent-machines-glass.jpg", width: 455.0pt)
  ],
  caption: [图 9.14：当镜面反射的 BRDF 和镜面透射的 BTDF 使用电介质的菲涅耳公式进行调制时，反射量与透射量随角度变化的真实变化规律会使玻璃呈现出视觉上准确的 representation。#emph[（场景由 Beeple 提供。）]],
  numbering: none,
  gap: 8pt,
)

```
<<DielectricBxDF Definition>>=
class DielectricBxDF {
  public:
    <<DielectricBxDF Public Methods>>
  private:
    <<DielectricBxDF Private Members>>
};
```

构造函数接受一个取值为 #raw("Float") 的参数 #raw("eta") 和一个微表面分布 #raw("mfDistrib")。对于会使光色散到不同方向的随光谱变化的折射率，处理方式是随机采样一个要追踪的波长，然后实例化相应的 #raw("DielectricBxDF")。第 10.5.1 节会更详细地讨论这一主题。

```
<<DielectricBxDF Public Methods>>=
DielectricBxDF(Float eta, TrowbridgeReitzDistribution mfDistrib)
    : eta(eta), mfDistrib(mfDistrib) {}
```

```
<<DielectricBxDF Private Members>>=
Float eta;
TrowbridgeReitzDistribution mfDistrib;
```

#raw("Flags()") 方法处理三种不同的情况。第一种情况是电介质界面#emph[折射率匹配]——也就是说，界面两侧的折射率相等（此时 $eta = 1$）——此时光只会发生透射。否则，在另外两种情况下，BSDF 同时具有反射分量和透射分量。在这两种情况下，#raw("TrowbridgeReitzDistribution") 的 #raw("EffectivelySmooth()") 方法会区分镜面散射和光泽散射。

```
<<DielectricBxDF Public Methods>>+=
BxDFFlags Flags() const {
    BxDFFlags flags = (eta == 1) ? BxDFFlags::Transmission :
                      (BxDFFlags::Reflection | BxDFFlags::Transmission);
    return flags | (mfDistrib.EffectivelySmooth() ? BxDFFlags::Specular
                                                  : BxDFFlags::Glossy);
}
```

#raw("Sample_f()") 方法必须在采样完美镜面反射和完美镜面透射之间作出选择。和前面一样，我们推迟对粗糙表面的处理，目前只讨论完美镜面情形。

```
<<DielectricBxDF Method Definitions>>=
pstd::optional<BSDFSample>
DielectricBxDF::Sample_f(Vector3f wo, Float uc, Point2f u,
        TransportMode mode, BxDFReflTransFlags sampleFlags) const {
    if (eta == 1 || mfDistrib.EffectivelySmooth()) {
        <<Sample perfect specular dielectric BSDF>>
    } else {
        <<Sample rough dielectric BSDF>>
    }
}
```

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__transparent-machines-fresnel-sample-bad.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 等概率])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__transparent-machines-fresnel-sample-good.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 使用菲涅耳进行采样])),
)
  ],
  caption: [图 9.15：使用 #raw("DielectricBxDF") 渲染的玻璃物体。(a) 在每次散射事件中以相等概率在镜面反射和透射之间进行选择。(b) 根据菲涅耳方程的值确定选择概率，这也是 #raw("Sample_f()") 方法所采用的做法。按照各散射模式的贡献比例在它们之间进行选择，可以减少对低贡献路径的追踪，从而显著降低误差。],
  numbering: none,
  gap: 8pt,
)

由于电介质同时具有反射和透射特性，采样方案必须在这两个分量之间随机选择，这会影响密度函数。虽然原则上任何离散分布都是可接受的，但从蒙特卡洛方差的角度来看，一种高效的做法是按照这两个分量的贡献比例进行采样——也就是说，与菲涅耳反射率 #raw("R") 及其互补的透射率 #raw("1-R") 成正比。图 9.15 展示了这种采样方式相比反射与透射各占一半时的优势。

```
<<Sample perfect specular dielectric BSDF>>=
Float R = FrDielectric(CosTheta(wo), eta), T = 1 - R;
<<Compute probabilities pr and pt for sampling reflection and transmission>>
if (uc < pr / (pr + pt)) {
    <<Sample perfect specular dielectric BRDF>>
} else {
    <<Sample perfect specular dielectric BTDF>>
}
```

由于可以通过 #raw("sampleFlags") 参数有选择地启用或禁用 BSDF 分量，分量选择基于经过调整的概率 #raw("pr") 和 #raw("pt")，它们已将这一因素考虑在内。

```
<<Compute probabilities pr and pt for sampling reflection and transmission>>=
Float pr = R, pt = T;
if (!(sampleFlags & BxDFReflTransFlags::Reflection)) pr = 0;
if (!(sampleFlags & BxDFReflTransFlags::Transmission)) pt = 0;
if (pr == 0 && pt == 0)
    return {};
```

在最常见的反射与透射都被采样的情况下，BSDF 值和采样概率都包含公共因子 #raw("R") 或 #raw("T")，在取二者比值时会相互抵消。因此，所有被采样的光线最终贡献相同，而菲涅耳因子则体现在反射光线与透射光线的相对比例上。

综合以上内容，下面这段代码与对应的片段 \<\<Sample perfect specular conductor BRDF\>\> 相比，唯一的改动就是加入了采样的离散概率。

```
<<Sample perfect specular dielectric BRDF>>=
Vector3f wi(-wo.x, -wo.y, wo.z);
SampledSpectrum fr(R / AbsCosTheta(wi));
return BSDFSample(fr, wi, pr / (pr + pt), BxDFFlags::SpecularReflection);
```

镜面透射的处理方式类似，只是使用折射后的光线方向作为 #raw("wi")。相应 BTDF 的方程与完美镜面反射的情形（方程 (9.9)）类似，但有一个额外的微妙技术细节：取决于折射率 $eta$，折射会在角度域中压缩或扩展辐射亮度，实现中必须对 #raw("ft") 进行缩放以考虑这一点。这一修正并不改变场景中的辐射功率总量——它只是刻画了同样的功率被包含在不同的立体角中。在双向渲染算法中，这一步骤的细节取决于传播方向，因此我们将对应的片段 \<\<Account for non-symmetry with transmission to different medium\>\> 推迟到 9.5.2 节再作介绍。

```
<<Sample perfect specular dielectric BTDF>>=
<<Compute ray direction for specular transmission>>
SampledSpectrum ft(T / AbsCosTheta(wi));
<<Account for non-symmetry with transmission to different medium>>
return BSDFSample(ft, wi, pt / (pr + pt),
                  BxDFFlags::SpecularTransmission, etap);
```

函数 #raw("Refract()") 通过斯涅尔定律计算折射方向 #raw("wi")，在全内反射的情况下会失败。原则上这不应发生：透射情形以概率 #raw("T") 被采样，而在全内反射时该概率为零。然而，由于浮点舍入误差，这里偶尔会出现不一致的情况。我们通过返回一个无效样本来处理这一边界情形。

```
<<Compute ray direction for specular transmission>>=
Vector3f wi;
Float etap;
bool valid = Refract(wo, Normal3f(0, 0, 1), eta, &etap, &wi);
if (!valid) return {};
```

与 #raw("ConductorBxDF") 一样，当界面光滑且所有散射均为完美镜面时，#raw("f()") 方法返回零。

```
<<DielectricBxDF Method Definitions>>+=
SampledSpectrum DielectricBxDF::f(Vector3f wo, Vector3f wi,
                                  TransportMode mode) const {
    if (eta == 1 || mfDistrib.EffectivelySmooth())
        return SampledSpectrum(0.f);
    <<Evaluate rough dielectric BSDF>>
}
```

同样，如果 BSDF 用 delta 分布表示，则返回的 PDF 值为零。

```
<<DielectricBxDF Method Definitions>>+=
Float DielectricBxDF::PDF(Vector3f wo, Vector3f wi, TransportMode mode,
          BxDFReflTransFlags sampleFlags) const {
    if (eta == 1 || mfDistrib.EffectivelySmooth())
        return 0;
    <<Evaluate sampling PDF of rough dielectric BSDF>>
}
```

缺失的三个片段——\<\<Sample rough dielectric BSDF\>\>、\<\<Evaluate rough dielectric BSDF\>\> 和 \<\<Evaluate sampling PDF of rough dielectric BSDF\>\>——将在 9.7 节中给出。

=== 9.5.1 薄电介质 BSDF

电介质界面很少单独出现：一种特别常见的配置涉及两个相邻的折射率变化，它们是光滑的、局部平行的且互为可逆的——即相对折射率为 $eta$ 的界面与具有其倒数 $1 / eta$ 的对应界面。例子包括窗户中的平板玻璃和亚克力玻璃，或用于密封和保存食物的塑料薄膜。

由于这两个界面在空间上相互靠近，而横向尺寸较大，这一重要的特殊情形被称为#emph[薄电介质]。当入射光在两个独立界面上分裂为反射分量和透射分量时，它会经历一个递归的散射过程，使部分光被束缚在两个界面之间（不过随着反射次数不断增加，这部分能量会逐渐衰减）。

虽然一般电介质内部的散射过程可能令人望而生畏，但对于满足上述简化条件的界面对（即这样的薄电介质），其内部发生的事情可以用简单的解析解完整描述。#raw("pbrt") 提供了一个名为 #raw("ThinDielectricBxDF") 的专用 BSDF，它利用这些洞见来高效地表示无穷多次内部相互作用。它还允许用单个界面来表示这类表面，从而省去了在两个表面之间追踪光线路径的光线求分开销。

```
<<ThinDielectricBxDF Definition>>=
class ThinDielectricBxDF {
  public:
    <<ThinDielectricBxDF Public Methods>>
  private:
    Float eta;
};
```

这个 #raw("BxDF") 的唯一参数是内部介质的相对折射率。

```
<<ThinDielectricBxDF Public Methods>>=
ThinDielectricBxDF(Float eta) : eta(eta) {}
```

由于这个 #raw("BxDF") 只建模完美镜面散射，它的 #raw("f()") 和 #raw("PDF()") 方法都直接返回零，因此这里不再列出。

#figure(
  [
#image("/figures/Reflection_Models__pha09f16.svg", width: 266.2pt)
  ],
  caption: [图 9.16：薄平板电介质介质中的光路。一条入射光线（红色）引发玻璃板（蓝色）内部的无穷散射过程。在每次散射事件中，都有一部分光得以逃逸，导致被束缚的能量逐次衰减。],
  numbering: none,
  gap: 8pt,
)

薄电介质 BSDF 的理论可以追溯到 Stokes（1860）的开创性工作，他研究了光在玻璃板堆叠中的传播。图 9.16 展示了只涉及单块玻璃板的最常见情形：一条入射光线（红色）以 $R$ 和 $T = 1 - R$ 的比例分别反射和透射。当透射光线到达底部界面时，根据互易性，它以相同的比例反射和透射。这一过程无限重复。

当然，第一次交互之后的光线相对于入射点会发生偏移。由于#emph[薄]电介质的假设，这种空间偏移被认为是可忽略的；只有反射或透射光的总量才是重要的。通过这一简化，可以将无穷多次散射事件的效果聚合为对反射率和透射率因子的简单修正。

考虑从顶层反射出去的路径。它们的总反射率 $R'$ 由一个几何级数给出，该级数可以转换为显式形式：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ R' = R + T R T + T R R R T + ⋯ = R + frac(T^(2) R, 1 - R^(2)) . $, text(size: 8.5pt)[( 9.10 )])

一个类似的级数给出了透射光的量，但根据能量守恒，它也可以简单地计算为 $T' = 1 - R'$。图 9.17 绘出了 $R'$ 和 $R$ 随入射角 $theta$ 变化的曲线。与单次菲涅耳交互相比，第二个界面的作用是增加了总体反射量。

#figure(
  [
#image("/figures/Reflection_Models__pha09f17.svg", width: 310.3pt)
  ],
  caption: [图 9.17：菲涅耳界面与薄电介质的反射率。该图比较了由菲涅耳方程 (9.6) 确定的、$eta = 1.5$ 的单个电介质界面的反射率，与根据方程 (9.10) 得到的匹配薄电介质的反射率。],
  numbering: none,
  gap: 8pt,
)

#raw("Sample_f()") 方法计算 $R'$ 和 $T'$ 系数，然后像 #raw("DielectricBxDF") 那样计算采样反射和透射的概率，并复用相应的代码片段。

```
<<ThinDielectricBxDF Public Methods>>+=
pstd::optional<BSDFSample>
Sample_f(Vector3f wo, Float uc, Point2f u, TransportMode mode,
         BxDFReflTransFlags sampleFlags) const {
    Float R = FrDielectric(AbsCosTheta(wo), eta), T = 1 - R;
    <<Compute R and T accounting for scattering between interfaces>>
    <<Compute probabilities pr and pt for sampling reflection and transmission>>
    if (uc < pr / (pr + pt)) {
        <<Sample perfect specular dielectric BRDF>>
    } else {
        <<Sample perfect specular transmission at thin dielectric interface>>
    }
}
```

更新后的反射和透射系数可以用方程 (9.10) 轻松计算，但在 $R = 1$ 的情况下需要注意避免除以零。

```
<<Compute R and T accounting for scattering between interfaces>>=
if (R < 1) {
    R += Sqr(T) * R / (1 - Sqr(R));
    T = 1 - R;
}
```

该方法的实现还复用了用于采样完美镜面反射的 #raw("DielectricBxDF") 片段，并继承了计算得到的 #raw("R") 值。透射情形与 #raw("DielectricBxDF") 略有不同，因为透射方向只需将 #raw("wo") 取反即可。

```
<<Sample perfect specular transmission at thin dielectric interface>>=
Vector3f wi = -wo;
SampledSpectrum ft(T / AbsCosTheta(wi));
return BSDFSample(ft, wi, pt / (pr + pt), BxDFFlags::SpecularTransmission);
```

=== 9.5.2 非对称散射与折射

#figure(
  [
#image("/figures/Reflection_Models__snells-window.jpg", width: 455.0pt)
  ],
  caption: [图 9.18：斯涅尔窗。在游泳池水下向上看时，天空只能透过一个圆形窗口看到，因为超过临界角的光线不会发生折射。在这个窗口之外，只能看到池底的反射。],
  numbering: none,
  gap: 8pt,
)

所有基于物理的 BRDF 都是对称的：互换入射方向和出射方向不会改变函数的值。然而，BTDF 通常并非如此。BTDF 的非对称性源于这样一个事实：当光折射进入折射率高于入射介质折射率的材料时，能量会被压缩到更小的一组角度中；反之，当光沿相反方向传播时，能量则会被扩展。例如，在平静的露天游泳池中从水下仰望天空，就很容易亲眼看到这种效应。由于超过临界角（水为 $∼ 48.6^(°)$）的光线不可能发生折射，入射光所在的整个半球会被压缩到该半球中一个小得多的子集内，而该子集覆盖了其余的角度集合（图 9.18）。因此，沿确实发生折射的光线，辐射亮度必须增大，才能在光穿过界面时保持能量守恒。

#figure(
  [
#image("/figures/Reflection_Models__pha09f19.svg", width: 143.8pt)
  ],
  caption: [图 9.19：在折射率不同的介质边界处，透射辐射亮度的缩放因子是两个折射率之比的平方。直观地说，这可以理解为：透射会使辐射亮度对应的微分立体角受到压缩或扩展。],
  numbering: none,
  gap: 8pt,
)

更正式地说，考虑入射辐射亮度到达两个介质之间的边界，二者的折射率分别为 $eta_(upright(i))$ 和 $eta_(upright(o))$（图 9.19）。暂且假设所有入射光都被透射，则透射的微分通量为

#align(center)[$ upright(d)^(2) upright(Phi)_(upright(o)) = upright(d)^(2) upright(Phi)_(upright(i)) . $]

根据辐射亮度的定义，即式 (4.3)，等价地有

#align(center)[$ L_(upright(o)) cos theta_(upright(o)) upright(d) A upright(d) omega_(upright(o)) = L_(upright(i)) cos theta_(upright(i)) upright(d) A omega_(upright(i)) . $]

将立体角展开为球面角，可得

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(o)) cos theta_(upright(o)) upright(d) A sin theta_(upright(o)) upright(d) theta_(upright(o)) upright(d) phi.alt_(upright(o)) = L_(upright(i)) cos theta_(upright(i)) upright(d) A sin theta_(upright(i)) upright(d) theta_(upright(i)) upright(d) phi.alt_(upright(i)) . $, text(size: 8.5pt)[( 9.11 )])

对斯涅尔定律，即式 (9.2)，关于 $theta$ 求导，可得到如下有用关系

#align(center)[$ eta_(upright(o)) cos theta_(upright(o)) upright(d) theta_(upright(o)) = eta_(upright(i)) cos theta_(upright(i)) upright(d) theta_(upright(i)) , $]

或

#align(center)[$ frac(cos theta_(upright(o)) upright(d) theta_(upright(o)), cos theta_(upright(i)) upright(d) theta_(upright(i))) = frac(eta_(upright(i)), eta_(upright(o))) . $]

将斯涅尔定律和这一关系代入式 (9.11)，然后化简，可得

#align(center)[$ L_(upright(o)) eta_(upright(i))^(2) upright(d) phi.alt_(upright(o)) = L_(upright(i)) eta_(upright(o))^(2) upright(d) phi.alt_(upright(i)) . $]

最后，$upright(d) phi.alt_(upright(i)) = upright(d) phi.alt_(upright(o))$，由此得到入射辐射亮度与透射辐射亮度之间的最终关系：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(o)) = L_(upright(i)) frac(eta_(upright(o))^(2), eta_(upright(i))^(2)) . $, text(size: 8.5pt)[( 9.12 )])

因此，BTDF 满足的对称关系为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ eta_(upright(o))^(2) f_(upright(t)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) = eta_(upright(i))^(2) f_(upright(t)) (upright(p) , omega_(upright(i)) , omega_(upright(o))) . $, text(size: 8.5pt)[( 9.13 )])

非对称散射对于双向光传输算法尤其成问题，因为这类算法会从相机和光源两端出发采样光路。如果不考虑非对称性，这些算法就可能产生错误结果，因为它们的设计从根本上依赖于对称性原理。

我们称，从光源开始采样的光路携带#emph[重要性]，而从相机开始的光路携带辐射亮度。这些术语对应于路径起点处记录的量。对于重要性传输，除非采取特殊措施，否则 BSDF 的入射方向和出射方向参数将会被（错误地）互换。

因此，我们定义#emph[伴随 BSDF] $f^(∗)$，它唯一的作用是以互换后的参数来计算原始 BSDF：

#align(center)[$ f^(∗) (upright(p) , omega_(upright(o)) , omega_(upright(i))) = f (upright(p) , omega_(upright(i)) , omega_(upright(o))) . $]

所有基于重要性传输的采样步骤都使用 BSDF 的伴随形式，而不使用其原始形式。#raw("pbrt") 中的大多数 BSDF 都是对称的，因此 $f$ 与 $f^(∗)$ 实际上没有区别。不过，非对称情形需要额外处理。

#raw("TransportMode") 枚举用于告知这类非对称 BSDF 当前传输的量，使其能够在伴随形式和非伴随形式之间正确切换。

```
<<TransportMode Definition>>=
enum class TransportMode { Radiance, Importance };
```

于是，伴随 BTDF 为

#align(center)[$ f_(upright(t))^(∗) (upright(p) , omega_(upright(o)) , omega_(upright(i))) = f_(upright(t)) (upright(p) , omega_(upright(i)) , omega_(upright(o))) = frac(eta_(upright(i))^(2), eta_(upright(o))^(2)) f_(upright(t)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) , $]

它有效地抵消了式 (9.12) 中的缩放因子。

借助这些方程，现在可以补全 #raw("DielectricBxDF") 的求值与采样方法实现中最后缺失的部分。每当辐射亮度跨越折射边界进行传输时，我们都会应用式 (9.12) 中的缩放因子。对于重要性传输，我们使用伴随 BTDF；根据式 (9.12) 与式 (9.13) 的组合，它不含该缩放因子。

```
<<Account for non-symmetry with transmission to different medium>>=
if (mode == TransportMode::Radiance)
    ft /= Sqr(etap);
```

== 9.6 使用微表面理论描述粗糙度

前面对 #raw("ConductorBxDF") 和 #raw("DielectricBxDF") 的讨论只考虑了完美镜面情形，其中材料之间的界面被假定为理想光滑，没有任何粗糙度或其他表面缺陷。然而，许多现实材料在微观尺度上是粗糙的，这会影响它们反射或透射光的方式。

现在，我们转向使用#emph[微表面理论]对这些 #raw("BxDF") 进行推广。该理论将粗糙表面建模为一组称为#emph[微表面]的小表面片。假定每个微表面都非常小，以至于相机无法分辨。尽管尺寸很小，它们却可能对散射光的角分布产生深远影响。图 9.20 展示了一个相对粗糙的表面和一个由微表面构成、光滑得多的表面的剖面。我们用#emph[宏观表面]指代原始的粗尺度表面（例如由 #raw("Shape") 表示的表面），用#emph[微观表面]指代基于微表面的精细尺度几何。

#figure(
  [
#image("/figures/Reflection_Models__pha09f20.svg", width: 288.0pt)
  ],
  caption: [图 9.20：微表面模型通常由一个函数描述，该函数给出微表面法线 $omega_(upright(m))$ 相对于表面法线 $bold(n)$ 的分布。(a) 微表面法线的变化越大，表面就越粗糙。(b) 光滑表面的微表面法线变化相对较小。],
  numbering: none,
  gap: 8pt,
)

值得注意的是，#raw("pbrt") 原则上无需借助微表面理论就已经能够渲染粗糙表面：用户可以直接创建包含这类微观尺度表面变化的极高分辨率三角网格，并使用完美镜面 #raw("BxDF") 对其进行渲染。这种方法存在两个根本问题：

- #emph[存储与光线追踪效率：]用三角几何表示微观尺度粗糙度需要数量惊人的三角形预算。存储并对如此庞大的场景进行光线追踪的开销高得令人望而却步。

- #emph[蒙特卡洛采样效率：]完美镜面散射分布的一个根本问题是它们包含狄拉克 δ 项，这使得无法对 BSDF 求值（其 #raw("f()") 方法返回零，因此 BSDF 采样成为唯一受支持的操作）。这会使#emph[光源采样]策略（第 12.1 节）无法使用，而这类策略对蒙特卡洛渲染的效率至关重要。



微面元理论的一个关键洞见在于，大量微面元可以通过统计方式高效建模，因为决定观测到的散射效果的只是它们的整体行为。（第11章中采用了类似的统计物理方法，以避免存储构成参与介质的巨量小粒子所需的巨大开销。）这种方法同时解决了上述两个问题：基于微面元理论的BSDF模型不需要显式存储微几何结构，并且用平滑分布取代了无限尖峰的狄拉克δ项，从而实现更高效的蒙特卡洛采样。

#figure(
  [
#image("/figures/Reflection_Models__pha09f21.svg", width: 266.8pt)
  ],
  caption: [图 9.21：使用微面元反射模型时需要考虑的三个重要几何效应。(a) #emph[遮蔽（Masking）]：由于被另一个微面元遮挡，感兴趣的微面元对观察者不可见。(b) #emph[阴影（Shadowing）]：类似地，光线无法到达该微面元。(c) #emph[互反射（Interreflection）]：光线在到达观察者之前在微面元之间多次反弹。],
  numbering: none,
  gap: 8pt,
)

与微面元几何结构相关的若干因素会影响它们对光的散射方式（图9.21）：例如，一个微面元可能被遮挡（“遮蔽”）或处于相邻微面元的阴影中，并且入射光可能在微面元之间发生互反射。广泛使用的微面元BSDF忽略了互反射，并使用具有高效求值过程的统计近似来建模其余的遮蔽和阴影效应。

微面元模型的两个主要组成部分是面元的统计分布表示，以及描述单个微面元如何散射光的BSDF。对于后者，#raw("pbrt")支持完美镜面导体和电介质，尽管原则上也可以采用其他选择。给定这两个要素，就可以确定由微表面产生的聚合BSDF。

=== 9.6.1 微面元分布

微几何结构主要通过表面法线的变化影响散射，这是表面法线在斯涅尔定律和镜面反射定律中占据核心地位的结果。在假设光源和观察者相对于微面元尺度足够远的前提下，精确的表面轮廓对遮蔽和阴影的影响较小，我们将在9.6.2节中对此进行研究。目前，我们的重点是#emph[微面元分布]，它根据表面法线受到的影响来表示粗糙度。

我们将宏表面的一小块区域记为$upright(d) A$。对应的微表面$upright(d) A_(mu)$是通过沿宏表面法线$bold(n)$位移宏表面而得到的，这意味着微表面的垂直投影恰好覆盖宏表面：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral_(upright(d) A_(mu)) (omega_(upright(m)) (upright(p)) ⋅ bold(n)) upright("dp") = integral_(upright(d) A) upright("dp") , $, text(size: 8.5pt)[( 9.14 )])

其中$omega_(upright(m)) (upright(p))$指定了$upright(p)$处的微面元法线。然而，如前所述，跟踪海量微面元的朝向是不切实际的。

因此我们转向统计方法：#emph[微面元分布函数]$D (omega_(upright(m)))$给出具有表面法线$omega_(upright(m))$的微面元的相对微分面积。例如，一个完美光滑的表面在原始表面法线方向上有一个狄拉克δ峰，即$D (omega_(upright(m))) = delta (omega_(upright(m)) - bold(n))$。该函数通常在标准反射坐标系中表示，其中$bold(n) = (0 , 0 , 1)$。

转换到方向域后，方程(9.14)提供了一个有用的归一化条件，确保特定的微面元分布在物理上是合理的，如图9.22所示。

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral_(cal(H)^(2) (bold(n))) D (omega_(upright(m))) (omega_(upright(m)) ⋅ bold(n)) upright(d) omega_(upright(m)) = integral_(cal(H)^(2) (bold(n))) D (omega_(upright(m))) cos theta_(upright(m)) upright(d) omega_(upright(m)) = 1 . $, text(size: 8.5pt)[( 9.15 )])

#figure(
  [
#image("/figures/Reflection_Models__pha09f22.svg", width: 113.2pt)
  ],
  caption: [图 9.22：给定表面$upright(d) A$上的一个微分面积，微面元法线分布函数$D (omega_(upright(m)))$必须归一化，使得该区域上方微面元的投影面积等于$upright(d) A$。],
  numbering: none,
  gap: 8pt,
)

最常见的微面元分布类型是#emph[各向同性]的，这也使得聚合BSDF是各向同性的。回顾一下，各向同性BSDF的局部散射行为在表面绕宏观表面法线旋转时不发生变化。在各向同性的情况下，球坐标参数化$omega_(upright(m)) = (theta_(upright(m)) , phi.alt_(upright(m)))$得到的分布仅依赖于仰角$theta_(upright(m))$。

相比之下，各向异性的微面元分布还依赖于方位角$phi.alt_(upright(m))$，以捕捉表面粗糙度的方向性变化。许多现实世界的材料是各向异性的：例如，轧制或铣削的钢表面具有与挤压方向对齐的沟槽。将这种材料的平整薄片绕表面法线旋转会导致明显的变化，例如间接观察到的光源的反射轮廓。拉丝金属是一个极端的例子：其微面元分布从几乎单一方向变化到几乎在半球上均匀分布。

多年来，人们提出了许多微面元分布的函数表示。对一个截断椭球体的几何分析引出了由Trowbridge和Reitz（1975）提出的最广泛使用的分布之一，其中概念上的微表面由大量椭球状凸起组成。#footnote[同一个模型也由Walter等人（2007）独立推导得出，他们将其命名为“GGX”。]沿其不同的半轴缩放时，椭球可以呈现出多种形态，包括球形、煎饼形和雪茄形的表面。只需研究单个代表性椭球上表面法线的密度即可，该密度存在解析解：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ D (omega_(upright(m))) = frac(1, pi alpha_(x) alpha_(y) cos^(4) theta_(upright(m)) (1 + tan^(2) theta_(upright(m)) (frac(cos^(2) phi.alt_(upright(m)), alpha_(x)^(2)) + frac(sin^(2) phi.alt_(upright(m)), alpha_(y)^(2))))^(2)) . $, text(size: 8.5pt)[( 9.16 )])

该方程假设椭球的半轴与着色坐标系对齐，两个变量$1 / alpha_(x) , 1 / alpha_(y) > 0$的倒数编码了沿两个切向轴应用的缩放变换。当$alpha_(x) , alpha_(y) ≈ 0$时，椭球被拉伸到这样一种程度，以至于它基本上坍缩成一个平面，聚合BSDF近似于完美镜面材质。对于较大的值（例如$alpha_(x) , alpha_(y) ≈ 0.3$），椭球状凸起引入了显著的法线变化，模糊了反射光和透射光的方向分布。当$alpha_(x) = alpha_(y)$时，方位角依赖性消失，模型变为各向同性。

与其他微面元分布相比，Trowbridge–Reitz模型的一个特征是其长尾：当$omega_(upright(m))$接近掠射构型（$theta_(m) → 90^(°)$）时，微面元密度衰减得相对较慢。这与许多现实世界表面的特性吻合得很好。参见图9.23，其中给出了该分布以及另一种常用微面元分布函数的图形。

#figure(
  [
#image("/figures/Reflection_Models__pha09f23.png", width: 455.0pt)
  ],
  caption: [图 9.23：各向同性的Beckmann–Spizzichino和Trowbridge–Reitz微面元分布函数作为$theta$的函数在$alpha = 0.5$时的图形。注意，Trowbridge–Reitz在$theta$取较大值时具有更高的尾部。],
  numbering: none,
  gap: 8pt,
)

#raw("TrowbridgeReitzDistribution")类封装了在蒙特卡洛渲染器中使用该微面元分布所需的状态和功能。

```
<<TrowbridgeReitzDistribution Definition>>=
class TrowbridgeReitzDistribution {
  public:
    <<TrowbridgeReitzDistribution Public Methods>>
  private:
    <<TrowbridgeReitzDistribution Private Members>>
};
```

```
<<TrowbridgeReitzDistribution Public Methods>>=
TrowbridgeReitzDistribution(Float alpha_x, Float alpha_y)
    : alpha_x(alpha_x), alpha_y(alpha_y) {}
```

```
<<TrowbridgeReitzDistribution Private Members>>=
Float alpha_x, alpha_y;
```

#raw("D()")方法是对方程(9.16)的相当直接的转录，并对数值边界情况做了一些额外处理。

```
<<TrowbridgeReitzDistribution Public Methods>>+=
Float D(Vector3f wm) const {
    Float tan2Theta = Tan2Theta(wm);
    if (IsInf(tan2Theta)) return 0;
    Float cos4Theta = Sqr(Cos2Theta(wm));
    Float e = tan2Theta * (Sqr(CosPhi(wm) / alpha_x) +
                           Sqr(SinPhi(wm) / alpha_y));
    return 1 / (Pi * alpha_x * alpha_y * cos4Theta * Sqr(1 + e));
}
```

即便采取了这些预防措施，在粗糙度极低时，仍往往会出现涉及无穷大值或非数值的问题。更好的做法是将这类表面视为完全光滑，并退回到前面讨论过的专用实现。#raw("EffectivelySmooth()") 方法会针对这种情况检测 $alpha$ 值。

```
<<TrowbridgeReitzDistribution Public Methods>>+=
bool EffectivelySmooth() const {
    return std::max(alpha_x, alpha_y) < 1e-3f;
}
```

=== 9.6.2 遮蔽函数

仅有微表面分布还不足以构造一个有效的能量守恒 BSDF。从某个特定方向观察时，只有一部分微表面可见，必须将这一点考虑在内，以避免出现不符合物理的能量增加。具体而言，微表面可能因为背向观察者而被#emph[遮蔽]，也可能被其他微表面遮挡。我们再次采用统计平均的方式来刻画这一效应，而不是追踪实际微观表面的各项性质。

回顾式 (9.15)，其中指出，沿表面法线 $bold(n)$ 进行正投影时，微表面与宏观表面占据相同的面积。#emph[遮蔽函数] $G_(1) (omega , omega_(upright(m)))$ 将这一结论推广到了其他投影方向 $omega$。稍后我们将讨论如何推导 $G_(1)$，这里先假定它存在。该函数给出了法线为 $omega_(upright(m))$ 的微表面中，从方向 $omega$ 可见的比例，因此它对所有参数都满足 $0 ≤ G_(1) (omega , omega_(upright(m))) ≤ 1$。

#figure(
  [
#image("/figures/Reflection_Models__pha09f24.svg", width: 172.2pt)
  ],
  caption: [图 9.24：从观察者或光源的角度看，表面上的一个微分面积为 $upright(d) A cos theta$，其中 $cos theta$ 是入射方向与表面法线之间的夹角。可见微表面的投影面积（粗线）也必须等于 $upright(d) A cos theta$；遮蔽函数 $G_(1)$ 给出了 $upright(d) A$ 上微表面总面积中在给定方向上可见的比例。],
  numbering: none,
  gap: 8pt,
)

图 9.24 展示了式 (9.15) 的斜向推广，其左侧对微表面进行积分，并计算它们沿 $omega$ 正投影后的面积。取最大值是为了忽略背向的微表面，而 $G_(1)$ 则用于计入其他面片造成的遮蔽。右侧表示宏观表面的相对大小，它会按因子 $cos theta$ 缩小。

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral_(cal(H)^(2) (bold(n))) D (omega_(upright(m))) G_(1) (omega , omega_(upright(m))) max (0 , omega ⋅ omega_(upright(m))) upright(d) omega_(upright(m)) = omega ⋅ bold(n) = cos theta . $, text(size: 8.5pt)[( 9.17 )])

我们预期，物理上合理的微表面分布 $D (omega_(upright(m)))$（本例中为 Trowbridge–Reitz 分布）与遮蔽函数 $G_(1) (omega , omega_(upright(m)))$ 的组合应当满足这个方程。遗憾的是，仅凭微表面分布本身并没有施加足够的约束，无法确定某个特定的 $G_(1) (omega , omega_(upright(m)))$；有无穷多个函数可以满足式 (9.17) 中的约束。要缩小这一庞大的可能性集合，还需要更多关于具体表面高度轮廓的信息。

此时通常会采用一种近似：如果假设表面上不同点的高度和法线#emph[统计独立]，那么从概念上讲，这种材料就从连续的表面变成了一锅悬浮在空间中的不透明小表面碎片汤（因此得名“微表面”）。这一简化带来的结果是，除了必须忽略背向面片这一约束（$omega ⋅ omega_(upright(m)) > 0$）之外，遮蔽与微观表面法线 $omega_(upright(m))$ 无关。于是，遮蔽项可以移到式 (9.17) 的积分号外：

#align(center)[$ G_(1) (omega) integral_(cal(H)^(2) (bold(n))) D (omega_(upright(m))) max (0 , omega ⋅ omega_(upright(m))) upright(d) omega_(upright(m)) = cos theta , $]

将其整理后即可求得 $G_(1) (omega)$：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ G_(1) (omega) = frac(cos theta, integral_(cal(H)^(2) (bold(n))) D (omega_(upright(m))) max (0 , omega ⋅ omega_(upright(m))) upright(d) omega_(upright(m))) . $, text(size: 8.5pt)[( 9.18 )])

这就是#emph[史密斯近似]。尽管这一简化相当激进，但事实证明，它与对随机生成的表面微观结构进行散射的暴力模拟以及真实世界测量结果都吻合良好。

对于各种常见的微表面分布 $D (omega_(upright(m)))$，式 (9.18) 中的积分都有解析解，其中包括 Trowbridge–Reitz 模型。在实践中，遮蔽函数通常用一个辅助函数 $upright(Lambda) (omega)$ 来表示；当在斜率域中推导遮蔽时，该函数会自然出现。这样做有一些好处，我们很快就会看到，因此我们也采用同样的方法，将 $G_(1)$ 与 $upright(Lambda)$ 关联如下：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ G_(1) (omega) = frac(1, 1 + upright(Lambda) (omega)) . $, text(size: 8.5pt)[( 9.19 )])

#raw("Lambda()") 方法用于计算这个函数。

```
<<TrowbridgeReitzDistribution Public Methods>>+=
Float G1(Vector3f w) const { return 1 / (1 + Lambda(w)); }
```

在高度不相关的假设下，对于 Trowbridge–Reitz 分布，$upright(Lambda) (omega)$ 有如下解析解：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(Lambda) (omega) = frac(sqrt(1 + alpha^(2) tan^(2) theta) - 1, 2) , $, text(size: 8.5pt)[( 9.20 )])

其中 $alpha$ 表示各向同性的表面粗糙度。各向异性的推广基于这样一个观察：各向异性意味着微观表面会根据 $1 / alpha_(x)$ 和 $1 / alpha_(y)$ 在切向方向上进行缩放。一条不与 $x$ 轴或 $y$ 轴对齐的一维射线 $omega$ 会观察到介于这两个极端之间的不同缩放量。相应的插值粗糙度为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ alpha = sqrt(alpha_(x)^(2) cos^(2) phi.alt + alpha_(y)^(2) sin^(2) phi.alt) . $, text(size: 8.5pt)[( 9.21 )])

各向异性遮蔽会采用上述 $alpha$ 定义，并复用各向同性的 $upright(Lambda)$。本章末尾的“延伸阅读”部分提供了有关这些步骤的更多细节。#raw("Lambda()") 函数实现了一般情况下的式 (9.20)。

```
<<TrowbridgeReitzDistribution Public Methods>>+=
Float Lambda(Vector3f w) const {
    Float tan2Theta = Tan2Theta(w);
    if (IsInf(tan2Theta)) return 0;
    Float alpha2 = Sqr(CosPhi(w) * alpha_x) + Sqr(SinPhi(w) * alpha_y);
    return (std::sqrt(1 + alpha2 * tan2Theta) - 1) / 2;
}
```

#figure(
  [
#image("/figures/Reflection_Models__spheres-aniso.jpg", width: 455.0pt)
  ],
  caption: [图 9.25：使用（左）各向异性微表面分布和（右）各向同性分布渲染的球体。请注意各向异性模型产生的不同镜面高光形状。这里我们使用球体而不是龙，是因为这类各向异性模型依赖于表面上全局一致的切向量集合，才能以合理的方式确定各向异性的方向。],
  numbering: none,
  gap: 8pt,
)

图 9.25 比较了两个球体在模拟远处环境的光源照明下，分别采用各向同性和各向异性微表面模型时的外观。

图 9.26 展示了 Trowbridge–Reitz 的 $G_(1) (omega)$ 函数在若干 $alpha$ 值下的曲线。可以看到，该函数在定义域的大部分区域都接近 1，但在掠射角处会降为 0，此时遮蔽效应占据主导。增大表面粗糙度（即增大 $alpha$ 的值）会使该函数下降得更快。

#figure(
  [
#image("/figures/Reflection_Models__pha09f26.png", width: 455.0pt)
  ],
  caption: [图 9.26：Trowbridge–Reitz 分布的遮蔽函数 $G_(1) (omega)$。增大表面粗糙度（增大 $alpha$ 的值）会使该函数更快下降到 0。],
  numbering: none,
  gap: 8pt,
)

=== 9.6.3 遮蔽-阴影函数

BSDF 是一个包含两个方向参数的函数，而每个方向都会受到表面微观结构造成的遮挡效应影响。对于观察方向和光照方向，这些效应分别称为#emph[遮蔽]和#emph[阴影]。为了同时处理这两种情况，必须将遮蔽函数 $G_(1)$ 推广为#emph[遮蔽-阴影函数] $G$，它给出了某个微分面积内同时从 $omega_(upright(o))$ 和 $omega_(upright(i))$ 两个方向可见的微表面比例。

我们知道，$G_(1) (omega_(upright(o)))$ 给出了从方向 $omega_(upright(o))$ 可见的微表面比例，而 $G_(1) (omega_(upright(i)))$ 给出了从方向 $omega_(upright(i))$ 可见的比例。如果假设遮蔽与阴影是统计独立的事件，那么这些概率可以直接相乘：

#align(center)[$ G (omega_(upright(o)) , omega_(upright(i))) = G_(1) (omega_(upright(o))) G_(1) (omega_(upright(i))) . $]

然而，这种独立性假设是一种相当激进的近似，往往会高估阴影和遮蔽的程度。这可能会在渲染图像中产生不理想的暗区。

我们转而采用一种近似，它考虑了这样一个性质：相对于宏观表面高度越高的微表面，越有可能同时从 $omega_(upright(i))$ 和 $omega_(upright(o))$ 方向被观察到。如果微表面的高度服从正态分布，那么可以推导出一个不那么保守的、考虑基于高度的相关性的 $G$ 模型：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ G (omega_(upright(o)) , omega_(upright(i))) = frac(1, 1 + upright(Lambda) (omega_(upright(o))) + upright(Lambda) (omega_(upright(i)))) . $, text(size: 8.5pt)[( 9.22 )])

$G$ 的双向形式基于先前定义的 #raw("Lambda()") 函数来实现该方程。

```
<<TrowbridgeReitzDistribution Public Methods>>+=
Float G(Vector3f wo, Vector3f wi) const {
    return 1 / (1 + Lambda(wo) + Lambda(wi));
}
```

=== 9.6.4 对可见法线分布进行采样

基于微表面理论的高效渲染，关键在于我们能否确定某条特定入射光线所遇到的微表面——本质上，这一操作必须模拟与表面微观结构求交的过程。幸运的是，得益于其随机化的定义，我们并不需要真正执行光线追踪：被相交的微表面服从一个已知的统计分布，该分布取决于粗糙度和入射光线的方向。

回顾式 (9.17) 中的归一化准则：当从仰角为 $theta$ 的给定方向 $omega$ 观察时，可见微表面的集合（等式左边）与底层宏观表面（等式右边）占据相同的面积：

#align(center)[$ integral_(cal(H)^(2) (bold(n))) D (omega_(upright(m))) G_(1) (omega) max (0 , omega ⋅ omega_(upright(m))) upright(d) omega_(upright(m)) = cos theta . $]

光线与某一特定微表面相交的概率与其可见面积成正比；因此该方程可以看作概括了应当使用的分布。将两边同除以 $cos theta$ 后，左边的积分等于 1——换句话说，它变成了一个归一化的密度 $D_(omega) (omega_(upright(m)))$，我们称之为#emph[可见法线]分布：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ D_(omega) (omega_(upright(m))) = frac(G_(1) (omega), cos theta) D (omega_(upright(m))) max (0 , omega ⋅ omega_(upright(m))) . $, text(size: 8.5pt)[( 9.23 )])

它描述了朝前的法线的投影面积，其中包含遮蔽函数的第一项给出了一个依赖于 $omega$ 的归一化因子。方法 #raw("D()") 用于计算该密度函数。

```
<<TrowbridgeReitzDistribution Public Methods>>+=
Float D(Vector3f w, Vector3f wm) const {
    return G1(w) / AbsCosTheta(w) * D(wm) * AbsDot(w, wm);
}
```

接下来的两个微表面 BSDF 将依赖按此密度对微表面法线 $omega_(upright(m))$ 进行采样的能力。此时，通常的做法是对式 (9.23) 应用逆变换法（第 2.3 节）来构建采样算法，但这会导致一个相当复杂且近似的算法：问题之一在于核心的求逆步骤没有解析解。我们转而采用一种简单的几何方法，利用微表面的定义——即由许多相同的截断球体或椭球体排列而成。

在实现采样例程之前，我们先快速处理返回相应 PDF 的方法，它只是 #raw("D()") 方法的另一个名字。

```
<<TrowbridgeReitzDistribution Public Methods>>+=
Float PDF(Vector3f w, Vector3f wm) const { return D(w, wm); }
```

#figure(
  [
#image("/figures/Reflection_Models__pha09f27.svg", width: 119.8pt)
  ],
  caption: [图 9.27：对可见法线分布 $D_(omega) (omega_(upright(m)))$ 进行采样，等价于向由许多截断球形或椭球形凸起组成的表面微观结构投射光线。在这一过程中，只需考虑单个凸起即可。],
  numbering: none,
  gap: 8pt,
)

图 9.27 展示了总体思路：只需关注单个椭球形或球形凸起，并将来自入射方向 $omega$ 的平行光线垂直投影到其表面上。得到的法线方向 $omega_(upright(m))$ 将按照密度函数 $D_(omega) (omega_(upright(m)))$ 分布。

#figure(
  [
#image("/figures/Reflection_Models__pha09f28.svg", width: 359.4pt)
  ],
  caption: [图 9.28：对 Trowbridge–Reitz 分布的各向异性变体进行采样，需要将均匀分布的点垂直投影到截断椭球体上。对该问题的所有部分（椭球体和入射光线）应用椭球体缩放变换的逆变换，即可将问题化归为更简单的半球/各向同性情形。],
  numbering: none,
  gap: 8pt,
)

图 9.28 所示的观察结果可用于进一步简化这一任务：通过应用椭球体缩放变换的逆变换，问题可化归为更简单的各向同性情形。为此，我们必须将入射方向 $omega$ 变换到半球构型，执行一次半球采样步骤，然后将得到的点重新变换回椭球体状态。#raw("Sample_wm()") 方法实现了这一系列步骤。

```
<<TrowbridgeReitzDistribution Public Methods>>+=
Vector3f Sample_wm(Vector3f w, Point2f u) const {
    <<Transform w to hemispherical configuration>>
    <<Find orthonormal basis for visible normal sampling>>
    <<Generate uniformly distributed points on the unit disk>>
    <<Warp hemispherical projection for visible normal sampling>>
    <<Reproject to hemisphere and transform normal to ellipsoid configuration>>
}
```

到半球构型的第一次变换，是通过将逐分量的缩放因子 $alpha_(x)$ 和 $alpha_(y)$ 应用于入射方向 $omega$ 并重新归一化来完成的。按照惯例，微表面法线指向上半球，因此我们可能需要翻转入射方向，使两个方向保持一致朝向。

```
<<Transform w to hemispherical configuration>>=
Vector3f wh =
Normalize(Vector3f(alpha_x * w.x, alpha_y * w.y, w.z));
if (wh.z < 0)
    wh = -wh;
```

接下来，我们将单位向量 $mono("wh")$ 补全为一组正交基（#raw("T1")、#raw("T2")、#raw("wh")）。下面这种特定构造满足一个附加约束：#raw("T1") 垂直于宏观法线 $(0 , 0 , 1)$。

```
<<Find orthonormal basis for visible normal sampling>>=
Vector3f T1 = (wh.z < 0.99999f) ? Normalize(Cross(Vector3f(0, 0, 1), wh))
                                : Vector3f(1, 0, 0);
Vector3f T2 = Cross(wh, T1);
```

#figure(
  [
#image("/figures/Reflection_Models__pha09f29.svg", width: 422.3pt)
  ],
  caption: [图 9.29：截断半球的垂直投影可以分解为红色和蓝色标出的两个半圆盘的投影。切向半圆盘（蓝色）投影的大小和形状取决于入射方向 $omega$，并在掠射时收缩为零。],
  numbering: none,
  gap: 8pt,
)

图 9.29 展示了该投影的几何关系。当 $omega$ 垂直入射（第一列）时，半球投影为一个圆盘。非垂直入射（第 2–4 列）则呈现出更有趣的行为：对应于切向半圆盘（蓝色）垂直投影的下半部分，沿竖直轴（即 #raw("T2") 轴）经历一个由 $cos theta = omega ⋅ bold(n)$ 给定的缩放。由于该变换是均匀的，我们可以通过对圆盘上均匀分布的点施加竖直方向的仿射变换来对该集合进行采样。

```
<<Generate uniformly distributed points on the unit disk>>=
Point2f p = SampleUniformDiskPolar(u);
```

设 $p = (x , y)$ 表示单位圆盘上的一个点。对于给定的 $x ∈ [-1 , 1]$，其 $y$ 分量位于区间 $[-h , h]$ 内，其中 $h = sqrt(1 - x^(2))$ 指定最大高度。由于是非垂直投影，该区间现在必须缩减为 $[- h cos theta , h]$，这需要一个缩放为 $frac(1, 2) (1 + cos theta)$、偏移为 $frac(h, 2) (1 - cos theta)$ 的仿射变换。下面的代码片段使用 #raw("Lerp()") 函数高效地执行了这一变换。

```
<<Warp hemispherical projection for visible normal sampling>>=
Float h = std::sqrt(1 - Sqr(p.x));
p.y = Lerp((1 + wh.z) / 2, h, p.y);
```

最后一步是将计算得到的位置投影到半球上并计算其三维坐标。最后，重新应用椭球体变换并返回结果。

```
<<Reproject to hemisphere and transform normal to ellipsoid configuration>>=
Float pz = std::sqrt(std::max<Float>(0, 1 - LengthSquared(Vector2f(p))));
Vector3f nh = p.x * T1 + p.y * T2 + pz * wh;
return Normalize(Vector3f(alpha_x * nh.x, alpha_y * nh.y,
                          std::max<Float>(1e-6f, nh.z)));
```

注意，看起来我们似乎应该#emph[除以] $alpha_(x)$ 和 $alpha_(y)$ 而不是乘以它们，以实现代码片段 \<\<Transform #raw("w") to hemispherical configuration\>\> 中变换的逆变换。这一表面上的错误可以用如下性质来解释：法线是按照线性变换的逆转置进行变换的（第 3.10.3 节）。

=== 9.6.5 Torrance–Sparrow 模型

我们终于可以解释 #raw("ConductorBxDF") 如何通过 Torrance 和 Sparrow（1967）提出的 BRDF 模型来处理粗糙的微观结构。我们不从第一性原理直接推导他们的方法，而是先解释该模型在 #raw("pbrt") 中是如何采样的，然后逆向推导出其中隐含的 BRDF。

结合可见法线采样方法，该模型的采样例程由三个物理上直观的步骤组成：

+ 给定来自方向 $omega_(upright(o))$ 的观察光线，从可见法线分布 $D_(omega_(upright(o))) (omega_(upright(m)))$ 中采样一个微表面法线 $omega_(upright(m))$。这一步骤概括了观察光线与随机微观结构求交的过程。

+ 采样微表面的反射使用镜面反射定律和菲涅耳方程建模，由此得到入射方向 $omega_(upright(i))$ 以及一个反射系数，该系数会衰减路径所携带的光。

+ 最后，将散射光乘以 $G_(1) (omega_(upright(i)))$，以计入其他微表面遮蔽的影响。



我们的目标是确定表示这一系列步骤的 BRDF。为此，必须先求出所采样入射方向 $omega_(upright(i))$ 的概率密度。尽管其中涉及可见法线采样，但需要注意，$omega_(upright(i))$ #emph[并不]服从可见法线分布——要确定它的密度，必须考虑从 $omega_(upright(m))$ 得到 $omega_(upright(i))$ 所采用的一系列步骤。

梳理现有的信息可知，$omega_(upright(m))$ 的概率密度由 $D_(omega_(upright(o))) (omega_(upright(m)))$ 给出，而 $omega_(upright(i))$ 是根据 $omega_(upright(m))$ 和 $omega_(upright(o))$ 利用镜面反射定律得到的——也就是说，

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ omega_(upright(r)) = - omega_(upright(o)) + 2 (omega_(upright(m)) ⋅ omega_(upright(o))) omega_(upright(m)) . $, text(size: 8.5pt)[( 9.24 )])

这种反射映射也存在逆映射：产生某次特定反射的法线可以通过以下方式确定：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ omega_(upright(m)) = frac(omega_(upright(i)) + omega_(upright(o)), ‖ omega_(upright(i)) + omega_(upright(o)) ‖) , $, text(size: 8.5pt)[( 9.25 )])

这称为#emph[半角]变换或#emph[半程方向]变换，因为它给出了位于 $omega_(upright(i))$ 与 $omega_(upright(o))$ 正中间的唯一方向向量。

==== 半程方向变换

#figure(
  [
#image("/figures/Reflection_Models__pha09f30.svg", width: 423.0pt)
  ],
  caption: [图 9.30：微表面法线、入射方向和出射方向之间满足一种有趣的几何关系。我们固定出射方向 $omega_(upright(o))$，并将与入射方向周围的一段圆弧或一个方向锥（以绿色阴影表示）形成有效反射的微表面集合可视化（以蓝色阴影表示）。在 (a) 所示的二维情形中，可接受的微表面集合只是一段较小的圆弧。三维情形更为复杂，涉及球面圆锥曲线。在 (b) 中，当 $omega_(upright(i))$ 锥的中心与 $omega_(upright(o))$ 对齐时，可接受的微表面构成一个球面圆。在 (c) 中，当 $omega_(upright(o))$ 与中心方向 $omega_(upright(i))$ 之间成 $140^(°)$ 角时，这些微表面构成一个球面椭圆。在 (d) 中，若夹角为 $170^(°)$，则得到一条球面双曲线。Torrance–Sparrow 模型取决于这些阴影区域表面积之比，而在无穷小情形下，该比值具有简洁的解析解。],
  numbering: none,
  gap: 8pt,
)

在半程方向与入射方向之间转换实际上是一种变量替换，而相关映射的雅可比行列式 $upright(d) omega_(upright(i) / upright(d) omega_(upright(m)))$ 能够在这两个空间之间转换概率密度。如图 9.30(a) 所示，该行列式在二维情形下很容易求得。在二维设置中，半程方向映射可简化为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ theta_(upright(m)) = frac(theta_(upright(o)) + theta_(upright(i)), 2) . $, text(size: 8.5pt)[( 9.26 )])

在保持 $theta_(upright(o))$ 固定的同时对入射角 $theta_(upright(i))$ 施加微小扰动（绿色阴影区域），需要对微表面角 $theta_(upright(m))$ 作出相应改变（蓝色阴影区域），以确保镜面反射定律仍然成立。不过，对 $theta_(upright(m))$ 的这种扰动更小——准确地说，只有前者的一半——这可直接由式 (9.26) 得出。事实上，对式 (9.26) 求导即可得到二维情形下的 $upright(d) theta_(upright(m)) / upright(d) theta_(upright(i)) = 1 / 2$。

由于图 9.30(b–d) 展示了多种不同的行为，三维情形乍看之下颇具挑战性。幸运的是，处理无穷小集合会得到一个简单的解析表达式；该表达式可通过使用球坐标表示 $omega_(upright(m))$ 和 $omega_(upright(r))$ 周围的微分立体角来推导：

#align(center)[$ frac(upright(d) omega_(upright(m)), upright(d) omega_(upright(i))) = frac(sin theta_(upright(m)) upright(d) theta_(upright(m)) upright(d) phi.alt_(upright(m)), sin theta_(upright(i)) upright(d) theta_(upright(i)) upright(d) phi.alt_(upright(i))) . $]

注意到镜面反射定律意味着在以 $omega_(upright(o))$ 为轴的球坐标系中 $theta_(upright(i)) = 2 theta_(upright(m))$ 和 $phi.alt_(upright(i)) = phi.alt_(upright(m))$ 满足相应关系，便可将该表达式化简：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, frac(upright(d) omega_(upright(m)), upright(d) omega_(upright(i))), = frac(sin theta_(upright(m)) upright(d) theta_(upright(m)) upright(d) phi.alt_(upright(m)), sin 2 theta_(upright(m)) 2 upright(d) theta_(upright(m)) upright(d) phi.alt_(upright(m))); , = frac(sin theta_(upright(m)), 4 cos theta_(upright(m)) sin theta_(upright(m))); , = frac(1, 4 cos theta_(upright(m))); , = frac(1, 4 (omega_(upright(i)) ⋅ omega_(upright(m)))) = frac(1, 4 (omega_(upright(o)) ⋅ omega_(upright(m)))) .) $, text(size: 8.5pt)[( 9.27 )])

因此，所得雅可比行列式可以方便地表示为微表面法线与 $omega_(upright(i))$ 或 $omega_(upright(o))$ 中任一方向的函数。

==== Torrance–Sparrow 概率密度函数

有了式 (9.27) 中的关系，现在就可以计算由可见法线采样与反射映射相结合所得到的采样入射方向 $omega_(upright(i))$ 的单位立体角概率：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p (omega_(upright(i))) = D_(omega_(upright(o))) (omega_(upright(m))) frac(upright(d) omega_(upright(m)), upright(d) omega_(upright(i))) = frac(D_(omega_(upright(o))) (omega_(upright(m))), 4 (omega_(upright(o)) ⋅ omega_(upright(m)))) , $, text(size: 8.5pt)[( 9.28 )])

其中 $omega_(upright(m))$ 通过式 (9.25) 中的半程方向变换依赖于 $omega_(upright(i))$。下面这段此前尚未定义的代码将这些观察结果纳入 #raw("ConductorBxDF::PDF()")。

```
<<Evaluate sampling PDF of rough conductor BRDF>>=
Vector3f wm = wo + wi;
if (LengthSquared(wm) == 0) return 0;
wm = FaceForward(Normalize(wm), Normal3f(0, 0, 1));
return mfDistrib.PDF(wo, wm) / (4 * AbsDot(wo, wm));
```

公式与实现在符号处理上的差异可确保入射光线位于表面下方时仍能正确运行。

==== Torrance–Sparrow BRDF

任何 BRDF 模型的采样例程都编码了一种对散射方程 (4.14) 进行重要性采样的局部策略。这里我们处理的是不透明表面，因此积分只需在半球上进行。此时，单样本蒙特卡洛估计量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, L_(upright(o)) (upright(p) , omega_(upright(o))), = integral_(cal(H)^(2) (bold(n))) f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)); , ≈ frac(f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))), p (omega_(upright(i)))) ,) $, text(size: 8.5pt)[( 9.29 )])

其中 $p (omega_(upright(i)))$ 表示该样本的单位立体角概率。

回想一下，我们先前将 Torrance–Sparrow 采样例程介绍为一系列物理意义直观的步骤的组合：通过可见法线采样使光线与随机微结构求交，根据反射定律计算 $omega_(upright(i))$，以及利用菲涅耳因子和遮蔽因子衰减入射辐射亮度。以这种方式计算出的辐射亮度应当与式 (9.29) 的蒙特卡洛估计一致，这意味着 $f_(upright(r))$ 必须满足恒等式

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))), p (omega_(upright(i)))) attach(=, t: !) F (omega_(upright(o)) ⋅ omega_(upright(m))) G_(1) (omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) . $, text(size: 8.5pt)[( 9.30 )])

我们只需求解该方程即可得到 $f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i)))$。进一步代入式 (9.28) 中 Torrance–Sparrow 模型的概率密度函数，就得到 BRDF

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) = frac(D_(omega_(upright(o))) (omega_(upright(m))) F (omega_(upright(o)) ⋅ omega_(upright(m))) G_(1) (omega_(upright(i))), 4 (omega_(upright(o)) ⋅ omega_(upright(m))) abs(cos theta_(upright(i)))) . $, text(size: 8.5pt)[( 9.31 )])

代入式 (9.23) 中可见法线分布的定义，并假定各方向位于正半球内，即可得到 Torrance–Sparrow BRDF 的常见形式：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) = frac(D (omega_(upright(m))) F (omega_(upright(o)) ⋅ omega_(upright(m))) G_(1) (omega_(upright(i))) G_(1) (omega_(upright(o))), 4 cos theta_(upright(i)) cos theta_(upright(o))) . $, text(size: 8.5pt)[( 9.32 )])

不过，我们会对上述表达式做一个小调整：第 9.6.3 节介绍了一个更精确的双向遮蔽-阴影因子 $G$，它考虑了微结构中的高度相关性。我们用它来替代单向 $G_(1)$ 因子的乘积：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) = frac(D (omega_(upright(m))) F (omega_(upright(o)) ⋅ omega_(upright(m))) G (omega_(upright(i)) , omega_(upright(o))), 4 cos theta_(upright(i)) cos theta_(upright(o))) . $, text(size: 8.5pt)[( 9.33 )])

Torrance–Sparrow 模型的一个优点是，其推导不依赖于所采用的特定微表面分布。此外，它也不依赖特定的菲涅耳函数，因此既可用于导体，也可用于电介质。不过，推导中所用的 $upright(d) omega_(upright(m))$ 与 $upright(d) omega_(upright(o))$ 之间的关系确实依赖于微表面发生镜面反射这一假设，因此该模型的折射变体需要作出适当修改。

计算 Torrance–Sparrow BRDF 的各项非常直接。

```
<<Evaluate rough conductor BRDF>>=
<<Compute cosines and
omega Subscript normal m








 for conductor BRDF>>
<<Evaluate Fresnel factor F for conductor BRDF>>
return mfDistrib.D(wm) * F * mfDistrib.G(wo, wi) /
       (4 * cosTheta_i * cosTheta_o);
```

需要显式处理掠射角处的入射方向和出射方向，以避免产生 NaN 值：

```
<<Compute cosines and omega Subscript normal m for conductor BRDF>>=
Float cosTheta_o = AbsCosTheta(wo), cosTheta_i = AbsCosTheta(wi);
if (cosTheta_i == 0 || cosTheta_o == 0) return {};
Vector3f wm = wi + wo;
if (LengthSquared(wm) == 0) return {};
wm = Normalize(wm);
```

注意，菲涅耳项基于相对于微表面而非宏观表面的入射角（即 $omega_(upright(o)) ⋅ omega_(upright(m))$）。

```
<<Evaluate Fresnel factor F for conductor BRDF>>=
SampledSpectrum F = FrComplex(AbsDot(wo, wm), eta, k);
```

==== Torrance–Sparrow 采样

采样过程遵循本小节开头概述的一系列步骤。它首先使用 #raw("Sample_wm()") 找到一个微表面取向，然后让出射方向关于该微表面的法线发生反射，以求得 $omega_(upright(i))$，最后计算 BRDF 和概率密度函数。

```
<<Sample rough conductor BRDF>>=
<<Sample microfacet normal
omega Subscript normal m








 and reflected direction
omega Subscript normal i








>>
<<Compute PDF of wi for microfacet reflection>>
Float cosTheta_o = AbsCosTheta(wo), cosTheta_i = AbsCosTheta(wi);
<<Evaluate Fresnel factor F for conductor BRDF>>
SampledSpectrum f = mfDistrib.D(wm) * F * mfDistrib.G(wo, wi) /
                    (4 * cosTheta_i * cosTheta_o);
return BSDFSample(f, wi, pdf, BxDFFlags::GlossyReflection);
```

当采样得到的微表面法线导致计算出的方向位于宏观表面#emph[下方]时，会出现一种奇特的情况。在真实的微观结构中，这意味着光线会深入到缝隙中，进行第二次或第三次散射。然而，这里给出的 #raw("ConductorBxDF") 只模拟单次交互，因此会将这类样本标记为无效。这暴露了该模型的一个主要缺陷：由于缺少多次散射，粗糙度较大的物体可能显得过暗。解决能量损失相关问题是当前活跃的研究课题；更多信息请参见“延伸阅读”一节。

```
<<Sample microfacet normal omega Subscript normal m and reflected direction omega Subscript normal i >>=
Vector3f wm = mfDistrib.Sample_wm(wo, u);
Vector3f wi = Reflect(wo, wm);
if (!SameHemisphere(wo, wi)) return {};
```

我们省略紧跟在 #raw("ConductorBxDF::PDF()") 之后的片段 \<\<Compute PDF of #raw("wi") for microfacet reflection\>\>。

可见法线采样仍然是一项相对较新的技术：几十年来，微表面模型一直采用与微表面分布成正比的方式直接采样 $omega_(upright(m))$，由于 BRDF 的某些项无法被精确采样，这种方式往往会产生更多噪声。图 9.31 将这种经典方法与 #raw("pbrt") 中目前实现的方法进行了比较。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__spheres-mf-sampling-uniform.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 对完整分布采样])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__spheres-mf-sampling-visible.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 对可见分布采样])),
)
  ],
  caption: [图 9.31：微表面采样技术的比较。球体下方的地面采用 Torrance–Sparrow BRDF 建模的金属材质，粗糙度为 $alpha = 0.01$。即使微表面相对光滑，(a) 对完整微表面分布 $D (omega_(upright(m)))$ 采样时，由于从背面朝向的微表面采得的样本不可用，其误差也明显高于 (b) 直接对可见微表面分布 $D_(omega_(upright(o))) (omega_(upright(m)))$ 采样的结果。],
  numbering: none,
  gap: 8pt,
)

== 9.7 粗糙介质 BSDF

现在我们将 9.6 节中的微表面方法扩展到粗糙介质的情形。这涉及两个显著的变化：由于介质同时具有反射和透射特性，模型必须区分这两个独立的分量。在透射的情况下，确定入射方向的计算中，斯涅尔定律将取代反射定律。

图 9.32 展示了使用 Torrance–Sparrow 模型并同时包含反射和透射渲染的龙模型。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__dragon-mf-reflect.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 微表面反射])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__dragon-mf-transmit.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 微表面透射])),
)
  ],
  caption: [图 9.32：使用同时具有反射 (a) 和透射 (b) 的 Torrance–Sparrow 微表面模型渲染的龙模型。#emph[（模型由 Christian Schüller 提供。）]],
  numbering: none,
  gap: 8pt,
)

与之前一样，我们首先刻画所生成样本的概率密度。由此密度以及一次散射交互所包含的事件序列——可见法线采样、反射或折射、以及菲涅耳项和掩蔽项造成的衰减——即可直接推导出 BSDF。

==== 粗糙介质 PDF

密度求值在以下片段中进行，该片段在讨论光滑介质情形时曾被我们省略。

```
<<Evaluate sampling PDF of rough dielectric BSDF>>=
<<Compute generalized half vector wm>>
<<Discard backfacing microfacets>>
<<Determine Fresnel reflectance of rough dielectric boundary>>
<<Compute probabilities pr and pt for sampling reflection and transmission>>
<<Return PDF for rough dielectric>>
```

现在我们来讨论广义半程向量，这需要更仔细地考察斯涅尔定律（公式 (9.2)），它描述了折射界面上入射方向和出射方向的仰角与方位角之间的关系：

#align(center)[$ eta_(upright(o)) sin theta_(upright(o)) = eta_(upright(i)) sin theta_(upright(i)) "且" phi.alt_(upright(o)) = phi.alt_(upright(i)) + pi . $]

由于折射发生在微观几何层面，所有这些角度都应在与微表面法线 $omega_(upright(m))$ 对齐的坐标系中理解。还要注意，第一个等式中的正弦指的是 $omega_(upright(i))$ 和 $omega_(upright(o))$ 中垂直于 $omega_(upright(m))$ 的切向分量的长度。

广义半程向量正是基于这一观察，通过对这些方向进行缩放并相加以抵消切向分量，归一化后即得到导致该次折射的表面法线。其定义为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ omega_(upright(m)) = frac(eta_(upright(i)) omega_(upright(i)) + eta_(upright(o)) omega_(upright(o)), ‖ eta_(upright(i)) omega_(upright(i)) + eta_(upright(o)) omega_(upright(o)) ‖) = frac(eta omega_(upright(i)) + omega_(upright(o)), ‖ eta omega_(upright(i)) + omega_(upright(o)) ‖) , $, text(size: 8.5pt)[( 9.34 )])

其中 $eta = eta_(upright(i)) / eta_(upright(o))$ 是指向采样方向 $omega_(upright(i))$ 的相对折射率。反射情形被自然地涵盖在内，因为当不发生折射时 $eta_(upright(i)) = eta_(upright(o))$。下一个片段实现了这一计算，包括对无效配置（例如完全掠射）的处理，此时 BSDF 及其采样密度均求值为零。

```
<<Compute generalized half vector wm>>=
Float cosTheta_o = CosTheta(wo), cosTheta_i = CosTheta(wi);
bool reflect = cosTheta_i * cosTheta_o > 0;
float etap = 1;
if (!reflect)
    etap = cosTheta_o > 0 ? eta : (1 / eta);
Vector3f wm = wi * etap + wo;
if (cosTheta_i == 0 || cosTheta_o == 0 || LengthSquared(wm) == 0) return {};
wm = FaceForward(Normalize(wm), Normal3f(0, 0, 1));
```

最后一行体现了一个重要的实现细节：按照公式 (9.34) 中的定义，$omega_(upright(m))$ 始终指向更稠密的介质，而 #raw("pbrt") 采用微法线与宏法线方向一致的约定（即 $omega_(upright(m)) ⋅ bold(n) > 0$）。因此，在实际中我们计算如下修正的半程向量，其中 $bold(n) = (0 , 0 , 1)$ 为局部坐标：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ omega'_(upright(m)) = upright("sign") (omega_(upright(m)) ⋅ bold(n)) omega_(upright(m)) . $, text(size: 8.5pt)[( 9.35 )])

接下来，相对于入射方向或出射方向背面朝向的微表面不产生贡献，必须予以剔除。

```
<<Discard backfacing microfacets>>=
if (Dot(wm, wi) * cosTheta_i < 0 || Dot(wm, wo) * cosTheta_o < 0)
    return {};
```

给定 $omega_(upright(m))$，我们可以使用菲涅耳方程针对介质的专用求值来计算菲涅耳反射和透射项。

```
<<Determine Fresnel reflectance of rough dielectric boundary>>=
Float R = FrDielectric(Dot(wo, wm), eta);
Float T = 1 - R;
```

现在我们拥有了计算 $omega_(upright(i))$ 的 PDF 所需的值，它取决于该方向在表面处是发生反射还是透射。

```
<<Return PDF for rough dielectric>>=
Float pdf;
if (reflect) {
    <<Compute PDF of rough dielectric reflection>>
} else {
    <<Compute PDF of rough dielectric transmission>>
}
return pdf;
```

与之前一样，$omega_(upright(m))$ 与 $omega_(upright(i))$ 之间的双射映射提供了一个变量替换，其雅可比行列式至关重要，使我们能够正确推导采样方向 $omega_(upright(i))$ 的概率密度。折射情形的推导更为复杂；推导过程的指引请参见“延伸阅读”一节。最终的行列式为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, upright(d) omega_(upright(m)), = frac(eta_(upright(i))^(2) abs(omega_(upright(i)) ⋅ omega_(upright(m))), (eta_(upright(i)) (omega_(upright(i)) ⋅ omega_(upright(m))) + eta_(upright(o)) (omega_(upright(o)) ⋅ omega_(upright(m))))^(2)) upright(d) omega_(upright(i)); , = frac(abs(omega_(upright(o)) ⋅ omega_(upright(m))), ((omega_(upright(i)) ⋅ omega_(upright(m))) + (omega_(upright(o)) ⋅ omega_(upright(m))) / eta)^(2)) upright(d) omega_(upright(i)) .) $, text(size: 8.5pt)[( 9.36 )])

再一次，这一关系使得我们能够求出通过可见法线采样与散射相结合得到的入射方向采样 $omega_(upright(i))$ 的单位立体角概率：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p (omega_(upright(i))) = D_(omega_(upright(o))) (omega_(upright(m))) frac(upright(d) omega_(upright(m)), upright(d) omega_(upright(i))) = frac(D_(omega_(upright(o))) (omega_(upright(m))) abs(omega_(upright(o)) ⋅ omega_(upright(m))), ((omega_(upright(i)) ⋅ omega_(upright(m))) + (omega_(upright(o)) ⋅ omega_(upright(m))) / eta)^(2)) . $, text(size: 8.5pt)[( 9.37 )])

下面的片段实现了这一计算，同时额外考虑了采样透射分量的离散概率 #raw("pt / (pr + pt)")。

```
<<Compute PDF of rough dielectric transmission>>=
Float denom = Sqr(Dot(wi, wm) + Dot(wo, wm) / etap);
Float dwm_dwi = AbsDot(wi, wm) / denom;
pdf = mfDistrib.PDF(wo, wm) * dwm_dwi * pt / (pr + pt);
```

最后，反射分量的密度与用于导体的模型一致，只是多了一个选择反射分量的离散概率 #raw("pr / (pr +\npt)")。

```
<<Compute PDF of rough dielectric reflection>>=
pdf = mfDistrib.PDF(wo, wm) / (4 * AbsDot(wo, wm)) * pr / (pr + pt);
```

==== 粗糙介质 BSDF

BSDF 求值同样被拆分为反射分量和透射分量。

```
<<Evaluate rough dielectric BSDF>>=
<<Compute generalized half vector wm>>
<<Discard backfacing microfacets>>
Float F = FrDielectric(Dot(wo, wm), eta);
if (reflect) {
    <<Compute reflection at rough dielectric interface>>
} else {
    <<Compute transmission at rough dielectric interface>>
}
```

反射分量沿用片段 \<\<Evaluate rough conductor BRDF\>\> 中用于导体的方法：

```
<<Compute reflection at rough dielectric interface>>=
return SampledSpectrum(mfDistrib.D(wm) * mfDistrib.G(wo, wi) * F /
                       std::abs(4 * cosTheta_i * cosTheta_o));
```

对于透射分量，我们可以再次通过令渲染方程的单样本蒙特卡洛估计等于菲涅耳透射、掩蔽与入射辐射亮度的乘积，来推导出有效的散射分布。由此得到方程

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(f_(upright(t)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))), p (omega_(upright(i)))) attach(=, t: !) (1 - F (omega_(upright(o)) ⋅ omega_(upright(m)))) G_(1) (omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) . $, text(size: 8.5pt)[( 9.38 )])

代入公式 (9.37) 中的 PDF 并求解 BTDF $f_(upright(t)) (upright(p) , omega_(upright(o)) , omega_(upright(i)))$，得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f_(upright(t)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) = frac(D_(omega_(upright(o))) (omega_(upright(m))) abs(omega_(upright(o)) ⋅ omega_(upright(m))) D_(omega_(upright(o))) (omega_(upright(m))) (1 - F (omega_(upright(o)) ⋅ omega_(upright(m)))) G_(1) (omega_(upright(i))), ((omega_(upright(i)) ⋅ omega_(upright(m))) + (omega_(upright(o)) ⋅ omega_(upright(m))) / eta)^(2) abs(cos theta_(upright(i)))) . $, text(size: 8.5pt)[( 9.39 )])

最后，代入式 (9.23) 中可见法线分布的定义，并改用更精确的双向遮蔽-阴影因子 $G$，得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f_(upright(t)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) = frac(D (omega_(upright(m))) (1 - F (omega_(upright(o)) ⋅ omega_(upright(m)))) G (omega_(upright(i)) , omega_(upright(o))), ((omega_(upright(i)) ⋅ omega_(upright(m))) + (omega_(upright(o)) ⋅ omega_(upright(m))) / eta)^(2)) frac(abs(omega_(upright(i)) ⋅ omega_(upright(m))) abs(omega_(upright(o)) ⋅ omega_(upright(m))), abs(cos theta_(upright(i))) abs(cos theta_(upright(o)))) . $, text(size: 8.5pt)[( 9.40 )])

接下来的代码片段实现了这一表达式。它还纳入了前面的朝向测试，以及在完美镜面情形（第 9.5.2 节）中已经遇到过的非对称散射处理。

```
<<Compute transmission at rough dielectric interface>>=
Float denom = Sqr(Dot(wi, wm) + Dot(wo, wm)/etap) * cosTheta_i * cosTheta_o;
Float ft = mfDistrib.D(wm) * (1 - F) * mfDistrib.G(wo, wi) *
           std::abs(Dot(wi, wm) * Dot(wo, wm) / denom);
<<Account for non-symmetry with transmission to different medium>>
return SampledSpectrum(ft);
```

==== 粗糙电介质采样

采样过程首先从可见法线分布中抽取一个微表面法线，计算菲涅耳项，然后以随机方式在反射与透射之间进行选择。

```
<<Sample rough dielectric BSDF>>=
Vector3f wm = mfDistrib.Sample_wm(wo, u);
Float R = FrDielectric(Dot(wo, wm), eta);
Float T = 1 - R;
<<Compute probabilities pr and pt for sampling reflection and transmission>>
Float pdf;
if (uc < pr / (pr + pt)) {
    <<Sample reflection at rough dielectric interface>>
} else {
    <<Sample transmission at rough dielectric interface>>
}
```

同样，反射分量的处理很直接，并且除因在反射与透射分量之间进行离散选择而产生的额外因子外，基本与导体情形一致。

```
<<Sample reflection at rough dielectric interface>>=
Vector3f wi = Reflect(wo, wm);
if (!SameHemisphere(wo, wi)) return {};
<<Compute PDF of rough dielectric reflection>>
SampledSpectrum f(mfDistrib.D(wm) * mfDistrib.G(wo, wi) * R /
                  (4 * CosTheta(wi) * CosTheta(wo)));
return BSDFSample(f, wi, pdf, BxDFFlags::GlossyReflection);
```

透射情形调用 #raw("Refract()") 来确定 #raw("wi")。随后的一项测试会排除由于浮点运算的近似性而偶尔产生的不一致情况。例如，#raw("Refract()") 有时可能表明当前处于全内反射配置，但这与采样到透射分量的情况不一致。

```
<<Sample transmission at rough dielectric interface>>=
Float etap;
Vector3f wi;
bool tir = !Refract(wo, (Normal3f)wm, eta, &etap, &wi);
if (SameHemisphere(wo, wi) || wi.z == 0 || tir)
    return {};
<<Compute PDF of rough dielectric transmission>>
<<Evaluate BRDF and return BSDFSample for rough transmission>>
```

最后一步计算式 (9.40) 中的 BTDF，并将采样信息封装到一个 #raw("BSDFSample") 中。

```
<<Evaluate BRDF and return BSDFSample for rough transmission>>=
SampledSpectrum ft(T * mfDistrib.D(wm) * mfDistrib.G(wo, wi) *
    std::abs(Dot(wi, wm) * Dot(wo, wm) /
    (CosTheta(wi) * CosTheta(wo) * denom)));
<<Account for non-symmetry with transmission to different medium>>
return BSDFSample(ft, wi, pdf, BxDFFlags::GlossyTransmission, etap);
```

== 9.8 实测 BSDF

到目前为止介绍的反射模型描述了光滑边界和粗糙边界上的折射率变化，它们构成了表面外观的基本组成要素。更复杂的材料（例如底漆上的油漆、搪瓷层下的金属）有时可以用多个界面及其间的参与介质来近似；第 14.3 节介绍的分层材料模型正是基于这种方法。

然而，许多真实世界中的材料即使采用这类分层模型也无法描述。例子包括：

- #emph[以波动光学现象为特征、会随方向产生显著色彩变化的材料。]例子包括虹彩涂料、昆虫翅膀和全息纸。

- #emph[具有粗糙界面的材料。]在 #raw("pbrt") 中，我们选择使用微表面理论和 Trowbridge–Reitz 分布来对此类表面建模。不过需要牢记，这两者都是模型，通常无法与真实世界中的行为完全吻合。

- #emph[具有非标准微结构的表面。]例如，由两种不同纱线织成的织物从远处看像一个表面，但由于基于纤维的微几何结构具有独特的反射特性，其方向性强度和颜色变化无法由任何标准 BRDF 模型很好地描述。



我们不再开发大量额外的专用 #raw("BxDF")，而是转而采用另一种方式在渲染器中再现这类具有挑战性的材料：对真实材料样本的测量结果进行插值，从而创建一种#emph[数据驱动]的反射模型。所得的 #raw("MeasuredBxDF") 只对表面反射建模，不过该方法原则上也可以推广到透射。

```
<<MeasuredBxDF Definition>>=
class MeasuredBxDF {
  public:
    <<MeasuredBxDF Public Methods>>
  private:
    <<MeasuredBxDF Private Methods>>
    <<MeasuredBxDF Private Members>>
};
```

以切实可行的方式测量反射，同时生成便于渲染的数据形式，是一个具有挑战性的问题。为了说明其必要性，我们先来解释这些挑战。

考虑测量一张拉丝铝板的 BRDF 这一任务：我们可以从一组 $n$ 入射方向 $(theta_(upright(i))^((k)) , phi.alt_(upright(i))^((k)))$ 以 $k = 1 , … , n$ 照亮材料样本，并使用某种传感器（例如光电二极管）记录沿一组 $m$ 出射方向 $(theta_(upright(o))^((l)) , phi.alt_(upright(o))^((l)))$ 散射的反射光，其辐照度为 $l = 1 , … , m$。这些 $n × m$ 测量结果可以存储在磁盘上，并在运行时进行插值，以近似中间配置 $(theta_(upright(i)) , phi.alt_(upright(i)) , theta_(upright(o)) , phi.alt_(upright(o)))$ 下的 BRDF。然而，仔细审视这种方法就会发现几个问题：

#figure(
  [
#image("/figures/Reflection_Models__pha09f33.svg", width: 324.2pt)
  ],
  caption: [图 9.33：用于采集 BSDF 的专用硬件。#emph[测角光度计]（goniophotometer，或称#emph[测角反射计] gonioreflectometer）通常指一种由电机驱动的平台，它能够同时从任意方向对照明并观察材料样本。左侧设备（位于康奈尔大学，由 Cyberware Inc. 制造，图片由 Steve Marschner 提供）使相机臂（2 个自由度）和光源臂（1 个自由度）围绕中央样本台旋转，样本台自身也可绕竖直轴旋转。右侧设备（位于 EPFL，由 pab advanced technologies Ltd 制造）则使用固定光源和旋转传感器臂（2 个自由度）。竖直放置的材料样本夹具再提供 2 个旋转自由度，从而覆盖 BSDF 的完整四维定义域。],
  numbering: none,
  gap: 8pt,
)

- 抛光材料的 BSDF 在方向上具有很强的尖峰特性。只需将入射方向或出射方向扰动 1 度，测得的反射率就可能变化数个数量级。这意味着必须相当密集地对入射方向和出射方向进行采样。

- 在球坐标下实现精确定位很难手工完成，通常需要借助机械装置。因此，这类测量通常使用一种称为#emph[测角光度计]或#emph[测角反射计]的电动龙门架来完成。图 9.33 展示了这类设备的两个例子。有时也会使用由数百个围绕样本刚性排列的 LED 组成的#emph[光照舞台]来加快测量，但代价是方向分辨率降低。

- 在球坐标下以 1 度的间隔对每个方向进行采样，大约需要十亿个采样点。存储数 GB 的测量数据并非不可能，但并不理想；然而，完整测量所需的时间才是更严重的问题：假设测角光度计能在 1 秒内到达某个配置 $(theta_(upright(i)) , phi.alt_(upright(i)) , theta_(upright(o)) , phi.alt_(upright(o)))$（对于图 9.33 所示的设备，这是一个合理的估计），那么测量一种材料就需要连续运行 34 年以上。



总而言之，高频信号、BRDF 的四维定义域以及维度灾难共同作用，使标准测量方法几乎无法付诸实践。

#figure(
  [
#image("/figures/Reflection_Models__pha09f34.svg", width: 321.0pt)
  ],
  caption: [图 9.34：自适应 BRDF 采样点布置。(a) 由于维度灾难，对入射方向和出射方向进行规则采样是一种测量和存储 BRDF 的方式，但其成本高得令人望而却步（此处仅显示了 4 个维度中的 2 个）。(b) 如果根据材料的反射行为来布置采样点，那么用更少的样本也能得到更准确的插值结果。],
  numbering: none,
  gap: 8pt,
)

虽然维度灾难没有通用的解药，但前面那个对 4D 域进行稠密离散化的例子显然过于铺张。例如，将大部分能量集中在少数角度上的尖锐 BSDF，在远离峰值处往往相对平滑。图 9.34 展示了基于镜面反射原理设计的更专门的采样点布置方式，可以大幅减少达到目标精度所需的采样点数量。图 9.35 展示了表面粗糙度如何影响期望的采样分布——例如，光滑表面允许在镜面波瓣之外进行稀疏采样。

#figure(
  [
#image("/figures/Reflection_Models__pha09f35.svg", width: 315.0pt)
  ],
  caption: [图 9.35：表面粗糙度对自适应 BRDF 采样点布置的影响。这两幅图可视化了两种不同粗糙度材质在变化方向 $omega_(upright(i))$ 和固定 $omega_(upright(o))$ 下的 BRDF 值。圆圈表示自适应选择的测量位置，它们被用于构建在 #raw("MeasuredBxDF") 类中实现的插值函数。(a) 对于相对粗糙的材质，测量位置大致覆盖整个半球。(b) 对于更偏镜面的材质，采样点集中在镜面峰值附近的区域。改变出射方向会移动镜面峰值，因此采样位置必须依赖于 $omega_(upright(o))$。],
  numbering: none,
  gap: 8pt,
)

因此，#raw("MeasuredBxDF") 建立在微表面理论和可见法线分布的基础上，以构造一种更高效的、有物理依据的采样模式。这一选择的基本理由是：尽管微表面理论未必能完美预测某种具体材质的反射率，但它至少能近似刻画能量在 4D 域中的（再）分布方式。利用它可以使用相对粗疏的一组测量位置，就足以捕捉该函数的行为。

具体而言，该方法通过可见法线采样（第 9.6.4 节）对规则网格点进行变换，并在每个采样位置执行一次测量。设微表面采样例程由函数 $R : cal(S)^(2) × [0 , 1]^(2) → cal(S)^(2)$ 给出，$u^((k))$ 中 $k = 1 , … , n$ 表示布置在覆盖 2D 单位正方形的网格上的输入样本，那么我们得到一列测量值 $cal(M)^((k))$：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ cal(M)^((k)) = f_(upright(r)) (omega_(upright(o)) , R (omega_(upright(o)) , u^((k)))) , $, text(size: 8.5pt)[( 9.41 )])

其中 $f_(upright(r)) (omega_(upright(o)) , omega_(upright(i)))$ 指材质样本的真实世界 BRDF，由测角光度计（或类似设备）在方向 $omega_(upright(o))$ 和 $omega_(upright(i)) = R (omega_(upright(o)) , u^((k)))$ 下测得。这一过程必须针对不同的 $omega_(upright(o))$ 值重复进行，以捕捉另一个方向参数上的变化。求值 BRDF 需要该变换的逆 $R^(-1)$，它给出 $[0 , 1]^(2)$ 上的一个位置，可用于对测量值 $cal(M)^((k))$ 进行插值。图 9.36 展示了这一映射的两个方向。

#figure(
  [
#image("/figures/Reflection_Models__pha09f36.svg", width: 326.2pt)
  ],
  caption: [图 9.36：作为参数化的可见法线采样。#raw("MeasuredBxDF") 利用可见法线采样作为单位球的一种参数化 $R$。这里以确定性的方式使用它，将一组网格点 $u^((k))$（其中 $k = 1 , … , n$）变换为待测量的球面方向。求值所得的 BRDF 表示需要逆变换 $R^(-1)$，随后在规则的测量网格内进行线性插值。],
  numbering: none,
  gap: 8pt,
)

这一过程引出了几个问题：首先，将一种为蒙特卡洛采样设计的方法以非随机的方式使用，可能令人意外。要理解为什么可行，请回忆求逆法（第 2.3 节）计算的是分布的累积分布函数（CDF）的逆。这个逆 CDF 除了便于采样之外，还可以被解读为从单位正方形到目标域的一种参数化。该参数化对域进行平滑变形，使贡献较大的区域占据单位正方形中相应较大的部分。#raw("MeasuredBxDF") 随后只需在这些“改进后”的坐标中测量并存储 BRDF 值。注意，材质并不必须符合微表面理论，这种变形才有效；不过当材质行为显著偏离时，采样模式的效率会低得多，需要更稠密的离散化。

另一个挑战是：指导测量的参数化需要材质的微表面近似，而这种近似通常要从已有的测量中推导。我们稍后会展示如何解决这个先有鸡还是先有蛋的问题，目前先假设已有合适的模型可用。

==== 通过参数化进行测量

式 (9.41) 中重参数化测量序列的一个缺陷是，值 $cal(M)^((k))$ 之间可能相差许多个数量级，这意味着相邻数据点之间的简单线性插值不太可能给出令人满意的结果。我们改用如下表示，在存储之前对测量值进行变换，以减小这种波动：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ cal(M)^((k)) = frac(f_(upright(r)) (omega_(upright(o)) , omega_(upright(i))^((k))) cos theta_(upright(i))^((k)), p (omega_(upright(i))^((k)))) , $, text(size: 8.5pt)[( 9.42 )])

其中 $omega_(upright(i))^((k)) = R (omega_(upright(o)) , u^((k)))$，而 $p (omega_(upright(i))^((k)))$ 表示按可见法线采样计算的方向 $omega_(upright(i))^((k))$ 的密度。

如果 $f_(upright(r))$ 是一个解析 BRDF（例如微表面模型），$u^((k))$ 是 2D 均匀随机变量，那么式 (9.42) 就只是蒙特卡洛重要性采样策略的权重，通常通过精心设计的映射 $R$ 和密度 $p$ 使该权重接近常数，以降低方差。

在当前语境中，$f_(upright(r))$ 表示真实世界的数据，而 $p$ 和 $R$ 封装了所考虑材质的微表面近似。因此，当材质能被微表面模型很好地描述时，我们期望 $cal(M)^((k))$ 取接近常数的值；否则会出现更明显的偏差。这大致可以解读为在乘法意义上度量真实世界与微表面简化之间的差异。图 9.37 可视化了式 (9.42) 中变换的效果。

#figure(
  [
#image("/figures/Reflection_Models__pha09f37.svg", width: 426.0pt)
  ],
  caption: [图 9.37：重参数化的 BRDF 可视化。本图展示了两个材质样本的表示：来自电影《游侠索罗：星球大战外传》（Walt Disney Studios Motion Pictures）中机器人 L3-37 的金属样本色板，以及一种珠光车用改色膜（TeckWrap International Inc.）。每一列代表对单独一个出射方向 $omega_(upright(o))$ 的测量。对两种材质而言，第一行可视化测得的方向 $omega_(upright(i))^((k))$。随后一行绘制了式 (9.41) 的“原始”重参数化 BRDF，其中每个像素对应通过 $omega_(upright(i))^((k))$ 识别出的网格点 $u^((k)) ∈ [0 , 1]^(2)$ 之一。最后一行展示对应式 (9.42) 的变换后测量值，它们更加均匀、更易于插值。注意这两个样本都是各向同性的，因此只需对不同仰角进行少量测量即可。在各向异性的情况下，$(theta_(upright(o)) , phi.alt_(upright(o)))$ 域必须被更稠密地覆盖。],
  numbering: none,
  gap: 8pt,
)

==== BRDF 求值

对数据驱动的 BRDF 求值需要上述步骤的逆过程。假设 $cal(M) (⋅)$ 实现了基于测量点网格 $cal(M)^((k))$ 的插值。再假设我们可以访问逆变换 $R^(-1) (omega_(upright(o)) , omega_(upright(i)))$，它返回能使可见法线采样生成某一特定入射方向的“随机数” $u$（即 $R (omega_(upright(o)) , u) = omega_(upright(i))$）。通过 $R^(-1)$ 访问 $cal(M) (⋅)$ 便可得到测量数据的球面插值。

我们还必须额外乘以密度 $p (omega_(upright(i)))$，并除以余弦因子#footnote[这两个步骤都使用 ωi 而非 ωi(k)，以改善插值的平滑度。]，以抵消式 (9.42) 中引入的相应变换，从而得到数据驱动 BRDF 的最终形式：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f_(upright(r)) (omega_(upright(o)) , omega_(upright(i))) = frac(cal(M) (R^(-1) (omega_(upright(o)) , omega_(upright(i)))) p (omega_(upright(i))), cos theta_(upright(i))) . $, text(size: 8.5pt)[( 9.43 )])

==== 广义微表面模型

#raw("ConductorBxDF") 所基于的微表面模型与此处所用近似之间的一个主要区别在于：我们将 Trowbridge–Reitz 模型替换为任意的、数据驱动的微表面分布。这提升了模型逼近被测材质的能力。与此同时，这也意味着先前使用的简化处理和解析解不再适用，必须重新审视。

我们从式 (9.28) 中 Torrance–Sparrow 采样密度出发，

#align(center)[$ p (omega_(upright(i))) = frac(D_(omega_(upright(o))) (omega_(upright(m))), 4 (omega_(upright(o)) ⋅ omega_(upright(m)))) , $]

它引用了式 (9.23) 中的可见法线采样密度 $D_(omega) (omega_(upright(m)))$。将式 (9.18) 中遮蔽函数的定义代入 $D_(omega_(upright(o))) (omega_(upright(m)))$ 并整理各项，可得

#align(center)[$ D_(omega_(upright(o))) (omega_(upright(m))) = frac(1, sigma (omega_(upright(o)))) D (omega_(upright(m))) max (0 , omega_(upright(o)) ⋅ omega_(upright(m))) , $]

其中

#align(center)[$ sigma (omega_(upright(o))) = integral_(cal(H)^(2) (bold(n))) D (omega) max (0 , omega_(upright(o)) ⋅ omega) upright(d) omega $]

为可见法线分布提供了依赖于方向的归一化。对于有效的反射方向（$omega_(upright(o)) ⋅ omega_(upright(m)) > 0$），生成样本的 PDF 便简化为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p (omega_(upright(i))) = frac(D (omega_(upright(m))), 4 sigma (omega_(upright(o)))) . $, text(size: 8.5pt)[( 9.44 )])

将该密度代入式 (9.43) 的 BRDF，得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f_(upright(r)) (omega_(upright(o)) , omega_(upright(i))) = frac(cal(M) (R^(-1) (omega_(upright(o)) , omega_(upright(i)))) D (omega_(upright(m))), 4 sigma (omega_(upright(o))) cos theta_(upright(i))) . $, text(size: 8.5pt)[( 9.45 )])

#raw("MeasuredBxDF") 使用 $D (⋅)$ 和 $sigma (⋅)$ 的数据驱动表示来实现该表达式。

==== 寻找初始微表面模型

最后，我们重新审视之前提到的“先有鸡还是先有蛋”的问题：使用所提出的方法进行实际测量需要一个合适的微表面模型——具体来说，就是一个微表面分布 $D (omega_(upright(m)))$。然而，在无法访问已有 BRDF 测量数据的情况下，如何获得这一分布仍不清楚。

解决这一难题的关键想法是：微表面分布 $D (omega_(upright(m)))$ 是一个二维量，因此基本不受维度灾难的影响。获取该函数的代价远低于对完整 4D BRDF 的测量。

假设被测材质完美符合微表面理论，即它可由式 (9.33) 的 Torrance–Sparrow BRDF 描述。那么我们可以测量该材质的逆反射（即 $omega_(upright(i)) = omega_(upright(o)) = omega$），其表达式为

#align(center)[$ f_(upright(r)) (upright(p) , omega , omega) = frac(D (omega) F (omega ⋅ omega) G (omega , omega), 4 cos^(2) theta) ∝ frac(D (omega) G_(1) (omega), cos^(2) theta) . $]

上式的最后一步去掉了包括菲涅耳反射率在内的常数项，并引入了一个合理的假设：在给定 $omega_(upright(i)) = omega_(upright(o))$ 的条件下，阴影/遮蔽是完全相关的，因而只发生一次。代入式 (9.18) 中 $G_(1)$ 的定义并整理，得到如下比例关系：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ D (omega) ∝ f_(upright(r)) (upright(p) , omega , omega) cos theta integral_(cal(H)^(2) (bold(n))) D (omega_(upright(m))) max (0 , omega ⋅ omega_(upright(m))) upright(d) omega_(upright(m)) . $, text(size: 8.5pt)[( 9.46 )])

这个积分方程可以这样求解：在 $n$ 个方向 $omega_(j)$ 上测量 $f_(upright(r)) (upright(p) , omega_(j) , omega_(j))$，并将这些测量值作为 $D (omega_(j))$ 的初始猜测。随后可以通过迭代求解过程得到更精确的 $D$ 估计：利用 $D$ 的估计值，为所有 $omega_(j)$ 计算式 (9.46) 右侧的积分。该过程在几次迭代内即可快速收敛。

=== 9.8.1 基本数据结构

#raw("MeasuredBxDFData") 保存与反射率测量及其底层参数化相关的数据。由于各向同性 BRDF 的数据通常只有几兆字节，而各向异性 BRDF 的数据可能超过 100 MB，因此场景中使用的每个被测 BRDF 在内存中只存储一次。当渲染过程中在表面求交处创建 #raw("MeasuredBxDF") 实例时，它们只需存储指向相应 #raw("MeasuredBxDFData") 的指针即可。此处未包含的代码提供了从包含现有测量数据的二进制 #raw(".bsdf") 文件初始化该类型实例的功能。#footnote[一个涵盖 360–1000 nm 波段、分辨率约为 4 nm 的兼容文件库可在 #raw("http://rgl.epfl.ch/materials") 获取。]

```
<<MeasuredBxDFData Definition>>=
struct MeasuredBxDFData {
    <<MeasuredBxDFData Public Members>>
};
```

被测 BRDF 以一组离散波长处的光谱测量值表示，这些数据存储在 #raw("wavelengths") 中。实际测量值存储在 #raw("spectra") 中。

```
<<MeasuredBxDFData Public Members>>=
pstd::vector<float> wavelengths;
PiecewiseLinear2D<3> spectra;
```

模板类 #raw("PiecewiseLinear2D") 表示二维单位正方形上的分段线性插值，其样本按规则网格排列。其实现细节较为技术性，与本书中的其他插值器类似；因此我们只概述其功能，不在此给出完整实现。

该类由一个 #raw("Dimension") 模板参数进行参数化，用于将二维插值扩展到更高维度——例如，#raw("PiecewiseLinear2D<1>") 存储一个三维数值网格，而前面用于 #raw("spectra") 的 #raw("PiecewiseLinear2D<3>") 则是一个五维量。该类提供三个关键方法：

```
template <size_t Dimension> class PiecewiseLinear2D {
public:
    Float Evaluate(Point2f pos, Float... params);
    PLSample Sample(Point2f u, Float... params);
    PLSample Invert(Point2f p, Float... params);
};
```

其中 #raw("PLSample") 定义为

```
struct PLSample { Point2f p; Float pdf; };
```

#raw("Evaluate()") 接受一个位置 $mono("pos") ∈ [0 , 1]^(2)$ 以及额外的 #raw("Float") 个参数，根据 #raw("Dimension") 的值通过多维线性插值执行查找。

#raw("Sample()") 通过逆变换采样对 $u ∈ [0 , 1]^(2)$ 进行扭曲（即与存储的线性插值成正比），同时返回 $[0 , 1]^(2)$ 上的采样位置以及以 #raw("PLSample") 表示的相应密度。通过 #raw("params") 传入的额外参数用作条件变量，将采样限制在更高维函数的一个二维切片上。例如，用一个均匀二维随机变量以及参数 $0.1$、$0.2$ 和 $0.3$ 调用方法 #raw("PiecewiseLinear2D<3>::Sample()")，会对五线性插值 $I$ 的二维切片 $I (0.1 , 0.2 , 0.3 , ⋅ , ⋅)$ 进行重要性采样。

最后，#raw("Invert()") 实现了 #raw("Sample()") 的精确逆操作。用 #raw("Sample()") 计算得到的位置调用它，可以在舍入误差范围内恢复输入的 #raw("u") 值。

额外的 #raw("PiecewiseLinear1D") 实例用于（冗余地）存储：#raw("ndf") 中的法线分布 $D (omega_(upright(m)))$、由 $omega_(upright(o)) = (theta_(upright(o)) , phi.alt_(upright(o)))$ 参数化并存储在 #raw("vndf") 中的可见法线分布 $D_(omega_(upright(o))) (omega_(upright(m)))$，以及 #raw("sigma") 中的归一化常数 $sigma (omega_(upright(o)))$。该数据结构还记录材质是否为各向同性；若是，则某些分段线性插值的维度可以降低。

```
<<MeasuredBxDFData Public Members>>+=
PiecewiseLinear2D<0> ndf;
PiecewiseLinear2D<2> vndf;
PiecewiseLinear2D<0> sigma;
bool isotropic;
```

=== 9.8.2 求值

#figure(
  [
#image("/figures/Reflection_Models__pha09f38.svg", width: 420.0pt)
  ],
  caption: [图 9.38：三种被测 BRDF。(a) TeckWrap #emph[Amber Citrine] 车身改色膜。(b) 紫色亚克力毛毡。(c) 由两种颜色纱线织成的印度纱丽丝绸。],
  numbering: none,
  gap: 8pt,
)

完成上述准备工作后，我们现在可以对给定的一对方向求值被测 BRDF。图 9.38 展示了被测表示所能重现的多种反射类型的示例。

为了实现 #raw("BxDF") 接口方法，#raw("MeasuredBxDF") 中唯一需要以成员变量形式存储的信息，是指向 BRDF 测量数据的指针，以及求值 BRDF 时所用的波长集合。

```
<<MeasuredBxDF Private Members>>=
const MeasuredBxDFData *brdf;
SampledWavelengths lambda;
```

BRDF 求值随后遵循式 (9.45) 中描述的方法。

```
<<MeasuredBxDF Method Definitions>>=
SampledSpectrum MeasuredBxDF::f(Vector3f wo, Vector3f wi,
                                TransportMode mode) const {
    <<Check for valid reflection configurations>>
    <<Determine half-direction vector
omega Subscript normal m








>>
    <<Map
omega Subscript normal o








 and
omega Subscript normal m








 to the unit square
left-bracket 0 comma 1 right-bracket squared


















>>
    <<Evaluate inverse parameterization
upper R Superscript negative 1












>>
    <<Evaluate spectral 5D interpolant>>
    <<Return measured BRDF value>>
}
```

如果指定的方向对应于穿过表面的透射，则返回零反射。否则，必要时将方向 $omega_(upright(i))$ 和 $omega_(upright(o))$ 镜像到正半球中。

```
<<Check for valid reflection configurations>>=
if (!SameHemisphere(wo, wi))
    return SampledSpectrum(0);
if (wo.z < 0) {
    wo = -wo;
    wi = -wi;
}
```

接下来的代码片段确定对应的微表面法线，并处理近掠射配置中出现的一种边界情况。

```
<<Determine half-direction vector omega Subscript normal m >>=
Vector3f wm = wi + wo;
if (LengthSquared(wm) == 0)
    return SampledSpectrum(0);
wm = Normalize(wm);
```

后续步骤要求将 $omega_(upright(o))$ 和 $omega_(upright(m))$ 映射到单位正方形 $[0 , 1]^(2)$ 上。我们分两步完成：首先将这两个方向转换为球坐标，然后再通过辅助方法 #raw("theta2u()") 和 #raw("phi2u()") 对其作进一步变换。

在各向同性情况下，用于 $omega_(upright(m))$ 的映射会从 $phi.alt_(upright(m))$ 中减去 $phi.alt_(upright(o))$，从而使存储的表对绕表面法线的旋转保持不变。这可能导致 #raw("u_wm") 的第二个维度超出 $[0 , 1]$ 区间；随后会利用方位参数的周期性对此进行修正。

```
<<Map omega Subscript normal o and omega Subscript normal m to the unit square left-bracket 0 comma 1 right-bracket squared >>=
Float theta_o = SphericalTheta(wo), phi_o = std::atan2(wo.y, wo.x);
Float theta_m = SphericalTheta(wm), phi_m = std::atan2(wm.y, wm.x);
Point2f u_wo(theta2u(theta_o), phi2u(phi_o));
Point2f u_wm(theta2u(theta_m), phi2u(brdf->isotropic ? (phi_m - phi_o) :
                                                                phi_m));
u_wm[1] = u_wm[1] - pstd::floor(u_wm[1]);
```

这两个辅助函数封装了存储表示的一项实现细节。函数 #raw("phi2u()") 将 $[-pi , pi]$ 均匀映射到 $[0 , 1]$ 上，而 #raw("theta2u()") 采用非线性变换，在 $theta ≈ 0$ 附近分配更高的分辨率，以便存储高镜面性材料的微表面分布。

```
<<MeasuredBxDF Private Methods>>=
static Float theta2u(Float theta) { return std::sqrt(theta * (2 / Pi)); }
static Float phi2u(Float phi) { return phi * (1 / (2 * Pi)) + .5f; }
```

有了这些信息后，我们现在可以计算逆参数化，以确定会使可见法线采样生成当前入射方向（即 $R (omega_(upright(o)) , u) = omega_(upright(i))$）的样本值 #raw("ui.p")。

```
<<Evaluate inverse parameterization upper R Superscript negative 1 >>=
PLSample ui = brdf->vndf.Invert(u_wm, phi_o, theta_o);
```

随后使用该位置计算一个五维线性插值函数，其参数包括重参数化入射半球上的二维小数位置 $mono("ui") mono(.) mono("p") ∈ [0 , 1]^(2)$、$phi.alt_(upright(o))$、$theta_(upright(o))$ 以及以纳米为单位的波长。对于 #raw("SampledSpectrum") 的每个样本，都必须计算一次该插值函数。

```
<<Evaluate spectral 5D interpolant>>=
SampledSpectrum fr;
for (int i = 0; i < NSpectrumSamples; ++i)
    fr[i] = std::max<Float>(0, brdf->spectra.Evaluate(ui.p, phi_o, theta_o,
                                                      lambda[i]));
```

最后，必须对 #raw("fr") 进行缩放，以撤销此前为提高插值质量并降低所需测量密度而对数据施加的变换，从而得到与公式 (9.45) 对应的计算。

```
<<Return measured BRDF value>>=
return fr * brdf->ndf.Evaluate(u_wm) /
       (4 * brdf->sigma.Evaluate(u_wo) * CosTheta(wi));
```

原则上，实现 #raw("BxDF") 接口所要求的 #raw("Sample_f()") 和 #raw("PDF()") 方法并不困难：#raw("Sample_f()") 方法可以计算正向映射 $R$，以便根据使用 #raw("PiecewiseLinear2D::Sample()") 测得的微表面分布执行可见法线采样，而 #raw("PDF()") 则可以根据公式 (9.44) 计算相应的采样密度。然而，这种基础采样方案存在一个缺陷：公式 (9.42) 中变换后的 BRDF 测量值在 $[0 , 1]^(2)$ 上通常并不均匀，这会给渲染过程引入不必要的方差。因此，该实现又采用了一种基于亮度张量的重参数化；该张量存储 #raw("MeasuredBxDFData::spectra") 的光谱维度与 CIE Y 配色函数之积的积分。

```
<<MeasuredBxDFData Public Members>>+=
PiecewiseLinear2D<2> luminance;
```

实际的 BRDF 采样例程由两个步骤组成。首先，它将 $[0 , 1]^(2)$ 上均匀分布的样本转换为另一个样本 $u ∈ [0 , 1]^(2)$，使其按照重参数化 BRDF 的亮度分布。随后，可见法线采样将 $u$ 变换为一个采样方向 $omega_(upright(i))$ 和一个亮度近似恒定的采样权重。除这一步外，#raw("Sample_f()") 和 #raw("PDF()") 的实现与求值方法类似，因此这里不再给出。

== 9.9 毛发散射

人类毛发和动物皮毛可以建模为一个粗糙电介质界面，其内部包裹着有色半透明核心。界面处的反射率通常与波长无关，因此决定毛发颜色的是毛发内部所吸收的光量随波长发生的变化。虽然这些散射效应可以结合第 11 章和第 14 章中的 #raw("DielectricBxDF") 与体积散射模型来建模，但这样做不仅计算代价高昂，需要在毛发几何体内部进行光线追踪，而且很难对所得模型进行重要性采样。因此，本节将介绍一种用于毛发和皮毛的专用 BSDF，它将这些底层的散射过程封装到一个能够高效求值和采样的模型中。

图 9.39 展示了毛发散射视觉复杂性的一个示例，并将其与使用传统 BRDF 模型和毛发几何体进行渲染的结果作了比较。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__hair-coated-diffuse.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 涂层漫反射])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__hair-actual-bsdf.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 毛发 BSDF])),
)
  ],
  caption: [图 9.39：毛发 BSDF 模型与涂层漫反射 BSDF 的比较。(a) 使用一种 BSDF 渲染的毛发几何模型，该 BSDF 基于漫反射底层及其上方的粗糙电介质界面（第 14.3.3 节）。(b) 使用本节的 #raw("HairBxDF") 渲染的模型。由于 #raw("HairBxDF") 基于准确的毛发微观几何模型，并且还模拟了光在毛发中的透射，因此其外观更加真实。#emph[（毛发几何体由 Cem Yuksel 提供。）]],
  numbering: none,
  gap: 8pt,
)

=== 9.9.1 几何结构

在讨论毛发的光散射机制之前，我们先定义几种在毛发上的光线求交点处度量入射方向和出射方向的方法。在此过程中，我们假定毛发 BSDF 与第 6.7 节中的 #raw("Curve") 形状一起使用，这使我们可以对毛发几何体的参数化作出若干假设。对于本节的几何讨论，我们假定使用的是对应于扁平带状物的 #raw("Curve") 变体，并且该带状物始终面向入射光线。然而，在 BSDF 模型中，我们会将求交点解释为位于相应扫掠圆柱体的表面上。如果毛发之间不存在相互穿插，并且毛发宽度不远大于像素宽度，那么在这两种解释之间切换不会造成问题。

在该散射模型的整个实现中，我们会发现，分别考虑纵向平面内的散射和方位平面内的散射很有帮助：前者相当于从侧面观察曲线，后者则相当于在曲线上的某一点正对曲线观察。为了理解这些参数化方式，首先回顾一下，#raw("Curve")s 的参数化使得 $u$ 方向沿着曲线长度方向，而 $v$ 横跨曲线宽度。在给定的 $u$ 处，曲线所有可能的表面法线都由该点处圆形横截面的表面法线给出。所有这些法线都位于一个称为#emph[法线平面]的平面内（图 9.40）。

#figure(
  [
#image("/figures/Reflection_Models__pha09f40.svg", width: 216.0pt)
  ],
  caption: [图 9.40：在 #raw("Curve") 形状上任意参数点处，曲线的横截面由一个圆定义。该圆的所有表面法线（箭头）都位于一个平面内（虚线），这个平面称为“法线平面”。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Reflection_Models__pha09f41.svg", width: 304.6pt)
  ],
  caption: [图 9.41：(a) 给定曲线某一点处的方向 $omega$，纵向角 $theta$ 由 $omega$ 与该点处法线平面（粗线）之间的夹角定义。曲线在该点处的切向量与 BSDF 坐标系中的 $x$ 轴对齐。(b) 对于方向 $omega$，先将方向投影到法线平面内，再计算它与 $y$ 轴的夹角，即可得到方位角 $phi.alt$；该轴对应于 BSDF 坐标系中曲线的 $∂ upright(p) / ∂ v$。],
  numbering: none,
  gap: 8pt,
)

我们会发现，用相对于 $(theta , phi.alt)$ 坐标来表示光线与曲线交点处的方向会很有用，该坐标系是相对于光线与曲线相交处 $u$ 位置的法平面定义的。角度 $theta$ 是#emph[纵向角]（longitudinal angle），即光线相对于法平面的偏移（图 9.41(a)）；$theta$ 的取值范围从 $-pi / 2$ 到 $pi / 2$，其中 $pi / 2$ 对应与 $∂ upright(p) / ∂ u$ 对齐的方向，$-pi / 2$ 对应 $- ∂ upright(p) / ∂ u$。如 9.1.1 节所述，在 #raw("pbrt") 的常规 BSDF 坐标系中，$∂ upright(p) / ∂ u$ 与 $+ x$ 轴对齐，因此给定 BSDF 坐标系中的一个方向，我们有 $sin theta = omega_(x)$，因为法平面垂直于 $∂ upright(p) / ∂ u$。

在 BSDF 坐标系中，法平面由 $y$ 和 $z$ 坐标轴张成。（$y$ 对应曲线的 $∂ upright(p) / ∂ v$，它始终垂直于曲线的 $∂ upright(p) / ∂ u$，而 $z$ 与带状法线对齐。）#emph[方位角]（azimuthal angle）$phi.alt$ 的求法是：将方向 $omega$ 投影到法平面上，并计算它与 $y$ 轴的夹角。因此它的取值范围从 $0$ 到 $2 pi$（图 9.41(b)）。

接下来还有一种关于曲线的度量会很有用。考虑具有某个方向 $omega$ 的入射光线：在任意给定的参数 $u$ 值处，所有与曲线相交的这类光线只可能与沿曲线扫掠出的圆的一半相交（图 9.42）。我们将用变量 $h$ 对圆的直径进行参数化，其中 $h = ± 1$ 对应光线掠过圆的边缘，$h = 0$ 对应光线正对着圆的边缘入射。由于 #raw("pbrt") 用 $v ∈ [0 , 1]$ 对曲线横向进行参数化，我们可以计算出 $h = -1 + 2 v$。

给定光线求交的 $h$，我们可以计算出推断出的扫掠圆柱体的表面法线（根据定义它位于法平面内）与方向 $omega$ 之间的夹角，我们将其记为 $gamma$。（注意：这与 6.8 节中用于浮点误差界的 $gamma_(n)$ 记号无关。）参见图 9.42，它表明 $sin gamma = h$。

#figure(
  [
#image("/figures/Reflection_Models__pha09f42.svg", width: 108.5pt)
  ],
  caption: [图 9.42：给定与 #raw("Curve") 相交的光线的入射方向 $omega$ 投影到法平面后，我们可以用 $h ∈ [-1 , 1]$ 对曲线的宽度进行参数化。给定与曲线相交的光线的 $h$，通过三角学可以计算出 $omega$ 与交点处曲线表面法线之间的夹角 $gamma$。两个角 $gamma$ 相等，并且由于圆的半径为 1，$sin gamma = h$。],
  numbering: none,
  gap: 8pt,
)

=== 9.9.2 头发的散射

有了几何设定之后，我们现在来讨论赋予头发独特外观的一般散射行为，以及我们接下来将采用的一些假设。

头发和毛发有三个主要组成部分：

- #emph[毛小皮（cuticle）：]最外层，构成与空气的边界。毛小皮的表面是一系列与头发表面呈微小角度的嵌套鳞片。

- #emph[皮质层（cortex）：]毛小皮内侧的下一层。皮质层通常约占头发体积的 90%，但在毛发中所占比例较小。它通常含有主要吸收光线的色素。

- #emph[髓质（medulla）：]皮质层中心的芯部。它在较粗的头发和毛发中更大、更重要。髓质也含有色素。来自髓质的散射远比来自皮质层中介质的散射显著。



对于下面的散射模型，我们将做出几个假设。（在本章末尾的练习中讨论了放宽其中一些假设的方法。）首先，我们假设毛小皮可以建模为一个粗糙的电介质圆柱体，其所有鳞片都以相同的角度 $alpha$ 倾斜（实际上形成一系列嵌套的圆锥体；见图 9.43）。我们还将头发内部视为仅吸收光的均匀介质——头发内部的散射不被直接建模。（第 11 章和第 14 章详细讨论了参与介质中的光传输。）

#figure(
  [
#image("/figures/Reflection_Models__pha09f43.svg", width: 192.1pt)
  ],
  caption: [图 9.43：头发的表面由偏离理想圆柱体一个小角度 $alpha$ 的鳞片构成。（$alpha$ 通常约为 $2 - 4^(°)$；图中所示的角度为了便于说明而放大了。）],
  numbering: none,
  gap: 8pt,
)

我们还将假设散射可以用 BSDF 准确建模——我们将光建模为在同一位置进入和离开头发。（当然也可以改用 BSSRDF；“延伸阅读”一节给出了研究该替代方案的相关工作的指引。）注意，这一假设要求头发的直径相对于光照在表面上变化的速度而言相当小；在典型的观看距离下，这一假设在实践中通常是成立的。

#figure(
  [
#image("/figures/Reflection_Models__pha09f44.svg", width: 161.6pt)
  ],
  caption: [图 9.44：到达头发的入射光可以以多种方式被散射。$p = 0$ 对应从毛小皮表面反射的光。光也可能透射穿过头发并从另一侧离开：$p = 1$。它也可能透射进入头发，在头发内部被反射一次后再透射出去：$p = 2$，依此类推。],
  numbering: none,
  gap: 8pt,
)

到达头发的入射光在离开头发之前可能被散射一次或多次；图 9.44 展示了几种可能的情况。我们将用 $p$ 表示光在被散射回空气之前在头发内部经历的路径段数。我们有时会用一种简写来指代这些项，以描述边界处相应的散射事件：$p = 0$ 对应 $R$，表示反射；$p = 1$ 是 $T T$，表示两次透射；$p = 2$ 是 $T R T$；$p = 3$ 是 $T R R T$，依此类推。

在下文中，我们会发现分别考虑这些散射模式会很有用，因此将头发 BSDF 写成各项 $p$ 之和：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f (omega_(upright(o)) , omega_(upright(i))) = sum_(p = 0)^(∞) f_(p) (omega_(upright(o)) , omega_(upright(i))) . $, text(size: 8.5pt)[( 9.47 )])

为了使散射模型的求值和采样更容易，许多头发散射模型将 $f$ 分解为若干项，其中一项仅依赖于角度 $theta$，另一项依赖于 $phi.alt$，即 $phi.alt_(upright(o))$ 与 $phi.alt_(upright(i))$ 之差。这个#emph[半可分离]（semi-separable）模型由下式给出：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f_(p) (omega_(upright(o)) , omega_(upright(i))) = frac(M_(p) (theta_(upright(o)) , theta_(upright(i))) A_(p) (omega_(upright(o))) N_(p) (phi.alt), abs(cos theta_(upright(i)))) , $, text(size: 8.5pt)[( 9.48 )])

其中我们有一个#emph[纵向散射函数] $M_(p)$、一个#emph[衰减函数] $A_(p)$ 和一个#emph[方位散射函数] $N_(p)$。#footnote[其他作者通常将 Ap 包含在 Np 项中，不过在下面的阐述中我们发现将它们分开表示更为清晰。这里我们还用 f 表示 BSDF，而大多数头发散射论文用 S 来表示它。] 除以 $abs(cos theta_(upright(i)))$ 抵消了反射方程中相应的因子。

在下面的实现中，我们会求值式 (9.47) 中求和的前几项，然后用单独一项来表示所有更高阶的项。常数 #raw("pMax") 控制在切换之前求值多少项。

```
<<HairBxDF Constants>>=
static constexpr int pMax = 3;
```

在 #raw("HairBxDF") 中实现的模型由六个值参数化：

- #raw("h")：光线与有向带状体相交处沿曲线宽度的 $[-1 , 1]$ 偏移。

- #raw("eta")：头发内部的折射率（通常为 1.55）。

- #raw("sigma_a")：头发内部的吸收系数，其中距离以头发圆柱体的直径来度量。（吸收系数在 11.1.1 节中介绍。）

- #raw("beta_m")：头发的纵向粗糙度，映射到范围 $[0 , 1]$。

- #raw("beta_n")：方位粗糙度，同样映射到 $[0 , 1]$。

- #raw("alpha")：毛发表面小鳞片相对于底部圆柱体的偏移角度，以度为单位（通常为 2）。



```
<<HairBxDF Definition>>=
class HairBxDF {
  public:
    <<HairBxDF Public Methods>>
  private:
    <<HairBxDF Constants>>
    <<HairBxDF Private Methods>>
    <<HairBxDF Private Members>>
};
```

除了初始化相应的成员变量之外，#raw("HairBxDF") 构造函数还执行一些额外的预计算，得到对散射模型的采样和求值有用的值。相应的代码将在下文添加到 \<\<#raw("HairBxDF") 构造函数实现\>\> 片段中，位置靠近相应值的定义和使用之处。注意，#raw("alpha") 不会被存储在成员变量中；它仅用于计算一些派生量，而这些派生量会被存储。

```
<<HairBxDF Private Members>>=
Float h, eta;
SampledSpectrum sigma_a;
Float beta_m, beta_n;
```

我们将从求值 BSDF 的方法开始。

```
<<HairBxDF Method Definitions>>=
SampledSpectrum HairBxDF::f(Vector3f wo, Vector3f wi,
                            TransportMode mode) const {
    <<Compute hair coordinate system terms related to wo>>
    <<Compute hair coordinate system terms related to wi>>
    <<Compute
cosine theta Subscript normal t
















 for refracted ray>>
    <<Compute
gamma Subscript normal t








 for refracted ray>>
    <<Compute the transmittance T of a single path through the cylinder>>
    <<Evaluate hair BSDF>>
}
```

在求值毛发散射模型时，需要用到与方向 $omega_(upright(o))$ 和 $omega_(upright(i))$ 相关的一些量——具体来说，是每个方向与垂直于曲线的平面所成角 $theta$ 的正弦和余弦，以及方位角坐标系中的角 $phi.alt$。

如第 9.9.1 节所述，$sin theta_(upright(o))$ 由 $omega_(upright(o))$ 在 BSDF 坐标系中的 $x$ 分量给出。给定 $sin theta_(upright(o))$，由于 $theta_(upright(o)) ∈ [-pi / 2 , pi / 2]$，我们知道 $cos theta_(upright(o))$ 必为正，因此可以利用恒等式 $sin^(2) theta + cos^(2) theta = 1$ 计算 $cos theta_(upright(o))$。垂直平面中的角 $phi.alt_(upright(o))$ 可以用 #raw("std::atan") 计算。

```
<<Compute hair coordinate system terms related to wo>>=
Float sinTheta_o = wo.x;
Float cosTheta_o = SafeSqrt(1 - Sqr(sinTheta_o));
Float phi_o = std::atan2(wo.z, wo.y);
Float gamma_o = SafeASin(h);
```

等价的代码为 #raw("wi") 计算这些值。

```
<<Compute hair coordinate system terms related to wi>>=
Float sinTheta_i = wi.x;
Float cosTheta_i = SafeSqrt(1 - Sqr(sinTheta_i));
Float phi_i = std::atan2(wi.z, wi.y);
```

有了这些值之后，我们将依次考察 BSDF 模型的各个因子——$M_(p)$、$A_(p)$ 和 $N_(p)$——然后再回到 #raw("f()") 方法的完成。

=== 9.9.3 纵向散射

$M_(p)$ 定义了与角 $theta$ 相关的散射分量——纵向散射。纵向散射负责沿毛发长度方向的高光波瓣，而纵向粗糙度 $beta_(m)$ 控制这一高光的大小。图 9.45 展示了使用三种不同纵向散射粗糙度渲染的毛发几何体。

#figure(
  [
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__hair-betam-0.1.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 低粗糙度])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__hair-betam-0.25.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 中等粗糙度])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__hair-betam-0.7.jpg", width: 100%)), align(center, text(size: 8pt)[(c) 高粗糙度])),
)
  ],
  caption: [图 9.45：改变纵向粗糙度 $beta_(m)$ 的效果。毛发模型由天光环境贴图照明，使用不同的纵向粗糙度渲染。(a) 在非常低的粗糙度 $beta_(m) = 0.1$ 下，毛发看起来太有光泽——几乎是金属质感。(b) 在 $beta_(m) = 0.25$ 下，高光与典型的人类毛发相似。(c) 在高粗糙度 $beta_(m) = 0.7$ 下，毛发显得不真实地平坦和漫射。#emph[（毛发几何体由 Cem Yuksel 提供。）]],
  numbering: none,
  gap: 8pt,
)

该散射模型推导的数学细节较为复杂，因此我们在此不展开；一如既往，“延伸阅读”一节提供了相关细节的参考文献。这里实现的模型的设计目标是：它是归一化的（保证能量守恒且无能量损失），并且可以直接采样。虽然该模型并非直接基于毛发散射光的物理模型，但它与实测数据吻合良好，并且提供了粗糙度 $v$ 的参数化控制。#footnote[注意，这里对 $v$ 的使用与前面章节不同，之前它用于表示沿曲线宽度的参数坐标。]

该模型为：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ M_(p) (theta_(upright(o)) , theta_(upright(i))) = frac(1, 2 v upright("sinh") (1 / v)) upright(e)^(- frac(sin theta_(upright(i)) sin theta_(upright(o)), v)) I_(0) (frac(cos theta_(upright(o)) cos theta_(upright(i)), v)) , $, text(size: 8.5pt)[( 9.49 )])

其中 $I_(0)$ 是第一类修正贝塞尔函数，$v$ 是粗糙度方差。图 9.46 展示了 $M_(p)$ 的曲线。

#figure(
  [
#image("/figures/Reflection_Models__pha09f46.png", width: 455.0pt)
  ],
  caption: [图 9.46：纵向散射函数的曲线图。$M_(p)$ 作为 $theta_(upright(i))$ 的函数在三个不同 $theta_(upright(o))$ 值下的形状。所有情况下使用的粗糙度方差均为 $v = 0.02$。各峰值相对完美镜面反射方向（分别位于 $theta_(upright(i)) = 1$、$1.3$ 和 $1.4$）略有偏移。#emph[（改编自 d’Eon 等人 (2011)，图 4。）]],
  numbering: none,
  gap: 8pt,
)

该模型在低粗糙度方差值下数值上不稳定，因此我们的实现在这种情况下采用了另一种方法：先在 $I_(0)$ 的对数上进行运算，最后再取指数。下面实现中的 #raw("v <= .1") 测试用于在两种公式之间进行选择。

```
<<HairBxDF Private Methods>>=
Float Mp(Float cosTheta_i, Float cosTheta_o, Float sinTheta_i,
         Float sinTheta_o, Float v) {
    Float a = cosTheta_i * cosTheta_o / v, b = sinTheta_i * sinTheta_o / v;
    Float mp = (v <= .1) ?
               (FastExp(LogI0(a) - b - 1 / v + 0.6931f +
                        std::log(1 / (2 * v)))) :
               (FastExp(-b) * I0(a)) / (std::sinh(1 / v) * 2 * v);
    return mp;
}
```

该模型的一个挑战是选择合适的粗糙度 $v$ 以实现期望的外观。这里我们实现了一个从粗糙度 $beta_(m) ∈ [0 , 1]$ 到 $v$ 的感知均匀映射，其中粗糙度为 0 时几乎完全光滑，为 1 时极其粗糙。不同的 $p$ 值使用不同的粗糙度值。对于 $p = 1$，粗糙度会乘以一个经验缩减因子，以模拟光因透过毛发圆形边界的折射而产生的聚焦效果。而对于 $p = 2$ 及其后的项，粗糙度则被增大，以模拟光在毛发内部粗糙圆柱边界多次反射后扩散的效果。

```
<<HairBxDF constructor implementation>>=
v[0] = Sqr(0.726f * beta_m + 0.812f * Sqr(beta_m) + 3.7f * Pow<20>(beta_m));
v[1] = .25 * v[0];
v[2] = 4 * v[0];
for (int p = 3; p <= pMax; ++p)
    v[p] = v[2];
```

```
<<HairBxDF Private Members>>+=
Float v[pMax + 1];
```

=== 9.9.4 纤维中的吸收

$A_(p)$ 因子描述了入射光如何受到每种散射模式 $p$ 的影响。它包含两种效应：毛发–空气边界处的菲涅耳反射与透射，以及穿过毛发的光的吸收（针对 $p > 0$）。图 9.47 展示了使用不同吸收系数渲染的毛发图像，显示了吸收的效果。我们所实现的 $A_(p)$ 函数将毛发边界处的所有反射和透射都建模为完美镜面——这与（后文将介绍的）$M_(p)$ 和 $N_(p)$ 建模光泽反射与透射的假设截然不同。这一假设简化了实现，并在实践中给出了合理的结果（大概是因为镜面路径在某种意义上是所有可能光泽路径的平均）。

#figure(
  [
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__hair-eumel-8.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 高吸收])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__hair-eumel-2.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 中等吸收])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__hair-eumel-0.3.jpg", width: 100%)), align(center, text(size: 8pt)[(c) 低吸收])),
)
  ],
  caption: [图 9.47：使用不同吸收系数渲染的毛发。在所有情况下，$beta_(m) = 0.25$ 且 $beta_(n) = 0.3$。(a) $sigma_(upright(a)) = (3.35 , 5.58 , 10.96)$（RGB 系数）：在黑色毛发中，几乎所有透射光都被吸收。来自 $p = 0$ 项的白色镜面高光是主要的视觉特征。(b) $sigma_(upright(a)) = (0.84 , 1.39 , 2.74)$，得到棕色毛发，其中各 $p > 1$ 项都为毛发引入了颜色。(c) 当吸收系数非常低，为 $sigma_(upright(a)) = (0.06 , 0.10 , 0.20)$ 时，我们得到金色（亚麻色）毛发。#emph[（毛发几何体由 Cem Yuksel 提供。）]],
  numbering: none,
  gap: 8pt,
)

我们将首先求出经过毛发内部单段透射路径后剩余的入射光比例。为此，我们需要求出光线行进直至离开圆柱体的距离；最简单的方法是分别在纵向和方位投影中计算这些距离。

为了计算这些距离，我们需要光线 $omega_(upright(o))$ 在纵向平面和方位平面中的透射角，分别记为 $theta_(upright(t))$ 和 $gamma_(upright(t))$。利用毛发的折射率 $eta$ 应用斯涅尔定律，即可计算出 $sin theta_(upright(t))$ 和 $cos theta_(upright(t))$。

```
<<Compute cosine theta Subscript normal t for refracted ray>>=
Float sinTheta_t = sinTheta_o / eta;
Float cosTheta_t = SafeSqrt(1 - Sqr(sinTheta_t));
```

对于 $gamma_(upright(t))$，虽然我们可以由 $omega_(upright(o))$ 计算出透射方向 $omega_(upright(t))$，再将 $omega_(upright(t))$ 投影到法向平面，但也可以直接使用一个#emph[修正折射率]来计算 $gamma_(upright(t))$，该折射率考虑了纵向角对法向平面内折射方向的影响。修正折射率为

#align(center)[$ eta' = frac(sqrt(eta^(2) - sin^(2) theta_(upright(o))), cos theta_(upright(o))) . $]

给定 $eta'$，我们可以直接在法向平面中计算折射方向 $gamma_(upright(t))$。#footnote[这源于圆柱形散射的#emph[布拉维（Bravais）性质]。推导及进一步解释请参见 Marschner 等人 (2003) 的附录 B。] 由于 $h = sin gamma_(upright(o))$，我们可以应用斯涅尔定律来计算 $gamma_(upright(t))$。

```
<<Compute gamma Subscript normal t for refracted ray>>=
Float etap = SafeSqrt(Sqr(eta) - Sqr(sinTheta_o)) / cosTheta_o;
Float sinGamma_t = h / etap;
Float cosGamma_t = SafeSqrt(1 - Sqr(sinGamma_t));
Float gamma_t = SafeASin(sinGamma_t);
```

#figure(
  [
#image("/figures/Reflection_Models__pha09f48.svg", width: 107.6pt)
  ],
  caption: [图 9.48：计算透射段的距离。对于与圆的表面法线成 $gamma_(upright(t))$ 角的透射光线，假设半径为单位长度，则总距离 $l_(a)$ 的一半由 $cos gamma$ 给出。由于 $gamma_(upright(t))$ 在该段的两半中相同，因此 $l_(a) = 2 cos gamma_(upright(t))$。],
  numbering: none,
  gap: 8pt,
)

如果考虑透射光线在法平面上的方位角投影，可以看到该线段在两个端点处与圆的法线所成的角相同，均为 $gamma_(upright(t))$（图 9.48）。若用 $l_(a)$ 表示该线段的总长度，则根据基本三角关系可知，在圆半径为单位长度时，$l_(a) / 2 = cos gamma_(upright(t))$。

#figure(
  [
#image("/figures/Reflection_Models__pha09f49.svg", width: 95.4pt)
  ],
  caption: [图 9.49：$theta_(upright(t))$ 对透射段长度的影响。与直接沿竖直方向传播的路径相比，透射段穿过圆柱时的长度增加了 $1 / cos theta_(upright(t))$ 倍。],
  numbering: none,
  gap: 8pt,
)

现在考虑纵向投影，可以看到透射光线穿过圆柱时，在射出前所传播的距离会按 $1 / cos theta_(upright(t))$ 的比例缩放（图 9.49）。将两者结合起来，以毛发直径表示的总线段长度为

#align(center)[$ l = frac(2 cos gamma_(upright(t)), cos theta_(upright(t))) . $]

给定线段长度和介质的吸收系数后，可以使用第 11.2 节介绍的比尔定律计算透射光所占的比例。由于 #raw("HairBxDF") 将 $sigma_(upright(a))$ 定义为相对于毛发直径来度量（这样调整毛发几何体的宽度不会彻底改变其颜色），因此应用比尔定律时不再考虑毛发圆柱的直径，线段末端剩余的光量比例为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(upright(r)) = upright(e)^(- sigma_(upright(a)) l) . $, text(size: 8.5pt)[( 9.50 )])

```
<<Compute the transmittance T of a single path through the cylinder>>=
SampledSpectrum T = Exp(-sigma_a * (2 * cosGamma_t / cosTheta_t));
```

给定单条线段的透射率后，现在可以描述用于计算完整 $A_(p)$ 函数的函数。#raw("Ap()") 返回一个数组，其中包含直到 $p_(upright("max"))$ 的各项 $A_(p)$ 的值，最后一个值则是所有更高阶散射项的衰减之和。

```
<<HairBxDF Private Methods>>+=
pstd::array<SampledSpectrum, pMax + 1>
Ap(Float cosTheta_o, Float eta, Float h, SampledSpectrum T) {
    pstd::array<SampledSpectrum, pMax + 1> ap;
    <<Compute
p equals 0










 attenuation at initial cylinder intersection>>
    <<Compute
p equals 1










 attenuation term>>
    <<Compute attenuation terms up to
p equals monospace p monospace upper M monospace a monospace x


















>>
    <<Compute attenuation term accounting for remaining orders of scattering>>
    return ap;
}
```

对于对应于在毛小皮处反射的光的 $A_(0)$ 项，空气与毛发边界处的菲涅耳反射率给出了被反射的光量比例。对于毛发坐标系中方向角分别为 $theta_(upright(o))$ 和 $gamma_(upright(o))$ 的方向向量，可以通过 $cos theta_(upright(o) cos gamma_(upright(o)))$ 求得其与表面法线之间夹角的余弦。

```
<<Compute p equals 0 attenuation at initial cylinder intersection>>=
Float cosGamma_o = SafeSqrt(1 - Sqr(h));
Float cosTheta = cosTheta_o * cosGamma_o;
Float f = FrDielectric(cosTheta, eta);
ap[0] = SampledSpectrum(f);
```

对于 $T T$ 项 $p = 1$，有两个 $1 - f$ 因子，分别对应光进入和离开毛小皮边界时的透射；另有一个 $T$ 因子，对应光在毛发内部沿一条路径传播时的透射。

```
<<Compute p equals 1 attenuation term>>=
ap[1] = Sqr(1 - f) * T;
```

#figure(
  [
#image("/figures/Reflection_Models__pha09f50.svg", width: 107.6pt)
  ],
  caption: [图 9.50：当透射光线在毛发圆柱内部发生镜面反射时，它与圆的表面法线所成的角 $gamma_(upright(t))$ 与原先的透射光线相同。由此可知，路径在圆柱内部形成的所有光线线段长度必定相等。],
  numbering: none,
  gap: 8pt,
)

$p = 2$ 项多发生一次反射事件，将光反射回毛发内部，随后还有第二个透射项。由于我们假设毛小皮边界处发生理想的镜面反射，毛发内部的两条线段与圆的法线所成的角相同，均为 $gamma_(upright(t))$（图 9.50）。由此可见，这两条线段的长度必定相同（后续线段依此类推）。一般而言，对于 $p > 0$，

#align(center)[$ A_(p) = A_(p - 1) T f = (1 - f)^(2) T^(p) f^(p - 1) . $]

```
<<Compute attenuation terms up to p equals monospace p monospace upper M monospace a monospace x >>=
for (int p = 2; p < pMax; ++p)
    ap[p] = ap[p - 1] * T * f;
```

在 #raw("pMax") 之后，最后一项用于表示所有更高阶的散射。幸运的是，由于 $T < 1$ 和 $f < 1$，剩余各项构成的无穷级数之和可以用闭式形式求得：

#align(center)[$ sum_(p = p_(upright("max")))^(∞) (1 - f)^(2) T^(p) f^(p - 1) = frac((1 - f)^(2) T^(p_(upright("max"))) f^(p_(upright("max")) - 1), 1 - T f) . $]

```
<<Compute attenuation term accounting for remaining orders of scattering>>=
if (1 - T * f)
    ap[pMax] = ap[pMax - 1] * f * T / (1 - T * f);
```

=== 9.9.5 方位角散射

#figure(
  [
#image("/figures/Reflection_Models__pha09f51.svg", width: 148.2pt)
  ],
  caption: [图 9.51：对于镜面反射，在 $p = 0$ 时，入射方向和反射方向与表面法线所成的角相同，均为 $gamma_(upright(o))$。因此角度的净变化为 $- 2 gamma_(upright(o))$。对于 $p = 1$，光线进入圆柱时从 $gamma_(upright(o))$ 偏转到 $gamma_(upright(t))$，射出时则发生相应的偏转。还可以看到，当光线再次透射出圆时，它与该处表面法线所成的角为 $gamma_(upright(o))$。将各个角度相加，净偏转角为 $2 gamma_(upright(t) - 2 gamma_(upright(o) + pi))$。],
  numbering: none,
  gap: 8pt,
)

最后，我们将对依赖于角度 $phi.alt$ 的散射分量进行建模。整个过程都将在法平面内完成。方位角散射模型首先假设发生理想的镜面反射和透射，据此计算新的方位角方向；然后在该中心方向周围定义一个方向分布，粗糙度越大，分布越宽。因此，我们首先考察入射光线在法平面内经镜面反射和透射后如何偏转；图 9.51 展示了 $p$ 前两个取值对应的情形。

按照图 9.51 中的推理，可以推导出函数 $upright(Phi)$，它给出方位角方向的净变化：

#align(center)[$ upright(Phi) (p , h) = 2 p gamma_(upright(t)) - 2 gamma_(upright(o)) + p pi . $]

（回想一下，$gamma_(upright(o))$ 和 $gamma_(upright(t))$ 是由 $h$ 推导得到的。）图 9.52 给出了该函数在 $p = 1$ 时的曲线。

#figure(
  [
#image("/figures/Reflection_Models__pha09f52.svg", width: 138.4pt)
  ],
  caption: [图 9.52：$upright(Phi) (p , h)$ 随 $p = 1$ 变化的曲线图。当 $h$ 从 $-1$ 变化到 $1$ 时，可以看到镜面透射光线的取向范围 $phi.alt$ 变化得很快。通过考察 $phi.alt$ 的取值范围，可以看到可能的透射方向大约覆盖了圆上所有可能方向的 $2 / 3$。],
  numbering: none,
  gap: 8pt,
)

```
<<HairBxDF Private Methods>>+=
Float Phi(int p, Float gamma_o, Float gamma_t) {
    return 2 * p * gamma_t - 2 * gamma_o + p * Pi;
}
```

现在我们已经知道如何计算镜面透射和反射后在法平面内产生的新角度，接下来需要一种表示表面粗糙度的方法，使镜面方向周围的一系列方向都能对散射产生贡献。#emph[逻辑斯蒂分布]是一个很好的选择：它在渲染中普遍适用，因为其形状与高斯分布相似，同时又是归一化的，并且可以求得闭式积分（高斯分布则不然）；更多信息参见第 B.2.5 节。

#figure(
  [
#image("/figures/Reflection_Models__pha09f53.svg", width: 207.1pt)
  ],
  caption: [图 9.53：截断逻辑斯蒂函数在 $± pi$ 上的曲线图。$s = 0.5$ 对应的曲线（蓝线）宽而平缓，而 $s = 0.1$ 对应的曲线（红线）则具有明显的峰值。由于该函数是归一化的，其在 0 处的峰值通常不等于 1，这一点与高斯分布不同。],
  numbering: none,
  gap: 8pt,
)

下面，定义一个在范围 $[a , b]$ 上归一化的逻辑斯蒂函数会很有用；我们将其称为#emph[截断逻辑斯蒂函数]，记作 $l_(upright(t))$。

#align(center)[$ l_(upright(t)) (x , s , [a , b]) = frac(l (x , s), integral_(a)^(b) l (x' , s) upright(d) x') . $]

图 9.53 展示了截断逻辑斯蒂分布在若干 $s$ 取值下的曲线。

现在，我们已经具备实现方位角散射分布所需的各个部分。#raw("Np()") 函数计算 $N_(p)$ 项，求出 $phi.alt$ 与 $upright(Phi) (p , h)$ 之间的角度差，并用该角度计算方位角分布。

```
<<HairBxDF Private Methods>>+=
Float Np(Float phi, int p, Float s, Float gamma_o, Float gamma_t) {
    Float dphi = phi - Phi(p, gamma_o, gamma_t);
    <<Remap dphi to
left-bracket negative pi comma pi right-bracket















>>
    return TrimmedLogistic(dphi, s, -Pi, Pi);
}
```

$phi.alt$ 与 $upright(Phi) (p , h)$ 之间的差值可能超出我们为逻辑斯蒂函数定义的范围 $[-pi , pi]$，因此需要沿圆周适当旋转，使该值回到正确范围内。由于对于这里使用的较小 $p$ 而言，#raw("dphi") 不会偏离范围太远，因此我们采用简单的方法，根据需要加上或减去 $2 pi$。

```
<<Remap dphi to left-bracket negative pi comma pi right-bracket >>=
while (dphi > Pi) dphi -= 2 * Pi;
while (dphi < -Pi) dphi += 2 * Pi;
```

与纵向粗糙度一样，将方位角粗糙度 $beta_(n) ∈ [0 , 1]$ 映射到逻辑斯蒂缩放因子 $s$ 时，采用一个大致符合感知线性的映射会很有帮助。

```
<<HairBxDF constructor implementation>>+=
static const Float SqrtPiOver8 = 0.626657069f;
s = SqrtPiOver8 * (0.265f * beta_n + 1.194f * Sqr(beta_n) +
                   5.372f * Pow<22>(beta_n));
```

```
<<HairBxDF Private Members>>+=
Float s;
```

#figure(
  [
#image("/figures/Reflection_Models__pha09f54.svg", width: 220.1pt)
  ],
  caption: [图 9.54：$N_(p)$ 的极坐标图，其中 $p = 1$，$theta_(upright(o))$ 与 $-x$ 轴对齐，并采用较低的粗糙度 $beta_(n) = 0.1$；蓝色曲线对应 $h = -0.5$，红色曲线对应 $h = 0.3$。可以看到，$N_(p)$ 在毛发宽度范围内变化得很快。],
  numbering: none,
  gap: 8pt,
)

图 9.54 展示了 $T T$ 项 $p = 1$ 在粗糙度相当低时的方位角散射极坐标图。曲线上两个不同位置对应的散射分布差异很大。由于我们预计毛发宽度大致相当于一个像素，因此每个像素需要许多条光线才能充分解析这种变化。

=== 9.9.6 散射模型求值

现在，我们几乎已经具备了评估该模型所需的全部要素。最后一个细节是考虑鳞片对毛发表面的影响（回顾图 9.43）。对 $theta_(upright(o))$ 进行适当的调整，就能很好地模拟毛发的这一特性。

对于 $R$ 项，在 $theta_(upright(o))$ 中加入角度 $2 alpha$ 可以模拟相对于鳞片表面法线评估毛发散射模型的效果。随后，我们可以用这一对 $theta_(upright(o))$ 的修改来评估 $M_(0)$。对于 $T T$，我们必须考虑两次穿过鳞片的透射事件。向相反方向旋转 $alpha$ 可以近似地补偿这一效应。（由于折射角相对于法线朝向的变化是非线性的，这种近似存在一定误差，不过在 $alpha$ 取值较小的典型情况下误差很低。）$T R T$ 在毛发内部有一个反射项；旋转 $- 4 alpha$ 可以补偿其整体效应。

这些偏移的效果是：主反射瓣 $R$ 被偏移到完美镜面方向之上，而次反射瓣 $T R T$ 则被偏移到其下方。二者共同产生了两个颜色不同的镜面高光，因为 $R$ 不受毛发颜色的影响，而 $T R T$ 则由于吸收而带上了毛发的颜色。这种效应在人类毛发中可以看到，例如在图 9.45 的图像中就很明显。

由于评估 $M_(p)$ 只需要角度 $theta_(upright(i))$ 的正弦和余弦，我们可以使用三角恒等式

#align(center)[$ mat(delim: #none, align: #left, sin (theta_(upright(o)) ± alpha), = sin theta_(upright(o)) cos alpha ± cos theta_(upright(o)) sin alpha; cos (theta_(upright(o)) ± alpha), = cos theta_(upright(o)) cos alpha ∓ sin theta_(upright(o)) sin alpha) $]

为了高效地计算旋转后的角度，而无需额外计算任何三角函数。因此，#raw("HairBxDF") 构造函数会预先计算 $k = 0 , 1 , 2$ 对应的 $sin (2^(k) alpha)$ 和 $cos (2^(k) alpha)$。利用三角函数的倍角恒等式可以非常高效地计算这些值：$cos 2 theta = cos^(2) theta - sin^(2) theta$ 和 $sin 2 theta = 2 cos theta sin theta$。

```
<<HairBxDF constructor implementation>>+=
sin2kAlpha[0] = std::sin(Radians(alpha));
cos2kAlpha[0] = SafeSqrt(1 - Sqr(sin2kAlpha[0]));
for (int i = 1; i < pMax; ++i) {
    sin2kAlpha[i] = 2 * cos2kAlpha[i - 1] * sin2kAlpha[i - 1];
    cos2kAlpha[i] = Sqr(cos2kAlpha[i - 1]) - Sqr(sin2kAlpha[i - 1]);
}
```

```
<<HairBxDF Private Members>>+=
Float sin2kAlpha[pMax], cos2kAlpha[pMax];
```

现在，评估该模型主要只需调用已经定义好的函数，并将各个项 $f_(p)$ 求和。

```
<<Evaluate hair BSDF>>=
Float phi = phi_i - phi_o;
pstd::array<SampledSpectrum, pMax + 1> ap = Ap(cosTheta_o, eta, h, T);
SampledSpectrum fsum(0.);
for (int p = 0; p < pMax; ++p) {
    <<Compute
sine theta Subscript normal o
















 and
cosine theta Subscript normal o















 terms accounting for scales>>
    fsum += Mp(cosTheta_i, cosThetap_o, sinTheta_i, sinThetap_o, v[p]) *
            ap[p] * Np(phi, p, s, gamma_o, gamma_t);
}
<<Compute contribution of remaining terms after pMax>>
if (AbsCosTheta(wi) > 0)
    fsum /= AbsCosTheta(wi);
return fsum;
```

考虑缩放影响的旋转是使用上面列出的三角恒等式实现的。下面是 $p = 0$ 情况的代码，其中 $theta_(upright(o))$ 旋转了 $2 alpha$。其余情况采用相同的结构。（对于 $p = 1$，旋转量为 $-alpha$；对于 $p = 2$，旋转量为 $- 4 alpha$。）

```
<<Compute sine theta Subscript normal o and cosine theta Subscript normal o terms accounting for scales>>=
Float sinThetap_o, cosThetap_o;
if (p == 0) {
    sinThetap_o = sinTheta_o * cos2kAlpha[1] - cosTheta_o * sin2kAlpha[1];
    cosThetap_o = cosTheta_o * cos2kAlpha[1] + sinTheta_o * sin2kAlpha[1];
}
<<Handle remainder of
p






 values for hair scale tilt>>
<<Handle out-of-range
cosine theta Subscript normal o















 from scale adjustment>>
```

当 $omega_(upright(i))$ 与毛发近乎平行时，缩放调整可能会使 $cos theta_(upright(i))$ 略为负值——实际上，在这种情况下，它表示的 $theta_(upright(i))$ 略大于 $pi / 2$，即毛发坐标系中 $theta$ 的预期最大值。这个角度等价于 $pi - theta_(upright(i))$ 和 $cos (pi - theta_(upright(i))) = abs(cos theta_(upright(i)))$，因此我们可以在此轻松处理这种情况。

```
<<Handle out-of-range cosine theta Subscript normal o from scale adjustment>>=
cosThetap_o = std::abs(cosThetap_o);
```

最后一项用于考虑毛发内部所有高阶散射。我们直接使用均匀分布 $N (phi.alt) = 1 / (2 pi)$ 作为方位角分布；这是一个合理的选择，因为 $p ≥ p_(upright("max"))$ 相对于 $upright(Phi) (p , h)$ 的方向偏移通常变化范围很大，而且最终的 $A_(p)$ 项通常只占整体散射的不到 15%，因此对最终结果引入的误差很小。

```
<<Compute contribution of remaining terms after pMax>>=
fsum += Mp(cosTheta_i, cosTheta_o, sinTheta_i, sinTheta_o, v[pMax]) *
        ap[pMax] / (2 * Pi);
```

==== 关于互易性的说明

尽管我们在 4.3.1 节中将互易性纳入了物理上有效的 BRDF 的性质之中，但遗憾的是，本节实现的模型并不满足互易性。一个直接的问题是，毛发鳞片的旋转只应用于 $theta_(upright(i))$。此外还有更多问题：首先，所有涉及透射的项 $p > 0$ 都不满足互易性，因为透射项使用了基于 $omega_(upright(t))$ 的值，而该量本身只依赖于 $omega_(upright(o))$。因此，如果交换 $omega_(upright(o))$ 和 $omega_(upright(i))$，计算出的 $omega_(upright(t))$ 会完全不同，进而导致不同的 $cos theta_(upright(t))$ 和 $gamma_(upright(t))$ 值，最终使 $A_(p)$ 和 $N_(p)$ 函数给出不同的结果。不过在实践中，我们并未在图像中观察到由这些缺陷造成的瑕疵。

=== 9.9.7 采样

能够按照与整体 BSDF 相似的分布生成采样方向并计算给定方向的采样概率密度函数，对于高效渲染至关重要；在粗糙度较低时尤其如此，因为此时毛发 BSDF 会随方向迅速变化。在此处实现的方法中，采样分两步生成：首先，根据每一项的 $A_(p)$ 函数值所对应的概率，选择要采样的 $p$ 项，该函数值给出了该项对整体散射函数的贡献。随后，通过对相应的 $M_(p)$ 项和 $N_(p)$ 项进行采样来确定方向。#footnote[这种方法之所以适用，是因为该 BSDF 的定义包含 Mp 与 Np 的乘积，因此它们的联合概率密度函数是可分离的。] 幸运的是，毛发 BSDF 的 $M_(p)$ 项和 $N_(p)$ 项都可以被精确采样，因此我们得到的采样方案与完整 BSDF 的概率密度函数完全匹配。

我们首先定义 #raw("ApPDF()") 方法；给定 $theta_(upright(o))$，该方法返回一个离散概率密度函数，其中各项 $A_(p)$ 的采样概率取决于它相对于所有 $A_(p)$ 项的贡献。

```
<<HairBxDF Method Definitions>>+=
pstd::array<Float, HairBxDF::pMax + 1>
HairBxDF::ApPDF(Float cosTheta_o) const {
    <<Initialize array of
upper A Subscript p








 values for cosTheta_o>>
    <<Compute
upper A Subscript p








 PDF from individual
upper A Subscript p








 terms>>
    return apPDF;
}
```

该方法首先计算 #raw("cosTheta_o") 的 $A_(p)$ 值。我们可以复用前面定义的一些片段，从而更轻松地完成这项任务。

```
<<Initialize array of upper A Subscript p values for cosTheta_o>>=
Float sinTheta_o = SafeSqrt(1 - Sqr(cosTheta_o));
<<Compute
cosine theta Subscript normal t
















 for refracted ray>>
<<Compute
gamma Subscript normal t








 for refracted ray>>
<<Compute the transmittance T of a single path through the cylinder>>
pstd::array<SampledSpectrum, pMax + 1> ap = Ap(cosTheta_o, eta, h, T);
```

接下来，光谱 $A_(p)$ 值通过其亮度转换为标量，并对这些值进行归一化，以构成一个合适的概率密度函数（PDF）。

```
<<Compute upper A Subscript p PDF from individual upper A Subscript p terms>>=
pstd::array<Float, pMax + 1> apPDF;
Float sumY = 0;
for (const SampledSpectrum &as : ap)
    sumY += as.Average();
for (int i = 0; i <= pMax; ++i)
    apPDF[i] = ap[i].Average() / sumY;
```

完成这些准备工作后，我们现在可以实现 #raw("Sample_f()") 方法了。

```
<<HairBxDF Method Definitions>>+=
pstd::optional<BSDFSample>
HairBxDF::Sample_f(Vector3f wo, Float uc, Point2f u, TransportMode mode,
                   BxDFReflTransFlags sampleFlags) const {
    <<Compute hair coordinate system terms related to wo>>
    <<Determine which term
p






 to sample for hair scattering>>
    <<Compute
sine theta Subscript normal o
















 and
cosine theta Subscript normal o















 terms accounting for scales>>
    <<Sample
upper M Subscript p








 to compute
theta Subscript normal i








>>
    <<Sample
upper N Subscript p








 to compute
normal upper Delta phi








>>
    <<Compute wi from sampled hair scattering angles>>
    <<Compute PDF for sampled hair scattering direction wi>>
    return BSDFSample(f(wo, wi, mode), wi, pdf, Flags());
}
```

给定 $A_(p)$ 项上的 PDF，调用 #raw("SampleDiscrete()") 即可完成选择。由于我们只需要从该 PDF 的分布中生成一个样本，因此花功夫计算显式的 CDF 数组（例如使用 #raw("PiecewiseConstant1D")）并不值得。注意，我们利用了 #raw("SampleDiscrete()") 的一个可选功能，即返回一个新的均匀随机样本并覆盖 #raw("uc") 中的值。这个样本值稍后将用于对 $N_(p)$ 进行采样。

```
<<Determine which term p to sample for hair scattering>>=
pstd::array<Float, pMax + 1> apPDF = ApPDF(cosTheta_o);
int p = SampleDiscrete(apPDF, uc, nullptr, &uc);
```

现在，给定 $theta_(upright(o))$，我们可以对相应的 $M_(p)$ 项进行采样以求得 $theta_(upright(i))$。这一采样方法的推导相当复杂，因此我们在此既不给出推导过程，也不给出实现代码。代码片段 \<\<Sample $M_(p)$ to compute $theta_(upright(i))$\>\> 会消耗样本值 #raw("u[0]") 和 #raw("u[1]")，并根据采样得到的方向初始化变量 #raw("sinTheta_i") 和 #raw("cosTheta_i")。

```
<<Sample upper M Subscript p to compute theta Subscript normal i >>=
Float cosTheta = 1 + v[p] * std::log(std::max<Float>(u[0], 1e-5) +
                                     (1 - u[0]) * FastExp(-2 / v[p]));
Float sinTheta = SafeSqrt(1 - Sqr(cosTheta));
Float cosPhi = std::cos(2 * Pi * u[1]);
Float sinTheta_i = -cosTheta * sinThetap_o +
                    sinTheta * cosPhi * cosThetap_o;
Float cosTheta_i = SafeSqrt(1 - Sqr(sinTheta_i));
```

接下来我们将对方位角分布 $N_(p)$ 进行采样。对于最高到 $p_(upright("max"))$ 的各项，我们从以 $upright(Phi) (p , h)$ 给出的出射方向为中心的逻辑斯蒂分布中采样。对于最后一项，我们从均匀分布中采样。

```
<<Sample upper N Subscript p to compute normal upper Delta phi >>=
<<Compute
gamma Subscript normal t








 for refracted ray>>
Float dphi;
if (p < pMax)
    dphi = Phi(p, gamma_o, gamma_t) + SampleTrimmedLogistic(uc, s, -Pi, Pi);
else
    dphi = 2 * Pi * uc;
```

给定 $theta_(upright(i))$ 和 $phi.alt_(upright(i))$，我们可以计算出采样方向 #raw("wi")。其数学方法与 #raw("SphericalDirection()") 函数所用的方法类似，但有两处重要区别。首先，由于这里的 $theta$ 是相对于垂直于圆柱的平面而非圆柱轴线来度量的，因此我们需要针对相对于圆柱轴线的坐标计算 $cos (pi / 2 - theta) = sin theta$，而不是 $cos theta$。其次，由于头发着色坐标系的 $(theta , phi.alt)$ 坐标是相对于 $+ x$ 轴定向的，因此传递给 #raw("Vector3f") 构造函数的维度顺序也需相应调整，因为从 #raw("Sample_f()") 返回的方向应处于 BSDF 坐标系中。

```
<<Compute wi from sampled hair scattering angles>>=
Float phi_i = phi_o + dphi;
Vector3f wi(sinTheta_i, cosTheta_i * std::cos(phi_i),
            cosTheta_i * std::sin(phi_i));
```

由于我们可以直接从 $M_(p)$ 和 $N_(p)$ 分布中采样，因此总体 PDF 为

#align(center)[$ sum_(p = 0)^(p_(upright("max"))) M_(p) (theta_(upright(o)) , theta_(upright(i))) tilde(A)_(p) (omega_(upright(o))) N_(p) (phi.alt) , $]

其中 $tilde(A)_(p)$ 是归一化后的概率密度函数项。请注意，计算概率密度函数时必须对 $theta_(upright(o))$ 进行偏移，以考虑毛鳞片的影响；其处理方式与 BSDF 求值相同（并使用相同的代码片段）。

```
<<Compute PDF for sampled hair scattering direction wi>>=
Float pdf = 0;
for (int p = 0; p < pMax; ++p) {
    <<Compute
sine theta Subscript normal o
















 and
cosine theta Subscript normal o















 terms accounting for scales>>
    <<Handle out-of-range
cosine theta Subscript normal o















 from scale adjustment>>
    pdf += Mp(cosTheta_i, cosThetap_o, sinTheta_i, sinThetap_o, v[p]) *
           apPDF[p] * Np(dphi, p, s, gamma_o, gamma_t);
}
pdf += Mp(cosTheta_i, cosTheta_o, sinTheta_i, sinTheta_o, v[pMax]) *
       apPDF[pMax] * (1 / (2 * Pi));
```

#raw("HairBxDF::PDF()") 方法执行相同的计算，因此这里不再给出其实现。

=== 9.9.8 毛发吸收系数

毛发的颜色取决于皮质层中的色素如何吸收光，这又可以用归一化吸收系数来描述，其中距离以毛发直径为单位进行度量。如果希望得到某种特定的毛发颜色，归一化吸收系数与渲染图像中毛发颜色之间的关系并不直观。改变吸收系数的光谱值不仅会以难以预测的方式影响单根毛发的外观，而且多根毛发之间的多次散射也会显著影响每根毛发的表观颜色。因此，#raw("pbrt") 提供了另外两种更直观的毛发颜色指定方式的实现。

第一种方式基于这样一个事实：人类毛发的颜色由两种色素的浓度决定。真黑素的浓度是造成黑发、棕发和金发之间差异的主要因素。（黑发含有的真黑素最多，金发最少，白发则完全不含。）第二种色素褐黑素会使毛发呈橙色或红色。#raw("HairBxDF") 类提供了一个便捷方法，使用用户给定的色素浓度与这些色素的吸收系数的乘积来计算吸收系数。

```
<<HairBxDF Method Definitions>>+=
RGBUnboundedSpectrum HairBxDF::SigmaAFromConcentration(Float ce, Float cp) {
    RGB eumelaninSigma_a(0.419f, 0.697f, 1.37f);
    RGB pheomelaninSigma_a(0.187f, 0.4f, 1.05f);
    RGB sigma_a = ce * eumelaninSigma_a + cp * pheomelaninSigma_a;
    return RGBUnboundedSpectrum(*RGBColorSpace::sRGB, sigma_a);
}
```

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__hair-blonde-3-bounces.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 3 次反弹])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Reflection_Models__hair-blonde-50-bounces.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 50 次反弹])),
)
  ],
  caption: [图 9.55：多次散射在金发中的重要性。(a) 使用毛发内部最多三次光反弹渲染的金发。(b) 使用最多五十次光反弹渲染的结果。在浅色毛发中，经过多次散射的光对其视觉外观有着重要贡献。因此，准确渲染非常浅的金发或白发比为深色毛发渲染需要更多的计算。#emph[（毛发几何体由 Cem Yuksel 提供。）]],
  numbering: none,
  gap: 8pt,
)

真黑素浓度大约为 8、1.3 和 0.3 时，分别可以合理地表示黑发、棕发和金发。不过，准确渲染浅色毛发需要模拟光的大量相互反射；参见图 9.55。

有时直接指定所需的毛发颜色也很有用；这里未给出的 #raw("SigmaAFromReflectance()") 方法基于预先计算的吸收系数与散射后毛发颜色之间的拟合。

== 延伸阅读

Hall（1989）的著作汇集并介绍了图形学中基于物理的表面反射模型的研究现状，至今仍是一部开创性参考文献。该书详细讨论了表面反射的物理原理，并提供了大量原始文献的线索。

==== 微表面模型

Phong（1975）为计算机图形学中的光泽表面提出了一种早期的经验反射模型。尽管它既不满足互易性，也不守恒能量，但仍是首批非朗伯物体的合成图像的基石。Torrance–Sparrow 微表面模型由 Torrance 和 Sparrow（1967）提出；Blinn（1977）首次将其引入图形学领域，Cook 和 Torrance（1981、1982）则采用了它的一个变体。

Beckmann 和 Spizzichino（1963）以及 Trowbridge 和 Reitz（1975）的论文提出了两种广泛使用的微表面分布函数。Kurt 等人（2010）提出了 Beckmann–Spizzichino 分布函数的一种各向异性变体；关于许多其他微表面分布函数的各向异性变体，参见 Heitz（2014）。（计算机图形学中早期的各向异性 BRDF 模型由 Kajiya（1985）以及 Poulin 和 Fournier（1990）提出。）Ribardière 等人（2017）采用学生 t 分布来建模微表面分布；它提供了一个额外的自由度，作者表明这不仅能更好地拟合测量数据，还同时涵盖了 Beckmann–Spizzichino 和 Trowbridge–Reitz 两种分布。Ribardière 等人（2019）研究了法线分布函数（NDF）与微表面分布之间的联系，并展示了如何生成其模型所描述分布的表面。

微表面遮蔽-阴影函数由 Smith（1967）提出，其基础是假设微表面上相邻点的高度互不相关。Smith 还首次推导出了式（9.17）中的归一化约束。Heitz 关于微表面遮蔽-阴影函数的论文（2014）对微表面 BSDF 模型作了非常出色的总体介绍，并包含许多有用的插图以及对相关细节的解释。

我们所实现的、能够更好地考虑两个方向之间相关性影响的 Gaussian 微表面更精确的 $G (omega_(upright(i)) , omega_(upright(o)))$ 函数归功于 Ross 等人（2005）。我们对式（9.19）中 $upright(Lambda) (omega)$ 函数的推导遵循 Heitz（2015）。

数十年来，微表面模型的蒙特卡洛渲染一直通过生成与微表面分布 $D (omega_(upright(h)))$ 成比例的样本来进行。Heitz 和 d’Eon（2014）首次证明，可以将这一采样过程限制为仅考虑可见微表面，从而降低方差。我们在第 9.6 节中的微表面采样实现遵循 Heitz 改进后的方法（2018）；该方法表明，对 Trowbridge–Reitz 微表面分布的可见区域进行采样，等价于对截断椭球的投影进行采样，而后者可以使用 Walter 等人（2015）提出的方法完成。关于不考虑可见性而直接对微表面分布 $D (omega_(upright(h)))$ 进行采样的传统技术概述，另见 Heitz（2014）。

处理粗糙电介质中的折射时，需要一个经过修改的变量替换项，以考虑从半程向量到出射方向的映射。基于这种方法的一个模型最初由 Stam（2001）提出；Walter 等人（2007）对其进行了改进，并为式（9.36）中的半程向量映射提供了优雅的几何解释。这些模型以及式（9.34）中所使用的折射广义半程向量归功于 Sommerfeld 和 Runge（1911）。

第 9.6.5 节所介绍的 Torrance–Sparrow BRDF 的镜面项存在一个问题：它只对与微表面之间的一次散射相互作用进行建模，导致随着粗糙度增加，损失的能量比例不断增大。在后续多次相互作用至关重要的场景中（例如由半透明粗糙电介质材料构成的复杂三维物体），这种能量损失可能变得十分明显，以至于标准微表面模型实际上无法使用。

Torrance 和 Sparrow（1967）提出的原始模型包含一个漫反射分量，用来模拟经历多次散射的光线。然而，简单的漫反射修正通常并不令人满意，因为能量损失的精确数量取决于表面粗糙度和入射角。Kelemen 和 Szirmay-Kalos（2001）提出了一种改进的类漫反射项，可以考虑到这种依赖关系。Jakob 等人（2014a）将他们的方法推广到分层结构中的粗糙电介质边界，这种情况下能量损失尤其不可取。

在所有这些情况下，光线在经过多个微面元的散射后被基本当作漫反射来处理。基于 Smith 的不相关高度假设，Heitz 等人（2016b）将微面元 BRDF 模型转化为由微薄片（microflake）组成的体积类似物——即悬浮在三维空间中的镜面面元分布。借助这种新的解释，他们能够模拟任意数量的体积散射交互，从而计算出一个没有能量损失、且可以说更接近物理现实的有效 BRDF。

解析解有时可以免除对相互反射进行随机模拟的需要。例如，Lee 等人（2018）以及 Xie 和 Hanrahan（2018）都在 v 形凹槽微面元的假设下推导出了多次散射的解析模型。Kulla 和 Conty Estevez（2017）以及 Turquin（2019）提出了针对微面元之间多次散射的高效近似模型。

微面元模型为各种其他反射模型提供了基础。Simonot（2009）开发了一个模型，涵盖了 Oren–Nayar 的漫反射微面元模型（1994）和 Torrance–Sparrow 模型：微面元被建模为 Lambertian 反射体，其上方有一层从完全透射到完美镜面反射之间变化的介质。Conty Estevez 和 Kulla（2017）开发了一种针对织物的模型。在粗糙表面上，通常可以看到一个更柔和、更宽的次级高光形成的光晕。Barla 等人（2018）为这类表面描述了一个模型，重点在于使用具有感知意义的参数。

Weyrich 等人（2009）开发了推断微面元分布的方法，使其与测量得到的或期望的反射分布相匹配。值得注意的是，他们展示了可以制造出与期望反射分布相当精确地吻合的真实物理表面。

==== 分层材质

许多材质天然由多层构成——例如，带有铜绿锈蚀的金属基表面，或涂有清漆的木材。使用专门的 BRDF 来表示这类结构，往往比用标准的光传输方法解析内部反射高效得多。

Hanrahan 和 Krueger（1993）对皮肤层进行了建模，但每层中仅考虑单次散射事件；Dorsey 和 Hanrahan（1996）使用 Kubelka–Munk 理论渲染分层材质，该理论考虑了层内的多次散射，但假设辐射分布不随方向变化。

Pharr 和 Hanrahan（2000）证明，蒙特卡洛积分可用于求解#emph[叠加方程]（adding equations），从而高效地计算分层材质的 BSDF，而无需上述任一简化。叠加方程是精确描述分层介质中多次散射效应的积分方程；它们由 van de Hulst（1980）以及 Twomey 等人（1966）推导得出。

Weidlich 和 Wilkie（2007）通过引入若干简化假设，更高效地渲染了分层材质。Guo 等人（2018）证明，在层间进行单向和双向蒙特卡洛随机游走都能得到用于求值、采样和 PDF 计算的高效算法。（他们的单向方法在 14.3 节中实现于 #raw("pbrt") 的 #raw("LayeredBxDF") 中。）Xia 等人（2020a）为该方法描述了一种改进的重要性采样，而 Gamboa 等人（2020）则表明双向采样并非必要，并描述了一种针对多层结构的更高效方法。

处理分层材质的另一种方法是使用参数化表示来表示分层表面的整体散射行为。例子包括 Jakob 等人（2014a）以及 Zeltner 和 Jakob（2018），他们将近似叠加方程应用于描述体积层和粗糙界面的离散化散射矩阵。Guo 等人（2017）使用改进的微面元散射模型对涂层表面进行建模。Belcour（2018）以统计方式刻画各层的散射，使用叠加方程计算整体散射，然后将结果映射为基于 Trowbridge–Reitz 微面元分布函数的 lobes 之和。Weier 和 Belcour（2020）将该方法推广以处理层界面的各向异性反射，Randrianandrasana 等人（2021）进一步推广了该模型以提高精度并确保能量守恒。

类似的方法也可以应用于其他尺度上的整体散射。例如，Blumer 等人对树木等复杂几何体中的多次散射效应进行了预计算，并将结果存储为便于高效求值和采样的形式（Blumer 等人，2016）。

==== BSDF 的（重新）参数化与获取

数据采集技术的进步带来了越来越多的真实世界详细 BRDF 数据，甚至包括空间变化的 BRDF（有时称为“双向纹理函数”，BTF）（Dana 等人，1999）。关于 2005 年之前 BRDF 测量工作的综述，参见 Müller 等人（2005）；关于之后十年的综述，参见 Guarnera 等人（2016）。

将测量得到的 BRDF 数据拟合到参数化反射模型中是一个困难的问题。Rusinkiewicz（1998）提出了一个具有影响力的观点：对测量数据进行重新参数化可以大大简化其压缩或模型拟合。Stark 等人（2005）以及 Marscher 的博士论文（1998）也研究了 BRDF 参数化这一主题。

在 Rusinkiewicz 参数化的基础上，Matusik 等人（2003a, 2003b）设计了一种 BRDF 表示和一种高效的测量装置，该装置通过反复对一个球形样本进行拍摄，同时获取多个方向的 BRDF 求值。他们利用该装置收集了一套各向同性材质的测量数据集，如今被称为 MERL BRDF 数据库。Baek 等人（2020）通过增加光学元件扩展了这一方法，以捕获偏振 BRDF，其求值产生 $4 × 4$ Mueller 矩阵，用以刻画反射如何改变光的偏振状态。Nielsen 等人（2015）分析了 MERL BRDF 数据集的流形，表明仅需 10–20 个经过精心挑选的测量即可产生高质量的 BRDF 近似。

Dupuy 等人（2015）提出了一种简单的迭代过程，用于将标准微表面分布拟合到实测 BRDF。Dupuy 和 Jakob（2018）将该过程推广到任意数据驱动的微表面分布，并使用所得近似在重参数化坐标中进行测量，这正是 #raw("MeasuredBxDF") 所采用的方法。随后，他们使用电动测角光度计，以光谱方式采集了一批各向同性和各向异性材料样本，这些样本可以加载到 #raw("pbrt") 中。

尽管反射函数的高维特性可能给任何采集过程带来严重阻碍，但所得数据通常可以用紧凑得多的形式来近似。Bagher 等人（2016）将 MERL 数据库分解为一组一维因子，每种材料只需 3.2 KiB。Vávra 和 Filip（2016）展示了如何利用低维切片来指导针对各向异性材料的稀疏测量过程。

==== 头发、毛皮与纤维

Kajiya 和 Kay（1989）率先为头发纤维建立了反射模型，并观察了其底层圆柱反射几何所具有的特征行为。例如，在平行光照下，细长且理想镜面的圆柱体会将光反射到一维角度锥中。粗糙圆柱体的反射则往往集中在镜面一维锥附近，并随着角距离增大而衰减。Kajiya 和 Kay 提出了一个现象学模型，将具有这些性质的漫反射项与镜面项结合起来。相关工作还可参见 Banks（1994）的论文，其中讨论了头发等一维图元的基本着色模型。Goldman（1997）提出了一种概率着色模型，用于模拟短毛集合的反射。Ward 等人的综述（2007）广泛涵盖了早期在头发建模、动画和渲染方面的研究。

Marschner 等人（2003）研究了头发散射的底层过程，并对真实头发的散射进行了多种测量。他们将纵向/方位角分解以及修正折射率引入头发渲染。随后，他们建立了一个散射模型：其纵向分量先考虑理想镜面路径，再以这些路径为中心引入高斯分布来表示粗糙度；其方位角模型则假设发生理想镜面反射。他们证明该模型与测量结果相当吻合。Hery 和 Ramamoorthi（2012）展示了如何对该模型的第一项进行采样，Pekelis 等人（2015）则提出了一种更高效的方法来采样其所有项。

Zinke 和 Weber（2007）形式化了不同的头发散射建模方式，并阐明了各自所依据的假设。他们从#emph[双向纤维散射分布函数]（BFSDF）出发，该函数将头发上一点处的反射微分辐射亮度表示为另一点处入射微分功率的一个比例；随后，他们展示了在假设散射性质均匀、观察者与光源均位于远处的条件下，如何将八维 BFSDF 简化为四维的#emph[双向曲线散射分布函数]（BCSDF）。（我们对 #raw("HairBxDF") 的实现略过了其中一些微妙之处，为简便起见，将该散射模型视为 BSDF。）

Sadeghi 等人（2010）提出了一种具有艺术家友好控制参数的头发散射模型；Ou 等人（2012）展示了如何从其分布中进行采样。Ogaki 等人（2010）则通过显式建模头发的微观几何结构，并在其中追踪随机游走，建立了一个表格化模型。

D’Eon 等人（2011，2013）对 Marschner 等人的模型进行了多项改进。他们证明其 $M_(p)$ 项实际上并不守恒能量，并推导出一个满足能量守恒的新项；我们的实现采用的正是式（9.49）中的这个模型。（另见 d’Eon（2013），其中给出了在低粗糙度下数值更稳定的 $M_(p)$ 形式；以及 Jakob（2012），其中记录了以数值稳定的方式采样其 $M_(p)$ 项的相关说明。）他们还在方位角项中引入了高斯分布，从而允许方位角粗糙度发生变化。模型在头发宽度上的积分 $h$ 采用了一维求积方法。

#raw("HairBxDF::SigmaAFromConcentration()") 中用于头发色素的 RGB 值由 d’Eon 等人（2011）基于 Donner 和 Jensen（2006）的模型计算得到。#raw("HairBxDF::SigmaAFromReflectance()") 方法中实现的函数来自 Chiang 等人（2016a）：他们构建了一个头发立方体，在均匀白色穹顶光照下，使用多组吸收系数和粗糙度对其进行渲染；随后拟合出一个函数，将头发的方位角粗糙度以及立方体正面中心处的平均颜色映射为吸收系数。

D’Eon 等人（2014）对具有显式毛鳞片结构的电介质圆柱体散射进行了大量蒙特卡洛模拟，并采用基于 Beckmann 微表面分布的光泽散射来描述边界处的散射。他们证明，可分离模型无法刻画所有观察到的效应；特别是，由 $M_(p)$ 建模的镜面项会随圆柱体表面位置变化，同时还依赖于 $phi.alt$。他们提出了一个不可分离的散射模型，其中 $alpha$ 和 $beta_(m)$ 都随 $h$ 变化，并证明该模型能够非常准确地拟合其模拟结果。

到目前为止，我们描述的所有散射模型都是 BCSDF——它们用单个模型表示头发整个宽度上的总体散射。这类“远场”模型同时假设观察者位于远处，并且入射光照在头发宽度上均匀。实际上，如果使用路径追踪来模拟头发内部的多重散射，这两个假设都不成立。近期的两个模型考虑了沿头发宽度方向单个点处的散射，因此更适合准确模拟“近场”散射。

Yan 等人（2015）推广了 d’Eon 等人的模型，以考虑髓质中的散射；他们在毛皮内部建模了一个散射圆柱体，并使用对真实动物毛皮的多项测量验证了模型。后续工作提出了一种高效模型，同时支持近场和远场求值（Yan 等人，2017a）。

Chiang 等人（2016a）证明，在实践中可以省去 d’Eon 等人模型中沿宽度方向的积分；路径追踪所需的采样率也足以对曲线宽度上的散射进行积分，从而得到高效得多的实现。他们还提出了 $beta_(m)$ 和 $beta_(n)$ 的感知均匀参数化，我们已在 #raw("HairBxDF") 中实现了该参数化；此外，他们还给出了从反射率到 $sigma_(upright(a))$ 的逆映射，我们的 #raw("HairBxDF::SigmaAFromReflectance()") 方法采用了这一映射。

毛发与皮毛渲染方面近期的进一步进展包括 Khungurn 和 Marschner（2017）的工作，他们基于椭圆形纤维开发了一个散射模型，并表明将纤维建模为椭圆形而非圆柱形能够更好地拟合实测数据。Benamira 和 Pattanaik（2021）最近提出了一个同时考虑椭圆形纤维和衍射效应的模型，这些效应在人类头发的尺度上十分显著。

对织物单根纤维的建模与渲染和毛发与皮毛的处理密切相关。近期的工作包括 Zhao 等人（2016），他们将程序化纱线模型拟合到 CT 扫描的纱线上；以及 Aliaga 等人（2017），他们展示了多种布料纤维散射的复杂性，并通过预计算模拟为它们建立了表格化的散射函数。

==== 闪光与微观结构

本章中的微表面反射模型都基于这样一个假设：一个像素内可见的微表面数量非常多，以至于可以用它们的聚合统计行为来准确描述。对于许多真实世界的表面而言，这一假设并不成立，因为每个像素内可见的微表面数量可能相对较少；这类表面的例子包括闪亮的汽车漆和塑料。此外，许多并不被视为闪亮的粗糙表面（例如喷砂处理的塑料），在方向性高度集中的光照（例如太阳光）下也会呈现出明亮的高频闪光。

许多闪光渲染技术的一个共同特征是，它们用覆盖一个小区域（例如光线微分）的方向性和/或空间平均值来替代反射函数的点求值。采用这种方法，单个样本就足以找出一个像素内可见的所有闪光，从而显著加速渲染过程。

Jakob 等人（2014b）提出了一种渲染闪光的方法，他们开发了一个时间上一致的随机过程，在对空间-方向平均值求值的过程中即时采样闪光位置。Wang 等人（2018）表明，通过对空间维度和方向维度进行可分离的近似，可以提升该方法的性能。这些随机方法十分紧凑，但在可建模的闪光分布方面也非常受限。

在产品级渲染系统中，精细的表面细节通常使用凹凸贴图或法线贴图来建模。当这类表面具有高分辨率细节以及镜面 BRDF，并且受到尖锐（例如点光源或方向光）照明时，往往会产生闪亮的表面外观。与此同时，这类配置会产生一个极具挑战性的蒙特卡洛积分问题，这促使人们提出了许多专门用于渲染法线贴图镜面表面的方法。

Yan 等人（2014）提出了一种方法，将法线贴图组织成一个 4D 空间-方向数据结构，通过查询该结构可以找到发生反射的表面区域。Yan 等人（2016）通过将法线贴图转换为大量 4D 高斯函数的叠加（称为#emph[位置-法线分布]），大幅降低了反射查询的开销。尽管图像保真度极佳，但这些方法的开销可能相当可观：前者渲染缓慢，后者则需要冗长的预处理和大量存储。Zhu 等人（2019）通过聚类和法线贴图细节的运行时合成同时解决了这两个问题。Wang 等人（2020a）使用一个匹配输入纹理统计特性的半程序化模型，大幅降低了存储需求。Zeltner 等人（2020）提出了一种类牛顿方程求解迭代方法，可以在法线贴图的纹素内随机地找到闪光。Atanasov 等人（2021）开发了一种多层数据结构，用于查找给定半程向量附近的闪光。

该领域的其他工作包括 Raymond 等人（2016），他们开发了渲染划痕表面的方法；以及 Kuznetsov 等人，他们训练生成对抗网络来表示微几何结构（Kuznetsov 等人 2019）。Chermain 等人（2019）在这类模型中纳入了微结构面片之间多重散射的影响，Chermain 等人（2021）则为闪光 NDF 提出了一种可见法线采样技术。Loubet 等人最近开发了一种采样镜面路径的技术，既适用于渲染焦散，也适用于渲染闪光（2020）。

==== 波动光学

几乎所有基于物理的渲染器都基于以几何方式近似波动光学行为的定律。从高层来看，鉴于所描绘物体相对于光的波长而言尺度巨大，这些近似是合理的。与此同时，只要几何特征出现在与光的波长相当的尺度上，波动光学特性就会显现出来，而这样的特征确实可能存在于本身远大于波长的物体上。

例如，考虑水洼上的一层油膜、光滑金属表面上的细微划痕，或具有微米级表面微结构的物体。这些情况都可能呈现出由光的干涉引起的显著结构性色彩，而纯几何模拟无法再现这种现象。在这种情况下，人们可能倾向于切换到完整的光的波动光学模拟，但这种思路很快就会遇到根本性的限制：例如，使用时域有限差分（FDTD）方法，模拟域需要以 $< 100 upright("nm")$ 的分辨率进行离散化，并使用亚飞秒时间步长进行模拟。这在研究微米尺度的局部行为时仍然可行，但对于以厘米甚至米为单位的场景来说实际上是不可行的。这些挑战促使人们提出了许多专门的方法，在原本基于几何的模拟中重新引入这类波动光学效应。

Moravec（1981）率先将波动光学模型应用于计算机图形学。该领域的其他早期工作包括 Bahar 和 Chakrabarti（1987）以及 Stam（1999），后者对来自随机结构和周期性结构的衍射效应进行了建模。Cuypers 等人（2012）使用基于 Wigner 分布函数的带符号 BSDF 对多种衍射现象进行了建模。

Musbach 等人（2013）采用 FDTD 获得了闪蝶虹彩微结构的 BRDF。他们的论文为该主题的早期工作提供了大量参考文献。Dhillon 等人（2014）建立了一个模型，用于描述蛇皮等小尺度生物特征所产生的衍射。Belcour 和 Barla（2017）对粗糙微表面上的薄膜虹彩进行了建模，并展示了这种效应对皮革等材料的重要性，以及如何在基于 RGB 的模拟中高效计算由此产生的光谱变化。Werner 等人（2017）提出了一个用于渲染带有虹彩划痕表面的模型。Yan 等人（2018）提出了一种表面微结构模型，该模型对相干面积进行积分以产生虹彩闪光，揭示了几何建模与基于波的建模之间的显著差异。Toisoul 和 Ghosh（2017）提出了一种捕获并再现周期性光栅状结构外观的方法。Xia 等人（2020b）表明，衍射和干涉在纤维尺度上具有重要意义，并提出了一个基于波动光学的纤维散射模型，同时用测量数据对其进行了验证。

与上述再现强烈随角异色效应的应用不同，已有若干研究探讨了基于波的建模如何改进常见材料（例如粗糙塑料或导电表面）的建模。Löw 等人（2012）在拟合 MERL 数据库中的材料时，提出并比较了几何 BRDF 模型与基于波的 BRDF 模型。Dong 等人（2015）使用轮廓仪测量了金属样品的表面微结构，并据此构建了几何模型和基于波的模型，随后将二者与测角光度测量结果进行了比较。Holzschuch 和 Pacanowski（2017）将衍射效应集成到微表面模型中，并表明这样能更贴近测量数据。

==== 其他主题

朗伯 BRDF 是一种理想化模型；如前所述，它并不能精确匹配许多真实世界中的 BRDF。Oren 和 Nayar（1994）提出了一种基于朗伯微表面的改进模型，允许指定表面粗糙度。d’Eon 最近（2021）提出了一种基于朗伯球体散射的模型，能够很好地匹配许多材料的外观。

许多研究者通过建模反射表面的小尺度几何特征来研究 BRDF。这方面的工作包括：Cabral、Max 和 Springmeyer（1987）根据凹凸贴图计算 BRDF；Fournier（1992）提出的法线分布函数；以及 Westin、Arvo 和 Torrance（1992）提出的一种技术，他们使用蒙特卡洛光线追踪对微几何产生的反射进行统计建模，并用球谐函数表示所得的 BRDF。Wu 等人（2011）开发了一个系统，可以对微几何进行建模并指定其底层 BRDF，同时交互式预览所得的宏观 BRDF；Falster 等人（2020）计算了微几何的 BSDF，同时考虑了多次散射和衍射。

#raw("pbrt") 中没有对光的偏振效应进行建模，尽管在某些场景中这可能是一种重要效应；例如，关于如何扩展渲染器以考虑这种效应，可参见 Tannenbaum、Tannenbaum 和 Wozny（1994）的论文。荧光现象，即光以不同于入射照明的波长被反射，同样没有在 #raw("pbrt") 中建模；有关这一主题的更多信息，可参见 Glassner（1994）以及 Wilkie 等人（2006）。

针对各种特定类型表面的反射建模已受到研究者的关注，并由此产生了专门的反射模型。例如木材（Marschner 等人，2005）、汽车漆（Ergun 等人，2016）、纸张（Papas 等人，2014）和珠光材料（Guillén 等人，2020）。布料仍然是一种特别难以渲染的材料；有关这一领域工作的全面综述，可参见 Castillo 等人（2019）最近的综述。

对 BSDF 进行良好采样是高效图像合成的关键组成部分。Szécsi 等人（2003）评估了由多个波瓣组成的 BSDF 的不同采样方法。通常只能对 BSDF 的某些因子进行采样（例如，使用可见微表面法线分布对 Torrance–Sparrow BRDF 进行采样时）；Herholz 等人针对 BSDF 拟合参数化采样分布，以便更有效地对其进行采样（Herholz 等人，2018）。

#raw("pbrt") 的测试套件使用统计假设检验来验证其 BSDF 采样例程的正确性。使用统计测试验证这类与图形学相关的蒙特卡洛采样例程的想法，最早由 Subr 和 Arvo（2007a）提出。#raw("pbrt") 中使用的 $chi^(2)$ 测试变体最初由 Jakob（2010）作为 #emph[Mitsuba] 渲染器的一部分开发。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Aliaga, C., C. Castillo, D. Gutiérrez, M. A. Otaduy, J. Lopez-Moreno, and A. Jarabo. 2017. An appearance model for textile fibers. #emph[Computer Graphics Forum] #emph[36] (4), 35–45.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Atanasov, A., A. Wilkie, V. Koylazov, and J. Křivánek. 2021. A multiscale microfacet model based on inverse bin mapping. #emph[Computer Graphics Forum (Proceedings of Eurographics)] #emph[40] (2), 103–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Baek, S.-H., T. Zeltner, H. J. Ku, I. Hwang, X. Tong, W. Jakob, and M. H. Kim. 2020. Image-based acquisition and modeling of polarimetric reflectance. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[39] (4), 139:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bagher, M. M., J. M. Snyder, and D. Nowrouzezahrai. 2016. A non-parametric factor microfacet model for isotropic BRDFs. #emph[ACM Transactions on Graphics] #emph[35] (5), 159:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bahar, E., and S. Chakrabarti. 1987. Full-wave theory applied to computer-aided graphics for 3D objects. #emph[IEEE Computer Graphics and Applications] #emph[7] (7), 46–60.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Banks, D. C. 1994. Illumination in diverse codimensions. In #emph[Proceedings of SIGGRAPH ’94], Computer Graphics Proceedings, Annual Conference Series, 327–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Barla, P., R. Pacanowski, and P. Vangorp. 2018. A composite BRDF model for hazy gloss. #emph[Computer Graphics Forum] #emph[37] (4), 55–66.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Beckmann, P., and A. Spizzichino. 1963. #emph[The Scattering of Electromagnetic Waves from Rough Surfaces]. New York: Pergamon.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Belcour, L. 2018. Efficient rendering of layered materials using an atomic decomposition with statistical operators. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[37] (4), 73:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Belcour, L., and P. Barla. 2017. A practical extension to microfacet theory for the modeling of varying iridescence. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[36] (4), 65:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Benamira, A., and S. Pattanaik. 2021. A combined scattering and diffraction model for elliptical hair rendering. #emph[Computer Graphics Forum (Proceedings of EGSR 2021)] #emph[40] (4), 163–75.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blinn, J. F. 1977. Models of light reflection for computer synthesized pictures. #emph[Computer Graphics (SIGGRAPH ’77 Proceedings)] #emph[11], 192–98.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blumer, A., J. Novák, R. Habel, D. Nowrouzezahrai, and W. Jarosz. 2016. Reduced aggregate scattering operators for path tracing. #emph[Computer Graphics Forum] #emph[35] (7), 461–73.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bracewell, R. N. 2000. #emph[The Fourier Transform and Its Applications]. New York: McGraw-Hill.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cabral, B., N. Max, and R. Springmeyer. 1987. Bidirectional reflection functions from surface bump maps. #emph[Computer Graphics (SIGGRAPH ’87 Proceedings)] #emph[21], 273–81.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Castillo, C., J. López-Moreno, and C. Aliaga. 2019. Recent advances in fabric appearance reproduction. #emph[Computers & Graphics] #emph[84], 103–21.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chermain, X., B. Sauvage, J.-M. Dischler, and C. Dachsbacher. 2021. Importance sampling of glittering BSDFs based on finite mixture distributions. #emph[Proceedings of the Eurographics Symposium on Rendering], 45–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chermain, X., F. Claux, and S. Mérillou. 2019. Glint rendering based on a multiple-scattering patch BRDF. #emph[Computer Graphics Forum] #emph[38] (4), 27–37.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chiang, M. J.-Y., B. Bitterli, C. Tappan, and B. Burley. 2016a. A practical and controllable hair and fur model for production path tracing. #emph[Computer Graphics Forum (Proceedings of Eurographics 2016)] #emph[35] (2), 275–83.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Collett, E. 1993. #emph[Polarized Light: Fundamentals and Applications]. New York: Marcel Dekker.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Conty Estevez, A., and C. Kulla. 2017. Production friendly microfacet sheen BRDF. #emph[SIGGRAPH 2017 Talks].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L., and K. E. Torrance. 1981. A reflectance model for computer graphics. #emph[Computer Graphics (SIGGRAPH ’81 Proceedings)] #emph[15], 307–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L., and K. E. Torrance. 1982. A reflectance model for computer graphics. #emph[ACM Transactions on Graphics] #emph[1] (1), 7–24.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cuypers, T., T. Haber, P. Bekaert, S. B. Oh, and R. Raskar. 2012. Reflectance model for diffraction. #emph[ACM Transactions on Graphics] #emph[31] (5), 122:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[d’Eon, E. 2013. Notes on #emph[An energy-conserving hair reflectance model].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[d’Eon, E. 2021. An analytic BRDF for materials with spherical Lambertian scatterers. #emph[Computer Graphics Forum (Proceedings of EGSR)] #emph[40] (4), 153–61.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[d’Eon, E., G. Francois, M. Hill, J. Letteri, and J.-M. Aubry. 2011. An energy-conserving hair reflectance model. #emph[Computer Graphics Forum] #emph[30] (4), 1181–87.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[d’Eon, E., S. Marschner, and J. Hanika. 2013. Importance sampling for physically-based hair fiber models. #emph[SIGGRAPH Asia 2013 Technical Briefs], 25:1–4.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[d’Eon, E., S. Marschner, and J. Hanika. 2014. A fiber scattering model with non-separable lobes—supplemental report. In #emph[SIGGRAPH 2014 Talks], 46:1.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dana, K. J., B. van Ginneken, S. K. Nayar, and J. J. Koenderink. 1999. Reflectance and texture of real-world surfaces. #emph[ACM Transactions on Graphics] #emph[18] (1), 1–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dhillon, D. S., J. Teyssier, M. Single, I. Gaponenko, M. C. Milinkovitch, and M. Zwicker. 2014. Interactive diffraction from biological nanostructures. #emph[Computer Graphics Forum] #emph[33] (8), 177–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dong, Z., B. Walter, S. Marschner, and D. P. Greenberg. 2015. Predicting appearance from measured microgeometry of metal surfaces. #emph[ACM Transactions on Graphics] #emph[35] (1), 9:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Donner, C., and H. W. Jensen. 2006. A spectral BSSRDF for shading human skin. #emph[Rendering Techniques 2006: 17th Eurographics Workshop on Rendering], 409–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dorsey, J., and P. Hanrahan. 1996. Modeling and rendering of metallic patinas. In #emph[Proceedings of SIGGRAPH ’96], 387–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dupuy, J., and W. Jakob. 2018. An adaptive parameterization for efficient material acquisition and rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[37] (6), 274:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dupuy, J., E. Heitz, J.-C. Iehl, P. Poulin, and V. Ostromoukhov. 2015. Extracting microfacet-based BRDF parameters from arbitrary materials with power iterations. #emph[Computer Graphics Forum (Proceedings of the 2015 Eurographics Symposium on Rendering)] #emph[34] (4), 21–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ergun, S., S. Önel, and A. Ozturk. 2016. A general micro-flake model for predicting the appearance of car paint. #emph[Eurographics Symposium on Rendering—Experimental Ideas and Implementations], 65–71.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Falster, V., A. Jarabo, and J. R. Frisvad. 2020. Computing the bidirectional scattering of a microstructure using scalar diffraction theory and path tracing. #emph[Computer Graphics Forum] #emph[39] (7), 231–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fournier, A. 1992. Normal distribution functions and multiple surfaces. #emph[Graphics Interface ’92 Workshop on Local Illumination], 45–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gamboa, L. E., A. Gruson, and D. Nowrouzezahrai. 2020. An efficient transport estimator for complex layered materials. #emph[Computer Graphics Forum] #emph[39] (2), 363–71.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. 1994. A model for fluorescence and phosphorescence. #emph[Proceedings of the Fifth Eurographics Workshop on Rendering], 57–68.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Goldman, D. B. 1997. Fake fur rendering. #emph[Proceedings of SIGGRAPH ’97], Computer Graphics Proceedings, Annual Conference Series, 127–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Guarnera, D., G. Guarnera, A. Ghosh, C. Denk, and M. Glencross. 2016. BRDF representation and acquisition. #emph[Computer Graphics Forum (Eurographics State of the Art Report)] #emph[35] (2), 625–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Guillén, I., J. Marco, D. Gutierrez, W. Jakob, and A. Jarabo. 2020. A general framework for pearlescent materials. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[39] (6), 253:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Guo, J., J. Qian, Y. Guo. and J. Pan. 2017. Rendering thin transparent layers with extended normal distribution functions. #emph[IEEE Transactions on Visualization & Computer Graphics] #emph[23] (9), 2108–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Guo, Y., M. Hašan, and S. Zhao. 2018. Position-free Monte Carlo simulation for arbitrary layered BSDFs. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[37] (6), 279:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hall, R. 1989. #emph[Illumination and Color in Computer Generated Imagery]. New York: Springer-Verlag.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hanrahan, P., and W. Krueger. 1993. Reflection from layered surfaces due to subsurface scattering. #emph[Computer Graphics (SIGGRAPH ’93 Proceedings)], 165–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E. 2014. Understanding the masking-shadowing function in microfacet-based BRDFs. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[3] (2), 32–91.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E. 2015. Derivation of the microfacet $upright(Lambda) (omega)$ function. Personal communication.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E. 2018. Sampling the GGX distribution of visible normals. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[7] (4), 1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E., and E. d’Eon. 2014. Importance sampling microfacet-based BSDFs using the distribution of visible normals. #emph[Computer Graphics Forum (Proceedings of the 2014 Eurographics Symposium on Rendering)] #emph[33] (4), 103–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E., J. Hanika, E. d’Eon, and C. Dachsbacher. 2016b. Multiple-scattering microfacet BSDFs with the Smith model. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[35] (4), 58:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Herholz, S., O. Elek, J. Schindel, J. Křivánek, and H. P. A. Lensch. 2018. A unified manifold framework for efficient BRDF sampling based on parametric mixture models. #emph[Eurographics Symposium on Rendering—Experimental Ideas and Implementations], 41–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hery, C., and R. Ramamoorthi. 2012. Importance sampling of reflection from hair fibers. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[1] (1), 1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Holzschuch, N., and R. Pacanowski. 2017. A two-scale microfacet reflectance model combining reflection and diffraction. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[36] (4), 66:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jakob, W. 2010. Mitsuba renderer. http://www.mitsuba-renderer.org.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jakob, W. 2012. Numerically stable sampling of the von Mises Fisher distribution on $S^(2)$ (and other tricks). https://www.mitsuba-renderer.org/ wenzel/files/vmf.pdf.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jakob, W., E. d’Eon, O. Jakob, and S. Marschner. 2014a. A comprehensive framework for rendering layered materials. #emph[ACM Transactions on Graphics] #emph[33] (4), 118:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jakob, W., M. Hašan, L.-Q. Yan, J. Lawrence, R. Ramamoorthi, and S. Marschner. 2014b. Discrete stochastic microfacet models. #emph[ACM Transactions on Graphics] #emph[33] (4), 115:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kajiya, J. T. 1985. Anisotropic reflection models. #emph[Computer Graphics (Proceedings of SIGGRAPH ’85)] #emph[19], 15–21.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kajiya, J. T., and T. L. Kay. 1989. Rendering fur with three dimensional textures. #emph[Computer Graphics (Proceedings of SIGGRAPH ’89)] #emph[23], 271–80.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kelemen, C., and L. Szirmay-Kalos. 2001. A microfacet based coupled specular-matte BRDF model with importance sampling. #emph[Eurographics 2001—Short Presentations].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Khungurn, P., and S. Marschner. 2017. Azimuthal scattering from elliptical hair fibers. #emph[ACM Transactions on Graphics] #emph[36] (2), 13:1–23.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kulla, C., and A. Conty Estevez. 2017. Revisiting physically based shading at Imageworks. #emph[SIGGRAPH 2017 Course Notes] #emph[2] (3).]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kurt, M., L. Szirmay-Kalos, and J. Křivánek. 2010. An anisotropic BRDF model for fitting and Monte Carlo rendering. #emph[SIGGRAPH Computer Graphics] #emph[44] (1), 3:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kuznetsov, A., M. Hašan, Z. Xu, L.-Q. Yan, B. Walter, N. K. Kalantari, S. Marschner, and R. Ramamoorthi. 2019. Learning generative models for rendering specular microgeometry. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[38] (6), 225:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Löw, J., J. Kronander, A. Ynnerman, and J. Unger. 2012. BRDF models for accurate and efficient rendering of glossy surfaces. #emph[ACM Transactions on Graphics] #emph[31] (1), 9:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lee, J. H., A. Jarabo, D. S. Jeon, D. Gutierrez, and M. H. Kim. 2018. Practical multiple scattering for rough surfaces. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[37] (6), 275:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Loubet, G., T. Zeltner, N. Holzschuch, and W. Jakob. 2020. Slope-space integrals for specular next event estimation. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[39] (6), 239:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, G., J. Meseth, M. Sattler, R. Sarlette, and R. Klein. 2005. Acquisition, synthesis and rendering of bidirectional texture functions. #emph[Computer Graphics Forum (Eurographics State of the Art Report)] #emph[24] (1), 83–109.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Marschner, S. 1998. Inverse rendering for computer graphics. Ph.D. thesis, Cornell University.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Marschner, S. R., H. W. Jensen, M. Cammarano, S. Worley, and P. Hanrahan. 2003. Light scattering from human hair fibers. #emph[ACM Transactions on Graphics] #emph[22] (3), 780–91.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Marschner, S., S. Westin, A. Arbree, and J. Moon. 2005. Measuring and modeling the appearance of finished wood. In #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2005)] #emph[24] (3), 727–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Matusik, W., H. Pfister, M. Brand, and L. McMillan. 2003a. Efficient isotropic BRDF measurement. In #emph[Proceedings of the 14th Eurographics Workshop on Rendering], 241–47.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Matusik, W., H. Pfister, M. Brand, and L. McMillan. 2003b. A data-driven reflectance model. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2003)] #emph[22] (3), 759–69.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Moravec, H. 1981. 3D graphics and the wave theory. In #emph[Computer Graphics], Volume 15, 289–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Musbach, A., G. W. Meyer, F. Reitich, and S. H. Oh. 2013. Full wave modelling of light propagation and reflection. #emph[Computer Graphics Forum] #emph[32] (6), 24–37.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nielsen, J. B., H. W. Jensen, and R. Ramamoorthi. 2015. On optimal, minimal BRDF sampling for reflectance acquisition. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[34] (6), 186:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ogaki, S., Y. Tokuyoshi, and S. Schoellhammer. 2010. An empirical fur shader. In #emph[SIGGRAPH Asia 2010 Sketches], 16:1–2.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Oren, M., and S. K. Nayar. 1994. Generalization of Lambert’s reflectance model. In #emph[Proceedings of SIGGRAPH ’94, Computer Graphics Proceedings, Annual Conference Series], 239–46. New York: ACM Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ou, J., F. Xie, P. Krishnamachari, and F. Pellacini. 2012. ISHair: Importance sampling for hair scattering. #emph[Computer Graphics Forum (Proceedings of the 2012 Eurographics Symposium on Rendering)] #emph[31] (4), 1537–45.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Papas, M., K. de Mesa, and H. W. Jensen. 2014. A physically-based BSDF for modeling the appearance of paper. #emph[Computer Graphics Forum (Proceedings of the 2014 Eurographics Symposium on Rendering)] #emph[33] (4), 133–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pekelis, L., C. Hery, R. Villemin, and J. Ling. 2015. A data-driven light scattering model for hair. #emph[Pixar Technical Memo 15-02].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pharr, M., and P. M. Hanrahan. 2000. Monte Carlo evaluation of non-linear scattering equations for subsurface reflection. In #emph[Proceedings of ACM SIGGRAPH 2000], Computer Graphics Proceedings, Annual Conference Series, 75–84.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Phong, B.-T. 1975. Illumination for computer generated pictures. #emph[Communications of the ACM] #emph[18] (6), 311–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Poulin, P., and A. Fournier. 1990. A model for anisotropic reflection. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’90)], Volume 24, 273–82.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Randrianandrasana, J., P. Callet, and L. Lucas. 2021. Transfer matrix based layered materials rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 177:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Raymond, B., G. Guennebaud, and P. Barla. 2016. Multi-scale rendering of scratched materials using a structured SVBRDF model. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[35] (4), 57:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ribardière, M., B. Bringier, D. Meneveaux, and L. Simonot. 2017. STD: Student’s t-distribution of slopes for microfacet based BSDFs. #emph[Computer Graphics Forum] #emph[36] (2), 421–29.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ribardière, M., B. Bringier, L. Simonot, and D. Meneveaux. 2019. Microfacet BSDFs generated from NDFs and explicit microgeometry. #emph[ACM Transactions on Graphics] #emph[38] (5), 143:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ross, V., D. Dion, and G. Potvin. 2005. Detailed analytical approach to the Gaussian surface bidirectional reflectance distribution function specular component applied to the sea surface. #emph[Journal of the Optical Society of America] #emph[22] (11), 2442–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rusinkiewicz, S. 1998. A new change of variables for efficient BRDF representation. In #emph[Proceedings of the Eurographics Rendering Workshop], 11–23.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sadeghi, I., H. Pritchett, H. W. Jensen, and R. Tamstorf. 2010. An artist friendly hair shading system. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2010)] #emph[29] (4), 56:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Simonot, L. 2009. Photometric model of diffuse surfaces described as a distribution of interfaced Lambertian facets. #emph[Applied Optics] #emph[48] (30), 5793–801.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Smith, B. 1967. Geometrical shadowing of a random rough surface. #emph[IEEE Transactions on Antennas and Propagation] #emph[15] (5), 668–71.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sommerfeld, A., and J. Runge. 1911. Anwendungen der vektorrechnung auf die grundlagen der geometrischen optik. #emph[Annalen der Physik] #emph[340] (7), 277–98.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stam, J. 1999. Diffraction shaders. In #emph[Proceedings of SIGGRAPH ’99], Computer Graphics Proceedings, Annual Conference Series, 101–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stam, J. 2001. An illumination model for a skin layer bounded by rough surfaces. In #emph[Rendering Techniques 2001: 12th Eurographics Workshop on Rendering], 39–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stark, M., J. Arvo, and B. Smits. 2005. Barycentric parameterizations for isotropic BRDFs. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[11] (2), 126–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stokes, G. G. 1860. On the intensity of the light reflected from or transmitted through a pile of plates. In #emph[Proceedings of the Royal Society of London 11], 545–56.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Subr, K., and J. Arvo. 2007a. Statistical hypothesis testing for assessing Monte Carlo estimators: Applications to image synthesis. In #emph[Pacific Graphics ’97], 106–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Szécsi, L., L. Szirmay-Kalos, and C. Kelemen. 2003. Variance reduction for Russian roulette. #emph[Journal of the World Society for Computer Graphics (WSCG)] #emph[11] (1).]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tannenbaum, D. C., P. Tannenbaum, and M. J. Wozny. 1994. Polarization and birefringency considerations in rendering. In #emph[Proceedings of SIGGRAPH ’94], Computer Graphics Proceedings, Annual Conference Series, 221–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Toisoul, T., and A. Ghosh. 2017. Practical acquisition and rendering of diffraction effects in surface reflectance. #emph[ACM Transactions on Graphics] #emph[36] (5), 166:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Torrance, K. E., and E. M. Sparrow. 1967. Theory for off-specular reflection from roughened surfaces. #emph[Journal of the Optical Society of America] #emph[57] (9), 1105–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Trowbridge, S., and K. P. Reitz. 1975. Average irregularity representation of a rough ray reflection. #emph[Journal of the Optical Society of America] #emph[65] (5), 531–36.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Turquin, E., 2019. Practical multiple scattering compensation for microfacet models. #emph[Industrial Light & Magic Technical Report].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Twomey, S., H. Jacobowitz, and H. B. Howell. 1966. Matrix methods for multiple-scattering problems. #emph[Journal of the Atmospheric Sciences] #emph[32], 289–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vávra, R., and J. Filip. 2016. Minimal sampling for effective acquisition of anisotropic BRDFs. #emph[Computer Graphics Forum] #emph[35] (7), 299–309.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[van de Hulst, H. C. 1980. #emph[Multiple Light Scattering]. New York: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walter, B., S. Marschner, H. Li, and K. Torrance. 2007. Microfacet models for refraction through rough surfaces. In #emph[Rendering Techniques 2007 (Proc. Eurographics Symposium on Rendering)], 195–206.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walter, B., Z. Dong, S. Marschner, and D. Greenberg. 2015. The ellipsoid normal distribution function. #emph[Supplemental material of] Predicting Appearance from Measured Microgeometry of Metal Surfaces, #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[35] (4), 9:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wang, B., L. Wang, and N. Holzschuch. 2018. Fast global illumination with discrete stochastic microfacets using a filterable model. #emph[Computer Graphics Forum] #emph[37] (7), 55–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wang, B., M. Hašan, N. Holzschuch, and L.-Q. Yan. 2020a. Example-based microstructure rendering with constant storage. #emph[ACM Transactions on Graphics] #emph[39] (5), 162:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ward, K., F. Bertails, T.-Y. Kim, S. R. Marschner, M.-P. Cani, and M. Lin. 2007. A survey on hair modeling: Styling, simulation, and rendering. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[13] (2), 213–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Weidlich, A., and A. Wilkie. 2007. Arbitrarily layered micro-facet surfaces. In #emph[Proceedings of the 5th International Conference on Computer Graphics and Interactive Techniques in Australia and Southeast Asia (GRAPHITE ’07)], 171–78.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Weier, P., and L. Belcour. 2020. Rendering layered materials with anisotropic interfaces. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[9] (2), 37–57.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Werner, S., Z. Velinov, W. Jakob, and M. Hullin. 2017. Scratch iridescence: Wave-optical rendering of diffractive surface structure. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[36] (6), 207:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Westin, S., J. Arvo, and K. Torrance. 1992. Predicting reflectance functions from complex surfaces. #emph[Computer Graphics] #emph[26] (2), 255–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Weyrich, T., P. Peers, W. Matusik, and S. Rusinkiewicz. 2009. Fabricating microgeometry for custom surface reflectance. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2008)] #emph[28] (3), 32:1–6.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wilkie, A., A. Weidlich, C. Larboulette, and W. Purgathofer. 2006. A reflectance model for diffuse fluorescent surfaces. In #emph[Proceedings of GRAPHITE], 321–31.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wilkie, A., and A. Weidlich. 2012. Polarised light in computer graphics. #emph[SIGGRAPH Asia 2012 Course Notes.]]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wolff, L. B., and D. J. Kurlander. 1990. Ray tracing with polarization parameters. #emph[IEEE Computer Graphics and Applications] #emph[10] (6), 44–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wu, H., J. Dorsey, and H. Rushmeier. 2011. Physically-based interactive bi-scale material design. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2011)] #emph[30] (6), 145:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Xia, M., B. Walter, C. Hery, and S. Marschner. 2020a. Gaussian product sampling for rendering layered materials. #emph[Computer Graphics Forum] #emph[39] (1), 420–35.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Xia, M., B. Walter, E. Michielssen, D. Bindel, and S. Marschner. 2020b. A wave optics based fiber scattering model. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[39] (6), 1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Xie, F., and P. Hanrahan. 2018. Multiple scattering from distributions of specular v-grooves. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[37] (6), 276:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yan, L.-Q., C.-W. Tseng, H. W. Jensen, and R. Ramamoorthi. 2015. Physically-accurate fur reflectance: Modeling, measurement, and rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2015)] #emph[34] (6), 185:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yan, L.-Q., H. W. Jensen, and R. Ramamoorthi. 2017a. An efficient and practical near and far field fur reflectance model. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[36] (4), 67:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yan, L.-Q., M. Hašan, B. Walter, S. Marschner, and R. Ramamoorthi. 2018. Rendering specular microgeometry with wave optics. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[37] (4), 75:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yan, L.-Q., M. Hašan, S. Marschner, and R. Ramamoorthi. 2016. Position-normal distributions for efficient rendering of specular microstructure. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[35] (4), 56:1–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yan, L.-Q., M. Hašan, W. Jakob, J. Lawrence, S. Marschner, and R. Ramamoorthi. 2014. Rendering glints on high-resolution normal-mapped specular surfaces. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2014)] #emph[33] (4), 116:1–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zeltner, T., and W. Jakob. 2018. The layer laboratory: A calculus for additive and subtractive composition of anisotropic surface reflectance. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[37] (4), 74:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zeltner, T., I. Georgiev, and W. Jakob. 2020. Specular manifold sampling for rendering high-frequency caustics and glints. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[39] (4), 149:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhao, S., F. Luan, and K. Bala. 2016. Fitting procedural yarn models for realistic cloth rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[35] (4), 51:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhu, J., Y. Xu, and L. Wang. 2019. A stationary SVBRDF material modeling method based on discrete microsurface. #emph[Computer Graphics Forum] #emph[38] (7), 745–54.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zinke, A., and A. Weber. 2007. Light scattering from filaments. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[13] (2), 342–56.]]

#v(0.25em)

== 习题

+ 光学中的费马原理表明，光从折射率为 $eta_(1)$ 的介质中的点 $upright(p)_(1)$ 传播到折射率为 $eta_(2)$ 的介质中的点 $upright(p)_(2)$ 时，会沿着使从第一个点到第二个点所需时间最短的路径传播。斯涅尔定律可以直接由这一事实推导出来。


  #figure(
    [
  #image("/figures/Reflection_Models__pha09f56.svg", width: 180.0pt)
    ],
    caption: [图 9.56：斯涅尔定律的推导。可以使用费马原理推导斯涅尔定律，该原理指出，光会沿着在两点之间传播所需时间最短的路径。因此可以证明，两种介质边界处的折射角 $theta$ 正是使从 $upright(p)_(1)$ 到边界上一点 $upright(p)$ 所花时间，加上从该点传播到 $upright(p)_(2)$ 所需时间之和最小的角度。],
    numbering: none,
    gap: 8pt,
  )


  考虑光在由一个平面边界分隔的两个点 $upright(p)_(1)$ 和 $upright(p)_(2)$ 之间传播。光从 $upright(p)_(1)$ 传播到 $upright(p)_(2)$ 时，可能在边界上的任意一点穿过该边界（见图 9.56，其中展示了两个这样的可能点 $upright(p)'$ 和 $upright(p)''$）。回想一下，在折射率恒定的介质中，光在两点之间传播所需的时间与两点间的距离乘以该介质的折射率成正比。利用这一事实，证明边界上使从 $upright(p)_(1)$ 到 $upright(p)_(2)$ 的总传播时间最短的点 $upright(p)'$，正是满足 $eta_(1) sin theta_(1) = eta_(2) sin theta_(2)$ 的点。

+ 阅读 d’Eon（2021）最近的论文，其中描述了一种基于大量球形颗粒聚集散射模型的 BRDF，这些颗粒本身是朗伯体。将该方法实现为 #raw("pbrt") 中的一个新的 #raw("BxDF")，并渲染图像，将其视觉外观与 #raw("DiffuseBxDF") 的视觉外观进行比较。

+ 阅读 Wolff 和 Kurlander（1990）的论文以及 Wilkie 和 Weidlich（2012）的课程讲义，并将其中描述的一些技术应用于修改 #raw("pbrt")，以建模光的偏振效应。（Collett（1993）对偏振原理提供了更深入的综述。）搭建一些场景并渲染其图像，以展示在精确建模偏振时出现的显著差异。为此，你需要实现偏振版的菲涅耳方程，并添加建模线偏振器和相位延迟片等光学元件的 BSDF。

+ 搭建一个场景，其中粗糙平面由大量镜面微表面构成真实的几何模型，并用一个面光源对其照明。#footnote[必须使用面光源而非点光源或方向光，这是由于镜面表面上观察光源的方式存在微妙之处。对于 #raw("pbrt") 中所用的光传输算法，无穷小的点光源在镜面表面上是永远不可见的。这是光线追踪渲染器的典型局限，在实践中通常不会造成困扰。] 将相机放置在场景中，使得每个像素的面积内包含极大量的微表面，并使用数百或数千个像素采样来渲染该场景的图像。将结果与使用基于微表面的 BRDF 模型的平面进行对比。如果你尝试调整微表面 BRDF 的参数，这两种方法能匹配到什么程度？你能否构造出这样的例子：由于更好地建模了遮蔽、自阴影以及微表面之间的相互反射，使用真实微表面渲染的图像明显更加真实？

+ 本章中基于微表面的 BSDF 的一个不足之处是它们没有考虑微表面之间的多次散射。研究该领域的已有工作，包括 Heitz 等人（2016b）的随机多次散射模型，以及 Lee 等人（2018）和 Xie 与 Hanrahan（2018）的解析模型，并在 #raw("pbrt") 中实现其中一种方法。然后实现一种多次散射的近似模型，例如 Kulla 和 Conty Estevez（2017）或 Turquin（2019）提出的模型。渲染出的图像与 #raw("pbrt") 当前的实现有何不同？这些近似方法与更全面的方法能匹配到什么程度？执行时间相比又如何？

+ 回顾第 9.8 节中概述并在 Dupuy 和 Jakob（2018）中详细阐述的算法，它们可以高效地求出材质法线分布函数的近似，并利用它来测量 BRDF。按照这一方法实现一个#emph[虚拟变角光度计]：你向 #raw("pbrt") 提供复杂表面（布料、天鹅绒等）的微几何描述及其底层反射属性，然后通过在微几何中模拟光路来对 BSDF 进行虚拟测量。将此模拟的结果存储为 #raw("MeasuredBxDFData") 所使用的文件格式，然后渲染图像，对比使用表格化表示与直接渲染微几何的效果。图像对比如何？使用 #raw("MeasuredBxDFData") 在计算效率上能提高多少？

+ Marschner 等人（2003）指出，人类头发的横截面实际上是椭圆形的，这会因焦散而在头发上产生闪光；Khungurn 和 Marschner（2017）的后续工作提出了一个考虑该效应的模型，并表明它与人类头发散射的测量结果吻合良好。按照他们的方法扩展此处的 #raw("HairBxDF") 实现。你需要解决的一个问题是，#raw("Curve::Intersect()") 返回的 $∂ upright(p) / ∂ v$ 始终垂直于入射光线，这会导致方位角坐标系的不同朝向。对于我们已实现的模型来说这不是问题，因为它只作用于头发坐标系中角度 $phi.alt$ 之间的差值。但对于椭圆形头发，就需要一个一致的方位角坐标系。

+ 阅读 Yan 等人关于毛发散射的论文（2015）并实现他们的模型，该模型考虑了毛发中髓质的散射。渲染图像，展示考虑这一因素与当前实现相比的差异。你还可以参考 Chiang 等人（2016a）的第 4.3 节，其中讨论了用于建模底层绒毛（位于表层之下、更短更卷曲的毛发）的扩展，以及一种更#emph[临时性]的、用于考虑髓质散射影响的方法。

+ 阅读本章“扩展阅读”部分中关于高效渲染闪光的一篇或多篇论文。当表面微观结构足够大或观察距离足够近，以至于微表面朝向连续分布的假设不再成立时，闪光就会显现出来。然后选择其中一种方法并在 #raw("pbrt") 中实现。渲染图像以展示该方法所能产生的效果。


