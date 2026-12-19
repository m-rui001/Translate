// 6 Shapes
#import "../cetz_figs.typ": *
= 第 6 章 形状

在本章中，我们将介绍 #raw("pbrt") 对球体和三角形等几何图元的抽象。在光线追踪器中，审慎地抽象几何形状是实现清晰系统设计的关键组成部分，而形状也是采用面向对象方法的理想候选者。所有几何图元都实现一个通用接口，渲染器的其余部分可以通过该接口使用这些图元，而无须了解底层形状的任何细节。这使得将 #raw("pbrt") 的几何子系统与着色子系统分离成为可能。

#raw("pbrt") 通过两层抽象隐藏了图元的细节。#raw("Shape") 接口提供对图元基本几何属性的访问，例如表面积和包围盒，并提供光线求交例程。随后，#raw("Primitive") 接口封装有关图元的其他非几何信息，例如材质属性。渲染器的其余部分只需处理抽象的 #raw("Primitive") 接口。本章将重点讨论仅涉及几何的 #raw("Shape") 类；#raw("Primitive") 接口是第 7 章的核心主题。

== 6.1 基本形状接口

#raw("Shape") 的接口定义在文件 #raw("base/shape.h") 中，形状的具体实现则位于 #raw("shapes.h") 和 #raw("shapes.cpp") 中。#raw("Shape") 类定义了一般的形状接口。

```
<<Shape Definition>>=
class Shape : public TaggedPointer<Sphere, Cylinder, Disk, Triangle,
                                   BilinearPatch, Curve> {
  public:
    <<Shape Interface>>
};
```

=== 6.1.1 包围

#raw("pbrt") 渲染的场景通常包含计算开销很大的对象。对于许多操作，拥有一个包围对象的 3D #emph[包围体]很有用。例如，如果一条光线没有穿过某个包围体，#raw("pbrt") 就可以避免针对该光线处理其中的所有对象。

轴对齐包围盒是一种方便的包围体，因为只需六个浮点值即可存储。它们能够很好地贴合许多形状，而且测试光线与轴对齐包围盒是否相交的开销也相当低。因此，每个 #raw("Shape") 实现都必须能够使用由 #raw("Bounds3f") 表示的轴对齐包围盒来包围自身。返回的包围盒应位于渲染坐标系中（参见第 5.1.1 节关于坐标系的讨论）。

```
<<Shape Interface>>=
Bounds3f Bounds() const;
```

除了限定空间范围之外，形状还必须能够限定其表面法线的取值范围。#raw("NormalBounds()") 方法应使用 #raw("DirectionCone") 返回这样的范围，该类型在第 3.8.4 节中定义。法线范围在光照计算中尤其有用：当形状具有发射性时，它们有时可以高效地判定该形状不会照亮场景中的某个特定点。

```
<<Shape Interface>>+=
DirectionCone NormalBounds() const;
```

=== 6.1.2 光线与包围盒的相交

鉴于使用 #raw("Bounds3f") 实例来包围形状，我们将添加一个 #raw("Bounds3") 方法 #raw("Bounds3::IntersectP()")，用于检查光线与盒子的相交情况，并在存在交点时返回相交处的两个参数化 $t$ 值。

理解包围盒的一种方式是将其视为三个平板的交集，其中平板是两个平行平面之间的空间区域。为了求光线与盒子的交点，我们依次求光线与盒子的三个平板的交点。由于这些平板与三个坐标轴对齐，因此可以对光线与平板的相交测试进行多种优化。

光线与包围盒相交的基本算法如下：我们从一个参数区间开始，该区间覆盖光线上我们感兴趣并希望寻找交点的位置范围 $t$；通常，这个范围是 $(0 , ∞)$。随后，我们依次计算光线与每个轴对齐平板相交时的两个参数化 $t$ 位置。我们将每个平板的相交区间与当前相交区间求交集；如果发现所得区间退化，则返回失败。如果检查完三个平板后区间仍未退化，就得到了光线位于盒子内部的参数范围。图 6.1 展示了这一过程，图 6.2 则展示了光线与平板相交的基本几何关系。

#figure(
  [
#fig-slab()
  ],
  caption: [图 6.1：光线与轴对齐包围盒的相交。我们依次计算光线与每个平板的交点，并逐步收窄参数区间。这里在二维情况下，光线上沿 $x$ 和 $y$ 方向的范围的交集（粗线段）给出了光线位于盒子内部的那一段范围。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Shapes__pha06f02.svg", width: 219.1pt)
  ],
  caption: [图 6.2：将光线与轴对齐的平板求交。图中所示的两个平面由常数值 $c$ 下的 $x = c$ 描述。每个平面的法线为 $(1 , 0 , 0)$。除非光线与这些平面平行，否则它会与该平板相交两次，交点位于参数位置 $t_(upright("near"))$ 和 $t_(upright("far"))$ 处。],
  numbering: none,
  gap: 8pt,
)

如果 #raw("Bounds3::IntersectP()") 方法返回 #raw("true")，则交点的参数范围通过可选参数 #raw("hitt0") 和 #raw("hitt1") 返回。位于光线 #raw("(0,\ntMax)") 范围之外的交点将被忽略。如果光线起点位于包围盒内部，则 #raw("hitt0") 返回 $0$。

```
<<Bounds3 Inline Functions>>+=
template <typename T>
bool Bounds3<T>::IntersectP(Point3f o, Vector3f d, Float tMax,
                            Float *hitt0, Float *hitt1) const {
    Float t0 = 0, t1 = tMax;
    for (int i = 0; i < 3; ++i) {
        <<Update interval for ith bounding box slab>>
    }
    if (hitt0) *hitt0 = t0;
    if (hitt1) *hitt1 = t1;
    return true;
}
```

对于每一对平面，该例程需要计算两个光线—平面交点。例如，由两个垂直于 $x$ 轴的平面所描述的平板，可以由分别经过点 $(x_(0) , 0 , 0)$ 和 $(x_(1) , 0 , 0)$、法线均为 $(1 , 0 , 0)$ 的两个平面来描述。考虑平面求交的第一个 $t$ 值 $t_(0)$。起点为 $upright(o)$、方向为 $bold(d)$ 的光线与平面 $a x + b y + c z + d = 0$ 之间交点的参数 $t$ 值，可以通过将光线方程代入平面方程求得：

#align(center)[$ mat(delim: #none, align: #left, 0, = a (upright(o)_(x) + t bold(d)_(x)) + b (upright(o)_(y) + t bold(d)_(y)) + c (upright(o)_(z) + t bold(d)_(z)) + d; , = (a , b , c) ⋅ upright(o) + t (a , b , c) ⋅ bold(d) + d .) $]

求解 $t$ 得到

#align(center)[$ t = frac(-d - ((a , b , c) ⋅ upright(o)), ((a , b , c) ⋅ bold(d))) . $]

由于平面法线的 $y$ 和 $z$ 分量为零，因此 $b$ 和 $c$ 为零，而 $a$ 为一。平面的 $d$ 系数为 $- x_(0)$。利用这些信息以及点积的定义，可以大幅简化计算：

#align(center)[$ t_(0) = frac(x_(0) - upright(o)_(x), bold(d)_(x)) . $]

计算平板求交 $t$ 值的代码首先计算光线方向相应分量的倒数，以便用乘法代替多次除法。注意，尽管它要除以该分量，但无需验证其是否为零。如果该分量为零，则 #raw("invRayDir") 将保存一个无穷大值，即 $-∞$ 或 $∞$，而算法的其余部分仍能正确工作。#footnote[这里假设所使用的架构支持 IEEE 浮点运算，这在现代系统上是普遍具备的。IEEE 浮点运算的相关性质是：对所有 v \> 0，有 v/0 = ∞；对所有 w \< 0，有 w/0 = -∞，其中 ∞ 是一个特殊值，任何正数乘以 ∞ 得到 ∞，任何负数乘以 ∞ 得到 -∞，等等。关于浮点运算的更多信息请参见第 6.8.1 节。]

```
<<Update interval for ith bounding box slab>>=
Float invRayDir = 1 / d[i];
Float tNear = (pMin[i] - o[i]) * invRayDir;
Float tFar  = (pMax[i] - o[i]) * invRayDir;
<<Update parametric interval from slab intersection
t






 values>>
```

两个距离会被重新排序，使 #raw("tNear") 保存较近的交点，#raw("tFar") 保存较远的交点。由此得到参数范围 $[mono("t") mono("N") mono("ear") , mono("t") mono("F") mono("ar")]$，用它来与当前范围 $[mono(t)_(mono(0)) , mono(t)_(mono(1))]$ 求集合交集以得到新范围。如果新范围为空（即 $mono(t)_(mono(0)) > mono(t)_(mono(1))$），代码可以立即返回失败。

这里还有另一个与浮点数相关的微妙问题：当光线起点位于某个包围盒平板所在平面内、且光线位于该平板平面内时，#raw("tNear") 或 #raw("tFar") 可能会由形如 $0 / 0$ 的表达式计算得到，从而产生浮点数“非数值”（NaN）。与无穷大值一样，NaN 具有明确定义的语义：例如，任何涉及 NaN 的逻辑比较结果总是为假。因此，更新 #raw("t0") 和 #raw("t1") 值的代码经过精心编写，使得当 #raw("tNear") 或 #raw("tFar") 为 NaN 时，#raw("t0") 或 #raw("t1") 永远不会被赋予 NaN 值，而是始终保持不变。

```
<<Update parametric interval from slab intersection t values>>=
if (tNear > tFar) pstd::swap(tNear, tFar);
<<Update tFar to ensure robust ray–bounds intersection>>
t0 = tNear > t0 ? tNear : t0;
t1 = tFar  < t1 ? tFar  : t1;
if (t0 > t1) return false;
```

#raw("Bounds3") 还提供了一个专用的 #raw("IntersectP()") 方法，它将光线方向的倒数作为额外参数传入，从而无需在每次调用 #raw("IntersectP()") 时都重新计算这三个倒数。

这个版本的方法还接收预先计算好的值，用于指示每个方向分量是否为负，这使得可以省去原例程中对计算出的 #raw("tNear") 和 #raw("tFar") 值的比较，直接计算出各自的近值和远值。由于原代码中对这些值按从小到大排序的比较依赖于计算出的值，处理器执行这类比较的效率可能较低，因为必须先完成这些值的计算才能进行比较。由于渲染过程中会执行大量的光线—包围盒求交测试，这个小优化是值得采用的。

如果光线段完全位于包围盒内部，即使交点不在光线的 $(0 , mono("t") mono("M") mono("ax"))$ 范围内，该例程也返回 #raw("true")。

```
<<Bounds3 Inline Functions>>+=
template <typename T>
bool Bounds3<T>::IntersectP(Point3f o, Vector3f d, Float raytMax,
                            Vector3f invDir, const int dirIsNeg[3]) const {
    const Bounds3f &bounds = *this;
    <<Check for ray intersection against
x






 and
y






 slabs>>
    <<Check for ray intersection against
z






 slab>>
    return (tMin < raytMax) && (tMax > 0);
}
```

如果光线方向向量为负，那么“近”参数交点将与两个包围值中较大的那个平板求得，而“远”交点将与较小的那个平板求得。实现可以利用这一观察直接计算每个方向上的近、远参数值。

```
<<Check for ray intersection against x and y slabs>>=
Float tMin =  (bounds[  dirIsNeg[0]].x - o.x) * invDir.x;
Float tMax =  (bounds[1-dirIsNeg[0]].x - o.x) * invDir.x;
Float tyMin = (bounds[  dirIsNeg[1]].y - o.y) * invDir.y;
Float tyMax = (bounds[1-dirIsNeg[1]].y - o.y) * invDir.y;
<<Update tMax and tyMax to ensure robust bounds intersection>>
if (tMin > tyMax || tyMin > tMax)
    return false;
if (tyMin > tMin) tMin = tyMin;
if (tyMax < tMax) tMax = tyMax;
```

代码片段 \<\<Check for ray intersection against $z$ slab\>\> 与之类似，此处不再列出。

这一求交测试是遍历 #raw("BVHAggregate") 加速结构的核心，该结构将在第 7.3 节中介绍。由于遍历 BVH 树时会执行大量的光线—包围盒求交测试，我们发现这种优化方法与不接收预计算方向倒数和符号的 #raw("Bounds3::IntersectP()") 变体相比，可使整体渲染时间获得约 15% 的性能提升。

=== 6.1.3 求交测试

#raw("Shape") 的实现必须提供两个测试光线与其形状求交的方法。第一个是 #raw("Intersect()")，它返回沿给定光线在 #raw("(0, tMax)") 参数范围内第一个交点（如果存在）的单次光线—形状求交的几何信息。

```
<<Shape Interface>>+=
pstd::optional<ShapeIntersection> Intersect(const Ray &ray,
                                            Float tMax = Infinity) const;
```

如果找到了交点，则通过一个 #raw("ShapeIntersection") 实例返回与交点对应的 #raw("SurfaceInteraction")，以及交点沿光线出现的参数距离 $t$。

```
<<ShapeIntersection Definition>>=
struct ShapeIntersection {
    SurfaceInteraction intr;
    Float tHit;
};
```

在阅读（和编写）求交例程时，有几点重要事项需要牢记：

- 传入的 #raw("tMax") 值定义了光线的终点。求交例程必须忽略发生在该点之后的任何交点。

- 如果光线与某个形状存在多个交点，应报告最近的一个。

- 传入求交例程的光线位于渲染空间中，因此如果求交测试需要，形状负责将其变换到对象空间。返回的求交信息应位于渲染空间中。



第二个求交测试方法 #raw("Shape::IntersectP()") 是一个谓词函数，它只判断是否发生求交，而不返回关于交点本身的任何细节。该测试通常比完整的求交测试更高效。此方法特别用于阴影光线，即测试场景中某一点到光源的可见性。

```
<<Shape Interface>>+=
bool IntersectP(const Ray &ray, Float tMax = Infinity) const;
```

=== 6.1.4 求交坐标空间

对于某些形状，求交例程用对象空间来表达最为自然。例如，下面的 #raw("Sphere") 形状计算光线与一个位于原点、半径给定的球体的交点。球体位于原点使得求交算法可以进行各种简化。其他形状（如 #raw("Triangle")）则将其表示变换到渲染空间，并在那里执行求交测试。

像 #raw("Sphere") 这样在物体空间中工作的形状，必须先将指定的光线变换到物体空间，再将所有求交结果变换回渲染空间。其中大部分工作都可以通过第 3.10 节介绍的 #raw("Transform") 类中的相关方法轻松完成，不过一个自然的问题是：“从渲染空间到物体空间的变换，会对应当返回的正确参数距离产生什么影响？”求交方法已经为物体空间中的光线找到了到交点的参数距离 $t$，而这条光线从渲染空间变换而来时，可能经过了平移、旋转、缩放，甚至更复杂的变换。

利用变换的性质可以证明，到交点的 $t$ 距离不受该变换影响。考虑一条渲染空间中的光线 $upright(r)_(upright(r))$，其原点为 $upright(o)_(upright(r))$，方向为 $bold(d)_(upright(r))$。给定从渲染空间到物体空间的变换矩阵 $bold(M)$，就可以求得物体空间中的光线 $upright(r)_(upright(o))$，其原点为 $bold(M) upright(o)_(upright(o))$，方向为 $bold(M) bold(d)_(upright(o))$。

如果光线与形状的求交算法在沿光线距离 $t$ 处找到了一个物体空间交点，那么该物体空间交点为

#align(center)[$ upright(p)_(upright(o)) = upright(o)_(upright(o)) + t bold(d)_(upright(o)) . $]

现在考虑渲染空间中的交点 $upright(p)_(upright(r))$，它是通过对该等式两边同时应用 $bold(M)$ 的逆变换得到的：

#align(center)[$ mat(delim: #none, align: #left, bold(M)^(-1) upright(p)_(upright(o)), = bold(M)^(-1) (upright(o)_(upright(o)) + t bold(d)_(upright(o))); bold(M)^(-1) upright(p)_(upright(o)), = bold(M)^(-1) upright(o)_(upright(o)) + bold(M)^(-1) (t bold(d)_(upright(o))); bold(M)^(-1) upright(p)_(upright(o)), = bold(M)^(-1) upright(o)_(upright(o)) + t bold(M)^(-1) (bold(d)_(upright(o))); upright(p)_(upright(r)), = upright(o)_(upright(r)) + t bold(d)_(upright(r)) .) $]

因此，在物体空间中计算出的 $t$ 值，同样也是渲染空间中交点的正确 $t$ 值。请注意，如果物体空间光线的方向在变换后被归一化，那么这一结论就不再成立，此时需要一个与未归一化光线长度相关的修正因子。这也是 #raw("pbrt") 在变换后不对物体空间光线的方向进行归一化的原因之一。

=== 6.1.5 单面性

许多渲染系统，尤其是基于扫描线或 $z$ 缓冲算法的系统，都支持形状具有“单面性”这一概念——从正面看时形状可见，而从背面看时则消失。特别是，如果一个几何对象是封闭的，并且总是从外部观察，那么可以丢弃其背向部分而不改变最终图像。对于这类隐藏面消除算法，这种优化可以显著提高速度。然而，将该技术用于光线追踪时，性能提升的潜力会降低，因为通常必须先执行光线与物体的求交，才能确定表面法线并进行背向测试。此外，如果单面对象实际上并不封闭，这一特性可能导致场景描述在物理上不一致。例如，当从光源向另一个表面上的点追踪阴影光线时，某个表面可能会阻挡光线；但若沿相反方向追踪阴影光线，它却可能不阻挡光线。由于所有这些原因，#raw("pbrt") 不支持这一特性。

=== 6.1.6 面积

在 #raw("pbrt") 中，面光源是通过为 #raw("Shape") 附加发射轮廓来定义的。要将 #raw("Shape") 用作面光源，形状必须能够返回其在渲染空间中的表面积。

```
<<Shape Interface>>+=
Float Area() const;
```

=== 6.1.7 采样

为了将形状用作发射体，还需要一些在其表面上采样点的方法。额外的 #raw("Shape") 方法实现了这一功能。

形状采样方法共有两个，名称都是 #raw("Sample()")。第一个方法按照相对于表面积的采样分布在形状表面上选取点，并在 #raw("ShapeSample") 中返回采样点处的局部几何信息。给定的采样值 #raw("u") 是 $[0 , 1)^(2)$ 中的均匀样本，应当用它来确定形状上的采样点。

```
<<Shape Interface>>+=
pstd::optional<ShapeSample> Sample(Point2f u) const;
```

返回的 #raw("ShapeSample") 结构保存了一个对应于表面采样点的 #raw("Interaction")，以及在形状上采样该点时相对于表面积的概率密度。

```
<<ShapeSample Definition>>=
struct ShapeSample {
    Interaction intr;
    Float pdf;
};
```

形状还必须提供一个相关的 #raw("PDF()") 方法，用于返回采样形状上指定点时的概率密度，该点对应于给定的 #raw("Interaction")。只有当相互作用位于形状表面上时，才应调用此方法。虽然 #raw("Sample()") 已经返回了其所采样点的概率密度，但在使用多重重要性采样时，此方法仍然很有用，因为这时需要计算由其他采样技术生成的样本的概率密度。一个重要细节是，实现可以假定给定的点位于其表面上；调用者负责确保这一点。

```
<<Shape Interface>>+=
Float PDF(const Interaction &) const;
```

第二个形状采样方法接受一个观察形状的参考点。该方法对于光照尤其有用，因为调用者可以传入待照明的点，并让形状的实现确保只采样从该点可能可见的那部分形状。

第一个 #raw("Shape") 采样方法根据相对于形状表面积的概率密度在形状上生成点，而第二个方法则使用相对于参考点处立体角的密度。这一区别源于以下事实：面光源采样例程将直接光照积分计算为从参考点出发、对方向进行的积分——用相对于该点处立体角的采样密度来表达会更方便。

```
<<Shape Interface>>+=
pstd::optional<ShapeSample> Sample(const ShapeSampleContext &ctx,
                                   Point2f u) const;
```

参考点及其几何法线和着色法线的信息由 #raw("ShapeSampleContext") 结构提供。参考点的位置使用 #raw("Point3fi") 类指定，该类能够表示使用浮点运算计算出的光线交点所具有的数值不确定性。相关主题将在第 6.8 节讨论。对于不与表面相关联的参与介质中的点，法线和着色法线保持其默认值 $(0 , 0 , 0)$。

```
<<ShapeSampleContext Definition>>=
struct ShapeSampleContext {
    <<ShapeSampleContext Public Methods>>
    Point3fi pi;
    Normal3f n, ns;
    Float time;
};
```

#raw("ShapeSampleContext") 提供了多种便捷构造函数，可以直接指定成员变量的值，也可以根据各种类型的 #raw("Interaction") 来指定。

```
<<ShapeSampleContext Public Methods>>=
ShapeSampleContext(Point3fi pi, Normal3f n, Normal3f ns, Float time)
  : pi(pi), n(n), ns(ns), time(time) {}
ShapeSampleContext(const SurfaceInteraction &si)
  : pi(si.pi), n(si.n), ns(si.shading.n), time(si.time) {}
ShapeSampleContext(const MediumInteraction &mi)
  : pi(mi.pi), time(mi.time) {}
```

对于不需要考虑交点数值误差的代码，其中一个方法会以普通的 #raw("Point3") 形式返回该点。

```
<<ShapeSampleContext Public Methods>>+=
Point3f p() const { return Point3f(pi); }
```

这种采样方式还配有第二个 #raw("PDF()") 方法。它返回在光源上采样一个点，使得参考点处的入射方向 $omega_(upright(i))$ 为 #raw("wi") 的概率。与相应的采样方法一样，该密度应当相对于参考点处的立体角来计算。与另一个 #raw("Shape") #raw("PDF()") 方法一样，只有在已知该方向会从参考点与形状相交时，才应调用此方法；因此，实现无需负责检查这种情况。

```
<<Shape Interface>>+=
Float PDF(const ShapeSampleContext &ctx, Vector3f wi) const;
```

某些 #raw("PDF()") 方法的实现需要从参考点沿方向 $omega_(upright(i))$ 追踪一条光线，以判断它是否与形状相交。此时应使用下面的 #raw("ShapeSampleContext") 方法来获取光线原点或光线本身，而不应使用 #raw("ShapeSampleContext::p()") 返回的点。这同样源于处理交点数值误差时的一个微妙问题。这些方法的实现以及对 underlying 问题的讨论见第 6.8.6 节。

```
<<ShapeSampleContext Public Methods>>+=
Point3f OffsetRayOrigin(Vector3f w) const;
Point3f OffsetRayOrigin(Point3f pt) const;
Ray SpawnRay(Vector3f w) const;
```

== 6.2 球体

球体是一类称为#emph[二次曲面]的一般曲面的特例——这类曲面由关于 $x$、$y$ 和 $z$ 的二次多项式描述。它们是介绍光线求交算法的良好起点。结合变换矩阵，#raw("pbrt") 的 #raw("Sphere") 形状也可以呈现为椭球。#raw("pbrt") 还支持另外两种基本类型的二次曲面：圆柱面和圆盘。圆锥面、双曲面和抛物面等其他二次曲面在大多数渲染应用中用处较小，因此没有包含在系统中。

许多曲面可以用两种主要方式之一来描述：#emph[隐式形式]和#emph[参数形式]。隐式函数将三维曲面描述为

#align(center)[$ f (x , y , z) = 0 . $]

满足该条件的所有点 ($x$, $y$, $z$) 构成该曲面。对于以原点为球心的单位球，常见的隐式方程是 $x^(2) + y^(2) + z^(2) - 1 = 0$。只有与原点距离为一个单位的点集满足这一约束，从而得到单位球面。

许多曲面也可以用参数形式描述，即使用一个函数将二维点映射到曲面上的三维点。例如，半径为 $r$ 的球体可以描述为二维球坐标 $(theta , phi.alt)$ 的函数，其中 $theta$ 的取值范围是从 $0$ 到 $pi$，$phi.alt$ 的取值范围是从 $0$ 到 $2 pi$（图 6.3）：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, x, = r sin theta cos phi.alt; y, = r sin theta sin phi.alt; z, = r cos theta .) $, text(size: 8.5pt)[( 6.1 )])

#figure(
  [
#image("/figures/Shapes__pha06f03.svg", width: 217.1pt)
  ],
  caption: [图 6.3：球形的基本设置。它的半径为 $r$，并以对象空间原点为中心。可以通过指定最大 $phi.alt$ 值来描述部分球面。],
  numbering: none,
  gap: 8pt,
)

我们可以将这个函数 $f (theta , phi.alt)$ 转换为定义在 $[0 , 1]^(2)$ 上的函数 $f (u , v)$，并稍作推广，使其支持只扫过 $theta ∈ [theta_(upright("min")) , theta_(upright("max"))]$ 和 $phi.alt ∈ [0 , phi.alt_(upright("max"))]$ 的部分球面，具体替换为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, phi.alt, = u phi.alt_(upright("max")); theta, = theta_(upright("min")) + v (theta_(upright("max")) - theta_(upright("min"))) .) $, text(size: 8.5pt)[( 6.2 )])

这种形式对于纹理映射尤其有用，因为它可以直接把定义在 $[0 , 1]^(2)$ 上的纹理映射到球面上。图 6.4 显示了两个球体；其中使用了一幅网格图像贴图来展示 $(u , v)$ 参数化。

#figure(
  [
#image("/figures/Shapes__spheres.jpg", width: 455.0pt)
  ],
  caption: [图 6.4：两个球体。左侧是部分球面（具有 $z_(upright("max")) < r$ 和 $phi.alt_(upright("max")) < 2 pi$），右侧是完整球面。注意，所用的纹理图像展示了该形状的 $(u , v)$ 参数化；在完整球面上可以看到其中一个极点处的奇点。],
  numbering: none,
  gap: 8pt,
)

在描述球形的实现时，我们会同时使用该形状的隐式描述和参数描述，具体取决于哪一种更适合解决当前面临的特定问题。

#raw("Sphere") 类表示以原点为中心的球体。与所有其他形状一样，其实现位于文件 #raw("shapes.h") 和 #raw("shapes.cpp") 中。

```
<<Sphere Definition>>=
class Sphere {
  public:
    <<Sphere Public Methods>>
  private:
    <<Sphere Private Members>>
};
```

如前所述，#raw("pbrt") 中的球体定义在以球心为原点的坐标系中。球体构造函数会接收用于在球体的对象空间与渲染空间之间进行映射的变换。

尽管 #raw("pbrt") 支持动画变换矩阵，但这里的变换并不是 #raw("AnimatedTransform")。（本章定义的所有形状也是如此。）动画形状变换改为通过使用 #raw("TransformedPrimitive") 来表示场景中的形状而处理。这样一来，我们就可以把与动画变换相关的一些棘手细节集中在一个地方处理，而不必要求所有 #raw("Shape") 都处理这种情况。

球体的半径可以取任意正值，并且可以通过两种不同方式截断球体的范围。第一，可以设置最小和最大 $z$ 值；球体分别位于这两个平面下方和上方的部分会被切除。第二，考虑到球体在球坐标下的参数化，可以设置最大 $phi.alt$ 值。球体会扫过从 0 到给定 $phi.alt_(upright("max"))$ 的 $phi.alt$ 值，因此球面上球坐标 $phi.alt$ 值大于 $phi.alt_(upright("max"))$ 的部分也会被移除。

最后，#raw("Sphere") 构造函数还接受一个布尔参数 #raw("reverseOrientation")，用于指示是否应将表面法线方向从默认方向（指向球体外部）反转。此功能很有用，因为表面法线的朝向用于确定形状的哪一侧是“外侧”。例如，发光形状默认仅在表面法线所朝向的一侧发光。该参数的值通过 #raw("pbrt") 场景描述文件中的 #raw("ReverseOrientation") 语句进行管理。

```
<<Sphere Public Methods>>=
Sphere(const Transform *renderFromObject, const Transform *objectFromRender,
       bool reverseOrientation, Float radius, Float zMin, Float zMax,
       Float phiMax)
    : renderFromObject(renderFromObject), objectFromRender(objectFromRender),
      reverseOrientation(reverseOrientation),
      transformSwapsHandedness(renderFromObject->SwapsHandedness()),
      radius(radius),
      zMin(Clamp(std::min(zMin, zMax), -radius, radius)),
      zMax(Clamp(std::max(zMin, zMax), -radius, radius)),
      thetaZMin(std::acos(Clamp(std::min(zMin, zMax) / radius, -1, 1))),
      thetaZMax(std::acos(Clamp(std::max(zMin, zMax) / radius, -1, 1))),
      phiMax(Radians(Clamp(phiMax, 0, 360))) {}
```

```
<<Sphere Private Members>>=
Float radius;
Float zMin, zMax;
Float thetaZMin, thetaZMax, phiMax;
const Transform *renderFromObject, *objectFromRender;
bool reverseOrientation, transformSwapsHandedness;
```

=== 6.2.1 包围盒

为球体计算对象空间包围盒非常简单。这里的实现使用用户提供的 $z_(upright("min"))$ 和 $z_(upright("max"))$ 值，在渲染的并非整个球体时收紧包围盒。不过，当 $phi.alt_(upright("max"))$ 小于 $3 pi / 2$ 时，它不会额外计算更紧的包围盒。这一改进留作练习。返回前，该对象空间包围盒会被变换到渲染空间。

```
<<Sphere Method Definitions>>=
Bounds3f Sphere::Bounds() const {
    return (*renderFromObject)(
        Bounds3f(Point3f(-radius, -radius, zMin),
                 Point3f( radius,  radius, zMax)));
}
```

#raw("Sphere") 的 #raw("NormalBounds()") 方法不考虑任何形式的部分球面，而始终返回整个球体的包围盒，即涵盖所有可能方向的范围。

```
<<Sphere Public Methods>>+=
DirectionCone NormalBounds() const { return DirectionCone::EntireSphere(); }
```

=== 6.2.2 求交测试

光线求交测试分为两个阶段。首先，#raw("BasicIntersect()") 执行基本的光线与球体求交测试，如果找到交点，就返回一个小型的结构体 #raw("QuadricIntersection")。随后调用 #raw("InteractionFromIntersection()") 方法，将 #raw("QuadricIntersection") 转换为一个完整的 #raw("SurfaceInteraction")，然后可从 #raw("Intersection()") 方法返回。

将求交测试拆分为这两个阶段有两个动机。其一，这使得 #raw("IntersectP()") 方法可以作为 #raw("BasicIntersect()") 的简单封装来实现。其二，#raw("pbrt") 的 GPU 渲染路径会先找出所有形状中的最近交点，然后再构建完整的 #raw("SurfaceInteraction")；这种拆分恰好与之直接契合。

```
<<Sphere Public Methods>>+=
pstd::optional<ShapeIntersection> Intersect(const Ray &ray,
                                            Float tMax = Infinity) const {
    pstd::optional<QuadricIntersection> isect = BasicIntersect(ray, tMax);
    if (!isect) return {};
    SurfaceInteraction intr =
        InteractionFromIntersection(*isect, -ray.d, ray.time);
    return ShapeIntersection{intr, isect->tHit};
}
```

#raw("QuadricIntersection") 存储发生求交处沿光线的参数值 $t$、对象空间中的交点，以及球体在该处的 $phi.alt$ 值。顾名思义，其他二次曲面也会以与此处相同的方式使用该结构体。

```
<<QuadricIntersection Definition>>=
struct QuadricIntersection {
    Float tHit;
    Point3f pObj;
    Float phi;
};
```

基本求交测试会将给定的渲染空间光线变换到对象空间，并将其与完整球体求交。如果指定了部分球面，还会进行一些额外测试，以排除与球面上已被移除部分的交点。

```
<<Sphere Public Methods>>+=
pstd::optional<QuadricIntersection> BasicIntersect(const Ray &r,
                                                   Float tMax) const {
    Float phi;
    Point3f pHit;
    <<Transform Ray origin and direction to object space>>
    <<Solve quadratic equation to compute sphere t0 and t1>>
    <<Check quadric shape t0 and t1 for nearest intersection>>
    <<Compute sphere hit position and
phi






>>
    <<Test sphere intersection against clipping parameters>>
    <<Return QuadricIntersection for sphere intersection>>
}
```

变换后的光线原点和方向分别使用 #raw("Point3fi") 和 #raw("Vector3fi") 类存储，而不是通常使用的 #raw("Point3f") 和 #raw("Vector3f")。这些类在每个维度上都把相应量表示为小区间，以界定应用变换所引入的浮点舍入误差。稍后我们会看到，这些误差界有助于提高求交计算的几何精度。在大多数情况下，这两个类可以分别像 #raw("Point3f") 和 #raw("Vector3f") 一样使用。

```
<<Transform Ray origin and direction to object space>>=
Point3fi oi = (*objectFromRender)(Point3fi(r.o));
Vector3fi di = (*objectFromRender)(Vector3fi(r.d));
```

如果球体以原点为球心、半径为 $r$，则其隐式表示为

#align(center)[$ x^(2) + y^(2) + z^(2) - r^(2) = 0 . $]

将式（3.4）中光线的参数表示代入球体的隐式方程，可得

#align(center)[$ (upright(o)_(x) + t bold(d)_(x))^(2) + (upright(o)_(y) + t bold(d)_(y))^(2) + (upright(o)_(z) + t bold(d)_(z))^(2) = r^(2) . $]

请注意，除 $t$ 之外，该方程中的所有元素都是已知值。使该方程成立的 $t$ 值给出了沿光线的参数位置，在这些位置上隐式球面方程得到满足，因此它们对应于光线与球面相交的点。我们可以展开该方程，并整理出关于 $t$ 的一般二次方程的系数，

#align(center)[$ a t^(2) + b t + c = 0 , $]

其中#footnote[有些光线追踪器要求光线的方向向量是归一化的，即 a=1。然而，如果调用者忘记对光线方向进行归一化，就可能产生不易察觉的错误。当然，可以通过在光线构造函数中对方向进行归一化来避免这些错误，但当传入的方向#emph[已经]归一化时，这样做会浪费计算。为了避免这种不必要的复杂性，#raw("pbrt") 在求交例程中从不强制要求向量归一化。这一点尤其有用，因为将光线变换到对象空间时无需进行归一化，从而减少了所需的计算量。]

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, a, = bold(d)_(x)^(2) + bold(d)_(y)^(2) + bold(d)_(z)^(2); b, = 2 (bold(d)_(x) upright(o)_(x) + bold(d)_(y) upright(o)_(y) + bold(d)_(z) upright(o)_(z)); c, = upright(o)_(x)^(2) + upright(o)_(y)^(2) + upright(o)_(z)^(2) - r^(2) .) $, text(size: 8.5pt)[( 6.3 )])

#raw("Interval") 类保存一小段浮点取值范围，用于维护浮点舍入误差的界限。它在 B.2.15 节中定义；举例来说，它与 #raw("Float") 的关系，类似于 #raw("Point3fi") 与 #raw("Point3f") 之间的关系。

```
<<Solve quadratic equation to compute sphere t0 and t1>>=
Interval t0, t1;
<<Compute sphere quadratic coefficients>>
<<Compute sphere quadratic discriminant discrim>>
<<Compute quadratic
t






 values>>
```

给定 #raw("Interval")，式 (6.3) 可以直接转换为下面的源代码片段。

```
<<Compute sphere quadratic coefficients>>=
Interval a = Sqr(di.x) + Sqr(di.y) + Sqr(di.z);
Interval b = 2 * (di.x * oi.x + di.y * oi.y + di.z * oi.z);
Interval c = Sqr(oi.x) + Sqr(oi.y) + Sqr(oi.z) - Sqr(Interval(radius));
```

代码片段 \<\<Compute sphere quadratic discriminant #raw("discrim")\>\> 以在棘手情况下保持数值精度的方式计算判别式 $b^(2) - 4 a c$。在介绍完浮点算术的相关主题之后，我们将在 6.8.3 节中定义它。这里先用它在 #raw("discrim") 中的值，随后即可应用二次方程。这里采用传统 $(-b ± sqrt(b^(2) - 4 a c)) / (2 a)$ 方法的一种精度更高的变体，其说明见 B.2.10 节。

```
<<Compute quadratic t values>>=
Interval rootDiscrim = Sqrt(discrim);
Interval q;
if ((Float)b < 0) q = -.5f * (b - rootDiscrim);
else              q = -.5f * (b + rootDiscrim);
t0 = q / a;
t1 = c / q;
<<Swap quadratic
t






 values so that t0 is the lesser>>
```

由于 #raw("t0") 和 #raw("t1") 表示浮点值的区间，因此哪一个更小可能并不明确。我们使用它们的下界来进行这项比较，这样在存在歧义时，至少不会冒险返回一个可能比实际更近的交点更远的命中结果。

```
<<Swap quadratic t values so that t0 is the lesser>>=
if (t0.LowerBound() > t1.LowerBound())
    pstd::swap(t0, t1);
```

将 $t$ 值与可接受范围进行比较时，也必须处理类似的歧义。在存在歧义时，我们宁可返回无交点，也不返回无效交点。随后将最近的有效 $t$ 存入 #raw("tShapeHit")。

```
<<Check quadric shape t0 and t1 for nearest intersection>>=
if (t0.UpperBound() > tMax || t1.LowerBound() <= 0)
    return {};
Interval tShapeHit = t0;
if (tShapeHit.LowerBound() <= 0) {
    tShapeHit = t1;
    if (tShapeHit.UpperBound() > tMax)
        return {};
}
```

给定沿光线到完整球面交点的参数距离，可以将交点 #raw("pHit") 计算为沿光线偏移该距离所得的点。在其初始化器中，所有相应的区间类型都会被转换回对应的非区间类型，从而得到区间的中点。（求交测试的其余部分不再需要区间所提供的信息。）由于浮点精度有限，计算得到的交点 #raw("pHit") 可能略微偏离实际的球面表面；6.8.5 节中定义的 \<\<Refine sphere intersection point\>\> 代码片段可以提高该值的精度。

接下来需要处理带有裁剪后的 $z$ 或 $phi.alt$ 范围的部分球面——位于被裁剪区域内的交点必须忽略。实现首先计算命中点的 $phi.alt$ 值。使用球面的参数表示，

#align(center)[$ frac(y, x) = frac(r sin theta sin phi.alt, r sin theta cos phi.alt) = tan phi.alt , $]

因此 $phi.alt = arctan y / x$。需要将标准库函数 #raw("std::atan()") 的结果重新映射到 $0$ 与 $2 pi$ 之间，以符合球面的原始定义。

```
<<Compute sphere hit position and phi >>=
pHit = Point3f(oi) + (Float)tShapeHit * Vector3f(di);
<<Refine sphere intersection point>>
if (pHit.x == 0 && pHit.y == 0) pHit.x = 1e-5f * radius;
phi = std::atan2(pHit.y, pHit.x);
if (phi < 0) phi += 2 * Pi;
```

现在可以根据为 $z$ 和 $phi.alt$ 指定的最小值与最大值来测试命中点。需要注意的一点是，如果 $z$ 的范围包含整个球面，就必须跳过 $z$ 测试；由于浮点舍入，计算出的 #raw("pHit.z") 值可能略微超出 $z$ 的范围，因此只有在用户预期球面确实不完整时，才应执行这项测试。如果 $t_(0)$ 交点无效，该例程会使用 $t_(1)$ 再次尝试。

```
<<Test sphere intersection against clipping parameters>>=
if ((zMin > -radius && pHit.z < zMin) ||
    (zMax < radius && pHit.z > zMax) || phi > phiMax) {
    if (tShapeHit == t1) return {};
    if (t1.UpperBound() > tMax) return {};
    tShapeHit = t1;
    <<Compute sphere hit position and
phi






>>
    if ((zMin > -radius && pHit.z < zMin) ||
        (zMax < radius && pHit.z > zMax) || phi > phiMax)
        return {};
}
```

执行到例程的这一点时，可以确定光线击中了球面。此时返回一个 #raw("QuadricIntersection")，其中封装了足以确定交点处其余几何信息的数据。回顾 6.1.4 节可知，尽管 #raw("tShapeHit") 是在对象空间中计算的，但它也是渲染空间中正确的 $t$ 值。因此可以直接返回它。

```
<<Return QuadricIntersection for sphere intersection>>=
return QuadricIntersection{Float(tShapeHit), pHit, phi};
```

实现 #raw("BasicIntersect()") 后，#raw("Sphere::IntersectP()") 就很容易处理了。

```
<<Sphere Public Methods>>+=
bool IntersectP(const Ray &r, Float tMax = Infinity) const {
    return BasicIntersect(r, tMax).has_value();
}
```

调用 #raw("InteractionFromIntersection()") 可以将 #raw("QuadricIntersection") 升级为 #raw("SurfaceInteraction")。

```
<<Sphere Public Methods>>+=
SurfaceInteraction InteractionFromIntersection(
        const QuadricIntersection &isect, Vector3f wo, Float time) const {
    Point3f pHit = isect.pObj;
    Float phi = isect.phi;
    <<Find parametric representation of sphere hit>>
    <<Compute error bounds for sphere intersection>>
    <<Return SurfaceInteraction for quadric intersection>>
}
```

该方法首先计算 $u$ 和 $v$ 的值：将先前计算出的命中点 $phi.alt$ 值缩放到 0 与 1 之间，并根据给定球面的 $theta$ 值范围，为命中点计算一个介于 0 与 1 之间的 $theta$ 值。随后，它求出位置关于参数的偏导数 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$，以及表面法线关于参数的偏导数 $∂ bold(n) / ∂ u$ 和 $∂ bold(n) / ∂ v$。

```
<<Find parametric representation of sphere hit>>=
Float u = phi / phiMax;
Float cosTheta = pHit.z / radius;
Float theta = SafeACos(cosTheta);
Float v = (theta - thetaZMin) / (thetaZMax - thetaZMin);
<<Compute sphere
partial-differential normal p slash partial-differential u













 and
partial-differential normal p slash partial-differential v













>>
<<Compute sphere
partial-differential bold n Subscript slash partial-differential u













 and
partial-differential bold n Subscript slash partial-differential v













>>
```

计算球面上一点的偏导数只需进行简单的代数运算。这里展示如何计算 $∂ upright(p) / ∂ u$ 的 $x$ 分量，即 $∂ upright(p)_(x / ∂ u)$；其他分量可用类似方法求得。根据球面的参数定义，有

#align(center)[$ mat(delim: #none, align: #left, x, = r sin theta cos phi.alt; frac(∂ upright(p)_(x), ∂ u), = frac(∂, ∂ u) (r sin theta cos phi.alt); , = r sin theta frac(∂, ∂ u) (cos phi.alt); , = r sin theta (- phi.alt_(upright("max")) sin phi.alt) .) $]

利用基于球面 $y$ 坐标参数定义的代换，可将其化简为

#align(center)[$ frac(∂ upright(p)_(x), ∂ u) = - phi.alt_(upright("max")) y . $]

类似地，

#align(center)[$ frac(∂ upright(p)_(y), ∂ u) = phi.alt_(upright("max")) x , $]

以及

#align(center)[$ frac(∂ upright(p)_(z), ∂ u) = 0 . $]

采用类似过程可以得到 $∂ upright(p) / ∂ v$。完整结果为

#align(center)[$ mat(delim: #none, align: #left, frac(∂ upright(p), ∂ u), = (- phi.alt_(upright("max")) y , phi.alt_(upright("max")) x , 0); frac(∂ upright(p), ∂ v), = (theta_(upright("max")) - theta_(upright("min"))) (z cos phi.alt , z sin phi.alt , - r sin theta) ,) $]

其实现可直接由上述结果得到。

```
<<Compute sphere partial-differential normal p slash partial-differential u and partial-differential normal p slash partial-differential v >>=
Float zRadius = std::sqrt(Sqr(pHit.x) + Sqr(pHit.y));
Float cosPhi = pHit.x / zRadius, sinPhi = pHit.y / zRadius;
Vector3f dpdu(-phiMax * pHit.y, phiMax * pHit.x, 0);
Float sinTheta = SafeSqrt(1 - Sqr(cosTheta));
Vector3f dpdv = (thetaZMax - thetaZMin) *
    Vector3f(pHit.z * cosPhi, pHit.z * sinPhi, -radius * sinTheta);
```

确定法线沿表面在 $u$ 和 $v$ 方向移动时如何变化也很有用。（例如，第 10 章中的抗锯齿技术会使用这些信息，对在曲面反射中看到的物体纹理进行抗锯齿。）法线的微分变化 $∂ bold(n) / ∂ u$ 和 $∂ bold(n) / ∂ v$ 由微分几何中的 #emph[Weingarten 方程]给出：

#align(center)[$ mat(delim: #none, align: #left, frac(∂ bold(n), ∂ u), = frac(f F - e G, E G - F^(2)) frac(∂ upright(p), ∂ u) + frac(e F - f E, E G - F^(2)) frac(∂ upright(p), ∂ v); frac(∂ bold(n), ∂ v), = frac(g F - f G, E G - F^(2)) frac(∂ upright(p), ∂ u) + frac(f F - g E, E G - F^(2)) frac(∂ upright(p), ∂ v) ,) $]

其中 $E$、$F$ 和 $G$ 是#emph[第一基本形式]的系数，它们由下式给出

#align(center)[$ mat(delim: #none, align: #left, E, = abs(frac(∂ upright(p), ∂ u))^(2); F, = (frac(∂ upright(p), ∂ u) ⋅ frac(∂ upright(p), ∂ v)); G, = abs(frac(∂ upright(p), ∂ v))^(2) .) $]

利用先前求得的 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$ 值，可以很容易地计算出这些量。$e$、$f$ 和 $g$ 是#emph[第二基本形式]的系数，

#align(center)[$ mat(delim: #none, align: #left, e, = (bold(n) ⋅ frac(∂^(2) upright(p), ∂ u^(2))); f, = (bold(n) ⋅ frac(∂^(2) upright(p), ∂ u ∂ v)); g, = (bold(n) ⋅ frac(∂^(2) upright(p), ∂ v^(2))) .) $]

两种基本形式刻画了曲面的基本度量性质，包括距离、角度和曲率等概念；详情可参阅 Gray (1993) 等微分几何教材。为了求出 $e$、$f$ 和 $g$，需要计算二阶偏导数 $∂^(2) upright(p) / ∂ u^(2)$ 等。

对于球面，再做一些代数运算即可得到二阶导数：

#align(center)[$ mat(delim: #none, align: #left, frac(∂^(2) upright(p), ∂ u^(2)), = - phi.alt_(upright("max"))^(2) (x , y , 0); frac(∂^(2) upright(p), ∂ u ∂ v), = (theta_(upright("max")) - theta_(upright("min"))) z phi.alt_(upright("max")) (- sin phi.alt , cos phi.alt , 0); frac(∂^(2) upright(p), ∂ v^(2)), = - (theta_(upright("max")) - theta_(upright("min")))^(2) (x , y , z) .) $]

将其转换为代码非常直接。

```
<<Compute sphere partial-differential bold n Subscript slash partial-differential u and partial-differential bold n Subscript slash partial-differential v >>=
Vector3f d2Pduu = -phiMax * phiMax * Vector3f(pHit.x, pHit.y, 0);
Vector3f d2Pduv = (thetaZMax - thetaZMin) * pHit.z * phiMax *
    Vector3f(-sinPhi, cosPhi, 0.);
Vector3f d2Pdvv = -Sqr(thetaZMax - thetaZMin) * Vector3f(pHit.x,pHit.y,pHit.z);
<<Compute coefficients for fundamental forms>>
<<Compute
partial-differential bold n Subscript slash partial-differential u













 and
partial-differential bold n Subscript slash partial-differential v













 from fundamental form coefficients>>
```

给定所有偏导数后，也很容易计算出两种基本形式的系数。

```
<<Compute coefficients for fundamental forms>>=
Float E = Dot(dpdu, dpdu), F = Dot(dpdu, dpdv), G = Dot(dpdv, dpdv);
Vector3f n = Normalize(Cross(dpdu, dpdv));
Float e = Dot(n, d2Pduu), f = Dot(n, d2Pduv), g = Dot(n, d2Pdvv);
```

现在我们已经拥有应用 Weingarten 方程所需的全部数值。对于这项计算，我们认为使用 #raw("DifferenceOfProducts()") 来计算 $E G - F^(2)$ 是值得的，因为与直接表达该计算相比，它能提供更高的数值精度。还需注意，如果该表达式为零，就必须避免除以 0，以免 #raw("dndu") 和 #raw("dndv") 在这种情况下变成非数。

```
<<Compute partial-differential bold n Subscript slash partial-differential u and partial-differential bold n Subscript slash partial-differential v from fundamental form coefficients>>=
Float EGF2 = DifferenceOfProducts(E, G, F, F);
Float invEGF2 = (EGF2 == 0) ? Float(0) : 1 / EGF2;
Normal3f dndu = Normal3f((f * F - e * G) * invEGF2 * dpdu +
                         (e * F - f * E) * invEGF2 * dpdv);
Normal3f dndv = Normal3f((g * F - f * G) * invEGF2 * dpdu +
                         (f * F - g * E) * invEGF2 * dpdv);
```

计算出表面参数化以及所有相关偏导数后，便可以返回一个 #raw("SurfaceInteraction") 结构，其中包含此次求交所需的全部几何信息。对于传递给 #raw("SurfaceInteraction") 构造函数的参数值，有三点需要注意。

+ 交点以一个 #raw("Point3i") 的形式提供，它由之前计算得到的 #raw("pHit") 点和一个误差界 #raw("pError") 构成；该误差界在片段 \<\<Compute error bounds for sphere intersection\>\> 中初始化，该片段将在 6.8.5 节中定义。

+ #raw("SurfaceInteraction") 用物体空间的几何量（#raw("pHit")、#raw("dpdu") 等）初始化，然后在返回时被变换到渲染空间。然而，其中一个参数是出射方向 $omega_(upright(o))$。它被传入 #raw("InteractionFromIntersection()")，但必须先变换到物体空间再传给构造函数，这样返回的 #raw("Interaction::wo") 值才会再次处于渲染空间中。

+ #raw("flipNormal") 参数指示在用 #raw("dpdu") 和 #raw("dpdv") 的叉积初步计算出表面法线之后，是否应将其翻转。当 #raw("ReverseOrientation") 指令被启用时，或者当物体空间到渲染空间的变换会交换坐标系手性时（但两者同时成立时则不翻转），都需要进行翻转。（后一条件的必要性已在 3.11.1 节中讨论过。）



```
<<Return SurfaceInteraction for quadric intersection>>=
bool flipNormal = reverseOrientation ^ transformSwapsHandedness;
Vector3f woObject = (*objectFromRender)(wo);
return (*renderFromObject)(
    SurfaceInteraction(Point3fi(pHit, pError), Point2f(u, v), woObject,
                       dpdu, dpdv, dndu, dndv, time, flipNormal));
```

=== 6.2.3 表面积

为了计算二次曲面的表面积，我们使用积分学中的一个标准公式。如果一条从 $x = a$ 到 $x = b$ 的曲线 $y = f (x)$ 绕 $x$ 轴旋转，那么所得旋转曲面的表面积为

#align(center)[$ 2 pi integral_(a)^(b) f (x) sqrt(1 + (f' (x))^(2)) upright(d) x , $]

其中 $f' (x)$ 表示导数 $upright(d) f / upright(d) x$。由于我们的大多数旋转面只是绕轴旋转了一部分，因此我们改用如下公式

#align(center)[$ phi.alt_(upright("max")) integral_(a)^(b) f (x) sqrt(1 + (f' (x))^(2)) upright(d) x . $]

球面是一段圆弧绕轴旋转而成的旋转面。定义球体沿 $z$ 轴的轮廓曲线的函数为

#align(center)[$ f (z) = sqrt(r^(2) - z^(2)) , $]

其导数为

#align(center)[$ f' (z) = - frac(z, sqrt(r^(2) - z^(2))) . $]

回顾一下，球体在 $z_(upright("min"))$ 和 $z_(upright("max"))$ 处被裁剪。因此表面积为

#align(center)[$ mat(delim: #none, align: #left, A, = phi.alt_(upright("max")) integral_(z_(upright("min")))^(z_(upright("max"))) sqrt(r^(2) - z^(2)) sqrt(1 + frac(z^(2), r^(2) - z^(2))) upright(d) z; , = phi.alt_(upright("max")) integral_(z_(upright("min")))^(z_(upright("max"))) sqrt(r^(2) - z^(2) + z^(2)) upright(d) z; , = phi.alt_(upright("max")) integral_(z_(upright("min")))^(z_(upright("max"))) r upright(d) z; , = phi.alt_(upright("max")) r (z_(upright("max")) - z_(upright("min"))) .) $]

对于完整球体，$phi.alt_(upright("max")) = 2 pi$、$z_(upright("min")) = -r$ 且 $z_(upright("max")) = r$，于是我们得到标准公式 $A = 4 pi r^(2)$，这证实了该公式是合理的。

```
<<Sphere Public Methods>>+=
Float Area() const { return phiMax * radius * (zMax - zMin); }
```

=== 6.2.4 采样

在球面面积上均匀采样一个点很容易：#raw("Sphere::Sample()") 使用 #raw("SampleUniformSphere()") 在单位球上生成一个点，然后将该点按球体半径缩放。该值数值误差的界将在稍后定义的片段中给出。

```
<<Sphere Method Definitions>>+=
pstd::optional<ShapeSample> Sphere::Sample(Point2f u) const {
    Point3f pObj = Point3f(0, 0, 0) + radius * SampleUniformSphere(u);
    <<Reproject pObj to sphere surface and compute pObjError>>
    <<Compute surface normal for sphere sample and return ShapeSample>>
}
```

由于物体空间中的球体位于原点，物体空间的表面法线很容易求得：把物体空间中的点转换为法向量，然后归一化即可。采样点的 #raw("Point3fi") 可以由 #raw("pObj") 及其误差界初始化。最终样本以等于表面积倒数之一的 PDF 在渲染空间中返回，因为这个 #raw("Sample()") 方法是按表面积均匀采样的。

```
<<Compute surface normal for sphere sample and return ShapeSample>>=
Normal3f nObj(pObj.x, pObj.y, pObj.z);
Normal3f n = Normalize((*renderFromObject)(nObj));
if (reverseOrientation)
    n *= -1;
<<Compute
left-parenthesis u comma v right-parenthesis














 coordinates for sphere sample>>
Point3fi pi = (*renderFromObject)(Point3fi(pObj, pObjError));
return ShapeSample{Interaction(pi, n, uv), 1 / Area()};
```

该点的 $(u , v)$ 参数坐标可通过对方程 (6.1) 和 (6.2) 求逆得到。

```
<<Compute left-parenthesis u comma v right-parenthesis coordinates for sphere sample>>=
Float theta = SafeACos(pObj.z / radius);
Float phi = std::atan2(pObj.y, pObj.x);
if (phi < 0) phi += 2 * Pi;
Point2f uv(phi / phiMax, (theta - thetaZMin) / (thetaZMax - thetaZMin));
```

相应的 #raw("PDF()") 方法返回相同的 PDF。

```
<<Sphere Public Methods>>+=
Float PDF(const Interaction &) const { return 1 / Area(); }
```

对于给定被照明点的球体采样方法，我们可以做得远比在整个球面面积上采样更好。虽然在球面上均匀采样是完全正确的，但更好的做法是不要采样那些肯定不可见的球面上的点（例如从该点看去位于球体背面的点）。这里的采样例程改为在从参考点看球体所张的立体角内均匀采样方向，然后计算与采样方向对应的球面上的点。

```
<<Sphere Public Methods>>+=
pstd::optional<ShapeSample> Sample(const ShapeSampleContext &ctx,
                                   Point2f u) const {
    <<Sample uniformly on sphere if
normal p Subscript






 is inside it>>
    <<Sample sphere uniformly inside subtended cone>>
    <<Return ShapeSample for sampled point on sphere>>
}
```

对于位于球体内部的点，应当对整个球体采样，因为从内部看整个球体都是可见的。注意，此判定中使用的参考点 #raw("pOrigin") 是用 #raw("OffsetRayOrigin()") 函数计算的。这样做可以确保：如果参考点来自与球体相交的光线，被测试的点不会因舍入误差而位于球体的错误一侧。

```
<<Sample uniformly on sphere if normal p Subscript is inside it>>=
Point3f pCenter = (*renderFromObject)(Point3f(0, 0, 0));
Point3f pOrigin = ctx.OffsetRayOrigin(pCenter);
if (DistanceSquared(pOrigin, pCenter) <= Sqr(radius)) {
    <<Sample shape by area and compute incident direction wi>>
    <<Convert area sampling PDF in ss to solid angle measure>>
    return ss;
}
```

调用第一个 #raw("Sample()") 方法会为球面上的一个点给出初始的 #raw("ShapeSample")。然后计算从参考点指向采样点 #raw("wi") 的方向向量，只要它不是退化的，就将其归一化。

```
<<Sample shape by area and compute incident direction wi>>=
pstd::optional<ShapeSample> ss = Sample(u);
ss->intr.time = ctx.time;
Vector3f wi = ss->intr.p() - ctx.p();
if (LengthSquared(wi) == 0) return {};
wi = Normalize(wi);
```

为了计算 PDF 值，该方法把从 #raw("Sample()") 调用得到的关于表面积的 PDF 转换为关于从参考点出发的立体角的 PDF。这需要除以因子

#align(center)[$ frac(upright(d) omega_(upright(i)), upright(d) A) = frac(cos theta_(upright(o)), r^(2)) , $]

其中 $theta_(upright(o))$ 是从光源上该点指向参考点的光线方向与光源表面法线之间的夹角，$r^(2)$ 是光源上该点与被着色点之间的距离（回顾 4.2.3 节中关于在面积积分域与方向积分域之间转换的讨论）。

在表面法线与 #raw("wi") 垂直这一罕见情况下，结果会是无穷大值，此时不返回有效样本。

```
<<Convert area sampling PDF in ss to solid angle measure>>=
ss->pdf /= AbsDot(ss->intr.n, -wi) /
           DistanceSquared(ctx.p(), ss->intr.p());
if (IsInf(ss->pdf))
    return {};
```

对于更常见的点在球体外部的情况，则继续在圆锥内进行采样。

```
<<Sample sphere uniformly inside subtended cone>>=
<<Compute quantities related to the
theta Subscript normal m normal a normal x














 for cone>>
<<Compute
theta






 and
phi






 values for sample in cone>>
<<Compute angle
alpha






 from center of sphere to sampled point on surface>>
<<Compute surface normal and sampled point on sphere>>
```

如果参考点在球体外部，那么从参考点 $upright(p)$ 看去，球体所张的角为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ theta_(upright("max")) = arcsin (frac(r, abs(upright(p) - upright(p)_(upright(c))))) = arccos sqrt(1 - (frac(r, abs(upright(p) - upright(p)_(upright(c)))))^(2)) , $, text(size: 8.5pt)[( 6.4 )])

其中 $r$ 是球体半径，$upright(p)_(upright(c))$ 是球心（图 6.5）。这里的采样方法用方程 (6.4) 计算所张角 $theta_(upright("max"))$ 的余弦，然后使用 A.5.4 节中为 #raw("SampleUniformCone()") 函数推导的方法在该方向圆锥内均匀采样方向：先从中心向量 $omega_(upright(c))$ 采样一个偏移 $theta$，再绕该向量均匀采样一个旋转角 $phi.alt$。不过这里并没有直接使用那个函数，因为我们在后续片段中还需要其中的一些中间值。

#figure(
  [
#image("/figures/Shapes__pha06f05.svg", width: 206.4pt)
  ],
  caption: [图 6.5：为了在球形光源上采样点，我们可以绕中心向量 $omega_(upright(c))$ 在角展宽至多 $theta_(upright("max"))$ 的方向圆锥内均匀采样。利用三角学可以推导出 $sin theta_(upright("max"))$、$r / abs(upright(p)_(upright(c)) - upright(p))$ 的值。],
  numbering: none,
  gap: 8pt,
)

```
<<Compute quantities related to the theta Subscript normal m normal a normal x for cone>>=
Float sinThetaMax = radius / Distance(ctx.p(), pCenter);
Float sin2ThetaMax = Sqr(sinThetaMax);
Float cosThetaMax = SafeSqrt(1 - sin2ThetaMax);
Float oneMinusCosThetaMax = 1 - cosThetaMax;
```

如 A.5.4 节所示，在 $cos theta_(upright("max"))$ 和 1 之间均匀采样 $cos theta$，即可得到圆锥内均匀采样方向的余弦。

```
<<Compute theta and phi values for sample in cone>>=
Float cosTheta = (cosThetaMax - 1) * u[0] + 1;
Float sin2Theta = 1 - Sqr(cosTheta);
if (sin2ThetaMax < 0.00068523f /* sin^2(1.5 deg) */) {
    <<Compute cone sample via Taylor series expansion for small angles>>
}
```

对于非常小的 $theta_(upright("max"))$ 角，$cos^(2) theta_(upright("max"))$ 接近于 1。通过用 1 减去该值来计算 $sin^(2) theta$ 会得到一个接近 0 的值，但精度非常低，因为浮点数在接近 1 处的精度远低于接近 0 处。因此在这种情况下，我们使用 0 附近的单项泰勒展开来计算 $sin^(2) theta$ 及相关项，从而获得更好的精度。

```
<<Compute cone sample via Taylor series expansion for small angles>>=
sin2Theta = sin2ThetaMax * u[0];
cosTheta = std::sqrt(1 - sin2Theta);
oneMinusCosThetaMax = sin2ThetaMax / 2;
```

给定一个相对于之前计算的采样坐标系的采样角 $(theta , phi.alt)$，我们可以直接计算出球面上对应的点。第一步是求出从参考点 $upright(p)_(upright(r))$ 指向球面上采样点 $upright(p)_(upright(s))$ 的向量与从球心 $upright(p)_(upright(c))$ 指向 $upright(p)_(upright(s))$ 的向量之间的夹角 $gamma$。基本设置如图 6.6 所示。

#figure(
  [
#image("/figures/Shapes__pha06f06.svg", width: 200.1pt)
  ],
  caption: [图 6.6：计算与采样角 $theta$ 对应的球面上采样点的几何设置。考虑这里所示的三角形。已知两条边的长度：一条是球体半径 $r$，另一条是 $d_(upright(c))$，即从参考点到球心的距离。我们还知道一个角 $theta$。给定这些量，我们先求出角 $gamma$，然后再求 $cos alpha$。],
  numbering: none,
  gap: 8pt,
)

我们用 $d_(upright(c))$ 表示从参考点到球心的距离。应用正弦定理，可以求得

#align(center)[$ sin gamma = frac(d_(upright(c)), r) sin theta . $]

由于 $gamma$ 是钝角，故 $gamma = pi - arcsin (d_(upright(c)) / r sin theta)$。已知三角形三个角中的两个，可得

#align(center)[$ alpha = pi - gamma - theta = arcsin (frac(d_(upright(c)), r) sin theta) - theta . $]

我们可以利用只需得到 $alpha$ 的正弦和余弦这一事实，避免使用开销较大的反三角函数。如果对该方程两边取余弦，应用余弦和角公式，再使用关系式 $sin theta_(upright("max")) = r / d_(upright(c))$ 和 $cos (arcsin x) = sqrt(1 - x^(2))$，就可以求得

#align(center)[$ cos alpha = frac(sin^(2) theta, sin theta_(upright("max"))) + cos theta sqrt(1 - frac(sin^(2) theta, sin^(2) theta_(upright("max")))) . $]

$sin alpha$ 的值可由恒等式 $sin alpha = sqrt(1 - cos^(2) alpha)$ 得到。

```
<<Compute angle alpha from center of sphere to sampled point on surface>>=
Float cosAlpha = sin2Theta / sinThetaMax +
                 cosTheta * SafeSqrt(1 - sin2Theta / Sqr(sinThetaMax));
Float sinAlpha = SafeSqrt(1 - Sqr(cosAlpha));
```

$alpha$ 角和 $phi.alt$ 给出了采样方向相对于一个坐标系的球坐标，该坐标系的 $z$ 轴以从参考点指向球心的向量为中心。我们可以使用 #raw("Frame") 类的一个实例，将该方向从这一坐标系变换到渲染空间。随后，将该向量取反即可得到球面上的法线；将球心加上该向量与半径的乘积，即可得到球面上的点。

```
<<Compute surface normal and sampled point on sphere>>=
Float phi = u[1] * 2 * Pi;
Vector3f w = SphericalDirection(sinAlpha, cosAlpha, phi);
Frame samplingFrame = Frame::FromZ(Normalize(pCenter - ctx.p()));
Normal3f n(samplingFrame.FromLocal(-w));
Point3f p = pCenter + radius * Point3f(n.x, n.y, n.z);
if (reverseOrientation)
    n *= -1;
```

\<\<计算球面上采样点的 $(u , v)$ 坐标\>\>片段使用物体空间中的采样点，执行与 #raw("Intersect()") 方法中相同的映射，因此这里略去。圆锥内均匀采样的 PDF 为 $1 / (2 pi (1 - cos theta_(upright("max"))))$。（推导见 A.5.4 节。）

```
<<Return ShapeSample for sampled point on sphere>>=
<<Compute pError for sampled point on sphere>>
<<Compute
left-parenthesis u comma v right-parenthesis














 coordinates for sampled point on sphere>>
return ShapeSample{Interaction(Point3fi(p, pError), n, ctx.time, uv),
                   1 / (2 * Pi * oneMinusCosThetaMax)};
```

计算从参考点朝向球体采样方向的 PDF 的方法，也会根据该点采用两种采样策略中的哪一种而有所不同。

```
<<Sphere Public Methods>>+=
Float PDF(const ShapeSampleContext &ctx, Vector3f wi) const {
    Point3f pCenter = (*renderFromObject)(Point3f(0, 0, 0));
    Point3f pOrigin = ctx.OffsetRayOrigin(pCenter);
    if (DistanceSquared(pOrigin, pCenter) <= Sqr(radius)) {
        <<Return solid angle PDF for point inside sphere>>
    }
    <<Compute general solid angle sphere PDF>>
}
```

如果参考点位于球体内部，则应采用均匀面积采样策略。

```
<<Return solid angle PDF for point inside sphere>>=
<<Intersect sample ray with shape geometry>>
<<Compute PDF in solid angle measure from shape intersection point>>
return pdf;
```

首先，让一条从参考点沿方向 #raw("wi") 发出的光线与球体求交，从而找到球面上的对应点。请注意，这项计算相当高效，因为只需计算该光线与单个球体的交点，而不必与整个场景求交。

```
<<Intersect sample ray with shape geometry>>=
Ray ray = ctx.SpawnRay(wi);
pstd::optional<ShapeIntersection> isect = Intersect(ray);
if (!isect) return 0;
```

随后，采用与之前 #raw("Sample()") 方法相同的方式，将表面积倒数这一均匀面积密度转换为立体角密度。

```
<<Compute PDF in solid angle measure from shape intersection point>>=
Float pdf = (1 / Area()) / (AbsDot(isect->intr.n, -wi) /
                            DistanceSquared(ctx.p(), isect->intr.p()));
if (IsInf(pdf)) pdf = 0;
```

PDF 的值很容易利用与采样例程中相同的三角恒等式计算出来。

```
<<Compute general solid angle sphere PDF>>=
Float sin2ThetaMax = radius * radius / DistanceSquared(ctx.p(), pCenter);
Float cosThetaMax = SafeSqrt(1 - sin2ThetaMax);
Float oneMinusCosThetaMax = 1 - cosThetaMax;
<<Compute more accurate oneMinusCosThetaMax for small solid angle>>
return 1 / (2 * Pi * oneMinusCosThetaMax);
```

这里还应考虑从参考点看球体所张立体角较小时的数值精度。在这种情况下，#raw("cosThetaMax") 会接近 1，而 #raw("oneMinusCosThetaMax") 的值会相对不准确；此时我们改用 $1 - cos theta ≈ 1 / 2 sin^(2) theta$ 的一项泰勒近似，它在接近零时更为准确。

```
<<Compute more accurate oneMinusCosThetaMax for small solid angle>>=
if (sin2ThetaMax < 0.00068523f /* sin^2(1.5 deg) */)
    oneMinusCosThetaMax = sin2ThetaMax / 2;
```

== 6.3 圆柱

另一种常用的二次曲面是圆柱；#raw("pbrt") 提供了一个以 $z$ 轴为中心的圆柱 #raw("Shape")。用户可以指定圆柱的最小和最大 $z$ 值，以及半径和最大 $phi.alt$ 扫掠值（图 6.7）。

#figure(
  [
#image("/figures/Shapes__pha06f07.svg", width: 222.1pt)
  ],
  caption: [图 6.7：圆柱形状的基本设置。该圆柱的半径为 $r$，并沿 $z$ 轴覆盖一段范围。通过指定最大 $phi.alt$ 值，可以扫掠出一个部分圆柱。],
  numbering: none,
  gap: 8pt,
)

```
<<Cylinder Definition>>=
class Cylinder {
  public:
    <<Cylinder Public Methods>>
  private:
    <<Cylinder Private Members>>
};
```

圆柱的参数形式由以下方程描述：

#align(center)[$ mat(delim: #none, align: #left, phi.alt, = u phi.alt_(upright("max")); x, = r cos phi.alt; y, = r sin phi.alt; z, = z_(upright("min")) + v (z_(upright("max")) - z_(upright("min"))) .) $]

图 6.8 展示了两个圆柱的渲染图像。与球体图像一样，右侧是完整圆柱，而左侧是部分圆柱，因为它的 $phi.alt_(upright("max"))$ 值小于 $2 pi$。

#figure(
  [
#image("/figures/Shapes__cylinders.jpg", width: 455.0pt)
  ],
  caption: [图 6.8：两个圆柱。左侧为部分圆柱，右侧为完整圆柱。],
  numbering: none,
  gap: 8pt,
)

与 #raw("Sphere") 的构造函数类似，#raw("Cylinder") 的构造函数接受用于定义其物体空间的变换，以及定义圆柱本身的参数。它的构造函数只初始化相应的成员变量，因此这里不再给出。

```
<<Cylinder Public Methods>>=
Cylinder(const Transform *renderFromObj, const Transform *objFromRender,
    bool reverseOrientation, Float radius, Float zMin, Float zMax,
    Float phiMax);
```

```
<<Cylinder Private Members>>=
const Transform *renderFromObject, *objectFromRender;
bool reverseOrientation, transformSwapsHandedness;
Float radius, zMin, zMax, phiMax;
```

=== 6.3.1 面积与包围

圆柱是一个卷起来的矩形。将其展开后，高为 $z_(upright("max")) - z_(upright("min"))$，宽为 $r phi.alt_(upright("max"))$：

```
<<Cylinder Public Methods>>+=
Float Area() const { return (zMax - zMin) * radius * phiMax; }
```

与球体的处理方式一样，圆柱的空间包围方法利用 $z$ 范围计算一个保守的包围盒，但不会考虑最大 $phi.alt$。

```
<<Cylinder Method Definitions>>=
Bounds3f Cylinder::Bounds() const {
    return (*renderFromObject)(Bounds3f({-radius, -radius, zMin},
                                        { radius,  radius, zMax}));
}
```

它的表面法线包围函数在两个方面都是保守的：它不仅没有考虑 $phi.alt_(upright("max")) < 2 pi$，而且圆柱的实际法线集合可以表示为由所有方向构成的球面上的一个圆。然而，#raw("DirectionCone") 的表示方式无法比使用整个方向球更紧地包围这种分布，因此返回的就是整个方向球这一包围。

```
<<Cylinder Public Methods>>+=
DirectionCone NormalBounds() const { return DirectionCone::EntireSphere(); }
```

=== 6.3.2 求交测试

同样与球体类似（原因也相似），#raw("Cylinder") 提供了一个返回 #raw("QuadricIntersection") 的 #raw("BasicIntersect()") 方法，以及一个将其转换为完整 #raw("SurfaceInteraction") 的 #raw("InteractionFromIntersection()") 方法。有了这些方法，#raw("Intersect()") 方法同样只是对它们的简单组合。（如果 #raw("pbrt") 使用虚函数，另一种设计是提供一个 #raw("QuadricShape") 类，由它提供默认的 #raw("Intersect()") 方法，并将 #raw("BasicIntersect()") 和 #raw("InteractionFromIntersection()") 留作纯虚函数，交由子类实现。）

```
<<Cylinder Public Methods>>+=
pstd::optional<ShapeIntersection> Intersect(const Ray &ray,
                                            Float tMax = Infinity) const {
    pstd::optional<QuadricIntersection> isect = BasicIntersect(ray, tMax);
    if (!isect) return {};
    SurfaceInteraction intr =
        InteractionFromIntersection(*isect, -ray.d, ray.time);
    return ShapeIntersection{intr, isect->tHit};
}
```

#raw("BasicIntersect()") 方法的结构也与球体的对应方法相似：计算相应的二次方程系数，求解二次方程，然后处理部分圆柱的各种情况。#raw("Sphere") 的实现中有许多代码片段可以复用。

```
<<Cylinder Public Methods>>+=
pstd::optional<QuadricIntersection> BasicIntersect(const Ray &r,
                                                   Float tMax) const {
    Float phi;
    Point3f pHit;
    <<Transform Ray origin and direction to object space>>
    <<Solve quadratic equation to find cylinder t0 and t1 values>>
    <<Check quadric shape t0 and t1 for nearest intersection>>
    <<Compute cylinder hit point and
phi






>>
    <<Test cylinder intersection against clipping parameters>>
    <<Return QuadricIntersection for cylinder intersection>>
}
```

和前面一样，计算二次方程判别式的代码片段\<\<计算圆柱二次方程判别式 #raw("discrim")\>\>将在 6.8.3 节讨论完浮点精度相关主题之后定义。

```
<<Solve quadratic equation to find cylinder t0 and t1 values>>=
Interval t0, t1;
<<Compute cylinder quadratic coefficients>>
<<Compute cylinder quadratic discriminant discrim>>
<<Compute quadratic
t






 values>>
```

与球体一样，光线与圆柱的求交公式可以通过将光线方程代入圆柱的隐式方程得到。以 $z$ 轴为中心、半径为 $r$ 的无限长圆柱的隐式方程为

#align(center)[$ x^(2) + y^(2) - r^(2) = 0 . $]

代入光线方程，即公式 (3.4)，得到

#align(center)[$ (upright(o)_(x) + t bold(d)_(x))^(2) + (upright(o)_(y) + t bold(d)_(y))^(2) = r^(2) . $]

展开该方程并求出二次方程 $a t^(2) + b t + c = 0$ 的系数，得到

#align(center)[$ mat(delim: #none, align: #left, a, = bold(d)_(x)^(2) + bold(d)_(y)^(2); b, = 2 (bold(d)_(x) upright(o)_(x) + bold(d)_(y) upright(o)_(y)); c, = upright(o)_(x)^(2) + upright(o)_(y)^(2) - r^(2) .) $]

```
<<Compute cylinder quadratic coefficients>>=
Interval a = Sqr(di.x) + Sqr(di.y);
Interval b = 2 * (di.x * oi.x + di.y * oi.y);
Interval c = Sqr(oi.x) + Sqr(oi.y) - Sqr(Interval(radius));
```

与球体一样，该实现会修正计算出的交点，以减小通过计算光线方程得到的点中的舍入误差；参见 6.8.5 节。随后，我们反解圆柱的参数化描述，由 $x$ 和 $y$ 计算 $phi.alt$；结果表明，其计算方式与球体相同。

```
<<Compute cylinder hit point and phi >>=
pHit = Point3f(oi) + (Float)tShapeHit * Vector3f(di);
<<Refine cylinder intersection point>>
phi = std::atan2(pHit.y, pHit.x);
if (phi < 0) phi += 2 * Pi;
```

求交方法的下一步是确保交点位于指定的 $z$ 范围内，并且角度 $phi.alt$ 可以接受。否则，该方法会排除此交点，并在尚未考虑 $t_(1)$ 的情况下检查它；这些测试类似于 #raw("Sphere::Intersect()") 中的条件逻辑。

```
<<Test cylinder intersection against clipping parameters>>=
if (pHit.z < zMin || pHit.z > zMax || phi > phiMax) {
    if (tShapeHit == t1)
        return {};
    tShapeHit = t1;
    if (t1.UpperBound() > tMax)
        return {};
    <<Compute cylinder hit point and
phi






>>
    if (pHit.z < zMin || pHit.z > zMax || phi > phiMax)
        return {};
}
```

对于成功的求交，同样的三个值足以提供之后计算相应 #raw("SurfaceInteraction") 所需的信息。

```
<<Return QuadricIntersection for cylinder intersection>>=
return QuadricIntersection{Float(tShapeHit), pHit, phi};
```

与球体一样，#raw("IntersectP()") 的实现只是对 #raw("BasicIntersect()") 的简单封装。

```
<<Cylinder Public Methods>>+=
bool IntersectP(const Ray &r, Float tMax = Infinity) const {
    return BasicIntersect(r, tMax).has_value();
}
```

#raw("InteractionFromIntersection()") 计算从圆柱体的 #raw("QuadricIntersection") 初始化 #raw("SurfaceInteraction") 所需的全部量。

```
<<Cylinder Public Methods>>+=
SurfaceInteraction InteractionFromIntersection(
        const QuadricIntersection &isect, Vector3f wo, Float time) const {
    Point3f pHit = isect.pObj;
    Float phi = isect.phi;
    <<Find parametric representation of cylinder hit>>
    <<Compute error bounds for cylinder intersection>>
    <<Return SurfaceInteraction for quadric intersection>>
}
```

同样，参数化 $u$ 值是通过将 $phi.alt$ 缩放到 0 到 1 之间得到的。对圆柱体 $z$ 值的参数方程求逆，即可得到 $v$ 参数坐标。

```
<<Find parametric representation of cylinder hit>>=
Float u = phi / phiMax;
Float v = (pHit.z - zMin) / (zMax - zMin);
<<Compute cylinder
partial-differential normal p slash partial-differential u













 and
partial-differential normal p slash partial-differential v













>>
<<Compute cylinder
partial-differential bold n Subscript slash partial-differential u













 and
partial-differential bold n Subscript slash partial-differential v













>>
```

圆柱体的偏导数很容易推导：

#align(center)[$ mat(delim: #none, align: #left, frac(∂ upright(p), ∂ u), = (- phi.alt_(upright("max")) y , phi.alt_(upright("max")) x , 0); frac(∂ upright(p), ∂ v), = (0 , 0 , z_(upright("max")) - z_(upright("min"))) .) $]

```
<<Compute cylinder partial-differential normal p slash partial-differential u and partial-differential normal p slash partial-differential v >>=
Vector3f dpdu(-phiMax * pHit.y, phiMax * pHit.x, 0);
Vector3f dpdv(0, 0, zMax - zMin);
```

我们再次使用 Weingarten 方程来计算圆柱体法线的参数偏导数。相关的偏导数为

#align(center)[$ mat(delim: #none, align: #left, frac(∂^(2) upright(p), ∂ u^(2)), = - phi.alt_(upright("max"))^(2) (x , y , 0); frac(∂^(2) upright(p), ∂ u ∂ v), = (0 , 0 , 0); frac(∂^(2) upright(p), ∂ v^(2)), = (0 , 0 , 0) .) $]

```
<<Compute cylinder partial-differential bold n Subscript slash partial-differential u and partial-differential bold n Subscript slash partial-differential v >>=
Vector3f d2Pduu = -phiMax * phiMax * Vector3f(pHit.x, pHit.y, 0);
Vector3f d2Pduv(0, 0, 0), d2Pdvv(0, 0, 0);
<<Compute coefficients for fundamental forms>>
<<Compute
partial-differential bold n Subscript slash partial-differential u













 and
partial-differential bold n Subscript slash partial-differential v













 from fundamental form coefficients>>
```

=== 6.3.3 采样

对圆柱体表面积进行均匀采样非常简单：对高度和 $phi.alt$ 进行均匀采样即可得到均匀的面积采样。直观上可以理解这种方法之所以有效，是因为圆柱体不过是一个卷起来的矩形。

```
<<Cylinder Public Methods>>+=
pstd::optional<ShapeSample> Sample(Point2f u) const {
    Float z = Lerp(u[0], zMin, zMax);
    Float phi = u[1] * phiMax;
    <<Compute cylinder sample position pi and normal n from
z






 and
phi






>>
Point2f uv(phi / phiMax, (pObj.z - zMin) / (zMax - zMin));
    return ShapeSample{Interaction(pi, n, uv), 1 / Area()};
}
```

给定 $z$ 和 $phi.alt$，对应的物体空间位置和法线很容易求得。

```
<<Compute cylinder sample position pi and normal n from z and phi >>=
Point3f pObj = Point3f(radius * std::cos(phi), radius * std::sin(phi), z);
<<Reproject pObj to cylinder surface and compute pObjError>>
Point3fi pi = (*renderFromObject)(Point3fi(pObj, pObjError));
Normal3f n = Normalize((*renderFromObject)(Normal3f(pObj.x, pObj.y, 0)));
if (reverseOrientation)
    n *= -1;
```

```
<<Cylinder Public Methods>>+=
Float PDF(const Interaction &) const { return 1 / Area(); }
```

与 #raw("Sphere") 不同，#raw("pbrt") 的 #raw("Cylinder") 没有专门的立体角采样方法。它改为按面积对圆柱体上的一点进行均匀采样，而不利用参考点，然后将该点的面积密度转换为立体角密度后再返回。#raw("Sample()") 和 #raw("PDF()") 两种方法都可以使用与球体内部参考点立体角采样相同的代码片段来实现。

```
<<Cylinder Public Methods>>+=
pstd::optional<ShapeSample> Sample(const ShapeSampleContext &ctx,
                                   Point2f u) const {
    <<Sample shape by area and compute incident direction wi>>
    <<Convert area sampling PDF in ss to solid angle measure>>
    return ss;
}
```

```
<<Cylinder Public Methods>>+=
Float PDF(const ShapeSampleContext &ctx, Vector3f wi) const {
    <<Intersect sample ray with shape geometry>>
    <<Compute PDF in solid angle measure from shape intersection point>>
    return pdf;
}
```

== 6.4 圆盘

圆盘是一种有趣的二次曲面，因为它有一个特别简单的求交例程，避免了求解二次方程。在 #raw("pbrt") 中，#raw("Disk") 是位于 $z$ 轴上高度 $h$ 处、半径为 $r$ 的圆形圆盘。

为了描述部分圆盘，用户可以指定一个最大 $phi.alt$ 值，超过该值的圆盘部分将被切除（图 6.9）。通过指定内半径 $r_(upright(i))$，圆盘还可以推广为圆环。其参数化形式描述为

#align(center)[$ mat(delim: #none, align: #left, phi.alt, = u phi.alt_(upright("max")); x, = ((1 - v) r + v r_(upright(i))) cos phi.alt; y, = ((1 - v) r + v r_(upright(i))) sin phi.alt; z, = h .) $]

#figure(
  [
#image("/figures/Shapes__pha06f09.svg", width: 211.5pt)
  ],
  caption: [图 6.9：圆盘形状的基本设置。圆盘半径为 $r$，位于 $z$ 轴上高度 $h$ 处。可以通过指定最大 $phi.alt$ 值和内半径 $r_(upright(i))$ 来生成部分圆盘。],
  numbering: none,
  gap: 8pt,
)

图 6.10 是两个圆盘的渲染图像。

#figure(
  [
#image("/figures/Shapes__disks.jpg", width: 455.0pt)
  ],
  caption: [图 6.10：两个圆盘。左边是一个部分圆盘，右边是一个完整圆盘。],
  numbering: none,
  gap: 8pt,
)

```
<<Disk Definition>>=
class Disk {
  public:
    <<Disk Public Methods>>
  private:
    <<Disk Private Members>>
};
```

#raw("Disk") 的构造函数直接用传入的值初始化其各个成员变量。由于它非常简单，我们在此省略了它。

```
<<Disk Private Members>>=
const Transform *renderFromObject, *objectFromRender;
bool reverseOrientation, transformSwapsHandedness;
Float height, radius, innerRadius, phiMax;
```

=== 6.4.1 面积与包围

圆盘的表面积很容易计算，因为它们只是圆环的一部分：

#align(center)[$ A = frac(phi.alt_(upright("max")), 2) (r^(2) - r_(upright(i))^(2)) . $]

```
<<Disk Public Methods>>=
Float Area() const {
    return phiMax * 0.5f * (Sqr(radius) - Sqr(innerRadius));
}
```

包围方法也非常简单直接；它计算一个以圆盘沿 $z$ 方向高度为中心的包围盒，在 $x$ 和 $y$ 两个方向上的范围均为 #raw("radius")。

```
<<Disk Method Definitions>>=
Bounds3f Disk::Bounds() const {
    return (*renderFromObject)(
        Bounds3f(Point3f(-radius, -radius, height),
                 Point3f( radius,  radius, height)));
}
```

圆盘只有一个表面法线。

```
<<Disk Method Definitions>>+=
DirectionCone Disk::NormalBounds() const {
    Normal3f n = (*renderFromObject)(Normal3f(0, 0, 1));
    if (reverseOrientation) n = -n;
    return DirectionCone(Vector3f(n));
}
```

=== 6.4.2 求交测试

#raw("Disk") 的求交测试方法遵循与前面二次曲面相同的形式。我们省略了 #raw("Intersect()")，因为它与 #raw("Sphere::Intersect()") 和 #raw("Cylinder::Intersect()") 完全相同，只是调用了 #raw("BasicIntersect()") 然后调用 #raw("InteractionFromIntersection()")。

光线与圆盘的基本求交测试很简单。先求出光线与圆盘所在 $z = h$ 平面的交点，然后检查该交点是否位于圆盘内部。

```
<<Disk Public Methods>>+=
pstd::optional<QuadricIntersection> BasicIntersect(const Ray &r,
                                                   Float tMax) const {
    <<Transform Ray origin and direction to object space>>
    <<Compute plane intersection for disk>>
    <<See if hit point is inside disk radii and
phi Subscript normal m normal a normal x














>>
    <<Return QuadricIntersection for disk intersection>>
}
```

第一步是计算光线与圆盘所在平面相交处的参数 $t$ 值。我们要求出 $t$，使得光线位置的 $z$ 分量等于圆盘的高度。于是，

#align(center)[$ h = upright(o)_(z) + t bold(d)_(z) $]

因此

#align(center)[$ t = frac(h - upright(o)_(z), bold(d)_(z)) . $]

求交方法计算出一个 $t$ 值，并检查它是否在范围 $(0 , mono("t") mono("M") mono("ax"))$ 之内。如果不在，该例程即可报告没有交点。

```
<<Compute plane intersection for disk>>=
<<Reject disk intersections for rays parallel to the disk’s plane>>
Float tShapeHit = (height - Float(oi.z)) / Float(di.z);
if (tShapeHit <= 0 || tShapeHit >= tMax)
    return {};
```

如果光线与圆盘所在平面平行（即其方向的 $z$ 分量为零），则报告无交点。光线既平行于圆盘平面又位于该平面内的情况有些含糊，但将侧向掠过圆盘定义为“无交点”是最合理的。这种情况必须显式处理，以免下面的代码产生非数字的浮点值。

```
<<Reject disk intersections for rays parallel to the disk’s plane>>=
if (Float(di.z) == 0)
    return {};
```

现在求交方法可以计算光线与平面相交的点 #raw("pHit")。一旦知道了平面交点，若交点到圆盘中心的距离大于 #raw("Disk::radius") 或小于 #raw("Disk::innerRadius")，则返回无效交点。这一检查可以通过计算到中心的距离平方来优化，利用中心点 $(0 , 0 , mono("height"))$ 的 $x$ 和 $y$ 坐标为零、而 #raw("pHit") 的 $z$ 坐标等于 #raw("height") 这一事实。

```
<<See if hit point is inside disk radii and phi Subscript normal m normal a normal x >>=
Point3f pHit = Point3f(oi) + (Float)tShapeHit * Vector3f(di);
Float dist2 = Sqr(pHit.x) + Sqr(pHit.y);
if (dist2 > Sqr(radius) || dist2 < Sqr(innerRadius))
    return {};
<<Test disk
phi






 value against
phi Subscript normal m normal a normal x














>>
```

如果距离检查通过，最后一项测试是确保交点的 $phi.alt$ 值介于零和调用者指定的 $phi.alt_(upright("max"))$ 之间。对圆盘参数化求逆得到的 $phi.alt$ 表达式与其他二次曲面相同。由于一条光线只能与圆盘相交一次，如果该测试失败，就无需像前面两种二次曲面那样考虑第二个交点。

```
<<Test disk phi value against phi Subscript normal m normal a normal x >>=
Float phi = std::atan2(pHit.y, pHit.x);
if (phi < 0) phi += 2 * Pi;
if (phi > phiMax)
    return {};
```

```
<<Return QuadricIntersection for disk intersection>>=
return QuadricIntersection{tShapeHit, pHit, phi};
```

求出与圆盘交点对应的 #raw("SurfaceInteraction")，遵循我们之前见过的对参数化表示求逆的相同过程。

```
<<Disk Public Methods>>+=
SurfaceInteraction InteractionFromIntersection(
        const QuadricIntersection &isect, Vector3f wo, Float time) const {
    Point3f pHit = isect.pObj;
    Float phi = isect.phi;
    <<Find parametric representation of disk hit>>
    <<Refine disk intersection point>>
    <<Compute error bounds for disk intersection>>
    <<Return SurfaceInteraction for quadric intersection>>
}
```

参数 #raw("u") 首先被缩放以反映由 $phi.alt_(upright("max"))$ 指定的部分圆盘，而 #raw("v") 则通过参数方程求逆得到。交点处偏导数的方程可以用与前面二次曲面类似的过程推导。由于圆盘的法线处处相同，偏导数 $∂ bold(n) / ∂ u$ 和 $∂ bold(n) / ∂ v$ 都显然为 $(0 , 0 , 0)$。

```
<<Find parametric representation of disk hit>>=
Float u = phi / phiMax;
Float rHit = std::sqrt(Sqr(pHit.x) + Sqr(pHit.y));
Float v = (radius - rHit) / (radius - innerRadius);
Vector3f dpdu(-phiMax * pHit.y, phiMax * pHit.x, 0);
Vector3f dpdv = Vector3f(pHit.x, pHit.y, 0) * (innerRadius - radius) / rHit;
Normal3f dndu(0, 0, 0), dndv(0, 0, 0);
```

照例，#raw("IntersectP()") 的实现非常简单直接。

```
<<Disk Public Methods>>+=
bool IntersectP(const Ray &r, Float tMax = Infinity) const {
    return BasicIntersect(r, tMax).has_value();
}
```

=== 6.4.3 采样

#raw("Disk") 面积采样方法使用了一个实用例程 #raw("SampleUniformDiskConcentric()")，它对单位圆盘进行均匀采样。（该例程在 A.5.1 节中定义。）随后，将它返回的点按半径缩放，并沿 $z$ 偏移，使其位于具有给定半径和高度的圆盘上。请注意，此处的实现没有考虑因 #raw("Disk::innerRadius") 非零或 #raw("Disk::phiMax") 小于 $2 pi$ 而产生的部分圆盘。修复这个缺陷留作本章末尾的练习。

```
<<Disk Public Methods>>+=
pstd::optional<ShapeSample> Sample(Point2f u) const {
    Point2f pd = SampleUniformDiskConcentric(u);
    Point3f pObj(pd.x * radius, pd.y * radius, height);
    Point3fi pi = (*renderFromObject)(Point3fi(pObj));
    Normal3f n = Normalize((*renderFromObject)(Normal3f(0, 0, 1)));
    if (reverseOrientation)
        n *= -1;
    <<Compute
left-parenthesis u comma v right-parenthesis














 for sampled point on disk>>
    return ShapeSample{Interaction(pi, n, uv), 1 / Area()};
}
```

与 #raw("Intersect()") 方法中相同的计算给出了采样点的参数化 $(u , v)$。

```
<<Compute left-parenthesis u comma v right-parenthesis for sampled point on disk>>=
Float phi = std::atan2(pd.y, pd.x);
if (phi < 0) phi += 2 * Pi;
Float radiusSample = std::sqrt(Sqr(pObj.x) + Sqr(pObj.y));
Point2f uv(phi / phiMax, (radius - radiusSample) / (radius - innerRadius));
```

```
<<Disk Public Methods>>+=
Float PDF(const Interaction &) const { return 1 / Area(); }
```

我们没有为圆盘提供专门的立体角采样方法，而是采用与圆柱体相同的方法：先按面积均匀采样，再计算相对于立体角的概率密度。这些方法的实现与圆柱体的对应实现相同，因此这里不再列出。

== 6.5 三角形网格

三角形是计算机图形学中最常用的形状之一；为了获得丰富的细节，复杂场景可能会使用数百万个三角形来建模。（图 6.11 展示了一个由四百多万个三角形组成的复杂三角形网格。）

#figure(
  [

  ],
  caption: [图 6.11：象头神模型。这个三角形网格包含四百多万个独立的三角形。它是使用一台通过结构光确定物体形状的 3D 扫描仪，根据真实雕像创建的。],
  numbering: none,
  gap: 8pt,
)

一种自然的表示方式是实现一个 #raw("Triangle") 形状，让每个三角形都存储其三个顶点的位置；但更节省内存的做法是单独存储整个三角形网格，用一个数组保存所有顶点位置，而每个三角形只需存储三个顶点在该数组中的三个偏移量。要理解其中的原因，可以考虑著名的欧拉–庞加莱公式，它将封闭离散网格上的顶点数 $V$、边数 $E$ 和面数 $F$ 联系起来，表示为

#align(center)[$ V - E + F = 2 (1 - g) , $]

其中 $g ∈ bold(N)$ 是网格的#emph[亏格]。亏格通常是一个较小的数，可以理解为网格中“把手”的数量（类似于茶杯的把手）。对于三角形网格，边数与顶点数之间还满足以下恒等式

#align(center)[$ E = frac(3, 2) F . $]

这一点可以通过将每条边分成两部分来理解，这两部分分别与相邻的两个三角形相关联。这样的半边共有 $3 F$ 条，而所有位置重合的半边对共同构成网格的 $E$ 条边。对于大型封闭三角形网格，亏格的影响通常可以忽略不计，因此可以结合前两个方程（其中 $g = 0$）得到

#align(center)[$ F ≈ 2 V . $]

换言之，面的数量大约是顶点数量的两倍。由于每个面引用三个顶点，因此每个顶点平均总共会被引用六次。于是，当共享顶点时，每个三角形所需的摊销存储量为：用于三个偏移量的 12 字节内存（三个 32 位整数偏移量，每个占 4 字节），再加上一个顶点存储量的一半——假设使用三个 4 字节浮点数存储顶点位置，即 6 字节——总计每个三角形 18 字节。这远优于直接存储三个位置所需的每个三角形 36 字节。当网格中还包含逐顶点表面法线或纹理坐标时，相对的存储节省会更加明显。

=== 6.5.1 网格的表示与存储

#raw("pbrt") 使用 #raw("TriangleMesh") 类来存储三角形网格的共享信息。该类定义在文件 #raw("util/mesh.h") 和 #raw("util/mesh.cpp") 中。

```
<<TriangleMesh Definition>>=
class TriangleMesh {
  public:
    <<TriangleMesh Public Methods>>
    <<TriangleMesh Public Members>>
};
```

除了网格的顶点位置和顶点索引之外，还可以提供逐顶点法线 #raw("n")、切向量 #raw("s") 和纹理坐标 #raw("uv")。如果没有这些值，相应的向量应为空；否则，它们的大小应与 #raw("p") 相同。

```
<<TriangleMesh Method Definitions>>=
TriangleMesh::TriangleMesh(
        const Transform &renderFromObject, bool reverseOrientation,
        std::vector<int> indices, std::vector<Point3f> p,
        std::vector<Vector3f> s, std::vector<Normal3f> n,
        std::vector<Point2f> uv, std::vector<int> faceIndices, Allocator alloc)
    : nTriangles(indices.size() / 3), nVertices(p.size()) {
    <<Initialize mesh vertexIndices>>
    <<Transform mesh vertices to rendering space and initialize mesh p>>
    <<Remainder of TriangleMesh constructor>>
}
```

网格数据通过公有成员变量提供；与点的坐标或光线方向等信息一样，在这种情况下进行信息隐藏几乎没有好处，反而会带来一些麻烦。

```
<<TriangleMesh Public Members>>=
int nTriangles, nVertices;
const int *vertexIndices = nullptr;
const Point3f *p = nullptr;
```

尽管其构造函数接受 #raw("std::vector") 个参数，#raw("TriangleMesh") 存储的却是指向其数据数组的裸指针。#raw("vertexIndices") 指针指向 #raw("3 * nTriangles") 个值，而各个逐顶点指针在不为 #raw("nullptr") 时，则指向 #raw("nVertices") 个值。

我们选择这种设计，是为了在不同的 #raw("TriangleMesh") 实例的部分或全部参数具有相同值时，让它们 potentially 可以指向内存中的同一批数组。尽管 #raw("pbrt") 提供了对象实例化能力，使同一几何体的多个副本能够以不同的变换矩阵放置在场景中（例如，通过 7.1.2 节介绍的 #raw("TransformedPrimitive")），但提供给它的场景并不总是充分利用这一能力。例如，对于图 5.11 和图 7.2 中的风景场景，通过检测这类冗余数组可以节省超过 400 MB 的内存。

#raw("BufferCache") 类负责处理细节，确保提供给它的每个缓冲区只存储一份唯一副本。它稍后定义的 #raw("LookupOrAdd()") 方法接受一个由它所管理类型的 #raw("std::vector")，并返回一个指向存储了相同值的内存的指针。

```
<<Initialize mesh vertexIndices>>=
vertexIndices = intBufferCache->LookupOrAdd(indices, alloc);
```

这些 #raw("BufferCache") 实例通过 #raw("pbrt") 命名空间中的全局变量提供。这里未列出的其他实例负责处理法线、切向量和纹理坐标。

```
<<BufferCache Global Declarations>>=
extern BufferCache<int> *intBufferCache;
extern BufferCache<Point3f> *point3BufferCache;
```

#raw("BufferCache") 类根据它所存储的数组元素类型进行模板化。

```
<<BufferCache Definition>>=
template <typename T> class BufferCache {
  public:
    <<BufferCache Public Methods>>
  private:
    <<BufferCache::Buffer Definition>>
    <<BufferCache::BufferHasher Definition>>
    <<BufferCache Private Members>>
};
```

#raw("BufferCache") 允许多个线程并发使用，从而可以将多个网格并行添加到场景中；附录 C 中的场景构建代码利用了这一能力。虽然可以使用单个互斥锁来管理对它的访问，但多个线程争用该互斥锁会抑制并发，削弱多线程带来的好处。因此，缓存被划分为 64 个相互独立的#emph[分片]，每个分片保存一部分条目。每个分片都有自己的互斥锁，从而允许不同线程并发访问不同的分片。

```
<<BufferCache Private Members>>=
static constexpr int logShards = 6;
static constexpr int nShards = 1 << logShards;
std::shared_mutex mutex[nShards];
std::unordered_set<Buffer, BufferHasher> cache[nShards];
```

#raw("Buffer") 是一个小型辅助类，用于封装由 #raw("BufferCache") 管理的内存分配。

```
<<BufferCache::Buffer Definition>>=
struct Buffer {
    <<BufferCache::Buffer Public Methods>>
    const T *ptr = nullptr;
    size_t size = 0, hash;
};
```

#raw("Buffer") 的构造函数会计算缓冲区的哈希值，并将其存储在一个成员变量中。

```
<<BufferCache::Buffer Public Methods>>=
Buffer(const T *ptr, size_t size) : ptr(ptr), size(size) {
    hash = HashBuffer(ptr, size);
}
```

#raw("std::unordered_set") 需要一个相等运算符；只有当两个缓冲区大小相同且存储的值也相同时，该运算符才返回 true。

```
<<BufferCache::Buffer Public Methods>>+=
bool operator==(const Buffer &b) const {
    return size == b.size && hash == b.hash &&
           std::memcmp(ptr, b.ptr, size * sizeof(T)) == 0;
}
```

#raw("BufferHasher") 是另一个辅助类，供 #raw("std::unordered_set") 使用。它返回缓冲区已经计算好的哈希值。

```
<<BufferCache::BufferHasher Definition>>=
struct BufferHasher {
    size_t operator()(const Buffer &b) const {
        return b.hash;
    }
};
```

#raw("BufferCache") 的 #raw("LookUpOrAdd()") 方法会检查所提供的缓冲区存储的值是否已在缓存中；如果存在，则返回指向这些值的指针。否则，它会分配内存来存储这些值，并返回指向该内存的指针。

```
<<BufferCache Public Methods>>=
const T *LookupOrAdd(pstd::span<const T> buf, Allocator alloc) {
    <<Return pointer to data if buf contents are already in the cache>>
    <<Add buf contents to cache and return pointer to cached copy>>
}
```

为了能够在缓存中查找匹配的缓冲区，#raw("pstd::span") 的内容需要包装在一个 #raw("Buffer") 实例中。如果缓存中已经存在该缓冲区，就返回它的指针。由于这里只读取缓存而不修改它，因此这里使用了 #raw("std::shared_mutex") 的 #raw("lock_shared()") 能力，允许多个线程并发读取哈希表。

```
<<Return pointer to data if buf contents are already in the cache>>=
Buffer lookupBuffer(buf.data(), buf.size());
int shardIndex = uint32_t(lookupBuffer.hash) >> (32 - logShards);
mutex[shardIndex].lock_shared();
if (auto iter = cache[shardIndex].find(lookupBuffer);
    iter != cache[shardIndex].end()) {
    const T *ptr = iter->ptr;
    mutex[shardIndex].unlock_shared();
    return ptr;
}
```

否则，将使用分配器分配内存来存储该缓冲区，并在把 #raw("Buffer") 添加到缓存之前，从所提供的 span 中复制这些值。修改缓存时必须持有互斥锁的独占锁；获取该锁的方法是先放弃共享锁，然后调用常规的 #raw("lock()") 方法。

```
<<Add buf contents to cache and return pointer to cached copy>>=
mutex[shardIndex].unlock_shared();
T *ptr = alloc.allocate_object<T>(buf.size());
std::copy(buf.begin(), buf.end(), ptr);
mutex[shardIndex].lock();
<<Handle the case of another thread adding the buffer first>>
cache[shardIndex].insert(Buffer(ptr, buf.size()));
mutex[shardIndex].unlock();
return ptr;
```

有可能在当前线程能够添加缓冲区之前，另一个线程已经将其添加到了缓存中；如果多个线程并发地添加同一个缓冲区，那么其中一个会先于另一个获得排他锁。在这种罕见的情况下，会返回一个指向已添加缓冲区的指针，并释放当前线程所分配的内存。

```
<<Handle the case of another thread adding the buffer first>>=
if (auto iter = cache[shardIndex].find(lookupBuffer);
    iter != cache[shardIndex].end()) {
    const T *cachePtr = iter->ptr;
    mutex[shardIndex].unlock();
    alloc.deallocate_object(ptr, buf.size());
    return cachePtr;
}
```

现在回到 #raw("TriangleMesh") 构造函数，接下来处理顶点位置。其他形状都是将形状描述保留在物体空间中，然后把入射光线从渲染空间变换到物体空间，而三角形网格则不同，它将形状变换到渲染空间，从而省去了将入射光线变换到物体空间以及将交点的几何表示变换回渲染空间的工作。这是一个好主意，因为该操作只需在启动时执行一次，避免了渲染过程中对光线进行多次变换。将这种方法用于二次曲面虽然可行，但更为复杂——参见本章末尾的练习 6.8.8。

得到的点也会提供给缓冲区缓存，不过是在应用了从物体到渲染空间的变换之后。由于这些位置已被变换到渲染空间，这种缓存查找很少能命中。如果将位置保留在物体空间中，命中率可能会更高，但这样做在访问顶点位置时就需要额外的计算来对其进行变换。不过，顶点索引和 #raw("uv") 纹理坐标在缓冲区缓存中的表现要好得多。

```
<<Transform mesh vertices to rendering space and initialize mesh p>>=
for (Point3f &pt : p)
    pt = renderFromObject(pt);
this->p = point3BufferCache->LookupOrAdd(p, alloc);
```

我们将省略 #raw("TriangleMesh") 构造函数的其余部分，因为处理其他逐顶点缓冲区类型的方式与处理位置的方式类似。其其余成员变量如下。除了网格顶点和面数据的其余部分之外，#raw("TriangleMesh") 还通过 #raw("reverseOrientation") 和 #raw("transformSwapsHandedness") 的值记录是否应当翻转法线。由于这两个值对网格中的所有三角形都相同，因此可以将它们与网格本身一起存储一次，而不是在每个三角形中冗余地存储，从而节省内存。

```
<<TriangleMesh Public Members>>+=
const Normal3f *n = nullptr;
const Vector3f *s = nullptr;
const Point2f *uv = nullptr;
bool reverseOrientation, transformSwapsHandedness;
```

=== 6.5.2 Triangle 类

#raw("Triangle") 类实际上实现的是 #raw("Shape") 接口。它表示单个三角形。

```
<<Triangle Definition>>=
class Triangle {
  public:
    <<Triangle Public Methods>>
  private:
    <<Triangle Private Methods>>
    <<Triangle Private Members>>
};
```

由于复杂场景可能包含数十亿个三角形，因此尽量减少每个三角形占用的内存非常重要。#raw("pbrt") 将场景中所有的 #raw("TriangleMesh") 存储在一个向量中，这使得每个三角形只需用两个整数来表示：一个记录它属于哪个网格，另一个记录它表示该网格中的哪个三角形。使用 4 字节的 #raw("int") 时，每个 #raw("Triangle") 仅占用 8 字节内存。

鉴于这种紧凑的三角形表示方式，回顾一下 1.5.7 节中关于带虚函数的类的内存开销的讨论：如果 #raw("Triangle") 继承自定义了纯虚函数的抽象 #raw("Shape") 基类，那么每个 #raw("Triangle") 中的虚函数指针就会使其大小翻倍（假设是使用 8 字节指针的 64 位架构）。

```
<<Triangle Public Methods>>=
Triangle(int meshIndex, int triIndex)
    : meshIndex(meshIndex), triIndex(triIndex) {}
```

```
<<Triangle Private Members>>=
int meshIndex = -1, triIndex = -1;
static pstd::vector<const TriangleMesh *> *allMeshes;
```

三角形的包围盒很容易求得：只需计算包含其三个顶点的包围盒即可。由于顶点已经变换到渲染空间，因此无需再对包围盒进行变换。

```
<<Triangle Method Definitions>>=
Bounds3f Triangle::Bounds() const {
    <<Get triangle vertices in p0, p1, and p2>>
    return Union(Bounds3f(p0, p1), p2);
}
```

求三角形三个顶点的位置需要一些间接操作：首先必须找到网格指针；然后根据三角形在网格中的索引找到三个顶点的索引；最后从网格的 #raw("p") 数组中读取位置。由于许多 #raw("Triangle") 方法都需要用到顶点位置，我们将在后文中反复使用这段代码片段。

```
<<Get triangle vertices in p0, p1, and p2>>=
const TriangleMesh *mesh = GetMesh();
const int *v = &mesh->vertexIndices[3 * triIndex];
Point3f p0 = mesh->p[v[0]], p1 = mesh->p[v[1]], p2 = mesh->p[v[2]];
```

#raw("GetMesh()") 方法封装了获取网格指针的索引操作。

```
<<Triangle Private Methods>>=
const TriangleMesh *GetMesh() const {
    return (*allMeshes)[meshIndex];
}
```

利用平行四边形的面积等于其两条边向量叉积的长度这一事实，#raw("Area()") 方法将三角形面积计算为由其两条边向量构成的平行四边形面积的一半（见图 6.13）。

```
<<Triangle Public Methods>>+=
Float Area() const {
    <<Get triangle vertices in p0, p1, and p2>>
    return 0.5f * Length(Cross(p1 - p0, p2 - p0));
}
```

对三角形的法线求包围盒本应很简单：对适当的边做叉积即可得到其唯一的法线方向。然而，在返回包围盒之前，必须处理两个影响法线朝向的细节问题。

```
<<Triangle Method Definitions>>+=
DirectionCone Triangle::NormalBounds() const {
    <<Get triangle vertices in p0, p1, and p2>>
Normal3f n = Normalize(Normal3f(Cross(p1 - p0, p2 - p0)));
    <<Ensure correct orientation of geometric normal for normal bounds>>
    return DirectionCone(Vector3f(n));
}
```

返回法线的第一个问题来自逐顶点法线的存在，尽管 #raw("NormalBounds()") 应该返回的是几何法线的包围盒。#raw("pbrt") 要求几何法线和插值得到的逐顶点法线位于表面的同一侧。如果二者位于不同侧，则按照 #raw("pbrt") 的约定，应当翻转的是几何法线。

此外，如果没有逐顶点法线，那么——与之前的形状一样——当场景描述中指定了 #raw("ReverseOrientation")，或者从渲染到物体的变换会交换坐标系手性，但两者不同时发生，法线就会被翻转。在返回法线包围盒的法线时，必须同时考虑这两点。

```
<<Ensure correct orientation of geometric normal for normal bounds>>=
if (mesh->n) {
    Normal3f ns(mesh->n[v[0]] + mesh->n[v[1]] + mesh->n[v[2]]);
    n = FaceForward(n, ns);
} else if (mesh->reverseOrientation ^ mesh->transformSwapsHandedness)
    n *= -1;
```

虽然 #raw("Shape") 接口并不要求这一点，但我们发现能够计算三角形从某个参考点所张的立体角会很有用。前面定义的 #raw("SphericalTriangleArea()") 函数可以直接完成这一任务。

```
<<Triangle Public Methods>>+=
Float SolidAngle(Point3f p) const {
    <<Get triangle vertices in p0, p1, and p2>>
    return SphericalTriangleArea(Normalize(p0 - p), Normalize(p1 - p),
                                 Normalize(p2 - p));
}
```

=== 6.5.3 光线–三角形求交

与目前为止的其他形状不同，#raw("pbrt") 提供了一个独立的三角形求交函数，它直接接受一条光线和三个三角形顶点。无需实例化 #raw("Triangle") 和 #raw("TriangleMesh") 就能进行光线–三角形求交测试，这一功能在系统的其他几个部分中很有用。接下来介绍的 #raw("Triangle") 类的求交方法在其实现中就使用了这个函数。

```
<<Triangle Functions>>=
pstd::optional<TriangleIntersection>
IntersectTriangle(const Ray &ray, Float tMax, Point3f p0, Point3f p1,
                  Point3f p2) {
    <<Return no intersection if triangle is degenerate>>
    <<Transform triangle vertices to ray coordinate space>>
    <<Compute edge function coefficients e0, e1, and e2>>
    <<Fall back to double-precision test at triangle edges>>
    <<Perform triangle edge and determinant tests>>
    <<Compute scaled hit distance to triangle and test against ray
t






 range>>
    <<Compute barycentric coordinates and
t






 value for triangle intersection>>
    <<Ensure that computed triangle
t






 is conservatively greater than zero>>
    <<Return TriangleIntersection for intersection>>
}
```

#raw("pbrt") 的光线–三角形求交测试首先计算一个仿射变换，将光线变换到其原点位于变换后坐标系中的 $(0 , 0 , 0)$、其方向沿 $+ z$ 轴。三角形顶点也在求交测试之前被变换到该坐标系中。在后文中我们会看到，应用这一坐标系变换可以简化求交测试的逻辑，例如，任何交点的 $x$ 和 $y$ 坐标必定为零。稍后在 6.8.4 节中我们还会看到，这一变换使得实现一种 #emph[水密]（watertight）的光线–三角形求交算法成为可能，从而保证对于诸如恰好命中三角形边缘这类棘手光线，绝不会错误地报告为未命中。

我们对顶点应用的这一变换有一个副作用：由于浮点舍入误差，一个退化三角形可能被变换成非退化三角形。如果对退化三角形报告了交点，那么后续试图计算交点几何属性的代码将无法得到有效结果。因此，该函数首先检测是否为退化三角形，如果是则立即返回。

```
<<Return no intersection if triangle is degenerate>>=
if (LengthSquared(Cross(p2 - p0, p1 - p0)) == 0)
    return {};
```

将渲染空间变换到光线–三角形求交坐标空间的变换包含三个步骤：一次平移 $bold(T)$、一次坐标置换 $bold(P)$，以及一次错切 $bold(S)$。与其为每一步显式计算变换矩阵，然后再计算一个聚合变换矩阵 $bold(M) = bold(S) bold(P) bold(T)$ 来变换顶点到该坐标空间，下面的实现直接应用变换的每一步，这最终是一种更高效的方法。

```
<<Transform triangle vertices to ray coordinate space>>=
<<Translate vertices based on ray origin>>
<<Permute components of triangle vertices and ray direction>>
<<Apply shear transformation to translated vertex positions>>
```

将光线原点置于坐标系原点的平移为：

#align(center)[$ bold(T) = mat(delim: "(", 1, 0, 0, - upright(o)_(x); 0, 1, 0, - upright(o)_(y); 0, 0, 1, - upright(o)_(z); 0, 0, 0, 1) . $]

这一变换无需显式地应用于光线原点，但我们会将其应用于三角形的三个顶点。

```
<<Translate vertices based on ray origin>>=
Point3f p0t = p0 - Vector3f(ray.o);
Point3f p1t = p1 - Vector3f(ray.o);
Point3f p2t = p2 - Vector3f(ray.o);
```

接下来，对空间的三个维度进行置换，使得光线方向绝对值最大的那个维度成为 $z$ 维度。$x$ 和 $y$ 维度则被任意分配给其余两个维度。这一步确保了例如当原始光线的 $z$ 方向分量为零时，会有一个非零的维度被映射到 $+ z$。

例如，如果光线方向在 $x$ 上的分量幅值最大，则置换为：

#align(center)[$ bold(P) = mat(delim: "(", 0, 1, 0, 0; 0, 0, 1, 0; 1, 0, 0, 0; 0, 0, 0, 1) . $]

与之前一样，最简单的做法是直接对光线方向和已平移的三角形顶点的维度进行置换。

```
<<Permute components of triangle vertices and ray direction>>=
int kz = MaxComponentIndex(Abs(ray.d));
int kx = kz + 1; if (kx == 3) kx = 0;
int ky = kx + 1; if (ky == 3) ky = 0;
Vector3f d = Permute(ray.d, {kx, ky, kz});
p0t = Permute(p0t, {kx, ky, kz});
p1t = Permute(p1t, {kx, ky, kz});
p2t = Permute(p2t, {kx, ky, kz});
```

最后，通过一次错切变换将光线方向与 $+ z$ 轴对齐：

#align(center)[$ bold(S) = mat(delim: "(", 1, 0, - bold(d)_(x) / bold(d)_(z), 0; 0, 1, - bold(d)_(y) / bold(d)_(z), 0; 0, 0, 1 / bold(d)_(z), 0; 0, 0, 0, 1) . $]

为了理解这一变换的原理，可以考虑它作用于光线方向向量 $[bold(d)_(x) bold(d)_(y) bold(d)_(z) 0]^(T)$ 的效果。

目前只对 $x$ 和 $y$ 维度进行错切；$z$ 维度的错切可以等到光线与三角形相交时再进行。

```
<<Apply shear transformation to translated vertex positions>>=
Float Sx = -d.x / d.z;
Float Sy = -d.y / d.z;
Float Sz = 1 / d.z;
p0t.x += Sx * p0t.z;
p0t.y += Sy * p0t.z;
p1t.x += Sx * p1t.z;
p1t.y += Sy * p1t.z;
p2t.x += Sx * p2t.z;
p2t.y += Sy * p2t.z;
```

注意，坐标置换和错切系数的计算只取决于给定的光线，与三角形无关。在高性能光线追踪器中，值得一次性计算这些值并存储在 #raw("Ray") 类中，而不是在光线与每个三角形求交时重复计算。

将三角形顶点变换到该坐标系后，现在的任务是判断从原点出发、沿 $+ z$ 轴方向传播的光线是否与变换后的三角形相交。由于坐标系的构造方式，这一问题等价于一个二维问题：判断 $x$、$y$ 坐标 $(0 , 0)$ 是否位于三角形的 $x y$ 投影之内（图 6.12）。

#figure(
  [
#image("/figures/Shapes__pha06f12.svg", width: 167.3pt)
  ],
  caption: [图 6.12：在光线–三角形求交坐标系中，光线从原点出发并沿 $+ z$ 轴方向传播。相交测试只需考虑光线和三角形顶点在 $x y$ 上的投影，进而归结为判断二维点 $(0 , 0)$ 是否位于三角形内部。],
  numbering: none,
  gap: 8pt,
)

为了理解该求交算法的工作原理，首先回顾图 3.6：两个向量的叉积的长度等于它们所定义的平行四边形的面积。在二维情况下，对于向量 $bold(a)$ 和 $bold(b)$，其面积为

#align(center)[$ bold(a)_(x) bold(b)_(y) - bold(b)_(x) bold(a)_(y) . $]

该面积的一半就是它们所定义的三角形的面积。因此可以看到，在二维中，顶点为 $upright(p)_(0)$、$upright(p)_(1)$ 和 $upright(p)_(2)$ 的三角形的面积为

#align(center)[$ frac(1, 2) ((upright(p)_(1 x) - upright(p)_(0 x)) (upright(p)_(2 y) - upright(p)_(0 y)) - (upright(p)_(2 x) - upright(p)_(0 x)) (upright(p)_(1 y) - upright(p)_(0 y))) . $]

图 6.13 从几何上直观展示了这一概念。

#figure(
  [
#image("/figures/Shapes__pha06f13.svg", width: 190.9pt)
  ],
  caption: [图 6.13：由向量 $bold(v)_(1)$ 和 $bold(v)_(2)$ 作为两条边构成的三角形的面积，是图中所示平行四边形面积的一半。平行四边形的面积由 $bold(v)_(1)$ 与 $bold(v)_(2)$ 的叉积的长度给出。],
  numbering: none,
  gap: 8pt,
)

我们将利用这种三角形面积的表达式来定义一个带符号的#emph[边函数]（edge function）：给定三角形的两个顶点 $upright(p)_(0)$ 和 $upright(p)_(1)$，我们可以定义有向边函数 $e$，它给出由 $upright(p)_(0)$、$upright(p)_(1)$ 和给定的第三个点 $upright(p)$ 构成的三角形面积的两倍：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ e (upright(p)) = (upright(p)_(1 x) - upright(p)_(0 x)) (upright(p)_(y) - upright(p)_(0 y)) - (upright(p)_(x) - upright(p)_(0 x)) (upright(p)_(1 y) - upright(p)_(0 y)) . $, text(size: 8.5pt)[( 6.5 )])

（见图 6.14。）

#figure(
  [
#image("/figures/Shapes__pha06f14.svg", width: 127.3pt)
  ],
  caption: [图 6.14：边函数 $e (upright(p))$ 用于刻画点相对于经过两点 $upright(p)_(0)$ 和 $upright(p)_(1)$ 的有向直线的位置。对于位于直线左侧的点 $upright(p)$，边函数值为正；位于直线上的点，边函数值为零；位于直线右侧的点，边函数值为负。光线–三角形求交算法使用的边函数是由这三个点构成的三角形带符号面积的两倍。],
  numbering: none,
  gap: 8pt,
)

边函数对位于直线右侧的点给出正值，对位于左侧的点给出负值。因此，如果某个点在三角形三条边上的边函数值符号相同，那么它必然位于所有三条边的同一侧，从而必然在三角形内部。

得益于坐标系变换，我们正在测试的点 $upright(p)$ 的坐标为 $(0 , 0)$。这简化了边函数的表达式。例如，对于从 $upright(p)_(1)$ 到 $upright(p)_(2)$ 的边 $e_(0)$，我们有：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, e_(0) (upright(p)), = (upright(p)_(2 x) - upright(p)_(1 x)) (upright(p)_(y) - upright(p)_(1 y)) - (upright(p)_(x) - upright(p)_(1 x)) (upright(p)_(2 y) - upright(p)_(1 y)); , = (upright(p)_(2 x) - upright(p)_(1 x)) (- upright(p)_(1 y)) - (- upright(p)_(1 x)) (upright(p)_(2 y) - upright(p)_(1 y)); , = upright(p)_(1 x) upright(p)_(2 y) - upright(p)_(2 x) upright(p)_(1 y) .) $, text(size: 8.5pt)[( 6.6 )])

在下文中，我们将采用这样的索引约定：边函数 $e_(i)$ 对应于从顶点 $upright(p)_((i + 1) upright("mo") upright(d)_(3))$ 指向 $upright(p)_((i + 2) upright("mo") upright(d)_(3))$ 的有向边。

```
<<Compute edge function coefficients e0, e1, and e2>>=
Float e0 = DifferenceOfProducts(p1t.x, p2t.y, p1t.y, p2t.x);
Float e1 = DifferenceOfProducts(p2t.x, p0t.y, p2t.y, p0t.x);
Float e2 = DifferenceOfProducts(p0t.x, p1t.y, p0t.y, p1t.x);
```

在极少数情况下，如果某个边函数值恰好为零，则无法确定光线是否命中三角形，此时会使用双精度浮点运算重新计算边方程。（6.8.4 节将更详细地讨论这一步骤的必要性。）实现该计算的代码片段 \<\<Fall back to double-precision test at triangle edges\>\> 只是使用 #raw("double") 对 \<\<Compute edge function coefficients #raw("e0"), #raw("e1"), and #raw("e2")\>\> 的重新实现，因此此处不再列出。

得到三个边函数的值后，我们就有前两次判定无相交的机会。首先，如果各边函数值的符号不一致，则点 $(0 , 0)$ 并非位于所有三条边的同一侧，因此在三角形之外。其次，如果三个边函数值之和为零，则光线与三角形边缘正面相擦，我们报告无相交。（对于封闭三角形网格，光线将会命中相邻的三角形。）

```
<<Perform triangle edge and determinant tests>>=
if ((e0 < 0 || e1 < 0 || e2 < 0) && (e0 > 0 || e1 > 0 || e2 > 0))
    return {};
Float det = e0 + e1 + e2;
if (det == 0)
    return {};
```

由于光线从原点出发、长度为单位长度且沿 $+ z$ 轴方向，交点的 $z$ 坐标值就等于交点的参数 $t$ 值。为了计算这个 $z$ 值，我们首先需要对三角形顶点的 $z$ 坐标应用错切变换。得到这些 $z$ 值后，可以利用交点在三角形内的#emph[重心坐标]（barycentric coordinates）在三角形上对它们进行插值。重心坐标由每个边函数值除以边函数值之和得到：

#align(center)[$ b_(i) = frac(e_(i), e_(0) + e_(1) + e_(2)) . $]

因此，$b_(i)$ 之和为一。

插值得到的 $z$ 值为

#align(center)[$ z = b_(0) z_(0) + b_(1) z_(1) + b_(2) z_(2) , $]

其中 $z_(i)$ 是三个顶点在光线–三角形求交坐标系中的坐标。

为了在最终 $t$ 值超出有效 $t$ 值范围的情况下省去计算 $b_(i)$ 所需的浮点除法开销，这里的实现先通过用 $e_(i)$ 对 $z_(i)$ 进行插值来计算 $t$（也就是说，尚未执行除以 $d = e_(0) + e_(1) + e_(2)$ 的操作）。如果 $d$ 的符号与插值得到的 $t$ 值的符号不同，那么最终的 $t$ 值必然为负，因此不是有效交点。

类似地，检查 $t < t_(upright("max"))$ 也可以用两种等价的方式来执行：

#align(center)[$ mat(delim: #none, align: #left, sum_(i) e_(i) z_(i) < t_(upright("max")) (e_(0) + e_(1) + e_(2)), "若" e_(0) + e_(1) + e_(2) > 0; sum_(i) e_(i) z_(i) > t_(upright("max")) (e_(0) + e_(1) + e_(2)), "否则" .) $]

```
<<Compute scaled hit distance to triangle and test against ray t range>>=
p0t.z *= Sz;
p1t.z *= Sz;
p2t.z *= Sz;
Float tScaled = e0 * p0t.z + e1 * p1t.z + e2 * p2t.z;
if (det < 0 && (tScaled >= 0 || tScaled < tMax * det))
    return {};
else if (det > 0 && (tScaled <= 0 || tScaled > tMax * det))
    return {};
```

在得到有效交点后，即可求出该交点实际的重心坐标和 $t$ 值。

```
<<Compute barycentric coordinates and t value for triangle intersection>>=
Float invDet = 1 / det;
Float b0 = e0 * invDet, b1 = e1 * invDet, b2 = e2 * invDet;
Float t = tScaled * invDet;
```

在对 $t$ 值进行最后一次测试（将在 6.8.7 节讨论）之后，就可以返回一个表示该交点的 #raw("TriangleIntersection") 对象。

```
<<Return TriangleIntersection for intersection>>=
return TriangleIntersection{b0, b1, b2, t};
```

#raw("TriangleIntersection") 只记录重心坐标以及交点沿光线出现的 $t$ 值。

```
<<TriangleIntersection Definition>>=
struct TriangleIntersection {
    Float b0, b1, b2;
    Float t;
};
```

#raw("Triangle::Intersect()") 方法的结构遵循前面各求交测试方法的形式。

```
<<Triangle Method Definitions>>+=
pstd::optional<ShapeIntersection> Triangle::Intersect(const Ray &ray,
                                                      Float tMax) const {
    <<Get triangle vertices in p0, p1, and p2>>
    pstd::optional<TriangleIntersection> triIsect =
        IntersectTriangle(ray, tMax, p0, p1, p2);
    if (!triIsect) return {};
    SurfaceInteraction intr = InteractionFromIntersection(
        mesh, triIndex, *triIsect, ray.time, -ray.d);
    return ShapeIntersection{intr, triIsect->t};
}
```

我们不会在此列出 #raw("Triangle::IntersectP()") 方法，因为它只是基于对 #raw("IntersectTriangle()") 的调用。

#raw("InteractionFromIntersection()") 方法与二次曲面中对应的方法不同之处在于，它是一个独立函数而非常规成员函数。由于对它的调用并不与某个特定的 #raw("Triangle") 实例相关联，因此它以一个 #raw("TriangleMesh") 以及网格中某个三角形的索引作为参数。在 #raw("Intersect()") 方法中的使用场景下，这似乎有些多余——为什么不直接在非 #raw("static") 方法中访问这些信息，而要将它们作为参数传入呢？

我们之所以这样设计接口，是为了能够在 #raw("pbrt") 的 GPU 渲染路径中使用该方法，而在那里并不使用 #raw("Triangle") 类。在 GPU 路径中，场景中三角形的表示由一个光线求交 API 抽象出来，几何上的光线–三角形求交测试由专用硬件执行。给定一个交点，它会提供三角形索引、指向该三角形所属网格的指针，以及交点的重心坐标。这些信息足以调用该方法，从而让我们能够使用与 CPU 上执行的相同代码来求出此类交点的 #raw("SurfaceInteraction")。

```
<<Triangle Public Methods>>+=
static SurfaceInteraction InteractionFromIntersection(
        const TriangleMesh *mesh, int triIndex,
        TriangleIntersection ti, Float time, Vector3f wo) {
    const int *v = &mesh->vertexIndices[3 * triIndex];
    Point3f p0 = mesh->p[v[0]], p1 = mesh->p[v[1]], p2 = mesh->p[v[2]];
    <<Compute triangle partial derivatives>>
    <<Interpolate
left-parenthesis u comma v right-parenthesis














 parametric coordinates and hit point>>
    <<Return SurfaceInteraction for triangle hit>>
}
```

为了在三角形网格上生成一致的切向量，如果提供了三角形顶点处的参数化 $(u , v)$ 值，就有必要利用它们计算偏导数 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$。虽然偏导数在三角形上所有点处都相同，但这里的实现会在每次求出交点时重新计算它们。尽管这会导致冗余计算，但对于大型三角形网格而言，节省的存储空间可能相当可观。

一个三角形可以由如下点集描述

#align(center)[$ upright(p)_(upright(o)) + u frac(∂ upright(p), ∂ u) + v frac(∂ upright(p), ∂ v) , $]

其中 $upright(p)_(upright(o))$ 为某个值，$u$ 和 $v$ 遍历三角形的参数坐标。我们还知道三个顶点位置 $upright(p)_(i)$、$i = 0 , 1 , 2$，以及每个顶点处的纹理坐标 $(u_(i) , v_(i))$。由此可知，$upright(p)$ 的偏导数必须满足

#align(center)[$ upright(p)_(i) = upright(p)_(upright(o)) + u_(i) frac(∂ upright(p), ∂ u) + v_(i) frac(∂ upright(p), ∂ v) . $]

换句话说，从二维 $(u , v)$ 空间到三角形上的点存在一个唯一的仿射映射。（尽管三角形是在三维中指定的，这样的映射仍然存在，因为三角形是平面。）为了计算 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$ 的表达式，我们首先计算差值 $upright(p)_(0) - upright(p)_(2)$ 和 $upright(p)_(1) - upright(p)_(2)$，得到矩阵方程

#align(center)[$ mat(delim: "(", u_(0) - u_(2), v_(0) - v_(2); u_(1) - u_(2), v_(1) - v_(2)) mat(delim: "(", ∂ upright(p) / ∂ u; ∂ upright(p) / ∂ v) = mat(delim: "(", upright(p)_(0) - upright(p)_(2); upright(p)_(1) - upright(p)_(2)) . $]

于是，

#align(center)[$ mat(delim: "(", ∂ upright(p) / ∂ u; ∂ upright(p) / ∂ v) = mat(delim: "(", u_(0) - u_(2), v_(0) - v_(2); u_(1) - u_(2), v_(1) - v_(2))^(-1) mat(delim: "(", upright(p)_(0) - upright(p)_(2); upright(p)_(1) - upright(p)_(2)) . $]

求 2$×$2 矩阵的逆很简单。$(u , v)$ 差值矩阵的逆为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(1, (u_(0) - u_(2)) (v_(1) - v_(2)) - (v_(0) - v_(2)) (u_(1) - u_(2))) mat(delim: "(", v_(1) - v_(2), - (v_(0) - v_(2)); - (u_(1) - u_(2)), u_(0) - u_(2)) . $, text(size: 8.5pt)[( 6.7 )])

这一计算由 \<\<Compute triangle partial derivatives\>\> 片段完成，其中还处理了各种额外的边界情况。

```
<<Compute triangle partial derivatives>>=
<<Compute deltas and matrix determinant for triangle partial derivatives>>
Vector3f dpdu, dpdv;
bool degenerateUV = std::abs(determinant) < 1e-9f;
if (!degenerateUV) {
    <<Compute triangle
partial-differential normal p slash partial-differential u













 and
partial-differential normal p slash partial-differential v













 via matrix inversion>>
}
<<Handle degenerate triangle
left-parenthesis u comma v right-parenthesis














 parameterization or partial derivatives>>
```

三角形的 #raw("uv") 坐标通过索引 #raw("TriangleMesh::uv") 数组求得（如果存在的话）；否则使用默认参数化。我们不会在此列出初始化 #raw("uv") 的片段。

```
<<Compute deltas and matrix determinant for triangle partial derivatives>>=
<<Get triangle texture coordinates in uv array>>
Vector2f duv02 = uv[0] - uv[2], duv12 = uv[1] - uv[2];
Vector3f dp02 = p0 - p2, dp12 = p1 - p2;
Float determinant =
    DifferenceOfProducts(duv02[0], duv12[1], duv02[1], duv12[0]);
```

在通常情况下，$2 × 2$ 矩阵是非退化的，偏导数使用式 (6.7) 计算。

```
<<Compute triangle partial-differential normal p slash partial-differential u and partial-differential normal p slash partial-differential v via matrix inversion>>=
Float invdet = 1 / determinant;
dpdu = DifferenceOfProducts(duv12[1], dp02, duv02[1], dp12) * invdet;
dpdv = DifferenceOfProducts(duv02[0], dp12, duv12[0], dp02) * invdet;
```

然而，还有一些必须处理的罕见额外情况。例如，用户提供的 $(u , v)$ 坐标可能指定了退化的参数化，比如三个顶点处的 $(u , v)$ 都相同。又或者，由于舍入误差，计算出的 #raw("dpdu") 和 #raw("dpdv") 值的叉积可能是退化的。在这些情况下，我们会退而计算至少能给出正确法向量的 #raw("dpdu") 和 #raw("dpdv")。

```
<<Handle degenerate triangle left-parenthesis u comma v right-parenthesis parameterization or partial derivatives>>=
if (degenerateUV || LengthSquared(Cross(dpdu, dpdv)) == 0) {
    Vector3f ng = Cross(p2 - p0, p1 - p0);
    if (LengthSquared(ng) == 0)
        ng = Vector3f(Cross(Vector3<double>(p2 - p0),
                            Vector3<double>(p1 - p0)));
    CoordinateSystem(Normalize(ng), &dpdu, &dpdv);
}
```

为了计算交点以及命中点处的 $(u , v)$ 参数坐标，需要对顶点位置和顶点处的 $(u , v)$ 坐标应用重心插值公式。正如我们将在 6.8.5 节看到的，这样得到的交点比使用 #raw("t") 求值参数化光线方程得到的结果更精确。

```
<<Interpolate left-parenthesis u comma v right-parenthesis parametric coordinates and hit point>>=
Point3f pHit = ti.b0 * p0 + ti.b1 * p1 + ti.b2 * p2;
Point2f uvHit = ti.b0 * uv[0] + ti.b1 * uv[1] + ti.b2 * uv[2];
```

与我们目前见过的其他形状不同，这里无需将 #raw("SurfaceInteraction") 变换到渲染空间，因为逐顶点的几何值已经位于渲染空间中。与圆盘一样，三角形法线的两个偏导数也都是 $(0 , 0 , 0)$，因为它是平的。

```
<<Return SurfaceInteraction for triangle hit>>=
bool flipNormal = mesh->reverseOrientation ^ mesh->transformSwapsHandedness;
<<Compute error bounds pError for triangle intersection>>
SurfaceInteraction isect(Point3fi(pHit, pError), uvHit, wo, dpdu, dpdv,
                         Normal3f(), Normal3f(), time, flipNormal);
<<Set final surface normal and shading geometry for triangle>>
return isect;
```

在返回 #raw("SurfaceInteraction") 之前，还必须处理一些与其表面法线和着色几何相关的最终细节。

```
<<Set final surface normal and shading geometry for triangle>>=
<<Override surface normal in isect for triangle>>
if (mesh->n || mesh->s) {
    <<Initialize Triangle shading geometry>>
}
```

#raw("SurfaceInteraction") 构造函数将几何法线 #raw("n") 初始化为 #raw("dpdu") 与 #raw("dpdv") 的归一化叉积。这对大多数形状都很有效，但对于三角形网格而言，更好的做法是采用不依赖于底层纹理坐标的初始化方式：遇到参数化不佳、无法保持网格朝向的网格是相当常见的，此时几何法线的朝向就会出错。

因此，我们使用边向量 #raw("dp02") 和 #raw("dp12") 的归一化叉积来初始化几何法线，这样得到的法线与之前相同，只是可能存在符号差异，该差异取决于三角形顶点的确切顺序（也称为三角形的 #emph[绕序]）。#footnote[这一计算隐含地假设顶点按逆时针顺序排列。] 3D 建模软件通常会尽量确保网格中三角形具有一致的绕序，这使得这种方法更加稳健。

```
<<Override surface normal in isect for triangle>>=
isect.n = isect.shading.n = Normal3f(Normalize(Cross(dp02, dp12)));
if (mesh->reverseOrientation ^ mesh->transformSwapsHandedness)
    isect.n = isect.shading.n = -isect.n;
```

使用 #raw("Triangle") 时，用户可以在网格顶点处提供法向量和切向量，通过插值得到三角形面上各点处的法线和切线。带插值法线的着色几何可以让原本呈多面体状的三角形网格看起来比其几何形状更平滑。如果提供了着色法线或着色切线，就会用它们来初始化 #raw("SurfaceInteraction") 中的着色几何。

```
<<Initialize Triangle shading geometry>>=
<<Compute shading normal ns for triangle>>
<<Compute shading tangent ss for triangle>>
<<Compute shading bitangent ts for triangle and adjust ss>>
<<Compute
partial-differential bold n Subscript slash partial-differential u













 and
partial-differential bold n Subscript slash partial-differential v













 for triangle shading geometry>>
isect.SetShadingGeometry(ns, ss, ts, dndu, dndv, true);
```

给定交点的重心坐标后，如果存在相应的顶点法线，通过在它们之间插值即可轻松计算出着色法线。

```
<<Compute shading normal ns for triangle>>=
Normal3f ns;
if (mesh->n) {
    ns = ti.b0 * mesh->n[v[0]] + ti.b1 * mesh->n[v[1]] + ti.b2 * mesh->n[v[2]];
    ns = LengthSquared(ns) > 0 ? Normalize(ns) : isect.n;
} else
    ns = isect.n;
```

着色切线的计算方式类似。

```
<<Compute shading tangent ss for triangle>>=
Vector3f ss;
if (mesh->s) {
    ss = ti.b0 * mesh->s[v[0]] + ti.b1 * mesh->s[v[1]] + ti.b2 * mesh->s[v[2]];
    if (LengthSquared(ss) == 0)
        ss = isect.dpdu;
} else
    ss = isect.dpdu;
```

副切线向量 #raw("ts") 由 #raw("ns") 与 #raw("ss") 的叉积求得，得到一个与二者都正交的向量。接下来，用 #raw("ts") 与 #raw("ns") 的叉积覆盖 #raw("ss")；这确保了 #raw("ss") 与 #raw("ts") 的叉积给出 #raw("ns")。这样，如果提供了逐顶点的 $bold(n)$ 和 $bold(s)$ 值，且插值得到的 $bold(n)$ 和 $bold(s)$ 并非完全正交，$bold(n)$ 将被保留，而 $bold(s)$ 会被修改，使得坐标系正交。

```
<<Compute shading bitangent ts for triangle and adjust ss>>=
Vector3f ts = Cross(ns, ss);
if (LengthSquared(ts) > 0)
    ss = Cross(ts, ns);
else
    CoordinateSystem(ns, &ss, &ts);
```

计算着色法线的偏导数 $∂ bold(n) / ∂ u$ 和 $∂ bold(n) / ∂ v$ 的代码与计算 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$ 的代码几乎完全相同，因此在此正文中省略。

=== 6.5.4 采样

均匀面积三角形采样方法基于将给定的随机样本 #raw("u") 映射到在三角形上均匀分布的重心坐标。

```
<<Triangle Public Methods>>+=
pstd::optional<ShapeSample> Sample(Point2f u) const {
    <<Get triangle vertices in p0, p1, and p2>>
    <<Sample point on triangle uniformly by area>>
    <<Compute surface normal for sampled point on triangle>>
    <<Compute
left-parenthesis u comma v right-parenthesis














 for sampled point on triangle>>
    <<Compute error bounds pError for sampled point on triangle>>
    return ShapeSample{Interaction(Point3fi(p, pError), n, uvSample),
                       1 / Area()};
}
```

均匀重心坐标采样通过一个独立的实用函数提供（稍后将介绍），这样更容易在其他地方复用这一功能。

```
<<Sample point on triangle uniformly by area>>=
pstd::array<Float, 3> b = SampleUniformTriangle(u);
Point3f p = b[0] * p0 + b[1] * p1 + b[2] * p2;
```

与 #raw("Triangle::NormalBounds()") 一样，如果存在着色法线，采样点的表面法线也会受到其朝向的影响。

```
<<Compute surface normal for sampled point on triangle>>=
Normal3f n = Normalize(Normal3f(Cross(p1 - p0, p2 - p0)));
if (mesh->n) {
    Normal3f ns(b[0] * mesh->n[v[0]] + b[1] * mesh->n[v[1]] +
                (1 - b[0] - b[1]) * mesh->n[v[2]]);
    n = FaceForward(n, ns);
} else if (mesh->reverseOrientation ^ mesh->transformSwapsHandedness)
    n *= -1;
```

采样点的 $(u , v)$ 坐标同样通过重心插值得到。

```
<<Compute left-parenthesis u comma v right-parenthesis for sampled point on triangle>>=
<<Get triangle texture coordinates in uv array>>
Point2f uvSample = b[0] * uv[0] + b[1] * uv[1] + b[2] * uv[2];
```

由于重心插值是线性的，因此可以证明：如果能找到对某个特定三角形进行均匀采样的重心坐标，那么这些重心坐标也可用于对任意三角形进行均匀采样。为了推导采样算法，我们考虑对单位直角三角形进行均匀采样的情形。给定一个位于 $[0 , 1)^(2)$ 中、希望映射到该三角形上的均匀样本，也可以将这项任务视为寻找一个从单位正方形到单位三角形的保面积映射。

#figure(
  [
#image("/figures/Shapes__pha06f15.svg", width: 72.9pt)
  ],
  caption: [图 6.15：通过关于 $x + y = 1$ 对角线进行反射，可以将单位正方形中的样本映射到单位直角三角形上，但这种做法会使正方形上相距很远的样本映射到三角形上彼此邻近的点。],
  numbering: none,
  gap: 8pt,
)

图 6.15 给出了一种直观的方法：可以将单位正方形折叠到自身上，使位于对角线另一侧、因而落在三角形之外的样本关于对角线反射到三角形内部。虽然这能提供一种有效的采样技术，但它并不理想，因为它会使原本在 $[0 , 1)^(2)$ 中相距很远的样本在三角形上变得彼此接近。（例如，单位正方形中的 $(0.01 , 0.01)$ 和 $(0.99 , 0.99)$ 都会映射到三角形中的同一个点。）其结果是，第 8 章讨论的那些能够生成分布良好的均匀样本的采样技术，在降低误差方面的效果会变差。

一种更好的映射是沿对角线以变化的量平移各点，从而将单位正方形的两条相对边映射到三角形的对角线上。

#align(center)[$ f (xi_(1) , xi_(2)) = (xi_(1) - delta , xi_(2) - delta) , upright("其中") delta = cases(xi_(1) / 2 & xi_(1) < xi_(2), xi_(2) / 2 & "否则" .) $]

该映射的雅可比矩阵行列式为常数，因此它是保面积的，单位正方形中的均匀分布样本映射到三角形后仍然是均匀分布的。（回顾第 2.4.1 节，其中介绍了将样本从一个定义域变换到另一个定义域的数学原理；那里已经说明，如果变换的雅可比行列式为常数，那么该映射保持面积。）

```
<<Sampling Inline Functions>>+=
pstd::array<Float, 3> SampleUniformTriangle(Point2f u) {
    Float b0, b1;
    if (u[0] < u[1]) {
        b0 = u[0] / 2;
        b1 = u[1] - b0;
    } else {
        b1 = u[1] / 2;
        b0 = u[0] - b1;
    }
    return {b0, b1, 1 - b0 - b1};
}
```

通常的归一化约束可根据三角形的表面积给出概率密度函数。

```
<<Triangle Public Methods>>+=
Float PDF(const Interaction &) const { return 1 / Area(); }
```

为了从参考点出发按立体角在球面上采样，我们推导了一种专门的采样方法，只对球面上可能可见的区域进行采样。对于圆柱和圆盘，我们只是按面积进行均匀采样，然后重新缩放概率密度函数，以反映从面积到立体角的测度变化。对于三角形，似乎也可以照此处理（事实上，本书前三个版本都是这样做的），但采用立体角采样方法所付出的额外工作可以带来好得多的结果。

为了理解原因，考虑散射方程（4.14）中反射积分的一种简化形式：

#align(center)[$ integral_(cal(S)^(2)) rho L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) , $]

其中，双向反射分布函数 $f$ 被替换为常数 $rho$，这对应于漫反射表面。如果只考虑来自某个三角形光源的入射辐射亮度，并且该光源发射均匀的漫反射辐射亮度 $L_(upright(e))$，那么可以将该积分改写为

#align(center)[$ rho L_(upright(e)) integral_(cal(S)^(2)) V (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) , $]

其中，$V$ 是一个可见性函数：如果从 $upright(p)$ 沿方向 $omega_(upright(i))$ 发出的光线击中光源，其值为 1；如果光线未击中光源或被其他物体遮挡，其值为 0。如果我们在该三角形相对于参考点所张的立体角内进行均匀采样，就会得到如下估计量

#align(center)[$ frac(rho L_(upright(e)), 1 / A_(upright("solid"))) (V (upright(p) , omega_(upright(i))) abs(cos theta')) $]

其中，$A_(upright("solid"))$ 是所张的立体角。各项常数已被提取出来，只留下括号中两个随 $upright(p)$ 变化的因子。它们是积分估计中唯一的方差来源。

作为替代方案，考虑对该函数进行蒙特卡洛估计，其中点 $upright(p)'$ 是在三角形表面上均匀采样得到的。如果三角形的面积为 $A$，那么概率密度函数为 $p (upright(p)') = 1 / A$。应用标准蒙特卡洛估计量，并定义一个在两个点之间取值的新可见性函数 $V$，可得到

#align(center)[$ frac(rho L_(upright(e)), 1 / A) (V (upright(p) , upright(p)') abs(cos theta') frac(abs(cos theta_(upright(l))), ‖ upright(p)' - upright(p) ‖^(2))) , $]

其中最后一个因子用于计入变量变换，而 $cos theta_(upright(l))$ 是光源表面法线与连接这两个点的向量之间的夹角。该估计量括号内四个因子的取值都取决于 $upright(p)'$ 的选择。

采用面积采样时，$abs(cos theta_(upright(l)))$ 因子会增加一些额外的方差，不过由于它的取值介于 0 和 1 之间，增加的幅度并不大。然而，$1 / ‖ upright(p)' - upright(p) ‖^(2)$ 在三角形表面上的变化可能没有上界，这会导致估计量产生很高的方差，因为用于采样 $upright(p)'$ 的方法完全没有考虑这一因素。三角形越大、参考点离它越近，这种方差就越大。图 6.16 展示了一个立体角采样能够显著降低误差的场景。

#figure(
  [
#image("/figures/Shapes__tri-sample-image.jpg", width: 455.0pt)
  ],
  caption: [图 6.16：立体角三角形采样发挥作用的一个场景。使用均匀面积采样在三角形上采样时，靠近发光体的地面点处误差较高。如果通过在三角形所张的立体角内均匀采样来选取三角形上的点，那么估计量中其余非常数因子都介于 0 和 1 之间，从而显著降低误差。对于这个场景，均方误差（MSE）降低了 $3.86$ 倍。#emph[（龙模型由斯坦福计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

因此，接受参考点的 #raw("Triangle::Sample()") 方法会按立体角采样点。

```
<<Triangle Public Methods>>+=
pstd::optional<ShapeSample> Sample(const ShapeSampleContext &ctx,
                                   Point2f u) const {
    <<Get triangle vertices in p0, p1, and p2>>
    <<Use uniform area sampling for numerically unstable cases>>
    <<Sample spherical triangle from reference point>>
    <<Compute error bounds pError for sampled point on triangle>>
    <<Return ShapeSample for solid angle sampled point on triangle>>
}
```

对于所张立体角很小的三角形，以及几乎覆盖整个半球的三角形，下面这种立体角采样方法可能会遇到浮点精度问题。在这些情况下，该采样方法会退回到均匀面积采样，而这在实践中不会损害结果：对于很小的三角形，其他附加因子在三角形面积上的变化往往不大。#raw("pbrt") 还会在直接光照计算中同时对双向散射分布函数进行采样；对于大三角形，这是一种有效的策略，因此在这种情况下采用均匀面积采样同样合适。

```
<<Use uniform area sampling for numerically unstable cases>>=
Float solidAngle = SolidAngle(ctx.p());
if (solidAngle < MinSphericalSampleArea ||
    solidAngle > MaxSphericalSampleArea) {
    <<Sample shape by area and compute incident direction wi>>
    <<Convert area sampling PDF in ss to solid angle measure>>
    return ss;
}
```

```
<<Triangle Private Members>>+=
static constexpr Float MinSphericalSampleArea = 3e-4;
static constexpr Float MaxSphericalSampleArea = 6.22;
```

#raw("pbrt") 的三角形采样算法还包含了对 $abs(cos theta')$ 因子影响的近似，使得可见性以及该近似中的误差成为仅有的方差来源。对于负责处理这一问题的片段 \<\<Apply warp product sampling for cosine factor at reference point\>\>，我们将在讨论完均匀立体角采样算法之后再作介绍。这里只需指出，它会影响最终采样的概率密度函数；该概率密度函数最终等于三角形均匀立体角采样的概率密度函数与一个修正因子的乘积。

对三角形所张开的立体角进行均匀采样，等价于对其投影到单位球面上所形成的球面三角形进行均匀采样（回顾 3.8.2 节）。球面三角形采样在一个单独的函数中实现，稍后描述，即 #raw("SampleSphericalTriangle()")，它返回采样点的重心坐标。

```
<<Sample spherical triangle from reference point>>=
<<Apply warp product sampling for cosine factor at reference point>>
Float triPDF;
pstd::array<Float, 3> b =
    SampleSphericalTriangle({p0, p1, p2}, ctx.p(), u, &triPDF);
if (triPDF == 0) return {};
pdf *= triPDF;
```

给定重心坐标，计算采样点很简单。利用采样点以及通过复用另一个三角形采样方法中的片段计算出的表面法线，我们就拥有了返回一个 #raw("ShapeSample") 所需的全部信息。

```
<<Return ShapeSample for solid angle sampled point on triangle>>=
Point3f p = b[0] * p0 + b[1] * p1 + b[2] * p2;
<<Compute surface normal for sampled point on triangle>>
<<Compute
left-parenthesis u comma v right-parenthesis














 for sampled point on triangle>>
return ShapeSample{Interaction(Point3fi(p, pError), n, ctx.time, uvSample),
                   pdf};
```

#figure(
  [
#image("/figures/Shapes__pha06f17.svg", width: 300.7pt)
  ],
  caption: [图 6.17：球面三角形的几何设定。给定顶点 $bold(a)$、$bold(b)$ 和 $bold(c)$，各自的对边标记为 $overline(bold(a))$、$overline(bold(b))$ 和 $overline(bold(c))$，内角用希腊字母 $alpha$、$beta$ 和 $gamma$ 标记。],
  numbering: none,
  gap: 8pt,
)

球面三角形采样函数接受三个三角形顶点 #raw("v")、一个参考点 #raw("p") 和一个均匀样本 #raw("u")。若 #raw("pdf") 不为 #raw("nullptr")，则采样点的 PDF 值会通过它可选地返回。图 6.17 展示了该几何设定。

```
<<Sampling Function Definitions>>=
pstd::array<Float, 3> SampleSphericalTriangle(
      const pstd::array<Point3f, 3> &v, Point3f p, Point2f u, Float *pdf) {
    <<Compute vectors a, b, and c to spherical triangle vertices>>
    <<Compute normalized cross products of all direction pairs>>
    <<Find angles
alpha






,
beta






, and
gamma






 at spherical triangle vertices>>
    <<Uniformly sample triangle area
upper A






 to compute
upper A prime








>>
    <<Find
cosine beta prime
















 for point along b for sampled area>>
    <<Sample
c prime








 along the arc between
a






 and
c






>>
    <<Compute sampled spherical triangle direction and return barycentrics>>
}
```

给定参考点后，很容易将各顶点投影到单位球面上，从而得到球面三角形的顶点 $bold(a)$、$bold(b)$ 和 $bold(c)$。

```
<<Compute vectors a, b, and c to spherical triangle vertices>>=
Vector3f a(v[0] - p), b(v[1] - p), c(v[2] - p);
a = Normalize(a);
b = Normalize(b);
c = Normalize(c);
```

由于包含一条边的平面也经过原点，我们可以将从 $bold(a)$ 到 $bold(b)$ 的边的平面法线计算为

#align(center)[$ bold(n)_(upright("ab")) = frac(bold(a) × bold(b), ‖ bold(a) × bold(b) ‖) , $]

其他边同理。如果这些法线中有任何一个是退化的，则该三角形面积为零。

```
<<Compute normalized cross products of all direction pairs>>=
Vector3f n_ab = Cross(a, b), n_bc = Cross(b, c), n_ca = Cross(c, a);
if (LengthSquared(n_ab) == 0 || LengthSquared(n_bc) == 0 ||
    LengthSquared(n_ca) == 0)
    return {};
n_ab = Normalize(n_ab);
n_bc = Normalize(n_bc);
n_ca = Normalize(n_ca);
```

给定这些成对的平面法线，#raw("AngleBetween()") 给出它们之间的夹角。在计算这些角度时，我们可以利用这样一个事实：两个顶点 $bold(b)$ 和 $bold(a)$ 之间边的平面法线，是从 $bold(a)$ 到 $bold(b)$ 的边的平面法线的相反向量。

```
<<Find angles alpha , beta , and gamma at spherical triangle vertices>>=
Float alpha = AngleBetween(n_ab, -n_ca);
Float beta  = AngleBetween(n_bc, -n_ab);
Float gamma = AngleBetween(n_ca, -n_bc);
```

球面三角形采样算法分两个阶段进行。第一步使用第一个样本在 0 与原球面三角形面积 $A$ 之间均匀采样一个面积为 $A'$ 的新三角形：$A' = xi_(0) A$。该三角形的定义方式是：在 $bold(a)$ 与 $bold(c)$ 之间的弧上找到一个新的顶点 $bold(c)'$，使得所得三角形 $bold(a) bold(b) bold(c)'$ 的面积为 $A'$（见图 6.18(a)）。

#figure(
  [
#image("/figures/Shapes__pha06f18.svg", width: 424.2pt)
  ],
  caption: [图 6.18：(a) 在采样出三角形面积之后，采样算法的第一步是找出顶点 $bold(c)'$，使得球面三角形 $bold(a) bold(b) bold(c)'$ 具有该面积。顶点 $bold(a)$ 和 $bold(b)$ 以及边 $overline(bold(c))$ 与原三角形共享。(b) 给定 $bold(c)'$，在 $bold(b)$ 与 $bold(c)'$ 之间的弧上采样出一个方向 $omega$。],
  numbering: none,
  gap: 8pt,
)

第二步，在 $bold(b)$ 与 $bold(c)'$ 之间的弧上采样一个顶点 $omega$，其采样密度在靠近 $bold(b)$ 处相对较低，在靠近 $bold(c)'$ 处较高；其结果是球面三角形内部的点呈均匀分布（图 6.18(b)）。（沿弧需要非均匀密度的原因可以这样理解：考虑当 $bold(c)'$ 从 $bold(a)$ 扫动到 $bold(c)$ 时的弧 $bold(b) bold(c)'$：弧上点的速度随其离 $bold(b)$ 越远而越大，因此沿给定弧的采样点密度必须相应地加以调整。）

我们的实现对前述算法做了一个小改动：它不是先计算三角形的球面面积 $A$，再在 0 与 $A$ 之间均匀采样一个面积，而是先计算其面积加上 $pi$，我们将其记为 $A_(pi)$。这样做可以避免球面三角形面积公式（式 (3.5)）中出现的从内角之和中减去 $pi$ 的操作。对于非常小的三角形（即 $alpha + beta + gamma ≈ pi$ 的情况），减去 $pi$ 会导致浮点精度的显著损失。随后，算法实现的其余部分也调整为基于 $A'_(pi)$ 进行，从而无需执行该减法。

给定 $A_(pi)$，采样得到的“面积加 $pi$”值 $A'_(pi)$ 很容易通过在 $pi$ 与 $A_(pi)$ 之间均匀采样来计算。

返回的 PDF 值此时即可初始化；由于该算法在三角形的立体角内均匀采样，概率密度函数取常数值，即三角形所张立体角（也就是其球面面积）的倒数。（为此，必须减去 $pi$ 的值。）

```
<<Uniformly sample triangle area upper A to compute upper A prime >>=
Float A_pi = alpha + beta + gamma;
Float Ap_pi = Lerp(u[0], Pi, A_pi);
if (pdf) {
    Float A = A_pi - Pi;
    *pdf = (A <= 0) ? 0 : 1 / A;
}
```

此时，我们还需要确定与采样三角形相关的更多数值。顶点 $bold(a)$ 和 $bold(b)$、边 $overline(bold(c))$ 以及角 $alpha$ 都与给定三角形保持不变。采样三角形 $A'_(pi)$ 的“面积加 $pi$”是已知的，但我们还没有顶点 $bold(c)'$、边 $overline(bold(b))'$ 或 $overline(bold(a))'$，以及角 $beta'$ 或 $gamma'$。

为了求出顶点 $bold(c)'$，只需找出弧 $overline(bold(b))'$ 的长度即可。此时用 $cos overline(bold(b))'$ 即可，因为 $0 ≤ overline(bold(b))' < pi$。第一步是应用球面余弦定律之一，得到等式

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ cos beta' = - cos gamma' cos alpha + sin gamma' sin alpha cos overline(bold(b))' . $, text(size: 8.5pt)[( 6.8 )])

虽然我们不知道 $gamma'$，但可以应用 $A'_(pi)$ 的定义，

#align(center)[$ A'_(pi) = alpha + beta' + gamma' , $]

用已知量或 $beta'$ 来表示 $gamma'$：

#align(center)[$ gamma' = A'_(pi) - alpha - beta' . $]

将该等式代入式 (6.8) 并求解 $cos overline(bold(b))'$，得到

#align(center)[$ cos overline(bold(b))' = frac(cos beta' + cos (A'_(pi) - alpha - beta') cos alpha, sin (A'_(pi) - alpha - beta') sin alpha) . $]

为了简化记号，定义 $phi.alt = A'_(pi) - alpha$，我们有

#align(center)[$ cos overline(bold(b))' = frac(cos beta' + cos (phi.alt - beta') cos alpha, sin (phi.alt - beta') sin alpha) . $]

然后利用余弦和正弦的和角恒等式得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ cos overline(bold(b))' = frac(cos beta' + (cos phi.alt cos beta' + sin phi.alt sin beta') cos alpha, (sin phi.alt cos beta' - cos phi.alt sin beta') sin alpha) . $, text(size: 8.5pt)[( 6.9 )])

右端仅剩的未知量是 $beta'$ 的正弦和余弦。

为了求出 $sin beta'$ 和 $cos beta'$，我们可以使用另一个球面余弦定律，得到等式

#align(center)[$ cos gamma' = - cos beta' cos alpha + sin beta' sin alpha cos overline(bold(c)) . $]

可以用类似的方式将其化简，得到方程

#align(center)[$ 0 = (cos phi.alt + cos alpha) cos beta' + (sin phi.alt - sin alpha cos overline(bold(c))) sin beta' . $]

括号中的项都是已知的。我们将它们记为 $k_(1) = cos phi.alt + cos alpha$ 和 $k_(2) = sin phi.alt - sin alpha cos overline(bold(c))$。于是很容易看出，方程

#align(center)[$ 0 = k_(1) cos beta' + k_(2) sin beta' $]

的解为

#align(center)[$ cos beta' = frac(± k_(2), sqrt(k_(1)^(2) + k_(2)^(2))) "且" sin beta' = frac(∓ k_(1), sqrt(k_(1)^(2) + k_(2)^(2))) . $]

将这些代入式 (6.9)，取余弦为正的解并化简，得到

#align(center)[$ cos overline(bold(b))' = frac(k_(2) + (k_(2) cos phi.alt - k_(1) sin phi.alt) cos alpha, (k_(2) sin phi.alt + k_(1) cos phi.alt) sin alpha) , $]

至此，右端最终只包含已知量。

计算该余弦的代码直接由这个解得出。其中，我们还应用了三角恒等式，用其他正弦和余弦来计算 $sin phi.alt$ 和 $cos phi.alt$。

```
<<Find cosine beta prime for point along b for sampled area>>=
Float cosAlpha = std::cos(alpha), sinAlpha = std::sin(alpha);
Float sinPhi = std::sin(Ap_pi) * cosAlpha - std::cos(Ap_pi) * sinAlpha;
Float cosPhi = std::cos(Ap_pi) * cosAlpha + std::sin(Ap_pi) * sinAlpha;
Float k1 = cosPhi + cosAlpha;
Float k2 = sinPhi - sinAlpha * Dot(a, b) /* cos c */;
Float cosBp =
    (k2 + (DifferenceOfProducts(k2, cosPhi, k1, sinPhi)) * cosAlpha) /
    ((SumOfProducts(k2, sinPhi, k1, cosPhi)) * sinAlpha);
cosBp = Clamp(cosBp, -1, 1);
```

两点 $bold(a)$ 与 $bold(c)$ 之间的大圆弧可以用 $cos theta bold(a) + sin theta bold(c)_(⊤)$ 来参数化，其中 $bold(c)_(⊤)$ 是 $bold(c)$ 相对于 $bold(a)$ 的归一化垂直分量。该向量由前面介绍的 #raw("GramSchmidt()") 函数给出，这使得 $bold(c)'$ 的计算非常直接。此时，由于我们知道 $sin overline(bold(b))'$ 必为非负，因此可以用 $cos overline(bold(b))'$ 结合勾股恒等式求出它。

```
<<Sample c prime along the arc between a and c >>=
Float sinBp = SafeSqrt(1 - Sqr(cosBp));
Vector3f cp = cosBp * a + sinBp * Normalize(GramSchmidt(c, a));
```

为了使采样点在球面三角形内均匀分布，可以证明：如果从 $bold(b)$ 到 $bold(c)'$ 的边采用与从 $bold(a)$ 到 $bold(c)$ 的边相同的方式用 $theta$ 进行参数化，那么 $cos theta$ 应按如下方式采样

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ cos theta = 1 - xi_(1) (1 - (bold(c)' ⋅ bold(b))) . $, text(size: 8.5pt)[( 6.10 )])

（“延伸阅读”一节给出了相关细节的出处。）

这样，我们就可以计算最终的采样方向 $omega$。剩下的步骤是计算该采样方向的重心坐标。

```
<<Compute sampled spherical triangle direction and return barycentrics>>=
Float cosTheta = 1 - u[1] * (1 - Dot(cp, b));
Float sinTheta = SafeSqrt(1 - Sqr(cosTheta));
Vector3f w = cosTheta * b + sinTheta * Normalize(GramSchmidt(cp, b));
<<Find barycentric coordinates for sampled direction w>>
<<Return clamped barycentrics for sampled direction>>
```

平面三角形中对应点的重心坐标，可以通过光线—三角形求交算法中的一部分来求得；该算法会在求交过程中计算重心坐标（Möller 和 Trumbore，1997）。它首先令光线的参数形式等于三角形顶点的重心插值 $upright(v)_(i)$，

#align(center)[$ upright(o) + t bold(d) = (1 - b_(0) - b_(1)) upright(v)_(0) + b_(1) upright(v)_(1) + b_(2) upright(v)_(2) , $]

将其表示为矩阵方程，然后求解所得线性方程组以得到重心坐标。下面的代码片段实现了这一解法，其中还给出了提取多个公共子表达式后的结果。

```
<<Find barycentric coordinates for sampled direction w>>=
Vector3f e1 = v[1] - v[0], e2 = v[2] - v[0];
Vector3f s1 = Cross(w, e2);
Float divisor = Dot(s1, e1);
Float invDivisor = 1 / divisor;
Vector3f s = p - v[0];
Float b1 = Dot(s, s1) * invDivisor;
Float b2 = Dot(w, Cross(s, e1)) * invDivisor;
```

对于非常小或非常大的三角形，计算出的重心坐标可能无效。这种情况很少发生，但为了加以防范，返回前会将它们钳制在三角形范围内。

```
<<Return clamped barycentrics for sampled direction>>=
b1 = Clamp(b1, 0, 1);
b2 = Clamp(b2, 0, 1);
if (b1 + b2 > 1) {
    b1 /= b1 + b2;
    b2 /= b1 + b2;
}
return {Float(1 - b1 - b2), Float(b1), Float(b2)};
```

如前所述，均匀立体角采样没有考虑参考点处的入射余弦因子。事实上，目前尚无已知的解析方法能够做到这一点。不过，可以对均匀样本 #raw("u") 应用一个扭曲函数，从而近似考虑该因子。

为了理解这一思路，首先注意，$cos theta$ 在球面三角形上是平滑变化的。由于我们刚刚定义的球面三角形采样算法在样本值与三角形中的点之间保持了连续关系，因此，如果考虑通过该算法的逆映射将 $cos theta$ 函数映射回 $[0 , 1]^(2)$ 采样域后得到的图像，那么 $cos theta$ 函数在该域中同样是平滑变化的。（见图 6.19。）

#figure(
  [
#image("/figures/Shapes__pha06f19.svg", width: 327.0pt)
  ],
  caption: [图 6.19：(a) $cos theta$ 因子在球面三角形的面积上平滑变化。(b) 由于该采样算法不会引入不连续性或过度畸变，将它映射回 $[0 , 1]^(2)$ 采样域后，它在该域中同样平滑变化。],
  numbering: none,
  gap: 8pt,
)

通过简单应用链式法则可以证明，对均匀样本点 $[0 , 1]^(2)$ 进行适当变换即可考虑 $cos theta$ 因子。具体而言，如果变换后的点在 $[0 , 1]^(2)$ 中服从 $cos theta$ 的分布，并随后用于球面三角形采样算法，那么球面上方向的分布就会包含 $cos theta$ 因子。

真实的函数没有方便的解析形式，但由于它平滑变化，这里将用双线性函数来近似它。$[0 , 1]^(2)$ 采样域的每个角点都映射到球面三角形的三个顶点之一，因此，我们根据在相应三角形顶点处计算出的 $cos theta$ 因子来设置双线性函数在各角点处的值。

随后在三角形中采样一个点时，先用初始均匀样本对双线性分布进行采样，再将所得的非均匀点（位于 $[0 , 1]^(2)$ 中）用于三角形采样算法。（见图 6.20。）

#figure(
  [
#image("/figures/Shapes__pha06f20.svg", width: 426.1pt)
  ],
  caption: [图 6.20：如果先将 (a) 中的均匀样本点扭曲为 (b) 中近似服从 $[0 , 1]^(2)$ 内入射余弦因子分布的点，再将其用于球面三角形采样算法，那么 (c) 中最终落在三角形内的点将近似服从余弦分布。],
  numbering: none,
  gap: 8pt,
)

应用第 2.4.1 节介绍的在不同分布之间进行变换的原理，可以得出这种样本的总体 PDF 等于双线性样本的 PDF 与球面三角形样本的 PDF 的乘积。

该技术仅用于表面上的参考点。对于散射介质中的点，表面法线 #raw("ShapeSampleContext::ns") 会退化，因此不进行样本扭曲。

```
<<Apply warp product sampling for cosine factor at reference point>>=
Float pdf = 1;
if (ctx.ns != Normal3f(0, 0, 0)) {
    <<Compute
cosine theta












-based weights w at sample domain corners>>
    u = SampleBilinear(u, w);
    pdf = BilinearPDF(u, w);
}
```

对于球面三角形采样算法，顶点 #raw("v0") 对应样本 $(0 , 1)$，#raw("v1") 对应 $(0 , 0)$ 和 $(1 , 0)$（以及二者之间的线段），而 #raw("v2") 对应 $(1 , 1)$。因此，$[0 , 1]^(2)$ 域各角点处的采样权重，是使用指向相应顶点的方向的余弦计算得到的。

```
<<Compute cosine theta -based weights w at sample domain corners>>=
Point3f rp = ctx.p();
Vector3f wi[3] = {Normalize(p0 - rp), Normalize(p1 - rp),
                  Normalize(p2 - rp)};
pstd::array<Float, 4> w =
    pstd::array<Float, 4>{std::max<Float>(0.01, AbsDot(ctx.ns, wi[1])),
                          std::max<Float>(0.01, AbsDot(ctx.ns, wi[1])),
                          std::max<Float>(0.01, AbsDot(ctx.ns, wi[0])),
                          std::max<Float>(0.01, AbsDot(ctx.ns, wi[2]))};
```

幸好，相应的 #raw("PDF()") 方法比采样例程简单得多。

```
<<Triangle Public Methods>>+=
Float PDF(const ShapeSampleContext &ctx, Vector3f wi) const {
    Float solidAngle = SolidAngle(ctx.p());
    <<Return PDF based on uniform area sampling for challenging triangles>>
    Float pdf = 1 / solidAngle;
    <<Adjust PDF for warp product sampling of triangle
cosine theta












 factor>>
    return pdf;
}
```

重要的是，#raw("PDF()") 方法必须与 #raw("Sample()") 方法在选择用于采样三角形的技术时做出完全相同的决定。因此，该方法首先执行相同的极小和极大三角形检查，以确定是否应退回到基于均匀面积采样返回 PDF。

```
<<Return PDF based on uniform area sampling for challenging triangles>>=
if (solidAngle < MinSphericalSampleArea ||
    solidAngle > MaxSphericalSampleArea) {
    <<Intersect sample ray with shape geometry>>
    <<Compute PDF in solid angle measure from shape intersection point>>
    return pdf;
}
```

如果 #raw("Sample()") 会扭曲初始均匀随机样本以考虑入射 $cos theta$ 因子，那么这里返回的 PDF 就必须纳入相应的变量变换因子。为此，我们需要能够对球面三角形采样算法求逆，以确定样本值 #raw("u")；该样本值会采样三角形上的一个点，并在参考点处产生入射方向 #raw("wi")。#raw("InvertSphericalTriangleSample()") 函数执行这一计算。

```
<<Adjust PDF for warp product sampling of triangle cosine theta factor>>=
if (ctx.ns != Normal3f(0, 0, 0)) {
    <<Get triangle vertices in p0, p1, and p2>>
Point2f u = InvertSphericalTriangleSample({p0, p1, p2}, ctx.p(), wi);
    <<Compute
cosine theta












-based weights w at sample domain corners>>
    pdf *= BilinearPDF(u, w);
}
```

给出采样方向 $omega$ 的一对样本值，可以通过对各个采样操作分别求逆来得到。执行该计算的函数首先复用几个代码片段，以计算球面三角形三个顶点处的角度。

```
<<Sampling Function Definitions>>+=
Point2f InvertSphericalTriangleSample(const pstd::array<Point3f, 3> &v,
                                      Point3f p, Vector3f w) {
    <<Compute vectors a, b, and c to spherical triangle vertices>>
    <<Compute normalized cross products of all direction pairs>>
    <<Find angles
alpha






,
beta






, and
gamma






 at spherical triangle vertices>>
    <<Find vertex
bold c prime








 along
bold a bold c








 arc for
omega Subscript






>>
    <<Invert uniform area sampling to find u0>>
    <<Invert arc sampling to find u1 and return result>>
}
```

接下来，它求出位于 $bold(a)$ 与 $bold(c)$ 之间弧上的顶点 $bold(c)'$，该顶点定义了对 $omega$ 进行采样时本应采样到的子三角形。这个顶点可以通过计算由 $bold(b)$ 和 $omega$ 定义的大圆与由 $bold(a)$ 和 $bold(c)$ 定义的大圆的交点来求得；见图 6.21。

#figure(
  [
#image("/figures/Shapes__pha06f21.svg", width: 304.8pt)
  ],
  caption: [图 6.21：给定球面三角形 $bold(a) bold(b) bold(c)$ 和位于其内部的方向 $omega$，从 $bold(a)$ 到 $bold(c)$ 的边上的顶点 $bold(c)'$，可以通过经过 $bold(b)$ 和 $omega$ 的大圆与经过 $bold(a)$ 和 $bold(c)$ 的大圆的交点求得。],
  numbering: none,
  gap: 8pt,
)

回顾第 3.8.2 节，球面上经过两点的大圆由球面与一个平面的交线给出，而该平面经过原点和这两个点。因此，我们可以求出两个相应平面的交线，它是一条直线。在三维空间中，两个平面法线的叉积给出了这条直线的方向。该直线与球面相交于两点，因此需要选择其中位于 $bold(a)$ 和 $bold(c)$ 之间的那个点。

```
<<Find vertex bold c prime along bold a bold c arc for omega Subscript >>=
Vector3f cp = Normalize(Cross(Cross(b, w), Cross(c, a)));
if (Dot(cp, a + c) < 0)
    cp = -cp;
```

给定 $bold(c)'$ 后，很容易计算三角形 $bold(a) bold(b) bold(c)'$ 的面积；该面积与原三角形面积之比给出了第一个样本值 #raw("u0")。不过，需要注意 $bold(a)$ 和 $bold(c)'$ 几乎重合的情况；此时，角度 $gamma'$ 的计算可能产生较大误差，有时甚至会使子三角形 $bold(a) bold(b) bold(c)'$ 看起来比原三角形 $bold(a) bold(b) bold(c)$ 的面积还大。这种情况可通过点积测试捕获。

```
<<Invert uniform area sampling to find u0>>=
Float u0;
if (Dot(a, cp) > 0.99999847691f /* 0.1 degrees */)
    u0 = 0;
else {
    <<Compute area
upper A prime








 of subtriangle>>
    <<Compute sample u0 that gives the area
upper A prime








>>
}
```

否则，子三角形 $A'$ 的面积使用 Girard 定理计算。

```
<<Compute area upper A prime of subtriangle>>=
Vector3f n_cpb = Cross(cp, b), n_acp = Cross(a, cp);
if (LengthSquared(n_cpb) == 0 || LengthSquared(n_acp) == 0)
    return Point2f(0.5, 0.5);
n_cpb = Normalize(n_cpb);
n_acp = Normalize(n_acp);
Float Ap =
    alpha + AngleBetween(n_ab, n_cpb) + AngleBetween(n_acp, -n_cpb) - Pi;
```

有了这两个面积，就很容易得到第一个样本值。

```
<<Compute sample u0 that gives the area upper A prime >>=
Float A = alpha + beta + gamma - Pi;
u0 = Ap / A;
```

沿经过 $bold(b)$ 和 $bold(c)'$ 的弧选择 $omega$ 的采样方法，即式（6.10），也很容易求逆。

```
<<Invert arc sampling to find u1 and return result>>=
Float u1 = (1 - Dot(w, b)) / (1 - Dot(cp, b));
return Point2f(Clamp(u0, 0, 1), Clamp(u1, 0, 1));
```

== 6.6 双线性面片

定义一个由四个顶点构成的形状是很有用的。一种选择是平面四边形，但更好的做法是不要求四个顶点全部共面，因为这样限制更少。这样的形状就是双线性面片，它是一个由四个顶点 $upright(p)_(0 , 0)$、$upright(p)_(1 , 0)$、$upright(p)_(0 , 1)$ 和 $upright(p)_(1 , 1)$ 定义的参数曲面。每个顶点给出了参数 $(u , v)$ 域 $[0 , 1]^(2)$ 中一个角点对应的位置，曲面上的点则通过双线性插值定义：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f (u , v) = (1 - u) (1 - v) upright(p)_(0 , 0) + u (1 - v) upright(p)_(1 , 0) + (1 - u) v upright(p)_(0 , 1) + u v upright(p)_(1 , 1) . $, text(size: 8.5pt)[( 6.11 )])

双线性面片是一种#emph[双重直纹曲面]：过其上每一点都有两条直线。（这一点可以这样看出：考虑曲面上的一个参数点 $(u , v)$，然后固定 $u$ 和 $v$ 中的任意一个并考察所得的函数：它是线性的。）

双线性面片不仅可以表示平面四边形，还能表示简单的曲面。它是将高阶参数曲面转换为更简单、可直接进行光线求交的形状的一种有用目标。图 6.22 展示了两个双线性面片。

#figure(
  [
#image("/figures/Shapes__blps.jpg", width: 455.0pt)
  ],
  caption: [图 6.22：两个双线性面片。双线性面片由四个不一定共面的顶点定义。它能够表示多种简单的曲面。],
  numbering: none,
  gap: 8pt,
)

#raw("pbrt") 之所以允许指定双线性面片网格，其原因与允许指定三角形网格相同：让位置和表面法线等逐顶点属性可以被多个面片共享，并让网格级别的属性只需存储一次。为此，#raw("BilinearPatchMesh") 扮演着与 #raw("TriangleMesh") 等价的角色。

```
<<BilinearPatchMesh Definition>>=
class BilinearPatchMesh {
  public:
    <<BilinearPatchMesh Public Methods>>
    <<BilinearPatchMesh Public Members>>
};
```

我们将跳过 #raw("BilinearPatchMesh") 构造函数，因为它与 #raw("TriangleMesh") 的构造函数类似：将位置和法线变换到渲染空间，并使用 #raw("BufferCache") 来避免在内存中存储冗余的缓冲区。

```
<<BilinearPatchMesh Public Members>>=
bool reverseOrientation, transformSwapsHandedness;
int nPatches, nVertices;
const int *vertexIndices = nullptr;
const Point3f *p = nullptr;
const Normal3f *n = nullptr;
const Point2f *uv = nullptr;
```

#raw("BilinearPatch") 类实现了 #raw("Shape") 接口，表示双线性面片网格中的一个面片。

```
<<BilinearPatch Definition>>=
class BilinearPatch {
  public:
    <<BilinearPatch Public Methods>>
  private:
    <<BilinearPatch Private Methods>>
    <<BilinearPatch Private Members>>
};
```

```
<<BilinearPatch Method Definitions>>=
BilinearPatch::BilinearPatch(const BilinearPatchMesh *mesh, int meshIndex,
                             int blpIndex)
    : meshIndex(meshIndex), blpIndex(blpIndex) {
    <<Store area of bilinear patch in area>>
}
```

与三角形类似，每个 #raw("BilinearPatch") 都存储了它所属网格的索引，以及它自身在该网格的面片中的索引。

```
<<BilinearPatch Private Members>>=
int meshIndex, blpIndex;
```

#raw("GetMesh()") 方法使得 #raw("BilinearPatch") 可以方便地获取指向其关联网格的指针。

```
<<BilinearPatch Private Methods>>=
const BilinearPatchMesh *GetMesh() const {
    return (*allMeshes)[meshIndex];
}
```

使用 #raw("vector") 来存储网格会带来一个微妙的问题。#raw("pbrt") 在附录 C 中的场景初始化代码会尽力并行化其工作，其中包括并行读取从磁盘编码网格的二进制文件。这里使用互斥锁来保护向该向量添加网格的操作，但随着向量的增长，它会被周期性地重新分配以腾出更多空间。其后果是 #raw("BilinearPatch") 构造函数绝不能调用 #raw("GetMesh()") 方法来获取它的 #raw("BilinearPatchMesh *")，因为 #raw("GetMesh()") 在没有互斥保护的情况下访问 #raw("allMeshes")。因此，网格在上面的代码中是作为参数传递给构造函数的。

```
<<BilinearPatch Private Members>>+=
static pstd::vector<const BilinearPatchMesh *> *allMeshes;
```

定义在 $[0 , 1]^(2)$ 上的参数曲面的面积由如下积分给出：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral_(0)^(1) integral_(0)^(1) ‖ frac(∂ upright(p), ∂ u) × frac(∂ upright(p), ∂ v) ‖ upright(d) u upright(d) v . $, text(size: 8.5pt)[( 6.12 )])

双线性面片的偏导数很容易推导，它们是：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, frac(∂ upright(p), ∂ u), = (1 - v) (upright(p)_(1 , 0) - upright(p)_(0 , 0)) + v (upright(p)_(1 , 1) - upright(p)_(0 , 1)); frac(∂ upright(p), ∂ v), = (1 - u) (upright(p)_(0 , 1) - upright(p)_(0 , 0)) + u (upright(p)_(1 , 1) - upright(p)_(1 , 0)) .) $, text(size: 8.5pt)[( 6.13 )])

然而，一般来说无法用这些偏导数以闭式解求出式 (6.12) 中的面积积分。因此，#raw("BilinearPatch") 构造函数将面片的表面积缓存到一个成员变量中，必要时使用数值积分来计算其值。

由于双线性面片常被用来表示矩形，构造函数会检查这种情况，并在适当时用矩形边长的乘积来计算面积。在一般情况下，代码片段 \<\<Compute approximate area of bilinear patch\>\> 使用在 $3 × 3$ 个点处求值的黎曼和来近似式 (6.12)。我们在此不包含该代码片段。

```
<<Store area of bilinear patch in area>>=
<<Get bilinear patch vertices in p00, p01, p10, and p11>>
if (IsRectangle(mesh))
    area = Distance(p00, p01) * Distance(p00, p10);
else {
    <<Compute approximate area of bilinear patch>>
}
```

```
<<BilinearPatch Private Members>>+=
Float area;
```

这个片段将面片的四个顶点加载到局部变量中，在后面的许多方法中都会被复用。

```
<<Get bilinear patch vertices in p00, p01, p10, and p11>>=
const int *v = &mesh->vertexIndices[4 * blpIndex];
Point3f p00 = mesh->p[v[0]], p10 = mesh->p[v[1]];
Point3f p01 = mesh->p[v[2]], p11 = mesh->p[v[3]];
```

除了表面积计算之外，还有许多情况下，如果 #raw("BilinearPatch") 是矩形，使用专门的算法会很有用。因此，这一检查被封装在 #raw("IsRectangle()") 方法中。

它首先检测是否有任意两个相邻顶点重合，在这种情况下该面片肯定不是矩形。这一检查必须首先执行，否则后续的检查在这种情况下会尝试执行诸如归一化退化向量之类的无效操作。

```
<<BilinearPatch Private Methods>>+=
bool IsRectangle(const BilinearPatchMesh *mesh) const {
    <<Get bilinear patch vertices in p00, p01, p10, and p11>>
    if (p00 == p01 || p01 == p11 || p11 == p10 || p10 == p00)
        return false;
    <<Check if bilinear patch vertices are coplanar>>
    <<Check if planar vertices form a rectangle>>
}
```

如果四个顶点不共面，那么它们不构成矩形。我们可以通过计算其中三个顶点所构成平面的法线，然后检验从这三个顶点之一指向第四个顶点的向量是否不（近似）垂直于该平面法线来检测这种情况。

```
<<Check if bilinear patch vertices are coplanar>>=
Normal3f n(Normalize(Cross(p10 - p00, p01 - p00)));
if (AbsDot(Normalize(p11 - p00), n) > 1e-5f)
    return false;
```

四个共面顶点如果到它们位置平均值的距离都相同，就构成一个矩形。这里的实现计算平方距离以省去开方运算，然后相对于第一个平方距离检验相对误差。由于该检验基于相对误差，它对面片的绝对尺寸不敏感；对所有顶点位置进行缩放不会影响结果。

```
<<Check if planar vertices form a rectangle>>=
Point3f pCenter = (p00 + p01 + p10 + p11) / 4;
Float d2[4] = {
    DistanceSquared(p00, pCenter), DistanceSquared(p01, pCenter),
    DistanceSquared(p10, pCenter), DistanceSquared(p11, pCenter) };
for (int i = 1; i < 4; ++i)
    if (std::abs(d2[i] - d2[0]) / d2[0] > 1e-4f)
        return false;
return true;
```

有了缓存的面积，#raw("Area()") 方法的实现就非常简单了。

```
<<BilinearPatch Public Methods>>=
Float Area() const { return area; }
```

双线性面片的包围范围由包围其四个角点顶点的包围盒给出。与 #raw("Triangle") 一样，网格顶点已经位于渲染空间中，因此这里无需再做进一步的变换。

```
<<BilinearPatch Method Definitions>>+=
Bounds3f BilinearPatch::Bounds() const {
    const BilinearPatchMesh *mesh = GetMesh();
    <<Get bilinear patch vertices in p00, p01, p10, and p11>>
    return Union(Bounds3f(p00, p01), Bounds3f(p10, p11));
}
```

平面面片只有一个表面法线，而非平面面片的表面法线在其表面上会有所变化。

```
<<BilinearPatch Method Definitions>>+=
DirectionCone BilinearPatch::NormalBounds() const {
    const BilinearPatchMesh *mesh = GetMesh();
    <<Get bilinear patch vertices in p00, p01, p10, and p11>>
    <<If patch is a triangle, return bounds for single surface normal>>
    <<Compute bilinear patch normal n00 at
left-parenthesis 0 comma 0 right-parenthesis













>>
    <<Compute bilinear patch normals n10, n01, and n11>>
    <<Compute average normal and return normal bounds for patch>>
}
```

如果双线性面片实际上是一个三角形，代码片段 \<\<If patch is a triangle, return bounds for single surface normal\>\> 会计算其表面法线并返回相应的 #raw("DirectionCone")。这个简单直接的片段在此不包含。

否则，将计算面片四个角点处的法线。下面的片段计算 $(0 , 0)$ 参数位置处的法线。在角点处求偏导数特别容易：它们就是与 $u$ 和 $v$ 中相邻顶点之间的差值。不过，法线的朝向需要多加小心。与三角形网格一样，如果指定了逐顶点着色法线，则由它们决定几何法线位于曲面的哪一侧；否则，可能需要翻转法线，这取决于用户指定的朝向以及从渲染空间到对象空间变换的手性。

```
<<Compute bilinear patch normal n00 at left-parenthesis 0 comma 0 right-parenthesis >>=
Vector3f n00 = Normalize(Cross(p10 - p00, p01 - p00));
if (mesh->n)
    n00 = FaceForward(n00, mesh->n[v[0]]);
else if (mesh->reverseOrientation ^ mesh->transformSwapsHandedness)
    n00 = -n00;
```

另外三个顶点处的法线以等价的方式计算，因此处理其余部分的片段在此不包含。

法线的包围锥通过求它们的平均值，然后找出它们中任何一个与平均值所成最大角度的余弦来得到。虽然这不一定给出最优的包围，但在实践中通常效果良好。（关于这一主题的更多信息，请参见第 3 章的“延伸阅读”部分。）

```
<<Compute average normal and return normal bounds for patch>>=
Vector3f n = Normalize(n00 + n10 + n01 + n11);
Float cosTheta = std::min({Dot(n, n00), Dot(n, n01),
                           Dot(n, n10), Dot(n, n11)});
return DirectionCone(n, Clamp(cosTheta, -1, 1));
```

=== 6.6.1 求交测试

与三角形不同（但与球体和圆柱体相同），一条光线可能与双线性面片相交两次，此时返回两者中较近的那个交点。一个例子如图 6.23 所示。

#figure(
  [
#image("/figures/Shapes__pha06f23.svg", width: 162.2pt)
  ],
  caption: [图 6.23：光线与双线性面片的求交。光线可能与双线性面片相交一次或两次。],
  numbering: none,
  gap: 8pt,
)

与三角形一样，最好提供一个独立的光线–双线性面片求交测试函数，而不是仅通过 #raw("BilinearPatch") 对象的实例来提供这一功能。这里的算法并非先计算沿光线的 $t$ 值，再为找到的交点求取 $(u , v)$ 坐标，而是先确定所有交点的参数化 $u$ 坐标。只有在 $[0 , 1]$ 内找到交点时，才会计算相应的 $v$ 和 $t$ 值，以获得完整的交点信息。

```
<<Bilinear Patch Inline Functions>>=
pstd::optional<BilinearIntersection>
IntersectBilinearPatch(const Ray &ray, Float tMax, Point3f p00, Point3f p10,
                       Point3f p01, Point3f p11) {
    <<Find quadratic coefficients for distance from ray to
u






 iso-lines>>
    <<Solve quadratic for bilinear patch
u






 intersection>>
    <<Find epsilon eps to ensure that candidate
t






 is greater than zero>>
    <<Compute
v






 and
t






 for the first
u






 intersection>>
    <<Compute
v






 and
t






 for the second
u






 intersection>>
    <<Check intersection
t






 against tMax and possibly return intersection>>
}
```

回到双线性曲面的定义，即式 (6.11)，可以看到，如果固定 $u$ 或 $v$ 中的一个，剩下的就是一个定义直线的方程。例如，固定 $u$ 时，有

#align(center)[$ f_(u) (v) = (1 - v) upright(p)_(u , 0) + v upright(p)_(u , 1) , $]

其中

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, upright(p)_(u , 0), = (1 - u) upright(p)_(0 , 0) + u upright(p)_(1 , 0); upright(p)_(u , 1), = (1 - u) upright(p)_(0 , 1) + u upright(p)_(1 , 1) .) $, text(size: 8.5pt)[( 6.14 )])

（参见图 6.24。）

#figure(
  [
#image("/figures/Shapes__pha06f24.svg", width: 144.1pt)
  ],
  caption: [图 6.24：固定双线性面片的 $u$ 参数，即可得到位于该面片两条相对边之间的一个线性函数。],
  numbering: none,
  gap: 8pt,
)

求交测试的第一步是考虑由面片顶点定义的所有此类直线。对于任意交点，从射线上一点到这些直线之一上一点的最小距离必为零。因此，我们首先尝试找出能使某条直线与射线上一点之间的距离为零的 $u$ 值。

给定两条无限延伸且不平行的直线，其中一条由两点 $upright(p)_(upright(a))$ 和 $upright(p)_(upright(b))$ 定义，另一条由 $upright(p)_(upright(c))$ 和 $upright(p)_(upright(d))$ 定义，可以通过确定一对分别包含其中一条直线的平行平面，再求这两个平面之间的距离，来得到两条直线之间的最小距离。（参见图 6.25。）

#figure(
  [
#image("/figures/Shapes__pha06f25.svg", width: 169.2pt)
  ],
  caption: [图 6.25：两条直线之间的最小距离可以通过找出分别包含这两条直线的两个平行平面，再计算这两个平面之间的距离来求得。],
  numbering: none,
  gap: 8pt,
)

为了求出这些平面方程的系数，我们先计算叉积 $(upright(p)_(upright(b)) - upright(p)_(upright(a))) × (upright(p)_(upright(d)) - upright(p)_(upright(c)))$。所得向量同时垂直于两条直线，并给出平面方程 $a x + b y + c z + d = 0$ 的前三个系数。随后，将相应直线上的一点代入平面方程并求解 $d$，即可求出每个直线所在平面的 $d_(upright("ab"))$ 和 $d_(upright("cd"))$ 系数。由于这两个平面相互平行，它们之间的距离为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(abs(d_(upright("ab")) - d_(upright("cd"))), sqrt(a^(2) + b^(2) + c^(2))) . $, text(size: 8.5pt)[( 6.15 )])

在光线–双线性面片求交中，一条直线对应于光线，另一条对应于由 $f_(u)$ 给出的直线族中的一条直线。

给定一条光线和双线性面片的各个顶点，我们有光线原点 $upright(p)_(upright(a)) = upright(o)$，而 $upright(p)_(upright(b))$ 可以设为光线上由 $upright(p)_(upright(b)) = upright(o) + bold(d)$ 表示的点。随后，$upright(p)_(upright(c))$ 和 $upright(p)_(upright(d))$ 可分别设为式 (6.14) 中的 $upright(p)_(upright(c)) = upright(p)_(u , 0)$ 和 $upright(p)_(upright(d)) = upright(p)_(u , 1)$。通过叉积求出平面系数、算出各个 $d$ 值并加以化简后，可以发现 $d_(upright("ray")) - d_(upright(u))$ 是关于 $u$ 的二次方程。它确实是二次方程这一点令人放心，因为一条光线与双线性面片最多可以相交两次。

由于我们只关心距离函数的零点，因此可以忽略式 (6.15) 的分母。令差值 $d_(upright("ray")) - d_(upright(u))$ 等于 0，合并同类项并化简后，最终得到如下用于计算二次方程系数的代码。#footnote[注意，这些是方程 $a u^(2) + b u + c = 0$ 的系数，而不是平面的 $a$、$b$ 和 $c$ 系数。]

```
<<Find quadratic coefficients for distance from ray to u iso-lines>>=
Float a = Dot(Cross(p10 - p00, p01 - p11), ray.d);
Float c = Dot(Cross(p00 - ray.o, ray.d), p01 - p00);
Float b = Dot(Cross(p10 - ray.o, ray.d), p11 - p10) - (a + c);
```

光线与面片相交时的 $u$ 值由相应二次方程的解给出。如果没有实数解，则不存在交点，函数随即返回。

```
<<Solve quadratic for bilinear patch u intersection>>=
Float u1, u2;
if (!Quadratic(a, b, c, &u1, &u2))
    return {};
```

接下来依次处理两个 $u$ 值。第一步是检查每个值是否位于 0 和 1 之间。如果不在，则它不代表面片参数域内的有效交点；否则，计算交点的 $v$ 和 $t$ 值。

```
<<Compute v and t for the first u intersection>>=
Float t = tMax, u, v;
if (0 <= u1 && u1 <= 1) {
    <<Precompute common terms for
v






 and
t






 computation>>
    <<Compute matrix determinants for
v






 and
t






 numerators>>
    <<Set u, v, and t if intersection is valid>>
}
```

计算 $v$ 和 $t$ 值的一种方法，是找出射线和直线 $f_(u)$ 上使二者之间距离最小的参数值。由于已经确定光线与 $f_(u)$ 相交，这个距离应当为零，但计算出的 #raw("u") 值可能存在舍入误差。因此，将这一计算表述为最小化该距离，是充分利用现有数值的一种合理方式。

其中 $upright(o)$ 是光线原点，$bold(d)$ 是其方向，使距离最小的参数值由下式给出

#align(center)[$ t = frac(upright("det") (f_(u) (0) - upright(o) , f_(u) (1) - f_(u) (0) , bold(d) × (f_(u) (1) - f_(u) (0))), ‖ bold(d) × (f_(u) (1) - f_(u) (0)) ‖^(2)) $]

以及

#align(center)[$ v = frac(upright("det") (f_(u) (0) - upright(o) , bold(d) , bold(d) × (f_(u) (1) - f_(u) (0))), ‖ bold(d) × (f_(u) (1) - f_(u) (0)) ‖^(2)) $]

其中，$upright("det")$ 表示由三个列向量构成的 $3 × 3$ 矩阵的行列式。这里不推导这些公式，“延伸阅读”一节提供了更多细节。

我们首先计算若干公共值，它们将用于计算矩阵行列式和最终的参数值。

```
<<Precompute common terms for v and t computation>>=
Point3f uo = Lerp(u1, p00, p10);
Vector3f ud = Lerp(u1, p01, p11) - uo;
Vector3f deltao = uo - ray.o;
Vector3f perp = Cross(ray.d, ud);
Float p2 = LengthSquared(perp);
```

分子中的矩阵行列式可以方便地使用 #raw("SquareMatrix") 类计算。不过，这两个行列式中存在一些公共子表达式，这里将其交给编译器处理。在更注重优化的实现中，显式写出行列式计算以便手动处理这些公共子表达式，可能是值得的。

```
<<Compute matrix determinants for v and t numerators>>=
Float v1 = Determinant(SquareMatrix<3>(deltao.x, ray.d.x, perp.x,
                                       deltao.y, ray.d.y, perp.y,
                                       deltao.z, ray.d.z, perp.z));
Float t1 = Determinant(SquareMatrix<3>(deltao.x, ud.x, perp.x,
                                       deltao.y, ud.y, perp.y,
                                       deltao.z, ud.z, perp.z));
```

由于舍入误差，计算出的 $t$ 距离可能为正，看起来代表一个有效交点，尽管 $t$ 的真实值为负，对应于光线原点后方的一点。将 $t$ 与某个 epsilon 值进行比较（详见 6.8.7 节）有助于避免在这类情况下报告错误的交点。由于为了得到最终的 $t$ 值而推迟了除法，这里必须将 #raw("t1") 与 #raw("p2 * eps") 进行比较。

```
<<Set u, v, and t if intersection is valid>>=
if (t1 > p2 * eps && 0 <= v1 && v1 <= p2) {
    u = u1;
    v = v1 / p2;
    t = t1 / p2;
}
```

第二个 $u$ 根采用等价的代码处理，但增加了在存在两个交点时保留较近交点的逻辑。此处未列出该代码片段。

如果最终得到的最近 $t$ 值小于给定的 #raw("tMax")，则返回该交点。

```
<<Check intersection t against tMax and possibly return intersection>>=
if (t >= tMax)
    return {};
return BilinearIntersection{{u, v}, t};
```

$(u , v)$ 坐标和光线的参数化 $t$ 值足以封装交点信息，其其余几何属性可以稍后再计算。

```
<<BilinearIntersection Definition>>=
struct BilinearIntersection {
    Point2f uv;
    Float t;
};
```

#raw("InteractionFromIntersection()") 方法会计算返回与双线性面片上指定的 $(u , v)$ 点相对应的 #raw("SurfaceInteraction") 所需的全部几何信息，该点由求交例程确定。

```
<<BilinearPatch Public Methods>>+=
static SurfaceInteraction InteractionFromIntersection(
        const BilinearPatchMesh *mesh, int blpIndex, Point2f uv,
        Float time, Vector3f wo) {
    <<Compute bilinear patch point
normal p Subscript






,
partial-differential normal p slash partial-differential u













, and
partial-differential normal p slash partial-differential v













 for
left-parenthesis u comma v right-parenthesis














>>
    <<Compute
left-parenthesis s comma t right-parenthesis














 texture coordinates at bilinear patch
left-parenthesis u comma v right-parenthesis














>>
    <<Find partial derivatives
partial-differential bold n Subscript slash partial-differential u













 and
partial-differential bold n Subscript slash partial-differential v













 for bilinear patch>>
    <<Initialize bilinear patch intersection point error pError>>
    <<Initialize SurfaceInteraction for bilinear patch intersection>>
    <<Compute bilinear patch shading normal if necessary>>
    return isect;
}
```

给定交点的参数化 $(u , v)$ 坐标后，可以很容易地使用式 (6.11) 计算双线性面片上的对应点，并使用式 (6.13) 计算其偏导数。

```
<<Compute bilinear patch point normal p Subscript , partial-differential normal p slash partial-differential u , and partial-differential normal p slash partial-differential v for left-parenthesis u comma v right-parenthesis >>=
<<Get bilinear patch vertices in p00, p01, p10, and p11>>
Point3f p = Lerp(uv[0], Lerp(uv[1], p00, p01), Lerp(uv[1], p10, p11));
Vector3f dpdu = Lerp(uv[1], p10, p11) - Lerp(uv[1], p00, p01);
Vector3f dpdv = Lerp(uv[0], p01, p11) - Lerp(uv[0], p00, p10);
```

如果指定了逐顶点纹理坐标，那么这些坐标也会在交点处进行插值；否则，使用参数化 $(u , v)$ 坐标进行纹理映射。在该方法的其余部分中，我们将纹理坐标记为 $(s , t)$，以区别于面片的 $(u , v)$ 参数化坐标。（由于该方法不使用沿光线的参数化 $t$ 距离，因此这一记号不会产生歧义。）

这里还定义了一些变量，用于存储两组坐标之间的偏导数：$∂ u / ∂ s$、$∂ u / ∂ t$、$∂ v / ∂ s$ 和 $∂ v / ∂ t$。目前先将它们初始化为在 $(s , t) = (u , v)$ 情况下适用的值。

```
<<Compute left-parenthesis s comma t right-parenthesis texture coordinates at bilinear patch left-parenthesis u comma v right-parenthesis >>=
Point2f st = uv;
Float duds = 1, dudt = 0, dvds = 0, dvdt = 1;
if (mesh->uv) {
    <<Compute texture coordinates for bilinear patch intersection point>>
    <<Update bilinear patch
partial-differential normal p slash partial-differential u













 and
partial-differential normal p slash partial-differential v













 accounting for
left-parenthesis s comma t right-parenthesis














>>
}
```

如果指定了逐顶点纹理坐标，则按通常的方式对它们进行双线性插值。

```
<<Compute texture coordinates for bilinear patch intersection point>>=
Point2f uv00 = mesh->uv[v[0]], uv10 = mesh->uv[v[1]];
Point2f uv01 = mesh->uv[v[2]], uv11 = mesh->uv[v[3]];
st = Lerp(uv[0], Lerp(uv[1], uv00, uv01), Lerp(uv[1], uv10, uv11));
```

由于 #raw("SurfaceInteraction") 中的偏导数 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$ 是针对用于纹理映射的 $(u , v)$ 参数化表示的，因此如果指定了纹理坐标，这些值就必须更新。

```
<<Update bilinear patch partial-differential normal p slash partial-differential u and partial-differential normal p slash partial-differential v accounting for left-parenthesis s comma t right-parenthesis >>=
<<Compute partial derivatives of
left-parenthesis u comma v right-parenthesis














 with respect to
left-parenthesis s comma t right-parenthesis














>>
<<Compute partial derivatives of
normal p Subscript






 with respect to
left-parenthesis s comma t right-parenthesis














>>
<<Set dpdu and dpdv to updated partial derivatives>>
```

第一步是计算更新后的偏导数 $∂ u / ∂ s$ 等。可以先对用于计算 $(s , t)$ 的双线性插值取相应的偏导数，得到 $∂ (s , t) / ∂ u$ 和 $∂ (s , t) / ∂ v$。（注意其形式与之前计算 $upright(p)$ 的偏导数的方式类似。）所需的偏导数可以通过取倒数求得。

```
<<Compute partial derivatives of left-parenthesis u comma v right-parenthesis with respect to left-parenthesis s comma t right-parenthesis >>=
Vector2f dstdu = Lerp(uv[1], uv10, uv11) - Lerp(uv[1], uv00, uv01);
Vector2f dstdv = Lerp(uv[0], uv01, uv11) - Lerp(uv[0], uv00, uv10);
duds = std::abs(dstdu[0]) < 1e-8f ? 0 : 1 / dstdu[0];
dvds = std::abs(dstdv[0]) < 1e-8f ? 0 : 1 / dstdv[0];
dudt = std::abs(dstdu[1]) < 1e-8f ? 0 : 1 / dstdu[1];
dvdt = std::abs(dstdv[1]) < 1e-8f ? 0 : 1 / dstdv[1];
```

有了这些偏导数之后，就可以应用链式法则来计算更新后的位置偏导数。例如，

#align(center)[$ frac(∂ upright(p), ∂ s) = frac(∂ upright(p), ∂ u) frac(∂ u, ∂ s) + frac(∂ upright(p), ∂ v) frac(∂ v, ∂ s) , $]

对于 $∂ upright(p) / ∂ t$ 也类似。

```
<<Compute partial derivatives of normal p Subscript with respect to left-parenthesis s comma t right-parenthesis >>=
Vector3f dpds = dpdu * duds + dpdv * dvds;
Vector3f dpdt = dpdu * dudt + dpdv * dvdt;
```

如果给定的纹理坐标定义了一个退化的映射，$∂ upright(p) / ∂ s$ 或 $∂ upright(p) / ∂ t$ 可能为零。在这种情况下，#raw("dpdu") 和 #raw("dpdv") 保持不变，因为至少它们的叉积仍能给出正确的法线向量。通过一个点积检查 $∂ upright(p) / ∂ s × ∂ upright(p) / ∂ t$ 给出的法线是否与 $upright(p)$ 原始偏导数叉积给出的法线位于同一半球，必要时翻转 $∂ upright(p) / ∂ t$。最后，可以更新 #raw("dpdu") 和 #raw("dpdv")。

```
<<Set dpdu and dpdv to updated partial derivatives>>=
if (Cross(dpds, dpdt) != Vector3f(0, 0, 0)) {
    if (Dot(Cross(dpdu, dpdv), Cross(dpds, dpdt)) < 0)
        dpdt = -dpdt;
    dpdu = dpds;
    dpdv = dpdt;
}
```

$upright(p)$ 的二阶偏导数很容易求得，用于计算表面法线的偏导数；除 $∂^(2) upright(p) / ∂ u ∂ v$ 外，其余均为零向量。然后，可以用常规方法计算法线的偏导数。接着，按照与 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$ 相同的方式，对这些偏导数进行调整，以考虑 $(s , t)$ 参数化。相应的代码片段与 \<\<Compute partial derivatives of $upright(p)$ with respect to $(s , t)$\>\> 形式相同，因此此处不再列出。

```
<<Find partial derivatives partial-differential bold n Subscript slash partial-differential u and partial-differential bold n Subscript slash partial-differential v for bilinear patch>>=
Vector3f d2Pduu(0, 0, 0), d2Pdvv(0, 0, 0);
Vector3f d2Pduv = (p00 - p01) + (p11 - p10);
<<Compute coefficients for fundamental forms>>
<<Compute
partial-differential bold n Subscript slash partial-differential u













 and
partial-differential bold n Subscript slash partial-differential v













 from fundamental form coefficients>>
<<Update
partial-differential bold n Subscript slash partial-differential u













 and
partial-differential bold n Subscript slash partial-differential v













 to account for
left-parenthesis s comma t right-parenthesis














 parameterization>>
```

至此，初始化 #raw("SurfaceInteraction") 所需的全部信息都已齐备。

```
<<Initialize SurfaceInteraction for bilinear patch intersection>>=
bool flipNormal = mesh->reverseOrientation ^ mesh->transformSwapsHandedness;
SurfaceInteraction isect(Point3fi(p, pError), st, wo, dpdu, dpdv,
                         dndu, dndv, time, flipNormal);
```

着色几何是在 #raw("SurfaceInteraction") 创建之后设置的。因此，接下来处理逐顶点着色法线。

```
<<Compute bilinear patch shading normal if necessary>>=
if (mesh->n) {
    <<Compute shading normals for bilinear patch intersection point>>
}
```

执行通常的双线性插值，如果得到的法线是非退化的，则将着色几何提供给 #raw("SurfaceInteraction")。

```
<<Compute shading normals for bilinear patch intersection point>>=
Normal3f n00 = mesh->n[v[0]], n10 = mesh->n[v[1]];
Normal3f n01 = mesh->n[v[2]], n11 = mesh->n[v[3]];
Normal3f ns = Lerp(uv[0], Lerp(uv[1], n00, n01), Lerp(uv[1], n10, n11));
if (LengthSquared(ns) > 0) {
    ns = Normalize(ns);
    <<Set shading geometry for bilinear patch intersection>>
}
```

着色法线的偏导数采用与求 $upright(p)$ 偏导数相同的方式计算，包括在提供了逐顶点纹理坐标时对其参数化所做的调整。由于着色几何是通过着色 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$ 向量指定的，这里我们求出将几何法线变换到着色法线的旋转矩阵，并将其应用于 #raw("dpdu") 和 #raw("dpdv")。所得向量的叉积即为着色法线。

```
<<Set shading geometry for bilinear patch intersection>>=
Normal3f dndu = Lerp(uv[1], n10, n11) - Lerp(uv[1], n00, n01);
Normal3f dndv = Lerp(uv[0], n01, n11) - Lerp(uv[0], n00, n10);
<<Update
partial-differential bold n Subscript slash partial-differential u













 and
partial-differential bold n Subscript slash partial-differential v













 to account for
left-parenthesis s comma t right-parenthesis














 parameterization>>
Transform r = RotateFromTo(Vector3f(Normalize(isect.n)), Vector3f(ns));
isect.SetShadingGeometry(ns, r(dpdu), r(dpdv), dndu, dndv, true);
```

有了求交方法和 #raw("InteractionFromIntersection()") 方法之后，#raw("BilinearPatch::Intersect()") 和 #raw("IntersectP()") 这两个方法都很容易实现。由于它们都遵循到目前为止读者应当已经熟悉的形式，此处不再列出。

=== 6.6.2 采样

双线性面片的采样例程会根据面片的特性选择不同的采样算法。对于面积采样，矩形面片以及发射分布由图像贴图定义的面片会受到特殊处理。当从参考点按立体角采样时，矩形面片会被投影到球面上，并作为球面矩形进行采样。对于这两种情况之外的情形，则使用通用采样例程。

面积采样方法首先采样参数化 $(u , v)$ 坐标，其余所需的几何值都由此推导得出。

```
<<BilinearPatch Method Definitions>>+=
pstd::optional<ShapeSample> BilinearPatch::Sample(Point2f u) const {
    const BilinearPatchMesh *mesh = GetMesh();
    <<Get bilinear patch vertices in p00, p01, p10, and p11>>
    <<Sample bilinear patch parametric
left-parenthesis u comma v right-parenthesis














 coordinates>>
    <<Compute bilinear patch geometric quantities at sampled
left-parenthesis u comma v right-parenthesis














>>
    <<Return ShapeSample for sampled bilinear patch point>>
}
```

虽然我们到目前为止实现的所有 #raw("Shape") 实现都可以用作面光源，但它们的采样例程都没有考虑到 #raw("pbrt") 的 #raw("DiffuseAreaLight") 允许指定一幅图像，用于表示该形状 $(u , v)$ 表面上空间变化的发射。由于这类发射分布最常与矩形光源一起使用，#raw("BilinearPatch") 具备在 $(u , v)$ 中根据发射函数进行采样的能力。图 6.26 展示了这样做的价值。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Shapes__tex-emission-sampling-uniform.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 均匀采样])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Shapes__tex-emission-sampling-importance.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 重要性采样])),
)
  ],
  caption: [图 6.26：考虑基于图像发射的面积采样。对于一个包含发射型双线性面片的场景，其发射量根据一幅图像在面片上变化：(a) 在面片的 $(u , v)$ 参数空间中均匀采样会导致高方差，因为某些样本的贡献远高于其他样本；(b) 根据图像的亮度分布进行采样，在相同光线数量下能得到显著更好的结果。此处 MSE 改善了 $2.28 ×$ 倍。#emph[（Bunny 模型由斯坦福大学计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

否则，如果面片不是矩形，则使用近似均匀的面积采样。如果它是矩形，那么均匀面积采样非常简单，给定的样本值可直接用于 $(u , v)$。在所有这些情况下，#raw("pdf") 值都是相对于 $[0 , 1)^(2)$ 上的 $(u , v)$ 参数域而言的。

```
<<Sample bilinear patch parametric left-parenthesis u comma v right-parenthesis coordinates>>=
Float pdf = 1;
Point2f uv;
if (mesh->imageDistribution)
    uv = mesh->imageDistribution->Sample(u, &pdf);
else if (!IsRectangle(mesh)) {
    <<Sample patch
left-parenthesis u comma v right-parenthesis














 with approximate uniform area sampling>>
} else
    uv = u;
```

```
<<BilinearPatchMesh Public Members>>+=
PiecewiseConstant2D *imageDistribution;
```

对于没有发射图像可供采样的面片，我们希望像之前处理所有形状那样，在其表面面积上均匀采样。遗憾的是，无法为双线性面片推导出精确的等面积采样算法。其原因在于，给出双线性面片面积的表达式（式 (6.12)）无法积分。在参数化 $(u , v)$ 空间中均匀采样很容易，但这样做可能导致样本分布不佳，尤其是当双线性面片的两个顶点彼此靠近而其他顶点相距较远时。图 6.27 展示了这样一个面片，以及均匀参数化采样所得点的分布。虽然这种非均匀的点分布可以在 PDF 中加以考虑，使得使用这些样本的蒙特卡洛估计仍然收敛到正确结果，但与使用更均匀的分布相比，所得估计量通常会有更高的误差。

#figure(
  [
#image("/figures/Shapes__pha06f27.svg", width: 334.3pt)
  ],
  caption: [图 6.27：均匀参数化采样导致的非均匀样本分布。(a) 当在 $(u , v)$ 中对双线性面片进行均匀采样时，样本点在相近顶点对附近更密集。(b) 使用近似等面积分布时，点在面片上的分布更加均匀。],
  numbering: none,
  gap: 8pt,
)

精确的等面积采样算法会以正比于其微分表面面积 $‖ ∂ upright(p) / ∂ u × ∂ upright(p) / ∂ v ‖$ 的概率采样点 $upright(p)$。由于无法直接从该分布采样，我们将用一个双线性函数来近似它，该函数在每个角点处的值由面片在该处的微分表面面积给出。从该分布中采样一个 $(u , v)$ 位置通常能很好地近似精确的等面积采样；见图 6.28。

#figure(
  [
#image("/figures/Shapes__pha06f28.svg", width: 210.0pt)
  ],
  caption: [图 6.28：图 6.27 所示双线性面片在参数空间中的微分面积 $‖ ∂ upright(p) / ∂ u × ∂ upright(p) / ∂ v ‖$ 的图像。虽然微分面积并不是双线性函数，但对它的双线性拟合误差很小，并且易于从中抽取样本。],
  numbering: none,
  gap: 8pt,
)

```
<<Sample patch left-parenthesis u comma v right-parenthesis with approximate uniform area sampling>>=
<<Initialize w array with differential area at bilinear patch corners>>
uv = SampleBilinear(u, w);
pdf = BilinearPDF(uv, w);
```

计算面片角点处的偏导数尤其容易；它们只是与相邻顶点之间的差值。

```
<<Initialize w array with differential area at bilinear patch corners>>=
pstd::array<Float, 4> w = {
    Length(Cross(p10 - p00, p01 - p00)),
    Length(Cross(p10 - p00, p11 - p10)),
    Length(Cross(p01 - p00, p11 - p01)),
    Length(Cross(p11 - p10, p11 - p01)) };
```

给定面片上的某个 $(u , v)$ 位置后，可以采用与 #raw("InteractionFromIntersection()") 中相同的方法，计算出相应的位置、偏导数和表面法线。因此，这里不再给出 \<\<为采样的 $(u , v)$ 计算 $upright(p)$、$∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$\>\> 片段，采样点的 $(s , t)$ 纹理坐标则使用前面定义的片段来计算。

```
<<Compute bilinear patch geometric quantities at sampled left-parenthesis u comma v right-parenthesis >>=
<<Compute
normal p Subscript






,
partial-differential normal p slash partial-differential u













, and
partial-differential normal p slash partial-differential v













 for sampled
left-parenthesis u comma v right-parenthesis














>>
Point2f st = uv;
if (mesh->uv) {
    <<Compute texture coordinates for bilinear patch intersection point>>
}
<<Compute surface normal for sampled bilinear patch
left-parenthesis u comma v right-parenthesis














>>
<<Compute pError for sampled bilinear patch
left-parenthesis u comma v right-parenthesis














>>
```

采样点只需要几何法线。通过对位置的偏导数做叉积即可轻松求得。\<\<必要时翻转采样 $(u , v)$ 处的法线\>\> 片段会根据网格属性以及着色法线（如果存在）在必要时对法线取反。它与前面那些根据着色法线（如果存在）确定几何法线朝向的片段形式相同；若不存在着色法线，则根据网格的 #raw("reverseOrientation") 和 #raw("transformSwapsHandedness") 属性来确定。

```
<<Compute surface normal for sampled bilinear patch left-parenthesis u comma v right-parenthesis >>=
Normal3f n = Normal3f(Normalize(Cross(dpdu, dpdv)));
<<Flip normal at sampled
left-parenthesis u comma v right-parenthesis














 if necessary>>
```

存储在 #raw("pdf") 中的 PDF 值给出了在参数空间中采样位置 #raw("uv") 的概率。为了返回相对于面片表面积定义的 PDF，需要考虑相应的变量变换，由此会多出一个因子 $1 / ‖ ∂ upright(p) / ∂ u × ∂ upright(p) / ∂ v ‖$。

```
<<Return ShapeSample for sampled bilinear patch point>>=
return ShapeSample{Interaction(Point3fi(p, pError), n, st),
                   pdf / Length(Cross(dpdu, dpdv))};
```

双线性面片上给定点的采样 PDF，可通过先计算其 $(u , v)$ 位置在参数空间中的采样概率密度，再将该密度转换为相对于面片表面积的密度来求得。

```
<<BilinearPatch Method Definitions>>+=
Float BilinearPatch::PDF(const Interaction &intr) const {
    const BilinearPatchMesh *mesh = GetMesh();
    <<Get bilinear patch vertices in p00, p01, p10, and p11>>
    <<Compute parametric
left-parenthesis u comma v right-parenthesis














 of point on bilinear patch>>
    <<Compute PDF for sampling the
left-parenthesis u comma v right-parenthesis














 coordinates given by intr.uv>>
    <<Find
partial-differential normal p slash partial-differential u













 and
partial-differential normal p slash partial-differential v













 at bilinear patch
left-parenthesis u comma v right-parenthesis














>>
    <<Return final bilinear patch area sampling PDF>>
}
```

如果双线性面片的各个顶点指定了 $(u , v)$ 坐标，那么成员变量 #raw("Interaction::uv") 会存储插值后的纹理坐标。接下来，我们需要面片 $[0 , 1]^(2)$ 域上的参数 $(u , v)$ 坐标，可通过调用 #raw("InvertBilinear()") 求得。

```
<<Compute parametric left-parenthesis u comma v right-parenthesis of point on bilinear patch>>=
Point2f uv = intr.uv;
if (mesh->uv) {
    Point2f uv00 = mesh->uv[v[0]], uv10 = mesh->uv[v[1]];
    Point2f uv01 = mesh->uv[v[2]], uv11 = mesh->uv[v[3]];
    uv = InvertBilinear(uv, {uv00, uv10, uv01, uv11});
}
```

无论双线性面片采用哪种 $(u , v)$ 采样技术，求取 $(u , v)$ 样本的 PDF 都很直接。

```
<<Compute PDF for sampling the left-parenthesis u comma v right-parenthesis coordinates given by intr.uv>>=
Float pdf;
if (mesh->imageDistribution)
    pdf = mesh->imageDistribution->PDF(uv);
else if (!IsRectangle(mesh)) {
    <<Initialize w array with differential area at bilinear patch corners>>
    pdf = BilinearPDF(uv, w);
} else
    pdf = 1;
```

偏导数与之前一样由 $(u , v)$ 计算得到，因此省略相应片段。给定 #raw("dpdu") 和 #raw("dpdv") 后，使用与 #raw("Sample()") 中相同的缩放因子来变换 PDF。

```
<<Return final bilinear patch area sampling PDF>>=
return pdf / Length(Cross(dpdu, dpdv));
```

立体角采样方法处理一般双线性面片时，采用的方法与处理 #raw("Cylinder") 和 #raw("Disk") 时相同：先使用第一种采样方法相对于表面面积进行采样，再返回以立体角表示的概率密度。对于矩形面片，则采用一种能获得更好结果的专用采样技术。

```
<<BilinearPatch Method Definitions>>+=
pstd::optional<ShapeSample>
BilinearPatch::Sample(const ShapeSampleContext &ctx, Point2f u) const {
    const BilinearPatchMesh *mesh = GetMesh();
    <<Get bilinear patch vertices in p00, p01, p10, and p11>>
    <<Sample bilinear patch with respect to solid angle from reference point>>
}
```

如果面片不是矩形、非常小，或者带有一个用于匹配纹理化发射的采样分布，就使用常规的面积采样方法，并将相对于面积的 PDF 转换为相对于立体角的 PDF。否则，使用专门的立体角采样技术。

```
<<Sample bilinear patch with respect to solid angle from reference point>>=
Vector3f v00 = Normalize(p00 - ctx.p()), v10 = Normalize(p10 - ctx.p());
Vector3f v01 = Normalize(p01 - ctx.p()), v11 = Normalize(p11 - ctx.p());
if (!IsRectangle(mesh) || mesh->imageDistribution ||
    SphericalQuadArea(v00, v10, v11, v01) <= MinSphericalSampleArea) {
    <<Sample shape by area and compute incident direction wi>>
    <<Convert area sampling PDF in ss to solid angle measure>>
    return ss;
}
<<Sample direction to rectangular bilinear patch>>
```

```
<<BilinearPatch Private Members>>+=
static constexpr Float MinSphericalSampleArea = 1e-4;
```

矩形面片被投影到球面上，形成一个球面矩形，随后便可直接对其进行采样。这样做与 6.5.4 节实现的球面三角形采样具有类似的优势。

```
<<Sample direction to rectangular bilinear patch>>=
Float pdf = 1;
<<Warp uniform sample u to account for incident
cosine theta












 factor>>
<<Sample spherical rectangle at reference point>>
<<Compute
left-parenthesis u comma v right-parenthesis














 and surface normal for sampled point on rectangle>>
<<Compute
left-parenthesis s comma t right-parenthesis














 texture coordinates for sampled
left-parenthesis u comma v right-parenthesis














>>
return ShapeSample{Interaction(p, n, ctx.time, st), pdf};
```

与三角形的情形一样，我们通过在 $[0 , 1]^(2)$ 采样空间中使用 $cos theta$ 函数的双线性近似来扭曲均匀样本 #raw("u")，从而在参考点处纳入对 $cos theta$ 因子的近似。

```
<<Warp uniform sample u to account for incident cosine theta factor>>=
if (ctx.ns != Normal3f(0, 0, 0)) {
    <<Compute
cosine theta












 weights for rectangle seen from reference point>>
    u = SampleBilinear(u, w);
    pdf *= BilinearPDF(u, w);
}
```

球面矩形采样算法会维持 $[0 , 1]^(2)$ 采样空间的每个角与面片参数空间中对应角之间的关系。因此，每个双线性采样权重都使用对应面片顶点的 $cos theta$ 因子来设置。

```
<<Compute cosine theta weights for rectangle seen from reference point>>=
pstd::array<Float, 4> w = pstd::array<Float, 4>{
    std::max<Float>(0.01, AbsDot(v00, ctx.ns)),
    std::max<Float>(0.01, AbsDot(v10, ctx.ns)),
    std::max<Float>(0.01, AbsDot(v01, ctx.ns)),
    std::max<Float>(0.01, AbsDot(v11, ctx.ns))};
```

除样本 #raw("u") 外，#raw("SampleSphericalRectangle()") 还接受一个参考点、矩形的 $(0 , 0)$ 角，以及定义其两条边的两个向量。它返回面片上的一个点和采样 PDF，该 PDF 等于该矩形所张立体角的倒数。

```
<<Sample spherical rectangle at reference point>>=
Vector3f eu = p10 - p00, ev = p01 - p00;
Float quadPDF;
Point3f p = SampleSphericalRectangle(ctx.p(), p00, eu, ev, u, &quadPDF);
pdf *= quadPDF;
```

与 #raw("SampleSphericalTriangle()") 一样，#raw("SampleSphericalRectangle()") 函数的实现也是球面三角学中一项有趣的练习。不过限于篇幅，这里不讨论其具体实现；“延伸阅读”一节给出了介绍该方法的论文，其中也描述了其推导过程。

```
<<Sampling Function Declarations>>=
Point3f SampleSphericalRectangle(Point3f p, Point3f v00, Vector3f eu,
                                 Vector3f ev, Point2f u,
                                 Float *pdf = nullptr);
```

矩形整个表面的法线都相同，可通过对两条边向量做叉积求得。随后，通过计算 #raw("p") 在每条边上的归一化投影，求得该点 #raw("p") 的参数 $(u , v)$ 坐标。

```
<<Compute left-parenthesis u comma v right-parenthesis and surface normal for sampled point on rectangle>>=
Point2f uv(Dot(p - p00, eu) / DistanceSquared(p10, p00),
           Dot(p - p00, ev) / DistanceSquared(p01, p00));
Normal3f n = Normal3f(Normalize(Cross(eu, ev)));
<<Flip normal at sampled
left-parenthesis u comma v right-parenthesis














 if necessary>>
```

如果双线性面片带有关联的逐顶点纹理坐标，那么采样点处插值后的纹理坐标很容易计算。

```
<<Compute left-parenthesis s comma t right-parenthesis texture coordinates for sampled left-parenthesis u comma v right-parenthesis >>=
Point2f st = uv;
if (mesh->uv) {
    <<Compute texture coordinates for bilinear patch intersection point>>
}
```

相关的 #raw("PDF()") 方法采用通常的形式：先确定该面片会使用哪种采样方法，再计算其立体角 PDF。

```
<<BilinearPatch Method Definitions>>+=
Float BilinearPatch::PDF(const ShapeSampleContext &ctx, Vector3f wi) const {
    const BilinearPatchMesh *mesh = GetMesh();
    <<Get bilinear patch vertices in p00, p01, p10, and p11>>
    <<Compute solid angle PDF for sampling bilinear patch from ctx>>
}
```

在所有情况下，都需要求出从 #raw("ctx") 沿方向 #raw("wi") 射出的光线与面片相交时的 #raw("SurfaceInteraction")，因此该方法首先执行光线–面片求交测试。

```
<<Compute solid angle PDF for sampling bilinear patch from ctx>>=
<<Intersect sample ray with shape geometry>>
Vector3f v00 = Normalize(p00 - ctx.p()), v10 = Normalize(p10 - ctx.p());
Vector3f v01 = Normalize(p01 - ctx.p()), v11 = Normalize(p11 - ctx.p());
if (!IsRectangle(mesh) || mesh->imageDistribution ||
    SphericalQuadArea(v00, v10, v11, v01) <= MinSphericalSampleArea) {
    <<Return solid angle PDF for area-sampled bilinear patch>>
} else {
    <<Return PDF for sample in spherical rectangle>>
}
```

如果使用了某一种面积采样方法，则调用另一个 #raw("PDF()") 方法得到相对于表面积的 PDF，并在返回前将其转换为相对于立体角的 PDF。

```
<<Return solid angle PDF for area-sampled bilinear patch>>=
Float pdf = PDF(isect->intr) * (DistanceSquared(ctx.p(), isect->intr.p()) /
                                AbsDot(isect->intr.n, -wi));
return IsInf(pdf) ? 0 : pdf;
```

否则，使用的是球面矩形采样技术。均匀立体角 PDF 等于该矩形所张立体角的倒数。如果参考点位于某个表面上，并且会在 #raw("Sample()") 方法中应用对 $cos theta$ 因子的近似，那么还必须纳入采样 #raw("u") 的 PDF。

```
<<Return PDF for sample in spherical rectangle>>=
Float pdf = 1 / SphericalQuadArea(v00, v10, v11, v01);
if (ctx.ns != Normal3f(0, 0, 0)) {
    <<Compute
cosine theta












 weights for rectangle seen from reference point>>
Point2f u = InvertSphericalRectangleSample(ctx.p(), p00, p10 - p00,
                                               p01 - p00, isect->intr.p());
    return BilinearPDF(u, w) * pdf;
} else
    return pdf;
```

此处未给出的 #raw("InvertSphericalRectangleSample()") 函数会返回样本值 #raw("u")；当以给定参考点 #raw("pRef") 调用 #raw("SampleSphericalRectangle()") 时，该样本值会映射到矩形上的给定点 #raw("pRect")。

```
<<Sampling Function Declarations>>+=
Point2f InvertSphericalRectangleSample(
    Point3f pRef, Point3f v00, Vector3f eu, Vector3f ev, Point3f pRect);
```

== 6.7 曲线

虽然可以用三角形或双线性面片来表示细薄形状，以建模头发、毛皮或草地等精细几何体，但为此提供一个专门的 #raw("Shape") 仍然很有价值，因为这类对象通常包含许多独立实例。本节介绍的 #raw("Curve") 形状用三次贝塞尔曲线表示细薄几何体；三次贝塞尔曲线由四个控制点 $upright(p)_(0)$、$upright(p)_(1)$、$upright(p)_(2)$ 和 $upright(p)_(3)$ 定义。贝塞尔样条会经过第一个和最后一个控制点。其上的点由以下多项式给出

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(p) (u) = (1 - u)^(3) upright(p)_(0) + 3 (1 - u)^(2) u upright(p)_(1) + 3 (1 - u) u^(2) upright(p)_(2) + u^(3) upright(p)_(3) . $, text(size: 8.5pt)[( 6.16 )])

（见图 6.29。）因此，使用其他基函数指定的曲线（例如 Hermite 样条或 b 样条）必须先转换为贝塞尔基，才能用于此 #raw("Shape")。

#figure(
  [
#image("/figures/Shapes__pha06f29.svg", width: 97.8pt)
  ],
  caption: [图 6.29：三次贝塞尔曲线由四个控制点 $upright(p)_(i)$ 定义。式 (6.16) 定义的曲线 $upright(p) (u)$ 分别在 $u = 0$ 和 $u = 1$ 处经过第一个和最后一个控制点。],
  numbering: none,
  gap: 8pt,
)

#raw("Curve") 形状由一条一维贝塞尔曲线以及一个沿曲线范围从起始宽度到结束宽度线性插值的宽度定义。二者共同定义了一个平坦的二维表面（图 6.30）。#footnote[请注意这里存在术语上的宽泛用法：虽然曲线是一维数学实体，但 #raw("Curve") 形状表示的是二维表面。下文中，我们通常将 #raw("Shape") 称为曲线。当仅凭上下文无法明确区分时，将使用“贝塞尔曲线”来指代那个一维实体。] 可以直接对该表示进行光线求交而无需细分，从而能够以较少的存储高效渲染平滑曲线。

#figure(
  [
#image("/figures/Shapes__pha06f30.svg", width: 125.7pt)
  ],
  caption: [图 6.30：#raw("Curve") 形状的基本几何结构。一维贝塞尔曲线沿其上每一点在垂直于曲线的两个方向上偏移指定宽度的一半。所得的区域即为该曲线的表面。],
  numbering: none,
  gap: 8pt,
)

图 6.31 展示了一个兔子模型，其毛发由超过一百万个 #raw("Curve") 建模而成。

#figure(
  [

  ],
  caption: [图 6.31：毛茸茸的兔子。使用超过一百万个 #raw("Curve") 形状为兔子模型建模毛发。这里我们使用了不切实际的长曲线，以便更好地展示 #raw("Curve") 的能力，从而得到一只毛发过分蓬乱的兔子。#emph[（底层兔子网格由斯坦福大学计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

```
<<Curve Definition>>=
class Curve {
  public:
    <<Curve Public Methods>>
  private:
    <<Curve Private Methods>>
    <<Curve Private Members>>
};
```

#raw("Curve") 形状可以表示三种类型的曲线，如图 6.32 所示。

- #emph[平面（Flat）：]采用这种表示的曲线总是朝向与之求交的光线；它们适合建模毛发等细长的扫掠圆柱形状。

- #emph[圆柱（Cylinder）：]对于在屏幕上跨越几个像素的曲线（例如从不太远处看到的意大利面条），#raw("Curve") 形状可以计算出一个着色法线，使曲线看起来确实是一个圆柱体。

- #emph[丝带（Ribbon）：]这种变体适合建模实际上并非圆柱横截面的形状（例如一片草叶）。



#figure(
  [
#image("/figures/Shapes__threecurves.jpg", width: 455.0pt)
  ],
  caption: [图 6.32：#raw("Curve") 形状可表示的三种曲线类型。最上方是一条平面曲线，它总是被定向为垂直于接近它的光线。中间是该曲线的一个变体，其着色法线的设置使曲线看起来呈圆柱形。最下方是一条丝带，它在起点和终点处具有固定的朝向，中间的朝向则在二者之间平滑插值。],
  numbering: none,
  gap: 8pt,
)

#raw("CurveType") 枚举类型记录了给定的 #raw("Curve") 实例建模的是哪一种曲线。

平面曲线和圆柱曲线变体旨在作为变形圆柱体的便捷近似。需要注意的是，与它们求交得到的结果并不对应于物理上可实现的三维形状，当以真实圆柱体的场景作为参照时，这可能导致细微的不一致。

```
<<CurveType Definition>>=
enum class CurveType { Flat, Cylinder, Ribbon };
```

给定在 #raw("pbrt") 场景描述文件中指定的曲线，将其拆分为若干段、每段覆盖曲线 $u$ 参数范围的一部分，通常是值得的。（这样做的原因之一是，轴对齐包围盒无法紧密包围弯曲的曲线，而对贝塞尔曲线进行细分可以使其不那么弯曲——即多项式的#emph[变差缩减性质]。）因此，#raw("Curve") 构造函数接受一个由 $u$ 值组成的参数范围 $[u_(upright("min")) , u_(upright("max"))]$，以及一个指向 #raw("CurveCommon") 结构的指针，该结构存储控制点以及各曲线段共享的其他曲线信息。这样，单个曲线段的内存占用得以减少，从而更容易在内存中保留大量曲线段。

```
<<Curve Public Methods>>=
Curve(const CurveCommon *common, Float uMin, Float uMax)
    : common(common), uMin(uMin), uMax(uMax) {}
```

```
<<Curve Private Members>>=
const CurveCommon *common;
Float uMin, uMax;
```

#raw("CurveCommon") 构造函数使用传入的控制点、曲线宽度等值来初始化成员变量。提供给它的控制点应位于曲线的对象空间中。

对于 #raw("Ribbon") 曲线，#raw("CurveCommon") 会存储一个表面法线，用于确定曲线在每个端点处的朝向。构造函数会预先计算两个法线向量之间的夹角以及该夹角正弦的倒数；在计算曲线沿其范围上任意点处的朝向时，这些值会很有用。

```
<<CurveCommon Definition>>=
struct CurveCommon {
    <<CurveCommon Public Methods>>
    <<CurveCommon Public Members>>
};
```

```
<<CurveCommon Public Members>>=
CurveType type;
Point3f cpObj[4];
Float width[2];
Normal3f n[2];
Float normalAngle, invSinNormalAngle;
const Transform *renderFromObject, *objectFromRender;
bool reverseOrientation, transformSwapsHandedness;
```

=== 6.7.1 曲线的包围

曲线的对象空间包围盒可以这样求得：先对沿曲线中心的样条求包围盒，再将该包围盒按曲线在其范围内最大宽度的一半进行扩展。然后 #raw("Bounds()") 方法会将该包围盒变换到渲染空间后再返回。

```
<<Curve Method Definitions>>=
Bounds3f Curve::Bounds() const {
    pstd::span<const Point3f> cpSpan(common->cpObj);
    Bounds3f objBounds = BoundCubicBezier(cpSpan, uMin, uMax);
    <<Expand objBounds by maximum curve width over
u






 range>>
    return (*common->renderFromObject)(objBounds);
}
```

```
<<Expand objBounds by maximum curve width over u range>>=
Float width[2] = {Lerp(uMin, common->width[0], common->width[1]),
                  Lerp(uMax, common->width[0], common->width[1])};
objBounds = Expand(objBounds, std::max(width[0], width[1]) * 0.5f);
```

#raw("Curve") 形状不能用作面光源，因为它没有实现所需的采样方法。不过它提供了一个 #raw("NormalBounds()") 方法，可返回一个保守的包围盒。

```
<<Curve Public Methods>>+=
DirectionCone NormalBounds() const { return DirectionCone::EntireSphere(); }
```

=== 6.7.2 求交测试

#raw("Shape") 接口所需的两个求交方法都是通过另一个 #raw("Curve") 方法 #raw("IntersectRay()") 实现的。它并不返回一个可选的 #raw("ShapeIntersection")，而是接受一个指向它的指针。

```
<<Curve Method Definitions>>+=
pstd::optional<ShapeIntersection>
Curve::Intersect(const Ray &ray, Float tMax) const {
    pstd::optional<ShapeIntersection> si;
    IntersectRay(ray, tMax, &si);
    return si;
}
```

#raw("IntersectP()") 将 #raw("nullptr") 传递给 #raw("IntersectRay()")，表示一旦找到交点即可立即返回。

```
<<Curve Method Definitions>>+=
bool Curve::IntersectP(const Ray &ray, Float tMax) const {
    return IntersectRay(ray, tMax, nullptr);
}
```

#raw("Curve") 求交算法的思路是：一旦能确定光线肯定不与某曲线段相交，就立即将其剔除；否则递归地将曲线对半拆分为两个更小的段再进行测试。最终，曲线会被线性近似以进行高效的求交测试。该过程在 #raw("IntersectRay()") 中完成一些初始准备和早期剔除测试之后开始。

```
<<Curve Method Definitions>>+=
bool Curve::IntersectRay(const Ray &r, Float tMax,
                         pstd::optional<ShapeIntersection> *si) const {
    <<Transform Ray to curve’s object space>>
    <<Get object-space control points for curve segment, cpObj>>
    <<Project curve control points to plane perpendicular to ray>>
    <<Test ray against bound of projected control points>>
    <<Compute refinement depth for curve, maxDepth>>
    <<Recursively test for ray–curve intersection>>
}
```

```
<<Transform Ray to curve’s object space>>=
Ray ray = (*common->objectFromRender)(r);
```

#raw("CurveCommon") 类存储完整曲线的控制点，但一个 #raw("Curve") 实例通常需要的是表示其 $u$ 参数范围内贝塞尔曲线的四个控制点。#raw("CubicBezierControlPoints()") 工具函数执行这一计算。

```
<<Get object-space control points for curve segment, cpObj>>=
pstd::array<Point3f, 4> cpObj =
    CubicBezierControlPoints(pstd::span<const Point3f>(common->cpObj),
                             uMin, uMax);
```

与 6.5.3 节中的光线—三角形求交算法类似，光线—曲线求交测试基于将曲线变换到一个坐标系中，其中光线原点位于坐标系原点，光线方向对齐为沿 $+ z$ 轴。在开始时执行这一变换可以大大减少求交测试所需的运算次数。

对于 #raw("Curve") 形状，我们需要该变换的显式表示，因此这里使用 #raw("LookAt()") 函数来生成它。原点即光线的原点，“观察”点是沿光线方向从原点偏移得到的一个点。“上”方向被设置为同时垂直于光线方向以及从第一个控制点指向最后一个控制点的向量。这样做有助于使曲线在光线坐标系中大致平行于 $x$ 轴，从而在 $y$ 中得到更紧凑的包围盒（见图 6.33）。包围盒贴合度的这一改进通常能使递归求交测试比其他情况下更早终止。

#figure(
  [
#image("/figures/Shapes__pha06f33.svg", width: 218.9pt)
  ],
  caption: [图 6.33：贝塞尔曲线的二维包围盒。(a) 直接使用曲线控制点计算的包围盒。(b) 先旋转曲线，使其从第一个到最后一个控制点的向量与 $x$ 轴对齐，再计算包围盒的效果。所得包围盒的贴合要紧密得多。],
  numbering: none,
  gap: 8pt,
)

如果光线与第一个和最后一个控制点之间的向量平行，#raw("dx") 将会退化。在这种情况下，我们会找一个任意的“上”向量方向，以便在这种特殊情况下求交测试仍能继续进行。

```
<<Project curve control points to plane perpendicular to ray>>=
Vector3f dx = Cross(ray.d, cpObj[3] - cpObj[0]);
if (LengthSquared(dx) == 0) {
    Vector3f dy;
    CoordinateSystem(ray.d, &dx, &dy);
}
Transform rayFromObject = LookAt(ray.o, ray.o + ray.d, dx);
pstd::array<Point3f, 4> cp = {
    rayFromObject(cpObj[0]), rayFromObject(cpObj[1]),
    rayFromObject(cpObj[2]), rayFromObject(cpObj[3]) };
```

与 #raw("Curve::Bounds()") 中的实现思路类似，曲线段的保守包围盒可以这样求得：取曲线控制点的包围盒，并按曲线在所考虑的 $u$ 范围内最大宽度的一半进行扩展。

#figure(
  [
#image("/figures/Shapes__pha06f34.svg", width: 124.7pt)
  ],
  caption: [图 6.34：光线–曲线包围盒测试。在光线坐标系中，光线的原点位于 $(0 , 0 , 0)$，方向与 $+ z$ 轴对齐。因此，如果二维点 $(x , y) = (0 , 0)$ 位于曲线段的 $x y$ 包围盒之外，那么光线就不可能与该曲线相交。],
  numbering: none,
  gap: 8pt,
)

由于在求交空间中，光线的原点位于 $(0 , 0 , 0)$，且方向与 $+ z$ 轴对齐，因此它的包围盒在 $x$ 和 $y$ 方向上只包含原点（图 6.34）；其在 $z$ 方向上的范围由其参数范围所覆盖的 $z$ 范围给出。在继续执行递归求交算法之前，先测试光线的包围盒是否与曲线的包围盒相交。如果二者不相交，该方法可以立即返回。

```
<<Test ray against bound of projected control points>>=
Float maxWidth = std::max(Lerp(uMin, common->width[0], common->width[1]),
                          Lerp(uMax, common->width[0], common->width[1]));
Bounds3f curveBounds = Union(Bounds3f(cp[0], cp[1]), Bounds3f(cp[2], cp[3]));
curveBounds = Expand(curveBounds, 0.5f * maxWidth);
Bounds3f rayBounds(Point3f(0, 0, 0), Point3f(0, 0, Length(ray.d) * tMax));
if (!Overlaps(rayBounds, curveBounds))
    return false;
```

曲线所需的最大细分次数通过如下方式计算：保证在最细的细分层级上，最终线性化曲线与原曲线之间的最大距离小于某个很小的固定距离。我们不深入讨论这一计算的具体细节，它实现在片段 \<\<Compute refinement depth for curve, #raw("maxDepth")\>\> 中。通过剔除测试并得到该值后，便开始进行递归求交测试。

```
<<Recursively test for ray–curve intersection>>=
pstd::span<const Point3f> cpSpan(cp);
return RecursiveIntersect(ray, tMax, cpSpan, Inverse(rayFromObject),
                          uMin, uMax, maxDepth, si);
```

随后，#raw("RecursiveIntersect()") 方法测试给定光线是否在给定参数范围 $[mono(u)_(mono(0)) mono(,) mono(u)_(mono(1))]$ 内与给定曲线段相交。该方法假定光线已经与曲线的包围盒进行过测试，并且确定二者相交。

```
<<Curve Method Definitions>>+=
bool Curve::RecursiveIntersect(
        const Ray &ray, Float tMax, pstd::span<const Point3f> cp,
        const Transform &objectFromRay, Float u0, Float u1,
        int depth, pstd::optional<ShapeIntersection> *si) const {
    Float rayLength = Length(ray.d);
    if (depth > 0) {
        <<Split curve segment into subsegments and test for intersection>>
    } else {
        <<Intersect ray with curve segment>>
    }
}
```

如果尚未达到最大深度，则调用 #raw("SubdivideCubicBezier()")，得到将 #raw("cp") 所给 Bézier 曲线对半拆分后形成的两条 Bézier 曲线的控制点。第一条曲线的最后一个控制点与第二条曲线的第一个控制点相同，因此总共 8 个控制点只需返回 7 个值。随后初始化 #raw("u") 数组，使其保存这两条曲线的参数范围，然后再依次处理每条曲线。

```
<<Split curve segment into subsegments and test for intersection>>=
pstd::array<Point3f, 7> cpSplit = SubdivideCubicBezier(cp);
Float u[3] = {u0, (u0 + u1) / 2, u1};
for (int seg = 0; seg < 2; ++seg) {
    <<Check ray against curve segment’s bounding box>>
    <<Recursively test ray-segment intersection>>
}
return si ? si->has_value() : false;
```

片段 \<\<Check ray against curve segment’s bounding box\>\> 中的包围盒测试与 \<\<Test ray against bound of projected control points\>\> 中的测试基本相同，不同之处在于：计算曲线在 $u$ 范围内的最大宽度时，它从 #raw("u") 数组中获取 $u$ 值，并且使用来自 #raw("cpSplit") 的控制点。因此，这里不再给出该片段。

如果光线确实与包围盒相交，就将相应的曲线段传给 #raw("RecursiveIntersect()") 的递归调用。如果找到了交点且光线是阴影光线，则 #raw("si") 将为 #raw("nullptr")，此时可以立即报告相交。对于非阴影光线，即使已经找到一个交点，它也未必是最近的交点，因此仍必须考虑另一个曲线段。

```
<<Recursively test ray-segment intersection>>=
bool hit = RecursiveIntersect(ray, tMax, cps, objectFromRay, u[seg],
                              u[seg + 1], depth - 1, si);
if (hit && !si)
    return true;
```

通过使用曲线的线性近似，可以提高求交测试的效率；变差缩减性质使我们能够在不引入过大误差的情况下进行这种近似。

```
<<Intersect ray with curve segment>>=
<<Test ray against segment endpoint boundaries>>
<<Find line
w






 that gives minimum distance to sample point>>
<<Compute
u






 coordinate of curve intersection point and hitWidth>>
<<Test intersection point against curve width>>
if (si) {
    <<Initialize ShapeIntersection for curve intersection>>
}
return true;
```

#figure(
  [
#image("/figures/Shapes__pha06f35.svg", width: 104.2pt)
  ],
  caption: [图 6.35：曲线段边界。针对较大曲线中某个曲线段的求交测试，会为垂直于该曲线段端点的直线（虚线）计算边函数。如果潜在交点（实心圆点）位于该边的另一侧，而不是曲线段所在的一侧，则将其剔除；该交点应由另一条曲线段（如果该侧存在）负责处理。],
  numbering: none,
  gap: 8pt,
)

重要的是，求交测试只接受位于当前所考虑的 $u$ 曲线段的 #raw("Curve") 表面上的交点。因此，求交测试的第一步是为垂直于曲线起点和终点的直线计算边函数，并根据这些边函数对潜在交点进行分类（图 6.35）。

```
<<Test ray against segment endpoint boundaries>>=
<<Test sample point against tangent perpendicular at curve start>>
<<Test sample point against tangent perpendicular at curve end>>
```

将曲线控制点投影到光线坐标系中，可以从两个方面提高该测试的效率。第一，由于光线方向与 $+ z$ 轴对齐，问题简化为在 $x$ 和 $y$ 平面内的二维测试。第二，由于光线原点位于坐标系原点，需要分类的点就是 $(0 , 0)$，这与光线–三角形求交测试一样，简化了边函数的计算。

边函数已在公式 (6.5) 中针对光线–三角形求交测试引入；另见图 6.14。为了在这里定义边函数，我们需要垂直于曲线并经过其起点的直线上的任意两个点。第一个控制点 $upright(p)_(0)$ 很适合作为第一个点。对于第二个点，我们将计算一个垂直于曲线切线的向量，再把该偏移量加到该控制点上。

对公式 (6.16) 求导可知，曲线在第一个控制点 $upright(p)_(0)$ 处的切线为 $3 (upright(p)_(1) - upright(p)_(0))$。这里缩放因子无关紧要，因此我们使用 $bold(t) = upright(p)_(1) - upright(p)_(0)$。在二维空间中，计算垂直于切线的向量很容易：只需交换 $x$ 和 $y$ 坐标，并将其中一个坐标取反即可。（要理解其原理，可以考虑点积 $(x , y) ⋅ (y , -x) = x y + - y x = 0$。由于这两个向量夹角的余弦为零，它们必然互相垂直。）因此，边上的第二个点为

#align(center)[$ upright(p)_(0) + (upright(p)_(1 y) - upright(p)_(0 y) , - (upright(p)_(1 x) - upright(p)_(0 x))) = upright(p)_(0) + (upright(p)_(1 y) - upright(p)_(0 y) , upright(p)_(0 x) - upright(p)_(1 x)) . $]

将这两个点代入边函数的定义，即公式 (6.5)，并进行化简，可得

#align(center)[$ e (upright(p)) = (upright(p)_(1 y) - upright(p)_(0 y)) (upright(p)_(y) - upright(p)_(0 y)) - (upright(p)_(x) - upright(p)_(0 x)) (upright(p)_(0 x) - upright(p)_(1 x)) . $]

最后，代入 $upright(p) = (0 , 0)$，得到用于测试的最终表达式：

#align(center)[$ e ((0 , 0)) = (upright(p)_(1 y) - upright(p)_(0 y)) (- upright(p)_(0 y)) + upright(p)_(0 x) (upright(p)_(0 x) - upright(p)_(1 x)) . $]

```
<<Test sample point against tangent perpendicular at curve start>>=
Float edge = (cp[1].y - cp[0].y) * -cp[0].y +
             cp[0].x * (cp[0].x - cp[1].x);
if (edge < 0)
    return false;
```

这里未给出的片段 \<\<Test sample point against tangent perpendicular at curve end\>\> 会在曲线终点处执行相应的测试。

测试的下一部分是确定曲线段上使点 $(0 , 0)$ 最接近曲线的位置所对应的 $u$ 值。如果该点与曲线在该处中心线的距离不超过曲线宽度，那么这里就是交点。对于三次 Bézier 曲线，精确确定这一距离需要大量计算，因此这里的实现改用线性线段来近似曲线，以计算这个 $u$ 值。

#figure(
  [
#image("/figures/Shapes__pha06f36.svg", width: 106.4pt)
  ],
  caption: [图 6.36：用线性线段近似三次 Bézier 曲线。在光线–曲线求交测试的这一部分中，我们用一条经过曲线起点和终点的线性线段（虚线）来近似 Bézier 曲线。（在实际应用中，经过细分后，曲线本身已经接近线性，因此误差会小于图中所示。）],
  numbering: none,
  gap: 8pt,
)

我们用一条从起点 $upright(p)_(0)$ 到终点 $upright(p)_(3)$ 的线段来线性近似 Bézier 曲线，该线段以 $w$ 为参数。在这种情况下，当参数为 $w = 0$ 时，位置为 $upright(p)_(0)$；当参数为 $w = 1$ 时，位置为 $upright(p)_(3)$（图 6.36）。我们的任务是计算直线上与点 $upright(p)$ 最近的点 $upright(p)'$ 所对应的直线参数 $w$ 的值。需要应用的关键直觉是：在 $upright(p)'$ 处，从直线上对应点指向 $upright(p)$ 的向量将垂直于该直线（图 6.37(a)）。

#figure(
  [
#image("/figures/Shapes__pha06f37.svg", width: 161.4pt)
  ],
  caption: [图 6.37：(a) 给定一条无限长的直线和一个点 $upright(p)$，从该点指向直线上最近点 $upright(p)'$ 的向量垂直于该直线。(b) 由于该向量垂直于直线，我们可以将直线上的第一个点到最近点的距离 $upright(p)'$ 计算为 $d = ‖ upright(p) - upright(p)_(0) ‖ cos theta$。],
  numbering: none,
  gap: 8pt,
)

公式 (3.1) 给出了两个向量的点积、它们的长度以及二者夹角余弦之间的关系。特别地，它展示了如何计算从 $upright(p)_(0)$ 到 $upright(p)$ 的向量与从 $upright(p)_(0)$ 到 $upright(p)_(3)$ 的向量之间夹角的余弦：

#align(center)[$ cos theta = frac((upright(p) - upright(p)_(0)) ⋅ (upright(p)_(3) - upright(p)_(0)), ‖ upright(p) - upright(p)_(0) ‖ ‖ upright(p)_(3) - upright(p)_(0) ‖) . $]

由于从 $upright(p)'$ 到 $upright(p)$ 的向量垂直于该直线（图 6.37(b)），我们可以计算出沿直线从 $upright(p)_(0)$ 到 $upright(p)'$ 的距离为

#align(center)[$ d = ‖ upright(p) - upright(p)_(0) ‖ cos theta = frac((upright(p) - upright(p)_(0)) ⋅ (upright(p)_(3) - upright(p)_(0)), ‖ upright(p)_(3) - upright(p)_(0) ‖) . $]

最后，沿直线的参数偏移量 $w$ 是 $d$ 与直线长度之比，

#align(center)[$ w = frac(d, ‖ upright(p)_(3) - upright(p)_(0) ‖) = frac((upright(p) - upright(p)_(0)) ⋅ (upright(p)_(3) - upright(p)_(0)), ‖ upright(p)_(3) - upright(p)_(0) ‖^(2)) . $]

$w$ 值的计算则因 $upright(p) = (0 , 0)$ 位于求交坐标系中而略有简化。

```
<<Find line w that gives minimum distance to sample point>>=
Vector2f segmentDir = Point2f(cp[3].x, cp[3].y) - Point2f(cp[0].x, cp[0].y);
Float denom = LengthSquared(segmentDir);
if (denom == 0)
    return false;
Float w = Dot(-Vector2f(cp[0].x, cp[0].y), segmentDir) / denom;
```

贝塞尔曲线上（假定的）距候选交点最近点的参数坐标 $u$，通过沿该线段的 $u$ 范围进行线性插值来计算。得到这个 $u$ 值后，即可计算曲线在该点处的宽度。

```
<<Compute u coordinate of curve intersection point and hitWidth>>=
Float u = Clamp(Lerp(w, u0, u1), u0, u1);
Float hitWidth = Lerp(u, common->width[0], common->width[1]);
Normal3f nHit;
if (common->type == CurveType::Ribbon) {
    <<Scale hitWidth based on ribbon orientation>>
}
```

对于 #raw("Ribbon") 曲线，曲线并不总是朝向光线。相反，其朝向是在每个端点处给定的两个表面法线之间插值得到的。这里使用球面线性插值来计算 $u$ 处的法线。然后，曲线的宽度会乘以归一化光线方向与带状朝向之间夹角的余弦，使其对应于从给定方向看到的曲线可见宽度。

```
<<Scale hitWidth based on ribbon orientation>>=
if (common->normalAngle == 0)
    nHit = common->n[0];
else {
    Float sin0 = std::sin((1 - u) * common->normalAngle) *
        common->invSinNormalAngle;
    Float sin1 = std::sin(u * common->normalAngle) *
        common->invSinNormalAngle;
    nHit = sin0 * common->n[0] + sin1 * common->n[1];
}
hitWidth *= AbsDot(nHit, ray.d) / rayLength;
```

为了最终判定这个潜在交点是命中还是未命中，仍需在 $u$ 处对贝塞尔曲线求值。（由于控制点 #raw("cp") 表示当前正在考虑的曲线段，因此在函数调用中必须使用 $w$ 而不是 $u$，因为 $w$ 位于 $[0 , 1]$ 范围内。）曲线在该点处的导数很快就会用到，所以现在先记录下来。

我们想检验从 $upright(p)$ 到曲线上该点 #raw("pc") 的距离是否小于曲线宽度的一半。由于 $upright(p) = (0 , 0)$，我们可以等价地检验从 #raw("pc") 到原点的距离是否小于宽度的一半，即距离的平方是否小于宽度平方的四分之一。如果该检验通过，最后要检查的是交点是否位于光线的参数 $t$ 范围内。

```
<<Test intersection point against curve width>>=
Vector3f dpcdw;
Point3f pc = EvaluateCubicBezier(pstd::span<const Point3f>(cp),
                                 Clamp(w, 0, 1), &dpcdw);
Float ptCurveDist2 = Sqr(pc.x) + Sqr(pc.y);
if (ptCurveDist2 > Sqr(hitWidth) * 0.25f)
    return false;
if (pc.z < 0 || pc.z > rayLength * tMax)
    return false;
```

对于非阴影光线，此时终于可以初始化交点的 #raw("ShapeIntersection")。这需要计算交点处的光线 $t$ 值以及它的 #raw("SurfaceInteraction")。

```
<<Initialize ShapeIntersection for curve intersection>>=
<<Compute tHit for curve intersection>>
<<Initialize SurfaceInteraction intr for curve intersection>>
*si = ShapeIntersection{intr, tHit};
```

在计算出 #raw("tHit") 值之后，将其与之前找到的光线—曲线交点的 #raw("tHit")（如果存在的话）进行比较。这一检查确保返回的是最近的交点。

```
<<Compute tHit for curve intersection>>=
Float tHit = pc.z / rayLength;
if (si->has_value() && tHit > si->value().tHit)
    return false;
```

为了能够初始化交点的 #raw("SurfaceInteraction")，还需要计算一系列额外的量。

```
<<Initialize SurfaceInteraction intr for curve intersection>>=
<<Compute
v






 coordinate of curve intersection point>>
<<Compute
partial-differential normal p slash partial-differential u













 and
partial-differential normal p slash partial-differential v













 for curve intersection>>
<<Compute error bounds for curve intersection>>
bool flipNormal = common->reverseOrientation ^
                  common->transformSwapsHandedness;
Point3fi pi(ray(tHit), pError);
SurfaceInteraction intr(pi, {u, v}, -ray.d, dpdu, dpdv, Normal3f(),
                        Normal3f(), ray.time, flipNormal);
intr = (*common->renderFromObject)(intr);
```

到目前为止，我们一直没有计算交点的 $v$ 坐标，而现在需要用到它。曲线的 $v$ 坐标范围从 0 到 1，在曲线中心处取值为 $0.5$；这里，我们通过一条经过曲线上点 #raw("pc") 及其导数方向上一点的边函数，对交点 $(0 , 0)$ 进行分类，以确定交点位于中心的哪一侧，进而确定如何计算 $v$。

```
<<Compute v coordinate of curve intersection point>>=
Float ptCurveDist = std::sqrt(ptCurveDist2);
Float edgeFunc = dpcdw.x * -pc.y + pc.x * dpcdw.y;
Float v = (edgeFunc > 0) ? 0.5f + ptCurveDist / hitWidth :
                           0.5f - ptCurveDist / hitWidth;
```

偏导数 $∂ upright(p) / ∂ u$ 直接来自底层贝塞尔曲线的导数。第二个偏导数 $∂ upright(p) / ∂ v$ 则根据曲线类型以不同方式计算。对于带状曲线，我们有 $∂ upright(p) / ∂ u$ 和表面法线，因此 $∂ upright(p) / ∂ v$ 必须是满足 $∂ upright(p) / ∂ u × ∂ upright(p) / ∂ v = bold(n)$ 且长度等于曲线宽度的向量。

```
<<Compute partial-differential normal p slash partial-differential u and partial-differential normal p slash partial-differential v for curve intersection>>=
Vector3f dpdu, dpdv;
EvaluateCubicBezier(pstd::MakeConstSpan(common->cpObj), u, &dpdu);
if (common->type == CurveType::Ribbon)
    dpdv = Normalize(Cross(nHit, dpdu)) * hitWidth;
else {
    <<Compute curve
partial-differential normal p slash partial-differential v













 for flat and cylinder curves>>
}
```

对于平面曲线和圆柱曲线，我们将 $∂ upright(p) / ∂ u$ 变换到求交坐标系。对于平面曲线，我们知道 $∂ upright(p) / ∂ v$ 位于 $x y$ 平面内，垂直于 $∂ upright(p) / ∂ u$，且长度等于 #raw("hitWidth")。我们可以使用与之前求垂直曲线段边界边相同的方法来找到这个二维垂直向量。

```
<<Compute curve partial-differential normal p slash partial-differential v for flat and cylinder curves>>=
Vector3f dpduPlane = objectFromRay.ApplyInverse(dpdu);
Vector3f dpdvPlane = Normalize(Vector3f(-dpduPlane.y, dpduPlane.x, 0)) *
                     hitWidth;
if (common->type == CurveType::Cylinder) {
    <<Rotate dpdvPlane to give cylindrical appearance>>
}
dpdv = objectFromRay(dpdvPlane);
```

对于圆柱曲线，$∂ upright(p) / ∂ v$ 向量绕 #raw("dpduPlane") 轴旋转，使其外观类似于圆柱的横截面。

```
<<Rotate dpdvPlane to give cylindrical appearance>>=
Float theta = Lerp(v, -90, 90);
Transform rot = Rotate(-theta, dpduPlane);
dpdvPlane = rot(dpdvPlane);
```

== 6.8 舍入误差的处理

到目前为止，我们讨论光线—图元求交算法时，都是基于实数的理想化算术运算。这种方法已经让我们走了很远，但计算机只能表示有限的量，因此无法真正表示所有实数，这一点很重要。计算机使用浮点数来代替实数，而浮点数的存储需求是固定的。然而，每次执行浮点运算时都可能引入误差，因为结果可能无法在指定的存储空间内表示。

这种误差的累积对求交测试的准确性有多方面的影响。首先，它可能导致完全漏掉有效的交点——例如，计算得到的交点的 $t$ 值为负，而精确值实为正。此外，计算得到的光线—图元交点可能位于图元实际表面的上方或下方。这就带来一个问题：当从计算得到的交点出发追踪阴影光线和反射光线等新光线时，如果光线起点位于实际表面之下，我们可能会错误地重新求交到该表面；反之，如果起点离表面太远，阴影和反射可能会出现脱节。（见图 6.38。）

#figure(
  [
#image("/figures/Shapes__pha06f38.svg", width: 154.4pt)
  ],
  caption: [图 6.38：可能导致图像中出现可见错误的舍入误差问题的几何设置。左侧的入射光线与表面相交。在左图中，计算得到的交点（黑色圆点）略低于表面，用于偏移阴影光线起点的过小的“epsilon”导致了错误的自相交，因为阴影光线起点（白色圆点）仍位于表面之下；于是光线被错误地判定为被遮挡。在右图中，过大的“epsilon”导致一个有效交点被漏掉，因为光线起点已经越过了遮挡表面。],
  numbering: none,
  gap: 8pt,
)

光线追踪中解决这一问题的常见做法是用一个固定的“光线 epsilon”值来偏移新生成的光线，忽略光线 $upright(p) + t bold(d)$ 上比某个 $t_(upright("min"))$ 值更近的所有交点。图 6.39 说明了为什么这种方法需要相当大的 $t_(upright("min"))$ 值才能有效工作：如果新生成的光线相对于表面是斜向的，错误的光线求交可能发生在离光线起点相当远的地方。不幸的是，较大的 $t_(upright("min"))$ 值会使光线起点离原始交点相对较远，这又可能导致漏掉附近的有效交点，从而使阴影和反射丢失精细细节。

#figure(
  [
#image("/figures/Shapes__pha06f39.svg", width: 155.8pt)
  ],
  caption: [图 6.39：如果计算得到的交点（实心圆点）位于表面之下，且新生成的光线是斜向的，则可能在离光线起点一定距离处发生错误的重新求交（空心圆点）。如果使用沿光线的最小 $t$ 值来丢弃附近的交点，那么需要一个相对较大的 $t_(upright("min"))$ 才能很好地处理斜向光线。],
  numbering: none,
  gap: 8pt,
)

在本节中，我们将介绍浮点运算的基本思想，并描述分析浮点计算误差的技术。随后，我们会把这些方法应用于本章前面介绍的光线与形状求交算法，展示如何以有界误差计算光线交点。这样一来，我们便能保守地确定光线起点，确保绝不会产生错误的自相交，同时让光线起点极其接近实际交点，从而尽量减少错误的漏交。这样就无需再使用额外的“光线 epsilon”值。

=== 6.8.1 浮点运算

计算必须在一种能够存入有限内存的有限数值表示上进行；计算机无法表示无限的实数集。定点数就是这样一种有限表示：例如，给定一个16位整数，可以将它除以256，从而映射到正实数。这样便能以$[0 , 65535 / 256] = [0 , 255 + 255 / 256]$的范围表示数值，相邻值之间的间隔均为$1 / 256$。定点数可以利用整数运算高效实现（这一特性使其在不支持浮点计算的早期个人电脑上广受欢迎），但它也存在许多缺点：其中包括可表示的最大数值有限，而且无法准确表示零附近非常小的数。

计算机中表示实数的另一种方案是浮点数。这种表示用符号、有效数、#footnote[#emph[尾数]一词常被用来代替#emph[有效数，]不过浮点数领域的严谨派指出，#emph[尾数]在对数语境中具有不同的含义，因此更倾向于使用#emph[有效数]。本书也采用这一用法。]和指数来描述数值；其本质与科学计数法相同，只是用于有效数和指数的位数固定。（下文中，我们假定只使用二进制数字。）这种表示方式只需占用固定的存储空间，便能表示并计算大小范围跨度很大的数值。

使用浮点运算的程序员通常都知道浮点值可能并不精确；这种认识有时会让他们认为浮点运算不可预测。在本节中，我们将看到浮点运算建立在精心设计的基础之上，因此可以针对特定计算所引入的误差求出保守的界。对于光线追踪计算而言，这种误差往往小得出人意料。

现代CPU和GPU几乎无一例外地采用了一种浮点运算模型，该模型基于电气电子工程师学会发布的标准（1985、2008）。（此后提到float时，我们特指IEEE 754规定的32位浮点数。）IEEE 754技术标准规定了浮点数在内存中的格式，以及浮点计算在精度和舍入方面的具体规则；正是这些规则使我们能够严格地推理计算所得浮点值中存在的误差。

==== 浮点表示

IEEE标准规定，32位浮点数由1个符号位、8个指数位和23个有效数位组成。浮点数中存储的指数范围为0到255。我们将其记为$e_(upright(b))$，下标表示它经过了偏置；实际用于计算的指数$e$按如下方式求得

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ e = e_(upright(b)) - 127 . $, text(size: 8.5pt)[( 6.17 )])

存储#emph[规格化]浮点值时，有效数实际上具有$24$位的精度。当一个以有效数和指数表示的数被规格化后，有效数中不存在前导0。在二进制中，这意味着有效数的首位数字必须是1；因此，无需显式存储这一位。于是，隐含的首位1加上用于编码有效数小数部分的23个数字位，总共提供了24位精度。

给定符号$s = ± 1$、有效数$m$和偏置指数$e_(upright(b))$，对应的浮点值为

#align(center)[$ s × 1 . m × 2^(e_(upright(b)) - 127) . $]

例如，对于规格化有效数，浮点数6.5写作$1.101_(2) × 2^(2)$，其中下标2表示这是一个二进制值。（如果非整数二进制数不够直观，请注意小数点右侧的第一位贡献$2^(-1) = 1 / 2$，其余各位依此类推。）因此，我们有

#align(center)[$ (1 × 2^(0) + 1 × 2^(-1) + 0 × 2^(-2) + 1 × 2^(-3)) × 2^(2) = 1.625 × 2^(2) = 6.5 . $]

$e = 2$，所以$e_(upright(b)) = 129 = 10000001_(2)$和$m = 10100000000000000000000_(2)$。

浮点数在内存中的布局是：符号位位于32位值的最高有效位（负号编码为1），其后依次是指数和有效数。因此，数值6.5在内存中的二进制表示为

#align(center)[$ 0 10000001 10100000000000000000000 = 40 upright(d)_(00000 16) . $]

类似地，浮点值$1.0$具有$m = 0 … 0_(2)$和$e = 0$，所以$e_(upright(b)) = 127 = 01111111_(2)$，其二进制表示为：

#align(center)[$ 0 01111111 00000000000000000000000 = 3 upright(f)_(800000 16) . $]

这个十六进制数值得记住，因为调试图形程序时，它经常出现在内存转储中。

这种表示方式意味着，在相邻两个2的幂之间，可表示浮点数的间隔在整个区间内都是均匀的。（这对应于将有效数各位加1。）在范围$[2^(e) , 2^(e + 1))$内，间隔为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ 2^(e - 23) . $, text(size: 8.5pt)[( 6.18 )])

因此，对于1到2之间的浮点数，$e = 0$，浮点值之间的间隔为$2^(-23) ≈ 1.19209 … × 10^(-7)$。这个间隔也称为#emph[末位单位]（“ulp”）的大小；注意，ulp的大小取决于它所针对的浮点值——数值较大处的ulp相对大于数值较小处的ulp。

按照目前描述的表示方式，不可能将零精确表示为浮点数。这显然是不可接受的，因此最小指数$e_(upright(b)) = 0$，即$e = -127$，被保留下来作特殊处理。当指数取该值时，浮点值被解释为有效数中不含隐含的首位1，这意味着有效数各位全为0时会得到

#align(center)[$ s × 0.0 ⋯ 0_(2) × 2^(-127) = 0 . $]

去掉有效数的首位1还使得表示#emph[非规格化]数成为可能：#footnote[非规格化数也称为#emph[次正规数]。]如果始终存在首位1，那么最小的32位浮点数将是

#align(center)[$ 1.0 ⋯ 0_(2) × 2^(-127) ≈ 5.8774718 × 10^(-39) . $]

没有首位1时，最小值为

#align(center)[$ 0.00 ⋯ 1_(2) × 2^(-126) = 2^(-23) × 2^(-126) ≈ 1.4012985 × 10^(-45) . $]

（这里使用指数$-126$，是因为非规格化数以$e_(upright(b)) = 0$编码，却被解释为$e_(upright(b)) = 1$，从而使它们与相邻的最小正规浮点数之间不会出现额外空隙。）提供一定的能力来表示这些小数值，有助于避免将非常小的值舍入为零。

请注意，这种表示法同时存在“正零”和“负零”两个值。这一细节对程序员来说基本上是透明的。例如，标准保证比较 #raw("-0.0 == 0.0") 的结果为 true，尽管这两个值在内存中的表示并不相同。方便的是，符号位未置位的浮点零值在内存中就表示为数值 0。

最大指数 $e_(upright(b)) = 255$ 也被保留用于特殊处理。因此，可表示的最大常规浮点值具有 $e_(upright(b)) = 254$（或 $e = 127$），其大小约为

#align(center)[$ 3.402823 … × 10^(38) . $]

当指数为 $e_(upright(b)) = 255$ 时，若尾数位全为 0，则该值根据符号位对应于正无穷或负无穷。例如，在浮点运算中执行 $1 / 0$ 之类的计算就会产生无穷值。无穷值与非无穷值的算术运算通常结果仍为无穷，不过有限值除以无穷会得到 0。在比较运算中，正无穷大于任何非无穷值，负无穷亦然。

常量 #raw("Infinity") 被初始化为“无穷”浮点值。我们将其单独作为一个常量提供，这样使用它的代码就不必调用冗长的 C++ 标准库函数。

```
<<Floating-point Constants>>=
static constexpr Float Infinity = std::numeric_limits<Float>::infinity();
```

当指数为 $e_(upright(b)) = 255$ 时，非零的尾数位对应于特殊的“非数”（NaN）值，它由诸如对负数开平方或试图计算 $0 / 0$ 之类的无效运算产生。NaN 会在计算中传播：任何算术运算只要有一个操作数是 NaN，其结果就总是 NaN。因此，如果一条很长的计算链中出现了 NaN，我们就知道其中某个环节出了问题。在调试构建中，#raw("pbrt") 包含许多检查 NaN 值的断言语句，因为我们几乎从不期望它在正常情况下出现。任何与 NaN 的比较都返回 false；因此，检查 #raw("!(x == x)") 即可判断某个值是否为非数。#footnote[这是少数几处编译器不得对包含浮点值的表达式执行看似显而易见且安全的代数化简的地方之一——这个特定的比较不得被化简为 #raw("false")。启用编译器的“fast math”或“perform unsafe math optimizations”等选项可能会允许执行这类优化，进而可能在 #raw("pbrt") 中引入错误行为。]

默认情况下，#raw("pbrt") 中的大部分浮点计算使用 32 位浮点数。不过，如第 1.3.3 节所述，也可以将其配置为改用 64 位双精度值。除符号位外，双精度数为指数分配 11 位，为尾数分配 52 位。#raw("pbrt") 还支持 16 位浮点数（称为半精度数，half），用作图像中像素所存浮点值的内存表示。半精度数用 5 位表示指数，10 位表示尾数。（文中提供了一个便捷的 #raw("Half") 类，用于处理半精度数以及与 32 位浮点数之间的相互转换，但正文中不再进一步讨论。）

==== 算术运算

IEEE 754 对浮点算术的性质提供了重要保证：具体而言，它保证加、减、乘、除和平方根运算在输入相同时给出相同的结果，并且这些结果是这样一个浮点数：它与底层计算在无限精度算术下所得结果最接近。#footnote[IEEE 浮点数允许用户选择多种舍入模式之一，但这里我们假设采用默认模式——舍入到最接近的偶数。] 值得称道的是，这在有限精度的数字计算机上竟然是可行的；IEEE 754 的成就之一就是证明了这种精度水平是可能的，并且可以在硬件中相当高效地实现。

若用带圈运算符表示浮点算术运算，用 $mono("sqrt")$ 表示浮点平方根，则这些精度保证可以写成：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, a ⊕ b, = upright("round") (a + b); a - b, = upright("round") (a - b); a ⊗ b, = upright("round") (a ∗ b); a ⊘ b, = upright("round") (a / b); mono("sqrt") mono((mono("a"))), = upright("round") (sqrt(a)); mono("FMA") mono((mono("a") mono(,) mono("b") mono(,) mono("c"))), = upright("round") (a ∗ b + c)) $, text(size: 8.5pt)[( 6.19 )])

其中 $upright("round") (x)$ 表示将实数舍入到最接近的浮点值的结果，$mono("FMA")$ 表示#emph[融合乘加]（fused multiply add）运算，它只舍入一次，因此比计算 $(a ⊗ b) ⊕ c$ 具有更高的精度。

这一舍入误差的界也可以用实数区间来表示：例如对于加法，我们可以说舍入后的结果位于某个区间内

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, a ⊕ b, = upright("round") (a + b) ∈ (a + b) (1 ± epsilon.alt); , = [(a + b) (1 - epsilon.alt) , (a + b) (1 + epsilon.alt)]) $, text(size: 8.5pt)[( 6.20 )])

其中 $epsilon.alt$ 为某个值。这种舍入引入的误差不会超过 $a + b$ 处浮点间距的一半——如果超过一半，那么就可以舍入到另一个误差更小的浮点数（图 6.40）。

#figure(
  [
#image("/figures/Shapes__pha06f40.svg", width: 144.5pt)
  ],
  caption: [图 6.40：IEEE 标准规定，浮点计算必须按照如下方式实现：仿佛计算是以无限精度的实数进行的，然后再舍入到最接近的可表示浮点数。图中，实心圆点表示实数中的无限精度结果，数轴上的刻度表示其周围可表示的浮点数。可以看到，舍入到最接近浮点数 $delta$ 所引入的误差不会超过浮点间距的一半。],
  numbering: none,
  gap: 8pt,
)

对于 32 位浮点数，我们可以用式 (6.18)（即该值处的一个 ulp）从上方界定 $a + b$ 处的浮点间距为 $(a + b) 2^(-23)$，因此间距的一半从上方被界定为 $(a + b) 2^(-24)$，从而 $abs(epsilon.alt) ≤ 2^(-24)$。这个界就是#emph[机器精度]（machine epsilon）。#footnote[C 和 C++ 标准将机器精度（machine epsilon）定义为比数值 1 高一个 ulp 的量。对于 32 位浮点数，该值为 2-23，是数值分析中通常所用机器精度术语的两倍。] 对于 32 位浮点数，$epsilon.alt_(upright(m)) = 2^(-24) ≈ 5.960464 … × 10^(-8)$。

```
<<Floating-point Constants>>+=
static constexpr Float MachineEpsilon =
    std::numeric_limits<Float>::epsilon() * 0.5;
```

于是我们有

#align(center)[$ mat(delim: #none, align: #left, a ⊕ b, = upright("round") (a + b) ∈ (a + b) (1 ± epsilon.alt_(upright(m))); , = [(a + b) (1 - epsilon.alt_(upright(m))) , (a + b) (1 + epsilon.alt_(upright(m)))] .) $]

对于其他算术运算符和平方根运算符，也有类似的关系成立。#footnote[这个界假设计算中不发生上溢或下溢；这些情况可以很容易地处理（Higham 2002, p. 56），但在我们这里的应用中通常并不重要。]

由式 (6.19) 可以直接得出一些有用的性质。对于浮点数 $x$，

- $1 ⊗ x = x$.

- $x ⊘ x = 1$.

- $x ⊕ 0 = x$.

- $x - x = 0$.

- $2 ⊗ x$ 和 $x ⊘ 2$ 是精确的；计算最终结果时不进行任何舍入。更一般地，乘以或除以 2 的幂都会得到精确结果（假设不发生上溢或下溢）。

- 对所有整数 $i$ 都有 $x ⊘ 2^(i) = x ⊗ 2^(-i)$，前提是 $2^(i)$ 不发生上溢。



所有这些性质都源于这样一个原则：结果必须是与实际结果最接近的浮点值；当结果可以被精确表示时，就必须计算出精确结果。

==== 实用例程

下面几个基本实用例程会很有用。首先，我们定义自己的 #raw("IsNaN()") 函数来检查 NaN 值。它附带使用了 C++ 的 #raw("enable_if") 构造来声明其返回类型，从而要求该函数只能以浮点类型调用。

```
<<Floating-point Inline Functions>>=
template <typename T> inline
typename std::enable_if_t<std::is_floating_point_v<T>, bool>
IsNaN(T v) {
    return std::isnan(v);
}
```

我们还为基于整数的类型定义了 #raw("IsNaN()")；它直接返回 #raw("false")，因为这些类型无法表示 NaN。读者可能会疑惑，为什么我们还要特意提供 #raw("enable_if") 以及第二个定义，来告诉我们一个早已知道的事实。一个动机是第 3.2 节中的模板类 #raw("Tuple2") 和 #raw("Tuple3")，它们的元素类型既可能是 #raw("Float")，也可能是 #raw("int")。有了这两个函数，它们就可以随意断言其元素中不存储 NaN 值，而无须担心元素具体采用哪种类型。

```
<<Floating-point Inline Functions>>+=
template <typename T> inline
typename std::enable_if_t<std::is_integral_v<T>, bool>
IsNaN(T v) { return false; }
```

出于类似的动机，我们定义了一对用于检测无穷大的 #raw("IsInf()") 函数。

```
<<Floating-point Inline Functions>>+=
template <typename T> inline
typename std::enable_if_t<std::is_floating_point_v<T>, bool>
IsInf(T v) {
    return std::isinf(v);
}
```

同样，由于整数类型无法表示无穷大，该函数的整数版本返回 #raw("false")。

```
<<Floating-point Inline Functions>>+=
template <typename T> inline
typename std::enable_if_t<std::is_integral_v<T>, bool>
IsInf(T v) { return false; }
```

一对 #raw("IsFinite()") 函数用于检查一个数是否既不是无穷大，也不是 NaN。

```
<<Floating-point Inline Functions>>+=
template <typename T> inline
typename std::enable_if_t<std::is_floating_point_v<T>, bool>
IsFinite(T v) {
    return std::isfinite(v);
}
template <typename T> inline
typename std::enable_if_t<std::is_integral_v<T>, bool>
IsFinite(T v) { return true; }
```

尽管标准库已经提供了融合乘加运算，我们还是提供了自己的 #raw("FMA()") 函数。

```
<<Floating-point Inline Functions>>+=
float FMA(float a, float b, float c) { return std::fma(a, b, c); }
```

针对整数类型的单独版本使代码无论使用哪种数值类型，都可以调用 #raw("FMA()")。

```
<<Math Inline Functions>>+=
template <typename T> inline
typename std::enable_if_t<std::is_integral_v<T>, T>
FMA(T a, T b, T c) { return a * b + c; }
```

对于某些底层操作，能够按照浮点值的各个组成位来解释它，以及将表示浮点值的位转换为实际的 #raw("float") 或 #raw("double")，会很有用。一种自然的做法是获取待转换值的指针，再将其转换为指向另一种类型的指针：

```
float f = ...;
uint32_t bits = *((uint32_t *)&f);
```

然而，现代版本的 C++ 明确规定，将一种类型的指针 #raw("float") 转换为另一种类型的指针 #raw("uint32_t") 是非法的。（这一限制使编译器在分析两个指针是否可能指向同一内存位置时，能够进行更激进的优化，而这可能会妨碍将值存储在寄存器中。）另一种常见替代方案是使用一个同时包含两种类型元素的 #raw("union")，向其中一种类型赋值，再从另一种类型读取；这同样是非法的：C++ 标准规定，读取联合体中并非最后一次赋值的元素属于未定义行为。

幸运的是，从 C++20 开始，标准库提供了一个执行此类转换的 #raw("std::bit_cast") 函数。由于本版本的 #raw("pbrt") 只要求 C++17，我们在 #raw("pstd") 库中提供了一个实现，供下面的转换函数使用。

```
<<Floating-point Inline Functions>>+=
inline uint32_t FloatToBits(float f) {
    return pstd::bit_cast<uint32_t>(f);
}
```

```
<<Floating-point Inline Functions>>+=
inline float BitsToFloat(uint32_t ui) {
    return pstd::bit_cast<float>(ui);
}
```

（这些函数也有用于在 #raw("double") 与 #raw("uint64_t") 之间转换的版本，但它们十分相似，因此这里不再列出。）

可通过 #raw("FloatBits") 获得相应的整数类型，其位数足以存储 #raw("pbrt") 的 #raw("Float") 类型。

```
<<Float Type Definitions>>+=
#ifdef PBRT_FLOAT_AS_DOUBLE
using FloatBits = uint64_t;
#else
using FloatBits = uint32_t;
#endif  // PBRT_FLOAT_AS_DOUBLE
```

有了提取浮点值各个位的能力，再结合第 6.8.1 节对其布局的描述，就可以很容易地从浮点数中提取各种有用的量。

```
<<Floating-point Inline Functions>>+=
inline int Exponent(float v) { return (FloatToBits(v) >> 23) - 127; }
```

```
<<Floating-point Inline Functions>>+=
inline int Significand(float v) { return FloatToBits(v) & ((1 << 23) - 1); }
```

```
<<Floating-point Inline Functions>>+=
inline uint32_t SignBit(float v) { return FloatToBits(v) & 0x80000000; }
```

这些转换可用于实现将浮点值向上或向下调整为下一个更大或更小的可表示浮点值的函数。#footnote[这些函数等价于 #raw("std::nextafter(v, Infinity)") 和 #raw("std::nextafter(v, -Infinity)")，但效率更高，因为它们既不尝试处理 NaN 值，也不涉及信号浮点异常。] 它们对于后续代码中需要用到的一些保守舍入操作很有帮助。由于浮点数在内存中的表示方式具有特定性质，这些操作相当高效。

```
<<Floating-point Inline Functions>>+=
inline float NextFloatUp(float v) {
    <<Handle infinity and negative zero for NextFloatUp()>>
    <<Advance v to next higher float>>
}
```

这里有两个重要的特殊情况：第一，如果 #raw("v") 是正无穷大，那么该函数直接原样返回 #raw("v")。第二，在继续执行递增有效数的代码之前，负零会被跳到正零。必须显式处理这一步，因为 $-0.0$ 与 $0.0$ 的位模式并不相邻。

```
<<Handle infinity and negative zero for NextFloatUp()>>=
if (IsInf(v) && v > 0.f)
    return v;
if (v == -0.f)
    v = 0.f;
```

从概念上讲，给定一个浮点值，我们希望将它的有效数加一；如果结果溢出，就将有效数清零，并把指数加一。巧妙的是，对浮点数在内存中的整数表示加一恰好能实现这一点：由于指数位于有效数之上的高位，给有效数的最低位加一时，如果有效数全为一，就会产生一路进位到指数的进位；否则，它会在当前指数下推进到下一个更大的有效数。（这是 IEEE 浮点规范在制定过程中经过周密考虑的又一个例子。）还要注意，当最大可表示有限浮点值的位表示加一时，得到的结果正是正浮点无穷大的位模式。

对于负值，从其位表示中减一，同样会推进到下一个更大的值。

```
<<Advance v to next higher float>>=
uint32_t ui = FloatToBits(v);
if (v >= 0) ++ui;
else        --ui;
return BitsToFloat(ui);
```

这里未列出的 #raw("NextFloatDown()") 函数遵循相同的逻辑，但实际上是反向操作。#raw("pbrt") 还为 #raw("double") 提供了这些函数的相应版本。

==== 误差传播

利用 IEEE 浮点运算所提供的一系列保证，可以建立一些方法来分析并界定给定浮点计算中的误差。有关这一主题的更多细节，可参阅 Higham（2002）的优秀著作，以及 Wilkinson 更早的经典著作（1994）。

在这项工作中，有两种误差度量很有用：绝对误差和相对误差。如果执行某项浮点计算并得到舍入后的结果 $tilde(a)$，我们就把 $tilde(a)$ 与用实数完成该计算所得结果之差的量值称为#emph[绝对误差] $delta_(upright(a))$：

#align(center)[$ delta_(upright(a)) = abs(tilde(a) - a) . $]

#emph[相对误差] $delta_(upright(r))$ 是绝对误差与精确结果之比：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ delta_(upright(r)) = abs(frac(tilde(a) - a, a)) = abs(frac(delta_(upright(a)), a)) , $, text(size: 8.5pt)[( 6.21 )])

只要 $a ≠ 0$。根据相对误差的定义，我们便可以将计算值 $tilde(a)$ 写成精确结果 $a$ 的一个扰动：

#align(center)[$ tilde(a) ∈ a ± delta_(upright(a)) = a (1 ± delta_(upright(r))) . $]

作为这些思想的第一个应用，考虑计算四个数 $a$、$b$、$c$ 和 $d$ 的和，这些数均表示为浮点数。如果按 #raw("r = (((a + b) + c) + d)") 的方式计算该和，式（6.20）给出

#align(center)[$ mat(delim: #none, align: #left, (((a ⊕ b) ⊕ c) ⊕ d), ∈ ((((a + b) (1 ± epsilon.alt_(upright(m)))) + c) (1 ± epsilon.alt_(upright(m))) + d) (1 ± epsilon.alt_(upright(m))); , = (a + b) (1 ± epsilon.alt_(upright(m)))^(3) + c (1 ± epsilon.alt_(upright(m)))^(2) + d (1 ± epsilon.alt_(upright(m))) .) $]

由于 $epsilon.alt_(upright(m))$ 很小，$epsilon.alt_(upright(m))$ 的更高次幂可以用一个额外的 $epsilon.alt_(upright(m))$ 项来界定，因此我们可以用下式界定这些 $(1 ± epsilon.alt_(upright(m)))^(n)$ 项：

#align(center)[$ (1 ± epsilon.alt_(upright(m)))^(n) ≤ (1 ± (n + 1) epsilon.alt_(upright(m))) . $]

（在实际中，$(1 ± n epsilon.alt_(upright(m)))$ 几乎就足以界定这些项，因为 $epsilon.alt_(upright(m))$ 的更高次幂会非常迅速地变得极小，但上式给出了一个完全保守的界。）

利用这个界，我们可以将加法结果简化为：

#align(center)[$ mat(delim: #none, align: #left, (a + b) (1 ± 4 epsilon.alt_(upright(m))), + c (1 ± 3 epsilon.alt_(upright(m))) + d (1 ± 2 epsilon.alt_(upright(m))) =; , a + b + c + d + [± 4 epsilon.alt_(upright(m)) (a + b) ± 3 epsilon.alt_(upright(m)) c ± 2 epsilon.alt_(upright(m)) d] .) $]

方括号中的项给出了绝对误差，其量值满足以下界：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ 4 epsilon.alt_(upright(m)) abs(a + b) + 3 epsilon.alt_(upright(m)) abs(c) + 2 epsilon.alt_(upright(m)) abs(d) . $, text(size: 8.5pt)[( 6.22 )])

因此，如果按上述加括号方式将四个浮点数相加，就可以确定，最终舍入结果与使用无限精度实数相加所得结果之间的差异由式（6.22）界定；给定 $a$、$b$、$c$ 和 $d$ 的具体值后，这个误差界很容易计算。

这是一个相当有趣的结果；可以看到，$a + b$ 的量值对误差界有相对较大的贡献，尤其是与 $d$ 相比。（这一结果说明了为什么在把大量浮点数相加时，按量值从小到大排序，通常会比任意顺序相加得到更小的最终误差。）

我们这里的分析隐含地假设编译器会按照定义求和所用的表达式来生成指令。编译器必须遵循给定的浮点表达式的形式，以免破坏那些可能经过精心设计以最小化舍入误差的计算。这又是一个例子：某些对整数表达式有效的变换，在涉及浮点数时就不能安全地应用了。

如果我们将该表达式改为代数上等价的 #raw("float r = (a + b) + (c + d)")，会发生什么？这对应于如下浮点计算

#align(center)[$ ((a ⊕ b) ⊕ (c ⊕ d)) . $]

如果我们沿用应用式 (6.20) 的过程，展开各项，并将高阶的 $(1 ± epsilon.alt_(upright(m)))^(n)$ 项转换为 $(1 ± (n + 1) epsilon.alt_(upright(m)))$，就会得到如下绝对误差界

#align(center)[$ 3 epsilon.alt_(upright(m)) abs(a + b) + 3 epsilon.alt_(upright(m)) abs(c + d) , $]

当 $abs(a + b)$ 相对较大时，它低于第一种写法的误差界；但当 $abs(c + d)$ 相对较大时，则可能更高。

这种计算误差的方法被称为#emph[前向误差分析]（forward error analysis）：给定计算的输入，我们可以应用一个相当机械的过程，为结果中的误差提供保守的界。推导出的结果误差界可能会高估实际误差——在实践中，各误差项的符号往往是混合的，因此相加时会产生抵消。#footnote[一些数值分析专家根据经验法则认为，实际中的误差 ulp 数往往接近误差界 ulp 数的平方根，这要归功于中间结果中误差的相互抵消。] 另一种方法是#emph[后向误差分析]（backward error analysis），它把计算得到的结果视为精确的，并找出能给出相同结果的输入扰动的界。这种方法在分析数值算法的稳定性时更有用，但不太适用于为我们这里感兴趣的几何计算推导保守的误差界。

用 $(1 ± (n + 1) epsilon.alt_(upright(m)))$ 对 $(1 ± epsilon.alt_(upright(m)))^(n)$ 进行保守界定多少有些不尽如人意，因为它纯粹为了保守地界定 $epsilon.alt_(upright(m))$ 的各高阶幂之和而额外引入了一整个 $epsilon.alt_(upright(m))$ 项。Higham（2002，第 3.1 节）给出了一种更紧密地界定 $(1 ± epsilon.alt_(upright(m)))$ 误差项乘积的方法。如果我们有 $(1 ± epsilon.alt_(upright(m)))^(n)$，可以证明该值以 $1 + theta_(n)$ 为界，其中

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ abs(theta_(n)) ≤ frac(n epsilon.alt_(upright(m)), 1 - n epsilon.alt_(upright(m))) , $, text(size: 8.5pt)[( 6.23 )])

只要 $n epsilon.alt_(upright(m)) < 1$（对于我们考虑的计算而言，这必然成立）。注意，对于合理的 $n$ 值，该表达式的分母只略小于 1，因此它只是略微增大 $n epsilon.alt_(upright(m))$ 以获得保守的界。

我们将把这个界记为 $gamma_(n)$：

#align(center)[$ gamma_(n) = frac(n epsilon.alt_(upright(m)), 1 - n epsilon.alt_(upright(m))) . $]

计算其值的函数被声明为 #raw("constexpr")，这样任何以编译期常量进行的调用都会被替换为相应的浮点返回值。

```
<<Floating-point Inline Functions>>+=
inline constexpr Float gamma(int n) {
    return (n * MachineEpsilon) / (1 - n * MachineEpsilon);
}
```

使用 $gamma$ 记号，我们对四个值求和的第一种写法的误差界为

#align(center)[$ abs(a + b) gamma_(3) + abs(c) gamma_(2) + abs(d) gamma_(1) . $]

这种方法的一个优点是，$(1 ± epsilon.alt_(upright(m)))^(n)$ 项的商也可以用 $gamma$ 函数来界定。给定

#align(center)[$ frac((1 ± epsilon.alt_(upright(m)))^(m), (1 ± epsilon.alt_(upright(m)))^(n)) , $]

该区间以 $(1 ± gamma_(m + n))$ 为界。因此，$gamma$ 可用于通过相除把等式两边的 $epsilon.alt_(upright(m))$ 项归并到一边；这在后面的一些推导中会很有用。（注意，由于 $(1 ± epsilon.alt_(upright(m)))$ 项表示区间，将它们相消是不正确的：

#align(center)[$ frac((1 ± epsilon.alt_(upright(m)))^(m), (1 ± epsilon.alt_(upright(m)))^(n)) ≠ (1 ± epsilon.alt_(upright(m)))^(m - n) ; $]

必须改用 $gamma_(m + n)$ 界。）

对于本身带有一定误差的输入，考察这些误差如何在各种初等算术运算中传递是很有启发性的。给定两个值 $a (1 ± gamma_(i))$ 和 $b (1 ± gamma_(j))$，它们各自带有此前运算累积的误差，考虑它们的乘积。根据 $⊗$ 的定义，结果位于如下区间内：

#align(center)[$ a (1 ± gamma_(i)) ⊗ b (1 ± gamma_(j)) ∈ a b (1 ± gamma_(i + j + 1)) , $]

其中我们用到了关系式 $(1 ± gamma_(i)) (1 ± gamma_(j)) ∈ (1 ± gamma_(i + j))$，它可直接由式 (6.23) 得到。

该结果的相对误差以下式为界

#align(center)[$ abs(frac(a b gamma_(i + j + 1), a b)) = gamma_(i + j + 1) , $]

因此最终误差在乘积值处不超过大约 $(i + j + 1) / 2$ ulp——考虑到乘法运算所带入的误差，这已经是我们所能期望的最好结果了。（除法的情况同样良好。）

遗憾的是，对于加法和减法，相对误差有可能大幅增加。使用与上面相同的操作数定义，考虑

#align(center)[$ a (1 ± gamma_(i)) ⊕ b (1 ± gamma_(j)) , $]

它位于区间 $a (1 ± gamma_(i + 1)) + b (1 ± gamma_(j + 1)) ,$ 内，因此绝对误差以 $abs(a) gamma_(i + 1 + abs(b) gamma_(j + 1))$ 为界。

如果 $a$ 和 $b$ 符号相同，那么绝对误差以 $abs(a + b) gamma_(i + j + 1)$ 为界，相对误差在计算值附近约为 $(i + j + 1) / 2$ ulp。

然而，如果 $a$ 和 $b$ 符号不同（或者等价地说，符号相同但执行的是减法），那么相对误差可能会相当高。考虑 $a ≈ -b$ 的情形：相对误差为

#align(center)[$ frac(abs(a) gamma_(i + 1) + abs(b) gamma_(j + 1), a + b) ≈ frac(2 abs(a) gamma_(i + j + 1), a + b) . $]

分子的量级与原始值 $abs(a)$ 成正比，却除以一个非常小的数，因此相对误差相当高。这种相对误差的大幅增加被称为#emph[灾难性抵消]（catastrophic cancellation）。等价地，我们可以从以下事实理解这个问题：绝对误差是以 $abs(a)$ 的量级来衡量的，但它所对应的却是一个远小于 $a$ 的值。

==== 运行误差分析

除了用代数方法推导误差界之外，我们还可以在执行某些计算的过程中让计算机替我们完成这项工作。这种方法被称为#emph[运行误差分析]（running error analysis）。其背后的思想很简单：每次执行浮点运算时，我们都根据式 (6.20) 计算出界定其真实值的区间。

B.2.15 节中定义的 #raw("Interval") 类提供了这一功能。#raw("Interval") 类还能跟踪浮点运算中的舍入误差，即使初始值都不是区间，它也很有用。虽然以这种方式计算误差界的运行时开销高于直接使用推导出的误差界表达式，但当推导变得过于繁琐时，它会带来便利。

=== 6.8.2 保守的光线—包围盒求交

浮点舍入误差可能导致光线—包围盒求交测试漏掉光线确实与包围盒相交的情况。虽然光线—包围盒求交测试偶尔产生假阳性是可以接受的，但我们希望绝不漏掉任何相交——正确处理这一点对于 7.3 节中 #raw("BVHAggregate") 加速结构的正确性非常重要，以确保不会漏掉有效的光线—图元求交。6.1.2 节介绍的光线—包围盒测试基于一系列光线—平板求交计算，以找到光线进入包围盒处的参数 $t_(upright("min"))$ 以及离开处的 $t_(upright("max"))$。若 $t_(upright("min")) < t_(upright("max"))$，则光线穿过该包围盒；否则未命中。在使用浮点运算时，计算出的 $t$ 值可能带有误差——如果计算得到的 $t_(upright("min"))$ 值纯粹由于舍入误差而大于 $t_(upright("max"))$，求交测试就会错误地返回未命中的结果。

回顾一下，求光线与垂直于 $x$ 轴、过点 $x$ 的平面的交点的 $t$ 值的计算式为 $t = (x - upright(o)_(x)) / bold(d)_(x)$。将其表示为浮点计算并应用式 (6.19)，我们得到

#align(center)[$ t = (x - upright(o)_(x)) ⊗ (1 ⊘ bold(d)_(x)) ∈ frac(x - upright(o)_(x), bold(d)_(x)) (1 ± epsilon.alt)^(3) , $]

因此

#align(center)[$ frac(x - upright(o)_(x), bold(d)_(x)) ∈ t (1 ± gamma_(3)) . $]

计算结果 $t$ 与精确结果之差以 $gamma_(3) abs(t)$ 为界。

如果我们考虑围绕计算出的 $t$ 值的区间，这些区间界定了 $t$ 的真实值，那么我们所关心的情况是这些区间发生重叠的情况；如果它们不重叠，那么对计算值的比较将给出正确的结果（图 6.41）。如果区间确实重叠，就不可能知道 $t$ 值的真实顺序。在这种情况下，在执行比较之前将 $t_(upright("max"))$ 增加两倍的误差界 $2 gamma_(3) t_(upright("max"))$，可以确保我们在这种情况下保守地返回真。

#figure(
  [
#image("/figures/Shapes__pha06f41.svg", width: 141.8pt)
  ],
  caption: [图 6.41：如果计算出的 $t_(upright("min"))$ 和 $t_(upright("max"))$ 值的误差界重叠，比较 $t_(upright("min")) < t_(upright("max"))$ 可能无法表明光线是否击中了包围盒。在这种情况下，保守地返回真比错过一次求交更好。将 $t_(upright("max"))$ 扩展其两倍误差界可以确保该比较是保守的。],
  numbering: none,
  gap: 8pt,
)

现在我们可以定义第 6.1.2 节中光线–包围盒测试的片段，该片段进行这一调整。

```
<<Update tFar to ensure robust ray–bounds intersection>>=
tFar *= 1 + 2 * gamma(3);
```

#raw("Bounds3::IntersectP()") 方法的片段 \<\<Update #raw("tMax") and #raw("tyMax") to ensure robust bounds intersection\>\> 和 \<\<Update #raw("tzMax") to ensure robust bounds intersection\>\> 与之类似，因此此处不再列出。

=== 6.8.3 精确的二次判别式

回顾第 6.2.2 节和第 6.3.2 节，光线与球体或圆柱体的求交涉及求二次方程的零点，这需要计算其判别式 $b^(2) - 4 a c$。如果判别式按原式计算，那么当球体远离光线原点时，$b^(2) ≈ 4 a c$，会发生灾难性抵消。由于判别式两项的大小与球体和光线原点之间距离的#emph[平方]相关，这一问题会更加严重。即使是远离球体、根本不可能击中球体的光线，也可能计算出恰好等于零的判别式，导致求交代码报告无效的交点。参见图 6.42，它表明这种误差在实践中可能意义重大。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Shapes__sphere-ortho-traditional.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 传统判别式])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Shapes__sphere-ortho-better.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 更精确的判别式])),
)
  ],
  caption: [图 6.42：减少光线–球体求交判别式计算误差的效果。单位球体，使用正交投影从 400 单位远处的相机观察。(a) 如果二次判别式按通常方式计算，数值误差会导致边缘处的交点被遗漏。在找到的交点中，纹理线条的摆动明显体现了这种不准确。(b) 采用本节所述的更精确的公式，球体被正确渲染。（使用改进的判别式，这样的球体可以平移到距正交相机约 7500 单位远处，仍然能够被准确渲染。）],
  numbering: none,
  gap: 8pt,
)

通过代数方法重写判别式的计算，可以以更高的精度计算它。首先，如果我们将二次判别式重写为

#align(center)[$ b^(2) - 4 a c = 4 a (frac(b^(2), 4 a) - c) $]

然后将式 (6.3) 中 $a$、$b$ 和 $c$ 的值代入括号内的各项，我们得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, , 4 a (frac(4 (bold(o) ⋅ bold(d))^(2), 4 (bold(d) ⋅ bold(d))) - ((bold(o) ⋅ bold(o)) - r^(2))); =, 4 a ([(bold(o) ⋅ hat(bold(d)))^(2) - (bold(o) ⋅ bold(o))] + r^(2)) ,) $, text(size: 8.5pt)[( 6.24 )])

其中我们将从 $(0 , 0 , 0)$ 指向光线原点的向量记为 $bold(o)$，而 $hat(bold(d))$ 是光线的归一化方向。

现在考虑将 $bold(o)$ 分解为两个向量 $bold(d)_(⊤)$ 和 $bold(d)_(∥)$ 之和，其中 $bold(d)_(∥)$ 平行于 $hat(bold(d))$，$bold(d)_(⊤)$ 垂直于它。这些向量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, bold(d)_(∥), = (bold(o) ⋅ hat(bold(d))) hat(bold(d)); bold(d)_(⊤), = bold(o) - bold(d)_(∥) = bold(o) - (bold(o) ⋅ hat(bold(d))) hat(bold(d)) .) $, text(size: 8.5pt)[( 6.25 )])

这三个向量构成一个直角三角形，因此 $‖ bold(o) ‖^(2) = ‖ bold(d)_(⊤) ‖^(2) + ‖ bold(d)_(∥) ‖^(2)$。应用式 (6.25)，

#align(center)[$ mat(delim: #none, align: #left, (bold(o) ⋅ bold(o)), = ‖ bold(o) - bold((bold(o) ⋅ hat(bold(d)))) hat(bold(d)) ‖^(2) + (bold(o) ⋅ hat(bold(d)))^(2) ‖ hat(bold(d)) ‖^(2); , = ‖ bold(o) - bold((bold(o) ⋅ hat(bold(d)))) hat(bold(d)) ‖^(2) + (bold(o) ⋅ hat(bold(d)))^(2) .) $]

重新整理各项得到

#align(center)[$ (bold(o) ⋅ hat(bold(d)))^(2) - (bold(o) ⋅ bold(o)) = - ‖ bold(o) - bold((bold(o) ⋅ hat(bold(d)))) hat(bold(d)) ‖^(2) . $]

用式 (6.3) 中球体二次项系数来表示右侧，得到

#align(center)[$ (bold(o) ⋅ hat(bold(d)))^(2) - (bold(o) ⋅ bold(o)) = - ‖ bold(o) - frac(b, 2 a) bold(d) ‖^(2) . $]

注意，左侧等于式 (6.24) 中方括号内的那一项。

以这种方式计算该项可以将 $c$ 从判别式中消去，这带来了极大的好处，因为它的大小与到原点的距离的平方成正比，精度相应地受限。在下面的实现中，我们利用判别式现在是平方值之差这一事实，并使用恒等式 $x^(2) - y^(2) = (x + y) (x - y)$ 来减小中间值的大小，从而进一步减少误差。

```
<<Compute sphere quadratic discriminant discrim>>=
Vector3fi v(oi - b / (2 * a) * di);
Interval length = Length(v);
Interval discrim = 4 * a * (Interval(radius) + length) *
                           (Interval(radius) - length);
if (discrim.LowerBound() < 0)
    return {};
```

有人可能会问：既然我们可以使用 #raw("DifferenceOfProducts()") 函数来计算判别式（假定误差很低），为什么要费这么大的周折？原因在于这并不是等价的选择：值 $a$、$b$ 和 $c$ 本身已经存在舍入误差。反过来，如果 #raw("DifferenceOfProducts()") 的输入本身已经不准确，那么它计算出的结果也会不准确。$c = upright(o)_(x)^(2) + upright(o)_(y)^(2) + upright(o)_(z)^(2) - r^(2)$ 的问题尤其严重，因为它是两个正值之差，容易发生灾难性抵消。

类似的推导可以为圆柱体得到更精确的判别式。

```
<<Compute cylinder quadratic discriminant discrim>>=
Interval f = b / (2 * a);
Interval vx = oi.x - f * di.x, vy = oi.y - f * di.y;
Interval length = Sqrt(Sqr(vx) + Sqr(vy));
Interval discrim = 4 * a * (Interval(radius) + length) *
                           (Interval(radius) - length);
if (discrim.LowerBound() < 0)
    return {};
```

=== 6.8.4 鲁棒的三角形求交

第 6.5.3 节中描述的光线–三角形求交算法的细节经过了精心设计，以避免光线错误地穿过两个相邻三角形共享的边或顶点而不产生交点的情况。恰如其分的是，具有这种保证的求交算法被称为#emph[水密（watertight）]的。

回顾一下，该算法基于将三角形顶点变换到一个坐标系中，该坐标系以光线原点为原点，光线方向沿 $+ z$ 轴对齐。虽然将顶点位置变换到该坐标系时可能会引入舍入误差，但这一误差并不影响求交测试的水密性，因为相同的变换被应用于所有三角形。（此外，这一误差非常小，因此不会显著影响计算出的交点的精度。）

给定该坐标系中的顶点后，在点 $(0 , 0)$ 处求式 (6.5) 中定义的三个边函数的值；相应的表达式即式 (6.6)，相当直观。该算法鲁棒性的关键在于，使用浮点运算时，边函数求值能够保证符号的正确性。一般而言，我们有

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ (a ⊗ b) - (c ⊗ d) . $, text(size: 8.5pt)[( 6.26 )])

首先，注意如果 $a b = c d$，那么即使使用浮点数，式 (6.26) 也会精确地求值为零。因此我们只需要证明：如果 $a b > c d$，则 $(a ⊗ b) - (c ⊗ d)$ 永远不会为负。如果 $a b > c d$，那么 $(a ⊗ b)$ 必须大于或等于 $(c ⊗ d)$。相应地，它们的差必须大于或等于零。（这两个性质都源于这样的事实：浮点算术运算都被舍入到最接近的可表示浮点值。）

如果边函数的值为零，则无法判断它是精确为零，还是一个很小的正值或负值被舍入为零。在这种情况下，片段 \<\<Fall back to double-precision test at triangle edges\>\> 会用双精度重新计算边函数；可以证明，在输入为 32 位浮点数的情况下，将精度加倍足以精确区分这些情形。

这一额外防范措施带来的开销极小：在一个包含 8800 万次光线求交测试的基准测试中，需要使用双精度回退的情况不足 0.0000023%。

=== 6.8.5 界定交点误差

我们可以运用本节介绍的舍入误差分析工具，推导光线与形状交点计算结果绝对误差的保守界，从而构造出保证包含实际表面上某个交点的包围盒（图 6.43）。这些包围盒是第 6.8.6 节将要介绍的派生光线原点生成算法的基础。

#figure(
  [
#image("/figures/Shapes__pha06f43.svg", width: 88.0pt)
  ],
  caption: [图 6.43：#raw("pbrt") 中的形状求交算法会计算出一个交点，图中以二维情况下的实心圆表示。该点的绝对误差由 $delta_(x)$ 和 $delta_(y)$ 限定，因此可以在该点周围得到一个很小的包围盒。由于这些界是保守的，我们知道表面上的实际交点（空心圆）必定位于该包围盒内的某处。],
  numbering: none,
  gap: 8pt,
)

首先考察传统交点计算方法中的误差来源是很有启发意义的。在光线追踪中，通常先求解参数化光线方程 $upright(o) + t bold(d)$，得到光线与表面相交时的参数值 $t_(upright("hit"))$，然后通过 $upright(p) = upright(o) + t_(upright("hit")) bold(d)$ 计算命中点 $upright(p)$。如果 $t_(upright("hit"))$ 带有一定误差 $delta_(t)$，那么就可以限定所计算交点的误差。例如，考虑 $x$ 坐标，有

#align(center)[$ mat(delim: #none, align: #left, x, = upright(o)_(x) ⊕ (t_(upright("hit")) ± delta_(t)) ⊗ bold(d)_(x); , ∈ upright(o)_(x ⊕ (t_(upright("hit")) ± delta_(t)) bold(d)_(x) (1 ± gamma_(1))); , ⊂ upright(o)_(x) (1 ± gamma_(1)) + (t_(upright("hit")) ± delta_(t)) bold(d)_(x) (1 ± gamma_(2)); , = upright(o)_(x) + t_(upright("hit")) bold(d)_(x) + [± upright(o)_(x) gamma_(1) ± delta_(t) bold(d)_(x) ± t_(upright("hit")) bold(d)_(x) gamma_(2) ± delta_(t) bold(d)_(x) gamma_(2)] .) $]

误差项（方括号内）的上界为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ gamma_(1) abs(upright(o)_(x)) + delta_(t) (1 + gamma_(2)) abs(bold(d)_(x)) + gamma_(2) abs(t_(upright("hit")) bold(d)_(x)) . $, text(size: 8.5pt)[( 6.27 )])

从式 (6.27) 可以看出两点：第一，对计算所得交点的误差有贡献的各项（$upright(o)_(x)$、$bold(d)_(x)$ 和 $t_(upright("hit")) bold(d)_(x)$）的量级可能与交点本身的量级相差很大。因此，计算交点时存在发生灾难性相消的风险。第二，光线求交算法通常要执行数十次浮点运算来计算 $t$ 值，这又意味着我们可以预期 $delta_(t)$ 的量级至少为 $gamma_(n) t$，其中 $n$ 为几十，并且由于灾难性相消，还可能大得多。

这些项中的每一项都可能给计算所得的点 $x$ 引入相当大的误差。下面我们将介绍更好的方法。

==== 重投影：二次曲面

我们希望以仅有几个 ulp 的误差可靠地计算表面交点，而不是像使用参数化光线方程计算交点那样，产生大出若干个数量级的误差。此前，Woo 等人（1996）针对光线与多边形的求交，建议将第一次计算出的交点作为起点，再进行一次光线与平面的求交。根据式 (6.27) 中的界可以看出，为什么第二个交点通常会比第一个更接近表面：沿第二条光线的 $t_(upright("hit"))$ 值将非常接近零，因此 $t_(upright("hit"))$ 的绝对误差量级会很小，于是将这个值代入参数化光线方程，得到的点就会非常接近表面（图 6.44）。此外，光线原点与交点的量级相近，因此 $gamma_(1) abs(upright(o)_(x))$ 项不会引入太多额外误差。

#figure(
  [
#image("/figures/Shapes__pha06f44.svg", width: 63.8pt)
  ],
  caption: [图 6.44：通过再次求交提高计算所得交点的精度。给定一条光线和一个表面，先用光线方程计算出一个初始交点（实心圆）。由于舍入误差，该点可能相当不精确，但可以将它用作第二次光线与形状求交的原点。由第二次求交计算出的交点（空心圆）会接近表面得多，不过由于第一次计算所得交点存在误差，它仍可能相对真实交点发生偏移。],
  numbering: none,
  gap: 8pt,
)

尽管用这种方法计算出的第二个交点更接近表面所在的平面，但由于第一次计算所得交点存在误差，它仍会产生偏移。光线原点离交点越远（因而 $t_(upright("hit"))$ 的绝对误差越大），这种误差就越大。即便存在这种误差，该方法仍有其价值：计算所得的交点即使偏离了理论上最精确的交点，只要非常接近实际表面，通常仍优于一个位于表面上方或下方一段距离的点（而且后者很可能也偏离最精确的交点较远）。

另一种有效的方法是通过将计算所得的交点重投影到表面上来提高其精度，而不必执行完整的再次求交计算；后者不仅计算代价可能很高，而且计算出的 $t$ 值仍会存在误差。这些重投影点的误差界通常非常小。（需要注意的是，这些重投影误差界并未涵盖原始交点 $upright(p)$ 中已有的切向误差；这里的主要目标是检测可能使重投影点 $upright(p)'$ 落入表面下方的误差。）

考虑光线与球求交：给定一个计算所得的交点（例如由光线方程求得）$upright(p)$，球心位于原点、半径为 $r$，我们可以按球半径与该计算点到原点距离之比对该点进行缩放，从而将它重投影到球面上，并按如下方式计算新点 $upright(p)' = (x' , y' , z')$

#align(center)[$ x' = x frac(r, sqrt(x^(2) + y^(2) + z^(2))) , $]

依此类推。浮点计算为

#align(center)[$ mat(delim: #none, align: #left, x', = x ⊗ r ⊘ mono("sqrt") ((x ⊗ x) ⊕ (y ⊗ y) ⊕ (z ⊗ z)); , ∈ frac(x r (1 ± epsilon.alt_(upright(m)))^(2), sqrt(x^(2) (1 ± epsilon.alt_(upright(m)))^(3) + y^(2) (1 ± epsilon.alt_(upright(m)))^(3) + z^(2) (1 ± epsilon.alt_(upright(m)))^(2)) (1 ± epsilon.alt_(upright(m)))); , ⊂ frac(x r (1 ± gamma_(2)), sqrt(x^(2) (1 ± gamma_(3)) + y^(2) (1 ± gamma_(3)) + z^(2) (1 ± gamma_(2))) (1 ± gamma_(1))) .) $]

由于 $x^(2)$、$y^(2)$ 和 $z^(2)$ 都为正，平方根中的各项可以共用同一个 $gamma$ 项，因此有

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, x', ∈ frac(x r (1 ± gamma_(2)), sqrt((x^(2) + y^(2) + z^(2)) (1 ± gamma_(4))) (1 ± gamma_(1))); , = frac(x r (1 ± gamma_(2)), sqrt((x^(2) + y^(2) + z^(2))) sqrt((1 ± gamma_(4))) (1 ± gamma_(1))); , ⊂ frac(x r, sqrt((x^(2) + y^(2) + z^(2)))) (1 ± gamma_(5)); , = x' (1 ± gamma_(5)) .) $, text(size: 8.5pt)[( 6.28 )])

因此，重投影后的 $x$ 坐标的绝对误差以 $gamma_(5) abs(x')$ 为界（$y'$ 和 $z'$ 同理），因而在每个维度上，它与球面上某一点的偏差不超过 2.5 个 ulp。

下面是用于重投影 #raw("Sphere") 形状交点的代码片段。

```
<<Refine sphere intersection point>>=
pHit *= radius / Distance(pHit, Point3f(0, 0, 0));
```

这些误差界由式 (6.28) 得出。

```
<<Compute error bounds for sphere intersection>>=
Vector3f pError = gamma(5) * Abs((Vector3f)pHit);
```

其他二次曲面的重投影算法和误差界也可以类似地定义。例如，对于沿 $z$ 轴的圆柱，只需重投影 $x$ 和 $y$ 坐标，而 $x$ 和 $y$ 的误差界结果仅为它们量级的 $gamma_(3)$ 倍。

```
<<Refine cylinder intersection point>>=
Float hitRad = std::sqrt(Sqr(pHit.x) + Sqr(pHit.y));
pHit.x *= radius / hitRad;
pHit.y *= radius / hitRad;
```

```
<<Compute error bounds for cylinder intersection>>=
Vector3f pError = gamma(3) * Abs(Vector3f(pHit.x, pHit.y, 0));
```

圆盘形状尤其简单；我们只需设置该点的 $z$ 坐标，使其位于圆盘所在的平面上。

```
<<Refine disk intersection point>>=
pHit.z = height;
```

这样便得到一个误差为零的点；它恰好位于圆盘表面上。

```
<<Compute error bounds for disk intersection>>=
Vector3f pError(0, 0, 0);
```

二次曲面的 #raw("Sample()") 方法也使用重投影。例如，#raw("Sphere") 的面积采样方法基于 #raw("SampleUniformSphere()")，而后者使用 #raw("std::sin()") 和 #raw("std::cos()")。因此，计算所得的 #raw("pObj") 值的误差界取决于这些函数的精度。通过将采样点重投影到球面上，就可以使用前面由式 (6.28) 推导出的误差界，而无需担心这些函数的精度。

```
<<Reproject pObj to sphere surface and compute pObjError>>=
pObj *= radius / Distance(pObj, Point3f(0, 0, 0));
Vector3f pObjError = gamma(5) * Abs((Vector3f)pObj);
```

同样的问题和解决方案也适用于圆柱采样。

```
<<Reproject pObj to cylinder surface and compute pObjError>>=
Float hitRad = std::sqrt(Sqr(pObj.x) + Sqr(pObj.y));
pObj.x *= radius / hitRad;
pObj.y *= radius / hitRad;
Vector3f pObjError = gamma(3) * Abs(Vector3f(pObj.x, pObj.y, 0));
```

==== 参数求值：三角形

另一种计算形状表面附近精确交点的有效方法是利用形状的参数表示。例如，6.5.3 节中的三角形求交算法会计算三个边函数值 $e_(0)$、$e_(1)$ 和 $e_(2)$，并在三者符号相同时报告相交。这些值可用于求重心坐标

#align(center)[$ b_(i) = frac(e_(i), e_(0) + e_(1) + e_(2)) . $]

三角形顶点处的属性 $v_(i)$（包括顶点位置）可以通过下式在整个三角形面上进行插值

#align(center)[$ v' = b_(0) v_(0) + b_(1) v_(1) + b_(2) v_(2) . $]

我们可以证明，以这种方式对顶点位置进行插值会得到一个非常接近三角形表面的点。首先考虑预计算 $e_(i)$ 之和的倒数：

#align(center)[$ mat(delim: #none, align: #left, d, = 1 ⊘ (e_(0) ⊕ e_(1) ⊕ e_(2)); , ∈ frac(1, (e_(0) + e_(1)) (1 ± epsilon.alt_(upright(m)))^(2) + e_(2) (1 ± epsilon.alt_(upright(m)))) (1 ± epsilon.alt_(upright(m))) .) $]

由于存在交点时所有 $e_(i)$ 符号相同，我们可以合并 $e_(i)$ 项，并保守地给出 $d$ 的界：

#align(center)[$ mat(delim: #none, align: #left, d, ∈ frac(1, (e_(0) + e_(1) + e_(2)) (1 ± epsilon.alt_(upright(m)))^(2)) (1 ± epsilon.alt_(upright(m))); , ⊂ frac(1, e_(0) + e_(1) + e_(2)) (1 ± gamma_(3)) .) $]

如果现在考虑与边函数值对应的三角形位置 $x$ 坐标的插值，我们有

#align(center)[$ mat(delim: #none, align: #left, x', = ((e_(0) ⊗ x_(0)) ⊕ (e_(1) ⊗ x_(1)) ⊕ (e_(2) ⊗ x_(2))) ⊗ d; , ∈ (e_(0) x_(0) (1 ± epsilon.alt_(upright(m)))^(3) + e_(1) x_(1) (1 ± epsilon.alt_(upright(m)))^(3) + e_(2) x_(2) (1 ± epsilon.alt_(upright(m)))^(2)) d (1 ± epsilon.alt_(upright(m))); , ⊂ (e_(0) x_(0) (1 ± gamma_(4)) + e_(1) x_(1) (1 ± gamma_(4)) + e_(2) x_(2) (1 ± gamma_(3))) d .) $]

利用 $d$ 上的界，

#align(center)[$ mat(delim: #none, align: #left, x, ∈ frac(e_(0) x_(0) (1 ± gamma_(7)) + e_(1) x_(1) (1 ± gamma_(7)) + e_(2) x_(2) (1 ± gamma_(6)), e_(0) + e_(1) + e_(2)); , = b_(0) x_(0) (1 ± gamma_(7)) + b_(1) x_(1) (1 ± gamma_(7)) + b_(2) x_(2) (1 ± gamma_(6)) .) $]

于是，我们最终可以看到，计算得到的 $x'$ 值的绝对误差位于区间

#align(center)[$ ± b_(0) x_(0) gamma_(7) ± b_(1) x_(1) gamma_(7) ± b_(2) x_(2) gamma_(7) , $]

其上界为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ gamma_(7) (abs(b_(0) x_(0)) + abs(b_(1) x_(1)) + abs(b_(2) x_(2))) . $, text(size: 8.5pt)[( 6.29 )])

（注意，$b_(2) x_(2)$ 项本可以带一个 $gamma_(6)$ 因子而不是 $gamma_(7)$，但两者差异非常小，因此我们选择了稍微简洁一点的最终表达式。）$y'$ 和 $z'$ 也有等价的界。

式 (6.29) 使我们能够界定 #raw("Triangle::Intersect()") 中计算出的插值点的误差。

```
<<Compute error bounds pError for triangle intersection>>=
Point3f pAbsSum = Abs(ti.b0 * p0) + Abs(ti.b1 * p1) + Abs(ti.b2 * p2);
Vector3f pError = gamma(7) * Vector3f(pAbsSum);
```

三角形上采样点的界可以用类似方式求得。

```
<<Compute error bounds pError for sampled point on triangle>>=
Point3f pAbsSum = Abs(b[0] * p0) + Abs(b[1] * p1) +
                  Abs((1 - b[0] - b[1]) * p2);
Vector3f pError = Vector3f(gamma(6) * pAbsSum);
```

==== 参数化求值：双线性面片

双线性面片的交点通过求值式 (6.11) 中的双线性函数得到。所执行的计算为

#align(center)[$ [(1 - u) ⊗ ((1 - v) ⊗ upright(p)_(0 , 0) ⊕ v ⊗ upright(p)_(0 , 1))] ⊕ [u ⊗ ((1 - v) ⊗ upright(p)_(1 , 0) ⊕ v ⊗ upright(p)_(1 , 1))] . $]

只考虑 $x$ 坐标，可以发现其误差的界为

#align(center)[$ gamma_(6) abs((1 - u) (1 - v) x_(0 , 0)) + gamma_(5) abs((1 - u) v x_(0 , 1)) + gamma_(5) abs(u (1 - v) x_(1 , 0)) + gamma_(4) abs(u v x_(1 , 1)) . $]

由于 $u$ 和 $v$ 介于 0 和 1 之间，这里我们采用形式如下、更宽松但计算上更高效的界

#align(center)[$ gamma_(6) (abs(x_(0 , 0)) + abs(x_(0 , 1)) + abs(x_(1 , 0)) + abs(x_(1 , 1))) . $]

```
<<Initialize bilinear patch intersection point error pError>>=
Point3f pAbsSum = Abs(p00) + Abs(p01) + Abs(p10) + Abs(p11);
Vector3f pError = gamma(6) * Vector3f(pAbsSum);
```

同样的界也适用于以 #raw("BilinearPatch::Sample()") 方法采样的点。

```
<<Compute pError for sampled bilinear patch left-parenthesis u comma v right-parenthesis >>=
Point3f pAbsSum = Abs(p00) + Abs(p01) + Abs(p10) + Abs(p11);
Vector3f pError = gamma(6) * Vector3f(pAbsSum);
```

==== 参数化求值：曲线

由于 #raw("Curve") 形状会朝向入射光线，因此离开它的光线必须偏移曲线的宽度，以免在该形状重新朝向这些光线时错误地再次与之相交。对于较宽的曲线，这个界相当可观，可能在图像中导致可见的误差。在这种情况下，最好将 #raw("Curve") 形状替换为一个或多个双线性面片。

```
<<Compute error bounds for curve intersection>>=
Vector3f pError(hitWidth, hitWidth, hitWidth);
```

==== 变换的影响

为了界定计算出的交点的误差，最后一个需要处理的细节是变换的影响，变换在应用时会引入额外的舍入误差。

#raw("pbrt") 中的二次曲面 #raw("Shape") 在执行光线与形状求交之前，会将渲染空间的光线变换到物体空间，然后再将计算出的交点变换回渲染空间。这两个变换步骤都会引入舍入误差，必须将其考虑在内，才能在交点周围维持稳健的渲染空间界。

如果可能，最好尽量避免对光线和交点进行坐标系变换。例如，将三角形顶点变换到渲染空间并用渲染空间的光线与之求交，要比把光线变换到物体空间、再把交点变换回渲染空间更好。#footnote[例如，尽管将三角形顶点变换到渲染空间时会引入舍入误差，但该误差并不会增加在计算交点时需要处理的误差。换言之，变换后的顶点可能表示场景的一个受扰动版本，但它们是给定变换下所能得到的最精确的表示。] 变换仍然是有用的——例如对于二次曲面和物体实例化——因此我们将展示如何界定它们引入的误差。

我们将在 #raw("Transform") #raw("operator()") 方法的背景下讨论这些主题，该方法接受一个 #raw("Point3fi")，它是 #raw("Point3") 的变体，对每个坐标使用一个 #raw("Interval")。

```
<<Transform Public Methods>>+=
Point3fi operator()(const Point3fi &p) const {
    Float x = Float(p.x), y = Float(p.y), z = Float(p.z);
    <<Compute transformed coordinates from point (x, y, z)>>
    <<Compute absolute error for transformed point, pError>>
    if (wp == 1)
        return Point3fi(Point3f(xp, yp, zp), pError);
    else
        return Point3fi(Point3f(xp, yp, zp), pError) / wp;
}
```

该方法首先计算点 $(x , y , z)$ 变换后的位置，其中每个坐标都取其在 #raw("p") 中相应区间的中点。实现该计算的片段 \<\<Compute transformed coordinates from point #raw("(x, y, z)")\>\> 此处不再列出；它实现的矩阵/点乘法与 3.10 节中的相同。

接下来计算误差界，同时考虑应用变换时的舍入误差，以及在 #raw("p") 不精确时非空区间的影响。

```
<<Compute absolute error for transformed point, pError>>=
Vector3f pError;
if (p.IsExact()) {
    <<Compute error for transformed exact p>>
} else {
    <<Compute error for transformed approximate p>>
}
```

如果 $(x , y , z)$ 没有累积误差，那么给定一个 $4 × 4$ 非投影变换矩阵，其元素记为 $m_(i , j)$，变换后的坐标 $x'$ 为

#align(center)[$ mat(delim: #none, align: #left, x', = ((m_(0 , 0) ⊗ x) ⊕ (m_(0 , 1) ⊗ y)) ⊕ ((m_(0 , 2) ⊗ z) ⊕ m_(0 , 3)); , ∈ m_(0 , 0) x (1 ± epsilon.alt_(upright(m)))^(3) + m_(0 , 1) y (1 ± epsilon.alt_(upright(m)))^(3) + m_(0 , 2) z (1 ± epsilon.alt_(upright(m)))^(3) + m_(0 , 3) (1 ± epsilon.alt_(upright(m)))^(2); , ⊂ (m_(0 , 0) x + m_(0 , 1) y + m_(0 , 2) z + m_(0 , 3)) + gamma_(3) (± m_(0 , 0) x ± m_(0 , 1) y ± m_(0 , 2) z ± m_(0 , 3)); , ⊂ (m_(0 , 0) x + m_(0 , 1) y + m_(0 , 2) z + m_(0 , 3)) ± gamma_(3) (abs(m_(0 , 0) x) + abs(m_(0 , 1) y) + abs(m_(0 , 2) z) + abs(m_(0 , 3))) .) $]

因此，结果的绝对误差的界为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ gamma_(3) (abs(m_(0 , 0) x) + abs(m_(0 , 1) y) + abs(m_(0 , 2) z) + abs(m_(0 , 3))) . $, text(size: 8.5pt)[( 6.30 )])

变换后的 $y'$ 和 $z'$ 坐标也有类似的界，实现可直接据此得出。

```
<<Compute error for transformed exact p>>=
pError.x = gamma(3) * (std::abs(m[0][0] * x) + std::abs(m[0][1] * y) +
                       std::abs(m[0][2] * z) + std::abs(m[0][3]));
pError.y = gamma(3) * (std::abs(m[1][0] * x) + std::abs(m[1][1] * y) +
                       std::abs(m[1][2] * z) + std::abs(m[1][3]));
pError.z = gamma(3) * (std::abs(m[2][0] * x) + std::abs(m[2][1] * y) +
                       std::abs(m[2][2] * z) + std::abs(m[2][3]));
```

现在考虑点 #raw("p") 带有误差的情形，其在各维度上的误差由 $delta_(x)$、$delta_(y)$ 和 $delta_(z)$ 界定。变换后的 $x$ 坐标由下式给出：

#align(center)[$ x' = (m_(0 , 0) ⊗ (x ± delta_(x)) ⊕ m_(0 , 1) ⊗ (y ± delta_(y))) ⊕ (m_(0 , 2) ⊗ (z ± delta_(z)) ⊕ m_(0 , 3)) . $]

应用浮点加法和乘法的定义及其误差界，我们得到

#align(center)[$ mat(delim: #none, align: #left, x', = m_(0 , 0) (x ± delta_(x)) (1 ± epsilon.alt_(upright(m)))^(3) + m_(0 , 1) (y ± delta_(y)) (1 ± epsilon.alt_(upright(m)))^(3); , + m_(0 , 2) (z ± delta_(z)) (1 ± epsilon.alt_(upright(m)))^(3) + m_(0 , 3) (1 ± epsilon.alt_(upright(m)))^(2) .) $]

改用 $gamma$ 表示后，可以求出绝对误差项的界为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, (gamma_(3) + 1) (abs(m_(0 , 0)) delta_(x)), + abs(m_(0 , 1)) delta_(y) + abs(m_(0 , 2)) delta_(z) ); , + gamma_(3) (abs(m_(0 , 0) x) + abs(m_(0 , 1) y) + abs(m_(0 , 2) z) + abs(m_(0 , 3))) .) $, text(size: 8.5pt)[( 6.31 )])

我们没有收录实现这一计算的代码片段 \<\<Compute error for transformed approximate #raw("p")\>\>，因为它是公式 (6.31) 的直接翻译，代码将近 20 行。

如果使用 #raw("Interval") 类来自动计算误差界，实现这个方法会容易得多。但我们发现，那种方法得到的误差界通常要宽 3–6$×$，并且会使该方法比这里给出的实现慢六倍。鉴于变换在渲染过程中被频繁使用，推导并使用更紧的误差界是值得的。

注意，如果矩阵是投影矩阵，且投影点的齐次 $w$ 坐标不为 1，那么计算误差界的代码就会出错；对于 #raw("pbrt") 对该方法的使用而言，这个小问题目前并不构成影响。

#raw("Transform") 类还提供了变换向量和光线的方法，并返回所得的误差。向量误差界的推导（以及相应的实现）与点的情形非常相似，因此这里也不再收录。

=== 6.8.6 稳健的派生光线起点

计算得到的交点及其误差界为我们提供了一个包围空间中某一区域的小型 3D 盒子。我们知道精确的交点必定位于这个盒子内的某处，因此表面必定穿过这个盒子（至少足以呈现出发生求交的那个点）。（回顾图 6.43。）有了这些盒子，我们就可以放置离开表面的光线起点，使其始终位于表面的正确一侧，从而不会错误地与表面再次求交。当追踪离开交点 $upright(p)$ 的派生光线时，我们会将它们的起点偏移足够远，以确保它们越过误差盒子的边界，从而不会错误地与表面再次求交。

为了确保派生光线的起点确实位于表面的正确一侧，我们沿法线移动足够远，使得垂直于法线的平面位于误差包围盒之外。要理解如何做到这一点，考虑一个位于原点的计算交点，此时过该交点的平面方程为

#align(center)[$ f (x , y , z) = bold(n)_(x) x + bold(n)_(y) y + bold(n)_(z) z . $]

该平面由 $f (x , y , z) = 0$ 隐式定义，法线为 $(bold(n)_(x) , bold(n)_(y) , bold(n)_(z))$。

对于不在平面上的点，平面方程 $f (x , y , z)$ 的值给出了沿法线的偏移量，该偏移量所确定的平面恰好过该点。我们希望求出误差包围盒八个角点上 $f (x , y , z)$ 的最大值；如果将平面向正负两个方向各偏移这个量，就得到两个不与误差盒子相交的平面，它们（在局部上）应分别位于表面的两侧，至少在沿法线偏移后的计算交点处如此（图 6.45）。

#figure(
  [
#image("/figures/Shapes__pha06f45.svg", width: 142.8pt)
  ],
  caption: [图 6.45：给定一个计算交点（实心圆点）、表面法线（箭头）和误差界（矩形），我们计算两个沿法线偏移的平面，其偏移量刚好足以使它们不与误差界相交。这两个平面上沿法线方向距计算交点的点即为派生光线的起点（空心圆点）；根据光线方向从两者中选择其一，使派生光线不会穿过误差包围盒。按此构造，这样的光线不可能错误地与实际表面（粗线）再次求交。],
  numbering: none,
  gap: 8pt,
)

若误差包围盒的八个角点为 $(± delta_(x) , ± delta_(y) , ± delta_(z))$，则 $f (x , y , z)$ 的最大值很容易计算：

#align(center)[$ d = abs(bold(n)_(x)) delta_(x) + abs(bold(n)_(y)) delta_(y) + abs(bold(n)_(z)) delta_(z) . $]

通过沿表面法线偏移来计算派生光线起点的方式有以下几个优点：假设表面在局部是平的（这是一个合理的假设，尤其是在交点误差界如此小的尺度上），沿法线移动使我们能以最短的距离从表面的一侧到达另一侧。一般而言，尽量减小光线起点的偏移距离，对于保持阴影和反射的细节是有利的。

#raw("OffsetRayOrigin()") 是一个实现这一计算的简短函数。

```
<<Ray Inline Functions>>=
Point3f OffsetRayOrigin(Point3fi pi, Normal3f n, Vector3f w) {
    <<Find vector offset to corner of error bounds and compute initial po>>
    <<Round offset point po away from p>>
    return po;
}
```

```
<<Find vector offset to corner of error bounds and compute initial po>>=
Float d = Dot(Abs(n), pi.Error());
Vector3f offset = d * Vector3f(n);
if (Dot(w, n) < 0)
    offset = -offset;
Point3f po = Point3f(pi) + offset;
```

#figure(
  [
#image("/figures/Shapes__pha06f46.svg", width: 96.8pt)
  ],
  caption: [图 6.46：在 #raw("OffsetRayOrigin()") 中计算得到的偏移点 #raw("p+offset") 的舍入值可能落在误差盒子的内部而非其边界上，这进而会带来错误自相交的风险——如果舍入后的点位于表面的错误一侧。将计算点的每个坐标朝远离 #raw("p") 的方向推进一个浮点值，即可确保它位于误差盒子之外。],
  numbering: none,
  gap: 8pt,
)

在计算偏移点时，我们还必须处理舍入误差：当 #raw("offset") 加到 #raw("p") 上时，结果通常需要舍入到最近的浮点值。这样它可能被向下舍向 #raw("p")，使得所得的点位于误差盒子的内部而非其边界上（图 6.46）。因此，这里将偏移点朝远离 #raw("p") 的方向舍入，以确保它不在盒子内部。#footnote[细心的读者现在可能会问：计算传入该函数的误差界时，舍入误差会有什么影响。确实，这些误差界也应当以向正无穷方向舍入的方式计算。我们忽略这一问题，期望这里额外偏移一个 ulp 就足以覆盖该误差。]

另一种做法是将浮点舍入模式设置为向正无穷或负无穷舍入（取决于数值的符号）。在许多处理器上，改变舍入模式的代价相当高，因此我们这里只是将浮点值移动一个 ulp。这有时会使一个已经在误差盒子之外的值稍微更靠外一些，但由于浮点数的间隔非常小，这在实践中不构成问题。

```
<<Round offset point po away from p>>=
for (int i = 0; i < 3; ++i) {
    if (offset[i] > 0)      po[i] = NextFloatUp(po[i]);
    else if (offset[i] < 0) po[i] = NextFloatDown(po[i]);
}
```

为方便起见，#raw("Interaction") 通过两个方法提供了这一功能，它们使用其存储的位置和表面法线来执行光线偏移计算。第一个方法接受一个光线方向，与独立的 #raw("OffsetRayOrigin()") 函数类似。

```
<<Interaction Public Methods>>+=
Point3f OffsetRayOrigin(Vector3f w) const {
    return pbrt::OffsetRayOrigin(pi, n, w);
}
```

第二个方法接受一个表示光线目标位置的参数，用于计算方向 #raw("w") 并传给第一个方法。

```
<<Interaction Public Methods>>+=
Point3f OffsetRayOrigin(Point3f pt) const {
    return OffsetRayOrigin(pt - p());
}
```

#raw("Ray") 类还有一些辅助函数，用于生成离开交点并考虑了这些偏移的光线。

```
<<Ray Inline Functions>>+=
Ray SpawnRay(Point3fi pi, Normal3f n, Float time, Vector3f d) {
    return Ray(OffsetRayOrigin(pi, n, d), d, time);
}
```

```
<<Ray Inline Functions>>+=
Ray SpawnRayTo(Point3fi pFrom, Normal3f n, Float time, Point3f pTo) {
    Vector3f d = pTo - Point3f(pFrom);
    return SpawnRay(pFrom, n, time, d);
}
```

要生成连接两个点的光线，需要在计算两点之间的向量之前，先对两个端点都进行偏移。

```
<<Ray Inline Functions>>+=
Ray SpawnRayTo(Point3fi pFrom, Normal3f nFrom, Float time, Point3fi pTo,
               Normal3f nTo) {
    Point3f pf = OffsetRayOrigin(pFrom, nFrom,
                                 Point3f(pTo) - Point3f(pFrom));
    Point3f pt = OffsetRayOrigin(pTo, nTo, pf - Point3f(pTo));
    return Ray(pf, pt - pf, time);
}
```

我们还可以实现 #raw("Interaction") 的方法来生成离开交点的光线。

```
<<Interaction Public Methods>>+=
RayDifferential SpawnRay(Vector3f d) const {
    return RayDifferential(OffsetRayOrigin(d), d, time, GetMedium(d));
}
```

```
<<Interaction Public Methods>>+=
Ray SpawnRayTo(Point3f p2) const {
    Ray r = pbrt::SpawnRayTo(pi, n, time, p2);
    r.medium = GetMedium(r.d);
    return r;
}
```

接受 #raw("Interaction") 的 #raw("Interaction::SpawnRayTo()") 变体与之类似，此处不再收录。

#raw("ShapeSampleContext") 类还提供了 #raw("OffsetRayOrigin()") 和 #raw("SpawnRay()") 辅助方法，它们与我们在 #raw("Interaction") 中添加的方法相对应。它们的实现基本相同，因此这里不再收录。

到目前为止，我们所采用的方法解决了光线离开表面时其起点处的浮点误差问题；对于射向面光源的阴影光线，还存在一个相关问题：我们希望找出与光源附近且确实遮挡光源的形状之间的任何交点，同时避免错误地报告与光源表面的交点。遗憾的是，我们的实现并未解决这个问题，因此将阴影光线的 #raw("tMax") 值设为略小于 1，使其在到达光源表面之前停止。

```
<<Mathematical Constants>>=
constexpr Float ShadowEpsilon = 0.0001f;
```

为了保证派生光线起点的稳健性，还必须处理最后一个问题：执行变换时引入的误差。假设某条光线在一个坐标系中的起点经过谨慎计算，位于某个表面的正确一侧；将该光线变换到另一个坐标系时，变换后的起点可能会产生误差，导致它不再位于其出发表面的正确一侧。

因此，每当使用 #raw("Transform::operator()") 的 #raw("Ray") 变体（已在第 3.10.4 节中实现）对光线进行变换时，都会将其起点推进到该变换所引入误差的界限处。这样可以保守地确保起点仍然位于其出发表面的正确一侧，如果存在这样的表面。

```
<<Offset ray origin to edge of error bounds and compute tMax>>=
if (Float lengthSquared = LengthSquared(d); lengthSquared > 0) {
    Float dt = Dot(Abs(d), o.Error()) / lengthSquared;
    o += d * dt;
    if (tMax)
        *tMax -= dt;
}
```

=== 6.8.7 避免与光线起点后方的表面相交

对计算所得交点位置的误差进行界定，使我们能够计算出保证位于表面正确一侧的光线起点，从而确保具有无限精度的光线不会错误地与它正在离开的表面相交。然而，还必须处理第二个舍入误差来源：为光线与形状的交点计算出的参数 $t$ 值中的误差。舍入误差可能导致求交算法为交点计算出一个 $t > 0$ 值，即使实际交点的 $t$ 值为负（因而应当被忽略）。

可以证明，有些求交测试算法总会返回符号正确的 $t$ 值；这是最理想的情况，因为无需进一步计算来界定所得 $t$ 值的实际误差。例如，考虑光线与轴对齐平板的求交计算：$t = (x - upright(o)_(x)) ⊘ bold(d)_(x)$。IEEE 浮点标准保证，如果 $a > b$，那么 $a - b ≥ 0$（并且如果 $a < b$，那么 $a - b ≤ 0$）。要理解其中原因，请注意，如果 $a > b$，那么实数 $a - b$ 必定大于零。将其舍入为浮点数时，结果只能是零或正浮点数；负浮点数不可能成为最接近的浮点数。其次，浮点除法会返回正确的符号；这两点共同保证了计算所得 $t$ 值的符号是正确的。（或者保证 $t = 0$，但这种情况没有问题，因为我们的求交测试经过谨慎选择，为 $t > 0$。）

对于基于 #raw("Interval") 类的形状求交例程，最终计算出的 $t$ 值已经带有关联的误差界，因此无需进一步计算即可执行此测试。参见第 6.2.2 节中片段 \<\<Check quadric shape #raw("t0") and #raw("t1") for nearest intersection\>\> 的定义。

==== 三角形

#raw("Interval") 会带来计算开销；对于更常用且更重视高效求交代码的形状，我们希望避免这种开销。对于这些形状，可以推导出易于计算且保守的误差界，用于界定计算所得的 $t$ 值。第 6.5.3 节中的光线—三角形求交算法通过计算三个边函数值 $e_(i)$，并用它们对变换后的顶点 $z$ 坐标计算重心加权和，得到最终的 $t$ 值，$z_(i)$：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ t = frac(e_(0) z_(0) + e_(1) z_(1) + e_(2) z_(2), e_(0) + e_(1) + e_(2)) . $, text(size: 8.5pt)[( 6.32 )])

通过依次界定这些项中的误差以及最终 $t$ 值中的误差，我们可以保守地检查该值是否为正。

```
<<Ensure that computed triangle t is conservatively greater than zero>>=
<<Compute
delta Subscript z








 term for triangle
t






 error bounds>>
<<Compute
delta Subscript x








 and
delta Subscript y








 terms for triangle
t






 error bounds>>
<<Compute
delta Subscript e








 term for triangle
t






 error bounds>>
<<Compute
delta Subscript t








 term for triangle
t






 error bounds and check t>>
```

给定一条原点为 $upright(o)$、方向为 $bold(d)$ 的光线 $r$，以及一个三角形顶点 $upright(p)$，投影后的 $z$ 坐标为

#align(center)[$ z = (1 ⊘ bold(d)_(z)) ⊗ (upright(p)_(z) - upright(o)_(z)) . $]

采用通常的方法可以求出，三角形 $upright(p)_(i)$ 的三个顶点各自的 $z_(i)$ 最大误差由 $gamma_(3) abs(z_(i))$ 限定；因此，对这些误差取最大值，即可得到 $z$ 位置中#emph[任意]位置误差的保守上界：

#align(center)[$ delta_(z) = gamma_(3) max_(i) abs(z_(i)) . $]

```
<<Compute delta Subscript z term for triangle t error bounds>>=
Float maxZt = MaxComponentValue(Abs(Vector3f(p0t.z, p1t.z, p2t.z)));
Float deltaZ = gamma(3) * maxZt;
```

边函数值计算为变换后的顶点位置 $x$ 与 $y$ 的两个乘积之差：

#align(center)[$ mat(delim: #none, align: #left, e_(0), = (x_(1) ⊗ y_(2)) - (y_(1) ⊗ x_(2)); e_(1), = (x_(2) ⊗ y_(0)) - (y_(2) ⊗ x_(0)); e_(2), = (x_(0) ⊗ y_(1)) - (y_(0) ⊗ x_(1)) .) $]

变换后位置 $x_(i)$ 与 $y_(i)$ 的误差界为

#align(center)[$ mat(delim: #none, align: #left, delta_(x), = gamma_(5) (max_(i) abs(x_(i)) + max_(i) abs(z_(i))); delta_(y), = gamma_(5) (max_(i) abs(y_(i)) + max_(i) abs(z_(i))) .) $]

```
<<Compute delta Subscript x and delta Subscript y terms for triangle t error bounds>>=
Float maxXt = MaxComponentValue(Abs(Vector3f(p0t.x, p1t.x, p2t.x)));
Float maxYt = MaxComponentValue(Abs(Vector3f(p0t.y, p1t.y, p2t.y)));
Float deltaX = gamma(5) * (maxXt + maxZt);
Float deltaY = gamma(5) * (maxYt + maxZt);
```

对三个顶点中的误差取最大值，边函数中 $x_(i) ⊗ y_(j)$ 乘积的误差由下式限定：

#align(center)[$ (max_(i) abs(x_(i)) + delta_(x)) (max_(i) abs(y_(i)) + delta_(y)) (1 ± epsilon.alt_(upright(m))) , $]

其绝对误差界为

#align(center)[$ delta_(x y) = gamma_(1) max_(i) abs(x_(i)) max_(i) abs(y_(i)) + delta_(y) max_(i) abs(x_(i)) + delta_(x) max_(i) abs(y_(i)) + ⋯ . $]

忽略 $gamma$ 项与 $delta$ 项乘积中的高阶项（这些项可忽略不计），边函数中两个 $x$ 项与 $y$ 项之差的误差界为

#align(center)[$ delta_(e) = 2 (gamma_(2) max_(i) abs(x_(i)) max_(i) abs(y_(i)) + delta_(y) max_(i) abs(x_(i)) + delta_(x) max_(i) abs(y_(i))) . $]

```
<<Compute delta Subscript e term for triangle t error bounds>>=
Float deltaE = 2 * (gamma(2) * maxXt * maxYt + deltaY * maxXt +
                    deltaX * maxYt);
```

再次对所有 $e_(i)$ 项的误差取最大值，式 (6.32) 中 $t$ 分子计算值的误差界为

#align(center)[$ delta_(t) = 3 (gamma_(3) max_(i) abs(e_(i)) max_(i) abs(z_(i)) + delta_(e) max_(i) abs(z_(i)) + delta_(z) max_(i) abs(e_(i))) . $]

计算所得的 $t$ 值（在除以 $e_(i)$ 之和进行归一化之前）必须大于该值，才能被接受为有效交点，并确定具有正的 $t$ 值。

```
<<Compute delta Subscript t term for triangle t error bounds and check t>>=
Float maxE = MaxComponentValue(Abs(Vector3f(e0, e1, e2)));
Float deltaT = 3 * (gamma(3) * maxE * maxZt + deltaE * maxZt +
                    deltaZ * maxE) * std::abs(invDet);
if (t <= deltaT)
    return {};
```

虽然看起来我们做出了许多选择，使计算出的界比原本可能达到的更宽松，但在实践中，$t$ 的误差界极其小。对于一个在每个维度上都大致充满 $± 10$ 包围盒的常规场景，光线起点附近的 $t$ 误差界通常约为 $10^(-7)$。

==== 双线性面片

回顾第 6.6.1 节，双线性面片交点的 $t$ 值是通过计算一个 $3 × 3$ 矩阵的行列式得到的。每个矩阵元素都包含计算其值所经历的一系列浮点运算所带来的舍入误差。虽然可以采用与三角形求交类似的方法推导计算所得 $t$ 的误差界，但由于该计算涉及更多运算，代数推导会变得十分繁琐。

因此，这里我们计算一个 epsilon 值，该值基于计算 $t$ 时所有输入量的量级。

```
<<Find epsilon eps to ensure that candidate t is greater than zero>>=
Float eps = gamma(10) *
    (MaxComponentValue(Abs(ray.o)) + MaxComponentValue(Abs(ray.d)) +
     MaxComponentValue(Abs(p00))   + MaxComponentValue(Abs(p10))   +
     MaxComponentValue(Abs(p01))   + MaxComponentValue(Abs(p11)));
```

=== 6.8.8 讨论

在其他几何计算（例如表面位置的偏导数、插值纹理坐标等）中，尽量减小并界定数值误差，其重要性远低于光线交点位置中的相应问题。同样，在基于物理的渲染中，涉及颜色和光的计算通常不会因舍入误差而出现问题；这些计算包含正数乘积的求和，而且这些数通常具有相近的量级，因此灾难性抵消并不常见。此外，这些求和的项数足够少，因而累积误差很小：用于这些计算的蒙特卡洛算法所固有的方差，远大于计算过程中产生的任何浮点误差。

有趣的是，在将 #raw("pbrt") 原先用于避免错误自相交的 #emph[ad hoc] 方法替换为本节所述方法之后，我们发现光线追踪的整体执行时间增加了大约 20%。（相比之下，使用双精度浮点数进行渲染会使渲染时间增加约 30%。）性能分析表明，额外的时间中只有很少一部分来自计算误差界的额外开销；这并不奇怪，因为我们的方法所需的增量计算非常有限——大多数误差界只是对已计算出的各项的绝对值进行缩放求和。

性能下降的主要原因是光线与图元求交测试的增加。Wächter（2008，第 30 页）首先指出了求交测试增加的原因：当光线起点非常靠近形体表面时，追踪新生成的光线时必须访问求交加速层次结构中的更多节点，而使用过于宽松的偏移量时则不然。因此，在光线起点附近会执行更多的求交测试。虽然这种性能损失令人遗憾，但它是该方法更高精度的直接结果；这是为更准确地解析附近有效交点所必须付出的代价。

== 延伸阅读

《#emph[An Introduction to Ray Tracing]》对光线与形体求交算法进行了全面的综述（Glassner 1989a）。Goldstein 和 Nagel（1971）讨论了光线与二次曲面的求交，Heckbert（1984）详细讨论了二次曲面在图形学应用中的数学原理，并引用了大量数学及其他领域的文献。Hanrahan（1983）描述了一个自动化系统，用于为隐式多项式定义的曲面推导光线求交例程；该系统会生成 C 源代码，对由给定方程描述的曲面执行求交测试和法线计算。Mitchell（1990）证明了区间算术可用于开发稳健地计算与隐式曲面求交的算法，这类曲面无法用多项式描述，因而更难精确计算交点（该领域更近期的工作由 Knoll 等人（2009）完成）。

其他与光线与形体求交相关的重要早期论文包括 Kajiya（1983）关于计算与旋转曲面以及程序化生成分形地形求交的工作。Fournier 等人（1982）关于渲染程序化随机模型的论文，以及 Hart 等人（1989）关于与分形求交的论文，展示了可与光线追踪算法配合使用的各种形体表示方法。

6.5 节中的光线与三角形求交测试由 Woop 等人（2013）提出。另一种被广泛使用的光线与三角形求交算法见 Möller 和 Trumbore（1997）。Lagae 和 Dutré（2005）开发了光线与四边形求交例程。Kensler 和 Shirley（2006）提出了一种开发快速光线与三角形求交例程的有趣方法：他们实现了一个程序，在数学上等价的光线与三角形测试的空间中进行搜索，自动生成各种变体的软件实现并对其进行基准测试。最终，他们找到了一个比此前使用的更为高效的光线与三角形求交例程。

Kajiya（1982）开发了第一个计算与参数化面片求交的算法。后续关于更高效的光线与面片直接求交技术的工作包括 Stürzlinger（1998）、Martin 等人（2000）、Roth 等人（2001）以及 Benthin 等人（2006）的论文，其中最后一篇还包含了对先前工作的更多参考文献。与此相关，Ogaki 和 Tokuyoshi（2011）提出了一种技术，可直接对由带逐顶点法线的三角形网格生成的光滑曲面进行求交。

Ramsey 等人（2004）描述了一种计算与双线性面片求交的算法，但需要双精度计算才能获得稳健的结果。Reshetov（2019）推导出了一种更高效的单精度算法；#raw("pbrt") 的 #raw("BilinearPatch") 实现采用的就是该算法。关于其实现中所用算法（与直线间距离相关）的解释，参见 Akenine-Möller 等人（2018）。

Phong 和 Crow（1975）提出了对逐顶点着色法线进行插值的思想，使多边形网格呈现出光滑曲面的外观。使用着色法线可能导致从表面反射的光线位于真实表面的错误一侧；Reshetov 等人（2010）描述了一种可避免该问题的法线插值技术。

三角形网格在内存中的布局方式会对性能产生可测量的影响。一般而言，如果 3D 空间中彼此靠近的三角形在内存中也彼此靠近，缓存命中率会更高，整体系统性能也会受益。关于在内存中创建缓存友好的网格布局的算法，参见 Yoon 等人（2005）以及 Yoon 和 Lindstrom（2006）。与此相关，减少网格所需的存储空间除了能渲染更复杂的场景之外，还可以提升性能；例如参见 Lauterbach 等人（2008）。

#emph[细分曲面]是一种被广泛使用的光滑曲面表示方法，由 Doo 和 Sabin（1978）以及 Catmull 和 Clark（1978）发明。Warren 的著作对细分曲面做了很好的介绍（Warren 2002）。Müller 等人（2003）描述了一种按需对细分曲面进行细分以供光线求交测试的方法，Benthin 等人（2007, 2015）描述了一种相关方法。Tejima 等人（2015）描述了一种更节省内存的方法，他们将细分曲面转换为 Bézier 面片，并让光线与之求交。本书之前的版本在本章中包含一节关于细分曲面实现的内容，或许也值得一读。

6.7 节中的曲线求交算法基于 Nakamaru 和 Ohno（2002）提出的方法。早期计算光线与广义圆柱体求交的方法也适用于渲染曲线，但效率要低得多（Bronsvoort 和 Klok 1985；de Voogt 等人 2000）。Binder 和 Keller（2018）改进了曲线求交的递归剔除，使用圆柱体而非轴对齐包围盒来包围曲线。他们的方法比 #raw("Curve") 形体当前的实现更适合 GPU，因为它使用紧凑的位域来记录待完成的工作，而不是递归求值。

Reshetov（2017）以及 Reshetov 和 Luebke（2018）最近开发了更高效的曲线求交算法。相关的工作还有 Han 等人（2019）描述的一种管状图元，它由一条折线定义并在每个顶点处指定半径，他们为其提供了高效的求交例程。

渲染毛发和皮毛这类细小几何体时，一个挑战在于：为了准确解析这些细小几何体，可能需要大量像素采样，而这又会增加渲染时间。Qin 等人（2014）描述了一种解决方法，他们使用锥追踪来渲染皮毛，即追踪狭窄的锥而非光线。这样一来，所有与锥相交的曲线都可以纳入锥贡献的计算，从而只需每个像素少量锥即可获得高质量的渲染结果。

Gray（1993）撰写了一本极佳的微分几何入门著作；该书第 14.3 节给出了 Weingarten 方程。

==== 求交精度

Higham（2002）关于浮点计算的著作非常出色；书中还发展了我们在第 6.8 节中使用的 $gamma_(n)$ 记法。关于这一主题的其他优秀参考文献包括 Wilkinson（1994）和 Goldberg（1991）。虽然我们手工推导了浮点误差界，但若需要一个能够自动推导浮点计算前向误差界的工具，可以参见 Daumas 和 Melquiond（2010）的 #emph[Gappa] 系统。#emph[Herbgrind]（Sanchez-Stern 等人，2018）系统实现了一种有趣的方法，能够在程序执行过程中自动找出误差过大的浮点计算。

错误的自相交问题早已为光线追踪从业者所熟知（Haines 1989；Amanatides 和 Mitchell 1990）。除了在光线原点处施加一个“epsilon”偏移外，提出的其他方法还包括：忽略与先前相交物体的交点；“根校正”（root polishing）（Haines 1989；Woo 等人 1996），即对计算得到的交点进行细化，使其在数值上更加精确；以及使用更高精度的浮点表示（例如，使用 #raw("double") 而非 #raw("float")）。

Kalra 和 Barr（1989）以及 Dammertz 和 Keller（2006）提出了数值稳健的求交算法，其做法是递归细分物体包围盒，丢弃不包含物体表面的包围盒，并丢弃未被光线击中的包围盒。这两种方法的效率都远低于传统的光线–物体求交算法，也不及第 6.8 节介绍的技术。

Ize 展示了如何执行数值稳健的光线–包围盒求交（Ize 2013）；他的方法在第 6.8.2 节中实现。（通过更严谨的推导，他证明了可以使用比例因子 $2 gamma_(2)$ 来增大 #raw("tMax")，而无须使用我们推导出的 $2 gamma_(3)$。）Wächter（2008）在其博士论文中讨论了自相交问题；他建议从初始交点出发重新计算交点（根校正），并沿法线将派生光线的原点偏移交点模长的一个固定小比例。本章实现的方法沿用了 Wächter 沿法线偏移光线原点的思路，但根据计算所得交点中存在的数值误差，为偏移量采用了保守界。（事实证明，我们的界通常比 Wächter 的偏移量更紧，同时又可证明是保守的。）

第 6.8.3 节中用于精确计算光线–二次曲面求交判别式的方法源自 Hearn 和 Baker（2004），经由 Haines 等人（2019）介绍。

与渲染领域相比，计算几何领域对几何精度给予了更多关注。相关例子包括 Salesin 等人（1989）提出的技术，他们推导了考虑浮点舍入误差的稳健图元运算；以及 Shewchuk（1997）的工作，他将自适应精度浮点算术应用于几何谓词，仅使用足以针对给定输入值计算出正确结果的精度。

光线追踪的精度要求所产生的影响超出了我们一直关注的实际实现层面。Reif 等人（1994）展示了如何完全基于光线追踪和几何光学构造图灵机，这意味着从复杂性理论的意义上说，光线追踪是#emph[不可判定的]。然而在实践中，光学计算系统是可以构造出来的，尽管它们无法解决不可判定问题。Blakey（2012）指出，仔细考察这类光学图灵机的精度要求即可解释这一现象，因为这些要求可能会呈指数级增长。

==== 形状采样

Turk（1990）描述了两种对三角形表面积进行均匀采样的方法。#raw("SampleUniformTriangle()") 中实现的方法由 Talbot（2011）和 Heitz（2019）提出；与 Turk 给出的算法相比，该方法效率更高，也更能保持样本的分层性。Shirley 等人（1996）推导了其他多种形状的采样方法，Arvo 和 Novins（2007）则展示了如何对凸四边形进行采样。

上述方法都基于将单位正方形上的样本变形后映射到形状表面；Basu 和 Owen（2015，2017）提出了一种有趣的替代方案，他们展示了如何递归分解三角形和圆盘，从而直接在其表面生成低差异点。Marques 等人（2013）展示了如何在单位球面上直接生成低差异样本；另见 Christensen 的报告（2018），该报告说明，对圆盘光源上多个采样点的分布施加结构可以降低误差。

对于直接光照计算，从参考点出发对形状的可见面积进行均匀采样，是对均匀面积采样的一种改进。Gardner 等人（1987）和 Zimmerman（1995）推导了针对圆柱体的此类方法，Wang 等人（2006）则找到了一种对圆锥可见面积进行采样的算法。（对于三角形这类平面形状，可见面积显然就是整个面积。）

形状的均匀立体角采样也受到许多研究者的关注。Wang（1992）提出了一种球体立体角采样方法。Arvo 展示了如何相对于参考点，对三角形在方向球面上的投影进行采样（Arvo 1995b）；他的方法在 #raw("SampleSphericalTriangle()") 中实现。（Peters（2021b，第 5 节）最近提出了一种效率更高的三角形立体角采样方法。）Ureña 等人（2013）以及 Pekelis 和 Hery（2014）针对四边形光源开发了类似技术；Ureña 等人的方法用于 #raw("SampleSphericalRectangle()")。（若想更好地理解这些投影多边形采样技术，Donnay 的球面三角学著作提供了有益的背景知识（Donnay 1945）。）第 6.2.4 节中实现的将圆锥内的角度 $(theta , phi.alt)$ 转换为球面上一点的方法由 Akalin（2015）推导。

#raw("InvertSphericalTriangleSample()") 中实现的球面三角形采样算法求逆算法源自 Arvo（2001b）。

Gamito（2016）提出了一种针对圆盘光源和圆柱光源的均匀立体角采样方法，其思路是对光源所张的立体角进行包围，使其恰好拟合为一个四边形，然后使用 Ureña 等人（2013）的方法对该四边形进行采样。不对应于光源上点的采样会被拒绝。Tsai 等人（2006）开发了一种相关方法，他们用三角形集合来近似形状，然后按立体角对这些三角形进行采样。Guillén 等人（2017）随后开发了一种直接按立体角对圆盘进行采样的算法，避免了拒绝采样。

球体是唯一一种我们已知存在直接按其投影立体角进行采样算法的形状。Ureña 和 Georgiev（2018）提出了一种实现该目标的算法。Peters 和 Dachsbacher 开发了一种更高效的方法（2019），Peters（2019）则描述了如何使用该方法计算与方向相关联的 PDF，从而使其能够与多重重要性采样配合使用。

人们还开发了多种其他投影立体角采样技术。Arvo（2001a）描述了一个用于推导采样算法的通用框架，并展示了其在三角形投影立体角采样上的应用，不过需要对相应的 CDF 进行数值求逆。Ureña（2000）通过逐步将三角形分解为更小的三角形，直到立体角采样在效果上等价，从而近似了三角形的投影立体角采样。我们为三角形和四边形双线性面片所实现的、通过扭曲均匀样本来近似投影立体角采样的方法，由 Hart 等人（2020）描述。Peters（2021b）最近展示了如何高效且精确地对多边形执行投影立体角采样。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Akalin, F. 2015. Sampling the visible sphere. https://www.akalin.com/sampling-visible-sphere.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Akenine-Möller, T., E. Haines, N. Hoffman, A. Peesce, M. Iwanicki, and S. Hillaire. 2018. #emph[Real-Time Rendering] (4th ed.). Boca Raton, FL: CRC Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Amanatides, J., and D. P. Mitchell. 1990. Some regularization problems in ray tracing. In #emph[Proceedings of Graphics Interface 1990], 221–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J. 1995b. Stratified sampling of spherical triangles. In #emph[Proceedings of SIGGRAPH 1995], 437–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J. 2001a. Stratified sampling of 2-manifolds. In #emph[SIGGRAPH 2001 Course Notes] #emph[29], 1–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J. 2001b. SphTri.h and SphTri.C. #emph[Jim Arvo’s Software and Data Archive], https://web.archive.org/web/20050216002912/http://www.cs.caltech.edu/ arvo/code/SphTri.C.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J., and K. Novins. 2007. Stratified sampling of convex quadrilaterals. #emph[Journal of Graphics, GPU, and Game Tools] #emph[12] (2), 1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Barnes, T. 2014. Exact bounding boxes for spheres/ellipsoids. https://tavianator.com/2014/ellipsoid\_bounding\_boxes.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Basu, K., and A. B. Owen. 2015. Low discrepancy constructions in the triangle. #emph[SIAM Journal on Numerical Analysis] #emph[53] (2), 743–61.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Basu, K., and A. B. Owen. 2017. Scrambled geometric net integration over general product spaces. #emph[Foundations of Computational Mathematics] #emph[17], 467–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Benthin, C., I. Wald, and P. Slusallek. 2006. Techniques for interactive ray tracing of Bézier surfaces. #emph[Journal of Graphics, GPU, and Game Tools] #emph[11] (2), 1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Benthin, C., S. Boulos, D. Lacewell, and I. Wald. 2007. Packet-based ray tracing of Catmull–Clark subdivision surfaces. #emph[SCI Institute Technical Report, No. UUSCI-2007-011]. University of Utah.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Benthin, C., S. Woop, M. Nießner, K. Selgrad, and I. Wald. 2015. Efficient ray tracing of subdivision surfaces using tessellation caching. #emph[Proceedings of the 7th Conference on High Performance Graphics (HPG ’15)], 5–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Binder, N., and A. Keller. 2018. Fast, high precision ray/fiber intersection using tight, disjoint bounding volumes. arXiv:1811.03374 \[cs.GR\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blakey, E. 2012. Ray tracing—computing the incomputable? #emph[Developments in Computational Models], 32–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blinn, J. F. 1982a. A generalization of algebraic surface drawing. #emph[ACM Transactions on Graphics] #emph[1] (3), 235–56.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bronsvoort, W. F., and F. Klok. 1985. Ray tracing generalized cylinders. #emph[ACM Transactions on Graphics] #emph[4] (4), 291–303.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Catmull, E., and J. Clark. 1978. Recursively generated B-spline surfaces on arbitrary topological meshes. #emph[Computer-Aided Design] #emph[10], 350–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Christensen, P. 2018. Progressive sampling strategies for disk light sources. #emph[Pixar Animation Studios Technical Memo 18-02].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dammertz, H., and A. Keller. 2006. Improving ray tracing precision by object space intersection computation. #emph[IEEE Symposium on Interactive Ray Tracing], 25–31.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Daumas, M., and G. Melquiond. 2010. Certification of bounds on expressions involving rounded operators. #emph[ACM Transactions on Mathematical Software] #emph[37] (1), 2:1–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[de Voogt, E., A. van der Helm, and W. F. Bronsvoort. 2000. Ray tracing deformed generalized cylinders. #emph[The Visual Computer] #emph[16] (3–4), 197–207.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Deussen, O., P. M. Hanrahan, B. Lintermann, R. Mech, M. Pharr, and P. Prusinkiewicz. 1998. Realistic modeling and rendering of plant ecosystems. In #emph[Proceedings of SIGGRAPH ’98], Computer Graphics Proceedings, Annual Conference Series, 275–86.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Donnay, J. D. H. 1945. #emph[Spherical Trigonometry after the Cesàro Method]. New York, NY: Interscience Publishers.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Doo, D., and M. Sabin. 1978. Behaviour of recursive division surfaces near extraordinary points. #emph[Computer-Aided Design] #emph[10] (6), 356–60.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fournier, A., D. Fussel, and L. Carpenter. 1982. Computer rendering of stochastic models. #emph[Communications of the ACM] #emph[25] (6), 371–84.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gamito, M. N. 2016. Solid angle sampling of disk and cylinder lights. #emph[Computer Graphics Forum] #emph[35] (4), 25–36.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gardner, R. P., H. K. Choi, M. Mickael, A. M. Yacout, Y. Yin, and K. Verghese. 1987. Algorithms for forcing scattered radiation to spherical, planar circular, and right circular cylindrical detectors for Monte Carlo simulation. #emph[Nuclear Science and Engineering] #emph[95], 245–56.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. (ed.) 1989a. #emph[An Introduction to Ray Tracing]. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Goldberg, D. 1991. What every computer scientist should know about floating-point arithmetic. #emph[ACM Computing Surveys] #emph[23] (1), 5–48.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Goldstein, R. A., and R. Nagel. 1971. 3-D visual simulation. #emph[Simulation] #emph[16] (1), 25–31.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gray, A. 1993. #emph[Modern Differential Geometry of Curves and Surfaces]. Boca Raton, Florida: CRC Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Guillén, I., C. Ureña, A. King, M. Fajardo, I. Georgiev, J. López-Moreno, and A. Jarabo. 2017. Area-preserving parameterizations for spherical ellipses. #emph[Computer Graphics Forum] #emph[36] (4), 179–87.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Haines, E. A. 1989. Essential ray tracing algorithms. In A. Glassner (ed.), #emph[An Introduction to Ray Tracing], 33–78. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Haines, E. A. 1994. Point in polygon strategies. In P. Heckbert (ed.), #emph[Graphics Gems IV], 24–46. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Haines, E., J. Günther, and T. Akenine-Möller. 2019. Precision improvements for ray/sphere intersection. In E. Haines and T. Akenine-Möller (eds.), #emph[Ray Tracing Gems], 7–14. Berkeley: Apress.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Han, M., I. Wald, W. Usher, Q. Wu, F. Wang, V. Pascucci, C. D. Hansen, and C. R. Johnson. 2019. Ray tracing generalized tube primitives: Method and applications. #emph[Computer Graphics Forum] #emph[38] (3), 467–78.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hanrahan, P. 1983. Ray tracing algebraic surfaces. #emph[Computer Graphics (Proceedings of SIGGRAPH ’83)] #emph[17], 83–90.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hart, D., M. Pharr, T. Müller, W. Lopes, M. McGuire, and P. Shirley. 2020. Practical product sampling by fitting and composing warps. #emph[Computer Graphics Forum] #emph[39] (4), 149–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hart, J. C. 1996. Sphere tracing: A geometric method for the antialiased ray tracing of implicit surfaces. #emph[The Visual Computer] #emph[12] (9), 527–45.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hart, J. C., D. J. Sandin, and L. H. Kauffman. 1989. Ray tracing deterministic 3-D fractals. #emph[Computer Graphics (Proceedings of SIGGRAPH ’89)] #emph[23], 289–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hearn, D. D., and M. P. Baker. 2004. #emph[Computer Graphics with OpenGL] (3rd ed.). Boston: Pearson.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heckbert, P. S. 1984. #emph[The Mathematics of Quadric Surface Rendering and SOID.] 3-D Technical Memo, New York Institute of Technology Computer Graphics Lab.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E. 2019. A low-distortion map between triangle and square. #emph[Technical Report].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Higham, N. J. 2002. #emph[Accuracy and Stability of Numerical Algorithms] (2nd ed.). Philadelphia: Society for Industrial and Applied Mathematics.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hoffmann, C. M. 1989. #emph[Geometric and Solid Modeling: An Introduction]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Institute of Electrical and Electronic Engineers. 1985. IEEE standard 754-1985 for binary floating-point arithmetic. Reprinted in #emph[SIGPLAN 22] (2), 9–25.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Institute of Electrical and Electronic Engineers. 2008. IEEE standard 754-2008 for binary floating-point arithmetic.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ize, T. 2013. Robust BVH ray traversal. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[2] (2), 12–27.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kajiya, J. T. 1982. Ray tracing parametric patches. In #emph[Computer Graphics (SIGGRAPH 1982 Conference Proceedings)], 245–54.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kajiya, J. T. 1983. New techniques for ray tracing procedurally defined objects. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’83)] #emph[17], 91–102.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kalra, D., and A. H. Barr. 1989. Guaranteed ray intersections with implicit surfaces. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’89)], Volume 23, 297–306.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kensler, A., and P. Shirley. 2006. Optimizing ray-triangle intersection via automated search. In #emph[IEEE Symposium on Interactive Ray Tracing], 33–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Knoll, A., Y. Hijazi, C. D. Hansen, I. Wald, and H. Hagen. 2009. Fast ray tracing of arbitrary implicit surfaces with interval and affine arithmetic. #emph[Computer Graphics Forum] #emph[28] (1), 26–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lagae, A., and P. Dutré. 2005. An efficient ray-quadrilateral intersection test. #emph[Journal of Graphics Tools] #emph[10] (4), 23–32.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lauterbach, C., S.-E. Yoon, M. Tang, and D. Manocha. 2008. ReduceM: Interactive and memory efficient ray tracing of large models. #emph[Computer Graphics Forum] #emph[27] (4), 1313–21.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Levoy, M., and T. Whitted. 1985. The use of points as a display primitive. #emph[Technical Report 85-022]. Computer Science Department, University of North Carolina at Chapel Hill.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Möller, T., and B. Trumbore. 1997. Fast, minimum storage ray–triangle intersection. #emph[Journal of Graphics Tools] #emph[2] (1), 21–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, K., T. Techmann, and D. Fellner. 2003. Adaptive ray tracing of subdivision surfaces. #emph[Computer Graphics Forum] #emph[22] (3), 553–62.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Marques, R., C. Bouville, M. Ribardière, L. P. Santos, and K. Bouatouch. 2013. Spherical Fibonacci point sets for illumination integrals. #emph[Computer Graphics Forum (Proceedings of the 2013 Eurographics Symposium on Rendering)] #emph[32] (4), 134–43.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Martin, W., E. Cohen, R. Fish, and P. S. Shirley. 2000. Practical ray tracing of trimmed NURBS surfaces. #emph[Journal of Graphics Tools] #emph[5] (1), 27–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mitchell, D. P. 1990. Robust ray intersection with interval arithmetic. In #emph[Proceedings of Graphics Interface 1990], 68–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Moore, R. E. 1966. #emph[Interval Analysis]. Englewood Cliffs, New Jersey: Prentice Hall.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nakamaru, K., and Y. Ohno. 2002. Ray tracing for curves primitive. In #emph[Journal of WSCG (WSCG 2002 Proceedings)] #emph[10], 311–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ogaki, S., and Y. Tokuyoshi. 2011. Direct ray tracing of Phong tessellation. #emph[Computer Graphics Forum (Proceedings of the 2011 Eurographics Symposium on Rendering)] #emph[30] (4), 1337–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pekelis, L., and C. Hery. 2014. A statistical framework for comparing importance sampling methods, and an application to rectangular lights. #emph[Pixar Technical Memo 14-01].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peters, C. 2019. Sampling projected spherical caps with multiple importance sampling. http://momentsingraphics.de/SphericalCapMIS.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peters, C. 2021b. BRDF importance sampling for polygonal lights. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (8), 31–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peters, C., and C. Dachsbacher. 2019. Sampling projected spherical caps in real time. #emph[Proceedings of the ACM on Computer Graphics and Interactive Techniques] #emph[2] (1), 1:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pfister, H., M. Zwicker, J. van Baar, and M. Gross. 2000. Surfels: Surface elements as rendering primitives. In #emph[Proceedings of ACM SIGGRAPH 2000], Computer Graphics Proceedings, Annual Conference Series, 335–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Phong, B.-T., and F. C. Crow. 1975. Improved rendition of polygonal models of curved surfaces. In #emph[Proceedings of the 2nd USA–Japan Computer Conference].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Prusinkiewicz, P. 1986. Graphical applications of L-systems. In #emph[Proceedings of Graphics Interface 1986], 247–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Prusinkiewicz, P., L. Mündermann, R. Karwowski, and B. Lane. 2001. The use of positional information in the modeling of plants. In #emph[Proceedings of ACM SIGGRAPH 2001], Computer Graphics Proceedings, Annual Conference Series, 289–300.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Prusinkiewicz, P., M. James, and R. Mech. 1994. Synthetic topiary. In #emph[Proceedings of SIGGRAPH ’94], Computer Graphics Proceedings, Annual Conference Series, 351–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Qin, H., M. Chai, Q. Hou, Z. Ren, and K. Zhou. 2014. Cone tracing for furry object rendering. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[20] (8), 1178–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ramsey, S. D., K. Potter, and C. Hansen. 2004. Ray bilinear patch intersections. #emph[Journal of Graphics Tools] #emph[9] (3), 41–47.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reif, J. H., J. D. Tygar, and A. Yoshida. 1994. Computability and complexity of ray tracing. #emph[Discrete and Computational Geometry] #emph[11], 265–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reshetov, A. 2019. Cool patches: A geometric approach to ray/bilinear patch intersections. In E. Haines and T. Akenine-Möller (eds.), #emph[Ray Tracing Gems], 95–109. Berkeley: Apress.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reshetov, A., and D. Luebke. 2018. Phantom ray-hair intersector. #emph[Proceedings of the ACM on Computer Graphics and Interactive Techniques] #emph[1] (2), 34:1–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reshetov, R. 2017. Exploiting Budan–Fourier and Vincent’s theorems for ray tracing 3D Bézier curves. #emph[Proceedings of High Performance Graphics (HPG ’17)], 5:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reshetov, R., A. Soupikov, and W. R. Mark. 2010. Consistent normal interpolation. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[29] (6), 142:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Roth, S. D. 1982. Ray casting for modeling solids. #emph[Computer Graphics and Image Processing] #emph[18], 109–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Roth, S. H., P. Diezi, and M. Gross. 2001. Ray tracing triangular Bézier patches. In #emph[Computer Graphics Forum (Eurographics 2001 Conference Proceedings)] #emph[20] (3), 422–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rusinkiewicz, S., and M. Levoy. 2000. Qsplat: A multiresolution point rendering system for large meshes. In #emph[Proceedings of ACM SIGGRAPH 2000], Computer Graphics Proceedings, Annual Conference Series, 343–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sabbadin, M., and M. Droske. 2021. Ray tracing of blobbies. In Marrs, A., P. Shirley, and I. Wald (eds.), #emph[Ray Tracing Gems II], 551–68. Berkeley: Apress.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Salesin, D., J. Stolfi, and L. Guibas. 1989. Epsilon geometry: Building robust algorithms from imprecise computations. In #emph[Proceedings of the Fifth Annual Symposium on Computational Geometry (SCG ’89)], 208–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sanchez-Stern, A., P. Panchekha, S. Lerner, and Z. Tatlock. 2018. Finding root causes of floating point error. #emph[Proceedings of the 39th ACM SIGPLAN Conference on Programming Language Design and Implementation], 256–69.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schaufler, G., and H. W. Jensen. 2000. Ray tracing point sampled geometry. In #emph[Rendering Techniques 2000: 11th Eurographics Workshop on Rendering], 319–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schneider, P. J., and D. H. Eberly. 2003. #emph[Geometric Tools for Computer Graphics]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shewchuk, J. R. 1997. Adaptive precision floating-point arithmetic and fast robust geometric predicates. #emph[Discrete & Computational Geometry] #emph[18], 305–63.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P., C. Y. Wang, and K. Zimmerman. 1996. Monte Carlo techniques for direct lighting calculations. #emph[ACM Transactions on Graphics] #emph[15] (1), 1–36.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Smith, A. R. 1984. Plants, fractals and formal languages. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’84)], Volume 18, 1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stürzlinger, W. 1998. Ray tracing triangular trimmed free-form surfaces. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[4] (3), 202–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Talbot, J. 2011. Personal communication.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tejima, T., M. Fujita, and T. Matsuoka. 2015. Direct ray tracing of full-featured subdivision surfaces with Bézier clipping. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[4] (1), 69–83.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tsai, Y. Y., C. M. Wang, C. H. Chang, and Y. M. Cheng. 2006. Tunable bounding volumes for Monte Carlo applications. #emph[Lecture Notes in Computer Science] #emph[3980], 171–80.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Turk, G. 1990. Generating random points in triangles. In A. S. Glassner (ed.), #emph[Graphics Gems I], 24–28. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ureña, C. 2000. Computation of irradiance from triangles by adaptive sampling. #emph[Computer Graphics Forum 19] (2), 165–71.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ureña, C., and I. Georgiev. 2018. Stratified sampling of projected spherical caps. #emph[Computer Graphics Forum] #emph[37] (4), 13–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ureña, C., M. Fajardo, and A. King. 2013. An area-preserving parametrization for spherical rectangles. #emph[Computer Graphics Forum (Proceedings of the 2013 Eurographics Symposium on Rendering)] #emph[32] (4), 59–66.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wächter, C. A. 2008. Quasi Monte Carlo light transport simulation by efficient ray tracing. Ph.D. thesis, University of Ulm.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wang, C. 1992. Physically correct direct lighting for distribution ray tracing. In D. Kirk (ed.), #emph[Graphics Gems III], 271–74. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wang, C.-M., C.-H. Chang, N.-C. Hwang, and Y.-Y. Tsai. 2006. A novel algorithm for sampling uniformly in the directional space of a cone. #emph[IEICE Transactions on Fundamentals of Electronics, Communications and Computer Sciences] #emph[89] (9), 2351–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Warren, J. 2002. #emph[Subdivision Methods for Geometric Design: A Constructive Approach]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wilkinson, J. H. 1994. #emph[Rounding Errors in Algebraic Processes]. New York: Dover Publications, Inc. Originally published by Prentice-Hall Inc., 1963.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Woo, A., A. Pearce, and M. Ouellette. 1996. It’s really not a rendering bug, you see…. #emph[IEEE Computer Graphics and Applications] #emph[16] (5), 21–25.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Woop, S., C. Benthin, and I. Wald. 2013. Watertight ray/triangle intersection. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[2] (1), 65–82.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wyvill, B., and G. Wyvill. 1989. Field functions for implicit surfaces. #emph[The Visual Computer] #emph[5] (1/2), 75–82.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yoon, S.-E., and P. Lindstrom. 2006. Mesh layouts for block-based caches. #emph[] IEEE Transactions on Visualization and Computer Graphics #emph[12] (5), 1213–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yoon, S.-E., P. Lindstrom, V. Pascucci, and D. Manocha. 2005. Cache-oblivious mesh layouts. In #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2005)] #emph[24] (3), 886–93.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zimmerman, K. 1995. Direct lighting models for ray tracing with cylindrical lamps. In #emph[Graphics Gems V], 285–89. San Diego: Academic Press.]]

#v(0.25em)

== 习题

+ 基于网格的形状（如三角形网格和细分曲面）有一个很好的性质：形状的顶点可以被变换到渲染空间，因此在执行光线求交测试之前无需将光线变换到物体空间。有趣的是，对光线与二次曲面的求交也可以做到这一点。本章中二次曲面的隐式形式都具有如下形式


  #align(center)[$ a x^(2) + b x y + c x z + d y^(2) + e y z + f z^(2) + g = 0 , $]


  其中某些常数 $a … g$ 为零。更一般地，我们可以用如下方程来定义二次曲面


  #align(center)[$ a x^(2) + b y^(2) + c z^(2) + 2 d x y + 2 e y z + 2 f x z + 2 g x + 2 h y + 2 i z + j = 0 , $]


  其中大部分参数 $a … j$ 并不直接对应于前面的 $a … g$。在这种形式下，二次曲面可以用一个 $4 × 4$ 对称矩阵 $bold(Q)$ 来表示：


  #align(center)[$ mat(delim: "[", x, y, z, 1) mat(delim: "(", a, d, f, g; d, b, e, h; f, e, c, i; g, h, i, j) mat(delim: "[", x; y; z; 1) = upright(p)^(T) bold(Q) upright(p) = 0 . $]


  给定这种表示，首先证明表示经矩阵 $bold(M)$ 变换后的二次曲面的矩阵 $bold(Q)'$ 为


  #align(center)[$ bold(Q)' = (bold(M)^(T))^(-1) bold(Q) bold(M)^(-bold(1)) . $]


  为此，需证明：对于任意满足 $upright(p)^(T) bold(Q) upright(p) = 0$ 的点 $upright(p)$，若对 $upright(p)$ 施加变换 $bold(M)$ 并计算 $upright(p)' = bold(M) upright(p)$，我们希望找到 $bold(Q)'$ 使得 $(upright(p)')^(T) bold(Q)' upright(p)' = 0$。接下来，将光线方程代入前面更一般的二次曲面方程，用矩阵 $bold(Q)$ 的元素来计算二次方程的系数，并传递给 #raw("Quadratic()") 函数。然后在 #raw("pbrt") 中实现这一方法，并用它替代原有的二次曲面求交例程。注意，你仍然需要将得到的渲染空间中的交点变换回物体空间，以便在 $theta_(upright("max"))$ 不为 $2 pi$ 时进行测试，等等。这种方法的性能与原方案相比如何？

+ 将二次曲面的物体空间包围盒变换到渲染空间并不一定能得到最优包围盒。不过，练习 6.1 中描述的二次曲面矩阵形式也可用于计算最优包围盒。阅读 Barnes（2014）关于该主题的文章，并在 #raw("pbrt") 中实现他所描述的方法。这种方法的包围盒能改善多少？在一个包含许多经过变换的二次曲面的场景中，测量这些改动对渲染性能的影响。

+ 改进二次曲面的物体空间包围盒例程，以正确处理 $phi.alt_(upright("max")) < 3 pi / 2$，并在可能时计算更紧凑的包围盒。在渲染包含部分二次曲面形状的场景时，这能带来多大的性能提升？

+ #raw("pbrt") 中各种二次曲面图元的实现还有多方面的优化空间。例如，对于完整的球体，求交例程中与部分球体相关的某些测试是不必要的。此外，某些二次曲面调用了三角函数，而利用特定图元几何特性的洞见，这些调用可以化简为更简单的表达式。研究加速这些方法的方式。这样做能使 #raw("pbrt") 在渲染包含二次曲面的场景时的总体运行时间改善多少？

+ 修复有问题的 #raw("Sphere::Sample()") 和 #raw("Disk::Sample()") 方法，它们目前在曲面上采样点时未能正确处理部分球体和部分圆盘。创建一个能够展示当前实现错误、且你的解决方案明显有所改进的场景。

+ 可以为圆柱面光源推导一种采样方法，使其只在从接收点可见的区域内选取点，类似于本章中改进的球体采样方法（Gardner 等 1987；Zimmerman 1995）。编写一个实现这种算法的新的 #raw("Cylinder::Sample()") 实现。验证 #raw("pbrt") 在使用你的方法时仍能生成正确的图像，并测量在固定采样数量下改进版本能减少多少方差。它对效率提升了多少？你如何解释方差减少量与效率提升量之间的差异？

+ 实现一种按可见区域内投影立体角对球体进行采样的方法（Ureña 和 Georgiev 2018；Peters 和 Dachsbacher 2019）。测量使用替代算法时 #raw("pbrt") 执行时间的变化，并讨论你的结果。然后，以每像素数千个采样渲染的图像作为参考，测量 #raw("pbrt") 当前方法以及你的方法在几个包含球面光源的场景中的 MSE。当光源始终未被遮挡与有时被部分遮挡时，结果有何不同？场景表面的 BSDF 会如何影响结果？

+ 目前 #raw("pbrt") 在每次需要时都会重新计算三角形的偏导数 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$，尽管它们对每个三角形来说是常量。预计算这些向量，并分析速度与存储之间的权衡，尤其是对于大型三角形网格。场景的深度复杂度以及三角形在图像中的大小会如何影响这种权衡？

+ 实现一个通用的多边形图元，支持任意数量的顶点以及凸多边形或凹多边形，并将其作为新的 #raw("Shape") 添加到 #raw("pbrt") 中。可以假定输入的多边形是有效的，且所有顶点都位于同一平面上，不过当情况并非如此时，你可能希望发出警告。计算光线与多边形交点的一种高效方法是：根据多边形的法线和平面上的一个点求出其平面方程。然后计算光线与该平面的交点，并将交点和多边形顶点投影到二维空间中。接着可以应用二维点在多边形内测试，判断该点是否位于多边形内部。一种简单的方法是实际进行一次二维光线追踪计算：让光线与每条边相交，并统计它穿过的边数。如果穿过的边数为奇数，该点就在多边形内部，因此存在交点。图 6.47 展示了这一思路。你可以参考 Haines（1994）的文章，其中综述了多种高效的多边形内点测试方法；那里介绍的一些技术可能有助于优化这项测试。此外，Schneider 和 Eberly（2003）第 13.3.3 节讨论了如何正确处理所有极端情况，例如二维光线恰好与某条边对齐，或恰好穿过多边形的某个顶点。


  #figure(
    [
  #image("/figures/Shapes__pha06f47.svg", width: 170.3pt)
    ],
    caption: [图 6.47：光线与多边形的求交测试可以通过以下方式完成：求出光线与多边形所在平面的交点，将该交点和多边形顶点投影到一个轴对齐平面上，然后在该平面上进行二维点在多边形内测试。],
    numbering: none,
    gap: 8pt,
  )

+ 构造实体几何（CSG）是一种实体建模技术，它通过组合更基础形状的并集、交集和差集来构建复杂形状。例如，如果将一个形状建模为一个圆柱体与一组与其部分重叠的球体之间的差集，就可以利用球体在圆柱体上形成凹坑。有关 CSG 的更多信息，请参阅 Hoffmann（1989）。为 #raw("pbrt") 添加 CSG 支持，并渲染图像，展示能够使用 CSG 渲染的有趣形状。你可能还想阅读 Roth（1982），该文首次描述了如何使用光线追踪渲染由 CSG 描述的模型；以及 Amanatides 和 Mitchell（1990），该文讨论了 CSG 光线追踪中的精度相关问题。

+ #emph[程序化描述的参数曲面]：编写一个 #raw("Shape")，接受形如 $f (u , v) → (x , y , z)$ 的通用数学表达式，该表达式将参数曲面描述为 $(u , v)$ 的函数。在由 $(u , v)$ 个位置组成的网格上计算给定函数，并创建一个逼近该曲面的双线性面片网格。使用你的新 #raw("Shape") 渲染一些有趣形状的图像。

+ #emph[自适应曲线细化]：根据 #raw("Curve") 形状在屏幕上覆盖的面积，调整求交时使用的递归细化层数。一种方法是利用 #raw("RayDifferential") 类，它表示给定光线所对应的图像空间区域。（不过，目前只有 #raw("Ray") 会传递给 #raw("Shape::Intersect()") 方法的实现，而 #raw("RayDifferential") 不会，因此你需要修改系统的其他部分，才能让光线微分可用。）另一种方法是修改 #raw("Camera")，使其提供渲染空间中两点之间的向量在图像平面上的投影长度信息，并让相机在 #raw("Curve") 求交期间可用。渲染图像，展示相机靠近曲线时自适应细化带来的好处。改变相机与曲线之间的距离并测量性能。当相机距离较远时，性能是否有所提升？当相机靠近时，性能又会如何变化？

+ 实现 Reshetov（2017）或 Reshetov 和 Luebke（2018）所描述的某种更高效的光线与曲线求交算法。测量 #raw("pbrt") 当前的 #raw("Curve") 实现以及你的新实现的性能，并讨论结果。两种方法渲染出的图像是否一致？你能否找出返回的交点中会导致图像发生变化的差异，尤其是在相机靠近曲线时？请解释你的发现。

+ #emph[对点采样几何进行光线追踪]：在用于渲染由点样本集合表示的复杂模型的方法（Levoy 和 Whitted 1985；Pfister 等 2000；Rusinkiewicz 和 Levoy 2000）基础上，Schaufler 和 Jensen（2000）描述了一种让光线与空间中一组有向点样本求交的方法。当光线接近局部密度足够高的点样本时，他们的算法会以概率方式判定发生了交点，并通过附近样本的加权平均计算表面法线。阅读他们的论文，并扩展 #raw("pbrt") 以支持点采样几何形状。为了支持这类形状，#raw("pbrt") 的任何基本接口是否需要扩展或泛化？

+ #emph[形变运动模糊]：第 7 章第 7.1.2 节中的 #raw("TransformedPrimitive") 通过随时间变化的图元变换来支持动画形状。然而，这种动画方式不够通用，无法表示每个顶点在起始时间和结束时间各有一个位置的三角形网格。（例如，这种动画描述可用于表现一个奔跑的角色模型，其中身体的不同部分以不同方式运动。）实现一个更通用的 #raw("Triangle") 或 #raw("BilinearPatch") 形状，支持指定帧起始和结束时的顶点位置，并根据传递给求交方法的光线时间在两者之间进行插值。务必相应地更新包围例程。运动幅度非常大的网格可能表现不佳，因为单个三角形或面片会扫出很大的包围盒，从而导致执行大量并未命中该形状的求交测试。你能否提出一些方法来减轻这个问题的影响？

+ #emph[隐函数]：正如二次曲面的隐式定义是推导光线求交算法的有用起点一样，更复杂的隐函数也可以用来定义有趣的形状。特别是，难以建模的有机形状、水滴等都可以用隐式曲面很好地表示。Blinn（1982a）提出了直接渲染隐式曲面的想法，Wyvill 和 Wyvill（1989）给出了一种相比 Blinn 的方法具有诸多优点的隐式曲面基函数。请实现一种求隐式曲面光线求交的方法，并将其添加到 #raw("pbrt") 中。你可能希望阅读 Kalra 和 Barr（1989）、Hart（1996）以及 Sabbadin 和 Droske（2021）的论文，以了解对它们进行光线追踪的方法。Mitchell 利用区间算术对隐式曲面进行稳健光线求交的算法提供了另一种有效的求交方法（Mitchell 1990），最近 Knoll 等人（2009）描述了对这一思路的改进。你可能会发现沿着这一思路的方法比其他方法更容易实现。如有需要，可参考 Moore 关于区间算术的著作（Moore 1966）。

+ #emph[L-系统]：Alvy Ray Smith（1984）将一种非常成功的植物程序化建模技术引入图形学，他应用#emph[Lindenmayer 系统]（L-系统）来建模植物的分支结构。Prusinkiewicz 及其合作者将这一方法推广到涵盖更广泛的植物类型以及决定其外观的各种效果（Prusinkiewicz 1986；Prusinkiewicz 等 1994；Deussen 等 1998；Prusinkiewicz 等 2001）。L-系统通过文法来描述这类形状的分支结构。该文法可以被求值以生成描述植物拓扑表示的表达式，随后可将其转换为几何表示。请为 #raw("pbrt") 添加一个 L-系统图元，它接受一个文法作为输入，并对其进行求值以创建其所描述的形状。

+ 给定任意一点 $(x , y , z)$，应用 $(2 , 1 , 4)$ 的缩放变换时，由式（6.30）给出的误差界是多少？实际引入的误差又是多少？

+ 所有二次曲面在求交测试中都使用 #raw("Interval") 类，以便能够对计算得到的 $t$ 值的误差进行界定，从而避免将光线原点之后的交点错误地报告为交点。首先，在渲染包含这些形状的场景时，测量对其中一个或多个二次曲面使用普通 #raw("Float") 时的性能差异。接下来，按照 6.8.7 节中对三角形的做法，手动推导这些形状计算出的 $t$ 值的保守误差界。实现你的方法。你可能会发现使用 #raw("Interval") 类来经验性地检验推导的正确性很有用。测量你的实现带来的性能差异。

+ 有一个细节破坏了当前 #raw("Triangle") 形状实现的 watertight（无缝密合）特性：三角形顶点的平移和剪切会引入舍入误差，这必须在三角形包围盒的范围中加以考虑；相关讨论（及解决方案）参见 Woop 等人（2013）的 3.3 节。修改 #raw("pbrt") 以纳入针对这一缺陷的解决方案。你能找到一些场景，在其中得益于你的修复而消除了微小的图像错误吗？


