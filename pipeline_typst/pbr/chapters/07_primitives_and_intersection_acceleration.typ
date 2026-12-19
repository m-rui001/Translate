// 7 Primitives and Intersection Acceleration
#import "../cetz_figs.typ": *
= 第 7 章 图元与求交加速

上一章描述的类完全专注于表示三维对象的几何属性。尽管 #raw("Shape") 接口为求交和包围等几何操作提供了方便的抽象，但它的表达能力尚不足以完整描述场景中的一个对象。例如，必须将材质属性绑定到每个形状上，才能指定其外观。

#raw("pbrt") 的 CPU 和 GPU 渲染路径在处理这一问题时有所不同。本章中的类实现的是 CPU 上采用的方法。在 GPU 上，诸如材质等属性如何与形状关联的部分细节由 GPU 的光线追踪 API 处理，因此在那里使用了不同的表示；GPU 上的对应实现将在 15.3.6 节中讨论。

对于 CPU，本章介绍 #raw("Primitive") 接口，并提供若干实现，允许指定图元的各种属性。随后介绍另外两个 #raw("Primitive") 实现，它们充当聚合体（aggregate）——可以容纳许多图元的容器。这使我们能够实现#emph[加速结构]——帮助降低对光线与场景中所有 $n$ 对象进行求交测试时原本为 $O (n)$ 的复杂度的数据结构。

加速结构 #raw("BVHAggregate") 基于在场景中的对象周围构建包围盒层次结构。本书的在线版还包含第二种加速结构 #raw("KdTreeAggregate") 的实现，它基于自适应递归空间细分。尽管已提出了许多其他加速结构，但如今几乎所有光线追踪器都使用这两种之一。本章末尾的“延伸阅读”一节提供了关于其他可能性的大量参考文献。由于求交加速结构的构建和使用是 GPU 光线追踪 API 不可分割的一部分，本章中的加速结构仅在 CPU 上使用。

== 7.1 图元接口与几何图元

#raw("Primitive") 类定义了 #raw("Primitive") 接口。它以及本节描述的 #raw("Primitive") 实现定义在文件 #raw("cpu/primitive.h") 和 #raw("cpu/primitive.cpp") 中。

```
<<Primitive Definition>>=
class Primitive
    : public TaggedPointer<SimplePrimitive, GeometricPrimitive,
                           TransformedPrimitive, AnimatedPrimitive,
                           BVHAggregate, KdTreeAggregate> {
  public:
    <<Primitive Interface>>
};
```

#raw("Primitive") 接口仅由三个方法组成，每个方法都对应一个 #raw("Shape") 方法。第一个是 #raw("Bounds()")，它返回一个在渲染空间中包围该图元几何体的包围盒。这样的包围盒有许多用途；其中最重要的用途之一是将 #raw("Primitive") 放入加速数据结构中。

```
<<Primitive Interface>>=
Bounds3f Bounds() const;
```

另外两个方法提供两种类型的光线求交测试。

```
<<Primitive Interface>>+=
pstd::optional<ShapeIntersection> Intersect(const Ray &r,
                                            Float tMax = Infinity) const;
bool IntersectP(const Ray &r, Float tMax = Infinity) const;
```

在找到一个交点后，#raw("Primitive") 的 #raw("Intersect()") 方法还负责为其返回的 #raw("ShapeIntersection") 中的 #raw("SurfaceInteraction") 初始化若干成员变量。前两个是该形状材质的表示及其发射属性（如果它本身是发射体）。为方便起见，#raw("SurfaceInteraction") 提供了一个设置这些变量的方法，从而降低了无意中遗漏设置其中某些变量的风险。后两个与介质散射属性相关，初始化它们的代码片段将在 11.4 节中描述。

```
<<SurfaceInteraction Public Methods>>+=
void SetIntersectionProperties(Material mtl, Light area,
        const MediumInterface *primMediumInterface, Medium rayMedium) {
    material = mtl;
    areaLight = area;
    <<Set medium properties at surface intersection>>
}
```

```
<<SurfaceInteraction Public Members>>+=
Material material;
Light areaLight;
```

=== 7.1.1 几何图元

#raw("GeometricPrimitive") 类提供了 #raw("Primitive") 接口的一个基本实现，它存储了可能与形状相关联的多种属性。

```
<<GeometricPrimitive Definition>>=
class GeometricPrimitive {
  public:
    <<GeometricPrimitive Public Methods>>
  private:
    <<GeometricPrimitive Private Members>>
};
```

每个 #raw("GeometricPrimitive") 持有一个 #raw("Shape")，其中包含其外观属性的描述，包括它的材质、它作为光源时的发射属性、其表面两侧的参与介质，以及一个可选的#emph[alpha 纹理]，可用于使形状表面的某些部分消失。

```
<<GeometricPrimitive Private Members>>=
Shape shape;
Material material;
Light areaLight;
MediumInterface mediumInterface;
FloatTexture alpha;
```

#raw("GeometricPrimitive") 构造函数根据传递给它的参数初始化这些变量。它非常简单直接，因此我们在此不列出其代码。

#raw("Primitive") 接口的大多数方法都会首先调用相应的 #raw("Shape") 方法。例如，它的 #raw("Bounds()") 方法直接返回来自 #raw("Shape") 的包围盒。

```
<<GeometricPrimitive Method Definitions>>=
Bounds3f GeometricPrimitive::Bounds() const {
    return shape.Bounds();
}
```

#raw("GeometricPrimitive::Intersect()") 调用其 #raw("Shape") 的 #raw("Intersect()") 方法来执行实际的求交测试，并在存在交点时初始化一个 #raw("ShapeIntersection") 来描述该交点。如果找到交点，则会执行特定于 #raw("GeometricPrimitive") 的额外处理。

```
<<GeometricPrimitive Method Definitions>>+=
pstd::optional<ShapeIntersection>
GeometricPrimitive::Intersect(const Ray &r, Float tMax) const {
    pstd::optional<ShapeIntersection> si = shape.Intersect(r, tMax);
    if (!si) return {};
    <<Test intersection against alpha texture, if present>>
    <<Initialize SurfaceInteraction after Shape intersection>>
    return si;
}
```

如果形状关联了 alpha 纹理，那么在报告成功求交之前，需要先用该 alpha 纹理测试交点。（纹理接口的定义及若干实现见第 10 章。）可以将 alpha 纹理看作定义在形状表面上的标量函数，用于指示表面在每个点处是否实际存在。alpha 值为 0 表示表面不存在，值为 1 表示表面存在。alpha 纹理适合用来表示树叶之类的对象：一片叶子可以建模为单个三角形或双线性面片，再由 alpha 纹理裁出边缘，从而保留叶子的精细轮廓。

```
<<Test intersection against alpha texture, if present>>=
if (alpha) {
    if (Float a = alpha.Evaluate(si->intr); a < 1) {
        <<Possibly ignore intersection based on stochastic alpha test>>
   }
}
```

如果 alpha 纹理在交点处的值为 0 或 1，那么很容易判断形状报告的交点是否有效。对于介于两者之间的 alpha 值，正确答案就没那么明确了。

一种可能的做法是使用固定阈值——例如，接受所有 alpha 为 1 的交点，并忽略其余交点。然而，这种方法会导致最终边界处出现生硬的过渡。另一种选择是从求交方法返回 alpha 值，交由调用代码处理，这实际上是将表面在这些点处视为部分透明。不过，这种方法不仅会使 #raw("Primitive") 的求交接口更加复杂，还会给积分器增加新的负担：它们既需要计算这些交点处的着色，又需要额外追踪一条光线，以找出其后方可见的内容。

#emph[随机 alpha 测试]解决了这些问题。使用这种测试时，与形状的交点会以与 alpha 纹理值成比例的概率被随机报告。该方法易于实现，在 alpha 为 0 或 1 时能得到符合预期的结果，并且只要样本数量足够，就能获得比使用固定阈值更好的结果。图 7.1 对这些方法进行了比较。

#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f01.svg", width: 288.0pt)
  ],
  caption: [图 7.1：随机 alpha 测试与使用固定阈值的比较。(a) 示例场景：两根冷杉枝条使用带有 alpha 纹理的单个四边形建模。(b) 如果对 alpha 测试使用固定阈值，形状无法得到忠实还原。这里使用的阈值为 1，导致轮廓收缩并出现锯齿状边缘。(c) 如果使用随机 alpha 测试，结果会呈现更平滑、更真实的过渡。],
  numbering: none,
  gap: 8pt,
)

执行随机 alpha 测试时，一个挑战是生成用于该测试的均匀随机数。对于给定的光线和形状，我们希望这个数在系统多次运行之间保持不变；这是使 #raw("pbrt") 所执行的一组计算具有确定性的重要一环，对调试非常有帮助。如果系统每次运行都使用不同的随机数，那么某些运行可能会遇到运行时错误，而另一些运行则不会。然而，对不同的光线必须使用不同的随机数，这一点同样重要；否则，该方法可能会退化为与使用固定阈值相同的效果。

#raw("HashFloat()") 实用函数为这个问题提供了解决方案。这里用它来计算一个介于 0 和 1 之间的随机浮点值，以供 alpha 测试使用；该值由光线的原点和方向决定。

```
<<Possibly ignore intersection based on stochastic alpha test>>=
Float u = (a <= 0) ? 1.f : HashFloat(r.o, r.d);
if (u > a) {
    <<Ignore this intersection and trace a new ray>>
}
```

如果 alpha 测试表明应忽略该交点，则使用当前的 #raw("GeometricPrimitive") 再执行一次求交测试，并递归调用 #raw("Intersect()")。这项额外测试对于球体之类的形状很重要，因为在这些形状中，我们可能会拒绝最近的交点，但光线随后会在更远处再次与该形状相交。进行递归调用时，需要调整传入的 #raw("tMax") 值，以计入沿光线到最初接受 alpha 测试的交点之间的距离。随后，如果它报告了交点，则所报告的 #raw("tHit") 值也应将这一段距离计算在内。

```
<<Ignore this intersection and trace a new ray>>=
Ray rNext = si->intr.SpawnRay(r.d);
pstd::optional<ShapeIntersection> siNext = Intersect(rNext, tMax - si->tHit);
if (siNext)
    siNext->tHit += si->tHit;
return siNext;
```

得到有效交点后，#raw("GeometricPrimitive") 就可以继续完成 #raw("SurfaceInteraction") 对该交点的表示。

```
<<Initialize SurfaceInteraction after Shape intersection>>=
si->intr.SetIntersectionProperties(material, areaLight, &mediumInterface,
                                   r.medium);
```

#raw("IntersectP()") 方法还必须处理 #raw("GeometricPrimitive") 关联了 alpha 纹理的情况。在这种情况下，可能需要考虑光线与该形状的所有交点，才能确定是否存在有效交点。由于形状中的 #raw("IntersectP()") 实现一旦找到任何交点就会提前返回，而且不会返回与交点相关的几何信息，因此这种情况下要执行完整的求交测试。在更常见的不带 alpha 纹理的情况下，可以直接调用 #raw("Shape::IntersectP()")。

```
<<GeometricPrimitive Method Definitions>>+=
bool GeometricPrimitive::IntersectP(const Ray &r, Float tMax) const {
    if (alpha)
        return Intersect(r, tMax).has_value();
    else
        return shape.IntersectP(r, tMax);
}
```

场景中的大多数对象既不发光，也没有 alpha 纹理。此外，通常只有少数对象表示两种不同参与介质之间的边界。在这些常见情况下，为 #raw("GeometricPrimitive") 的相应成员变量存储 #raw("nullptr") 值会造成浪费。因此，#raw("pbrt") 还提供了 #raw("SimplePrimitive")；它同样实现了 #raw("Primitive") 接口，但不会存储这些值。在条件允许时，将解析后的场景表示转换为渲染场景的代码会使用 #raw("SimplePrimitive") 来代替 #raw("GeometricPrimitive")。

```
<<SimplePrimitive Definition>>=
class SimplePrimitive {
  public:
    <<SimplePrimitive Public Methods>>
  private:
    <<SimplePrimitive Private Members>>
};
```

由于 #raw("SimplePrimitive") 只存储形状和材质，因此可节省 32 字节内存。对于包含数百万个图元的场景，总体节省量可能相当可观。

```
<<SimplePrimitive Private Members>>=
Shape shape;
Material material;
```

这里不再给出 #raw("SimplePrimitive") 实现的其余部分；实际上，它是 #raw("GeometricPrimitive") 的一个简化子集。

=== 7.1.2 对象实例化与运动中的图元

#figure(
  [

  ],
  caption: [图 7.2：这个室外场景大量使用实例化来压缩场景描述。场景中只有 2400 万个互不相同的三角形，但由于通过实例化复用了对象，其总体几何复杂度达到了 31 亿个三角形。#emph[（场景由 Laubwerk 提供。）]],
  numbering: none,
  gap: 8pt,
)

对象实例化是渲染中的一种经典技术，它复用单个几何体集合的变换副本，并将其放置在场景中的多个位置。例如，在一个拥有数千个相同座椅的音乐厅模型中，如果所有座椅都引用单个座椅的共享几何表示，那么场景描述的大小可以大幅压缩。图 7.2 中的生态系统场景包含 23,241 株不同类型的植物，但只有 31 个独特的植物模型。由于每个植物模型都被实例化多次，每个实例使用不同的变换，因此完整场景总共有 31 亿个三角形。然而，得益于通过对象实例化实现的基本图元复用，内存中仅存储了 2400 万个三角形。使用对象实例化渲染该场景时，#raw("pbrt") 仅占用略高于 4 GB 的内存（BVH 占 1.7 GB，#raw("Primitive") 占 707 MB，三角形网格占 877 MB，纹理图像占 846 MB），而如果不使用实例化，则需要超过 516 GB 的内存。#footnote[渲染这个场景时，#raw("pbrt") 的上一版本使用了 7 GB 内存；其中大部分差异源于内存效率较低的 #raw("Primitive") 表示方式、为每个 #raw("Shape") 和每个 #raw("Primitive") 存储的虚函数指针，以及即使纹理原本以 8 位值存储，仍对图像纹理像素使用 32 位浮点数。]

#raw("TransformedPrimitive") 类对 #raw("Primitive") 接口的实现使得对象实例化在 #raw("pbrt") 中成为可能。它并不持有一个形状，而是存储单个 #raw("Primitive") 以及一个插入到底层图元与其在场景中的表示之间的 #raw("Transform")。这个额外的变换使得对象实例化得以实现。

回顾第 6 章，#raw("Shape") 本身已经应用了从物体空间到渲染空间的变换以将其放置在场景中。如果一个形状被 #raw("TransformedPrimitive") 所持有，那么该形状所理解的渲染空间就不是实际的场景渲染空间——只有在 #raw("TransformedPrimitive") 的变换也被应用之后，该形状才真正处于渲染空间中。对于此处所述的应用，让形状完全不知道额外施加的变换是有意义的。对于被实例化的图元，让 #raw("Shape") 知道所有实例变换的用途有限：我们不希望 #raw("TriangleMesh") 为每个实例变换复制其顶点位置并将它们一路变换到渲染空间，因为这样会抵消对象实例化带来的内存节省。

```
<<TransformedPrimitive Definition>>=
class TransformedPrimitive {
  public:
    <<TransformedPrimitive Public Methods>>
  private:
    <<TransformedPrimitive Private Members>>
};
```

#raw("TransformedPrimitive") 的构造函数接受一个表示模型的 #raw("Primitive") 以及将其放置在场景中的变换。如果被实例化的几何体由多个 #raw("Primitive") 描述，那么调用代码负责将它们放入一个聚合体中，从而这里只需存储单个 #raw("Primitive")。

```
<<TransformedPrimitive Public Methods>>=
TransformedPrimitive(Primitive primitive,
                     const Transform *renderFromPrimitive)
    : primitive(primitive), renderFromPrimitive(renderFromPrimitive) { }
```

```
<<TransformedPrimitive Private Members>>=
Primitive primitive;
const Transform *renderFromPrimitive;
```

#raw("TransformedPrimitive") 的关键任务是在它所实现的 #raw("Primitive") 接口与它所持有的 #raw("Primitive") 之间架起桥梁，同时考虑从图元空间到渲染空间变换的影响。如果 #raw("primitive") 成员拥有自己的变换，那么该变换应被解释为从物体空间到 #raw("TransformedPrimitive") 坐标系的变换。到渲染空间的完整变换需要这两个变换共同作用。

```
<<TransformedPrimitive Public Methods>>+=
Bounds3f Bounds() const {
    return (*renderFromPrimitive)(primitive.Bounds());
}
```

#raw("Intersect()") 方法也必须考虑该变换，包括传递给所持有图元的光线以及它返回的任何相交信息。

```
<<TransformedPrimitive Method Definitions>>=
pstd::optional<ShapeIntersection>
TransformedPrimitive::Intersect(const Ray &r, Float tMax) const {
    <<Transform ray to primitive-space and intersect with primitive>>
    <<Return transformed instance’s intersection information>>
}
```

该方法首先将给定的光线变换到图元的坐标系中，并将变换后的光线传递给它的 #raw("Intersect()") 例程。

```
<<Transform ray to primitive-space and intersect with primitive>>=
Ray ray = renderFromPrimitive->ApplyInverse(r, &tMax);
pstd::optional<ShapeIntersection> si = primitive.Intersect(ray, tMax);
if (!si) return {};
```

在得到一个相交之后，#raw("SurfaceInteraction") 需要被变换到渲染空间；#raw("primitive") 的相交方法已经将 #raw("SurfaceInteraction") 变换到它所理解的渲染空间，因此这里我们只需应用 #raw("TransformedPrimitive") 所持有的额外变换的效果。

请注意，图元返回的任何 #raw("ShapeIntersection::tHit") 值都可以原样返回给调用者；参见第 6.1.4 节中关于相交坐标系和光线 $t$ 值的讨论。

```
<<Return transformed instance’s intersection information>>=
si->intr = (*renderFromPrimitive)(si->intr);
return si;
```

#raw("IntersectP()") 方法与之类似，因此此处省略。

#raw("AnimatedPrimitive") 类使用一个 #raw("AnimatedTransform") 来代替 #raw("TransformedPrimitive") 所存储的 #raw("Transform")。因此，它使得场景中图元的刚体动画成为可能。参见图 fig:spinning-spheres，其中展示了由动画变换引起的运动模糊。

```
<<AnimatedPrimitive Definition>>=
class AnimatedPrimitive {
  public:
    <<AnimatedPrimitive Public Methods>>
  private:
    <<AnimatedPrimitive Private Members>>
};
```

#raw("AnimatedTransform") 类比 #raw("Transform") 占用多得多的内存。在开发 #raw("pbrt") 所使用的系统上，前者占用 696 字节内存，而后者占用 128 字节。因此，正如 #raw("GeometricPrimitive") 与 #raw("SimplePrimitive") 的情况一样，仅对实际有动画的形状使用 #raw("AnimatedPrimitive") 是值得的。进行这种区分是构建用于渲染的场景描述的代码的任务。

```
<<AnimatedPrimitive Private Members>>=
Primitive primitive;
AnimatedTransform renderFromPrimitive;
```

通过 #raw("AnimatedTransform::MotionBounds()") 方法可以求得该图元在帧的时间范围内的包围盒。

```
<<AnimatedPrimitive Public Methods>>=
Bounds3f Bounds() const {
    return renderFromPrimitive.MotionBounds(primitive.Bounds());
}
```

我们还将跳过 #raw("AnimatedPrimitive") 相交方法其余实现的介绍；它们与 #raw("TransformedPrimitive") 的实现类似，只是使用了一个 #raw("AnimatedTransform")。

== 7.2 聚合体

光线相交加速结构是任何光线追踪器核心组件之一。如果没有减少不必要的光线相交测试次数的算法，在场景中追踪一条光线所需的时间将与场景中图元的数量成线性关系，因为该光线需要与每个图元进行测试才能找到最近的相交点。然而，在大多数场景中这样做极其浪费，因为光线根本不会经过绝大多数图元的附近。加速结构的目标是允许快速、同时地排除一组图元，并对搜索过程进行排序，使得较近的相交点更有可能被首先找到，而较远的相交点则可能被忽略。

由于光线与物体的相交可能占据光线追踪器的大部分执行时间，人们在光线相交加速算法方面进行了大量研究。我们不会在这里尝试探讨所有这些工作，而是请有兴趣的读者参阅本章末尾“扩展阅读”部分中的参考文献。

宽泛地说，解决该问题主要有两种方法：空间剖分和物体剖分。空间剖分算法将三维空间分解为多个区域（例如，通过在场景上叠加一个轴对齐包围盒网格），并记录哪些图元与哪些区域重叠。在某些算法中，区域还可以根据与之重叠的图元数量进行自适应细分。当需要求光线相交时，会计算光线所经过的区域序列，并且只对重叠区域中的图元进行相交测试。

相反，物体剖分则是基于逐步将场景中的物体分解为更小的相邻物体组。例如，一个房间的模型可能被分解为四面墙、一个天花板和一把椅子。如果光线与房间的包围体不相交，那么它的所有图元都可以被剔除。否则，光线将与每个图元进行测试。例如，如果光线与椅子的包围体相交，那么它可能会与椅子的每条腿、座面和靠背进行测试。否则，椅子将被剔除。

这两种方法在解决光线相交计算需求这一普遍问题上都相当成功；没有根本性的理由更倾向于其中一种。#raw("BVHAggregate") 基于物体剖分，而 #raw("KdTreeAggregate")（在本书在线版中介绍）基于空间剖分。两者都定义在文件 #raw("cpu/aggregates.h") 和 #raw("cpu/aggregates.cpp") 中。

与 #raw("TransformedPrimitive") 和 #raw("AnimatedPrimitive") 类一样，聚合体的求交方法不负责设置交点处的材质、面光源和介质信息：这些信息均由实际相交的图元设置，聚合体不应修改它们。

== 7.3 层次包围盒

层次包围盒（BVH）是一种基于图元细分的光线求交加速方法，其中图元被划分为一个由互不相交集合构成的层次结构。（相比之下，空间细分通常将空间划分为由互不相交集合构成的层次结构。）图 7.3 展示了一个简单场景的层次包围盒。图元存储在叶节点中，每个节点则存储其下方节点中所有图元的包围盒。因此，当光线遍历这棵树时，只要它没有与某个节点的包围盒相交，就可以跳过该节点下方的整棵子树。

#figure(
  [
#fig-bvh()
  ],
  caption: [图 7.3：简单场景的层次包围盒。(a) 一小组图元，包围盒用虚线表示。图元根据邻近程度聚合；这里，球体和等边三角形先由另一个包围盒包围，然后再由一个涵盖整个场景的包围盒包围（两者均用实线表示）。(b) 对应的层次包围盒。根节点保存整个场景的包围盒。这里它有两个子节点：一个存储涵盖球体和等边三角形的包围盒（这两个图元又是它的子节点），另一个存储包含细长三角形的包围盒。],
  numbering: none,
  gap: 8pt,
)

图元细分的一个性质是，每个图元在层次结构中只出现一次。相比之下，在空间细分中，一个图元可能与多个空间区域重叠，因此当光线穿过这些区域时，可能会对该图元进行多次求交测试。#footnote[#emph[邮箱]技术可用于避免空间细分加速结构中的这些重复求交，不过在存在多线程的情况下，其实现可能比较棘手。有关邮箱技术的更多信息见“延伸阅读”一节。] 这一性质的另一个影响是，表示图元细分层次结构所需的内存量是有界的。对于每个叶节点存储单个图元的二叉 BVH，节点总数为 $2 n - 1$，其中 $n$ 是图元数量。（共有 $n$ 个叶节点和 $n - 1$ 个内部节点。）如果叶节点存储多个图元，所需的节点会更少。

BVH 的构建效率高于 kd 树，而且通常在数值上更稳健，也比 kd 树更不容易因舍入误差而漏掉相交。因此，BVH 聚合体 #raw("BVHAggregate") 是 #raw("pbrt") 中的默认加速结构。

```
<<BVHAggregate Definition>>=
class BVHAggregate {
  public:
    <<BVHAggregate Public Types>>
    <<BVHAggregate Public Methods>>
  private:
    <<BVHAggregate Private Methods>>
    <<BVHAggregate Private Members>>
};
```

其构造函数接受一个枚举值，用于描述在划分图元以构建树时使用四种算法中的哪一种。默认值 #raw("SAH") 表示应使用基于“表面积启发式”的算法，该算法将在第 7.3.2 节讨论。另一种选择 #raw("HLBVH") 将在第 7.3.3 节讨论，它的构建效率更高（也更容易并行化），但所构建的树不如 #raw("SAH") 有效。其余两种方法使用的计算量更少，但构建出的树质量相当低。它们主要用于凸显前两种方法的优越性。

```
<<BVHAggregate Public Types>>=
enum class SplitMethod { SAH, HLBVH, Middle, EqualCounts };
```

除了枚举值之外，构造函数还接受图元本身，以及任一叶节点中可包含的图元数量上限。

```
<<BVHAggregate Method Definitions>>=
BVHAggregate::BVHAggregate(std::vector<Primitive> prims,
        int maxPrimsInNode, SplitMethod splitMethod)
    : maxPrimsInNode(std::min(255, maxPrimsInNode)),
      primitives(std::move(prims)), splitMethod(splitMethod) {
    <<Build BVH from primitives>>
}
```

```
<<BVHAggregate Private Members>>=
int maxPrimsInNode;
std::vector<Primitive> primitives;
SplitMethod splitMethod;
```

=== 7.3.1 BVH 构建

这里的 BVH 构建分为三个阶段。首先，计算每个图元的包围信息，并将其存储在一个数组中，供构建树时使用。接着，根据 #raw("splitMethod") 中编码的算法选择来构建树。构建结果是一棵二叉树，其中每个内部节点保存指向其子节点的指针，每个叶节点保存对一个或多个图元的引用。最后，将这棵树转换为一种更紧凑（因而也更高效）的无指针表示，以供渲染时使用。（与在构建树的过程中直接计算无指针表示相比，采用这种方式实现起来更容易；后者同样也是可行的。）

```
<<Build BVH from primitives>>=
<<Initialize bvhPrimitives array for primitives>>
<<Build BVH for primitives using bvhPrimitives>>
<<Convert BVH into compact representation in nodes array>>
```

对于要存储在 BVH 中的每个图元，#raw("BVHPrimitive") 结构的一个实例会保存其完整包围盒及其在 #raw("primitives") 数组中的索引。

```
<<Initialize bvhPrimitives array for primitives>>=
std::vector<BVHPrimitive> bvhPrimitives(primitives.size());
for (size_t i = 0; i < primitives.size(); ++i)
    bvhPrimitives[i] = BVHPrimitive(i, primitives[i].Bounds());
```

```
<<BVHPrimitive Definition>>=
struct BVHPrimitive {
    BVHPrimitive(size_t primitiveIndex, const Bounds3f &bounds)
        : primitiveIndex(primitiveIndex), bounds(bounds) {}
    size_t primitiveIndex;
    Bounds3f bounds;
    <<BVHPrimitive Public Methods>>
};
```

一种简单的方法会提供包围盒的质心。

```
<<BVHPrimitive Public Methods>>=
Point3f Centroid() const { return .5f * bounds.pMin + .5f * bounds.pMax; }
```

现在可以开始构建层次结构了。除了初始化指向 BVH 根节点的指针 #raw("root") 之外，树构建过程还有一个重要的副作用：一个新的 #raw("Primitive") 数组会被存入 #raw("orderedPrims")；该数组按顺序存储图元，使每个叶节点中的图元在数组中占据一个连续区间。树构建完成后，它会与原来的 #raw("primitives") 数组交换。

```
<<Build BVH for primitives using bvhPrimitives>>=
<<Declare Allocators used for BVH construction>>
std::vector<Primitive> orderedPrims(primitives.size());
BVHBuildNode *root;
<<Build BVH according to selected splitMethod>>
```

初始 BVH 的内存使用以下 #raw("Allocator") 分配。注意，它们都基于 C++ 标准库的 #raw("pmr::monotonic_buffer_resource")，后者能够高效地从较大的缓冲区中分配内存。与使用通用分配器相比，这种方法不仅计算效率更高，而且由于每次分配所维护的簿记信息更少，总内存占用也更低。我们发现，对于复杂场景，如果使用默认内存分配算法来代替这些方法，内存占用会增加约 10%，耗时也会增加约 10%。

由于多个线程在没有互斥的情况下不能并发使用 #raw("pmr::monotonic_buffer_resource") 类，因此在 BVH 构建中并行执行的部分，每个线程都会借助 #raw("ThreadLocal") 类为它们进行按线程分配。非并行代码则可以直接使用 #raw("alloc")。

```
<<Declare Allocators used for BVH construction>>=
pstd::pmr::monotonic_buffer_resource resource;
Allocator alloc(&resource);
using Resource = pstd::pmr::monotonic_buffer_resource;
std::vector<std::unique_ptr<Resource>> threadBufferResources;
ThreadLocal<Allocator> threadAllocators([&threadBufferResources]() {
    threadBufferResources.push_back(std::make_unique<Resource>());
    auto ptr = threadBufferResources.back().get();
    return Allocator(ptr);
});
```

如果选择了 HLBVH 构建算法，则调用 #raw("buildHLBVH()") 来构建树。其余三种构建算法均由 #raw("buildRecursive()") 处理。对这些函数的初始调用会传入所有待存储的图元。每个函数都会返回一个指向由所给图元构建出的 BVH 根节点的指针，该 BVH 使用 #raw("BVHBuildNode") 结构表示；同时返回所创建节点的总数，该数值存储在 #raw("totalNodes") 中。这个值由 #raw("std::atomic") 类型的变量表示，以便多个并行执行的线程能够正确地修改它。

```
<<Build BVH according to selected splitMethod>>=
std::atomic<int> totalNodes{0};
if (splitMethod == SplitMethod::HLBVH) {
    root = buildHLBVH(alloc, bvhPrimitives, &totalNodes, orderedPrims);
} else {
    std::atomic<int> orderedPrimsOffset{0};
    root = buildRecursive(threadAllocators,
                          pstd::span<BVHPrimitive>(bvhPrimitives),
                          &totalNodes, &orderedPrimsOffset, orderedPrims);
}
primitives.swap(orderedPrims);
```

每个 #raw("BVHBuildNode") 表示 BVH 的一个节点。所有节点都存储一个 #raw("Bounds3f")，表示该节点下所有子节点的包围盒。每个内部节点在 #raw("children") 中存储指向其两个子节点的指针。内部节点还记录了图元划分时所沿的坐标轴（用于将图元分配到两个子节点）；该信息用于提升遍历算法的性能。叶节点记录存储了哪些图元；#raw("BVHAggregate::primitives") 数组中从偏移量 #raw("firstPrimOffset") 开始到但不包括 $mono("first") mono("P") mono("rim") mono("O") mono("ffset") + mono("n") mono("P") mono("rimitives")$ 的元素即为该叶节点中的图元。（这就是为什么需要对图元数组进行重排序——以便使用这种表示方式，而不是例如在每个叶节点存储一个大小可变的图元索引数组。）

```
<<BVHBuildNode Definition>>=
struct BVHBuildNode {
    <<BVHBuildNode Public Methods>>
Bounds3f bounds;
    BVHBuildNode *children[2];
    int splitAxis, firstPrimOffset, nPrimitives;
};
```

我们将通过子节点指针的值是否为 #raw("nullptr") 来区分叶节点和内部节点。

```
<<BVHBuildNode Public Methods>>=
void InitLeaf(int first, int n, const Bounds3f &b) {
    firstPrimOffset = first;
    nPrimitives = n;
    bounds = b;
    children[0] = children[1] = nullptr;
}
```

#raw("InitInterior()") 方法要求两个子节点已经创建完成，以便传入它们的指针。这一要求使得计算内部节点的包围变得容易，因为子节点的包围盒是立即可用的。

```
<<BVHBuildNode Public Methods>>+=
void InitInterior(int axis, BVHBuildNode *c0, BVHBuildNode *c1) {
    children[0] = c0;
    children[1] = c1;
    bounds = Union(c0->bounds, c1->bounds);
    splitAxis = axis;
    nPrimitives = 0;
}
```

除了用于 BVH 节点和 #raw("BVHPrimitive") 结构体数组的分配器之外，#raw("buildRecursive()") 还接受一个指针 #raw("totalNodes")，用于跟踪已创建的 BVH 节点总数；有了这个值，之后就可以精确分配恰好合适数量的更紧凑的 #raw("LinearBVHNode")。

#raw("orderedPrims") 数组用于在图元被存入树的叶节点时存储图元引用。它最初被分配了足够容纳所有图元的条目，尽管所有条目都是 #raw("nullptr")。当创建叶节点时，#raw("buildRecursive()") 会为其图元在数组中申请足够数量的条目；#raw("orderedPrimsOffset") 从 0 开始，记录下一个空闲条目的位置。它同样是一个原子变量，以便多个线程可以并发地从数组中分配空间。回想一下，当树的构建完成时，#raw("BVHAggregate::primitives") 会被替换为这里创建的有序图元数组。

```
<<BVHAggregate Method Definitions>>+=
BVHBuildNode *BVHAggregate::buildRecursive(
        ThreadLocal<Allocator> &threadAllocators,
        pstd::span<BVHPrimitive> bvhPrimitives,
        std::atomic<int> *totalNodes, std::atomic<int> *orderedPrimsOffset,
        std::vector<Primitive> &orderedPrims) {
    Allocator alloc = threadAllocators.Get();
    BVHBuildNode *node = alloc.new_object<BVHBuildNode>();
    <<Initialize BVHBuildNode for primitive range>>
    return node;
}
```

如果 #raw("bvhPrimitives") 只有一个图元，则递归已到底，将创建一个叶节点。否则，该方法会使用某种划分算法对其元素进行划分，并重排数组元素使其表示划分后的子集。如果划分成功，这两个图元集合将依次传入递归调用，这些调用自身会返回指向当前节点两个子节点的指针。

```
<<Initialize BVHBuildNode for primitive range>>=
++*totalNodes;
<<Compute bounds of all primitives in BVH node>>
if (bounds.SurfaceArea() == 0 || bvhPrimitives.size() == 1) {
    <<Create leaf BVHBuildNode>>
} else {
    <<Compute bound of primitive centroids and choose split dimension dim>>
    <<Partition primitives into two sets and build children>>
}
```

无论创建的是内部节点还是叶节点，都需要用到图元的包围盒，因此会在做出该判断之前先计算它们。

```
<<Compute bounds of all primitives in BVH node>>=
Bounds3f bounds;
for (const auto &prim : bvhPrimitives)
    bounds = Union(bounds, prim.bounds);
```

在叶节点处，与该叶节点重叠的图元会被追加到 #raw("orderedPrims") 数组中，并初始化一个叶节点对象。由于 #raw("orderedPrimsOffset") 是一个 #raw("std::atomic") 变量且 #raw("fetch_add()") 是原子操作，多个线程可以安全地并发执行此操作而无需进一步的同步：每个线程都能分配到 #raw("orderedPrimitives") 数组中属于自己的一段，随后可以安全地写入。

```
<<Create leaf BVHBuildNode>>=
int firstPrimOffset = orderedPrimsOffset->fetch_add(bvhPrimitives.size());
for (size_t i = 0; i < bvhPrimitives.size(); ++i) {
    int index = bvhPrimitives[i].primitiveIndex;
    orderedPrims[firstPrimOffset + i] = primitives[index];
}
node->InitLeaf(firstPrimOffset, bvhPrimitives.size(), bounds);
return node;
```

对于内部节点，图元集合必须划分到两个子节点的子树中。给定 $n$ 个图元，通常有 $2^(n - 1) - 2$ 种可能的方式将它们划分为两个非空组。在实践中构建 BVH 时，通常只考虑沿坐标轴的划分，这意味着大约有 $3 n$ 种候选划分。（在每条轴上，每个图元可以被放入第一个划分或第二个划分。）

这里，我们只选择三个坐标轴中的一个来划分图元。我们选择 #raw("bvhPrimitives") 中图元的包围盒质心跨度最大的那个轴。（另一种做法是尝试沿所有三个轴划分图元并选择结果最好的那个，但在实践中这种方法已经效果很好。）这种做法在许多场景中都能给出良好的划分；图 7.4 展示了这一策略。

#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f04.svg", width: 155.3pt)
  ],
  caption: [图 7.4：选择划分图元所沿的坐标轴。#raw("BVHAggregate") 根据哪条轴上图元包围盒质心的范围最大来选择划分图元所沿的坐标轴。图中（二维情形），质心沿 $y$ 轴的跨度最大（坐标轴上的实心点），因此图元将沿 $y$ 进行划分。],
  numbering: none,
  gap: 8pt,
)

总体目标是选择一种划分，使得到的两个图元集合的包围盒之间没有太多重叠——如果存在大量重叠，那么在遍历树时就会更频繁地需要同时遍历两个子节点的子树，从而比能够更有效地剔除图元集合时需要更多的计算。关于寻找有效图元划分的思想很快将在表面积启发式的讨论中更加严格地阐述。

```
<<Compute bound of primitive centroids and choose split dimension dim>>=
Bounds3f centroidBounds;
for (const auto &prim : bvhPrimitives)
    centroidBounds = Union(centroidBounds, prim.Centroid());
int dim = centroidBounds.MaxDimension();
```

如果所有质心点都位于同一位置（即质心包围盒体积为零），则递归停止，并用这些图元创建一个叶节点；在这种（不常见的）情形下，这里任何一种划分方法都不有效。否则，图元将使用所选方法进行划分，并传给对 #raw("buildRecursive()") 的两个递归调用。

```
<<Partition primitives into two sets and build children>>=
if (centroidBounds.pMax[dim] == centroidBounds.pMin[dim]) {
    <<Create leaf BVHBuildNode>>
} else {
    int mid = bvhPrimitives.size() / 2;
    <<Partition primitives based on splitMethod>>
    BVHBuildNode *children[2];
    <<Recursively build BVHs for children>>
    node->InitInterior(dim, children[0], children[1]);
}
```

这两个递归调用访问的是相互独立的数据，除了它们在 #raw("orderedPrims") 数组中通过递增 #raw("orderedPrimsOffset") 来分配空间时——如前所述，这是线程安全的。因此，当活跃图元的数量足够多时，这些调用可以并行执行，从而提升 BVH 构建的性能。

```
<<Recursively build BVHs for children>>=
if (bvhPrimitives.size() > 128 * 1024) {
    <<Recursively build child BVHs in parallel>>
} else {
    <<Recursively build child BVHs sequentially>>
}
```

一个对两个元素进行迭代的并行 #raw("for") 循环就足以暴露可用的并行性。在 #raw("pbrt") 的 #raw("ParallelFor()") 实现中，当前线程将处理第一个递归调用，而另一个线程（如果可用）可以处理第二个。#raw("ParallelFor()") 在所有循环迭代完成之前不会返回，因此我们可以安全地继续执行，并确信当它返回时两个 #raw("children") 都已完全初始化。

```
<<Recursively build child BVHs in parallel>>=
ParallelFor(0, 2, [&](int i) {
    if (i == 0)
        children[0] =
            buildRecursive(threadAllocators, bvhPrimitives.subspan(0, mid),
                           totalNodes, orderedPrimsOffset, orderedPrims);
    else
        children[1] =
            buildRecursive(threadAllocators, bvhPrimitives.subspan(mid),
                           totalNodes, orderedPrimsOffset, orderedPrims);
});
```

非并行情形的代码 \<\<Recursively build child BVHs sequentially\>\> 与之等价，只是没有并行的 #raw("for") 循环。因此我们在此没有将其列出。

我们也不会在此列出代码片段 \<\<Partition primitives based on #raw("splitMethod")\>\>；它只是使用 #raw("BVHAggregate::splitMethod") 的值来确定使用哪种图元划分方案。这三种方案将在接下来几页中介绍。

一种简单的 #raw("splitMethod") 是 #raw("Middle")，它首先计算图元质心在分割轴上的中点。该方法在 \<\<Partition primitives through node’s midpoint\>\> 代码片段中实现。根据图元质心位于该中点之上还是之下，将图元分为两个集合。这种划分很容易通过 C++ 标准库函数 #raw("std::partition()") 完成：该函数接受数组中的一系列元素和一个比较函数，并重新排列数组中的元素，使所有对给定谓词函数返回 #raw("true") 的元素都位于返回 #raw("false") 的元素之前。#raw("std::partition()") 返回指向第一个对谓词取 #raw("false") 值的元素的指针。图 7.5 展示了这种方法，包括它效果好和效果不好的情形。

如果所有图元的包围盒都很大且相互重叠，这种分割方法可能无法将图元分成两组。在这种情况下，程序会继续尝试 #raw("SplitMethod::EqualCounts") 方法。

```
<<Partition primitives through node’s midpoint>>=
Float pmid = (centroidBounds.pMin[dim] + centroidBounds.pMax[dim]) / 2;
auto midIter =
    std::partition(bvhPrimitives.begin(), bvhPrimitives.end(),
        [dim, pmid](const BVHPrimitive &pi) {
            return pi.Centroid()[dim] < pmid;
        });
mid = midIter - bvhPrimitives.begin();
if (midIter != bvhPrimitives.begin() && midIter != bvhPrimitives.end())
    break;
```

当 #raw("splitMethod") 为 #raw("SplitMethod::EqualCounts") 时，会运行 \<\<Partition primitives into equally sized subsets\>\> 代码片段。它将图元划分为两个大小相等的子集，使前一半的 $n$ 是沿所选轴质心坐标值最小的 $n / 2$，后一半则是质心坐标值最大的图元。虽然这种方法有时效果很好，但图 7.5(b) 所示的情形中，它的表现同样很差。

#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f05.svg", width: 223.4pt)
  ],
  caption: [图 7.5：基于某一轴上质心中点划分图元。(a) 对于某些图元分布，例如这里所示的分布，基于所选轴上质心的中点（粗竖线）进行划分效果很好。（所得两个图元组的包围盒以虚线表示。）(b) 对于这样的分布，中点并不是理想选择；所得的两个包围盒大幅重叠。(c) 如果改为沿这里所示的直线划分 (b) 中的同一组图元，所得包围盒会更小且完全不重叠，从而在渲染时获得更好的性能。],
  numbering: none,
  gap: 8pt,
)

这种方案也很容易通过标准库调用 #raw("std::nth_element()") 实现。它接受起始迭代器、中间迭代器和结束迭代器以及一个比较函数。它会重新排列数组，使中间迭代器所指的元素恰好是数组完全排序后应位于该位置的元素，并使中间元素之前的所有元素都小于它，而其后所有元素都大于它。这种排序可在 $O (n)$ 时间内完成，其中 $n$ 为元素数量，比完全排序数组所需的 $O (n log n)$ 开销更高效。

```
<<Partition primitives into equally sized subsets>>=
mid = bvhPrimitives.size() / 2;
std::nth_element(bvhPrimitives.begin(), bvhPrimitives.begin() + mid,
                 bvhPrimitives.end(),
    [dim](const BVHPrimitive &a, const BVHPrimitive &b) {
        return a.Centroid()[dim] < b.Centroid()[dim];
    });
```

=== 7.3.2 表面积启发式

目前用于构建光线追踪加速结构的大多数最佳算法，都基于“表面积启发式”（SAH）。到目前为止介绍的两种图元划分方法对于某些图元分布效果很好，但它们在实践中往往会选出性能较差的划分，导致光线访问树中更多节点，从而在渲染时产生不必要且低效的光线–图元求交计算。SAH 提供了一个依据充分的成本模型，可用来回答诸如“在多种图元划分方案中，哪一种能生成更适合进行光线–图元求交测试的 BVH？”或“在空间细分方案中，众多可能的空间分割位置里，哪一个能生成更好的加速结构？”之类的问题。

SAH 模型估计执行光线求交测试的计算开销，包括遍历树节点所花的时间，以及针对某种特定图元划分进行光线–图元求交测试所花的时间。构建加速结构的算法随后便可遵循最小化总成本这一目标。通常会采用贪心算法，分别最小化所构建层次结构中每个单独节点的成本。

SAH 成本模型背后的思想很直观：在构建自适应加速结构（图元细分或空间细分）的任意时刻，我们都可以只为当前区域和几何体创建一个叶节点。在这种情况下，任何穿过该区域的光线都会与所有重叠图元进行测试，并产生如下成本

#align(center)[$ sum_(i = 1)^(n) t_(upright("isect")) (i) , $]

其中 $n$ 是图元数量，$t_(upright("isect")) (i)$ 是计算光线与第 $i$ 个图元求交所需的时间。

另一种选择是分割该区域。在这种情况下，光线会产生如下成本

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ c (A , B) = t_(upright("trav")) + p_(A) sum_(i = 1)^(n_(A)) t_(upright("isect")) (a_(i)) + p_(B) sum_(i = 1)^(n_(B)) t_(upright("isect")) (b_(i)) , $, text(size: 8.5pt)[( 7.1 )])

其中 $t_(upright("trav"))$ 是遍历内部节点并确定光线穿过哪些子节点所需的时间；$p_(A)$ 和 $p_(B)$ 是光线穿过各个子节点的概率（假设采用二元细分）；$a_(i)$ 和 $b_(i)$ 是两个子节点中图元的索引；$n_(A)$ 和 $n_(B)$ 分别是与两个子节点区域重叠的图元数量。图元的划分方式会影响这两个概率的值，也会影响分割两侧各自的图元集合。

在 #raw("pbrt") 中，我们将采用一个简化假设：所有图元的 $t_(upright("isect")) (i)$ 都相同。这个假设可能与现实相差不大，而且它所引入的误差似乎不会对加速器的性能产生太大影响。另一种可能的做法是在 #raw("Primitive") 中添加一个方法，用于返回其求交测试所需处理周期数的估计值。

概率 $p_(A)$ 和 $p_(B)$ 可以利用几何概率中的思想计算。可以证明，对于包含在另一个凸体 $B$ 内的凸体 $A$，一条均匀分布且穿过 $B$ 的随机光线同时穿过 $A$ 的条件概率，等于二者表面积 $s_(A)$ 与 $s_(B)$ 之比：

#align(center)[$ p (A | B) = frac(s_(A), s_(B)) . $]

由于我们关注的是穿过节点的光线所产生的成本，因此可以直接使用这一结果。因此，如果考虑细分空间区域 $A$，使其产生两个边界分别为 $B$ 和 $C$ 的新子区域（图 7.6），那么穿过 $A$ 的光线也穿过任一子区域的概率很容易计算。

#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f06.svg", width: 265.3pt)
  ],
  caption: [图 7.6：如果将表面积为 $s_(A)$ 的包围层次节点分割为两个子节点，其表面积分别为 $s_(B)$ 和 $s_(C)$，那么穿过 $A$ 的光线也穿过 $B$ 和 $C$ 的概率分别为 $s_(B) / s_(A)$ 和 $s_(C) / s_(A)$。],
  numbering: none,
  gap: 8pt,
)

当 #raw("splitMethod") 的值为 #raw("SplitMethod::SAH") 时，将使用 SAH 构建 BVH；算法会考察若干候选划分，找出沿所选轴使 SAH 成本估计值最小的图元划分。（这是默认的 #raw("SplitMethod")，并且在各种划分选项中，它生成的层次结构效率最高。）不过，一旦细分到只剩两个图元，该实现就会改为直接对它们进行对半划分。此时继续应用 SAH 所增加的计算成本并无益处。

```
<<Partition primitives using approximate SAH>>=
if (bvhPrimitives.size() <= 2) {
    <<Partition primitives into equally sized subsets>>
} else {
    <<Allocate BVHSplitBucket for SAH partition buckets>>
    <<Initialize BVHSplitBucket for SAH partition buckets>>
    <<Compute costs for splitting after each bucket>>
    <<Find bucket to split at that minimizes SAH metric>>
    <<Either create leaf or split primitives at selected SAH bucket>>
}
```

这里并不穷举沿轴所有 $2 n$ 种可能的划分并逐一计算 SAH 来选出最优者，而是将沿该轴的范围划分为少量等宽的桶，然后只考虑位于桶边界处的划分。这种方法比考虑所有划分更高效，同时通常仍能得到几乎同样有效的划分。图 7.7 展示了这一思想。

#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f07.svg", width: 197.1pt)
  ],
  caption: [图 7.7：使用表面积启发式为 BVH 选择分割平面。图元包围盒质心的投影范围被投影到所选的分割轴上。每个图元根据其包围盒的质心被放入沿轴的某个桶中。随后，实现会估计在每个桶边界（实线竖线）处对图元进行划分的代价，并根据表面积启发式选出代价最小的那个。],
  numbering: none,
  gap: 8pt,
)

```
<<BVHSplitBucket Definition>>=
struct BVHSplitBucket {
    int count = 0;
    Bounds3f bounds;
};
```

我们发现 12 个桶在实践中通常效果良好。一种改进方案是：当图元较多时增大该值，图元较少时减小该值。

```
<<Allocate BVHSplitBucket for SAH partition buckets>>=
constexpr int nBuckets = 12;
BVHSplitBucket buckets[nBuckets];
```

对于每个图元，下面的代码片段确定其质心所在的桶，并更新该桶的包围盒以包含该图元的包围盒。

```
<<Initialize BVHSplitBucket for SAH partition buckets>>=
for (const auto &prim : bvhPrimitives) {
    int b = nBuckets * centroidBounds.Offset(prim.Centroid())[dim];
    if (b == nBuckets) b = nBuckets - 1;
    buckets[b].count++;
    buckets[b].bounds = Union(buckets[b].bounds, prim.bounds);
}
```

现在，对于每个桶，我们都有了其中的图元数量以及它们各自包围盒的包围盒。我们希望用 SAH 估计在每个桶边界处划分的代价。下面的代码片段遍历所有桶，并初始化 #raw("cost[i]") 数组，用于存储在第 #raw("i") 个桶之后划分的估计 SAH 代价。（它不考虑最后一个桶之后的划分，因为按定义那不会真正划分图元。）

我们任意地将估计的求交代价设为 1，然后将估计的遍历代价设为 $1 / 2$。（由于决定其影响的是估计的遍历代价与求交代价的相对大小而非绝对大小，因此两者之一总可以设为 1。）然而，不仅节点遍历所需的绝对计算量——一次光线与包围盒的求交——远小于光线与图元求交所需的计算量，而且图元求交测试的完整代价还要更高。它至少包括两次动态分派的开销（一次或多次通过 #raw("Primitive")，一次通过 #raw("Shape")）、若求交成功则计算初始化一个 #raw("SurfaceInteraction") 所需的全部几何信息的代价，以及可能施加额外变换和插值动画变换所带来的其他代价。

我们有意低估了这两种代价之间的性能比值，因为各自执行的原始计算量并不能衡量其全部开销。若遍历代价更低，得到的 BVH 会更深、需要更多节点。对于复杂场景，这种额外的内存占用可能不可取。即便对于较简单的场景，光线追踪时访问更多节点通常也会引发缓存未命中的代价，这不仅可能降低该光线的性能，还可能因把其他有用数据挤出缓存而损害未来的性能。我们发现这里使用的 $2 : 1$ 比值在所有这些问题之间做出了合理的权衡。

为了能够在线性时间内选择划分，实现先对桶进行一次前向扫描，再进行一次后向扫描，以增量方式计算每个桶的代价。#footnote[#raw("pbrt") 的早期版本会为每个候选划分从头重新计算这些值，导致 O(n²) 的性能。即便这里的 n 很小，我们也发现该实现将 BVH 构建速度提升了约 2 倍。] 候选划分的数量比桶数少一，因为所有划分都位于成对的桶之间。

```
<<Compute costs for splitting after each bucket>>=
constexpr int nSplits = nBuckets - 1;
Float costs[nSplits] = {};
<<Partially initialize costs using a forward scan over splits>>
<<Finish initializing costs using a backward scan over splits>>
```

循环不变式是：#raw("countBelow") 存储位于相应候选划分之前的图元数量，#raw("boundsBelow") 存储它们的包围盒。有了这些值，就可以为每个划分求出式 (7.1) 中第一个和式的值。

```
<<Partially initialize costs using a forward scan over splits>>=
int countBelow = 0;
Bounds3f boundBelow;
for (int i = 0; i < nSplits; ++i) {
    boundBelow = Union(boundBelow, buckets[i].bounds);
    countBelow += buckets[i].count;
    costs[i] += countBelow * boundBelow.SurfaceArea();
}
```

对桶进行一次类似的后向扫描，即可完成 #raw("costs") 数组的初始化。

```
<<Finish initializing costs using a backward scan over splits>>=
int countAbove = 0;
Bounds3f boundAbove;
for (int i = nSplits; i >= 1; --i) {
    boundAbove = Union(boundAbove, buckets[i].bounds);
    countAbove += buckets[i].count;
    costs[i - 1] += countAbove * boundAbove.SurfaceArea();
}
```

得到所有代价后，对候选划分做一次线性搜索即可找到代价最小的划分。

```
<<Find bucket to split at that minimizes SAH metric>>=
int minCostSplitBucket = -1;
Float minCost = Infinity;
for (int i = 0; i < nSplits; ++i) {
    <<Compute cost for candidate split and update minimum if necessary>>
}
<<Compute leaf cost and SAH split cost for chosen split>>
```

为了找到最佳划分，我们计算式 (7.1) 的一个简化版本：忽略遍历代价以及为计算概率 $p_(A)$ 和 $p_(B)$ 而除以所有图元包围盒表面积的操作；这些对最佳划分的选择没有影响。该代价正是 #raw("costs") 中存储的内容，因此很容易找到代价最小的划分。

```
<<Compute cost for candidate split and update minimum if necessary>>=
if (costs[i] < minCost) {
    minCost = costs[i];
    minCostSplitBucket = i;
}
```

要计算一个划分的最终 SAH 代价，需要先除以整体包围盒的表面积以计算概率 $p_(A)$ 和 $p_(B)$，再加上估计的遍历代价 $1 / 2$。由于之前我们将估计的求交代价设为 1，仅创建叶节点的估计代价就等于图元数量。

```
<<Compute leaf cost and SAH split cost for chosen split>>=
Float leafCost = bvhPrimitives.size();
minCost = 1.f / 2.f + minCost / bounds.SurfaceArea();
```

如果所选的划分桶边界的估计代价低于用现有图元构建节点，或者图元数量超过了节点允许的最大值，就使用 #raw("std::partition()") 函数对 #raw("bvhPrimitives") 数组中的图元进行重排。回顾它之前的用法：它保证数组中所有使给定谓词返回 #raw("true") 的元素都位于返回 #raw("false") 的元素之前，并返回一个指向谓词首次返回 #raw("false") 的元素的指针。

```
<<Either create leaf or split primitives at selected SAH bucket>>=
if (bvhPrimitives.size() > maxPrimsInNode || minCost < leafCost) {
    auto midIter = std::partition(bvhPrimitives.begin(),
        bvhPrimitives.end(),
        [=](const BVHPrimitive &bp) {
            int b = nBuckets * centroidBounds.Offset(bp.Centroid())[dim];
            if (b == nBuckets) b = nBuckets - 1;
            return b <= minCostSplitBucket;
        });
    mid = midIter - bvhPrimitives.begin();
} else {
    <<Create leaf BVHBuildNode>>
}
```

=== 7.3.3 线性层次包围盒

使用表面积启发式构建层次包围盒能获得非常好的结果，但这种方法有两个缺点：第一，需要在场景图元上进行多趟处理，以计算树的所有层级上的 SAH 代价。第二，自顶向下的 BVH 构建难以良好地并行化：#raw("buildRecursive()") 中采用的方法——对独立子树进行并行构建——在树的顶部若干层构建完成之前，可用的独立工作有限，从而抑制了并行可扩展性。（第二个问题在 GPU 上尤为突出，因为 GPU 在缺乏大规模并行性时性能很差。）

#emph[线性层次包围盒]（LBVH）正是为解决这些问题而提出的。使用 LBVH 时，树通过对图元进行少量轻量级的处理来构建；构建时间与图元数量呈线性关系。此外，该算法能快速将图元划分为可独立处理的簇。这种处理可以相当容易地并行化，并且非常适合 GPU 实现。

LBVH 的核心思想是将 BVH 构建转化为排序问题。由于不存在一种可用于对多维数据排序的统一排序函数，LBVH 以#emph[莫顿码]为基础。莫顿码将 $n$ 维空间中相近的点映射到一维直线上相近的位置，而一维空间具有显然的排序函数。对图元完成排序后，空间上相近的图元簇会位于排序数组中连续的区段内。

莫顿码基于一种简单的变换：给定 $n$ 维整数坐标值，将这些坐标的二进制位交错排列，即可得到它们的莫顿编码表示。例如，考虑一个二维坐标 $(x , y)$，其中 $x$ 和 $y$ 的各个位分别记为 $x_(i)$ 和 $y_(i)$。相应的莫顿编码值为

#align(center)[$ ⋯ y_(3) x_(3) y_(2) x_(2) y_(1) x_(1) y_(0) x_(0) . $]

图 7.8 展示了按莫顿顺序排列的二维点。请注意，这些点是沿一条呈反向“z”形的路径依次访问的。（因此，莫顿路径有时也称为“z 顺序”。）可以看到，二维坐标相近的点在莫顿曲线上通常也彼此接近。#footnote[许多 GPU 会采用莫顿布局在内存中存储纹理图像。这样做的一个优点是，在四个纹素值之间执行双线性插值时，与按扫描线顺序布局纹理相比，这四个值在内存中更有可能彼此接近，从而提升纹理缓存的性能。]

#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f08.svg", width: 103.6pt)
  ],
  caption: [图 7.8：沿莫顿曲线访问点的顺序。$x$ 轴和 $y$ 轴上的坐标值以二进制显示。如果按照莫顿索引的顺序连接这些整数坐标点，就会看到莫顿曲线沿一条层次化的“z”形路径访问这些点。],
  numbering: none,
  gap: 8pt,
)

莫顿编码值还包含它所表示的点位置的有用信息。考虑二维空间中采用 4 位坐标值的情况：$x$ 和 $y$ 坐标是 $[0 , 15]$ 中的整数，而莫顿码共有 8 位：$y_(3) x_(3) y_(2) x_(2) y_(1) x_(1) y_(0) x_(0)$。这种编码具有许多有趣的性质，下面列举几个例子：

- 对于一个 8 位莫顿编码值，如果最高位 $y_(3)$ 被置位，那么我们就知道其对应的 $y$ 坐标的最高位也被置位，因此 $y ≥ 8$（图 7.9(a)）。

- 下一个位的值 $x_(3)$ 会将 $x$ 轴从中间分开（图 7.9(b)）。例如，如果 $y_(3)$ 被置位而 $x_(3)$ 未被置位，那么相应的点必定位于图 7.9(c) 的阴影区域中。一般而言，若若干高位相同的点，则它们会位于一个大小为 2 的幂且与坐标轴对齐的空间区域内，该区域由这些相同的位值确定。

- $y_(2)$ 的值会将 $y$ 轴划分为四个区域（图 7.9(d)）。



#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f09.svg", width: 247.3pt)
  ],
  caption: [图 7.9：莫顿编码的含义。莫顿值中各个位的值指明了相应坐标所在的空间区域。(a) 在二维空间中，一个点坐标的莫顿编码值的最高位定义了一个穿过 $y$ 轴中点的分割平面。如果最高位被置位，该点就位于该平面上方。(b) 类似地，莫顿值的次高位会将 $x$ 轴从中间分开。(c) 如果 $y$ 的高位为 1，而 $x$ 的高位为 0，那么该点必定位于阴影区域中。(d) 次高位 $y$ 会将 $y$ 轴划分为四个区域。],
  numbering: none,
  gap: 8pt,
)

理解这些基于位的性质的另一种方式，是从莫顿编码值的角度来考察。例如，图 7.9(a) 对应于索引位于范围 $[8 , 15]$ 内，而图 7.9(c) 对应于 $[8 , 11]$。因此，给定一组已排序的莫顿索引，我们可以通过二分查找在数组中找到每个端点，从而确定与图 7.9(c) 这样的区域相对应的点范围。

LBVH 是通过使用位于每个空间区域中点的分割平面来划分图元而构建的 BVH（即，等价于前文定义的 #raw("SplitMethod::Middle") 路径）。这种划分极其高效，因为它利用了上文所述的莫顿编码性质。

仅仅换一种方式重新实现 #raw("Middle") 并没有太大意义，因此在这里的实现中，我们将构建一个#emph[层次化线性包围体层次结构]（HLBVH）。采用这种方法时，先利用基于莫顿曲线的聚类来构建层次结构较低层的树（下文称为“小树”），然后使用表面积启发式构建树的较高层。#raw("buildHLBVH()") 方法实现了这一方案，并返回最终所得树的根节点。

```
<<BVHAggregate Method Definitions>>+=
BVHBuildNode *BVHAggregate::buildHLBVH(
        Allocator alloc, const std::vector<BVHPrimitive> &bvhPrimitives,
        std::atomic<int> *totalNodes,
        std::vector<Primitive> &orderedPrims) {
    <<Compute bounding box of all primitive centroids>>
    <<Compute Morton indices of primitives>>
    <<Radix sort primitive Morton indices>>
    <<Create LBVH treelets at bottom of BVH>>
    <<Create and return SAH BVH from LBVH treelets>>
}
```

构建 BVH 时仅使用图元包围盒的质心对图元进行排序，并不考虑每个图元的实际空间范围。这一简化正是 HLBVH 能够获得高性能的关键，但这也意味着，对于图元尺寸差异很大的场景，所构建的树不会像基于 SAH 的树那样考虑这种差异。

由于莫顿编码作用于整数坐标，我们首先需要求出所有图元质心的包围范围，以便相对于该整体范围对质心位置进行量化。

```
<<Compute bounding box of all primitive centroids>>=
Bounds3f bounds;
for (const BVHPrimitive &prim : bvhPrimitives)
    bounds = Union(bounds, prim.Centroid());
```

有了整体范围后，便可以计算每个图元的莫顿码。这项计算相当轻量，但考虑到图元数量可能多达数百万，仍值得将其并行化。

```
<<Compute Morton indices of primitives>>=
std::vector<MortonPrimitive> mortonPrims(bvhPrimitives.size());
ParallelFor(0, bvhPrimitives.size(), [&](int64_t i) {
    <<Initialize mortonPrims[i] for ith primitive>>
});
```

为每个图元创建一个 #raw("MortonPrimitive") 实例；它将图元的索引及其莫顿码存入 #raw("bvhPrimitives") 数组。

```
<<MortonPrimitive Definition>>=
struct MortonPrimitive {
    int primitiveIndex;
    uint32_t mortonCode;
};
```

$x$、$y$ 和 $z$ 三个维度各使用 10 位，因此莫顿码总共有 30 位。这样的精度使这些值能够放入单个 32 位变量中。包围盒内的浮点质心偏移量位于 $[0 , 1]$ 中，因此将它们乘以 $2^(10)$，得到可容纳于 10 位的整数坐标。#raw("EncodeMorton3()") 函数与其他按位工具函数一起定义在附录 B.2.7 节中，它返回由给定整数值计算出的三维莫顿码。

```
<<Initialize mortonPrims[i] for ith primitive>>=
constexpr int mortonBits = 10;
constexpr int mortonScale = 1 << mortonBits;
mortonPrims[i].primitiveIndex = bvhPrimitives[i].primitiveIndex;
Vector3f centroidOffset = bounds.Offset(bvhPrimitives[i].Centroid());
Vector3f offset = centroidOffset * mortonScale;
mortonPrims[i].mortonCode = EncodeMorton3(offset.x, offset.y, offset.z);
```

计算出莫顿索引后，我们将使用基数排序按莫顿索引值对 #raw("mortonPrims") 进行排序。我们发现，对于 BVH 构建而言，我们的基数排序实现明显快于使用系统标准库中的 #raw("std::sort()")；后者是快速排序与插入排序的混合实现。

```
<<Radix sort primitive Morton indices>>=
RadixSort(&mortonPrims);
```

回顾一下，基数排序与大多数排序算法的不同之处在于，它并不比较成对的值，而是根据某个键将元素分桶。基数排序可以逐个排序整数值的数位，从最右侧数位开始，一直处理到最左侧数位。对于二进制值，尤其值得一次排序多个数位；这样可以减少对数据进行遍历的总趟数。在这里的实现中，#raw("bitsPerPass") 设置每一趟处理的位数；该值为 6 时，排序 30 位共需要 5 趟。

```
<<BVHAggregate Utility Functions>>=
static void RadixSort(std::vector<MortonPrimitive> *v) {
    std::vector<MortonPrimitive> tempVector(v->size());
    constexpr int bitsPerPass = 6;
    constexpr int nBits = 30;
    constexpr int nPasses = nBits / bitsPerPass;
    for (int pass = 0; pass < nPasses; ++pass) {
        <<Perform one pass of radix sort, sorting bitsPerPass bits>>
    }
    <<Copy final result from tempVector, if needed>>
}
```

每一趟排序 #raw("bitsPerPass") 个位，从 #raw("lowBit") 开始。

```
<<Perform one pass of radix sort, sorting bitsPerPass bits>>=
int lowBit = pass * bitsPerPass;
<<Set in and out vector references for radix sort pass>>
<<Count number of zero bits in array for current radix sort bit>>
<<Compute starting index in output array for each bucket>>
<<Store sorted values in output array>>
```

#raw("in") 和 #raw("out") 这两个引用分别对应于待排序的向量和用于存放排序后值的向量。循环的每一趟都会在输入向量 #raw("*v") 与临时向量之间交替，对二者均如此。

```
<<Set in and out vector references for radix sort pass>>=
std::vector<MortonPrimitive> &in = (pass & 1) ? tempVector : *v;
std::vector<MortonPrimitive> &out = (pass & 1) ? *v : tempVector;
```

如果每轮排序 $n$ 位，那么每个值可能落入 $2^(n)$ 个桶中的某一个。我们首先统计每个桶中将落入多少个值；据此可以确定排序后的值应存储在输出数组中的什么位置。为了计算当前值的桶索引，实现会先对索引进行移位，使索引为 #raw("lowBit") 的位位于第 0 位，然后屏蔽低 #raw("bitsPerPass") 位。

```
<<Count number of zero bits in array for current radix sort bit>>=
constexpr int nBuckets = 1 << bitsPerPass;
int bucketCount[nBuckets] = { 0 };
constexpr int bitMask = (1 << bitsPerPass) - 1;
for (const MortonPrimitive &mp : in) {
    int bucket = (mp.mortonCode >> lowBit) & bitMask;
    ++bucketCount[bucket];
}
```

已知落入每个桶的值数后，就可以计算每个桶的值在输出数组中的起始偏移；它就是落入前面各桶的值数之和。

```
<<Compute starting index in output array for each bucket>>=
int outIndex[nBuckets];
outIndex[0] = 0;
for (int i = 1; i < nBuckets; ++i)
    outIndex[i] = outIndex[i - 1] + bucketCount[i - 1];
```

现在我们已经知道每个桶应从何处开始存储值，因此可以再次遍历图元，重新计算每个图元落入的桶，并将它们的 #raw("MortonPrimitive") 存入输出数组。这样就完成了当前这一组位的排序轮次。

```
<<Store sorted values in output array>>=
for (const MortonPrimitive &mp : in) {
    int bucket = (mp.mortonCode >> lowBit) & bitMask;
    out[outIndex[bucket]++] = mp;
}
```

排序完成后，如果基数排序共执行了奇数轮，那么需要将最终排好序的值从临时向量复制到最初传给 #raw("RadixSort()") 的输出向量中。

```
<<Copy final result from tempVector, if needed>>=
if (nPasses & 1)
    std::swap(*v, tempVector);
```

得到排序后的图元数组后，我们便可以找出质心彼此接近的图元簇，然后为每个簇中的图元构建一棵 LBVH。这一步很适合并行化，因为通常会有许多簇，而且每个簇都可以独立处理。

```
<<Create LBVH treelets at bottom of BVH>>=
<<Find intervals of primitives for each treelet>>
<<Create LBVHs for treelets in parallel>>
```

每个图元簇由一个 #raw("LBVHTreelet") 表示。它记录该簇中第一个图元在 #raw("mortonPrims") 数组中的索引，以及其后图元的数量。（参见图 7.10。）

```
<<LBVHTreelet Definition>>=
struct LBVHTreelet {
   size_t startIndex, nPrimitives;
   BVHBuildNode *buildNodes;
};
```

#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f10.svg", width: 109.0pt)
  ],
  caption: [图 7.10：用于 LBVH 小树的图元簇。图元质心在其包围范围上的均匀网格中聚类。对于每个单元格内、且在已排序的 Morton 索引值中处于连续区段的图元簇，都会构建一棵 LBVH。],
  numbering: none,
  gap: 8pt,
)

回顾图 7.9，一组 Morton 码的高位相同的点位于原体积中一个大小为 2 的幂且按 2 的幂对齐的子区域内。由于我们已经按 Morton 编码值对 #raw("mortonPrims") 数组进行了排序，高位相同的图元已经集中在数组的连续区段中。

这里我们将找出 30 位 Morton 码的高 12 位取值相同的一组图元。寻找簇的方法是对 #raw("mortonPrims") 数组进行一次线性遍历，找出高 12 位中任意一位发生变化的位置偏移。这相当于在一个共有 $2^(12) = 4096$ 个网格单元、每个维度有 $2^(4) = 16$ 个单元的规则网格中对图元进行聚类。实际中，许多网格单元会是空的，但我们仍有望在这里找到许多相互独立的簇。

```
<<Find intervals of primitives for each treelet>>=
std::vector<LBVHTreelet> treeletsToBuild;
for (size_t start = 0, end = 1; end <= mortonPrims.size(); ++end) {
    uint32_t mask = 0b00111111111111000000000000000000;
    if (end == (int)mortonPrims.size() ||
        ((mortonPrims[start].mortonCode & mask) !=
         (mortonPrims[end].mortonCode & mask))) {
        <<Add entry to treeletsToBuild for this treelet>>
        start = end;
    }
}
```

找到一个用于小树的图元簇后，会立即为它分配 #raw("BVHBuildNode")。（回顾一下，BVH 中的节点数至多为叶节点数的两倍，而叶节点数又以图元数为上界。）与其在并行构建 LBVH 的过程中分配这部分内存，不如现在在串行执行阶段预先分配，这样更简单。

```
<<Add entry to treeletsToBuild for this treelet>>=
size_t nPrimitives = end - start;
int maxBVHNodes = 2 * nPrimitives - 1;
BVHBuildNode *nodes = alloc.allocate_object<BVHBuildNode>(maxBVHNodes);
treeletsToBuild.push_back({start, nPrimitives, nodes});
```

确定每个小树所包含的图元后，我们就可以并行地为它们构建 LBVH。构建完成后，每个 #raw("LBVHTreelet") 的 #raw("buildNodes") 指针将指向相应 LBVH 的根节点。

构建 LBVH 的工作线程需要在两个地方相互协调。第一，需要计算所有 LBVH 中的节点总数，并通过传给 #raw("buildHLBVH()") 的 #raw("totalNodes") 指针返回。第二，为 LBVH 创建叶节点时，需要从 #raw("orderedPrims") 数组中取得一个连续区段，用来记录该叶节点中图元的索引。我们的实现在这两处都使用了原子变量。

```
<<Create LBVHs for treelets in parallel>>=
std::atomic<int> orderedPrimsOffset(0);
ParallelFor(0, treeletsToBuild.size(), [&](int i) {
    <<Generate ith LBVH treelet>>
});
```

构建小树的工作由 #raw("emitLBVH()") 完成。它接收质心位于某个空间区域内的图元，并依次使用分割平面划分这些图元；每个分割平面都会沿三个坐标轴之一，在当前区域的中心将该区域分成两半。

注意，#raw("emitLBVH()") 并未获取原子变量 #raw("totalNodes") 的指针来统计已创建的节点数，而是更新一个非原子的局部变量。这样，此处的代码片段只需在每棵小树完成时更新一次 #raw("totalNodes")。这种方法的性能明显优于另一种做法——让工作线程在执行过程中频繁修改 #raw("totalNodes")。（要理解其中原因，请参见附录 B.6.3 中关于多核内存一致性模型开销的讨论。）

```
<<Generate ith LBVH treelet>>=
int nodesCreated = 0;
const int firstBitIndex = 29 - 12;
LBVHTreelet &tr = treeletsToBuild[i];
tr.buildNodes =
    emitLBVH(tr.buildNodes, bvhPrimitives, &mortonPrims[tr.startIndex],
             tr.nPrimitives, &nodesCreated, orderedPrims,
             &orderedPrimsOffset, firstBitIndex);
*totalNodes += nodesCreated;
```

得益于 Morton 编码，当前空间区域无需在 #raw("emitLBVH()") 中显式表示：传入的已排序 #raw("MortonPrim") 具有若干个相同的高位，而这些高位又对应于一个空间范围。对于 Morton 码中剩余的每一位，该函数都会尝试沿与 #raw("bitIndex") 位对应的平面对图元进行划分（回顾图 7.9(d)），然后递归调用自身。下一次尝试用于划分的位的索引会作为最后一个参数传给该函数：初始值为 $29 - 12$，因为在从 0 开始的索引中，$29$ 是第 $30$ 位的索引，而此前我们已经使用 Morton 编码值的高 $12$ 位对图元进行了聚类；因此，我们知道这些位在该簇中必然全部相同。

```
<<BVHAggregate Method Definitions>>+=
BVHBuildNode *BVHAggregate::emitLBVH(BVHBuildNode *&buildNodes,
        const std::vector<BVHPrimitive> &bvhPrimitives,
        MortonPrimitive *mortonPrims, int nPrimitives, int *totalNodes,
        std::vector<Primitive> &orderedPrims,
        std::atomic<int> *orderedPrimsOffset, int bitIndex) {
    if (bitIndex == -1 || nPrimitives < maxPrimsInNode) {
        <<Create and return leaf node of LBVH treelet>>
    } else {
        int mask = 1 << bitIndex;
        <<Advance to next subtree level if there is no LBVH split for this bit>>
        <<Find LBVH split point for this dimension>>
        <<Create and return interior LBVH node>>
    }
}
```

当 #raw("emitLBVH()") 使用最低位完成图元划分后，就无法再继续划分，此时会创建一个叶节点。或者，当图元数量已经减少到很小时，它也会停止划分并创建叶节点。

回顾一下，#raw("orderedPrimsOffset") 是指向 #raw("orderedPrims") 数组中下一个可用元素的偏移量。这里，对 #raw("fetch_add()") 的调用会以原子方式将 #raw("nPrimitives") 的值加到 #raw("orderedPrimsOffset") 上，并返回加法之前的旧值。获得数组中的空间后，叶节点的构建方式与前面在 \<\<Create leaf #raw("BVHBuildNode")\>\> 中实现的方法类似。

```
<<Create and return leaf node of LBVH treelet>>=
++*totalNodes;
BVHBuildNode *node = buildNodes++;
Bounds3f bounds;
int firstPrimOffset = orderedPrimsOffset->fetch_add(nPrimitives);
for (int i = 0; i < nPrimitives; ++i) {
    int primitiveIndex = mortonPrims[i].primitiveIndex;
    orderedPrims[firstPrimOffset + i] = primitives[primitiveIndex];
    bounds = Union(bounds, bvhPrimitives[primitiveIndex].bounds);
}
node->InitLeaf(firstPrimOffset, nPrimitives, bounds);
return node;
```

可能所有图元都位于分割平面的同一侧；由于图元已按其 Morton 索引排序，只需检查该范围中第一个和最后一个图元在对应于该平面的位上是否取值相同，就能高效地判断这种情况。此时，#raw("emitLBVH()") 会继续处理下一位，而不会不必要地创建节点。

```
<<Advance to next subtree level if there is no LBVH split for this bit>>=
if ((mortonPrims[0].mortonCode & mask) ==
    (mortonPrims[nPrimitives - 1].mortonCode & mask))
    return emitLBVH(buildNodes, bvhPrimitives, mortonPrims, nPrimitives,
                    totalNodes, orderedPrims, orderedPrimsOffset,
                    bitIndex - 1);
```

如果分割平面两侧都有图元，那么可以通过二分查找高效地找到当前图元集合中第 #raw("bitIndex") 位由 0 变为 1 的分界点。

```
<<Find LBVH split point for this dimension>>=
int splitOffset = FindInterval(nPrimitives, [&](int index) {
    return ((mortonPrims[0].mortonCode & mask) ==
            (mortonPrims[index].mortonCode & mask));
});
++splitOffset;
```

得到划分偏移后，该方法便可以申请一个节点作为内部节点，并为划分后的两组图元递归构建 LBVH。Morton 编码还带来了一个额外的效率优势：无需为了划分而复制或重排 #raw("mortonPrims") 数组中的元素。由于这些元素已经按 Morton 码值排序，而且该方法按从高位到低位的顺序处理各个位，因此两段图元已经分别位于划分平面的正确一侧。

```
<<Create and return interior LBVH node>>=
(*totalNodes)++;
BVHBuildNode *node = buildNodes++;
BVHBuildNode *lbvh[2] = {
    emitLBVH(buildNodes, bvhPrimitives, mortonPrims, splitOffset,
             totalNodes, orderedPrims, orderedPrimsOffset, bitIndex - 1),
    emitLBVH(buildNodes, bvhPrimitives, &mortonPrims[splitOffset],
             nPrimitives - splitOffset, totalNodes, orderedPrims,
             orderedPrimsOffset, bitIndex - 1)
};
int axis = bitIndex % 3;
node->InitInterior(axis, lbvh[0], lbvh[1]);
return node;
```

所有 LBVH 小树创建完成后，#raw("buildUpperSAH()") 会为所有小树构建一棵 BVH。由于小树通常只有几十或几百棵（无论如何不会超过 4096 棵），这一步耗时很短。

```
<<Create and return SAH BVH from LBVH treelets>>=
std::vector<BVHBuildNode *> finishedTreelets;
for (LBVHTreelet &treelet : treeletsToBuild)
    finishedTreelets.push_back(treelet.buildNodes);
return buildUpperSAH(alloc, finishedTreelets, 0,
                     finishedTreelets.size(), totalNodes);
```

这里不包含 #raw("buildUpperSAH()") 的实现，因为它采用的方法与完全基于 SAH 的 BVH 构建相同，只是处理对象由场景图元变成了小树根节点。

=== 7.3.4 用于遍历的紧凑 BVH

BVH 构建完成后，最后一步是将其转换为紧凑表示——这样做可以改善缓存和内存使用情况，从而提升系统整体性能。最终的 BVH 以线性数组的形式存储在内存中。原始树的节点按深度优先顺序排列，这意味着每个内部节点的第一个子节点在内存中紧跟在该节点之后。这样一来，只需显式存储每个内部节点到第二个子节点的偏移量。图 7.11 展示了树的拓扑结构与节点在内存中的排列顺序之间的关系。

#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f11.svg", width: 140.0pt)
  ],
  caption: [图 7.11：BVH 在内存中的线性布局。BVH 的节点（左）按深度优先顺序存储在内存中（右）。因此，对于树中的任意内部节点（本例中为 A 和 B），其第一个子节点都紧跟在父节点之后。第二个子节点则通过偏移指针找到，图中以带箭头的线表示。树的叶节点（D、E 和 C）没有子节点。],
  numbering: none,
  gap: 8pt,
)

#raw("LinearBVHNode") 结构存储了遍历 BVH 所需的信息。除了每个节点的包围盒外，对于叶节点，它还存储该节点中图元的偏移量和数量；对于内部节点，它还存储到第二个子节点的偏移量，以及构建层次结构时图元是沿哪个坐标轴划分的。下面的遍历例程会利用这一信息，尝试沿光线按由近及远的顺序访问节点。

该结构被声明为在内存中需要按 32 字节对齐。否则，它可能只需按照满足第一个成员变量要求的对齐方式分配；对于 #raw("Float") 类型的 #raw("Bounds3f::pMin::x") 成员变量，这将是 4 字节。由于现代处理器缓存是按大小为 32 字节倍数的缓存行组织的，更严格的对齐约束可以确保任何 #raw("LinearBVHNode") 都不会横跨两条缓存行。这样，访问一个节点时至多只会产生一次缓存未命中，从而提高性能。

```
<<LinearBVHNode Definition>>=
struct alignas(32) LinearBVHNode {
    Bounds3f bounds;
    union {
        int primitivesOffset;    // leaf
        int secondChildOffset;   // interior
    };
    uint16_t nPrimitives;  // 0 -> interior node
    uint8_t axis;          // interior node: xyz
};
```

构建好的树通过 #raw("flattenBVH()") 方法转换为 #raw("LinearBVHNode") 表示，该方法执行深度优先遍历，并按线性顺序将节点存储在内存中。在此之前释放 #raw("bvhPrimitives") 数组占用的内存会很有帮助，因为对于复杂场景，它可能占用相当大的存储空间，而且此时已不再需要。这由 #raw("resize(0)") 和 #raw("shrink_to_fit()") 调用处理。

```
<<Convert BVH into compact representation in nodes array>>=
bvhPrimitives.resize(0);
bvhPrimitives.shrink_to_fit();
nodes = new LinearBVHNode[totalNodes];
int offset = 0;
flattenBVH(root, &offset);
```

指向 #raw("LinearBVHNode") 数组的指针存储为 #raw("BVHAggregate") 成员变量。

```
<<BVHAggregate Private Members>>+=
LinearBVHNode *nodes = nullptr;
```

将树展平为线性表示的过程很直接；#raw("*offset") 参数记录当前在 #raw("BVHAggregate::nodes") 数组中的偏移量。注意，在递归调用以处理子节点之前，当前节点会先被添加到数组中。

```
<<BVHAggregate Method Definitions>>+=
int BVHAggregate::flattenBVH(BVHBuildNode *node, int *offset) {
    LinearBVHNode *linearNode = &nodes[*offset];
    linearNode->bounds = node->bounds;
    int nodeOffset = (*offset)++;
    if (node->nPrimitives > 0) {
        linearNode->primitivesOffset = node->firstPrimOffset;
        linearNode->nPrimitives = node->nPrimitives;
    } else {
        <<Create interior flattened BVH node>>
    }
    return nodeOffset;
}
```

在内部节点处，程序会递归调用以展平两棵子树。第一棵子树会如预期那样紧跟在当前节点之后，而第二棵子树的偏移量由其递归的 #raw("flattenBVH()") 调用返回，并存储在当前节点的 #raw("secondChildOffset") 成员中。

```
<<Create interior flattened BVH node>>=
linearNode->axis = node->splitAxis;
linearNode->nPrimitives = 0;
flattenBVH(node->children[0], offset);
linearNode->secondChildOffset = flattenBVH(node->children[1], offset);
```

=== 7.3.5 包围测试与求交测试

给定一棵构建好的 BVH，#raw("Bounds()") 方法的实现很简单：根据定义，根节点的包围盒就是树中所有图元的包围盒，因此可以直接返回。

```
<<BVHAggregate Method Definitions>>+=
Bounds3f BVHAggregate::Bounds() const {
    return nodes[0].bounds;
}
```

BVH 的遍历代码相当简单——其中没有递归函数调用，只需维护少量与当前遍历状态有关的数据。#raw("Intersect()") 方法首先预先计算若干与光线有关且会被反复使用的值。

```
<<BVHAggregate Method Definitions>>+=
pstd::optional<ShapeIntersection>
BVHAggregate::Intersect(const Ray &ray, Float tMax) const {
    pstd::optional<ShapeIntersection> si;
    Vector3f invDir(1 / ray.d.x, 1 / ray.d.y, 1 / ray.d.z);
    int dirIsNeg[3] = {int(invDir.x < 0), int(invDir.y < 0),
                       int(invDir.z < 0)};
    <<Follow ray through BVH nodes to find primitive intersections>>
    return si;
}
```

每当下面的 #raw("while") 循环开始一轮迭代时，#raw("currentNodeIndex") 都保存待访问节点在 #raw("nodes") 数组中的偏移量。它的初始值为 0，表示树的根节点。仍需访问的节点存储在 #raw("nodesToVisit[]") 数组中，该数组充当栈；#raw("toVisitOffset") 保存栈中下一个空闲元素的偏移量。对于下面的遍历算法，栈中的节点数绝不会超过树的最大深度。实际应用中，静态分配的 64 项栈就足够了。

```
<<Follow ray through BVH nodes to find primitive intersections>>=
int toVisitOffset = 0, currentNodeIndex = 0;
int nodesToVisit[64];
while (true) {
    const LinearBVHNode *node = &nodes[currentNodeIndex];
    <<Check ray against BVH node>>
}
```

#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f12.svg", width: 330.9pt)
  ],
  caption: [图 7.12：使用 #emph[Kroken] 场景可视化 BVH 性能。(a) 对于图 1.1 所示场景，在每个像素处追踪相机光线时访问的 BVH 节点数。不仅场景中几何结构复杂的区域（如地毯）会访问更多节点，而且那些无法被轴对齐包围盒准确包围的物体（如最下层搁板下方的支撑物）也会导致访问许多节点。(b) 在每个像素处针对相机光线执行的光线–三角形求交测试次数。即使在地毯这类高度复杂的场景区域中，BVH 也能有效限制求交测试的次数。然而，对于轴对齐包围盒拟合效果不佳的物体，其附近的光线仍会导致大量求交测试。#emph[（Kroken 场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Primitives_and_Intersection_Acceleration__pha07f13.svg", width: 415.0pt)
  ],
  caption: [图 7.13：使用 #emph[Moana Island] 场景可视化 BVH 性能。(a) 对于图 1.4 所示场景，在每个像素处追踪相机光线时访问的 BVH 节点数。与 #emph[Kroken] 场景一样，轮廓边缘以及光线在找到交点前经过许多物体的区域访问的节点最多。(b) 在每个像素处针对相机光线执行的光线–三角形求交测试次数。几何结构最复杂的树木以及海滩上细节丰富的地表植被需要最多的求交测试。#emph[（场景由 Walt Disney Animation Studios 提供。）]],
  numbering: none,
  gap: 8pt,
)

在每个节点处，第一步都是检查光线是否与该节点的包围盒相交，或者光线起点是否位于包围盒内。若满足条件，则访问该节点；如果它是叶节点，就对其中的图元进行求交测试；如果它是内部节点，就访问其子节点。如果未找到交点，则从 #raw("nodesToVisit[]") 中取出下一个待访问节点的偏移量；如果栈为空，则遍历结束。图 7.12 和图 7.13 展示了两个复杂场景中每个像素处访问的节点数以及执行的求交测试次数。

```
<<Check ray against BVH node>>=
if (node->bounds.IntersectP(ray.o, ray.d, tMax, invDir, dirIsNeg)) {
    if (node->nPrimitives > 0) {
        <<Intersect ray with primitives in leaf BVH node>>
    } else {
        <<Put far BVH node on nodesToVisit stack, advance to near node>>
    }
} else {
    if (toVisitOffset == 0) break;
    currentNodeIndex = nodesToVisit[--toVisitOffset];
}
```

如果当前节点是叶节点，则必须测试光线是否与其中的图元相交。随后从 #raw("nodesToVisit") 栈中取出下一个要访问的节点；即使在当前节点中找到了交点，也仍须访问其余节点，因为其中某个节点可能产生更近的交点。

```
<<Intersect ray with primitives in leaf BVH node>>=
for (int i = 0; i < node->nPrimitives; ++i) {
    <<Check for intersection with primitive in BVH node>>
}
if (toVisitOffset == 0) break;
currentNodeIndex = nodesToVisit[--toVisitOffset];
```

如果找到了交点，可以将 #raw("tMax") 的值更新为该交点沿光线的参数距离；这样便能高效地丢弃所有比该交点更远的剩余节点。

```
<<Check for intersection with primitive in BVH node>>=
pstd::optional<ShapeIntersection> primSi =
    primitives[node->primitivesOffset + i].Intersect(ray, tMax);
if (primSi) {
    si = primSi;
    tMax = si->tHit;
}
```

对于光线命中的内部节点，需要访问它的两个子节点。如前所述，最好先访问光线先经过的第一个子节点，再访问第二个，以防光线与第一个子节点中的图元相交。若确实相交，则可以更新光线的 #raw("tMax") 值，从而缩短光线的范围，进而减少其相交的节点包围盒数量。

一种高效的前后序遍历方法可以避免将光线与两个子节点分别求交并比较距离的开销，即利用光线方向向量在当前节点划分图元所用坐标轴上的分量的符号：若符号为负，则应先访问第二个子节点，因为进入第二个子节点子树的图元位于划分点的上侧。（方向分量为正时则相反。）这一操作很简单：将先访问的节点的偏移量复制到 #raw("currentNodeIndex")，并将另一个节点的偏移量压入 #raw("nodesToVisit") 栈。（回顾一下，由于节点在内存中按深度优先方式布局，第一个子节点紧跟在当前节点之后。）

```
<<Put far BVH node on nodesToVisit stack, advance to near node>>=
if (dirIsNeg[node->axis]) {
   nodesToVisit[toVisitOffset++] = currentNodeIndex + 1;
   currentNodeIndex = node->secondChildOffset;
} else {
   nodesToVisit[toVisitOffset++] = node->secondChildOffset;
   currentNodeIndex = currentNodeIndex + 1;
}
```

#raw("BVHAggregate::IntersectP()") 方法与常规求交方法基本相同，仅有两点差异：调用的是 #raw("Primitive") 的 #raw("IntersectP()") 方法而非 #raw("Intersect()")，并且在找到任意交点后立即停止遍历。因此这里不再列出。

== 延伸阅读

7.1.1 节中实现的随机 alpha 测试建立在 Enderton 等人提出的透明度随机方法（2010）以及 Wyman 和 McGuire 的哈希 alpha 测试算法（2017）的思想之上，这两项工作都针对基于光栅化的渲染。

光线追踪算法提出之后，人们进行了大量研究，试图找到加速它的有效途径，其中主要是开发改进的光线追踪加速结构。Arvo 和 Kirk 在《An Introduction to Ray Tracing》（Glassner 1989a）中的章节总结了 1989 年时的研究现状，至今仍为光线求交加速的不同方法提供了极佳的分类框架。

Kirk 和 Arvo（1988）提出了#emph[元层次结构]（meta-hierarchies）的统一原则。他们证明，只要让加速数据结构实现与场景中图元相同的接口，就可以轻松地混合搭配不同的求交加速方案。#raw("pbrt") 便遵循这一模型。

==== 均匀网格

Fujimoto、Tanaka 和 Iwata（1986）提出了均匀网格，这是一种空间细分方法，将场景包围盒分解为大小相同的网格单元。Amanatides 和 Woo（1987）以及 Cleary 和 Wyvill（1988）描述了更高效的网格遍历方法。Snyder 和 Barr（1987）对该方法提出了若干关键改进，并展示了利用网格渲染极其复杂场景的做法。层次网格——即对包含许多图元的网格单元进一步细分为网格——由 Jevans 和 Wyvill（1989）提出。Cazals、Drettakis 和 Puech（1995）以及 Klimaszewski 和 Sederberg（1997）开发了更精细的层次网格技术。

Ize 等人（2006）开发了一种并行构建网格的高效算法。他们一个有趣的发现是：随着所用核心数量的增加，网格构建的性能很快受到内存带宽的限制。

选择最优的网格分辨率对获得良好的网格性能十分重要。关于这一主题的一篇优秀论文出自 Ize 等人（2007），他们为自动选择分辨率以及在使用层次网格时决定何时细分为子网格奠定了坚实基础。他们先在若干简化假设下推导出理论结果，然后展示了这些结果对渲染真实场景的适用性。该论文还精选了这一领域先前工作的参考文献。

Lagae 和 Dutré（2008a）描述了一种基于哈希的均匀网格创新表示，其理想特性在于：不仅每个图元在网格单元中只有一个索引，而且每个单元也只有一个图元索引。他们证明这种表示的内存占用极低，同时仍然相当高效。

Hunt 和 Mark（2008a）指出，在透视空间中构建网格（其投影中心为相机或光源），可以显著提高从相机或光源追踪光线的效率。尽管这种方法需要多个加速结构，但针对不同类别光线使用多个专用结构所带来的性能收益可能相当可观。他们的方法还有一个值得注意之处：从某种角度看，它介于光栅化与光线追踪之间。

==== 层次包围盒

Clark（1976）最早建议在标准的可见面判定算法中使用包围体来剔除对象集合。在此基础上，Rubin 和 Whitted（1980）开发了首个用于场景表示的层次数据结构以实现快速光线追踪，不过他们的方法依赖用户来定义层次结构。Kay 和 Kajiya（1986）实现了最早一批实用的对象细分方法之一，其基础是用一组平板（slab）构成的包围对象。

Goldsmith 和 Salmon（1987）描述了首个自动计算层次包围盒的算法。虽然他们的算法基于利用包围体表面积来估计光线与包围体相交的概率，但其效果远不如现代的 SAH BVH 方法。SAH 首次用于 BVH 构建由 Müller 和 Fellner（1999）描述；另一个早期应用来自 Massó 和 López（2003）。

本章的 #raw("BVHAggregate") 实现基于 Wald（2007）以及 Günther 等人（2007）描述的构建算法。包围盒测试采用 Williams 等人（2005）提出的方法。Eisemann 等人（2007）开发了一种更高效的包围盒测试，它通过额外的预计算来换取在同一条光线与大量包围盒做求交测试时的高性能；我们将实现他们的方法留作练习。Ize 的鲁棒光线—包围盒求交算法确保 BVH 是#emph[水密]（watertight）的，即有效的交点不会因数值误差而被遗漏（Ize 2013）。

#raw("pbrt") 中使用的 BVH 遍历算法由多位研究者同时独立提出；更多细节和背景可参见 Boulos 和 Haines（2006）的笔记。树遍历的另一种方案由 Kay 和 Kajiya（1986）提出；他们维护一个按光线距离排序的节点堆。在片上内存相对有限的 GPU 上，为每条光线维护一个待访问节点栈可能会带来难以承受的内存开销。Foley 和 Sugerman（2005）提出了一种“无栈”kd-tree 遍历算法，它周期性地回溯并从树根开始搜索以找到下一个要访问的节点，而不是显式存储所有待访问节点。Laine（2010）对这一方法做了多项改进，降低了从树根重新遍历的频率，并将该方法应用于 BVH。另见 Binder 和 Keller（2016），他们将完美哈希应用于无栈方法中以查找下一个要访问的节点。

Hendrich 等人（2019）描述了一种创新的 BVH 遍历方法，他们构建了一种空间-方向 5D 数据结构，为一组光线记录一组用于初始化遍历栈的 BVH 节点。对于给定的光线，遍历可以立即从合适的栈开始，从而完全跳过对那些对于该组光线而言必然相交或必然不相交的 BVH 节点的处理，进而提升性能。

许多研究者开发了在 BVH 构建完成后提升其质量的技术。Yoon 等人（2007）和 Kensler（2008）提出了对 BVH 进行局部调整的算法。该领域的进一步工作可参见 Bittner 等人（2013, 2014）、Karras 和 Aila（2013）以及 Meister 和 Bittner（2018a）。Gu 等人（2015）描述了一种有趣的方法：先构建一个 BVH，追踪相对少量的代表性光线，收集每个包围盒被相交频率的统计信息，然后据此调整 BVH，使其对具有相似统计特征的光线更加高效。

目前大多数 BVH 构建方法都基于自顶向下的树构建方式：先创建根节点，然后将图元划分到子节点中并递归继续。Walter 等人（2008）展示了一种替代方案，证明自底向上构建——即先创建叶节点，再将其聚合为父节点——是可行的。Gu 等人（2013b）开发了该方法的一个高效得多的实现，并证明了其适合并行实现；Meister 和 Bittner（2018b）则描述了一种适合 GPU 实现的自底向上方法。

BVH 的一个缺点是，即使只有少量相对较大且包围盒相互重叠的图元，也会显著降低 BVH 的效率：树中许多节点会相互重叠，而这仅仅是因为叶节点处的几何体包围盒相互重叠。Ernst 和 Greiner（2007）提出“分裂裁剪”作为解决方案：取消每个图元在树中只出现一次的限制，将较大输入图元的包围盒细分为一组更紧凑的子包围盒，再用它们进行树的构建。

Dammertz 和 Keller（2008a）观察到，有问题的图元是那些包围盒中相对其表面积存在大量空白空间的图元，因此他们对最严重的三角形进行了细分，并报告了显著的性能提升。Stich 等人（2009）开发了一种在 BVH 构建过程中分裂图元的方法，使得只有在发现 SAH 代价降低时才分裂图元成为可能。另见 Popov 等人（2009）关于理论上最优的 BVH 划分算法及其与先前方法关系的论文，以及 Karras 和 Aila（2013）关于何时分裂三角形的更优判据。Woop 等人（2014）开发了一种为头发和毛发等细长几何体构建 BVH 的方法；由于这类几何体相对于其包围盒体积而言非常细薄，在大多数加速结构中通常表现不佳。Ganestam 和 Doggett（2016）提出了一种对 BVH 构建和遍历效率都有益处的分裂方法。

BVH 的内存需求可能相当可观。在我们的实现中，每个节点占 32 字节。由于场景中每个图元最多可能需要 2 个 BVH 节点，总开销可能高达每图元 64 字节。Cline 等人（2006）提出了一种更紧凑的 BVH 节点表示，但以牺牲一定效率为代价。首先，他们使用 8 或 16 字节对每个节点中存储的包围盒进行量化，以编码其相对于该节点父节点包围盒的位置。其次，他们采用了#emph[隐式索引]，即节点 $i$ 的子节点位于节点数组中的位置 $2 i$ 和 $2 i + 1$（假设分支因子为 $2 ×$）。他们展示了可观的内存节省，而性能影响适中。Bauszat 等人（2010）开发了另一种节省空间的 BVH 表示。另见 Segovia 和 Ernst（2010），他们开发了 BVH 节点和三角形网格的紧凑表示。Selgrad 等人（2017）描述了一种专门用于参数曲面节省空间存储的 BVH，Lier 等人（2018a）则将该方法应用于位移细分曲面。

节省空间 BVH 领域的其他工作包括 Vaidyanathan 等人（2016）的研究，他们引入了一种降低精度的 BVH 表示，同时仍能保证相对于原始 BVH 的保守求交测试。Liktor 和 Vaidyanathan（2016）提出了一种基于节点聚类的 BVH 节点表示，可提升缓存性能并减少子节点指针的存储需求。Ylitie 等人（2017）展示了如何将二叉 BVH 最优地转换为每个节点拥有更多子节点的宽 BVH，并由此推导出一种压缩的 BVH 表示，在光线不相干的情况下可显著降低带宽。Vaidyanathan 等人（2019）开发了一种使用小栈高效遍历此类宽 BVH 的算法。Benthin 等人（2018）基于大部分内存消耗在叶节点这一原则，专注于压缩 BVH 中相邻叶节点集合；Lin 等人（2019）则描述了一种利用 BVH 节点子包围盒之间共享平面的方法，同时节省了计算和存储。

Yoon 和 Manocha（2006）描述了 BVH 和 kd-tree 的缓存高效布局算法，并展示了使用这些布局带来的性能提升。关于该主题的深入讨论还可参见 Ericson 的著作（2004）。

线性 BVH 由 Lauterbach 等人（2009）提出；Morton 码最早见于 Morton（1966）的一份报告。Pantaleoni 和 Luebke（2010）提出了 HLBVH 泛化方法，在树的高层使用 SAH。他们还指出，可以利用 Morton 编码值的高位比特高效地找出图元簇——我们的 HLBVH 实现采用了这两种思路。Garanzha 等人（2011）对 HLBVH 作了进一步改进，其中大多数针对 GPU 实现。Vinkler 等人（2017）描述了将数值映射到 Morton 索引坐标的改进技术，可生成质量更高的 BVH，尤其适用于包含不同尺寸图元的场景。

Wald（2012）描述了一种在 CPU 上高性能并行构建 BVH 的方法，该方法全程使用 SAH。最近，Benthin 等人（2017）描述了一种两层 BVH 构建技术：先为场景中的对象集合构建高质量的第二层 BVH，再将它们汇总到单个 BVH 中，随后迭代优化整棵树，包括将子树从一个初始 BVH 移到另一个初始 BVH。Hendrich 等人（2017）描述了一种相关技术，即先快速构建初始 LBVH，再以此为基础逐步构建质量更高的 BVH。

Meister 等人（2021）最近发表了一篇关于包围盒层次结构的综合性综述，涵盖构建、表示、遍历和硬件加速。

==== kd 树

Glassner（1984）率先将八叉树用于光线求交加速。Kaplan（1985）首次描述了将 kd 树用于光线追踪。Kaplan 的树构建算法始终沿节点的中点进行划分；MacDonald 和 Booth（1990）提出了 SAH 方法，利用相对表面积估计光线遍历节点的概率。Naylor（1993）也撰文讨论了构建优质 kd 树的一般问题。Havran 和 Bittner（2002）重新审视了其中许多问题，并提出了有益的改进。Hurley 等人（2002）建议为完全为空的树节点在 SAH 中加入奖励因子。有关高性能 kd 树构建与遍历算法的出色综述，请参阅 Havran 的博士论文（2000）。

Jansen（1986）率先提出了针对 kd 树的高效光线遍历算法。Arvo（1988）也研究了这一问题，并在 #emph[Ray Tracing News] 的一篇短文中进行了讨论。Sung 和 Shirley（1992）描述了一种面向 BSP 树加速结构的光线遍历算法实现；我们的 #raw("KdTreeAggregate") 遍历代码（收录于在线版）大体上以他们的实现为基础。

#raw("pbrt") 中 kd 树构建算法的渐近复杂度为 $O (n log^(2) n)$。Wald 和 Havran（2006）证明，通过增加一定的实现复杂度，可以在 $O (n log n)$ 时间内构建 kd 树；他们报告称，对于典型场景，构建时间可获得 $2$ 到 $3 ×$ 的加速。

用于光线追踪的最佳 kd 树采用“完美划分”构建，即在每一步都将正在插入树中的图元裁剪到当前节点的边界内。这样可以避免如下问题：例如，对象的包围盒可能与某个节点的包围盒相交，因而该对象被存储在该节点中，尽管对象本身并不与该节点的包围盒相交。这一方法由 Havran 和 Bittner（2002）提出，Hurley 等人（2002）、Wald 和 Havran（2006）以及 Soupikov 等人（2008）对其作了进一步讨论。即使采用完美划分，大型图元仍可能被存储在许多 kd 树叶节点中；Choi 等人（2013）建议将部分图元存储在内部节点中来解决这一问题。

kd 树的构建往往比 BVH 慢得多（尤其是在使用“完美划分”时），因此并行构建算法尤其值得关注。这一领域的工作包括 Shevtsov 等人（2007b）和 Choi 等人（2010）的研究，他们提出了高效的可扩展并行 kd 树构建算法，能够很好地扩展到多个处理器。

==== 表面积启发式

自 MacDonald 和 Booth（1990）将 SAH 引入光线追踪以来，许多研究者考察了对它的改进。Fabianowski 等人（2009）推导出一种新形式，将“光线在整个空间内均匀分布”的假设替换为“光线起点在场景包围盒内均匀分布”的假设。Hunt 和 Mark（2008b）提出了一种改进的 SAH，考虑到光线通常并非均匀分布，而是其中许多光线分别源自同一个点或一组相邻的点（对应于相机和光源）。Hunt（2008）说明了使用“mailboxing”优化时应如何修改 SAH；Vinkler 等人（2012）则利用关于图元可见性的假设来调整其 SAH 成本。Ize 和 Hansen（2011）推导出了“光线终止表面积启发式”（RTSAH），并用它调整阴影光线的 BVH 遍历顺序，以便更快找到与遮挡体的交点。另请参阅 Moulin 等人（2015）的工作，他们对 SAH 进行了调整，以考虑阴影光线在 kd 树遍历过程中被遮挡的情况。

尽管 SAH 能够构建出非常有效的 kd 树和 BVH，但许多研究者指出，SAH 估计成本较高的 kd 树或 BVH 反而比估计成本较低的性能更好，这种情况并不少见。Aila 等人（2013）总结了其中一些结果，并提出了两种有助于解决该问题的额外启发式：一种考虑到大多数光线始于表面——光线起点实际上并非在场景中随机分布；另一种则考虑多条光线共同遍历层次结构时产生的 SIMD 分歧。虽然这些新启发式能有效解释某棵树为何具有实际的性能表现，但如何将它们纳入树构建算法目前尚不明确。

计算 SAH 的开销可能很大，尤其是在考虑许多不同的划分或图元分区时。一种解决方案是只在候选点的一个子集上计算 SAH——例如，参照 #raw("BVHAggregate") 中用于 #raw("pbrt") 的分桶方法。Hurley 等人（2002）建议采用这种方法构建 kd 树，Popov 等人（2006）则对其进行了详细讨论。Shevtsov 等人（2007b）进一步改进为对三角形的完整范围进行分箱，而不仅仅是对其质心进行分箱。

Wodniok 和 Goesele 构建 BVH 时，其 SAH 成本估计并不基于图元数量和图元边界，而是通过实际为各种分区构建 BVH 并计算其 SAH 成本来获得（Wodniok 和 Goesele，2016）。他们证明这种方法能显著提升光线求交性能，但代价是 BVH 构建时间过长，不切实际。

Hunt 等人（2006）指出，例如如果只需要在一个点上计算 SAH，就无需对图元排序，而只需对它们做一次线性扫描来计算该点的图元数量和包围盒。#raw("pbrt") 的实现采用了这种方法。他们还展示了用基于在若干离散位置处求值得到的分段二次函数来近似 SAH，并以此选择一个好的分割点，能够生成高效的树。Popov 等人（2006）也使用了类似的近似方法。

==== 加速结构中的其他主题

Weghorst、Hooper 和 Greenberg（1984）讨论了使用各种形状包围体的利弊权衡，并提出将物体投影到屏幕上，再用 $z$ 缓冲渲染来加速相机射线的求交。

许多研究者研究了一般 BSP 树（其分割平面不必像 kd 树那样与坐标轴对齐）的适用性。Kammaje 和 Mora（2007）使用预先选定的候选分割平面集合来构建 BSP 树。Budge 等人（2008）对该方法做了多项改进，不过由于构建阶段较慢且遍历比 kd 树慢，他们的结果在实践中只能接近 kd 树的性能。Ize 等人（2008）展示了一个比 kd 树渲染更快的 BSP 实现，但代价是极其漫长的构建时间。

有许多技术可以让一组射线一起穿过加速结构，而不是一次只处理一条射线。这种方法（“批量追踪”，packet tracing）是许多高性能光线追踪方法的重要组成部分；第 16.2.3 节将更详细地讨论它。

动画图元给光线追踪器带来两个挑战：第一，试图在动画的多个帧之间复用加速结构的渲染器，必须在物体运动时更新加速结构。Lauterbach 等人（2006）和 Wald 等人（2007a）展示了在这种情况下如何增量式地更新 BVH，而 Kopta 等人（2012）在动画的多个帧之间复用 BVH，并通过更新包围运动物体的部分来维持其质量。Garanzha（2009）建议先将邻近的图元聚成簇，再为这些簇构建 BVH（从而减轻 BVH 构建算法的负担）。

动画图元带来的第二个挑战是：对于运动迅速的图元，其在整个帧时间内的包围盒可能非常大，导致许多不必要的射线–图元求交测试。针对这一问题的著名工作包括 Glassner（1988），他将光线追踪（以及用于加速的八叉树）推广到四维，加入了时间维度。最近，Grünschloß 等人（2011）针对运动图元的 BVH 做出了改进。另见 Wald 等人（2007b）关于动画场景光线追踪的综述论文。Woop 等人（2017）描述了 BVH 的一种推广，允许节点在时间维度上分裂，此类分裂的子节点分别对应不同的时间范围。

Arvo 和 Kirk（1987）提出了一种创新的加速结构方法，他们引入了一种基于 3D 空间和 2D 射线方向同时进行划分的 5D 数据结构。另一个针对以三角网格描述的场景的有趣方法由 Lagae 和 Dutré（2008b）提出：他们计算了一个约束四面体剖分，使模型的所有三角形面都体现在该四面体剖分中。然后射线在四面体中逐步推进，直到与场景描述中的某个三角形相交。这种方法仍比 kd 树和 BVH 的最新技术慢几倍，但它是思考该问题的一种有趣的新方式。

kd 树和 BVH 之间存在一种折中方案：树节点为每个子节点保存一个分割平面，而不仅仅是一个分割平面。这一改进使得在类似 kd 树的加速结构中进行对象划分成为可能——将每个图元放入且仅放入一个子树中，并允许子树相互重叠，同时仍保留高效 kd 树遍历的诸多优点。Ooi 等人（1987）最早在用于存储空间数据的 kd 树中引入了这一改进，并将其命名为“空间 kd 树”（skd 树）。skd 树已被多位研究者应用于光线追踪，包括 Zachmann（2002）、Woop 等人（2006）、Wächter 和 Keller（2006）、Havran 等人（2006），以及 Zuniga 和 Uhlmann（2006）。

当使用网格或 kd 树这类空间划分方法时，图元可能与结构中的多个节点重叠，而射线穿过结构时可能会对同一图元进行多次求交测试。Arnaldi、Priol 和 Bouatouch（1987）以及 Amanatides 和 Woo（1987）提出了“邮箱机制”（mailboxing）来解决这一问题：每条射线被赋予一个唯一的整数标识符，每个图元记录最近一次与其做过求交测试的射线的 id。如果 id 相符，则求交测试是不必要的，可以跳过。

虽然邮箱机制很有效，但它在多线程光线追踪器中表现不佳。为解决这一问题，Benthin（2006）建议为每条射线存储一个小型哈希表，记录近期与其求交过的图元的 id。Shevtsov 等人（2007a）则维护一个保存最近 $n$ 个求交图元 id 的小数组，并在执行求交测试前对其进行线性搜索。尽管这两种方法仍可能对某些图元重复检查，但它们通常能消除大部分冗余测试。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Aila, T., T. Karras, and S. Laine. 2013. On quality metrics of bounding volume hierarchies. In #emph[Proceedings of High Performance Graphics 2013], 101–7.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Akenine-Möller, T. 2001. Fast 3D triangle-box overlap testing. #emph[Journal of Graphics Tools] #emph[6] (1), 29–33.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Amanatides, J., and A. Woo. 1987. A fast voxel traversal algorithm for ray tracing. In #emph[Proceedings of Eurographics ’87], 3–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arnaldi, B., T. Priol, and K. Bouatouch. 1987. A new space subdivision method for ray tracing CSG modeled scenes. #emph[The Visual Computer] #emph[3] (2), 98–108.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J. 1988. Linear-time voxel walking for octrees. #emph[Ray Tracing News 1] (5).]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J., and D. Kirk. 1987. Fast ray tracing by ray classification. #emph[Computer Graphics (SIGGRAPH ’87 Proceedings)] #emph[21] (4), 55–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bauszat, P., M. Eisemann, and M. Magnor. 2010. The minimal bounding volume hierarchy. #emph[Vision, Modeling, and Visualization (2010)], 227–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Benthin, C. 2006. Realtime ray tracing on current CPU architectures. Ph.D. thesis, Saarland University.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Benthin, C., I. Wald, S. Woop, and A. T. Áfra. 2018. Compressed-leaf bounding volume hierarchies. #emph[Proceedings of High Performance Graphics (HPG ’18)], 6:1–4.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Benthin, C., S. Woop, I. Wald, and A. T. Áfra. 2017. Improved two-level BVHs using partial re-braiding. #emph[Proceedings of High Performance Graphics (HPG ’17)], 7:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Binder, N., and A. Keller. 2016. Efficient stackless hierarchy traversal on GPUs with backtracking in constant time. #emph[Proceedings of High Performance Graphics], 41–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bittner, J., M. Hapala, and V. Havran. 2013. Fast insertion-based optimization of bounding volume hierarchies. #emph[Computer Graphics Forum] #emph[32] (1), 85–100.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bittner, J., M. Hapala, and V. Havran. 2014. Incremental BVH construction for ray tracing. #emph[Computers & Graphics] #emph[47], 135–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Boulos, S., and E. Haines. 2006. Ray–box sorting. #emph[Ray Tracing News] #emph[19] (1), www.realtimerendering.com/resources/RTNews/html/rtnv19n1.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Budge, B., D. Coming, D. Norpchen, and K. Joy. 2008. Accelerated building and ray tracing of restricted BSP trees. #emph[2008 IEEE Symposium on Interactive Ray Tracing], 167–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cazals, F., G. Drettakis, and C. Puech. 1995. Filtering, clustering and hierarchy construction: A new solution for ray-tracing complex scenes. #emph[Computer Graphics Forum] #emph[14] (3), 371–82.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Choi, B., B. Chang, and I. Ihm. 2013. Improving memory space efficiency of kd-tree for real-time ray tracing. #emph[Computer Graphics Forum] #emph[32] (7), 335–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Choi, B., R. Komuravelli, V. Lu, H. Sung, R. L. Bocchino, S. V. Adve, and J. C. Hart. 2010. Parallel SAH k-D tree construction. In #emph[Proceedings of High Performance Graphics 2010], 77–86.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Clark, J. H. 1976. Hierarchical geometric models for visible surface algorithms. #emph[Communications of the ACM] #emph[19] (10), 547–54.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cleary, J. G., and G. Wyvill. 1988. Analysis of an algorithm for fast ray tracing using uniform space subdivision. #emph[The Visual Computer] #emph[4] (2), 65–83.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cline, D., P. Egbert, J. Talbot, and D. Cardon. 2006. Two stage importance sampling for direct lighting. #emph[Rendering Techniques 2006: 17th Eurographics Workshop on Rendering], 103–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dammertz, H., and A. Keller. 2008a. The edge volume heuristic—robust triangle subdivision for improved BVH performance. In #emph[IEEE Symposium on Interactive Ray Tracing], 155–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Eisemann, M., M. Magnor, T. Grosch, and S. Müller. 2007. Fast ray/axis-aligned bounding box overlap tests using ray slopes. #emph[Journal of Graphics, GPU, and Game Tools] #emph[12] (4), 35–46.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Enderton, E., E. Sintorn, P. Shirley, and D. Luebke. 2010. Stochastic transparency. #emph[Proceedings of the 2010 ACM SIGGRAPH Symposium on Interactive 3D Graphics and Games (I3D ’10)], 157–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ericson, C. 2004. #emph[Real-Time Collision Detection]. Morgan Kaufmann Series in Interactive 3D Technology. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ernst, M., and G. Greiner. 2007. Early split clipping for bounding volume hierarchies. #emph[IEEE Symposium on Interactive Ray Tracing], 73–78.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fabianowski, B., C. Fowler, and J. Dingliana. 2009. A cost metric for scene-interior ray origins. #emph[Short Paper Proceedings of the 30th Annual Conference of the European Association for Computer Graphics (Eurographics 2009)], 49–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Foley, T., and J. Sugerman. 2005. KD-tree acceleration structures for a GPU raytracer. #emph[Proceedings of the ACM SIGGRAPH/EUROGRAPHICS Conference on Graphics Hardware], 15–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fujimoto, A., T. Tanaka, and K. Iwata. 1986. Arts: Accelerated ray-tracing system. #emph[IEEE Computer Graphics and Applications] #emph[6] (4), 16–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Günther, J., S. Popov, H. P. Seidel, and P. Slusallek. 2007. Realtime ray tracing on GPU with BVH-based packet traversal. #emph[IEEE Symposium on Interactive Ray Tracing], 113–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ganestam, P., and M. Doggett. 2016. SAH guided spatial split partitioning for fast BVH construction. #emph[Computer Graphics Forum] #emph[35] (2), 285–93.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Garanzha, K. 2009. The use of precomputed triangle clusters for accelerated ray tracing in dynamic scenes. #emph[Computer Graphics Forum (Proceedings of the 2009 Eurographics Symposium on Rendering)] #emph[28] (4), 1199–206.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Garanzha, K., J. Pantaleoni, D. McAllister. 2011. Simpler and faster HLBVH with work queues. #emph[Proceedings of High Performance Graphics 2011], 59–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. (ed.) 1989a. #emph[An Introduction to Ray Tracing]. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. 1984. Space subdivision for fast ray tracing. #emph[IEEE Computer Graphics and Applications] #emph[4] (10), 15–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. 1988. Spacetime ray tracing for animation. #emph[IEEE Computer Graphics & Applications] #emph[8] (2), 60–70.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Goldsmith, J., and J. Salmon. 1987. Automatic creation of object hierarchies for ray tracing. #emph[IEEE Computer Graphics and Applications] #emph[7] (5), 14–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Grünschloß, L., M. Stich, S. Nawaz, and A. Keller. 2011. MSBVH: An efficient acceleration data structure for ray traced motion blur. #emph[Proceedings of High Performance Graphics 2011], 65–70.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gu, Y., Y. He, and G. E. Blelloch. 2015. Ray specialized contraction on bounding volume hierarchies. #emph[Computer Graphics Forum] #emph[34] (7), 309–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gu, Y., Y. He, K. Fatahalian, and G. Blelloch. 2013b. Efficient BVH construction via approximate agglomerative clustering. #emph[Proceedings of High Performance Graphics 2013], 81–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Havran, V. 2000. Heuristic ray shooting algorithms. Ph.D. thesis, Czech Technical University.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Havran, V., and J. Bittner. 2002. On improving kd-trees for ray shooting. In #emph[Proceedings of WSCG 2002 Conference], 209–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Havran, V., R. Herzog, and H.-P. Seidel. 2006. On the fast construction of spatial hierarchies for ray tracing. In #emph[IEEE Symposium on Interactive Ray Tracing], 71–80.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hendrich, J., A. Pospíšil, D. Meister, and J. Bittner. 2019. Ray classification for accelerated BVH traversal. #emph[Computer Graphics Forum] #emph[38] (4), 49–56.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hendrich, J., D. Meister, and J. Bittner. 2017. Parallel BVH construction using progressive hierarchical refinement. #emph[Computer Graphics Forum] #emph[36] (2), 487–94.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hunt, W. 2008. Corrections to the surface area metric with respect to mail-boxing. In #emph[IEEE Symposium on Interactive Ray Tracing], 77–80.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hunt, W., and B. Mark. 2008a. Ray-specialized acceleration structures for ray tracing. In #emph[IEEE Symposium on Interactive Ray Tracing], 3–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hunt, W., and B. Mark. 2008b. Adaptive acceleration structures in perspective space. In #emph[IEEE Symposium on Interactive Ray Tracing], 111–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hunt, W., W. Mark, and G. Stoll. 2006. Fast kd-tree construction with an adaptive error-bounded heuristic. In #emph[IEEE Symposium on Interactive Ray Tracing], 81–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hurley, J., A. Kapustin, A. Reshetov, and A. Soupikov. 2002. Fast ray tracing for modern general purpose CPU. In #emph[Proceedings of GraphiCon 2002].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ize, T. 2013. Robust BVH ray traversal. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[2] (2), 12–27.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ize, T., and C. Hansen. 2011. RTSAH traversal order for occlusion rays. #emph[Computer Graphics Forum (Proceedings of Eurographics 2011)] #emph[30] (2), 295–305.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ize, T., I. Wald, and S. Parker. 2008. Ray tracing with the BSP tree. In #emph[IEEE Symposium on Interactive Ray Tracing], 159–66.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ize, T., I. Wald, C. Robertson, and S. G. Parker. 2006. An evaluation of parallel grid construction for ray tracing dynamic scenes. #emph[IEEE Symposium on Interactive Ray Tracing], 47–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ize, T., P. Shirley, and S. Parker. 2007. Grid creation strategies for efficient ray tracing. In #emph[IEEE Symposium on Interactive Ray Tracing], 27–32.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jansen, F. W. 1986. Data structures for ray tracing. In #emph[Data Structures for Raster Graphics, Workshop Proceedings], 57–73. New York: Springer-Verlag.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jevans, D., and B. Wyvill. 1989. Adaptive voxel subdivision for ray tracing. In #emph[Proceedings of Graphics Interface 1989], 164–72.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kammaje, R., and B. Mora. 2007. A study of restricted BSP trees for ray tracing. In #emph[IEEE Symposium on Interactive Ray Tracing], 55–62.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kaplan, M. R. 1985. The uses of spatial coherence in ray tracing. In #emph[ACM SIGGRAPH Course Notes 11].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Karras, T., and T. Aila. 2013. Fast parallel construction of high-quality bounding volume hierarchies. In #emph[Proceedings of High Performance Graphics 2013], 89–99.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kay, T., and J. Kajiya. 1986. Ray tracing complex scenes. In #emph[Computer Graphics (SIGGRAPH ’86 Proceedings)], Volume 20, 269–78.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kensler, A. 2008. Tree rotations for improving bounding volume hierarchies. In #emph[IEEE Symposium on Interactive Ray Tracing], 73–76.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kirk, D., and J. Arvo. 1988. The ray tracing kernel. In #emph[Proceedings of Ausgraph ’88], 75–82.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Klimaszewski, K. S., and T. W. Sederberg. 1997. Faster ray tracing using adaptive grids. #emph[IEEE Computer Graphics and Applications] #emph[17] (1), 42–51.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kopta, D., T. Ize, J. Spjut, E. Brunvand, A. Davis, and A. Kensler. 2012. Fast, effective BVH updates for animated scenes. In #emph[Proceedings of the ACM SIGGRAPH Symposium on Interactive 3D Graphics and Games], 197–204.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lacewell, D., B. Burley, S. Boulos, and P. Shirley. 2008. Raytracing prefiltered occlusion for aggregate geometry. In #emph[IEEE Symposium on Interactive Ray Tracing], 19–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lagae, A., and P. Dutré. 2008a. Compact, fast, and robust grids for ray tracing. #emph[Computer Graphics Forum (Proceedings of the 2008 Eurographics Symposium on Rendering)] #emph[27] (4), 1235–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lagae, A., and P. Dutré. 2008b. Accelerating ray tracing using constrained tetrahedralizations. #emph[Computer Graphics Forum (Proceedings of the 2008 Eurographics Symposium on Rendering)] #emph[27] (4), 1303–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Laine, S. 2010. Restart trail for stackless BVH traversal. In #emph[Proceedings of High Performance Graphics 2010], 107–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lauterbach, C., M. Garland, S. Sengupta, D. Luebke, and D. Manocha. 2009. Fast BVH construction on GPUs. #emph[Computer Graphics Forum (Eurographics 2009 Conference Proceedings)] #emph[28] (2), 422–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lauterbach, C., S.-E. Yoon, D. Tuft, and D. Manocha. 2006. RT-DEFORM: Interactive ray tracing of dynamic scenes using BVHs. #emph[IEEE Symposium on Interactive Ray Tracing], 39–46.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lier, A., M. Martinek, M. Stamminger, and K. Selgrad. 2018a. A high-resolution compression scheme for ray tracing subdivision surfaces with displacement. #emph[Proceedings of the ACM on Computer Graphics and Interactive Techniques] #emph[1] (2), 33:1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Liktor, G., and K. Vaidyanathan. 2016. Bandwidth-efficient BVH layout for incremental hardware traversal. #emph[Proceedings of High Performance Graphics (HPG ’16)], 51–61.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lin, D., K. Shkurko, I. Mallett, and C. Yuksel. 2019. Dual-split trees. #emph[Symposium on Interactive 3D Graphics and Games (I3D 2019)], 3:1–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, G., and D. W. Fellner. 1999. Hybrid scene structuring with application to ray tracing. #emph[Proceedings of the International Conference on Visual Computing (ICVC ’99)], 19–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[MacDonald, J. D., and K. S. Booth. 1990. Heuristics for ray tracing using space subdivision. #emph[The Visual Computer] #emph[6] (3), 153–66.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Massó, J. P. M., and P. G. López. 2003 Automatic hybrid hierarchy creation: A cost-model based approach. #emph[Computer Graphics Forum] #emph[22] (1), 5–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Meister, D., and J. Bittner, 2018b. Parallel locally-ordered clustering for bounding volume hierarchy construction. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[24] (3), 1345–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Meister, D., and J. Bittner. 2018a. Parallel reinsertion for bounding volume hierarchy optimization. #emph[Computer Graphics Forum] #emph[37] (2), 463–73.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Meister, D., S. Ogaki, C. Benthin, M. J. Doyle, M. Guthe, and J. Bittner. 2021. A survey on bounding volume hierarchies for ray tracing. #emph[Computer Graphics Forum (Eurographics State of the Art Report)] #emph[40] (2): 683–712.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Morton, G. M. 1966. A computer oriented geodetic data base and a new technique in file sequencing. #emph[IBM Technical Report].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Moulin, M., N. Billen, and P. Dutré. 2015. Efficient visibility heuristics for kd-trees using the RTSAH. #emph[Eurographics Symposium on Rendering–Experimental Ideas & Implementations], 31–39.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Naylor, B. 1993. Constructing good partition trees. In #emph[Proceedings of Graphics Interface 1993], 181–91.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ooi, B. C., K. McDonell, and R. Sacks-Davis. 1987. Spatial kd-tree: A data structure for geographic databases. In #emph[Proceedings of the IEEE COMPSAC Conference].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pantaleoni, J., and D. Luebke. 2010. HLBVH: Hierarchical LBVH construction for real-time ray tracing of dynamic geometry. In #emph[Proceedings of the Conference on High Performance Graphics 2010], 87–95.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Popov, S., J. Gunther, H. P. Seidel, and P. Slusallek. 2006. Experiences with streaming construction of SAH kd-trees. In #emph[IEEE Symposium on Interactive Ray Tracing], 89–94.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Popov, S., R. Dimov, I. Georgiev, and P. Slusallek. 2009. Object partitioning considered harmful: Space subdivision for BVHs. In #emph[Proceedings of High Performance Graphics 2009], 15–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rubin, S. M., and T. Whitted. 1980. A 3-dimensional representation for fast rendering of complex scenes. #emph[Computer Graphics] #emph[14] (3), 110–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Segovia, B., and M. Ernst. 2010. Memory efficient ray tracing with hierarchical mesh quantization. In #emph[Proceedings of Graphics Interface 2010], 153–60.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Selgrad, K., A. Lier, M. Martinek, C. Buchenau, M. Guthe, F. Kranz, H. Schäfer, and M. Stamminger. 2017. A compressed representation for ray tracing parametric surfaces. #emph[ACM Transactions on Graphics] #emph[36] (1), 5:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shevtsov, M., A. Soupikov, and A. Kapustin. 2007a. Ray–triangle intersection algorithm for modern CPU architectures. In #emph[Proceedings of GraphiCon 2007,] 33–39.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shevtsov, M., A. Soupikov, and A. Kapustin. 2007b. Highly parallel fast kd-tree construction for interactive ray tracing of dynamic scenes. In #emph[Computer Graphics Forum (Proceedings of Eurographics 2007)] #emph[26] (3), 395–404.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Snyder, J. M., and A. H. Barr. 1987. Ray tracing complex models containing surface tessellations. #emph[Computer Graphics (SIGGRAPH ’87 Proceedings)], Volume 21, 119–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Soupikov, A., M. Shevtsov, and A. Kapustin. 2008. Improving kd-tree quality at a reasonable construction cost. In #emph[IEEE Symposium on Interactive Ray Tracing], 67–72.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stich, M., H. Friedrich, and A. Dietrich. 2009. Spatial splits in bounding volume hierarchies. In #emph[Proceedings of High Performance Graphics 2009], 7–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sung, K., and P. Shirley. 1992. Ray tracing with the BSP tree. In D. Kirk (ed.), #emph[Graphics Gems III], 271–74. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vaidyanathan, K., C. Benthin, and S. Woop. 2019. Wide BVH traversal with a short stack. #emph[High Performance Graphics (HPG ’19)], 15–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vaidyanathan, K., T. Akenine-Möller, and M. Salvi. 2016. Watertight ray traversal with reduced precision. #emph[High Performance Graphics (HPG ’16)], 33–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vinkler, M., J. Bittner, and V. Havran. 2017. Extended Morton codes for high-performance bounding volume hierarchy construction. #emph[High Performance Graphics (HPG ’17)], 9:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vinkler, M., V. Havran, and J. Sochora. 2012. Visibility driven BVH build up algorithm for ray tracing. #emph[Computers & Graphics] #emph[36] (4), 283–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wächter, C. A., and A. Keller. 2006. Instant ray tracing: The bounding interval hierarchy. In #emph[Rendering Techniques 2006: 17th Eurographics Workshop on Rendering], 139–49.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I. 2007. On fast construction of SAH-based bounding volume hierarchies. In #emph[IEEE Symposium on Interactive Ray Tracing], 33–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I. 2012. Fast construction of SAH BVHs on the Intel Many Integrated Core (MIC) architecture. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[18] (1), 47–57.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., and V. Havran. 2006. On building fast kd-trees for ray tracing and on doing that in $O (n log n)$. In #emph[IEEE Symposium on Interactive Ray Tracing], 61–69.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., S. Boulos, and P. Shirley. 2007a. Ray tracing deformable scenes using dynamic bounding volume hierarchies. #emph[ACM Transactions on Graphics] #emph[26] (1), 6.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., W. Mark, J. Günther, S. Boulos, T. Ize, W. Hunt, S. Parker, and P. Shirley. 2007b. State of the art in ray tracing animated scenes. In #emph[Eurographics 2007 State of the Art Reports].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walter, B., K. Bala, M. Kilkarni, and K. Pingali. 2008. Fast agglomerative clustering for rendering. In #emph[IEEE Symposium on Interactive Ray Tracing], 81–86.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Weghorst, H., G. Hooper, and D. P. Greenberg. 1984. Improved computational methods for ray tracing. #emph[ACM Transactions on Graphics] #emph[3] (1), 52–69.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Williams, A., S. Barrus, R. K. Morley, and P. Shirley. 2005. An efficient and robust ray–box intersection algorithm. #emph[Journal of Graphics, GPU, and Game Tools] #emph[10] (4), 49–54.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wodniok, D., and M. Goesele. 2016. Recursive SAH-based bounding volume hierarchy construction. #emph[Proceedings of Graphics Interface (GI ’16)], 101–7.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Woop, S., A. T. Áfra, and C. Benthin. 2017. STBVH: A spatial-temporal BVH for efficient multi-segment motion blur. #emph[Proceedings of High Performance Graphics (HPG ’17)], 8:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Woop, S., C. Benthin, and I. Wald. 2013. Watertight ray/triangle intersection. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[2] (1), 65–82.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Woop, S., C. Benthin, I. Wald, G. S. Johnson, and E. Tabellion. 2014. Exploiting local orientation similarity for efficient ray traversal of hair and fur. In #emph[Proceedings of High Performance Graphics 2014], 41–49.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Woop, S., G. Marmitt, and P. Slusallek. 2006. B-kd trees for hardware accelerated ray tracing of dynamic scenes. In #emph[Graphics Hardware 2006: Eurographics Symposium Proceedings], 67–76.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wyman, C., and M. McGuire. 2017. Hashed alpha testing. #emph[Proceedings of the 21st ACM SIGGRAPH Symposium on Interactive 3D Graphics and Games (I3D ’17)].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ylitie, H., T. Karras, and S. Laine. 2017. Efficient incoherent ray traversal on GPUs through compressed wide BVHs. #emph[High Performance Graphics (HPG ’17)], 4:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yoon, S.-E., and D. Manocha. 2006. Cache-efficient layouts of bounding volume hierarchies. In #emph[Computer Graphics Forum: Proceedings of Eurographics 2006] #emph[25] (3), 507–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yoon, S.-E., S. Curtis, and D. Manocha. 2007. Ray tracing dynamic scenes using selective restructuring. In #emph[Proceedings of the Eurographics Symposium on Rendering], 73–84.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zachmann, G. 2002. Minimal hierarchical collision detection. In #emph[Proceedings of the ACM Symposium on Virtual Reality Software and Technology], 121–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zuniga, M., and J. Uhlmann. 2006. Ray queries with wide object isolation and the S-tree. #emph[Journal of Graphics, GPU, and Game Tools] #emph[11] (3), 27–45.]]

#v(0.25em)

== 习题

+ 对于 #raw("pbrt") 中的两种加速结构而言，什么样的场景是最坏情形？（请考虑这两种方法各自无法很好处理的特定几何构型。）构造具有这些特征的场景，并在不断增加图元数量时测量 #raw("pbrt") 的性能。一种结构的最坏情形在用另一种结构渲染时表现如何？

+ 实现一个层级网格加速器：当某个网格单元中重叠的图元数量过多时，将其细化为一个更精细的子网格来存储其中的几何体。（关于这一问题的一种解决方法，可参见 Jevans 和 Wyvill（1989）；关于判断何时值得细化的有效方法，可参见 Ize 等人（2007）。）将此加速器的构建性能和渲染性能与非层级网格以及 #raw("pbrt") 的内置加速器进行比较。

+ #emph[用于构建聚合体的更智能重叠测试]：使用物体的包围盒来判断它们与 kd 树分割的哪一侧重叠，会产生不必要的求交测试，从而损害性能。因此，为 #raw("Shape") 接口添加一个 #raw("bool Overlaps(const\nBounds3f &) const") 方法，该方法接受一个渲染空间包围盒，并判断形状是否确实与给定包围盒重叠。默认实现可以从形状获取渲染空间包围盒并用它进行测试，而常用形状则可以编写专门的实现。为 #raw("Sphere")s 和 #raw("Triangle")s 实现该方法，并修改 #raw("KdTreeAggregate") 以调用它。阅读 Akenine-Möller（2001）关于快速三角形–包围盒重叠测试的论文可能会有所帮助。测量这一改动对 #raw("pbrt") 整体性能的影响，分别统计构建加速结构所增加的时间，以及因求交次数减少而节省的光线–物体求交时间。针对多种场景，确定这项改进减少了多少次求交测试。

+ 在 #raw("pbrt") 的 BVH 实现中实现“分割裁剪”。阅读一篇或多篇有关该主题的论文，包括 Ernst 和 Greiner（2007）、Dammertz 和 Keller（2008a）、Stich 等人（2009）、Karras 和 Aila（2013）以及 Ganestam 和 Doggett（2016）的论文，并实现其中一种方法：在构建树时，将相对于自身表面积而言包围盒较大的图元细分为多个子图元。（这可能需要修改 #raw("Shape") 接口；你可能需要设计一个新接口，让某些形状能够表明自己无法进一步细分，这样就只需为三角形等形状实现该方法。）测量该方法对实际场景渲染的改进；一种很有说服力的数据采集方式，是重复 Dammertz 和 Keller 的实验，让场景在动画的连续帧中绕某一轴旋转。通常，许多原本轴对齐的三角形在旋转后会产生非常松散的包围盒；如果不使用分割裁剪，就会导致性能显著下降。

+ #raw("BVHAggregate") 中用于 HLBVH 构建算法的 30 位莫顿码，对于空间范围很大的场景可能不够用，因为它们在每个维度上只能表示 $2^(10) = 1024$ 个步长。修改 #raw("BVHAggregate")，使其对 HLBVH 使用 64 位整数和 63 位莫顿码。针对多种场景，将你的方法与原方法的性能进行比较。是否存在性能得到显著提升的场景？是否存在性能下降的场景？

+ 研究用于构建 BVH 或 kd 树的其他 SAH 代价函数。糟糕的代价函数会在多大程度上损害性能？与当前代价函数相比，能获得多大提升？（关于如何改进 SAH 的思路，请参阅“Further Reading”一节的讨论。）

+ 利用空间数据结构加速光线求交这一思想可以进一步推广：空间数据结构不仅可以直接存放图元，其内部还可以包含其他空间数据结构。我们不仅可以在包含大量图元的网格单元中设置子网格，还可以将场景组织成层次包围体，并让其叶节点是存放较小规模、空间邻近图元集合的网格。这类混合技术可以综合多种基于空间数据结构的光线求交加速方法的优点。在 #raw("pbrt") 中，由于几何图元和求交加速器都实现了 #raw("Primitive") 接口，因而提供了相同的接口，所以很容易以这种方式组合使用。修改 #raw("pbrt")，使其构建混合加速结构——例如，先用 BVH 粗略划分场景几何，再用树中叶节点处的均匀网格管理稠密且空间局部化的几何集合。测量使用这种方法渲染场景时的运行时间和内存占用，并与当前的聚合体进行比较。

+ Eisemann 等人（2007）提出了一种比 #raw("BVHAggregate") 所用方法更高效的光线–包围盒求交测试。该方法会在每条光线开始时进行更多计算，但通过减少测试各个包围盒所需的计算量来弥补这部分开销。在 #raw("pbrt") 中实现他们的方法，并测量其在多种场景下对渲染时间的影响。对于简单场景，额外的前期工作是否会得不偿失？高度复杂场景中的改进幅度与简单场景相比如何？

+ 尽管 #raw("IntersectTriangle()") 函数中实现的求交算法是水密的，但 #raw("pbrt") 中计算的光线–三角形求交仍存在一个误差来源：由于三角形求交算法会对三角形的顶点进行错切，变换后的三角形可能不再位于其原始包围盒内。因此，必须修改 BVH 遍历算法以考虑这一误差，避免漏掉有效的交点。阅读 Woop 等人（2013）论文中对这一问题的讨论，并修改 #raw("pbrt") 来解决该问题。你的修复会带来怎样的性能影响？能否找到因这项修复而使图像发生变化的场景？

+ 阅读 Segovia 和 Ernst（2010）关于内存高效 BVH 的论文，并在 #raw("pbrt") 中实现他们的方法。使用他们的方法时，内存占用与 #raw("BVHAggregate") 相比如何？将你的方法的渲染性能与 #raw("pbrt") 当前的性能进行比较。讨论你的结果与该论文所报告结果之间的差异。

+ 修改 #raw("pbrt")，在 #raw("KdTreeAggregate") 中使用“邮箱”优化，以避免对跨越多个 kd 树节点的图元重复进行求交。鉴于 #raw("pbrt") 是多线程的，最好考虑 Benthin（2006）提出的哈希邮箱方法，或 Shevtsov 等人（2007a）的反向邮箱算法。针对多种场景，测量与当前实现相比的性能变化。运行时间的变化与光线–图元求交测试次数的统计变化之间有何关系？

+ 考虑这样一个场景：一台动画摄影机正在追踪一个运动物体，使得二者之间没有相对运动。对于这样的场景，更高效的做法是把摄影机和该物体表示为静止的，并对场景中的其余部分施加相应的相对动画变换。这样，与被追踪物体的光线求交会更高效，因为其包围盒不会因运动而扩张。请构造这样一个场景，然后通过相应地修改场景描述文件，分别以两种运动表示方式渲染它并测量性能。被追踪物体在图像中的大小会如何影响性能？接下来，修改 #raw("pbrt")，使其在这种情况出现时自动执行这一优化。当摄影机的运动与场景中某些物体的运动相近但不完全相同时，你能找到一种办法获得这些收益吗？

+ 对于极其复杂的几何体投射的阴影（例如树木的枝叶所投射的阴影），通常可以在阴影计算中引入某种近似。Lacewell 等人（2008）建议在加速结构中增补一种经过预滤波的、随方向变化的遮蔽表示，用于空间中的某些区域。当阴影光线穿过这些区域时，可以返回一个近似的可见性概率而非二值结果，从而降低树的遍历和物体求交测试的开销。请在 #raw("pbrt") 中实现这种方法，并与当前实现比较性能。你能在渲染出的图像中看到任何变化吗？


