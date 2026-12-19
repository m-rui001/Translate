// 3 Geometry and Transformations
#import "../cetz_figs.typ": *
= 第 3 章 几何与变换

几乎所有非平凡的图形学程序都建立在几何类的基础之上，这些类表示点、向量和光线等数学概念。由于这些类在整个系统中无处不在，良好的抽象和高效的实现至关重要。本章介绍 #raw("pbrt") 几何基础的接口与实现。请注意，这些类并不表示实际的场景几何体（三角形、球体等）；后者是第 6 章的主题。

== 3.1 坐标系

与计算机图形学中的通常做法一样，#raw("pbrt") 使用三个坐标值来表示三维点、向量和法向量：$x$、$y$ 和 $z$。如果没有一个#emph[坐标系]来定义空间的原点，并给出三个线性无关的向量来定义空间的 $x$、$y$ 和 $z$ 轴，这些值就没有意义。原点与这三个向量合称为定义该坐标系的#emph[标架]。对于三维空间中的任意点或方向，其 $(x , y , z)$ 坐标值取决于它与该标架之间的相对关系。图 3.1 给出了一个用二维情形说明这一概念的示例。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f01.svg", width: 118.0pt)
  ],
  caption: [图 3.1：在二维空间中，点 $upright(p)$ 的 $(x , y)$ 坐标由该点与特定二维坐标系之间的关系定义。这里展示了两个坐标系：相对于坐标轴以实线绘制的坐标系，该点的坐标可能是 $(3 , 3)$；而相对于坐标轴以虚线绘制的坐标系，该点的坐标可能是 $(2 , -4)$。无论在哪一种情况下，二维点 $upright(p)$ 在空间中都处于相同的绝对位置。],
  numbering: none,
  gap: 8pt,
)

在一般的 $n$ 维情形下，标架的原点 $upright(p)_(upright(o))$ 及其 $n$ 个线性无关的基向量定义了一个 $n$ 维#emph[仿射空间]。空间中的所有向量 $bold(v)$ 都可以表示为这些基向量的线性组合。给定向量 $bold(v)$ 和基向量 $bold(v)_(i)$，存在唯一的一组标量值 $s_(i)$，使得

#align(center)[$ bold(v) = s_(1) bold(v)_(1) + ⋯ + s_(n) bold(v)_(n) . $]

标量 $s_(i)$ 是 $bold(v)$ 相对于基 ${bold(v)_(1) , bold(v)_(2) , … , bold(v)_(n)}$ 的#emph[表示]，也是我们随向量一起存储的坐标值。类似地，对于所有点 $upright(p)$，都存在唯一的标量 $s_(i)$，使得该点可以用原点 $upright(p)_(upright(o))$ 和基向量表示为

#align(center)[$ upright(p) = upright(p)_(upright(o)) + s_(1) bold(v)_(1) + ⋯ + s_(n) bold(v)_(n) . $]

因此，尽管在三维中点和向量都由 $x$、$y$ 和 $z$ 坐标表示，但它们是不同的数学实体，不能随意互换。

这种根据坐标系定义点和向量的方式揭示了一个悖论：定义标架需要一个点和一组向量，但我们又只能在特定标架的参照下有意义地讨论点和向量。因此，在三维中我们需要一个原点为 $(0 , 0 , 0)$、基向量为 $(1 , 0 , 0)$、$(0 , 1 , 0)$ 和 $(0 , 0 , 1)$ 的#emph[标准标架]。所有其他标架都将相对于这个规范坐标系来定义，我们称之为#emph[世界空间]。

=== 3.1.1 坐标系手性

如图 3.2 所示，三个坐标轴有两种不同的排列方式。给定相互垂直的 $x$ 和 $y$ 坐标轴，$z$ 轴可以指向两个方向之一。这两种选择称为#emph[左手系]和#emph[右手系]。两者之间的选择是任意的，但会影响系统中某些几何运算的实现方式。#raw("pbrt") 使用左手坐标系。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f02.svg", width: 222.7pt)
  ],
  caption: [图 3.2：(a) 在左手坐标系中，当 $x$ 轴和 $y$ 轴的朝向为 $x$ 指向右、$y$ 指向上时，$z$ 轴指向页面内。(b) 在右手坐标系中，$z$ 轴指向页面外。],
  numbering: none,
  gap: 8pt,
)

== 3.2 n 元组基类

#raw("pbrt") 中表示二维和三维点、向量及表面法线的类，都基于通用的 $n$ 元组类；我们先从这些类的定义开始介绍。这些类以及继承它们的类型定义在主 #raw("pbrt") 源码目录下的文件 #raw("util/vecmath.h") 和 #raw("util/vecmath.cpp") 中。

虽然本节及接下来几节定义的类，其大多数方法的实现逻辑都很简单，但它们使用的高级 C++ 编程技巧比我们在 #raw("pbrt") 中通常使用的要多。这样做减少了实现点、向量和法线类所需的冗余代码量，并使它们能够以日后有用的方式进行扩展。如果你不是 C++ 专家，可以略过这些细节，专注于理解这些类提供的功能。或者，你也可以借此机会学习这门语言更多的角落。

#raw("Tuple2") 和 #raw("Tuple3") 都是模板类。它们不仅以用于存储每个坐标值的类型为模板参数，还以继承自它们以定义特定二维或三维类型的类为模板参数。如果之前没有见过这种写法，会觉得这是一个奇怪的结构：通常情况下，继承本身就足够了，基类无需知道子类的类型。#footnote[这种继承形式在 C++ 中通常被称为#emph[奇异递归模板模式]（curiously recurring template pattern，CRTP）。] 而在这里，让基类知道子类的类型，就可以编写对子类型进行操作并返回子类型值的泛型方法，我们很快就会看到。

```
<<Tuple2 Definition>>=
template <template <typename> class Child, typename T>
class Tuple2 {
  public:
    <<Tuple2 Public Methods>>
    <<Tuple2 Public Members>>
};
```

这个二维元组将其值存储为 #raw("x") 和 #raw("y")，并将它们作为公有成员变量提供。每个变量后面的一对花括号确保这些成员变量被#emph[默认初始化]；对于数值类型，这会将它们初始化为 0。

```
<<Tuple2 Public Members>>=
T x{}, y{};
```

本节余下部分我们将专注于 #raw("Tuple3") 的实现。#raw("Tuple2") 几乎完全相同，只是少了一个坐标。

```
<<Tuple3 Definition>>=
template <template <typename> class Child, typename T>
class Tuple3 {
  public:
    <<Tuple3 Public Methods>>
    <<Tuple3 Public Members>>
};
```

默认情况下，$(x , y , z)$ 的值被设为零，不过类的使用者也可以选择为每个分量提供值。如果使用者提供了值，构造函数会使用 #raw("DCHECK()") 宏检查其中没有浮点数“非数值”（NaN）值。在优化模式下编译时，该宏会从编译后的代码中消失，从而省去了检查这种情况的开销。NaN 几乎肯定表明系统中存在 bug；如果某个计算产生了 NaN，我们希望尽快捕获它，以便更容易地定位其来源。（关于 NaN 值的更多讨论见 6.8.1 节。）

```
<<Tuple3 Public Methods>>=
Tuple3(T x, T y, T z) : x(x), y(y), z(z) { DCHECK(!HasNaN()); }
```

接触过面向对象设计的读者可能会质疑我们将元组分量值设为公有可访问的决定。通常，成员变量只能在类内部访问，希望访问或修改类内容的外部代码必须通过定义良好的 API 来进行，其中可能包括选择器（selector）和修改器（mutator）函数。虽然我们认同封装原则，但它在这里并不适用。选择器和修改器函数的目的是隐藏类的内部实现细节。而对于三维元组来说，隐藏其设计中这一基本部分毫无益处，只会给使用它们的代码增加累赘。

```
<<Tuple3 Public Members>>=
T x{}, y{}, z{};
```

#raw("HasNaN()") 测试会逐个检查每个分量。

```
<<Tuple3 Public Methods>>+=
bool HasNaN() const { return IsNaN(x) || IsNaN(y) || IsNaN(z); }
```

这两个元组类的另一种实现方式，是使用一个以整数维度数量为额外模板参数的单一模板类，并用相应数量的 #raw("T") 值数组来表示坐标。虽然这种方式可以省去单独的二维和三维元组类型，从而减少代码总量，但向量的各个分量将无法以 #raw("v.x") 等方式访问。我们认为，在这种情况下，向量实现中多写一点代码，以换取对分量更透明的访问，是值得的。不过，某些例程确实需要能够方便地遍历向量的分量；因此元组类还提供了一个用于索引分量的 C++ 运算符，这样，给定一个实例 #raw("v")，就可以使用 #raw("v[0]\n== v.x") 等。

```
<<Tuple3 Public Methods>>+=
T operator[](int i) const {
    if (i == 0) return x;
    if (i == 1) return y;
    return z;
}
```

如果元组类型不是 #raw("const") 的，那么索引操作会返回一个引用，从而允许设置元组的分量。

```
<<Tuple3 Public Methods>>+=
T &operator[](int i) {
    if (i == 0) return x;
    if (i == 1) return y;
    return z;
}
```

现在我们可以转向对元组中存储的值进行算术运算的实现。这些代码相当紧凑。例如，下面是将某个类型的两个三元组相加的方法（例如，#raw("Child") 可能是 #raw("Vector3")，即即将介绍的三维向量类型）。

```
<<Tuple3 Public Methods>>+=
template <typename U>
auto operator+(Child<U> c) const -> Child<decltype(T{} + U{})> {
    return {x + c.x, y + c.y, z + c.z};
}
```

在 #raw("operator+") 的实现中有几点需要注意。由于它是基于另一个类型 #raw("U") 的模板方法，它支持将两个相同 #raw("Child") 模板类型的元素相加，即使它们使用不同的类型来存储分量（即代码中的 #raw("T") 和 #raw("U")）。然而，由于该方法参数的基类型是 #raw("Child")，因此使用此方法只能将两个相同子类型的值相加。如果该方法的参数改为 #raw("Tuple3")，那么它将默许与任何继承自 #raw("Tuple3") 的类型相加，这可能并非本意。

在方法参数列表右侧 #raw("->") 运算符之后的返回类型声明中，有两点值得注意。首先，基返回类型是 #raw("Child")；因此，如果将两个 #raw("Vector3") 值相加，返回的值将是 #raw("Vector3") 类型。这也消除了一类潜在的错误：如果返回的是 #raw("Tuple3")，那么例如就可以将两个 #raw("Vector3") 相加并把结果赋给一个 #raw("Point3")，这是毫无意义的。最后，返回类型的分量类型是根据 #raw("T") 类型和 #raw("U") 类型的值相加所得表达式的类型来确定的。因此，该方法遵循 C++ 的标准类型提升规则：如果一个存储整数值的 #raw("Vector3") 与一个存储 #raw("Float") 的相加，结果将是一个存储 #raw("Float") 的 #raw("Vector3")。

出于篇幅考虑，我们不会在这里列出其他 #raw("Tuple3") 算术运算符，也不会列出对它们执行逐分量运算的其他各种实用函数。#raw("Tuple2") 和 #raw("Tuple3") 所提供的完整功能列表如下：

- 逐分量加法、减法和取负的基本算术运算符，包括它们的“就地”（例如 #raw("operator+=")）形式。

- 与标量值的逐分量乘法和除法，包括“就地”变体。

- #raw("Abs(a)")，返回对元组类型的每个分量取绝对值后的值。

- #raw("Ceil(a)") 和 #raw("Floor(a)")，分别返回将分量向上或向下舍入到最近整数值后的值。

- #raw("Lerp(t, a, b)")，返回线性插值 #raw("(1-t)*a + t*b") 的结果。

- #raw("FMA(a, b, c)")，接收三个元组，返回逐分量融合乘加（fused multiply-add）#raw("a*b + c") 的结果。

- #raw("Min(a, b)") 和 #raw("Max(a, b)")，分别返回两个给定元组的逐分量最小值和最大值。

- #raw("MinComponentValue(a)") 和 #raw("MaxComponentValue(a)")，分别返回元组各分量中的最小值和最大值。

- #raw("MinComponentIndex(a)") 和 #raw("MaxComponentIndex(a)")，分别返回具有最小值或最大值的元组元素的从零开始的索引。

- #raw("Permute(a, perm)")，根据一个索引数组返回元组的排列。

- #raw("HProd(a)")，返回水平乘积——即各分量值相乘的结果。



== 3.3 向量

#raw("pbrt") 同时提供了基于相应二维和三维元组类的 2D 和 3D 向量类。这两种向量类型本身都由底层向量元素的类型进行参数化，因此可以方便地实例化整数类型和浮点类型的向量。

```
<<Vector2 Definition>>=
template <typename T>
class Vector2 : public Tuple2<Vector2, T> {
  public:
    <<Vector2 Public Methods>>
};
```

#raw("Float") 类型和整数类型的二维向量被广泛使用，因此我们将为这两种类型定义别名。

```
<<Vector2* Definitions>>=
using Vector2f = Vector2<Float>;
using Vector2i = Vector2<int>;
```

与 #raw("Tuple2") 一样，我们不再进一步介绍 #raw("Vector2") 的细节，因为它与 #raw("Vector3") 非常相似，而后者我们会更详细地讨论。

一个 #raw("Vector3") 的分量值元组给出了它在所定义空间中沿 $x$、$y$ 和 $z$（3D 情况下）轴的表示。三维向量 $bold(v)$ 的各个分量将写作 $bold(v)_(x)$、$bold(v)_(y)$ 和 $bold(v)_(z)$。

```
<<Vector3 Definition>>=
template <typename T>
class Vector3 : public Tuple3<Vector3, T> {
  public:
    <<Vector3 Public Methods>>
};
```

我们还为两种常用的三维向量类型定义了类型别名。

```
<<Vector3* Definitions>>=
using Vector3f = Vector3<Float>;
using Vector3i = Vector3<int>;
```

#raw("Vector3") 提供了若干构造函数，包括一个默认构造函数（此处未展示）和一个允许直接指定每个分量值的构造函数。

```
<<Vector3 Public Methods>>=
Vector3(T x, T y, T z) : Tuple3<pbrt::Vector3, T>(x, y, z) {}
```

还有一个构造函数接受具有不同元素类型的 #raw("Vector3")。它被限定为 #raw("explicit")，以避免在自动类型转换中被无意使用；必须使用显式类型转换来表明类型转换的意图。

```
<<Vector3 Public Methods>>+=
template <typename U>
explicit Vector3(Vector3<U> v)
    : Tuple3<pbrt::Vector3, T>(T(v.x), T(v.y), T(v.z)) {}
```

最后，还提供了从即将介绍的 #raw("Point3") 和 #raw("Normal3") 类型进行转换的构造函数。它们的实现很直接，此处不再列出。这些构造函数同样被标记为 #raw("explicit")，以确保它们只在转换有意义的场合被使用。

```
<<Vector3 Public Methods>>+=
template <typename U>
explicit Vector3(Point3<U> p);
template <typename U>
explicit Vector3(Normal3<U> n);
```

向量的加法和减法通过 #raw("Tuple3") 的方法逐分量进行。向量加减法通常的几何解释如图 3.3 和图 3.4 所示。向量的长度可以通过与标量逐分量相乘或相除来改变。这些能力同样由 #raw("Tuple3") 提供，因此 #raw("Vector3") 类无需任何额外实现。

#figure(
  [
#fig-vector-add()
  ],
  caption: [图 3.3：(a) 向量加法：$bold(v) + bold(w)$。(b) 注意和向量 $bold(v) + bold(w)$ 构成由 $bold(v)$ 和 $bold(w)$ 形成的平行四边形的对角线，这表明了向量加法的交换律：$bold(v) + bold(w) = bold(w) + bold(v)$。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f04.svg", width: 135.5pt)
  ],
  caption: [图 3.4：(a) 向量减法。(b) 如果考虑由两个向量形成的平行四边形，其对角线由 $bold(w) - bold(v)$（虚线）和 $-bold(v) - bold(w)$（未画出）给出。],
  numbering: none,
  gap: 8pt,
)

=== 3.3.1 归一化与向量长度

我们经常需要对向量进行#emph[归一化]（normalize），即计算一个指向相同方向但长度为 1 的新向量。归一化后的向量通常称为#emph[单位向量]（unit vector）。本书中归一化向量的记号是：$hat(bold(v))$ 表示 $bold(v)$ 的归一化版本。在讨论归一化之前，我们先从计算向量的长度开始。

向量的长度平方是其各分量值的平方和。

```
<<Vector3 Inline Functions>>=
template <typename T>
T LengthSquared(Vector3<T> v) { return Sqr(v.x) + Sqr(v.y) + Sqr(v.z); }
```

接下来计算向量的长度，这引出了一个难题：#raw("Length()") 函数应该返回什么类型？例如，如果 #raw("Vector3") 存储的是整数类型，那么该类型可能不适合作为返回类型，因为向量的长度不一定是整数值。在这种情况下，#raw("Float") 会是更好的选择，但我们不应把所有情况都统一为 #raw("Float")，因为如果给定的是一个存储双精度值的 #raw("Vector3")，我们也应该以 #raw("double") 类型返回长度。为了解决这一困境，我们继续深入 C++ 的高级特性，采用一种称为#emph[类型特性]（type traits）的技术。

首先，我们定义一个通用的 #raw("TupleLength") 模板类，其中包含一个类型定义 #raw("type")。这里的默认值设为 #raw("Float")。

```
<<TupleLength Definition>>=
template <typename T>
struct TupleLength { using type = Float; };
```

对于存储 #raw("double") 的 #raw("Vector3")，我们还提供了一个模板特化，当元素类型为 #raw("double") 时，将 #raw("double") 定义为长度计算所用的类型。

```
<<TupleLength Definition>>+=
template <>
struct TupleLength<double> { using type = double; };
```

现在我们可以实现 #raw("Length()") 了，使用 #raw("TupleLength") 来确定返回类型。注意，返回类型无法在函数声明完成之前指定，因为类型 #raw("T") 要到函数参数被解析之后才能确定。因此，该函数被声明为 #raw("auto")，返回类型放在参数列表之后指定。

```
<<Vector3 Inline Functions>>+=
template <typename T>
auto Length(Vector3<T> v) -> typename TupleLength<T>::type {
    using std::sqrt;
    return sqrt(LengthSquared(v));
}
```

这几行代码中还有一个 C++ 的微妙之处：读者可能会疑惑，为什么在 #raw("Length()") 的实现中先有一个 #raw("using std::sqrt") 声明，然后调用 #raw("sqrt()")，而不是直接调用 #raw("std::sqrt()")？之所以采用这种写法，是因为我们希望能够使用那些没有为 #raw("std::sqrt()") 提供重载版本的分量类型 #raw("T")。例如，稍后我们会使用一种即将介绍的 #raw("Interval") 类来存储每个分量的值区间，从而构建 #raw("Vector3")。按照这里代码的写法，如果 #raw("std::sqrt()") 支持类型 #raw("T")，就会调用该函数的 #raw("std") 版本；如果不支持，那么只要我们定义了一个接受自定义类型的名为 #raw("sqrt()") 的函数，就会使用那个版本。

有了以上这些准备，#raw("Normalize()") 的实现就非常简单了。使用 #raw("auto") 作为返回类型可以确保，例如当 #raw("Normalize()") 以整数分量的向量被调用时，返回的向量类型会根据除法运算符的类型转换而具有 #raw("Float") 分量。

```
<<Vector3 Inline Functions>>+=
template <typename T>
auto Normalize(Vector3<T> v) { return v / Length(v); }
```

=== 3.3.2 点积与叉积

向量上有两种有用的运算：点积（也称标量积或内积）和叉积。对于两个三维向量 $bold(v)$ 和 $bold(w)$，它们的#emph[点积] $(bold(v) ⋅ bold(w))$ 定义为

#align(center)[$ bold(v)_(x) bold(w)_(x) + bold(v)_(y) bold(w)_(y) + bold(v)_(z) bold(w)_(z) , $]

其实现可以直接写出。

```
<<Vector3 Inline Functions>>+=
template <typename T>
T Dot(Vector3<T> v, Vector3<T> w) {
    return v.x * w.x + v.y * w.y + v.z * w.z;
}
```

由点积的定义可以直接得出一些基本性质。例如，若 $bold(u)$、$bold(v)$ 和 $bold(w)$ 是向量，$s$ 是标量值，则：

#align(center)[$ mat(delim: #none, align: #left, (bold(u) ⋅ bold(v)), = (bold(v) ⋅ bold(u)); (s bold(u) ⋅ bold(v)), = s (bold(u) ⋅ bold(v)); (bold(u) ⋅ (bold(v) + bold(w))), = (bold(u) ⋅ bold(v)) + (bold(u) ⋅ bold(w)) .) $]

点积与两个向量之间的夹角有一个简单的关系：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ (bold(v) ⋅ bold(w)) = ‖ bold(v) ‖ ‖ bold(w) ‖ cos theta , $, text(size: 8.5pt)[( 3.1 )])

其中 $theta$ 是 $bold(v)$ 与 $bold(w)$ 之间的夹角，$‖ bold(v) ‖$ 表示向量 $bold(v)$ 的长度。由此可知，只要 $bold(v)$ 和 $bold(w)$ 都不是#emph[退化的]（degenerate，即不等于 $(0 , 0 , 0)$），$(bold(v) ⋅ bold(w))$ 为零当且仅当 $bold(v)$ 与 $bold(w)$ 垂直。两个或更多相互垂直的向量组成的集合称为#emph[正交的]（orthogonal）。由单位向量组成的正交集合称为#emph[标准正交的]（orthonormal）。

由式 (3.1) 可知，如果 $bold(v)$ 和 $bold(w)$ 是单位向量，它们的点积就是二者夹角的余弦。由于渲染中经常需要计算两个向量夹角的余弦，我们会频繁利用这一性质。

如果想求两个归一化向量之间的夹角，可以使用标准库的反余弦函数，传入两个向量点积的值。然而，当两个向量几乎平行或几乎方向相反时，这种方法可能会损失精度。下面的重新表述方式使其更多计算在接近原点、浮点精度更高的数值上进行，从而给出更精确的结果。

```
<<Vector3 Inline Functions>>+=
template <typename T>
Float AngleBetween(Vector3<T> v1, Vector3<T> v2) {
    if (Dot(v1, v2) < 0)
        return Pi - 2 * SafeASin(Length(v1 + v2) / 2);
    else
        return 2 * SafeASin(Length(v2 - v1) / 2);
}
```

我们还经常需要计算点积的绝对值。#raw("AbsDot()") 函数为我们完成了这一操作，从而无需在这种情况下单独调用 #raw("std::abs()")。

```
<<Vector3 Inline Functions>>+=
template <typename T>
T AbsDot(Vector3<T> v1, Vector3<T> v2) { return std::abs(Dot(v1, v2)); }
```

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f05.svg", width: 138.8pt)
  ],
  caption: [图 3.5：将向量 $bold(v)$ 正交投影到归一化向量 $hat(bold(w))$ 上，会得到一个与 $hat(bold(w))$ 平行的向量 $bold(v)_(upright(o))$。差向量 $bold(v) - bold(v)_(upright(o))$（此处以虚线表示）与 $hat(bold(w))$ 垂直。],
  numbering: none,
  gap: 8pt,
)

基于点积的一种有用的向量运算是 #emph[Gram–Schmidt]（格拉姆–施密特）过程，它将一组构成基的非正交向量变换为张成同一组基的正交向量。它基于将向量 $bold(v)$ 正交投影到归一化向量 $hat(bold(w))$ 上的连续应用，该投影由 $(bold(v) ⋅ hat(bold(w))) hat(bold(w))$ 给出（见图 3.5）。这个正交投影可用于计算一个新向量

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ bold(v)_(⊤) = bold(v) - (bold(v) ⋅ hat(bold(w))) hat(bold(w)) $, text(size: 8.5pt)[( 3.2 )])

它与 $bold(w)$ 正交。以这种方式计算 $bold(v)_(⊤)$ 的一个优点是，$bold(v)_(⊤)$ 和 $bold(w)$ 张成的子空间与 $bold(v)$ 和 $bold(w)$ 原本张成的子空间相同。

#raw("GramSchmidt()") 函数实现了式 (3.2)；它要求向量 #raw("w") 已经被归一化。

```
<<Vector3 Inline Functions>>+=
template <typename T>
Vector3<T> GramSchmidt(Vector3<T> v, Vector3<T> w) {
    return v - Dot(v, w) * w;
}
```

#emph[叉积]是三维向量的另一种有用运算。给定两个三维向量，叉积 $bold(v) × bold(w)$ 是一个同时垂直于这两个向量的向量。给定正交向量 $bold(v)$ 和 $bold(w)$，则 $bold(v) × bold(w)$ 被定义为使得 $(bold(v) , bold(w) , bold(v) × bold(w))$ 构成正交坐标系的向量。

叉积定义为：

#align(center)[$ mat(delim: #none, align: #left, (bold(v) × bold(w))_(x), = bold(v)_(y) bold(w)_(z) - bold(v)_(z) bold(w)_(y); (bold(v) × bold(w))_(y), = bold(v)_(z) bold(w)_(x) - bold(v)_(x) bold(w)_(z); (bold(v) × bold(w))_(z), = bold(v)_(x) bold(w)_(y) - bold(v)_(y) bold(w)_(x) .) $]

一种记忆方法是计算如下矩阵的行列式：

#align(center)[$ bold(v) × bold(w) = mat(delim: "|", i, j, k; bold(v)_(x), bold(v)_(y), bold(v)_(z); bold(w)_(x), bold(w)_(y), bold(w)_(z)) , $]

其中 $i$、$j$ 和 $k$ 分别表示坐标轴 $(1 , 0 , 0)$、$(0 , 1 , 0)$ 和 $(0 , 0 , 1)$。注意，这个等式仅仅是一种记忆辅助，而非严格的数学构造，因为矩阵元素是标量和向量的混合。

这里的叉积实现使用了 B.2.9 节中介绍的 #raw("DifferenceOfProducts()") 函数。给定值 #raw("a")、#raw("b")、#raw("c") 和 #raw("d")，它以比直接实现该表达式更能保持浮点精度的方式计算 #raw("a*b-c*d")。这种担忧并非理论上的：#raw("pbrt") 的早期版本曾不得不在 #raw("Cross()") 的实现中使用双精度，以避免数值误差在渲染图像中造成瑕疵。使用 #raw("DifferenceOfProducts()") 是更好的解决方案，因为它可以完全在单精度下运算，同时仍能计算出误差很低的结果。

```
<<Vector3 Inline Functions>>+=
template <typename T>
Vector3<T> Cross(Vector3<T> v, Vector3<T> w) {
    return {DifferenceOfProducts(v.y, w.z, v.z, w.y),
            DifferenceOfProducts(v.z, w.x, v.x, w.z),
            DifferenceOfProducts(v.x, w.y, v.y, w.x)};
}
```

由叉积的定义可以推导出

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ ‖ bold(v) × bold(w) ‖ = ‖ bold(v) ‖ ‖ bold(w) ‖ abs(sin theta) , $, text(size: 8.5pt)[( 3.3 )])

其中 $theta$ 是 $bold(v)$ 与 $bold(w)$ 之间的夹角。由此得到的一个重要推论是：两个相互垂直的单位向量的叉积本身也是单位向量。还要注意，如果 $bold(v)$ 和 $bold(w)$ 平行，则叉积的结果是一个退化的向量。

这个定义还给出了一种计算平行四边形面积的便捷方法（图 3.6）。如果平行四边形的两条边由向量 $bold(v)_(bold(1))$ 和 $bold(v)_(bold(2))$ 给出，且其高为 $h$，则面积为 $‖ bold(v)_(bold(1)) ‖ h$。由于 $h = sin theta ‖ bold(v)_(bold(2)) ‖$，我们可以利用式 (3.3) 看出面积为 $‖ bold(v)_(bold(1)) × bold(v)_(bold(2)) ‖$。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f06.svg", width: 145.7pt)
  ],
  caption: [图 3.6：由向量 $bold(v)_(bold(1))$ 和 $bold(v)_(bold(2))$ 作为边的平行四边形的面积等于 $‖ bold(v)_(bold(1)) ‖ h$。根据式 (3.3)，$bold(v)_(bold(1))$ 与 $bold(v)_(bold(2))$ 的叉积的长度等于两个向量长度的乘积乘以它们之间夹角的正弦——即平行四边形的面积。],
  numbering: none,
  gap: 8pt,
)

=== 3.3.3 由单个向量构造坐标系

有时我们会发现，仅根据单个归一化的三维向量来构造局部坐标系是很有用的。为此，我们必须找到两个额外的归一化向量，使得这三个向量两两垂直。

给定一个向量 $bold(v)$，可以证明下面两个向量

#align(center)[$ (1 - frac(bold(v)_(x)^(2), 1 + bold(v)_(z)) , - frac(bold(v)_(x) bold(v)_(y), 1 + bold(v)_(z)) , - bold(v)_(x)) upright("且") (- frac(bold(v)_(x) bold(v)_(y), 1 + bold(v)_(z)) , 1 - frac(bold(v)_(y)^(2), 1 + bold(v)_(z)) , - bold(v)_(y)) $]

满足这些条件。然而，当 $bold(v)_(z) ≈ -1$ 时，直接计算这些量会因计算 $1 / (1 + bold(v)_(z))$ 时的精度损失而产生较大误差。下面的实现中所采用的对该计算的重构方式解决了这一问题。

```
<<Vector3 Inline Functions>>+=
template <typename T>
void CoordinateSystem(Vector3<T> v1, Vector3<T> *v2, Vector3<T> *v3) {
    Float sign = pstd::copysign(Float(1), v1.z);
    Float a = -1 / (sign + v1.z);
    Float b = v1.x * v1.y * a;
    *v2 = Vector3<T>(1 + sign * Sqr(v1.x) * a, sign * b, -sign * v1.x);
    *v3 = Vector3<T>(b, sign + Sqr(v1.y) * a, -v1.y);
}
```

== 3.4 点

点是二维或三维空间中的零维位置。#raw("pbrt") 中的 #raw("Point2") 和 #raw("Point3") 类以直观的方式表示点：使用相对于某个坐标系的 $x$、$y$、$z$（三维）坐标。虽然点与向量使用相同的表示方式，但点表示位置而向量表示方向这一事实，导致二者在处理方式上存在若干重要差异。在正文中，点用 $upright(p)$ 表示。

在本节中，我们将延续此前的做法，只在这里给出 #raw("Point3") 类的三维点方法的实现。

```
<<Point3 Definition>>=
template <typename T>
class Point3 : public Tuple3<Point3, T> {
  public:
    <<Point3 Public Methods>>
};
```

与向量一样，为常用的点类型提供更短的类型名也是很有帮助的。

```
<<Point3* Definitions>>=
using Point3f = Point3<Float>;
using Point3i = Point3<int>;
```

此外，能够将一种元素类型的点（例如 #raw("Point3f")）转换为另一种元素类型的点（例如 #raw("Point3i")），以及能够将点转换为具有不同底层元素类型的向量，也是很有用的。下面的构造函数和转换运算符提供了这些转换。二者都要求显式类型转换，以便在源代码中清楚地表明它们何时被使用。

```
<<Point3 Public Methods>>=
template <typename U>
explicit Point3(Point3<U> p)
    : Tuple3<pbrt::Point3, T>(T(p.x), T(p.y), T(p.z)) {}
template <typename U>
explicit Point3(Vector3<U> v)
    : Tuple3<pbrt::Point3, T>(T(v.x), T(v.y), T(v.z)) {}
```

某些 #raw("Point3") 方法会返回或接受一个 #raw("Vector3")。例如，可以将一个向量加到一个点上，使其沿给定方向偏移，从而得到一个新点。类似的、未在正文中列出的方法也允许从点中减去一个向量。

```
<<Point3 Public Methods>>+=
template <typename U>
auto operator+(Vector3<U> v) const -> Point3<decltype(T{} + U{})> {
    return {x + v.x, y + v.y, z + v.z};
}
template <typename U>
Point3<T> &operator+=(Vector3<U> v) {
    x += v.x;    y += v.y;    z += v.z;
    return *this;
}
```

或者，也可以用一个点减去另一个点，得到二者之间的向量，如图 3.7 所示。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f07.svg", width: 114.8pt)
  ],
  caption: [图 3.7：求两点之间的向量。向量 $bold(v) = upright(p)' - upright(p)$ 由点 $upright(p)'$ 与 $upright(p)$ 逐分量相减得到。],
  numbering: none,
  gap: 8pt,
)

```
<<Point3 Public Methods>>+=
template <typename U>
auto operator-(Point3<U> p) const -> Vector3<decltype(T{} - U{})> {
    return {x - p.x, y - p.y, z - p.z};
}
```

两点之间的距离可以通过将它们相减以得到二者之间的向量，再求该向量的长度来计算。注意，我们可以直接使用 #raw("auto") 作为返回类型，让它根据 #raw("Length()") 的返回类型来确定；无需使用 #raw("TupleLength") 类型萃取来获取该类型。

```
<<Point3 Inline Functions>>=
template <typename T>
auto Distance(Point3<T> p1, Point3<T> p2) { return Length(p1 - p2); }
```

两点之间的距离平方可以用 #raw("LengthSquared()") 以类似方式计算。

```
<<Point3 Inline Functions>>+=
template <typename T>
auto DistanceSquared(Point3<T> p1, Point3<T> p2) {
    return LengthSquared(p1 - p2);
}
```

== 3.5 法线

#emph[表面法线]（或简称#emph[法线]）是在某一特定位置垂直于表面的向量。它可以定义为在该点处与表面相切的任意两个不平行向量的叉积。虽然法线表面上与向量很相似，但区分二者非常重要：由于法线是根据其与特定表面的关系定义的，因此在某些情况下它们的行为与向量不同，尤其是在应用变换时。（这一差异将在 3.10 节中讨论。）

```
<<Normal3 Definition>>=
template <typename T>
class Normal3 : public Tuple3<Normal3, T> {
  public:
    <<Normal3 Public Methods>>
};
```

```
<<Normal3 Definition>>+=
using Normal3f = Normal3<Float>;
```

#raw("Normal3") 和 #raw("Vector3") 的实现非常相似。与向量一样，法线由三个分量 #raw("x")、#raw("y") 和 #raw("z") 表示；它们可以相加减以计算新的法线，也可以被缩放和归一化。然而，法线不能与点相加，也不能对两个法线做叉积。请注意，一个不幸的术语现象是：法线#emph[并不]一定是归一化的。

除了常规的构造函数（此处未列出）之外，#raw("Normal3") 还允许在给定显式类型转换的情况下从 #raw("Vector3") 值进行转换，这与其他基于 #raw("Tuple2") 和 #raw("Tuple3") 的类类似。

```
<<Normal3 Public Methods>>=
template <typename U>
explicit Normal3<T>(Vector3<U> v)
    : Tuple3<pbrt::Normal3, T>(T(v.x), T(v.y), T(v.z)) {}
```

#raw("Dot()") 和 #raw("AbsDot()") 函数也被重载，以计算法线与向量各种可能组合之间的点积。这些代码不会在正文中列出。我们也不会在这里给出所有其他各种 #raw("Normal3") 方法的实现，因为它们与向量的对应方法类似。

需要实现的一个新操作源于这样一个事实：经常需要翻转表面法线，使其与给定向量位于同一半球——例如，经常需要用到与离开表面的光线位于同一半球的表面法线。#raw("FaceForward()") 工具函数封装了这个小计算。（#raw("pbrt") 还针对 #raw("Vector3") 和 #raw("Normal3") 的其他三种参数组合提供了该函数的变体。）不过在使用其他版本时要小心：例如，使用接受两个 #raw("Vector3") 的版本时，要确保第一个参数是应当被返回（可能被翻转）的那个，第二个参数是用来测试的那个。颠倒两个参数的顺序会得到出乎意料的结果。

```
<<Normal3 Inline Functions>>=
template <typename T>
Normal3<T> FaceForward(Normal3<T> n, Vector3<T> v) {
    return (Dot(n, v) < 0.f) ? -n : n;
}
```

== 3.6 光线

#emph[光线]（ray）$upright(r)$ 是一条半无限直线，由其原点 $upright(o)$ 和方向 $bold(d)$ 指定；见图 3.8。#raw("pbrt") 使用一个 #raw("Point3f") 表示原点、一个 #raw("Vector3f") 表示方向来表示 #raw("Ray")；在 #raw("pbrt") 中不需要基于非 #raw("Float") 的光线。#raw("Ray") 类的实现见 #raw("pbrt") 源代码发行版中的 #raw("ray.h") 和 #raw("ray.cpp") 文件。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f08.svg", width: 108.1pt)
  ],
  caption: [图 3.8：光线是一条半无限直线，由其原点 $upright(o)$ 和方向向量 $bold(d)$ 定义。],
  numbering: none,
  gap: 8pt,
)

```
<<Ray Definition>>=
class Ray {
  public:
    <<Ray Public Methods>>
    <<Ray Public Members>>
};
```

由于我们会在代码中频繁引用这些变量，#raw("Ray") 的原点和方向成员被简洁地命名为 #raw("o") 和 #raw("d")。注意，我们再次为了方便而将数据设为公开可访问。

```
<<Ray Public Members>>=
Point3f o;
Vector3f d;
```

光线的#emph[参数形式]将其表示为一个标量值 $t$ 的函数，给出光线经过的点集：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(r) (t) = upright(o) + t bold(d)_(0) ≤ t < ∞ . $, text(size: 8.5pt)[( 3.4 )])

#raw("Ray") 类为光线重载了函数调用运算符，以匹配式 (3.4) 中的 $upright(r) (t)$ 记号。

```
<<Ray Public Methods>>=
Point3f operator()(Float t) const { return o + d * t; }
```

有了这个方法，当我们需要求光线上某一特定位置的点时，可以写出如下代码：

```
Ray r(Point3f(0, 0, 0), Vector3f(1, 2, 3));
Point3f p = r(1.7);
```

每条光线还关联一个时间值。在包含动画对象的场景中，渲染系统会为每条光线在相应时刻构建场景的表示。

```
<<Ray Public Members>>+=
Float time = 0;
```

每条光线还记录其原点处的介质。#raw("Medium") 类将在 11.4 节中介绍，它封装了参与介质（例如多雾的大气、烟雾或牛奶之类的散射液体）的（可能随空间变化的）属性。将这一信息与光线关联起来，使系统的其他部分能够正确计算光线从一种介质进入另一种介质时产生的效果。

```
<<Ray Public Members>>+=
Medium medium = nullptr;
```

构造 #raw("Ray") 很简单。默认构造函数依靠 #raw("Point3f") 和 #raw("Vector3f") 的构造函数将原点和方向设为 $(0 , 0 , 0)$。也可以提供一个特定的点和方向。如果提供了原点和方向，构造函数还允许为光线的时间和介质赋值。

```
<<Ray Public Methods>>+=
Ray(Point3f o, Vector3f d, Float time = 0.f, Medium medium = nullptr)
    : o(o), d(d), time(time), medium(medium) {}
```

=== 3.6.1 光线微分

为了能够利用第 10 章定义的纹理函数实现更好的抗锯齿，#raw("pbrt") 使用了 #raw("RayDifferential") 类，它是 #raw("Ray") 的子类，包含关于两条辅助光线的额外信息。这些额外的光线表示在胶片平面上从主光线沿 $x$ 和 $y$ 方向偏移一个采样所得的相机光线。通过确定这三条光线在被着色对象上投影所覆盖的面积，#raw("Texture") 可以估计出一个用于正确抗锯齿的平均面积（10.1 节）。

由于 #raw("RayDifferential") 继承自 #raw("Ray")，系统中的几何接口可以写成接受 #raw("const Ray &") 参数的形式，这样既可以传入 #raw("Ray")，也可以传入 #raw("RayDifferential")。只有需要处理抗锯齿和纹理的程序才需要 #raw("RayDifferential") 参数。

```
<<RayDifferential Definition>>=
class RayDifferential : public Ray {
  public:
    <<RayDifferential Public Methods>>
    <<RayDifferential Public Members>>
};
```

#raw("RayDifferential") 构造函数与 #raw("Ray") 的构造函数类似。

```
<<RayDifferential Public Methods>>=
RayDifferential(Point3f o, Vector3f d, Float time = 0.f,
                Medium medium = nullptr)
    : Ray(o, d, time, medium) {}
```

在某些情况下，微分光线可能不可用。接受 #raw("RayDifferential") 参数的程序在访问微分光线的原点或方向之前，应当先检查 #raw("hasDifferentials") 成员变量。

```
<<RayDifferential Public Members>>=
bool hasDifferentials = false;
Point3f rxOrigin, ryOrigin;
Vector3f rxDirection, ryDirection;
```

还有一个构造函数用于从 #raw("Ray") 创建 #raw("RayDifferential")。与前面的构造函数一样，#raw("hasDifferentials") 成员变量的默认 #raw("false") 值保持不变。

```
<<RayDifferential Public Methods>>+=
explicit RayDifferential(const Ray &ray) : Ray(ray) {}
```

#raw("pbrt") 中的 #raw("Camera") 实现在计算离开相机的光线的微分时，假设相机光线之间相隔一个像素。积分器通常在每个像素内生成多条相机光线，此时采样之间的实际距离更小，微分也应相应更新；如果不考虑这一因素，图像中的纹理通常会过于模糊。下面的 #raw("ScaleDifferentials()") 方法在给定估计采样间距 #raw("s") 的情况下处理这一问题。例如，第 1 章中的代码片段 \<\<Generate camera ray for current sample\>\> 会调用它。

```
<<RayDifferential Public Methods>>+=
void ScaleDifferentials(Float s) {
    rxOrigin = o + (rxOrigin - o) * s;
    ryOrigin = o + (ryOrigin - o) * s;
    rxDirection = d + (rxDirection - d) * s;
    ryDirection = d + (ryDirection - d) * s;
}
```

== 3.7 包围盒

系统的许多部分都在轴对齐的空间区域上进行操作。例如，#raw("pbrt") 中的多线程是通过将图像细分为可独立处理的二维矩形瓦片来实现的，而 7.3 节的层次包围盒（BVH）则使用三维包围盒来包围场景中的几何图元。#raw("Bounds2") 和 #raw("Bounds3") 模板类用于表示这类区域的范围。二者都由一个类型 #raw("T") 参数化，该类型用于表示其范围的坐标。与前面的向量数学类型一样，我们这里重点讨论三维变体 #raw("Bounds3")，因为 #raw("Bounds2") 实际上是它的一个子集。

```
<<Bounds2 Definition>>=
template <typename T>
class Bounds2 {
  public:
    <<Bounds2 Public Methods>>
    <<Bounds2 Public Members>>
};
```

```
<<Bounds3 Definition>>=
template <typename T>
class Bounds3 {
  public:
    <<Bounds3 Public Methods>>
    <<Bounds3 Public Members>>
};
```

我们沿用之前的简写方式，为常用的包围类型定义名称。

```
<<Bounds[23][fi] Definitions>>=
using Bounds2f = Bounds2<Float>;
using Bounds2i = Bounds2<int>;
using Bounds3f = Bounds3<Float>;
using Bounds3i = Bounds3<int>;
```

这类包围盒有几种可能的表示方式；#raw("pbrt") 采用#emph[轴对齐包围盒]（AABB），其盒子的边相互垂直并与坐标轴对齐。另一种可能的选择是#emph[有向包围盒]（OBB），其不同侧的盒边仍然相互垂直，但不一定与坐标系对齐。一个三维 AABB 可以由它的一个顶点和三个长度来描述，每个长度表示沿 $x$、$y$ 和 $z$ 坐标轴所跨越的距离。或者，也可以用盒子的两个相对顶点来描述它。我们为 #raw("pbrt") 的 #raw("Bounds2") 和 #raw("Bounds3") 类选择了两点表示法；它们分别存储坐标值最小和最大的顶点的位置。图 3.9 展示了一个包围盒及其表示的二维示意图。

```
<<Bounds3 Public Members>>=
Point3<T> pMin, pMax;
```

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f09.svg", width: 203.9pt)
  ],
  caption: [图 3.9：一个轴对齐包围盒。#raw("Bounds2") 和 #raw("Bounds3") 类只存储盒子最小点和最大点的坐标；盒子的其他角点在这种表示中是隐含的。],
  numbering: none,
  gap: 8pt,
)

默认构造函数通过将范围设置为无效配置来创建一个空盒子，该配置违反了 #raw("pMin.x <= pMax.x") 这一不变式（其他维度同理）。通过用可表示的最大数和最小数来初始化两个角点，任何涉及空盒子的操作（例如 #raw("Union()")）都会得到正确的结果。

```
<<Bounds3 Public Methods>>=
Bounds3() {
    T minNum = std::numeric_limits<T>::lowest();
    T maxNum = std::numeric_limits<T>::max();
    pMin = Point3<T>(maxNum, maxNum, maxNum);
    pMax = Point3<T>(minNum, minNum, minNum);
}
```

能够初始化仅包围单个点的包围盒也很有用：

```
<<Bounds3 Public Methods>>+=
explicit Bounds3(Point3<T> p) : pMin(p), pMax(p) {}
```

如果调用者传入两个角点（#raw("p1") 和 #raw("p2")）来定义盒子，构造函数需要求出它们逐分量的最小值和最大值，因为不一定满足 #raw("p1.x <=\np2.x") 等条件。

```
<<Bounds3 Public Methods>>+=
Bounds3(Point3<T> p1, Point3<T> p2)
    : pMin(Min(p1, p2)), pMax(Max(p1, p2)) {}
```

使用数组索引在包围盒的两个角点之间进行选择会很方便。调试版本中的断言（此处未给出）会检查传入的索引是否为 0 或 1。

```
<<Bounds3 Public Methods>>+=
Point3<T> operator[](int i) const { return (i == 0) ? pMin : pMax; }
Point3<T> &operator[](int i) { return (i == 0) ? pMin : pMax; }
```

#raw("Corner()") 方法返回包围盒八个角点之一的坐标。其逻辑会根据 #raw("corner") 的低三位，为每个维度传入 0 或 1 来调用 #raw("operator[]") 方法，然后提取相应的分量。如果这一点并非显而易见，不妨验证一下：向该方法传入 0 到 7 的值时，它确实会返回全部八个角点的位置。

```
<<Bounds3 Public Methods>>+=
Point3<T> Corner(int corner) const {
    return Point3<T>((*this)[(corner & 1)].x,
                     (*this)[(corner & 2) ? 1 : 0].y,
                     (*this)[(corner & 4) ? 1 : 0].z);
}
```

给定一个包围盒和一个点，#raw("Union()") 函数会返回一个新的包围盒，它同时包含该点和原有的边界。

```
<<Bounds3 Inline Functions>>=
template <typename T>
Bounds3<T> Union(const Bounds3<T> &b, Point3<T> p) {
    Bounds3<T> ret;
    ret.pMin = Min(b.pMin, p);
    ret.pMax = Max(b.pMax, p);
    return ret;
}
```

这个函数以及后面的一些函数有一个微妙之处：这里必须直接设置 #raw("ret") 的 #raw("pMin") 和 #raw("pMax") 成员，而不能将 #raw("Min()") 和 #raw("Max()") 返回的值传给 #raw("Bounds3") 构造函数。原因在于，如果给定的两个边界都是退化的，那么返回的边界也应当是退化的。如果将退化的范围传给构造函数，它就会对坐标值进行排序，从而得到实际上相当于无穷大的边界。

同样，也可以构造一个新的包围盒来包围另外两个包围盒所涵盖的空间。该函数的定义与前面接受 #raw("Point3f") 的 #raw("Union()") 方法类似；区别在于，第二个包围盒的 #raw("pMin") 和 #raw("pMax") 分别用于 #raw("Min()") 和 #raw("Max()") 测试。

```
<<Bounds3 Inline Functions>>+=
template <typename T>
Bounds3<T> Union(const Bounds3<T> &b1, const Bounds3<T> &b2) {
    Bounds3<T> ret;
    ret.pMin = Min(b1.pMin, b2.pMin);
    ret.pMax = Max(b1.pMax, b2.pMax);
    return ret;
}
```

两个包围盒的交集可以通过计算它们各自最小坐标的最大值，以及它们各自最大坐标的最小值来求得。（见图 3.10。）

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f10.svg", width: 144.5pt)
  ],
  caption: [图 3.10：两个包围盒的交集。给定两个包围盒，其 #raw("pMin") 点和 #raw("pMax") 点用空心圆表示，它们相交区域的包围盒（阴影区域）有一个最小点（左下方的实心圆），其各维坐标由两个包围盒最小点对应坐标的最大值给出。类似地，其最大点（右上方的实心圆）由两个包围盒最大点对应坐标的最小值给出。],
  numbering: none,
  gap: 8pt,
)

```
<<Bounds3 Inline Functions>>+=
template <typename T>
Bounds3<T> Intersect(const Bounds3<T> &b1, const Bounds3<T> &b2) {
    Bounds3<T> b;
    b.pMin = Max(b1.pMin, b2.pMin);
    b.pMax = Min(b1.pMax, b2.pMax);
    return b;
}
```

我们还可以通过检查两个包围盒的范围在 $x$、$y$ 和 $z$ 上是否全部重叠，来判断它们是否相交：

```
<<Bounds3 Inline Functions>>+=
template <typename T>
bool Overlaps(const Bounds3<T> &b1, const Bounds3<T> &b2) {
    bool x = (b1.pMax.x >= b2.pMin.x) && (b1.pMin.x <= b2.pMax.x);
    bool y = (b1.pMax.y >= b2.pMin.y) && (b1.pMin.y <= b2.pMax.y);
    bool z = (b1.pMax.z >= b2.pMin.z) && (b1.pMin.z <= b2.pMax.z);
    return (x && y && z);
}
```

三个一维包含测试用于判断给定点是否位于包围盒内。

```
<<Bounds3 Inline Functions>>+=
template <typename T>
bool Inside(Point3<T> p, const Bounds3<T> &b) {
    return (p.x >= b.pMin.x && p.x <= b.pMax.x &&
            p.y >= b.pMin.y && p.y <= b.pMax.y &&
            p.z >= b.pMin.z && p.z <= b.pMax.z);
}
```

#raw("Inside()") 的 #raw("InsideExclusive()") 变体不认为位于上边界上的点在边界之内。它主要用于整数类型的边界。

```
<<Bounds3 Inline Functions>>+=
template <typename T>
bool InsideExclusive(Point3<T> p, const Bounds3<T> &b) {
    return (p.x >= b.pMin.x && p.x < b.pMax.x &&
            p.y >= b.pMin.y && p.y < b.pMax.y &&
            p.z >= b.pMin.z && p.z < b.pMax.z);
}
```

#raw("DistanceSquared()") 返回点到包围盒的距离平方；如果该点位于包围盒内，则返回零。图 3.11 展示了该计算的几何情形。在每个维度上计算点到包围盒的距离后，将各个一维距离的平方相加，即可得到距离平方。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f11.svg", width: 147.0pt)
  ],
  caption: [图 3.11：计算点到轴对齐包围盒的距离平方。我们首先在每个维度上求点到包围盒的距离。这里，左上方用空心圆表示的点位于包围盒的左上方，因此它的 $x$ 和 $y$ 距离分别为 #raw("pMin.x - p.x") 和 #raw("pMin.y - p.y")。另一个用空心圆表示的点位于包围盒右侧，但在 $y$ 维度上与包围盒的范围重叠，因此它的相应距离为 #raw("p.x - pMax.x") 和零。#raw("Bounds3::DistanceSquared()") 中的逻辑通过在每个维度上取零、到最小点的距离和到最大点的距离三者中的最大值来计算这些距离。],
  numbering: none,
  gap: 8pt,
)

```
<<Bounds3 Inline Functions>>+=
template <typename T, typename U>
auto DistanceSquared(Point3<T> p, const Bounds3<U> &b) {
    using TDist = decltype(T{} - U{});
    TDist dx = std::max<TDist>({0, b.pMin.x - p.x, p.x - b.pMax.x});
    TDist dy = std::max<TDist>({0, b.pMin.y - p.y, p.y - b.pMax.y});
    TDist dz = std::max<TDist>({0, b.pMin.z - p.z, p.z - b.pMax.z});
    return Sqr(dx) + Sqr(dy) + Sqr(dz);
}
```

计算点到包围盒的距离很容易，不过需要通过一些间接手段，才能使用 #raw("TupleLength") 确定正确的返回类型。

```
<<Bounds3 Inline Functions>>+=
template <typename T, typename U>
auto Distance(Point3<T> p, const Bounds3<U> &b) {
    auto dist2 = DistanceSquared(p, b);
    using TDist = typename TupleLength<decltype(dist2)>::type;
    return std::sqrt(TDist(dist2));
}
```

#raw("Expand()") 函数会在所有维度上按一个常量因子扩展包围盒。

```
<<Bounds3 Inline Functions>>+=
template <typename T, typename U>
Bounds3<T> Expand(const Bounds3<T> &b, U delta) {
    Bounds3<T> ret;
    ret.pMin = b.pMin - Vector3<T>(delta, delta, delta);
    ret.pMax = b.pMax + Vector3<T>(delta, delta, delta);
    return ret;
}
```

#raw("Diagonal()") 返回沿包围盒对角线、从最小点指向最大点的向量。

```
<<Bounds3 Public Methods>>+=
Vector3<T> Diagonal() const { return pMax - pMin; }
```

计算包围盒六个面的表面积以及其内部体积的方法也很有用。（这里是 #raw("Bounds2") 与 #raw("Bounds3") 出现差异的地方：这些方法在 #raw("Bounds2") 中不可用，不过它确实有一个 #raw("Area()") 方法。）

```
<<Bounds3 Public Methods>>+=
T SurfaceArea() const {
    Vector3<T> d = Diagonal();
    return 2 * (d.x * d.y + d.x * d.z + d.y * d.z);
}
```

```
<<Bounds3 Public Methods>>+=
T Volume() const {
    Vector3<T> d = Diagonal();
    return d.x * d.y * d.z;
}
```

#raw("Bounds3::MaxDimension()") 方法返回三个轴中最长的那个轴的索引。例如，在构建某些光线求交加速结构时，这有助于决定沿哪个轴进行细分。

```
<<Bounds3 Public Methods>>+=
int MaxDimension() const {
    Vector3<T> d = Diagonal();
    if (d.x > d.y && d.x > d.z) return 0;
    else if (d.y > d.z)         return 1;
    else                        return 2;
}
```

#raw("Lerp()") 根据每个维度上给定的量，在包围盒的各角点之间进行线性插值。

```
<<Bounds3 Public Methods>>+=
Point3f Lerp(Point3f t) const {
    return Point3f(pbrt::Lerp(t.x, pMin.x, pMax.x),
                   pbrt::Lerp(t.y, pMin.y, pMax.y),
                   pbrt::Lerp(t.z, pMin.z, pMax.z));
}
```

#raw("Offset()") 实际上是 #raw("Lerp()") 的逆运算。它返回点相对于包围盒各角点的连续位置：位于最小角点处的点偏移量为 $(0 , 0 , 0)$，位于最大角点处的点偏移量为 $(1 , 1 , 1)$，其他位置依此类推。

```
<<Bounds3 Public Methods>>+=
Vector3f Offset(Point3f p) const {
    Vector3f o = p - pMin;
    if (pMax.x > pMin.x) o.x /= pMax.x - pMin.x;
    if (pMax.y > pMin.y) o.y /= pMax.y - pMin.y;
    if (pMax.z > pMin.z) o.z /= pMax.z - pMin.z;
    return o;
}
```

#raw("Bounds3") 还提供了一个方法，用于返回包围该包围盒的球体的球心和半径。一般来说，与直接包围 #raw("Bounds3") 原始内容的球体相比，这样得到的球体可能宽松得多；不过，对于某些几何运算，使用球体比使用包围盒更方便，因此这种较差的拟合效果可能是可以接受的折中。

```
<<Bounds3 Public Methods>>+=
void BoundingSphere(Point3<T> *center, Float *radius) const {
    *center = (pMin + pMax) / 2;
    *radius = Inside(*center, *this) ? Distance(*center, pMax) : 0;
}
```

一些简单直接的方法用于检测空包围盒和退化包围盒。请注意，“空”表示包围盒的体积为零，但并不一定意味着其表面积也为零。

```
<<Bounds3 Public Methods>>+=
bool IsEmpty() const {
    return pMin.x >= pMax.x || pMin.y >= pMax.y || pMin.z >= pMax.z;
}
bool IsDegenerate() const {
    return pMin.x > pMax.x || pMin.y > pMax.y || pMin.z > pMax.z;
}
```

最后，对于整数边界，有一个迭代器类满足 C++ 前向迭代器的要求（即它只能向前移动）。相关细节略显繁琐，而且没有太大趣味，因此书中没有给出代码。有了这个定义，就可以使用基于范围的 #raw("for") 循环来遍历包围盒中的整数坐标：

```
Bounds2i b = ...;
for (Point2i p : b) {
   //  …
}
```

按照这里的实现，迭代会一直进行到各维度的最大范围，但不会访问与该最大范围相等的点。

== 3.8 球面几何

单位球面上的几何在渲染中也经常很有用。三维单位方向向量可以等价地表示为单位球面上的点，而一组方向则可以表示为单位球面上的区域。诸如包围一组方向之类的常用操作，通常可以简洁地表达为单位球面上的边界。因此，本节将介绍球面几何的一些实用原理，以及相关的类和函数。

=== 3.8.1 立体角

在二维中，#emph[平面角]是某个物体相对于某个位置所张成的总角度（图 3.12）。考虑以点 $upright(p)$ 为圆心的单位圆；如果将阴影物体投影到该圆上，圆的某段长度 $s$ 会被其投影覆盖。$s$ 的弧长（与角 $theta$ 相同）就是该物体所张成的角。平面角以#emph[弧度]为单位，整个单位圆对应 $2 pi$ 弧度。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f12.svg", width: 156.5pt)
  ],
  caption: [图 3.12：平面角。从点 $upright(p)$ 观察物体时，该物体的平面角等于它相对于 $upright(p)$ 所张成的角，或者等价地，等于单位球面上弧 $s$ 的长度。],
  numbering: none,
  gap: 8pt,
)

立体角将二维单位圆的概念扩展到了三维单位球（图 3.13）。总面积 $s$ 就是该物体所张的立体角。立体角以#emph[球面度]（sr）为单位。整个球面所张的立体角为 $4 pi upright("sr")$，半球所张的立体角为 $2 pi upright("sr")$。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f13.svg", width: 240.6pt)
  ],
  caption: [图 3.13：立体角。三维物体所张的立体角 $s$ 可通过将该物体投影到单位球面上，并测量其投影面积来计算。],
  numbering: none,
  gap: 8pt,
)

立体角提供了一种在单位球面上（因而也就是在单位方向集合上）测量面积的方法，从而也为球面函数的积分提供了度量基础；#emph[微分立体角] $upright(d) omega$ 对应于单位球面上的微分面积度量。

=== 3.8.2 球面多边形

有时，考虑从某一点指向多边形表面的一组方向会很有用。（例如，在计算发光多边形到达某点的光照时，这样做就很有用。）如果将一个规则平面多边形投影到单位球面上，它就会形成一个#emph[球面多边形]。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f14.svg", width: 249.6pt)
  ],
  caption: [图 3.14：球面多边形对应于多边形在单位球面上的投影。它的顶点对应于指向原多边形各顶点的单位向量，而它的边则由球面与经过球心及该多边形两个顶点的平面的交线定义。],
  numbering: none,
  gap: 8pt,
)

球面多边形的顶点可以通过对从球心指向原多边形相应顶点的向量进行归一化来求得。球面多边形的每条边都由单位球面与经过球心及该多边形相应两个顶点的平面的交线给出。其结果是球面上的一段#emph[大圆]，也是球面上连接这两个顶点的最短路径（图 3.14）。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f15.svg", width: 249.8pt)
  ],
  caption: [图 3.15：球面三角形。每个顶点的角都用与该顶点字母对应的希腊字母标注。],
  numbering: none,
  gap: 8pt,
)

每个顶点处的角由相交于该顶点的两条边所对应的两个平面之间的夹角给出（图 3.15）。（两个平面之间的夹角称为它们的#emph[二面角]。）我们将用与各顶点标号对应的希腊字母来标记该顶点处的角（顶点 $bold(a)$ 对应 $alpha$，依此类推）。与平面三角形不同，球面三角形的三个内角之和并不等于 $pi$ 弧度；它们的和是 $pi + A$，其中 $A$ 是该球面三角形的面积。已知角 $alpha$、$beta$ 和 $gamma$ 后，可以利用#emph[吉拉德定理]计算球面三角形的面积。该定理指出，单位球面上三角形的表面积 $A$ 由其“角盈”给出

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ A = alpha + beta + gamma - pi . $, text(size: 8.5pt)[( 3.5 )])

直接实现式（3.5）需要多次调用计算代价高昂的反三角函数，而且由于浮点相消，其计算结果容易产生误差。更高效且更精确的方法是应用以下关系式

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ tan (frac(1, 2) A) = frac(bold(a) ⋅ (bold(b) × bold(c)), 1 + (bold(a) ⋅ bold(b)) + (bold(a) ⋅ bold(c)) + (bold(b) ⋅ bold(c))) , $, text(size: 8.5pt)[( 3.6 )])

该关系式可以利用球面三角恒等式由式（3.5）推导出来。#raw("SphericalTriangleArea()") 采用了这种方法，它接收单位球面上对应于球面三角形三个顶点的三个向量。

```
<<Spherical Geometry Inline Functions>>=
Float SphericalTriangleArea(Vector3f a, Vector3f b, Vector3f c) {
    return std::abs(2 * std::atan2(Dot(a, Cross(b, c)),
                                   1 + Dot(a, b) + Dot(a, c) + Dot(b, c)));
}
```

投影到单位球面上的四边形的面积由 $alpha + beta + gamma + delta - 2 pi$ 给出，其中 $alpha$、$beta$、$gamma$ 和 $delta$ 是它的四个内角。该值由 #raw("SphericalQuadArea()") 计算，它接收单位球面上的各顶点位置。它的实现与 #raw("SphericalTriangleArea()") 非常相似，因此这里不再给出。

```
<<Spherical Geometry Inline Functions>>+=
Float SphericalQuadArea(Vector3f a, Vector3f b, Vector3f c, Vector3f d);
```

=== 3.8.3 球面参数化

单位球面上一点的三维笛卡尔坐标并不总是表示方向的最方便方式。例如，如果要在单位球面上对函数进行制表，那么利用球面是二维曲面这一事实的二维参数化会更可取。

二维平面与球面之间有多种映射方式。自制图学诞生以来，设计能够满足各种目标的此类映射一直是其重要组成部分。可以证明，从平面到球面的任何映射都会引入某种形式的畸变；因此，任务是选择最符合特定应用需求的映射。#raw("pbrt") 因此使用了三种不同的球面参数化，它们各有优缺点。

==== 球坐标

球坐标 $(theta , phi.alt)$ 是一种广为人知的球面参数化方式。对于半径为 $r$ 的一般球面，球坐标与笛卡尔坐标之间的关系为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, x, = r sin theta cos phi.alt; y, = r sin theta sin phi.alt; z, = r cos theta .) $, text(size: 8.5pt)[( 3.7 )])

（见图 3.16。）

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f16.svg", width: 249.8pt)
  ],
  caption: [图 3.16：如果同时给定 $x$、$y$ 和 $z$ 这三个基向量，就可以用球坐标 $(theta , phi.alt)$ 表示方向向量。球坐标角度公式使这两种表示形式之间的转换变得很容易。],
  numbering: none,
  gap: 8pt,
)

为方便起见，我们将定义一个 #raw("SphericalDirection()") 函数，直接应用这些公式，将一对 $theta$ 和 $phi.alt$ 转换为单位 $(x , y , z)$ 向量。注意，该函数接收的是 $theta$ 的正弦和余弦，而不是 $theta$ 本身。这是因为调用者通常已经拥有 $theta$ 的正弦和余弦。不过对于 $phi.alt$，通常并非如此，因此 $phi.alt$ 会按原值传入。

```
<<Spherical Geometry Inline Functions>>+=
Vector3f SphericalDirection(Float sinTheta, Float cosTheta, Float phi) {
    return Vector3f(Clamp(sinTheta, -1, 1) * std::cos(phi),
                    Clamp(sinTheta, -1, 1) * std::sin(phi),
                    Clamp(cosTheta, -1, 1));
}
```

将方向 $(x , y , z)$ 转换为球坐标可由下式求得

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, theta, = arccos z; phi.alt, = arctan frac(y, x) .) $, text(size: 8.5pt)[( 3.8 )])

相关函数如下。注意，#raw("SphericalTheta()") 假定向量 #raw("v") 在传入前已经归一化；如果由于浮点舍入误差导致 $abs(mono("v") mono(.) mono("z"))$ 略大于 1，则使用 #raw("SafeACos()") 代替 #raw("std::acos()") 可以避免错误。

```
<<Spherical Geometry Inline Functions>>+=
Float SphericalTheta(Vector3f v) { return SafeACos(v.z); }
```

#raw("SphericalPhi()") 返回的角位于 $[0 , 2 pi]$ 内，因此有时需要调整 #raw("std::atan2()") 返回的值。

```
<<Spherical Geometry Inline Functions>>+=
Float SphericalPhi(Vector3f v) {
    Float p = std::atan2(v.y, v.x);
    return (p < 0) ? (p + 2 * Pi) : p;
}
```

对于给定的方向向量 $omega$，可以很容易地计算出诸如角 $theta$ 的余弦这样的量：

#align(center)[$ cos theta = ((0 , 0 , 1) ⋅ omega) = omega_(z) . $]

相比之下，若要得到 $omega$ 的 $theta$ 值，先调用计算代价高昂的反三角函数求出 $theta$，再调用另一个代价高昂的函数求其余弦，计算量就要大得多。下面的函数用于计算这个余弦以及几种常用的变体。

```
<<Spherical Geometry Inline Functions>>+=
Float CosTheta(Vector3f w) { return w.z; }
Float Cos2Theta(Vector3f w) { return Sqr(w.z); }
Float AbsCosTheta(Vector3f w) { return std::abs(w.z); }
```

$sin^(2) theta$ 的值可以利用三角恒等式 $sin^(2) theta + cos^(2) theta = 1$ 高效地计算出来，不过我们需要小心处理一种罕见情况：#raw("1 - Cos2Theta(w)") 可能由于浮点舍入误差而小于零，此时应避免返回负值。

```
<<Spherical Geometry Inline Functions>>+=
Float Sin2Theta(Vector3f w) { return std::max<Float>(0, 1 - Cos2Theta(w)); }
Float SinTheta(Vector3f w) { return std::sqrt(Sin2Theta(w)); }
```

角 $theta$ 的正切可以通过恒等式 $tan theta = sin theta / cos theta$ 计算。

```
<<Spherical Geometry Inline Functions>>+=
Float TanTheta(Vector3f w) { return SinTheta(w) / CosTheta(w); }
Float Tan2Theta(Vector3f w) { return Sin2Theta(w) / Cos2Theta(w); }
```

角 $phi.alt$ 的正弦和余弦也可以由 $(x , y , z)$ 坐标轻松求得，而无须使用反三角函数（图 3.17）。在 $z = 0$ 平面内，向量 $omega$ 的坐标为 $(x , y)$，它们分别由 $r cos phi.alt$ 和 $r sin phi.alt$ 给出。半径 $r$ 为 $sin theta$，因此

#align(center)[$ mat(delim: #none, align: #left, cos phi.alt, = frac(x, r) = frac(x, sin theta); sin phi.alt, = frac(y, r) = frac(y, sin theta) .) $]

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f17.svg", width: 249.8pt)
  ],
  caption: [图 3.17：$sin phi.alt$ 和 $cos phi.alt$ 的值可以使用圆坐标方程 $x = r cos phi.alt$ 和 $y = r sin phi.alt$ 计算，其中虚线的长度 $r$ 等于 $sin theta$。],
  numbering: none,
  gap: 8pt,
)

```
<<Spherical Geometry Inline Functions>>+=
Float CosPhi(Vector3f w) {
    Float sinTheta = SinTheta(w);
    return (sinTheta == 0) ? 1 : Clamp(w.x / sinTheta, -1, 1);
}
Float SinPhi(Vector3f w) {
    Float sinTheta = SinTheta(w);
    return (sinTheta == 0) ? 0 : Clamp(w.y / sinTheta, -1, 1);
}
```

最后，两个向量的 $phi.alt$ 值之间的夹角 $upright(Delta) phi.alt$ 的余弦，可以通过将它们的 $z$ 坐标置零，得到位于 $z = 0$ 平面内的二维向量，再对它们进行归一化来求得。这两个向量的点积就是它们之间夹角的余弦。下面的实现为提高效率稍微调整了各项的排列，从而只需执行一次平方根运算。

```
<<Spherical Geometry Inline Functions>>+=
Float CosDPhi(Vector3f wa, Vector3f wb) {
    Float waxy = Sqr(wa.x) + Sqr(wa.y), wbxy = Sqr(wb.x) + Sqr(wb.y);
    if (waxy == 0 || wbxy == 0) return 1;
    return Clamp((wa.x * wb.x + wa.y * wb.y) / std::sqrt(waxy * wbxy),
                 -1, 1);
}
```

用球坐标对球面进行参数化，对应于球面的#emph[等距柱状]映射。由于球面两极处存在显著畸变，这种参数化并不特别适合表示球面上的规则采样数据。

==== 八面体编码

虽然 #raw("Vector3f") 是一种便于使用单位向量进行计算的表示方式，但它的存储效率并不高：它不仅占用 12 字节内存（假设每个 #raw("Float") 占 4 字节），而且能够表示任意长度的三维方向向量。然而，归一化向量只是所有可能的 #raw("Vector3f") 中很小的一个子集，这意味着这 12 字节的存储空间并未得到充分利用。当需要在内存中存储大量归一化向量时，采用一种空间效率更高的表示方式是值得考虑的。

球坐标可以用于这项任务。这样做能将所需的存储空间减少到两个 #raw("Float")，但缺点是，与 #raw("Vector3") 相互转换时需要使用开销相对较高的三角函数和反三角函数。此外，球坐标在两极附近精度较高，而在赤道附近精度较低；更理想的做法是在所有单位向量上均匀分配精度。（由于浮点数的表示方式，#raw("Vector3f") 在单位球面不同区域所提供的精度同样不均匀。）

#raw("OctahedralVector") 为单位向量提供了一种紧凑的表示方式，其精度分布均匀，并且编码和解码例程都很高效。我们的实现仅为每个单位向量使用 4 字节内存；这 4 个字节的所有可能取值都对应于一个有效的单位向量。这种表示不适合直接用于计算，但很容易与 #raw("Vector3f") 相互转换，因此很适合在内存中存储归一化向量。

```
<<OctahedralVector Definition>>=
class OctahedralVector {
  public:
    <<OctahedralVector Public Methods>>
  private:
    <<OctahedralVector Private Methods>>
    <<OctahedralVector Private Members>>
};
```

顾名思义，这种单位向量表示基于图 3.18 所示的单位球面八面体映射。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f18.svg", width: 334.9pt)
  ],
  caption: [图 3.18：理解 #raw("OctahedralVector") 对单位球面的参数化，可以先考虑 (a) 一个内接于球面的八面体。随后，通过 (b) 将上半部的四棱锥展平到 $z = 0$ 平面，以及 (c) 展开下半部并将其三角形投影到同一平面，定义其二维参数化。(d) 最终结果支持一种简单的 $[-1 , 1]^(2)$ 参数化。（本图参照 Meyer 等人（2010）的图 2。）],
  numbering: none,
  gap: 8pt,
)

将单位向量转换为这种表示形式的算法出奇地简单。第一步是将该向量投影到三维八面体的各个面上；这可以通过将向量的各个分量除以该向量的 L1 范数 $abs(bold(v)_(x)) + abs(bold(v)_(y)) + abs(bold(v)_(z))$ 来完成。对于上半球中的点（即满足 $bold(v)_(z) ≥ 0$ 的点），向下投影到 $z = 0$ 平面只需直接取其 $x$ 和 $y$ 分量。

```
<<OctahedralVector Public Methods>>=
OctahedralVector(Vector3f v) {
    v /= std::abs(v.x) + std::abs(v.y) + std::abs(v.z);
    if (v.z >= 0) {
        x = Encode(v.x);
        y = Encode(v.y);
    } else {
        <<Encode octahedral vector with
z less-than 0










>>
    }
}
```

对于下半球中的方向，重新投影到 $[-1 , 1]^(2)$ 中适当点的过程略为复杂，不过稍加处理便可以在不使用任何条件控制流的情况下表达出来。（这里还有一段值得理解的简洁代码；不妨将其与基于 #raw("if") 语句、分别处理四个三角形展开的代码进行比较。）

```
<<Encode octahedral vector with z less-than 0 >>=
x = Encode((1 - std::abs(v.y)) * Sign(v.x));
y = Encode((1 - std::abs(v.x)) * Sign(v.y));
```

辅助函数 #raw("OctahedralVector::Sign()") 使用标准数学库函数 #raw("std::copysign()")，根据 #raw("v") 的符号返回 $± 1$（正零和负零按普通数字处理）。

```
<<OctahedralVector Private Methods>>=
static Float Sign(Float v) { return std::copysign(1.f, v); }
```

随后，图 3.18(d) 中的二维参数化对每个坐标使用一个 16 位值，以 $2^(16)$ 个步长量化范围 $[-1 , 1]$。

```
<<OctahedralVector Private Members>>=
uint16_t x, y;
```

#raw("Encode()") 将 $[-1 , 1]$ 中的值编码为整数表示。

```
<<OctahedralVector Private Methods>>+=
static uint16_t Encode(Float f) {
    return pstd::round(Clamp((f + 1) / 2, 0, 1) * 65535.f);
}
```

映射回 #raw("Vector3f") 的过程按相反顺序执行相同的步骤。对于上半球中的方向，可以很容易地求得八面体面上的 $z$ 值。对该向量进行归一化，便得到对应的单位向量。

```
<<OctahedralVector Public Methods>>+=
explicit operator Vector3f() const {
    Vector3f v;
    v.x = -1 + 2 * (x / 65535.f);
    v.y = -1 + 2 * (y / 65535.f);
    v.z = 1 - (std::abs(v.x) + std::abs(v.y));
    <<Reparameterize directions in the
z less-than 0










 portion of the octahedron>>
    return Normalize(v);
}
```

对于下半球中的方向，必须先执行 \<\<使用 $z < 0$ 编码八面体向量\>\> 代码片段中所实现映射的逆映射，然后再对方向进行归一化。

```
<<Reparameterize directions in the z less-than 0 portion of the octahedron>>=
if (v.z < 0) {
    Float xo = v.x;
    v.x = (1 - std::abs(v.y)) * Sign(xo);
    v.y = (1 - std::abs(xo)) * Sign(v.y);
}
```

==== 等面积映射

#raw("pbrt") 中使用的第三种球面参数化经过精心设计，能够保持面积：球面上的任意面积都会映射为参数域中成比例的面积。这种表示适合为球面上的函数建立查找表，因为它连续、畸变相对较小，而且所存储的所有值都表示相同的立体角。它将 #raw("OctahedralVector") 类所使用的八面体映射与 A.5.1 节中方形到圆盘映射的一种变体结合起来，后者以保持面积的方式将单位正方形映射到半球。该映射将单位正方形划分为四个扇区，每个扇区映射到半球的一个扇区（见图 3.19）。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f19.svg", width: 249.8pt)
  ],
  caption: [图 3.19：均匀半球映射首先 (a) 将单位正方形变换为单位圆盘，使正方形中四个带阴影的扇区映射到圆盘中对应的带阴影扇区。随后 (b) 以保持相对面积的方式将圆盘上的点映射到半球。],
  numbering: none,
  gap: 8pt,
)

给定 $(u , v) ∈ [-1 , 1]^(2)$；然后，在满足 $u ≥ 0$ 和 $u - abs(v) ≥ 0$ 的第一个扇区中，按如下方式定义单位圆盘上一点的极坐标

#align(center)[$ mat(delim: #none, align: #left, r, = u; phi.alt, = frac(pi, 4) frac(v, u)) $]

由此得到一个带有 $phi.alt ∈ [-pi / 4 , pi / 4]$ 的保面积映射。其他三个扇区也可以找到类似的映射。

给定 $(r , phi.alt)$)，正半球上的对应点随后由下式给出

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, x, = (cos phi.alt) r sqrt(2 - r^(2)); y, = (sin phi.alt) r sqrt(2 - r^(2)); z, = 1 - r^(2) .) $, text(size: 8.5pt)[( 3.9 )])

这种映射同样保持面积。

可以使用与 #raw("OctahedralVector") 相同的八面体映射将这种映射扩展到整个球面。整个过程包含三个步骤：

+ 首先，对方向应用八面体映射，得到点 $(u , v) ∈ [-1 , 1]^(2)$。

+ 对于上半球中的方向，将同心半球映射，即式 (3.9)，应用于八面体映射的内部正方形。这样做需要考虑这样一个事实：该正方形相对于半球映射所预期的正方形旋转了 $45^(°)$。

+ 对于下半球中的方向，在应用半球映射之前，先沿其所在象限的对角线进行镜像。随后将所得方向向量的 $z$ 分量取反。



下面这种实现方式特意采用了#emph[无分支]设计：无论输入值是什么，函数中都只有一条控制流路径。在可能的情况下，这一特性通常有利于提升性能，在 GPU 上尤其如此；不过我们注意到，这个函数通常只占 #raw("pbrt") 执行时间的一小部分，因此该特性不会影响系统的整体性能。

```
<<Square–Sphere Mapping Function Definitions>>=
Vector3f EqualAreaSquareToSphere(Point2f p) {
    <<Transform p to
left-bracket negative 1 comma 1 right-bracket squared



















 and compute absolute values>>
    <<Compute radius r as signed distance from diagonal>>
    <<Compute angle
phi






 for square to sphere mapping>>
    <<Find
z






 coordinate for spherical direction>>
    <<Compute
cosine phi












 and
sine phi












 for original quadrant and return vector>>
}
```

将 $[0 , 1]^(2)$ 中的原始点 #raw("p") 变换为 $(u , v) ∈ [-1 , 1]^(2)$ 后，该实现还会计算这些坐标的绝对值 $u' = abs(u)$ 和 $v' = abs(v)$。这样会将含有一个或两个负坐标值的三个象限重新映射到正象限，并翻转每个象限，使其上半球映射到 $u' + v' < 1$，而这对应于原始正象限中的上半球。（每个下半球也会映射到 $u' + v' > 1$ 区域，对应于原始的负象限。）

```
<<Transform p to left-bracket negative 1 comma 1 right-bracket squared and compute absolute values>>=
Float u = 2 * p.x - 1, v = 2 * p.y - 1;
Float up = std::abs(u), vp = std::abs(v);
```

该函数的大部分实现都在正象限中使用 $(u' , v')$ 进行操作。它的下一步是计算映射到圆盘的半径 $r$，方法是计算到 $u + v = 1$ 对角线的带符号距离，该对角线将上半球和下半球分开，其中下半球的带符号距离为负（图 3.20）。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f20.svg", width: 84.6pt)
  ],
  caption: [图 3.20：正方形到圆盘映射的半径 $r$ 的计算。图中计算了到 $u' + v' = 1$ 直线的带符号距离。1 减去其绝对值便得到一个介于 0 和 1 之间的半径。],
  numbering: none,
  gap: 8pt,
)

```
<<Compute radius r as signed distance from diagonal>>=
Float signedDistance = 1 - (up + vp);
Float d = std::abs(signedDistance);
Float r = 1 - d;
```

$phi.alt$ 的计算通过附加一个 $pi / 4$ 项来考虑 $45^(°)$ 的旋转。

```
<<Compute angle phi for square to sphere mapping>>=
Float phi = (r == 0 ? 1 : (vp - up) / r + 1) * Pi / 4;
```

前面计算得到的带符号距离的符号表明 $(u' , v')$ 点是否位于下半球；返回的 $z$ 坐标取其符号。

```
<<Find z coordinate for spherical direction>>=
Float z = pstd::copysign(1 - Sqr(r), signedDistance);
```

在正象限中计算出 $cos phi.alt$ 和 $sin phi.alt$ 之后，还需要将这些值重新映射为与原始点 $(u , v)$ 实际所在象限对应的正确值。将 $u$ 的符号与计算得到的 $cos phi.alt$ 值关联、将 $v$ 的符号与 $sin phi.alt$ 关联即可完成这一操作，而这可以再次借助 #raw("copysign()") 来实现。

```
<<Compute cosine phi and sine phi for original quadrant and return vector>>=
Float cosPhi = pstd::copysign(std::cos(phi), u);
Float sinPhi = pstd::copysign(std::sin(phi), v);
return Vector3f(cosPhi * r * SafeSqrt(2 - Sqr(r)),
                sinPhi * r * SafeSqrt(2 - Sqr(r)), z);
```

逆映射由 #raw("EqualAreaSphereToSquare()") 函数执行，它实际上是以相反的顺序执行相同的操作，因此此处不再列出。另一个有用但同样未列出的函数是 #raw("WrapEqualAreaSquare()")，它处理位于 $[0 , 1]^(2)$ 之外的点 #raw("p") 的边界情况（例如在使用图像纹理查找进行双线性插值时可能出现），并将它们回绕到可以传给 #raw("EqualAreaSquareToSphere()") 的有效坐标。

=== 3.8.4 方向包围

除了对空间区域进行包围之外，有时对一组方向进行包围也很有用。例如，如果某个光源只向某些方向发射光照而不向其他方向发射，那么这一信息可用于在光照计算中剔除该光源，使其不参与对它肯定无法照亮的点的计算。#raw("pbrt") 提供了用于此类用途的 #raw("DirectionCone") 类；它表示一个圆锥，由一个中心方向和一个角度扩展范围来参数化（见图 3.21）。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f21.svg", width: 249.8pt)
  ],
  caption: [图 3.21：用圆锥包围一组方向。一组方向（此处显示为球面上的阴影区域）可以用一个圆锥来包围，该圆锥由中心方向向量 $bold(v)$ 和扩展角 $theta$ 描述，且扩展角的设置使得该组中的所有方向都位于圆锥内部。],
  numbering: none,
  gap: 8pt,
)

```
<<DirectionCone Definition>>=
class DirectionCone {
  public:
    <<DirectionCone Public Methods>>
    <<DirectionCone Public Members>>
};
```

#raw("DirectionCone") 提供了多种构造函数，其中一个接受圆锥的中心轴和扩展角的余弦值，另一个则包围单个方向。无论是构造函数的参数还是类中存储的圆锥表示，使用的都是扩展角的余弦值而非角度本身。这样做使得后续的一些操作可以用 #raw("DirectionCone") 通过高效的点积来完成，而不必使用开销更大的三角函数。

```
<<DirectionCone Public Methods>>=
DirectionCone() = default;
DirectionCone(Vector3f w, Float cosTheta)
    : w(Normalize(w)), cosTheta(cosTheta) {}
explicit DirectionCone(Vector3f w) : DirectionCone(w, 1) {}
```

默认的 #raw("DirectionCone") 为空；#raw("cosTheta") 取无穷大这一无效值即表示这种情况。

```
<<DirectionCone Public Members>>=
Vector3f w;
Float cosTheta = Infinity;
```

一个便捷方法用于报告该圆锥是否为空。

```
<<DirectionCone Public Methods>>+=
bool IsEmpty() const { return cosTheta == Infinity; }
```

另一个便捷方法提供对所有方向的包围。

```
<<DirectionCone Public Methods>>+=
static DirectionCone EntireSphere() {
    return DirectionCone(Vector3f(0, 0, 1), -1);
}
```

给定一个 #raw("DirectionCone")，很容易检查某个给定的方向向量是否在其包围范围内：该方向与圆锥中心方向之间夹角的余弦值必须大于圆锥扩展角的余弦值。（注意，角度越小，余弦值必须越大。）

```
<<DirectionCone Inline Functions>>=
bool Inside(const DirectionCone &d, Vector3f w) {
    return !d.IsEmpty() && Dot(d.w, Normalize(w)) >= d.cosTheta;
}
```

#raw("BoundSubtendedDirections()") 返回一个 #raw("DirectionCone")，它包围给定包围盒相对于点 #raw("p") 所张成的方向。

```
<<DirectionCone Inline Functions>>+=
DirectionCone BoundSubtendedDirections(const Bounds3f &b, Point3f p) {
    <<Compute bounding sphere for b and check if p is inside>>
    <<Compute and return DirectionCone for bounding sphere>>
}
```

首先为包围范围 #raw("b") 求出一个包围球。如果给定点 #raw("p") 位于球内，则返回对所有方向的包围。注意，点 #raw("p") 可能位于球内但在 #raw("b") 之外，此时返回的包围会过于保守。本章末尾的习题将进一步讨论这一问题。

```
<<Compute bounding sphere for b and check if p is inside>>=
Float radius;
Point3f pCenter;
b.BoundingSphere(&pCenter, &radius);
if (DistanceSquared(p, pCenter) < Sqr(radius))
    return DirectionCone::EntireSphere();
```

否则，包围范围的中心轴由从 #raw("p") 指向球心的向量给出，而扩展角的余弦值则可以通过基础三角学轻松求得（见图 3.22）。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f22.svg", width: 252.6pt)
  ],
  caption: [图 3.22：求包围球从点 $upright(p)$ 处所张成的角度。给定一个包围球和位于球外的参考点 $upright(p)$，可以先计算 $sin theta$——即用球的半径 $r$ 除以 $upright(p)$ 与球心之间的距离 $d$——然后利用恒等式 $sin^(2) theta + cos^(2) theta = 1$ 求出角 $theta$ 的余弦值。],
  numbering: none,
  gap: 8pt,
)

```
<<Compute and return DirectionCone for bounding sphere>>=
Vector3f w = Normalize(pCenter - p);
Float sin2ThetaMax = Sqr(radius) / DistanceSquared(pCenter, p);
Float cosThetaMax = SafeSqrt(1 - sin2ThetaMax);
return DirectionCone(w, cosThetaMax);
```

最后，我们会发现能够对两个 #raw("DirectionCone") 求并集、得到一个同时包围二者的 #raw("DirectionCone") 会很有用。

```
<<DirectionCone Function Definitions>>=
DirectionCone Union(const DirectionCone &a, const DirectionCone &b) {
    <<Handle the cases where one or both cones are empty>>
    <<Handle the cases where one cone is inside the other>>
    <<Compute the spread angle of the merged cone,
theta Subscript o








>>
    <<Find the merged cone’s axis and return cone union>>
}
```

如果其中一个圆锥为空，则可以立即返回另一个。

```
<<Handle the cases where one or both cones are empty>>=
if (a.IsEmpty()) return b;
if (b.IsEmpty()) return a;
```

否则，实现中会计算一些有用的角度，包括每个圆锥实际的扩展角，以及它们两个中心方向向量之间的夹角。这些值提供了足够的信息来判断一个圆锥是否完全被另一个包围（见图 3.23）。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f23.svg", width: 145.0pt)
  ],
  caption: [图 3.23：判断一个方向圆锥是否完全位于另一个之内。给定两个方向圆锥 $a$ 和 $b$、它们的扩展角 $theta_(a)$ 和 $theta_(b)$，以及它们两个中心方向向量之间的夹角 $theta_(d)$，我们就能判断一个圆锥是否完全位于另一个之内。此处 $theta_(a) > theta_(d) + theta_(b)$，因此 $b$ 位于 $a$ 之内。],
  numbering: none,
  gap: 8pt,
)

```
<<Handle the cases where one cone is inside the other>>=
Float theta_a = SafeACos(a.cosTheta), theta_b = SafeACos(b.cosTheta);
Float theta_d = AngleBetween(a.w, b.w);
if (std::min(theta_d + theta_b, Pi) <= theta_a)
    return a;
if (std::min(theta_d + theta_a, Pi) <= theta_b)
    return b;
```

否则就需要计算一个新的圆锥来同时包围二者。如图 3.24 所示，$theta_(a)$、$theta_(d)$ 和 $theta_(b)$ 之和给出了新圆锥必须覆盖的完整角度；其一半即为新圆锥的扩展角。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f24.svg", width: 144.8pt)
  ],
  caption: [图 3.24：计算包围另外两个圆锥的方向圆锥的扩展角。若 $theta_(d)$ 是两个圆锥中心轴之间的夹角，且两个圆锥的扩展角分别为 $theta_(a)$ 和 $theta_(b)$，则该圆锥所包围的总角度为 $theta_(a) + theta_(d) + theta_(b)$，因此其扩展角为该总角度的一半。],
  numbering: none,
  gap: 8pt,
)

```
<<Compute the spread angle of the merged cone, theta Subscript o >>=
Float theta_o = (theta_a + theta_d + theta_b) / 2;
if (theta_o >= Pi)
    return DirectionCone::EntireSphere();
```

新圆锥的方向向量#emph[不应]取两个圆锥方向向量的平均值；使用该向量配合扩展角 $theta_(o)$ 并不一定能包围给定的两个圆锥。若使用该向量，则需要扩展角为 $theta_(d) / 2 + max (2 theta_(a) , 2 theta_(b))$，而它永远不会小于 $theta_(o)$。（值得在纸上勾画几种情形来验证这一点。）

作为替代，我们利用叉积求出与两个圆锥方向向量都垂直的向量，然后绕该轴将 #raw("a.w") 旋转一定角度，使其能够同时包围两个圆锥的角度。（此处用到的 #raw("Rotate()") 函数将在 3.9.7 节中很快介绍。）当 #raw("LengthSquared(wr) == 0") 时，两个向量方向相反，此时返回对整个球面的包围。#footnote[在这种情况下可以得到更紧凑的包围，但这种情况极为罕见，因此我们没有费心去更有效地处理它。]

```
<<Find the merged cone’s axis and return cone union>>=
Float theta_r = theta_o - theta_a;
Vector3f wr = Cross(a.w, b.w);
if (LengthSquared(wr) == 0)
    return DirectionCone::EntireSphere();
Vector3f w = Rotate(Degrees(theta_r), wr)(a.w);
return DirectionCone(w, std::cos(theta_o));
```

== 3.9 变换

一般而言，#emph[变换]（transformation）$bold(T)$ 是从点到点、从向量到向量的映射：

#align(center)[$ upright(p)' = bold(T) (upright(p)) bold(v)' = bold(T) (bold(v)) . $]

变换 $bold(T)$ 可以是任意的过程。不过，本章只考虑所有可能变换中的一个子集。具体而言，这些变换将是

- #emph[线性的：]若 $bold(T)$ 是任意线性变换，$s$ 是任意标量，则 $bold(T) (s bold(v)) = s bold(T) (bold(v))$ 且 $bold(T) (bold(v)_(1) + bold(v)_(2)) = bold(T) (bold(v)_(1)) + bold(T) (bold(v)_(2))$。这两个性质可以极大地简化关于变换的推理。

- #emph[连续的：]粗略地说，$bold(T)$ 将 $upright(p)$ 和 $bold(v)$ 附近的邻域映射到 $upright(p)'$ 和 $bold(v)'$ 附近的邻域。

- #emph[一一对应且可逆：]对于每个 $upright(p)$，$bold(T)$ 都将 $upright(p)$ 映射到唯一的一个 $upright(p)'$。此外，还存在一个逆变换 $bold(T)^(-1)$，可将 $upright(p)'$ 映射回 $upright(p)$。



我们经常需要将相对于某个坐标框架定义的点、向量或法线，转换为相对于另一个坐标框架的坐标值。利用线性代数的基本性质可以证明，$4 × 4$ 矩阵能够表示点或向量从一个坐标框架到另一个坐标框架的线性变换。此外，这样的 $4 × 4$ 矩阵也足以表示同一固定坐标框架内点和向量的所有线性变换，例如空间中的平移或绕某一点的旋转。因此，对矩阵可以有两种不同（且互不相容！）的解释：

- #emph[坐标框架内的变换：]给定一个点，矩阵可以表示如何在同一坐标框架中计算一个#emph[新]点，该点代表原点经过变换后的结果（例如，将原点沿某个方向平移）。

- #emph[从一个坐标框架到另一个坐标框架的变换：]矩阵可以用原坐标框架中的坐标来表示点或向量在新坐标框架中的坐标。



在 #raw("pbrt") 中，变换的大多数用途都是将点从一个坐标框架转换到另一个坐标框架。

一般而言，变换使我们能够在最方便的坐标空间中工作。例如，我们可以编写定义虚拟相机的例程，并假设相机位于原点，沿 $z$ 轴方向观察，$y$ 轴指向上方，$x$ 轴指向右方。这些假设能大大简化相机的实现。为了将相机放置在场景中的任意位置并使其朝向任意方向，我们可以构造一个变换，将场景坐标系中的点映射到相机坐标系中。（关于 #raw("pbrt") 中相机坐标空间的更多信息，见第 5.1.1 节。）

=== 3.9.1 齐次坐标

在由 $(upright(p)_(upright(o)) , bold(v)_(bold(1)) , bold(v)_(bold(2)) , bold(v)_(bold(3)))$ 定义的坐标框架中，具有相同 $(x , y , z)$ 坐标的点 $(upright(p)_(x) , upright(p)_(y) , upright(p)_(z))$ 和向量 $(bold(v)_(x) , bold(v)_(y) , bold(v)_(z))$ 在表示上存在歧义。使用本章开头介绍的点与向量的表示方法，可以将点写成内积 $[s_(1) s_(2) s_(3) 1] [bold(v)_(bold(1)) bold(v)_(bold(2)) bold(v)_(bold(3)) upright(p)_(upright(o))]^(T)$，将向量写成内积 $[s'_(1) s'_(2) s'_(3) 0] [bold(v)_(bold(1)) bold(v)_(bold(2)) bold(v)_(bold(3)) upright(p)_(upright(o))]^(T) .$。这些由三个 $s_(i)$ 值以及一个零或一组成的四维向量，称为点和向量的#emph[齐次]表示。齐次表示的第四个坐标有时称为#emph[权重]。对于点，它的值可以是除零之外的任意标量：齐次点 $[1 , 3 , -2 , 1]$ 和 $[-2 , -6 , 4 , -2]$ 描述的是同一个笛卡尔点 $(1 , 3 , -2)$。将齐次点转换为普通点时，需要用权重去除前三个分量：

#align(center)[$ (x , y , z , w) → (frac(x, w) , frac(y, w) , frac(z, w)) . $]

我们将利用这些事实来说明变换矩阵如何描述一个坐标框架中的点和向量到另一个坐标框架的映射。考虑一个描述从一个坐标系到另一个坐标系的变换的矩阵 $bold(M)$：

#align(center)[$ bold(M) = mat(delim: "(", m_(0 , 0), m_(0 , 1), m_(0 , 2), m_(0 , 3); m_(1 , 0), m_(1 , 1), m_(1 , 2), m_(1 , 3); m_(2 , 0), m_(2 , 1), m_(2 , 2), m_(2 , 3); m_(3 , 0), m_(3 , 1), m_(3 , 2), m_(3 , 3)) . $]

（本书将矩阵元素的下标从零开始定义，以便公式与源代码能够更直接地对应。）那么，如果将 $bold(M)$ 所表示的变换应用于 $x$ 轴向量 $(1 , 0 , 0)$，则有

#align(center)[$ bold(M) bold(x) = bold(M) [1 0 0 0]^(T) = [m_(0 , 0) m_(1 , 0) m_(2 , 0) m_(3 , 0)]^(T) . $]

因此，直接查看矩阵的各列，就能知道当前坐标系的基向量和原点如何被该矩阵变换：

#align(center)[$ mat(delim: #none, align: #left, bold(M) bold(y), = [m_(0 , 1) m_(1 , 1) m_(2 , 1) m_(3 , 1)]^(T); bold(M) bold(z), = [m_(0 , 2) m_(1 , 2) m_(2 , 2) m_(3 , 2)]^(T); bold(M) upright(p), = [m_(0 , 3) m_(1 , 3) m_(2 , 3) m_(3 , 3)]^(T) .) $]

一般而言，只要刻画了基如何变换，我们就知道任何以该基表示的点或向量会如何变换。由于坐标系中的点和向量是根据该坐标系的坐标框架表示的，因此直接对它们应用变换，等价于对坐标系的基应用该变换，然后求出它们相对于变换后的基的坐标。

我们不会在代码中显式使用齐次坐标；#raw("pbrt") 中没有 #raw("HomogeneousPoint") 类。不过，下一节中的各种变换例程会隐式地将点、向量和法线转换为齐次形式，对齐次点进行变换，然后在返回结果前将它们转换回来。这样就把齐次坐标的细节隔离在一个地方（即变换的实现中）。

=== 3.9.2 变换类定义

#raw("Transform") 类表示一个 $4 × 4$ 变换，其实现位于文件 #raw("util/transform.h") 和 #raw("util/transform.cpp") 中。

```
<<Transform Definition>>=
class Transform {
  public:
    <<Transform Public Methods>>
  private:
    <<Transform Private Members>>
};
```

变换矩阵由矩阵 #raw("m") 的各元素表示，而该矩阵由一个 #raw("SquareMatrix<4>") 对象表示。（#raw("SquareMatrix") 类在第 B.2.12 节中定义。）矩阵 #raw("m") 以#emph[行主序]形式存储，因此元素 #raw("m[i][j]") 对应于 $m_(i , j)$，其中 $i$ 是行号，$j$ 是列号。为方便起见，#raw("Transform") 还在其成员变量 #raw("Transform::mInv") 中存储 #raw("m") 的逆矩阵；对于 #raw("pbrt") 的需求而言，让逆矩阵随时可用，要比在需要时反复计算更好。

```
<<Transform Private Members>>=
SquareMatrix<4> m, mInv;
```

这种变换表示方式相当耗费内存：假设每个 #raw("Float") 值占用 4 字节，一个 #raw("Transform") 就需要 128 字节的存储空间。如果只是简单地采用这种方式，可能会造成浪费；假如一个场景中有数百万个形状，却只有几千个不同的变换，就没有理由将相同的矩阵重复存储许多份。因此，#raw("pbrt") 中的 #raw("Shape") 会保存一个指向 #raw("Transform") 的指针，而第 C.2.3 节中定义的场景描述代码会使用一个存放 #raw("Transform") 的 #raw("InternCache")，以确保共享同一变换的所有形状都指向内存中该变换的同一个实例。

=== 3.9.3 基本操作

创建新的 #raw("Transform") 时，它默认采用#emph[恒等变换]——即将每个点和每个向量都映射到其自身的变换。该变换由#emph[单位矩阵]表示：

#align(center)[$ bold(I) = mat(delim: "(", 1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1) . $]

这里的实现依赖 #raw("SquareMatrix") 的默认构造函数为 #raw("m") 和 #raw("mInv") 填入单位矩阵。

```
<<Transform Public Methods>>=
Transform() = default;
```

也可以根据给定的矩阵创建 #raw("Transform")。在这种情况下，必须显式求出该矩阵的逆。

```
<<Transform Public Methods>>+=
Transform(const SquareMatrix<4> &m) : m(m) {
    pstd::optional<SquareMatrix<4>> inv = Inverse(m);
    if (inv)
        mInv = *inv;
    else {
        <<Initialize mInv with not-a-number values>>
    }
}
```

如果调用者提供的矩阵是退化的，无法求逆，那么 #raw("mInv") 会用浮点非数值进行初始化，从而污染所有涉及这些值的计算：使用非数值进行的算术运算，其结果始终是非数值。这样一来，提供退化矩阵 #raw("m") 的调用者仍然可以使用该 #raw("Transform")，只要不调用任何会访问 #raw("mInv") 的方法。

```
<<Initialize mInv with not-a-number values>>=
Float NaN = std::numeric_limits<Float>::has_signaling_NaN
                         ? std::numeric_limits<Float>::signaling_NaN()
                         : std::numeric_limits<Float>::quiet_NaN();
for (int i = 0; i < 4; ++i)
    for (int j = 0; j < 4; ++j)
        mInv[i][j] = NaN;
```

另一个构造函数允许使用普通的二维数组来指定矩阵的各个元素。

```
<<Transform Public Methods>>+=
Transform(const Float mat[4][4]) : Transform(SquareMatrix<4>(mat)) {}
```

最常用的构造函数接受变换矩阵的引用以及显式提供的逆矩阵。这比在构造函数中计算逆矩阵更好，因为许多几何变换的逆都很简单，我们可以避免计算通用的 $4 × 4$ 矩阵逆所带来的开销和潜在的数值精度损失。当然，这也要求调用者负责确保所提供的逆矩阵是正确的。

```
<<Transform Public Methods>>+=
Transform(const SquareMatrix<4> &m, const SquareMatrix<4> &mInv)
    : m(m), mInv(mInv) {}
```

矩阵及其逆矩阵都可供需要直接访问它们的调用者使用。

```
<<Transform Public Methods>>+=
const SquareMatrix<4> &GetMatrix() const { return m; }
const SquareMatrix<4> &GetInverseMatrix() const { return mInv; }
```

要返回表示 #raw("Transform") 之逆的 #raw("Transform")，只需交换 #raw("mInv") 和 #raw("m") 的角色即可。

```
<<Transform Inline Functions>>=
Transform Inverse(const Transform &t) {
    return Transform(t.GetInverseMatrix(), t.GetMatrix());
}
```

对变换中的两个矩阵进行转置以计算新变换也很有用。

```
<<Transform Inline Functions>>+=
Transform Transpose(const Transform &t) {
    return Transform(Transpose(t.GetMatrix()),
                     Transpose(t.GetInverseMatrix()));
}
```

#raw("Transform") 类还提供了相等与不等测试方法，以及一个用于检查该变换是否为单位变换的 #raw("IsIdentity()") 方法。

```
<<Transform Public Methods>>+=
bool operator==(const Transform &t) const { return t.m == m; }
bool operator!=(const Transform &t) const { return t.m != m; }
bool IsIdentity() const { return m.IsIdentity(); }
```

=== 3.9.4 平移

最简单的变换之一是#emph[平移变换] $bold(T) (upright(Delta) x , upright(Delta) y , upright(Delta) z)$。将其作用于点 $upright(p)$ 时，它会将 $upright(p)$ 的坐标沿 $upright(Delta) x$、$upright(Delta) y$ 和 $upright(Delta) z$ 方向平移，如图 3.25 所示。例如，$bold(T) (2 , 2 , 1) (x , y , z) = (x + 2 , y + 2 , z + 1)$。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f25.svg", width: 78.4pt)
  ],
  caption: [图 3.25：2D 平移。给点的坐标加上偏移量 $upright(Delta) x$ 和 $upright(Delta) y$，会相应地改变它在空间中的位置。],
  numbering: none,
  gap: 8pt,
)

平移具有一些基本性质：

#align(center)[$ mat(delim: #none, align: #left, bold(T) (0 , 0 , 0), = bold(I); bold(T) (x_(1) , y_(1) , z_(1)) bold(T) (x_(2) , y_(2) , z_(2)), = bold(T) (x_(1) + x_(2) , y_(1) + y_(2) , z_(1) + z_(2)); bold(T) (x_(1) , y_(1) , z_(1)) bold(T) (x_(2) , y_(2) , z_(2)), = bold(T) (x_(2) , y_(2) , z_(2)) bold(T) (x_(1) , y_(1) , z_(1)); bold(T)^(-1) (x , y , z), = bold(T) (-x , -y , -z) .) $]

平移只影响点，而不改变向量。用矩阵形式表示，平移变换为

#align(center)[$ bold(T) (upright(Delta) x , upright(Delta) y , upright(Delta) z) = mat(delim: "(", 1, 0, 0, upright(Delta) x; 0, 1, 0, upright(Delta) y; 0, 0, 1, upright(Delta) z; 0, 0, 0, 1) . $]

当我们考察平移矩阵作用于点时的效果，就能看出齐次坐标的价值。考虑 $bold(T) (upright(Delta) x , upright(Delta) y , upright(Delta) z)$ 的矩阵与齐次坐标为 $[x y z_(1)]^(T)$ 的点 $upright(p)$ 的乘积：

#align(center)[$ mat(delim: "(", 1, 0, 0, upright(Delta) x; 0, 1, 0, upright(Delta) y; 0, 0, 1, upright(Delta) z; 0, 0, 0, 1) mat(delim: "(", x; y; z; 1) = mat(delim: "(", x + upright(Delta) x; y + upright(Delta) y; z + upright(Delta) z; 1) . $]

正如预期，我们计算出了一个坐标偏移 $(upright(Delta) x , upright(Delta) y , upright(Delta) z)$ 的新点。然而，如果将 $bold(T)$ 作用于向量 $bold(v)$，则得到

#align(center)[$ mat(delim: "(", 1, 0, 0, upright(Delta) x; 0, 1, 0, upright(Delta) y; 0, 0, 1, upright(Delta) z; 0, 0, 0, 1) mat(delim: "(", x; y; z; 0) = mat(delim: "(", x; y; z; 0) . $]

结果仍是同一个向量 $bold(v)$。这是合理的，因为向量表示方向，所以平移不会改变它们。

#raw("Translate()") 函数返回一个表示给定平移的 #raw("Transform")——它只是平移矩阵方程的直接应用。平移的逆很容易计算，因此也一并提供给 #raw("Transform") 构造函数。

```
<<Transform Function Definitions>>=
Transform Translate(Vector3f delta) {
    SquareMatrix<4> m(1, 0, 0, delta.x,
                      0, 1, 0, delta.y,
                      0, 0, 1, delta.z,
                      0, 0, 0, 1);
    SquareMatrix<4> minv(1, 0, 0, -delta.x,
                         0, 1, 0, -delta.y,
                         0, 0, 1, -delta.z,
                         0, 0, 0, 1);
    return Transform(m, minv);
}
```

=== 3.9.5 缩放

另一个基本变换是#emph[缩放变换] $bold(S) (s_(x) , s_(y) , s_(z))$。它的作用是取一个点或向量，并将其各分量分别乘以 $x$、$y$ 和 $z$ 方向上的缩放因子：$bold(S) (2 , 2 , 1) (x , y , z) = (2 x , 2 y , z)$。它具有以下基本性质：

#align(center)[$ mat(delim: #none, align: #left, bold(S) (1 , 1 , 1), = bold(I); bold(S) (x_(1) , y_(1) , z_(1)) bold(S) (x_(2) , y_(2) , z_(2)), = bold(S) (x_(1) x_(2) , y_(1) y_(2) , z_(1) z_(2)); bold(S) (x_(1) , y_(1) , z_(1)) bold(S) (x_(2) , y_(2) , z_(2)), = bold(S) (x_(2) , y_(2) , z_(2)) bold(S) (x_(1) , y_(1) , z_(1)); bold(S)^(-1) (x , y , z), = bold(S) (frac(1, x) , frac(1, y) , frac(1, z)) .) $]

我们可以区分#emph[均匀缩放]（三个缩放因子取相同值）和#emph[非均匀缩放]（缩放因子可以取不同值）。一般的缩放矩阵为

#align(center)[$ bold(S) (x , y , z) = mat(delim: "(", x, 0, 0, 0; 0, y, 0, 0; 0, 0, z, 0; 0, 0, 0, 1) . $]

```
<<Transform Function Definitions>>+=
Transform Scale(Float x, Float y, Float z) {
    SquareMatrix<4> m(x, 0, 0, 0,
                      0, y, 0, 0,
                      0, 0, z, 0,
                      0, 0, 0, 1);
    SquareMatrix<4> minv(1 / x,     0,     0, 0,
                             0, 1 / y,     0, 0,
                             0,     0, 1 / z, 0,
                             0,     0,     0, 1);
    return Transform(m, minv);
}
```

能够检测一个变换中是否含有缩放项是很有用的；一个简单的方法是变换三个坐标轴，然后检查它们的长度是否有明显不等于 1 的。

```
<<Transform Public Methods>>+=
bool HasScale(Float tolerance = 1e-3f) const {
    Float la2 = LengthSquared((*this)(Vector3f(1, 0, 0)));
    Float lb2 = LengthSquared((*this)(Vector3f(0, 1, 0)));
    Float lc2 = LengthSquared((*this)(Vector3f(0, 0, 1)));
    return (std::abs(la2 - 1) > tolerance ||
            std::abs(lb2 - 1) > tolerance ||
            std::abs(lc2 - 1) > tolerance);
}
```

=== 3.9.6 绕 $x$、$y$ 和 $z$ 轴的旋转

另一类有用的变换是#emph[旋转变换] $bold(R)$。一般而言，我们可以定义一条从原点出发、指向任意方向的轴，然后绕该轴旋转给定角度。这类最常见的旋转是绕 $x$、$y$ 和 $z$ 坐标轴的旋转。我们将这些旋转记为 $bold(R)_(x) (theta)$、$bold(R)_(y) (theta)$，等等。绕任意轴 $(x , y , z)$ 的旋转记作 $bold(R)_((x , y , z)) (theta)$。

旋转同样具有一些基本性质：

#align(center)[$ mat(delim: #none, align: #left, bold(R)_(a) (0), = bold(I); bold(R)_(a) (theta_(1)) bold(R)_(a) (theta_(2)), = bold(R)_(a) (theta_(1) + theta_(2)); bold(R)_(a) (theta_(1)) bold(R)_(a) (theta_(2)), = bold(R)_(a) (theta_(2)) bold(R)_(a) (theta_(1)); bold(R)_(a)^(-1) (theta), = bold(R)_(a) (-theta) = bold(R)_(a)^(T) (theta) ,) $]

其中 $bold(R)^(T)$ 是 $bold(R)$ 的矩阵转置。最后这条性质，即 $bold(R)$ 的逆等于它的转置，源于 $bold(R)$ 是一个#emph[正交矩阵]：它的前三列（或前三行）都是归一化的且彼此正交。幸运的是，转置比完整的矩阵求逆要容易计算得多。

对于左手坐标系，绕 $x$ 轴顺时针旋转的矩阵为

#align(center)[$ bold(R)_(x) (theta) = mat(delim: "(", 1, 0, 0, 0; 0, cos theta, - sin theta, 0; 0, sin theta, cos theta, 0; 0, 0, 0, 1) . $]

图 3.26 直观地展示了这个矩阵的工作方式。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f26.svg", width: 112.3pt)
  ],
  caption: [图 3.26：绕 $x$ 轴顺时针旋转角度 $theta$ 会保持 $x$ 坐标不变。$y$ 轴和 $z$ 轴被映射为虚线所示的向量；$y$ 和 $z$ 坐标随之移动。],
  numbering: none,
  gap: 8pt,
)

很容易看出该矩阵保持 $x$ 轴不变：

#align(center)[$ bold(R)_(x) (theta) [1 0 0 0]^(T) = [1 0 0 0]^(T) . $]

它将 $y$ 轴 $(0 , 1 , 0)$ 映射到 $(0 , cos theta , sin theta)$，将 $z$ 轴映射到 $(0 , - sin theta , cos theta)$。$y$ 轴和 $z$ 轴仍位于与 $x$ 轴垂直的同一平面内，但被旋转了给定角度。空间中的任意点也会被该变换绕 $x$ 轴旋转，同时保持在原来的 $y z$ 平面内。

#raw("RotateX()") 函数的实现很直接。

```
<<Transform Function Definitions>>+=
Transform RotateX(Float theta) {
    Float sinTheta = std::sin(Radians(theta));
    Float cosTheta = std::cos(Radians(theta));
    SquareMatrix<4> m(1,        0,         0, 0,
                      0, cosTheta, -sinTheta, 0,
                      0, sinTheta,  cosTheta, 0,
                      0,        0,         0, 1);
    return Transform(m, Transpose(m));
}
```

类似地，对于绕 $y$ 和 $z$ 的顺时针旋转，我们有

#align(center)[$ bold(R)_(y) (theta) = mat(delim: "(", cos theta, 0, sin theta, 0; 0, 1, 0, 0; - sin theta, 0, cos theta, 0; 0, 0, 0, 1) bold(R)_(z) (theta) = mat(delim: "(", cos theta, - sin theta, 0, 0; sin theta, cos theta, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1) . $]

#raw("RotateY()") 和 #raw("RotateZ()") 的实现可以直接类推，此处不再列出。

=== 3.9.7 绕任意轴的旋转

我们还提供了一个例程来计算表示绕任意轴旋转的变换。推导该矩阵的一种常见方法是：先计算将给定轴映射到某个固定轴（例如 $z$）的旋转，在该固定轴上执行旋转，然后再将固定轴旋转回原来的轴。而利用向量代数可以构造出一种更优雅的推导。

考虑一个归一化方向向量 $bold(a)$，它给出旋转所绕的轴和角度 $theta$，以及一个待旋转的向量 $bold(v)$（图 3.27）。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f27.svg", width: 101.9pt)
  ],
  caption: [图 3.27：向量 $bold(v)$ 可以绕任意轴 $bold(a)$ 旋转，方法是：在过 $bold(v)$ 端点且垂直于该轴的平面内构造坐标系 $(upright(p) , bold(v)_(bold(1)) , bold(v)_(bold(2)))$，然后绕 $upright(p)$ 旋转向量 $bold(v)_(bold(1))$ 和 $bold(v)_(bold(2))$。将此旋转应用于坐标系 $(1 , 0 , 0)$、$(0 , 1 , 0)$ 和 $(0 , 0 , 1)$ 的各个轴，就得到了该旋转的一般旋转矩阵。],
  numbering: none,
  gap: 8pt,
)

首先，我们可以计算沿轴 $bold(a)$ 的向量 $bold(v)_(bold(c))$，它位于过 $bold(v)$ 端点的平面内且平行于 $bold(a)$。假设 $bold(v)$ 与 $bold(a)$ 之间的夹角为 $alpha$，则有

#align(center)[$ bold(v)_(bold(c)) = bold(a) ‖ bold(v) ‖ cos alpha = bold(a) (bold(v) ⋅ bold(a)) . $]

现在，我们在这个平面内计算一对基向量 $bold(v)_(bold(1))$ 和 $bold(v)_(bold(2))$。显然，其中一个是

#align(center)[$ bold(v)_(bold(1)) = bold(v) - bold(v)_(bold(c)) , $]

另一个可以通过叉积计算得到

#align(center)[$ bold(v)_(bold(2)) = (bold(v)_(bold(1)) × bold(a)) . $]

由于 $bold(a)$ 已归一化，$bold(v)_(bold(1))$ 和 $bold(v)_(bold(2))$ 的长度相同，均等于 $bold(v)$ 与 $bold(v)_(bold(c))$ 之间向量的长度。现在，要在旋转平面内计算绕 $bold(v)_(bold(c))$ 旋转角度 $theta$ 的旋转，可以利用前面给出的旋转公式得到

#align(center)[$ bold(v)' = bold(v)_(bold(c)) + bold(v)_(bold(1)) cos theta + bold(v)_(bold(2)) sin theta . $]

为了将其转换为旋转矩阵，我们把该公式应用于基向量 $(1 , 0 , 0)$、$(0 , 1 , 0)$ 和 $(0 , 0 , 1)$，从而得到矩阵各行的值。上述过程最终封装在下面的函数中。与其他旋转矩阵一样，其逆矩阵等于转置矩阵。

由于 #raw("Rotate()") 函数的一些调用者已经拥有 $sin theta$ 和 $cos theta$，#raw("pbrt") 提供了该函数的一个变体，可以直接接收这些值。

```
<<Transform Inline Functions>>+=
Transform Rotate(Float sinTheta, Float cosTheta, Vector3f axis) {
    Vector3f a = Normalize(axis);
    SquareMatrix<4> m;
    <<Compute rotation of first basis vector>>
    <<Compute rotations of second and third basis vectors>>
    return Transform(m, Transpose(m));
}
```

```
<<Compute rotation of first basis vector>>=
m[0][0] = a.x * a.x + (1 - a.x * a.x) * cosTheta;
m[0][1] = a.x * a.y * (1 - cosTheta) - a.z * sinTheta;
m[0][2] = a.x * a.z * (1 - cosTheta) + a.y * sinTheta;
m[0][3] = 0;
```

另外两个基向量的代码与此类似，这里不再列出。

#raw("Rotate()") 的第二个变体以角度制接收角度 $theta$，计算其正弦和余弦，然后调用第一个变体。

```
<<Transform Inline Functions>>+=
Transform Rotate(Float theta, Vector3f axis) {
    Float sinTheta = std::sin(Radians(theta));
    Float cosTheta = std::cos(Radians(theta));
    return Rotate(sinTheta, cosTheta, axis);
}
```

=== 3.9.8 将一个向量旋转到另一个向量

有时我们需要求出一种变换，使其通过旋转把一个单位向量 $bold(f)$ 与另一个单位向量 $bold(t)$ 对齐（其中 $bold(f)$ 表示“起始”，$bold(t)$ 表示“目标”）。一种方法是用这两个向量的叉积定义旋转轴，将它们的点积取反余弦得到旋转角，然后使用 #raw("Rotate()") 函数。然而，当两个向量近乎平行时，这种方法不仅会变得不稳定，还需要调用若干代价高昂的三角函数。

推导该旋转矩阵的另一种方法是寻找一对反射变换：先将 $bold(f)$ 反射到中间向量 $bold(r)$，再将 $bold(r)$ 反射到 $bold(t)$。这样一对反射的乘积就给出了所需的旋转。#emph[Householder 矩阵] $bold(H) (bold(v))$ 提供了一种寻找这些反射的方法：它将给定向量 $bold(v)$ 反射为其相反向量 $-bold(v)$，同时保持所有与 $bold(v)$ 正交的向量不变，其定义为

#align(center)[$ bold(H) (bold(v)) = bold(I) - frac(2, bold(v) ⋅ bold(v)) bold(v) bold(v)^(T) , $]

其中 $bold(I)$ 是单位矩阵。

两个反射的乘积为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ bold(R) = bold(H) (bold(r) - bold(t)) bold(H) (bold(r) - bold(f)) , $, text(size: 8.5pt)[( 3.10 )])

第二个矩阵将 $bold(f)$ 反射到 $bold(r)$，随后第一个矩阵将 $bold(r)$ 反射到 $bold(t)$，二者共同给出所需的旋转。

```
<<Transform Inline Functions>>+=
Transform RotateFromTo(Vector3f from, Vector3f to) {
    <<Compute intermediate vector for vector reflection>>
    <<Initialize matrix r for rotation>>
    return Transform(r, Transpose(r));
}
```

中间反射方向 #raw("refl") 通过选择一个与 #raw("from") 和 #raw("to") 两个向量都不太接近对齐的基向量来确定。在这里的计算中，由于 $0.72$ 只略大于 $sqrt(2) / 2$，假设这些向量均已归一化，那么至少有一对对应坐标的绝对值会同时小于 $0.72$。这样，当反射方向几乎平行于 #raw("from") 或 #raw("to") 时，就可以避免精度损失。

```
<<Compute intermediate vector for vector reflection>>=
Vector3f refl;
if (std::abs(from.x) < 0.72f && std::abs(to.x) < 0.72f)
    refl = Vector3f(1, 0, 0);
else if (std::abs(from.y) < 0.72f && std::abs(to.y) < 0.72f)
    refl = Vector3f(0, 1, 0);
else
    refl = Vector3f(0, 0, 1);
```

给定反射轴后，可以直接初始化矩阵元素。

```
<<Initialize matrix r for rotation>>=
Vector3f u = refl - from, v = refl - to;
SquareMatrix<4> r;
for (int i = 0; i < 3; ++i)
    for (int j = 0; j < 3; ++j)
        <<Initialize matrix element r[i][j]>>
```

展开式 (3.10) 中两个 Householder 矩阵的乘积，可以发现矩阵元素 $r_(i , j)$ 为

#align(center)[$ delta_(i , j) - frac(2, bold(u) ⋅ bold(u)) bold(u)_(i) bold(u)_(j) - frac(2, bold(v) ⋅ bold(v)) bold(v)_(i) bold(v)_(j) + frac(4 (bold(u) ⋅ bold(v)), (bold(u) ⋅ bold(u)) (bold(v) ⋅ bold(v))) bold(v)_(i) bold(u)_(j) , $]

其中 $delta_(i , j)$ 是 Kronecker delta 函数：当 $i$ 与 $j$ 相等时取 1，否则取 0。实现可直接据此得到。

```
<<Initialize matrix element r[i][j]>>=
r[i][j] = ((i == j) ? 1 : 0) -
          2 / Dot(u, u) * u[i] * u[j] -
          2 / Dot(v, v) * v[i] * v[j] +
          4 * Dot(u, v) / (Dot(u, u) * Dot(v, v)) * v[i] * u[j];
```

=== 3.9.9 注视变换

#emph[注视变换]对于在场景中放置相机尤其有用。调用者指定相机的期望位置、相机注视的点，以及一个“上”向量，该向量根据前两个参数所确定的观察方向来确定相机的朝向。这些值通常都以世界空间坐标给出；由此得到一个从世界空间到相机空间的变换（图 3.28）。下面的讨论将假定采用这种用法，不过请注意，这种指定变换的方式同样适用于在场景中放置光源。

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f28.svg", width: 79.8pt)
  ],
  caption: [图 3.28：给定相机位置、从相机注视的位置以及一个“上”方向，注视变换描述了从左手观察坐标系到另一坐标系的变换：在该左手观察坐标系中，相机位于原点并沿 $+ z$ 轴观察，而 $+ y$ 轴沿上方向。],
  numbering: none,
  gap: 8pt,
)

为了求出注视变换矩阵中的各项，我们采用本节前面介绍的原则：变换矩阵的各列给出该变换对坐标系各基向量的作用结果。

```
<<Transform Function Definitions>>+=
Transform LookAt(Point3f pos, Point3f look, Vector3f up) {
    SquareMatrix<4> worldFromCamera;
    <<Initialize fourth column of viewing matrix>>
    <<Initialize first three columns of viewing matrix>>
SquareMatrix<4> cameraFromWorld = InvertOrExit(worldFromCamera);
    return Transform(cameraFromWorld, worldFromCamera);
}
```

最容易确定的是第四列，它给出相机空间原点 $[0 0 0 1]^(T) ,$ 映射到世界空间中的点。显然，这就是用户提供的相机位置。

```
<<Initialize fourth column of viewing matrix>>=
worldFromCamera[0][3] = pos.x;
worldFromCamera[1][3] = pos.y;
worldFromCamera[2][3] = pos.z;
worldFromCamera[3][3] = 1;
```

其余三列也并不难。首先，#raw("LookAt()") 计算从相机位置指向注视点的归一化方向向量；这给出了 $z$ 轴应映射到的向量坐标，因此也就是矩阵的第三列。（在左手坐标系中，相机空间的观察方向定义为沿 $+ z$ 轴。）第一列给出相机空间中的 $+ x$ 轴映射到世界空间后的方向，它通过将用户提供的“上”向量与刚计算出的观察方向向量做叉积得到。最后，将观察方向向量与变换后的 $x$ 轴向量做叉积，重新计算“上”向量，从而确保 $y$ 轴与 $z$ 轴相互垂直，并得到一个正交归一的观察坐标系。

```
<<Initialize first three columns of viewing matrix>>=
Vector3f dir = Normalize(look - pos);
Vector3f right = Normalize(Cross(Normalize(up), dir));
Vector3f newUp = Cross(dir, right);
worldFromCamera[0][0] = right.x;
worldFromCamera[1][0] = right.y;
worldFromCamera[2][0] = right.z;
worldFromCamera[3][0] = 0.;
worldFromCamera[0][1] = newUp.x;
worldFromCamera[1][1] = newUp.y;
worldFromCamera[2][1] = newUp.z;
worldFromCamera[3][1] = 0.;
worldFromCamera[0][2] = dir.x;
worldFromCamera[1][2] = dir.y;
worldFromCamera[2][2] = dir.z;
worldFromCamera[3][2] = 0.;
```

== 3.10 应用变换

现在可以定义一些例程，通过执行相应的矩阵乘法来变换点和向量。我们将重载函数应用运算符来描述这些变换；这样就可以编写如下代码：

```
Point3f p = ...;
Transform T = ...;
Point3f pNew = T(p);
```

=== 3.10.1 点

点变换例程接收一个点 $(x , y , z)$，并隐式地将其表示为齐次列向量 $[x y z_(1)]^(T) .$。然后，它用变换矩阵左乘该向量，从而变换这个点。最后，它除以 $w$，转换回非齐次的点表示。为了提高效率，当 $w = 1$ 时，该方法会跳过除以齐次权重 $w$ 的步骤；对于 #raw("pbrt") 中将要使用的大多数变换而言，这种情况很常见——只有第 5 章定义的投影变换需要进行这次除法。

```
<<Transform Inline Methods>>=
template <typename T>
Point3<T> Transform::operator()(Point3<T> p) const {
    T xp = m[0][0] * p.x + m[0][1] * p.y + m[0][2] * p.z + m[0][3];
    T yp = m[1][0] * p.x + m[1][1] * p.y + m[1][2] * p.z + m[1][3];
    T zp = m[2][0] * p.x + m[2][1] * p.y + m[2][2] * p.z + m[2][3];
    T wp = m[3][0] * p.x + m[3][1] * p.y + m[3][2] * p.z + m[3][3];
    if (wp == 1)
        return Point3<T>(xp, yp, zp);
    else
        return Point3<T>(xp, yp, zp) / wp;
}
```

对于它所变换的每一种类型，#raw("Transform") 类还提供了相应的 #raw("ApplyInverse()") 方法。其中用于 #raw("Point3") 的方法会对给定点应用其逆变换。调用这个方法比先调用 #raw("Transform::Inverse()") 再调用其 #raw("operator()") 更简洁，而且通常也更高效。

```
<<Transform Public Methods>>+=
template <typename T>
Point3<T> ApplyInverse(Point3<T> p) const;
```

后续所有可变换的类型也都有 #raw("ApplyInverse()") 方法，不过我们不会在正文中列出它们。

=== 3.10.2 向量

向量的变换可以用类似方式计算。不过，由于隐含的齐次坐标 $w$ 为零，矩阵与列向量的乘法可以进一步简化。

```
<<Transform Inline Methods>>+=
template <typename T>
Vector3<T> Transform::operator()(Vector3<T> v) const {
    return Vector3<T>(m[0][0] * v.x + m[0][1] * v.y + m[0][2] * v.z,
                      m[1][0] * v.x + m[1][1] * v.y + m[1][2] * v.z,
                      m[2][0] * v.x + m[2][1] * v.y + m[2][2] * v.z);
}
```

=== 3.10.3 法线

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f29.svg", width: 137.3pt)
  ],
  caption: [图 3.29：表面法线的变换。(a) 原始圆，箭头表示圆上一点的法线。(b) 将圆在 $y$ 方向上缩放到一半高度时，如果只是把法线当作方向向量并以同样的方式缩放，所得法线就不再垂直于表面。(c) 正确变换后的法线。],
  numbering: none,
  gap: 8pt,
)

法线的变换方式与向量不同，如图 3.29 所示。尽管表面上的切向量可以直接进行变换，法线却需要特殊处理。由于法线向量 $bold(n)$ 与表面上的任意切向量 $bold(t)$ 按定义正交，因此我们知道

#align(center)[$ bold(n) ⋅ bold(t) = bold(n)^(T) bold(t) = 0 . $]

当我们用某个矩阵 $bold(M)$ 变换表面上的一点时，变换后该点处的新切向量 $bold(t)'$ 为 $bold(M) bold(t)$。对于某个 4$×$4 矩阵 $bold(S)$，变换后的法线 $bold(n)'$ 应等于 $bold(S) bold(n)$。为了保持正交性要求，必须有

#align(center)[$ mat(delim: #none, align: #left, 0, = (bold(n)')^(T) bold(t)'; , = (bold(S) bold(n))^(T) bold(M) bold(t); , = (bold(n))^(T) bold(S)^(T) bold(M) bold(t) .) $]

若 $bold(S)^(T) bold(M) = bold(I)$，即单位矩阵，则该条件成立。因此，$bold(S)^(T) = bold(M)^(-1)$，进而有 $bold(S) = (bold(M)^(-1))^(T) ,$；由此可见，法线必须通过变换矩阵的逆转置进行变换。这一细节也是 #raw("Transform") 保留其逆矩阵的原因之一。

注意，该方法在变换法线时并不会显式计算逆转置，而只是以不同的顺序索引逆矩阵中的元素（可与变换 #raw("Vector3f") 的代码进行比较）。

```
<<Transform Inline Methods>>+=
template <typename T>
Normal3<T> Transform::operator()(Normal3<T> n) const {
    T x = n.x, y = n.y, z = n.z;
    return Normal3<T>(mInv[0][0] * x + mInv[1][0] * y + mInv[2][0] * z,
                      mInv[0][1] * x + mInv[1][1] * y + mInv[2][1] * z,
                      mInv[0][2] * x + mInv[1][2] * y + mInv[2][2] * z);
}
```

=== 3.10.4 光线

从概念上讲，变换光线很直接：只需变换其起点和方向，并复制其他数据成员即可。（#raw("pbrt") 还提供了一个类似的方法来变换 #raw("RayDifferential")。）

#raw("pbrt") 中用于管理浮点舍入误差的方法引入了一些微妙之处，因此需要对变换后的光线起点稍作调整。\<\<Offset ray origin to edge of error bounds and compute #raw("tMax")\>\> 代码片段负责处理这些细节；该片段在 6.8.6 节中定义，其中讨论了舍入误差以及 #raw("pbrt") 应对舍入误差的机制。

```
<<Transform Inline Methods>>+=
Ray Transform::operator()(const Ray &r, Float *tMax) const {
    Point3fi o = (*this)(Point3fi(r.o));
    Vector3f d = (*this)(r.d);
    <<Offset ray origin to edge of error bounds and compute tMax>>
    return Ray(Point3f(o), d, r.time, r.medium);
}
```

=== 3.10.5 包围盒

变换轴对齐包围盒最简单的方法，是变换它的全部八个角点，然后计算一个包围这些点的新包围盒。下面给出了这种方法的实现；本章的一道练习要求实现一种更高效地完成此计算的技术。

```
<<Transform Method Definitions>>=
Bounds3f Transform::operator()(const Bounds3f &b) const {
    Bounds3f bt;
    for (int i = 0; i < 8; ++i)
        bt = Union(bt, (*this)(b.Corner(i)));
    return bt;
}
```

=== 3.10.6 变换的复合

在定义了如何构造表示各类单独变换的矩阵之后，现在可以考虑由一系列单独变换组合而成的复合变换。我们终于可以看到用矩阵表示变换的真正价值。

考虑一系列变换 $bold(A) bold(B) bold(C)$。我们希望计算一个新的变换 $bold(T)$，使得应用 $bold(T)$ 的结果与以相反顺序依次应用 $bold(A)$、$bold(B)$ 和 $bold(C)$ 的结果相同；也就是说，$bold(A) (bold(B) (bold(C) (upright(p)))) = bold(T) (upright(p))$。这样的变换 $bold(T)$ 可以通过将变换 $bold(A)$、$bold(B)$ 和 $bold(C)$ 的矩阵相乘来计算。在 #raw("pbrt") 中，我们可以写成：

```
Transform T = A * B * C;
```

然后便可像通常一样将 #raw("T") 应用于 #raw("Point3f") 的 #raw("p")，即 #raw("Point3f pp = T(p)")，而不必逐个应用每个变换：#raw("Point3f pp = A(B(C(p)))")。

我们在 #raw("Transform") 类中重载了 C++ 的 #raw("*") 运算符，用于计算将一个变换后乘另一个变换 #raw("t2") 所得到的新变换。在矩阵乘法中，结果矩阵的第 $(i , j)$ 个元素是第一个矩阵的第 $i$ 行与第二个矩阵的第 $j$ 列的内积。

所得变换的逆等于 #raw("t2.mInv * mInv") 的乘积。这是以下矩阵恒等式的结果

#align(center)[$ (bold(A) bold(B))^(-1) = bold(B)^(-1) bold(A)^(-1) . $]

```
<<Transform Method Definitions>>+=
Transform Transform::operator*(const Transform &t2) const {
    return Transform(m * t2.m, t2.mInv * mInv);
}
```

=== 3.10.7 变换与坐标系手性

某些类型的变换会把左手坐标系变为右手坐标系，反之亦然。有些例程需要知道源坐标系与目标坐标系的手性是否不同。特别是，如果某些例程要确保表面法线始终指向表面的“外部”，那么当手性发生变化时，可能需要在变换后翻转法线的方向。

所幸，判断一个变换是否改变手性很容易：只有当该变换左上角的 3$×$3 子矩阵的行列式为负时，手性才会改变。

```
<<Transform Method Definitions>>+=
bool Transform::SwapsHandedness() const {
    SquareMatrix<3> s(m[0][0], m[0][1], m[0][2],
                      m[1][0], m[1][1], m[1][2],
                      m[2][0], m[2][1], m[2][2]);
    return Determinant(s) < 0;
}
```

=== 3.10.8 向量标架

有时我们需要定义一种旋转，使一个坐标系中的三个正交归一向量分别与 $x$、$y$ 和 $z$ 轴对齐。对以该坐标系表示的方向向量应用这样的变换，可以简化后续计算。例如，在 #raw("pbrt") 中，BSDF 求值是在一个表面法线与 $z$ 轴对齐的坐标系中进行的。除其他好处外，这还使得利用 3.8.3 节介绍的 #raw("CosTheta()") 之类的函数高效计算三角函数成为可能。

#raw("Frame") 类能够高效地表示并执行这类变换，从而避免 #raw("Transform") 类的完全通用性以及由此带来的复杂性。它只需存储一个 $3 × 3$ 矩阵；由于基向量正交归一，逆矩阵就是该矩阵的转置，因此无须存储逆矩阵。

```
<<Frame Definition>>=
class Frame {
  public:
    <<Frame Public Methods>>
    <<Frame Public Members>>
};
```

给定三个正交归一向量 $bold(x)$、$bold(y)$ 和 $bold(z)$，将向量变换到它们所定义空间中的矩阵 $bold(F)$ 为

#align(center)[$ bold(F) = mat(delim: "(", bold(x)_(x), bold(x)_(y), bold(x)_(z); bold(y)_(x), bold(y)_(y), bold(y)_(z); bold(z)_(x), bold(z)_(y), bold(z)_(z)) = mat(delim: "(", bold(x); bold(y); bold(z)) . $]

#raw("Frame") 使用三个 #raw("Vector3f") 存储该矩阵。

```
<<Frame Public Members>>=
Vector3f x, y, z;
```

三个基向量可以显式指定；在调试构建中，构造函数中的 #raw("DCHECK()") 会确保所提供的向量正交归一。

```
<<Frame Public Methods>>=
Frame() : x(1, 0, 0), y(0, 1, 0), z(0, 0, 1) {}
Frame(Vector3f x, Vector3f y, Vector3f z);
```

#raw("Frame") 还提供了一些便捷方法，仅使用两个基向量构造标架，并通过叉积计算第三个基向量。

```
<<Frame Public Methods>>+=
static Frame FromXZ(Vector3f x, Vector3f z) {
    return Frame(x, Cross(z, x), z);
}
static Frame FromXY(Vector3f x, Vector3f y) {
    return Frame(x, y, Cross(x, y));
}
```

也可以只提供 $z$ 轴向量，此时另外两个轴向量会被任意设定。

```
<<Frame Public Methods>>+=
static Frame FromZ(Vector3f z) {
    Vector3f x, y;
    CoordinateSystem(z, &x, &y);
    return Frame(x, y, z);
}
```

这里未列出的其他多种函数还支持使用法线向量指定标架，以及仅通过 $x$ 或 $y$ 基向量指定标架。

将向量变换到标架的坐标空间时，要使用 $bold(F)$ 矩阵。由于使用 #raw("Vector3f") 存储该矩阵的各行，矩阵与向量的乘积可以表示为三个点积。

```
<<Frame Public Methods>>+=
Vector3f ToLocal(Vector3f v) const {
    return Vector3f(Dot(v, x), Dot(v, y), Dot(v, z));
}
```

此外还提供了一个用于法线向量的 #raw("ToLocal()") 方法。在这种情况下，无须计算 $bold(F)$ 的逆转置来变换法线（回想 3.10.3 节关于法线变换的讨论）。由于 $bold(F)$ 是正交归一矩阵，其各行与各列均互相正交且为单位长度，因此它的逆等于它的转置，它本身已经是自身的逆转置。

```
<<Frame Public Methods>>+=
Normal3f ToLocal(Normal3f n) const {
    return Normal3f(Dot(n, x), Dot(n, y), Dot(n, z));
}
```

将向量从标架局部空间变换出去的方法会先转置 $bold(F)$ 以求得它的逆，再与向量相乘。在这种情况下，所得计算可以表示为矩阵三列分别缩放后的结果之和。与前面一样，表面法线按普通向量进行变换。（此处未给出该方法。）

```
<<Frame Public Methods>>+=
Vector3f FromLocal(Vector3f v) const {
    return v.x * x + v.y * y + v.z * z;
}
```

为方便起见，#raw("Transform") 还有一个接受 #raw("Frame") 的构造函数。其实现很简单，这里不再列出。

```
<<Transform Public Methods>>+=
explicit Transform(const Frame &frame);
```

== 3.11 交互

本章最后介绍的抽象 #raw("SurfaceInteraction") 和 #raw("MediumInteraction") 分别表示表面点处和参与介质内部点处的局部信息。例如，第 6 章中的光线与形状求交例程会在 #raw("SurfaceInteraction") 中返回交点处的局部微分几何信息。随后，第 10 章的纹理代码会使用 #raw("SurfaceInteraction") 中的值计算材质属性。与之密切相关的 #raw("MediumInteraction") 类用于表示光与烟雾、云等参与介质发生交互的点。所有这些类的实现都位于文件 #raw("interaction.h") 和 #raw("interaction.cpp") 中。

#raw("SurfaceInteraction") 和 #raw("MediumInteraction") 都继承自通用的 #raw("Interaction") 类，该类提供了公共成员变量和方法。这样，对于表面交互与介质交互之间的差异并不关心的系统部分，就可以完全基于 #raw("Interaction") 来实现。

```
<<Interaction Definition>>=
class Interaction {
  public:
    <<Interaction Public Methods>>
    <<Interaction Public Members>>
};
```

#raw("Interaction") 提供了多种构造函数；根据所构造的交互类型以及与之相关的信息类型，可以接受相应的参数集。下面这个构造函数是其中最通用的。

```
<<Interaction Public Methods>>=
Interaction(Point3fi pi, Normal3f n, Point2f uv, Vector3f wo, Float time)
    : pi(pi), n(n), uv(uv), wo(Normalize(wo)), time(time) {}
```

所有交互都关联着一个点 $upright(p)$。该点使用 #raw("Point3fi") 类存储，而该类使用 #raw("Interval") 表示每个坐标值。存储一个较小的浮点值区间，而不是单个 #raw("Float")，可以表示交点数值误差的界限，例如通过光线求交计算得到点 $upright(p)$ 时产生的误差。第 6.8.6 节将讨论如何利用这些信息避免从表面出发的光线发生错误的自身相交。

```
<<Interaction Public Members>>=
Point3fi pi;
```

#raw("Interaction") 提供了一个便捷方法，为系统中不需要考虑交互点误差的部分（例如纹理求值例程）返回交互点的常规 #raw("Point3f")。

```
<<Interaction Public Methods>>+=
Point3f p() const { return Point3f(pi); }
```

所有交互还关联着一个时间。除其他用途外，该值对于设置从交互点出发的生成光线的时间是必需的。

```
<<Interaction Public Members>>+=
Float time = 0;
```

对于位于某条光线上的交互（无论是来自光线与形状的求交，还是来自穿过参与介质的光线），其负光线方向会存储在成员变量 #raw("wo") 中，它对应于 $omega_(upright(o))$，即我们在计算某点处的光照时用于表示出射方向的记号。对于不适用出射方向概念的其他类型交互点（例如通过在形状表面随机采样得到的点），#raw("wo") 的值为 $(0 , 0 , 0)$。

```
<<Interaction Public Members>>+=
Vector3f wo;
```

对于表面上的交互，#raw("n") 存储该点处的表面法线，#raw("uv") 存储其 $(u , v)$ 参数坐标。可以合理地提出这样一个问题：为什么这些值存储在基类 #raw("Interaction") 中，而不是存储在 #raw("SurfaceInteraction") 中？原因在于，系统中的某些部分#emph[通常]并不关心表面交互与介质交互之间的区别，例如，一些根据待照亮点对光源上的点进行采样的例程。如果这些值可用，它们就会使用这些值；如果这些值为零，则将其忽略。虽然把它们放在这个不太恰当的位置会造成一点小小的不协调，但这样可以让这些方法的实现及其调用代码简单许多。

```
<<Interaction Public Members>>+=
Normal3f n;
Point2f uv;
```

可以检查指向 #raw("Interaction") 的指针或引用是否属于这两个子类之一。非零的表面法线被用作表面的判别标志。

```
<<Interaction Public Methods>>+=
bool IsSurfaceInteraction() const { return n != Normal3f(0, 0, 0); }
bool IsMediumInteraction() const { return !IsSurfaceInteraction(); }
```

此外还提供了转换为子类类型的方法。这里适合进行运行时检查，以确保所请求的转换是有效的。该方法的非 #raw("const") 变体以及相应的 #raw("AsMedium()") 方法与之类似，文中不再列出。

```
<<Interaction Public Methods>>+=
const SurfaceInteraction &AsSurface() const {
    CHECK(IsSurfaceInteraction());
    return (const SurfaceInteraction &)*this;
}
```

交互还可以使用第 11.4 节定义的 #raw("MediumInterface") 类实例来表示两种参与介质之间的界面，或者使用 #raw("Medium") 来表示交互点处散射介质的属性。这里的 #raw("Interaction") 抽象同样发生了泄漏：表面可以表示介质之间的界面，而在介质内部的点处虽然不存在界面，却存在当前介质。出于与将它们放入 #raw("n") 和 #raw("uv") 相同的权宜考虑，这两个值也都存储在 #raw("Interaction") 中。

```
<<Interaction Public Members>>+=
const MediumInterface *mediumInterface = nullptr;
Medium medium = nullptr;
```

=== 3.11.1 表面交互

如前所述，表面上某个特定点的几何信息（通常是通过将光线与表面求交得到的位置）由 #raw("SurfaceInteraction") 表示。有了这一抽象，系统中的大多数部分都可以处理表面上的点，而无须考虑这些点所在几何形状的具体类型。

```
<<SurfaceInteraction Definition>>=
class SurfaceInteraction : public Interaction {
  public:
    <<SurfaceInteraction Public Methods>>
    <<SurfaceInteraction Public Members>>
};
```

除了来自基类 #raw("Interaction") 的点 #raw("p")、表面法线 #raw("n") 和由表面参数化得到的 $(u , v)$ 坐标之外，#raw("SurfaceInteraction") 还存储点 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$ 的参数偏导数，以及表面法线 $∂ bold(n) / ∂ u$ 和 $∂ bold(n) / ∂ v$ 的偏导数。图 3.30 展示了这些值。

```
<<SurfaceInteraction Public Members>>=
Vector3f dpdu, dpdv;
Normal3f dndu, dndv;
```

#figure(
  [
#image("/figures/Geometry_and_Transformations__pha03f31.svg", width: 185.7pt)
  ],
  caption: [图 3.30：点 $upright(p)$ 周围的局部微分几何。表面的参数偏导数 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$ 位于切平面内，但不一定正交。表面法线 $bold(n)$ 由 $∂ upright(p) / ∂ u$ 与 $∂ upright(p) / ∂ v$ 的叉积给出。向量 $∂ bold(n) / ∂ u$ 和 $∂ bold(n) / ∂ v$ 记录了沿表面移动 $u$ 和 $v$ 时表面法线的微分变化。],
  numbering: none,
  gap: 8pt,
)

这种表示隐含地假定形状具有参数化描述，即对于某个范围内的 $(u , v)$ 值，表面上各点由某个函数 $f$ 给出，并满足 $p = f (u , v)$。虽然并非所有形状都满足这一点，但 #raw("pbrt") 所支持的所有形状至少都具有局部参数化描述，因此我们仍将采用参数化表示，因为这一假设在其他地方很有用（例如第 10 章中的纹理抗锯齿）。

#raw("SurfaceInteraction") 构造函数接受用于设置所有这些值的参数。它通过两个偏导数的叉积计算法线。

```
<<SurfaceInteraction Public Methods>>=
SurfaceInteraction(Point3fi pi, Point2f uv, Vector3f wo, Vector3f dpdu,
        Vector3f dpdv, Normal3f dndu, Normal3f dndv, Float time,
        bool flipNormal)
    : Interaction(pi, Normal3f(Normalize(Cross(dpdu, dpdv))), uv, wo, time),
      dpdu(dpdu), dpdv(dpdv), dndu(dndu), dndv(dndv) {
    <<Initialize shading geometry from true geometry>>
    <<Adjust normal based on orientation and handedness>>
}
```

#raw("SurfaceInteraction") 存储第二个表面法线实例以及各种偏导数，用来表示这些量可能经过扰动后的值，例如由凹凸贴图或网格中插值得到的逐顶点法线所生成的值。系统中的某些部分使用这种着色几何，而另一些部分则需要使用原始量。

```
<<SurfaceInteraction Public Members>>+=
struct {
    Normal3f n;
    Vector3f dpdu, dpdv;
    Normal3f dndu, dndv;
} shading;
```

构造函数会将着色几何值初始化为与原始表面几何一致。如果存在着色几何，它通常要到 #raw("SurfaceInteraction") 构造函数执行一段时间之后才会计算出来。稍后定义的 #raw("SetShadingGeometry()") 方法负责更新着色几何。

```
<<Initialize shading geometry from true geometry>>=
shading.n = n;
shading.dpdu = dpdu;
shading.dpdv = dpdv;
shading.dndu = dndu;
shading.dndv = dndv;
```

表面法线对 #raw("pbrt") 有特殊含义：对于封闭形体，它假定法线的朝向指向形体的外侧。当几何体被用作面光源时，默认情况下光只从法线指向的那一侧表面发射，另一侧为黑色。由于法线具有这种特殊含义，#raw("pbrt") 提供了一种让用户反转法线朝向、使其指向相反方向的机制。#raw("pbrt") 输入文件中的 #raw("ReverseOrientation") 指令会将法线翻转到相反的非默认方向。因此，这里需要检查给定的 #raw("Shape") 是否设置了相应的标志，如果设置了，就在此处翻转法线的方向。

然而，还有一个影响法线朝向的因素也必须在此加以考虑。如果某个形体的变换矩阵把对象坐标系的 handedness 从 #raw("pbrt") 默认的左手坐标系切换成了右手坐标系，那么我们也需要相应地翻转法线的朝向。要理解原因，可以考虑缩放矩阵 $bold(S) (1 , 1 , -1)$。我们自然会认为这个缩放会改变法线的方向，但由于我们是通过 $bold(n) = ∂ upright(p) / ∂ u × ∂ upright(p) / ∂ v$ 来计算法线的，

#align(center)[$ mat(delim: #none, align: #left, bold(S) (1 , 1 , -1) frac(∂ upright(p), ∂ u) × bold(S) (1 , 1 , -1) frac(∂ upright(p), ∂ v), = bold(S) (-1 , -1 , 1) (frac(∂ upright(p), ∂ u) × frac(∂ upright(p), ∂ v)); , = bold(S) (-1 , -1 , 1) bold(n); , ≠ bold(S) (1 , 1 , -1) bold(n) .) $]

因此，如果变换切换了坐标系的 handedness，也必须翻转法线的方向，因为这种翻转不会被基于叉积的法线方向计算所体现。调用者传入的一个标志用于指示是否需要进行这种翻转。

```
<<Adjust normal based on orientation and handedness>>=
if (flipNormal) {
    n *= -1;
    shading.n *= -1;
}
```

#raw("pbrt") 还提供了为多边形网格的每个面关联一个整数索引的功能。这一信息用于某些纹理映射操作。一个单独的 #raw("SurfaceInteraction") 构造函数允许指定该索引。

```
<<SurfaceInteraction Public Members>>+=
int faceIndex = 0;
```

当计算出着色坐标系后，会通过 #raw("SetShadingGeometry()") 方法更新 #raw("SurfaceInteraction")。

```
<<SurfaceInteraction Public Methods>>+=
void SetShadingGeometry(Normal3f ns, Vector3f dpdus, Vector3f dpdvs,
        Normal3f dndus, Normal3f dndvs, bool orientationIsAuthoritative) {
    <<Compute shading.n for SurfaceInteraction>>
    <<Initialize shading partial derivative values>>
}
```

在像之前那样执行同样的叉积（并可能翻转法线的朝向）以计算初始着色法线之后，实现接下来会根据需要翻转着色法线或真实的几何法线，使二者位于同一半球。由于着色法线通常只是几何法线的相对较小的扰动，二者理应始终处于同一半球。根据具体上下文，几何法线或着色法线中可能有一个更能权威地指向表面正确的“外侧”，因此调用者会传入一个布尔值，用于决定在需要时应该翻转哪一个。

```
<<Compute shading.n for SurfaceInteraction>>=
shading.n = ns;
if (orientationIsAuthoritative)
    n = FaceForward(n, shading.n);
else
    shading.n = FaceForward(shading.n, n);
```

设置好法线之后，就可以复制各个偏导数了。

```
<<Initialize shading partial derivative values>>=
shading.dpdu = dpdus;
shading.dpdv = dpdvs;
shading.dndu = dndus;
shading.dndv = dndvs;
```

=== 3.11.2 介质交互

如前所述，#raw("MediumInteraction") 类用于表示发生在烟雾、云等散射介质中某一点的交互。

```
<<MediumInteraction Definition>>=
class MediumInteraction : public Interaction {
  public:
    <<MediumInteraction Public Methods>>
    <<MediumInteraction Public Members>>
};
```

与 #raw("SurfaceInteraction") 相比，它在基类 #raw("Interaction") 的基础上几乎没有增加什么内容。唯一的补充是一个 #raw("PhaseFunction")，它描述介质中的粒子如何散射光。相函数和 #raw("PhaseFunction") 类将在 11.3 节中介绍。

```
<<MediumInteraction Public Methods>>=
MediumInteraction(Point3f p, Vector3f wo, Float time, Medium medium,
                  PhaseFunction phase)
    : Interaction(p, wo, time, medium), phase(phase) {}
```

```
<<MediumInteraction Public Members>>=
PhaseFunction phase;
```

== 延伸阅读

DeRose、Goldman 及其合作者曾倡导一种优雅的“无坐标”方法来描述图形学中的向量几何：位置和方向恰好由相对于某个特定坐标系的 $(x , y , z)$ 坐标来表示这一事实被淡化，而点和向量本身会记录它们是以哪个坐标系为基准来表达的（Goldman 1985；DeRose 1989；Mann 等 1997）。这使得软件层能够确保一些常见错误——例如把一个坐标系中的向量与另一个坐标系中的点相加——能够被透明地处理，即先把它们变换到同一坐标系。Geisler 等人（2020）描述了一种相关的方法，他们利用编程语言的类型系统来编码坐标系。在 #raw("pbrt") 中我们没有采用这两种方法，不过当在计算机图形学中处理坐标系时，它们背后的原则非常值得理解并牢记于心。

Schneider 和 Eberly 的 #emph[Geometric Tools for Computer Graphics] 受无坐标方法的影响，对本章主题的讨论深入得多（Schneider 和 Eberly 2003）。书中还充满了对图形学有用的几何算法。关于本章主题的一本经典且更传统的入门书是 Rogers 和 Adams 的 #emph[Mathematical Elements for Computer Graphics]（1990）。不过要注意，该书使用行向量来表示点和向量，这意味着在我们的框架下他们的矩阵需要转置，而且他们是用矩阵右乘点和向量来进行变换 $(upright(p) bold(M))$，而不是像我们那样用矩阵左乘点 $(bold(M) upright(p))$。本章只是简要提及了齐次坐标，但它们是射影几何的基础，许多优雅的算法都建立在其之上。Stolfi 的书是该主题的优秀入门读物（Stolfi 1991）。

关于线性代数和向量几何有很多好书。我们发现 Lang（1986）和 Buck（1978）分别是这两个主题的很好参考。另请参阅 Akenine-Möller 等人的 #emph[Real-Time Rendering]（2018），其中从图形学角度对线性代数进行了扎实的介绍。Ström 等人撰写了一本优秀的在线线性代数书籍 immersivemath.com，其特色是使用交互式图形来阐释关键概念（2020）。

Donnay 的书（1945）对球面三角学给出了简明而完整的介绍。式 (3.6) 中三角形立体角的表达式出自 Van Oosterom 和 Strackee（1983）。

另一种设计向量数学库的思路以 Guennebaud、Jacob 等人（2010）开发的广泛使用的 #emph[eigen] 系统为代表。除了支持 CPU SIMD 向量指令集之外，它还大量使用了 #emph[expression templates]（表达式模板），这是一种 C++ 编程技术，能够在编译期简化和优化向量与矩阵表达式的求值。

关于法向量如何被变换的种种微妙之处，是在 Wallis（1990）和 Turkowski（1990b）的文章发表之后才在图形学界被广泛理解的。

Cigolle 等人（2014）比较了多种紧凑编码单位向量的方法。#raw("OctahedralVector") 中实现的方法出自 Meyer 等人（2010），他们还证明了如果使用 52 位，该表示的精度与归一化的 #raw("Vector3f") 相当。（我们的实现还包含了 Cigolle 等人（2014）提出的一项改进。）它所基于的八面体编码由 Praun 和 Hoppe（2003）提出。

3.8.3 节中的等面积球面映射算法出自 Clarberg（2008）；我们对映射函数的实现源自随该论文发布的高性能 CPU SIMD 实现。它所基于的从正方形到半球的映射由 Shirley 和 Chiu（1997）提出。

#raw("CoordinateSystem()") 中使用的算法基于 Frisvad（2012）首次推导出的方法。我们在实现中采用的旨在提高数值精度的重新表述，由 Duff 等人（2017）和 Max（2017）同时推导得出。#raw("RotateFromTo()") 中实现的算法由 Möller 和 Hughes（1999）提出，其中反射向量的计算根据 Hughes（2021）的方法作了调整。

本章定义的数值稳健的 #raw("AngleBetween()") 函数归功于 Hatch（2003）。

Barequet 和 Elber（2005）给出了一种为多个方向向量计算紧致包围锥的算法。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Akenine-Möller, T., E. Haines, N. Hoffman, A. Peesce, M. Iwanicki, and S. Hillaire. 2018. #emph[Real-Time Rendering] (4th ed.). Boca Raton, FL: CRC Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J. 1990. Transforming axis-aligned bounding boxes. In A. S. Glassner (ed.), #emph[Graphics Gems I], 548–50. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Barequet, G., and G. Elber. 2005. Optimal bounding cones of vectors in three dimensions. #emph[Information Processing Letters] #emph[93] (2), 83–89.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Buck, R. C. 1978. #emph[Advanced Calculus]. New York: McGraw-Hill.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cigolle, Z. H., S. Donow, D. Evangelakos, M. Mara, M. McGuire, and Q. Meyer. 2014. Survey of efficient representations for independent unit vectors. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[3] (2), 1–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Clarberg, P. 2008. Fast equal-area mapping of the (hemi)sphere using SIMD. #emph[Journal of Graphics Tools] #emph[13] (3), 53–68.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[DeRose, T. D. 1989. #emph[A Coordinate-Free Approach to Geometric Programming]. #emph[Math for SIGGRAPH, SIGGRAPH Course Notes \#23.] Also available as Technical Report No. 89-09-16, Department of Computer Science and Engineering, University of Washington, Seattle.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Donnay, J. D. H. 1945. #emph[Spherical Trigonometry after the Cesàro Method]. New York, NY: Interscience Publishers.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Duff, T., J. Burgess, P. Christensen, C. Hery, A. Kensler, M. Liani, and R. Villemin. 2017. Building an orthonormal basis, revisited. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[6] (1), 1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Frisvad, J. R. 2012. Building an orthonormal basis from a 3d unit vector without normalization. #emph[Journal of Graphics Tools] #emph[16] (3), 151–159.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Geisler, D., I. Yoon, A. Kabra, H. He, Y. Sanders, and A. Sampson. 2020. Geometry types for graphics programming. #emph[Proceedings of the ACM on Programming Languages (OOPSLA 2020)] #emph[4], 173:1–25.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Goldman, R. 1985. Illicit expressions in vector algebra. #emph[ACM Transactions on Graphics] #emph[4] (3), 223–43.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Guennebaud, G., B. Jacob, and others. 2010. Eigen v3. http://eigen.tuxfamily.org.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hatch, D. 2003. The right way to calculate stuff. http://www.plunk.org/ hatch/rightway.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hughes, J. F. 2021. Personal communication.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lang, S. 1986. #emph[An Introduction to Linear Algebra]. New York: Springer-Verlag.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Möller, T., and J. Hughes. 1999. Efficiently building a matrix to rotate one vector to another. #emph[Journal of Graphics Tools] #emph[4] (4), 1–4.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mann, S., N. Litke, and T. DeRose. 1997. A coordinate free geometry ADT. #emph[Research Report CS-97-15], Computer Science Department, University of Waterloo.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Max, N. 2017. Improved accuracy when building an orthonormal basis. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[6] (1), 9–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Meyer, Q., J. Süssmuth, G. Sussner, M. Stamminger, and G. Greiner. 2010. On floating-point normal vectors. #emph[Proceedings of the 21st Eurographics Conference on Rendering], 1405–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Praun, E., and Hoppe, H. 2003. Spherical parameterization and remeshing. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2003)] #emph[22] (3), 340–49.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rogers, D. F., and J. A. Adams. 1990. #emph[Mathematical Elements for Computer Graphics]. New York: McGraw-Hill.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schneider, P. J., and D. H. Eberly. 2003. #emph[Geometric Tools for Computer Graphics]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P., and K. Chiu. 1997. A low distortion map between disk and square. #emph[Journal of Graphics Tools] #emph[2] (3), 45–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stolfi, J. 1991. #emph[Oriented Projective Geometry]. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ström, J., K. Åström, and T. Akenine-Möller. 2020. Immersive linear algebra. immersivemath.com.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Turkowski, K. 1990b. Properties of surface-normal transformations. In A. S. Glassner (ed.), #emph[Graphics Gems I], 539–47. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Van Oosterom, A., and J. Strackee. 1983. The solid angle of a plane triangle. #emph[IEEE Transactions on Biomedical Engineering] #emph[BME-30] (2), 125–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wallis, B. 1990. Forms, vectors, and transforms. In A. S. Glassner (ed.), #emph[Graphics Gems I], 533–38. San Diego: Academic Press.]]

#v(0.25em)

== 习题

+ 利用问题的对称性，寻找一种更高效的方法来变换轴对齐包围盒：由于八个角点都是三个轴对齐基向量与某一个角点的线性组合，因此可以比本书介绍的方法更高效地求出它们变换后的包围盒（Arvo 1990）。

+ 除了盒体之外，还可以利用许多非正交平板的交集来计算更紧致的物体包围体。扩展 #raw("pbrt") 中的包围盒表示，使用户能够指定由任意平板组成的包围体。

+ #raw("DirectionCone::BoundSubtendedDirections()") 方法首先找到一个包围 #raw("Bounds3f") 的球体，再求出该球体所张成的方向范围，以此来限定 #raw("Bounds3f") 从给定参考点所张成的方向。虽然这能给出有效的包围范围，但不一定是可能得到的最小范围。请推导一种直接作用于包围盒的改进算法，更新 #raw("BoundSubtendedDirections()") 的实现，并渲染使用该方法的场景（例如，使用 #raw("BVHLightSampler") 对光源进行采样的场景）。运行时间和图像质量会受到怎样的影响？能否找到一个能从这一改动中显著获益的场景？

+ 修改 #raw("pbrt")，使其像变换 #raw("Vector3f")s 一样变换 #raw("Normal3f")s，并构造一个会因这一错误而明显渲染出错误图像的场景。（完成后别忘了在源代码副本中撤销这一改动！）


