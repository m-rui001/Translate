// C Processing the Scene Description
#import "../cetz_figs.typ": *
= 附录 C 处理场景描述

在本书开头 1.3.2 节对 #raw("pbrt") 的 #raw("main()") 函数的讨论中，我们曾写道：在处理完命令行参数之后，场景描述会被解析并转换为相应的 #raw("Shape")、#raw("Light")、#raw("Material") 等。此后，在讨论这些类的实现时，我们并未关心它们何时被创建，或者其构造函数的参数值来自何处。本附录将填补这一空白，解释从人类可读的场景描述文件到内存中相应 C++ 对象的路径。

场景描述的处理分为三个阶段，本附录的后续各节将依次描述每个阶段：

- 解析描述场景的文本文件格式。文件中的每条语句都会导致在某个 #raw("ParserTarget") 类实现中调用相应的方法。

- 一个实现了 #raw("ParserTarget") 接口的 #raw("BasicSceneBuilder") 类实例，在文件被解析时跟踪诸如当前材质和变换矩阵之类的图形状态。对于场景中的每个实体（相机、每个光源和形状等），它会生成一个表示该实体及其参数的对象。

- 一个 #raw("BasicScene") 实例收集由 #raw("BasicSceneBuilder") 生成的对象，并创建用于渲染的相应对象类型。



一旦 #raw("BasicScene") 完成，它会被传递给 #raw("RenderCPU()") 或 #raw("RenderWavefront()") 函数（视情况而定）。这些函数随后会创建它们将用于渲染的场景的最终表示。对于大多数类型的场景对象（例如 #raw("Sampler")），两者都会调用一个 #raw("BasicScene") 方法，该方法返回与场景描述中所指定内容相对应的对象。这两个函数在如何表示可求交的场景几何方面有所不同。在 #raw("RenderCPU()") 中以及波前渲染器在 CPU 上运行时，使用第 7 章定义的图元和加速结构来表示它。而在 GPU 渲染时，形状会被转换为 GPU 光线追踪 API 所期望的表示。

== C.1 词法分析与解析

有两个函数暴露了 #raw("pbrt") 的场景解析能力：一个接受一个或多个要依次处理的文件名，另一个接受一个包含场景描述的字符串。#raw("pbrt") 的所有解析代码位于文件 #raw("parser.h") 和 #raw("parser.cpp") 中。

```
<<Scene Parsing Declarations>>=
void ParseFiles(ParserTarget *target,
                pstd::span<const std::string> filenames);
void ParseString(ParserTarget *target, std::string str);
```

解析函数并不直接返回表示已解析场景的对象，而是调用所提供的 #raw("ParserTarget") 的方法来传达它们所发现的内容。#raw("ParserTarget") 是一个抽象接口类，定义了近 40 个纯虚函数，每个函数对应 #raw("pbrt") 场景描述文件中的一条语句。

```
<<ParserTarget Definition>>=
class ParserTarget {
  public:
    <<ParserTarget Interface>>
  protected:
    <<ParserTarget Protected Methods>>
};
```

例如，给定如下语句

```
Scale 2 2 4
```

在场景描述文件中，解析代码会调用其 #raw("ParserTarget") 的 #raw("Scale()") 方法。

```
<<ParserTarget Interface>>=
virtual void Scale(Float sx, Float sy, Float sz, FileLoc loc) = 0;
```

所提供的 #raw("FileLoc") 会记录相应语句在文件中的位置。如果它被传递给 #raw("Warning()")、#raw("Error()") 和 #raw("ErrorExit()") 函数，所产生的消息会包含这一信息，从而便于用户修正场景文件中的错误。

```
<<FileLoc Definition>>=
struct FileLoc {
    std::string_view filename;
    int line = 1, column = 0;
};
```

将 #raw("ParserTarget") 指定为抽象基类，使得在解析 #raw("pbrt") 场景描述时可以轻松完成各种任务。例如，有一个 #raw("ParserTarget") 接口的 #raw("FormattingParserTarget") 实现，它能够以格式化的方式输出场景文件，并能将场景文件从 #raw("pbrt") 的早期版本升级为符合当前实现语法的格式。（本书不再进一步介绍 #raw("FormattingParserTarget")。）第 C.2 节将介绍 #raw("BasicSceneBuilder") 类，它同样继承自 #raw("ParserTarget")，并构建所解析场景的内存表示。

#raw("pbrt") 的场景描述很容易转换为词元。#footnote[有关用于描述 #raw("pbrt") 场景的文本文件格式的更多信息，请参见 #emph[pbrt.org] 网站。] 其主要特性如下：

- 各个词元之间以空白字符分隔。

- 字符串使用双引号界定。

- 可以使用方括号指定一维值数组：#raw("[ ]")。

- 注释以井号字符 #raw("#") 开始，并一直延续到当前行末尾。



本书正文中没有收录 #raw("pbrt") 的直接词元化器。（其实现见 #raw("parser.h") 和 #raw("parser.cpp") 中的 #raw("Tokenizer") 类。）

给定词元流后，下一项任务是解析它们。有些场景文件语句具有固定格式（例如 #raw("Scale")，它要求后面跟随三个数值）。对于这类语句，解析器具有固定的逻辑，用来查找预期数量的值并检查它们的类型是否正确；如果不符合要求，就发出错误消息。其他语句则接受由命名参数及其值组成的列表：

```
Shape "sphere" "float radius" 10 "float zmin" 0
```

解析器将这类命名参数列表编码到 #raw("ParsedParameterVector") 类的实例中，再将这些实例传递给 #raw("ParserTarget") 接口方法。例如，#raw("Shape()") 接口方法的签名如下：

```
<<ParserTarget Interface>>+=
virtual void Shape(const std::string &name,
                   ParsedParameterVector params, FileLoc loc) = 0;
```

有人可能会问：为什么要使用自定义实现来对文件进行词元化和解析，而不使用 #raw("flex")、#raw("bison") 或 #raw("antlr") 这样的词法分析器和语法分析器生成器？事实上，#raw("pbrt") 的早期版本确实使用过 #raw("flex") 和 #raw("bison")。然而，在研究 #raw("pbrt") 加载数 GB 大小的场景描述文件时的性能，以渲染迪士尼的 #emph[Moana Island] 场景（Walt Disney Animation Studios 2018）时，我们发现相当大一部分执行时间都花在了解析机制上。用自定义实现替换系统的这一部分后，解析性能得到了显著提升。不使用这些工具的另一个好处是，无需确保它们已安装，从而更容易在各种系统上构建 #raw("pbrt")。

#raw("ParsedParameterVector") 使用 #raw("InlinedVector") 存储参数向量；在通常只有少量参数的情况下，这避免了使用 #raw("std::vector") 所带来的动态分配性能开销。

```
<<ParsedParameterVector Definition>>=
using ParsedParameterVector = InlinedVector<ParsedParameter *, 8>;
```

```
<<ParsedParameter Definition>>=
class ParsedParameter {
  public:
    <<ParsedParameter Public Methods>>
    <<ParsedParameter Public Members>>
};
```

#raw("ParsedParameter") 以字符串形式提供参数的类型和名称，以及该参数在场景描述文件中的位置。对于上面球体示例中的第一个参数，#raw("type") 会存储“float”，而 #raw("name") 会存储“radius”。请注意，解析器不会尝试验证类型是否有效，也不会验证相应语句是否使用了该参数名；这些检查会在后续处理中完成。

```
<<ParsedParameter Public Members>>=
std::string type, name;
FileLoc loc;
```

参数值以四种格式之一提供，分别对应场景描述文件中用于参数值的基本类型。（像 #raw("point3") 这样的高级参数类型的值，随后会根据相应的基本类型构造。）在每个提供的 #raw("ParsedParameter") 中，以下向量中恰好有一个非空。

和前面一样，解析器不会尝试验证这些内容。例如，如果用户为类型为“float”的参数提供了字符串值，那么这些值会原样放入 #raw("strings") 中，而不会引发任何错误（暂时如此）。

```
<<ParsedParameter Public Members>>+=
pstd::vector<Float> floats;
pstd::vector<int> ints;
pstd::vector<std::string> strings;
pstd::vector<uint8_t> bools;
```

这里提供 #raw("lookedUp") 成员变量，供与提取参数值相关的代码使用。如果任何已提供的参数实际上未被 #raw("pbrt") 使用，就可以很容易地发出错误消息；这通常意味着参数名拼写错误或其他用户错误。

```
<<ParsedParameter Public Members>>+=
mutable bool lookedUp = false;
```

这里不再讨论 #raw("ParserTarget") 接口中的其余方法，不过在第 C.2.3 和 C.2.4 节实现这些方法的 #raw("BasicSceneBuilder") 方法中，我们还会看到其中更多内容。

== C.2 管理场景描述

#raw("pbrt") 的场景描述文件允许用户指定各种属性，这些属性随后会应用于场景中后续对象的定义。当前材质就是一个例子。一旦设置了当前材质，所有后续形状都会被赋予该材质，直到材质发生改变。除了材质之外，当前变换矩阵、RGB 色彩空间、面光源规格以及当前介质也会以类似方式维护。我们将这类信息统称为#emph[图形状态]。跟踪图形状态的好处是，无需为场景描述中的每个形状都指定材质；但这也要求场景处理代码在解析场景描述时持续跟踪当前图形状态。

管理这种图形状态是 #raw("BasicSceneBuilder") 的主要任务，它实现了 #raw("ParserTarget") 定义的接口。其实现位于文件 #raw("scene.h") 和 #raw("scene.cpp") 中。在开始解析场景描述时，会分配一个初始的 #raw("BasicSceneBuilder")。通常，它负责管理所提供场景描述文件的图形状态。不过，#raw("pbrt") 的场景描述格式支持一条 #raw("Import") 指令，表示某个文件可以与包含该指令的文件并行解析。（#raw("Import") 实际上会丢弃导入文件结束时对图形状态所做的任何更改，因此当前文件的解析可以继续并发进行，而不必等待导入文件。）每个导入文件都会分配一个新的 #raw("BasicSceneBuilder")；它会在开始解析前复制当前图形状态。

```
<<BasicSceneBuilder Definition>>=
class BasicSceneBuilder : public ParserTarget {
  public:
    <<BasicSceneBuilder Public Methods>>
  private:
    <<BasicSceneBuilder::GraphicsState Definition>>
    <<BasicSceneBuilder Private Methods>>
    <<BasicSceneBuilder Private Members>>
};
```

场景中的实体被完整指定后，会被传递给 #raw("BasicScene") 类的一个实例，该类将在下一节中介绍。当使用多个 #raw("BasicSceneBuilder")s 并行执行解析时，它们会共享同一个 #raw("BasicScene")。

```
<<BasicSceneBuilder Private Members>>=
BasicScene *scene;
```

除了存储指向 #raw("BasicScene") 的指针之外，#raw("BasicSceneBuilder") 的构造函数还会设置一些默认值；例如，如果场景描述中没有指定相机，就会使用一个基本的 90 度透视相机。这里没有收录用于设置这些值的代码片段。

```
<<BasicSceneBuilder Method Definitions>>=
BasicSceneBuilder::BasicSceneBuilder(BasicScene *scene)
    : scene(scene) {
    <<Set scene defaults>>
}
```

#raw("pbrt") 场景描述由 #raw("WorldBegin") 语句划分为多个部分。在遇到 #raw("WorldBegin") 之前，可以指定全局渲染选项，包括相机、胶片、采样器和积分器，但还不能指定形状、光源、纹理和材质。在 #raw("WorldBegin") 之后，情况完全相反：相机规格等内容已经固定，而场景的其余部分则可以开始指定。有些场景描述语句，例如修改当前变换或指定参与介质的语句，在两种上下文中都允许使用。

这种信息分离有助于简化渲染器的实现。例如，考虑一个会自行细分为三角形的样条曲面片形状。该形状可以根据它在屏幕上覆盖的面积来计算三角形的大小。如果在创建该形状时，相机位置和图像分辨率已经固定，那么它就可以在创建时立即完成细分。

一个枚举用于记录当前正在指定场景描述的哪一部分。这里未包含的两个宏 #raw("VERIFY_OPTIONS()") 和 #raw("VERIFY_WORLD()") 会将当前块与预期块进行比较，如果二者不匹配就报告错误。

```
<<BasicSceneBuilder Private Members>>+=
enum class BlockState { OptionsBlock, WorldBlock };
BlockState currentBlock = BlockState::OptionsBlock;
```

=== C.2.1 场景实体

在进一步介绍 #raw("BasicSceneBuilder") 的工作方式之前，我们先说明其输出形式：它是对解析后场景的一种高级表示。在这种表示中，场景中的所有对象都由各种 #raw("*Entity") 类表示。

其中最简单的是 #raw("SceneEntity")；它记录实体的名称（例如胶片的“rgb”或“gbuffer”）、相关语句在场景描述文件中的位置，以及用户提供的所有参数。它用于胶片、采样器、积分器、像素滤波器和加速结构，同时也用作其他一些场景实体类型的基类。

```
<<SceneEntity Definition>>=
struct SceneEntity {
    <<SceneEntity Public Methods>>
    <<SceneEntity Public Members>>
};
```

所有场景实体对象都对其字符串成员变量使用 #raw("InternedString")，以便在字符串重复出现时节省内存。（这种情况很常见，包括“trianglemesh”这类常用的形状名称，以及被反复使用的对象实例名称。）

```
<<SceneEntity Public Members>>=
InternedString name;
FileLoc loc;
ParameterDictionary parameters;
```

在 #raw("SceneEntity") 中定义为公有静态成员的单个 #raw("InternCache")，负责系统这一部分中的所有字符串驻留。

```
<<SceneEntity Public Members>>+=
static InternCache<std::string> internedStrings;
```

其他实体类型包括 #raw("CameraSceneEntity")、#raw("LightSceneEntity")、#raw("TextureSceneEntity")、#raw("MediumSceneEntity")、#raw("ShapeSceneEntity") 和 #raw("AnimatedShapeSceneEntity")，它们的作用都不言自明。此外还有一个表示实例定义的 #raw("InstanceDefinitionSceneEntity")，以及一个表示实例定义使用处的 #raw("InstanceSceneEntity")。正文中不再给出这些类的定义，因为根据源代码中的定义很容易理解它们。

=== C.2.2 参数字典

大多数场景实体对象都保存着来自场景描述文件的相关参数列表。虽然 #raw("ParsedParameter") 是一种便于解析器生成的表示，但它不具备检查参数有效性或便捷提取参数值的能力。为此，#raw("ParameterDictionary") 为由 #raw("ParsedParameter") 构成的向量赋予了语义并提供了便利。因此，#raw("SceneEntity::parameters") 所使用的类正是它。

```
<<ParameterDictionary Definition>>=
class ParameterDictionary {
  public:
    <<ParameterDictionary Public Methods>>
  private:
    <<ParameterDictionary Private Methods>>
    <<ParameterDictionary Private Members>>
};
```

它的构造函数同时接受一个 #raw("ParsedParameterVector") 和一个 #raw("RGBColorSpace")，后者定义所有 RGB 值参数的颜色空间。

```
<<ParameterDictionary Public Methods>>=
ParameterDictionary(ParsedParameterVector params,
                    const RGBColorSpace *colorSpace);
```

它直接保存传入的 #raw("ParsedParameterVector")；构造函数不会对其进行任何预处理，例如按名称对参数排序或验证参数是否有效。这意味着，下面那些查找参数值的方法在参数总数上的时间复杂度为 $O (n)$。实际使用时参数数量很少，因此这种低效并不成问题。

```
<<ParameterDictionary Private Members>>=
ParsedParameterVector params;
const RGBColorSpace *colorSpace = nullptr;
```

一个 #raw("ParameterDictionary") 可以保存十一种类型的参数：布尔值、整数、浮点值、点（二维和三维）、向量（二维和三维）、法线、光谱、字符串，以及多个 #raw("Texture") 的名称，这些名称被用作 #raw("Material") 和其他 #raw("Texture") 的参数。下面将会用到这些类型的枚举。

```
<<ParameterType Definition>>=
enum class ParameterType {
    Boolean,  Float,    Integer,  Point2f, Vector2f, Point3f,
    Vector3f, Normal3f, Spectrum, String,  Texture
};
```

对于每种参数类型，都有一个用于查找具有单个数据值的参数的方法。下面列出其中几个方法的声明：

```
<<ParameterDictionary Public Methods>>+=
Float GetOneFloat(const std::string &name, Float def) const;
int GetOneInt(const std::string &name, int def) const;
bool GetOneBool(const std::string &name, bool def) const;
std::string GetOneString(const std::string &name,
                         const std::string &def) const;
```

这些方法都接受参数名称和一个默认值。如果找不到该参数，就返回默认值。这使得编写如下初始化代码变得很容易：

```
Point3f center = params.GetOnePoint3f("center", Point3f(0, 0, 0));
```

其他类型的单值查找方法形式相同，因此这里不再列出它们的声明。

相反，如果调用代码希望检测参数缺失并报告错误，就应改用相应的参数数组查找方法；如果参数不存在，该方法会返回空向量。（这些方法将在几页后介绍。）

对于表示光谱分布的参数，必须指明该光谱表示的是照明体、取值限定在 0 到 1 之间的反射率，还是任意光谱分布（例如散射系数）。相应地，如果参数是使用 RGB 颜色指定的，那么返回的 #raw("Spectrum") 会使用 #raw("RGBIlluminantSpectrum")、#raw("RGBAlbedoSpectrum") 或 #raw("RGBUnboundedSpectrum") 中恰当的一个。

```
<<ParameterDictionary Public Methods>>+=
Spectrum GetOneSpectrum(const std::string &name,
    Spectrum def, SpectrumType spectrumType, Allocator alloc) const;
```

```
<<SpectrumType Definition>>=
enum class SpectrumType { Illuminant, Albedo, Unbounded };
```

参数查找方法利用了 C++ 类型特征。类型特征可以为特定类型关联额外信息，而这些信息随后可以通过模板在编译期访问。这种方法使查找方法的实现非常简洁。这里将讨论针对 #raw("Point3f") 值参数的相应实现，其他类型的实现与之类似。

#raw("GetOnePoint3f()") 的实现只需一行代码，即可将请求转发给 #raw("lookupSingle()") 方法。

```
<<ParameterDictionary Method Definitions>>=
Point3f ParameterDictionary::GetOnePoint3f(const std::string &name,
                                           Point3f def) const {
    return lookupSingle<ParameterType::Point3f>(name, def);
}
```

仅凭下面这个 #raw("lookupSingle()") 方法的签名，就已经涉及基于模板的类型信息。#raw("lookupSingle()") 本身是一个模板方法，以 #raw("ParameterType") 枚举的一个实例作为模板参数。进一步可以看到，另一个尚未定义的模板类 #raw("ParameterTypeTraits") 应当提供类型 #raw("ReturnType")；#raw("lookupSingle") 的返回类型和传入的默认值都使用该类型。

```
<<ParameterDictionary Method Definitions>>+=
template <ParameterType PT>
typename ParameterTypeTraits<PT>::ReturnType
ParameterDictionary::lookupSingle(const std::string &name,
        typename ParameterTypeTraits<PT>::ReturnType defaultValue) const {
    <<Search params for parameter name>>
    return defaultValue;
}
```

#raw("ParameterType") 枚举中的每种参数类型都有一个 #raw("ParameterTypeTraits") 模板特化。下面是针对 #raw("Point3f") 的特化：

```
<<Point3f ParameterTypeTraits Definition>>=
template <>
struct ParameterTypeTraits<ParameterType::Point3f> {
    <<ParameterType::Point3f Type Traits>>
};
```

所有特化都为 #raw("ReturnType") 提供类型定义。自然，#raw("ParameterType::Point3f") 特化将 #raw("Point3f") 用作 #raw("ReturnType")。

```
<<ParameterType::Point3f Type Traits>>=
using ReturnType = Point3f;
```

类型特征还提供每种类型的字符串名称。

```
<<ParameterType::Point3f Type Traits>>+=
static constexpr char typeName[] = "point3";
```

随后，参数搜索不仅会检查指定的参数名称，还会检查类型字符串是否匹配。

```
<<Search params for parameter name>>=
using traits = ParameterTypeTraits<PT>;
for (const ParsedParameter *p : params) {
    if (p->name != name || p->type != traits::typeName)
        continue;
    <<Extract parameter values from p>>
    <<Issue error if an incorrect number of parameter values were provided>>
    <<Return parameter values as ReturnType>>
}
```

每个类型特征模板特化中的 #raw("static") #raw("GetValues()") 方法，都会返回对 #raw("floats")、#raw("ints")、#raw("strings") 或 #raw("bools") 这几个 #raw("ParsedParameter") 成员变量之一的引用。注意，使用 #raw("auto") 声明 #raw("values")，可以使 #raw("lookupSingle()") 中的这段代码适用于其中任何一种。

```
<<Extract parameter values from p>>=
const auto &values = traits::GetValues(*p);
```

对于 #raw("Point3f") 参数，参数值为浮点数。

```
<<ParameterType::Point3f Type Traits>>+=
static const auto &GetValues(const ParsedParameter &param) {
    return param.floats;
}
```

另一个特征 #raw("nPerItem") 给出了与每个参数相关联的单个值的数量。除了可用于在 #raw("GetOne*()") 方法中检查所提供值的数量是否正确之外，这个值还会在解析参数值数组时使用。

```
<<Issue error if an incorrect number of parameter values were provided>>=
if (values.empty())
    ErrorExit(&p->loc, "No values provided for parameter \"%s\".", name);
if (values.size() != traits::nPerItem)
    ErrorExit(&p->loc, "Expected %d values for parameter \"%s\".",
              traits::nPerItem, name);
```

每个 #raw("Point3f") 需要三个值。

```
<<ParameterType::Point3f Type Traits>>+=
static constexpr int nPerItem = 3;
```

最后，类型特征特化中的 #raw("static") #raw("Convert()") 方法负责将原始值转换为返回的参数类型。此时，还会记录该参数确实已被使用。

```
<<Return parameter values as ReturnType>>=
p->lookedUp = true;
return traits::Convert(values.data(), &p->loc);
```

#raw("Convert()") 方法从给定位置开始，将参数值转换为返回类型。返回数组时，每返回一个数组元素就调用一次该方法，并且每次调用后都按类型特征的 #raw("nPerItem") 值递增指针。当前的 #raw("FileLoc") 也会传给该方法，以便在需要时报告错误。

```
<<ParameterType::Point3f Type Traits>>+=
static Point3f Convert(const Float *f, const FileLoc *loc) {
    return Point3f(f[0], f[1], f[2]);
}
```

通过类型特征（type traits）来实现参数查找方法，比直接逐个实现要复杂一些。不过，这种做法的优点在于，每增加一种参数类型实际上只需定义一个合适的 #raw("ParameterTypeTraits") 特化，而这只是几行代码。此外，这些额外的代码大多是声明式的，相比多个相互独立的参数处理逻辑实现，更容易验证其正确性。

第二组参数查找函数返回一个值数组。如果找不到该参数，则返回空向量，因此调用者无需提供默认值。下面是其中几个函数的声明。其余的与之等价，只是 #raw("GetSpectrumArray()") 还接受一个 #raw("SpectrumType") 和一个 #raw("Allocator")，用于分配任何返回的 #raw("Spectrum") 值。

```
<<ParameterDictionary Public Methods>>+=
std::vector<Float> GetFloatArray(const std::string &name) const;
std::vector<int> GetIntArray(const std::string &name) const;
std::vector<uint8_t> GetBoolArray(const std::string &name) const;
```

我们不会在这里给出任何数组查找方法的实现，也不会给出其他参数类型的类型特征。需要指出的是，与 #raw("Spectrum") 参数对应的方法比其他方法更复杂，因为光谱分布可以通过多种不同方式指定，包括 RGB 颜色、黑体发射温度，以及存储在文件中的光谱分布；详见源代码。

最后，由于用户可能会在场景描述文件中拼错参数名，#raw("ParameterDictionary") 还提供了一个 #raw("ReportUnused()") 函数，如果存在从未被查找过的参数，就会报告错误；其假设是这种情况下用户提供了错误的参数。（该检查基于 #raw("ParsedParameter::lookedUp") 成员变量的值。）

```
<<ParameterDictionary Public Methods>>+=
void ReportUnused() const;
```

=== C.2.3 图形状态追踪

#raw("BasicSceneBuilder") 管理的所有图形状态都存储在一个 #raw("GraphicsState") 类的实例中。

```
<<BasicSceneBuilder::GraphicsState Definition>>=
struct GraphicsState {
    <<GraphicsState Public Methods>>
    <<GraphicsState Public Members>>
};
```

一个 #raw("GraphicsState") 实例保存在一个成员变量中。

```
<<BasicSceneBuilder Private Members>>+=
GraphicsState graphicsState;
```

在场景描述文件中遇到修改图形状态的语句时，通常没有太多事情要做。例如，下面是解析到 #raw("ReverseOrientation") 语句时所调用方法的实现。该语句只在 world 块中有效，因此在更新图形状态对应变量之前会先检查这一状态。

```
<<BasicSceneBuilder Method Definitions>>+=
void BasicSceneBuilder::ReverseOrientation(FileLoc loc) {
    VERIFY_WORLD("ReverseOrientation");
    graphicsState.reverseOrientation = !graphicsState.reverseOrientation;
}
```

```
<<GraphicsState Public Members>>=
bool reverseOrientation = false;
```

当前 RGB 色彩空间既可以在 world 块中指定，也可以在 options 块中指定，因此在相应方法中无需检查 #raw("currentBlock") 的值。

```
<<BasicSceneBuilder Method Definitions>>+=
void BasicSceneBuilder::ColorSpace(const std::string &name, FileLoc loc) {
    if (const RGBColorSpace *cs = RGBColorSpace::GetNamed(name))
        graphicsState.colorSpace = cs;
    else
        Error(&loc, "%s: color space unknown", name);
}
```

```
<<GraphicsState Public Members>>+=
const RGBColorSpace *colorSpace = RGBColorSpace::sRGB;
```

其他许多与图形状态管理相关的方法实现同样简单，因此下面我们只列出其中几个有意思的。

==== 管理变换

#emph[当前变换矩阵]（CTM）是图形状态中被广泛使用的一部分。CTM 初始为单位矩阵，在场景描述文件中会被 #raw("Translate") 和 #raw("Scale") 之类的语句修改。当定义形状、光源等对象时，CTM 给出了它们的对象坐标系与世界空间之间的变换。

当前变换矩阵实际上是一对变换矩阵，每个矩阵指定某一特定时刻的变换。如果二者不同，则它们描述的是一个动画变换。系统提供了许多方法来修改其中一个或两个 CTM，以及指定与每个矩阵相关联的时间。

#raw("GraphicsState") 将这两个 CTM 存储在一个 #raw("ctm") 成员变量中。它们由一个 #raw("TransformSet") 表示，这是一个简单的工具类，存储一个变换数组并提供一些管理它们的例程。其方法包括用于索引 #raw("Transform") 的 #raw("operator[]")、返回其逆变换 #raw("TransformSet") 的 #raw("Inverse()") 方法，以及指示两个 #raw("Transform") 是否彼此不同的 #raw("IsAnimated()")。

#raw("activeTransformBits") 成员变量是一个位向量，指示哪些 CTM 处于活动状态；当调用与变换相关的 API 时，活动的 #raw("Transform") 会被更新，而其余的保持不变。这一机制允许用户有选择地修改 CTM，从而定义动画变换。

```
<<GraphicsState Public Members>>+=
TransformSet ctm;
uint32_t activeTransformBits = AllTransformsBits;
```

```
<<BasicSceneBuilder Private Members>>+=
static constexpr int StartTransformBits = 1 << 0;
static constexpr int EndTransformBits = 1 << 1;
static constexpr int AllTransformsBits = (1 << MaxTransforms) - 1;
```

目前只支持两个变换。本附录末尾的一道习题就基于放宽这一限制。

```
<<MaxTransforms Definition>>=
constexpr int MaxTransforms = 2;
```

当场景描述中指定了对当前变换的修改时，所调用的方法都很简单。由于 CTM 同时用于渲染选项和场景描述两个部分，因此在这些方法中无需检查 #raw("currentBlock") 的值。下面是为 #raw("Identity") 语句调用的方法，它将 CTM 设置为单位变换。

```
<<BasicSceneBuilder Method Definitions>>+=
void BasicSceneBuilder::Identity(FileLoc loc) {
    graphicsState.ForActiveTransforms(
        [](auto t) { return pbrt::Transform(); });
}
```

#raw("ForActiveTransforms()") 是一个便捷方法，它封装了确定哪些 CTM 处于活动状态的逻辑，并将它们的当前值传递给一个由调用者提供的、返回更新后变换的函数。

```
<<GraphicsState Public Methods>>=
template <typename F>
void ForActiveTransforms(F func) {
    for (int i = 0; i < MaxTransforms; ++i)
        if (activeTransformBits & (1 << i)) ctm[i] = func(ctm[i]);
}
```

#raw("Translate()") 将指定的平移变换后乘到活动的 CTM 上。

```
<<BasicSceneBuilder Method Definitions>>+=
void BasicSceneBuilder::Translate(Float dx, Float dy, Float dz,
                                  FileLoc loc) {
    graphicsState.ForActiveTransforms(
        [=](auto t) { return t * pbrt::Translate(Vector3f(dx, dy, dz)); });
}
```

其余的变换方法定义方式类似，因此我们不再在此展示它们的定义。

#raw("RenderFromObject()") 是一个便捷方法，它返回指定变换索引的从对象到渲染空间的变换。例如，在指定一个形状时会调用它。在 world 定义块中，CTM 给出的是从对象到世界空间的变换，但由于 #raw("pbrt") 是在一个单独定义的渲染坐标系中进行渲染计算的（参见 5.1.1 节），因此必须包含从世界空间到渲染空间的变换才能得到完整变换。

```
<<BasicSceneBuilder Private Methods>>=
class Transform RenderFromObject(int index) const {
    return pbrt::Transform((renderFromWorld *
                            graphicsState.ctm[index]).GetMatrix());
}
```

当在场景描述中指定相机时，CTM 给出的是从世界空间到相机空间的变换。因此，#raw("renderFromWorld") 是在 #raw("BasicSceneBuilder::Camera()") 方法（此处未列出）中通过对相机调用 #raw("CameraTransform::RenderFromWorld()") 方法并传入其 #raw("CameraTransform") 来设置的。

```
<<BasicSceneBuilder Private Members>>+=
class Transform renderFromWorld;
```

#raw("RenderFromObject") 的另一个版本返回一个同时包含两个变换的 #raw("AnimatedTransform")。

```
<<BasicSceneBuilder Private Methods>>+=
AnimatedTransform RenderFromObject() const {
    return {RenderFromObject(0), graphicsState.transformStartTime,
            RenderFromObject(1), graphicsState.transformEndTime};
}
```

#raw("GraphicsState") 还维护着所指定变换的起始时间和结束时间。

```
<<GraphicsState Public Members>>+=
Float transformStartTime = 0, transformEndTime = 1;
```

与 #raw("Transform") 相关的最后一个问题是最小化其存储开销。在使用 32 位 #raw("float") 作为 #raw("pbrt") 的 #raw("Float") 类型的常见情况下，每个 #raw("Transform") 类实例占用 128 字节内存。由于同一个变换可能被应用到场景中的许多对象上，因此尽可能为所有对象复用同一个 #raw("Transform") 是值得的。#raw("InternCache") 类就是为完成这一任务而设计的，它为传递给其 #raw("Lookup()") 方法的每个唯一变换分配并存储一个 #raw("Transform")。这样一来，像 #raw("Shape") 实现这样的类就可以只存储一个 #raw("const Transform *") 而不是完整的 #raw("Transform")，从而节省内存。

```
<<BasicSceneBuilder Private Members>>+=
InternCache<class Transform> transformCache;
```

==== 层次化图形状态

在指定场景时，能够对图形状态做一组修改、实例化一些场景对象、然后再回滚到较早的图形状态，是很有用的。例如，用户可能想指定一个基础变换来将汽车模型放置到场景中，然后使用相对于该初始变换的额外变换来放置车轮、座椅等。实现这一点的一种便捷方式是使用一个保存的 #raw("GraphicsState") 对象栈：用户可以指定将当前图形状态复制并压入栈中，之后再指定用栈顶的状态替换当前状态。

该栈由 #raw("pbrt") 的场景描述文件中的 #raw("AttributeBegin") 和 #raw("AttributeEnd") 语句管理。前者保存当前的图形状态，后者恢复最近保存的状态。因此，场景描述文件中可能包含如下内容：

```
Material "diffuse"
AttributeBegin
  Material "dielectric"
  Translate 5 0 0
  Shape "sphere" "float radius" [ 1 ]
AttributeEnd
Shape "sphere" "float radius" [ 1 ]
```

第一个球体受该平移影响，并绑定到电介质材质；第二个球体是漫反射材质，且未经过平移。

#raw("BasicSceneBuilder") 为该栈维护一个由 #raw("GraphicsState") 组成的 #raw("vector")。

```
<<BasicSceneBuilder Method Definitions>>+=
void BasicSceneBuilder::AttributeBegin(FileLoc loc) {
    VERIFY_WORLD("AttributeBegin");
    pushedGraphicsStates.push_back(graphicsState);
}
```

```
<<BasicSceneBuilder Private Members>>+=
std::vector<GraphicsState> pushedGraphicsStates;
```

#raw("AttributeEnd()") 方法还会检查栈是否为空；如果此前没有与之匹配的 #raw("AttributeBegin()") 调用，就报告错误。

```
<<BasicSceneBuilder Method Definitions>>+=
void BasicSceneBuilder::AttributeEnd(FileLoc loc) {
    VERIFY_WORLD("AttributeEnd");
    <<Issue error on unmatched AttributeEnd>>
graphicsState = std::move(pushedGraphicsStates.back());
    pushedGraphicsStates.pop_back();
}
```

=== C.2.4 创建场景元素

场景中的实体一旦完整指定，#raw("BasicSceneBuilder") 就会将其规格传递给 #raw("BasicScene")。因此，即使场景描述的其余部分仍在解析，也可以立即开始构建用于渲染的相关对象。为简洁起见，本节和 C.3 节只讨论这一过程如何应用于 #raw("Sampler") 以及表示参与介质的 #raw("Medium") 对象。（这两者足以代表其余场景对象的处理方式。）

解析场景描述中的 #raw("Sampler") 语句时，解析器会调用下面的 #raw("Sampler()") 方法。这里只需记录采样器的名称和参数；由于后续的场景描述语句可能通过 #raw("Sampler") 更改采样器，因此不应立即将其传递给 #raw("BasicScene")。

```
<<BasicSceneBuilder Method Definitions>>+=
void BasicSceneBuilder::Sampler(const std::string &name,
        ParsedParameterVector params, FileLoc loc) {
    ParameterDictionary dict(std::move(params), graphicsState.colorSpace);
    VERIFY_OPTIONS("Sampler");
    sampler = SceneEntity(name, std::move(dict), loc);
}
```

#raw("BasicSceneBuilder") 将该采样器的一个 #raw("SceneEntity") 保存在成员变量中，直到确定其值不再变化。

```
<<BasicSceneBuilder Private Members>>+=
SceneEntity sampler;
```

解析完 #raw("WorldBegin") 语句后，采样器、相机、胶片、像素滤波器、加速结构和积分器便全部确定，之后无法再更改。因此，当解析器调用 #raw("BasicSceneBuilder") 的 #raw("WorldBegin()") 方法时，可以将各个对应的 #raw("SceneEntity") 传递给 #raw("BasicScene")。（该方法还会对图形状态进行一些维护，包括将 CTM 重置为单位变换以及处理其他细节；此处未列出这部分代码。）

```
<<BasicSceneBuilder Method Definitions>>+=
void BasicSceneBuilder::WorldBegin(FileLoc loc) {
    VERIFY_OPTIONS("WorldBegin");
    <<Reset graphics state for WorldBegin>>
    <<Pass pre-WorldBegin entities to scene>>
}
```

所有实体都通过一次方法调用传递；正如我们将在 #raw("SetOptions()") 方法的实现中看到的那样，同时掌握所有实体，可以更容易地开始创建相应的渲染对象。

```
<<Pass pre-WorldBegin entities to scene>>=
scene->SetOptions(filter, film, camera, sampler, integrator, accelerator);
```

对于介质，需要做的工作并不多。#raw("MakeNamedMedium()") 首先进行检查，确保尚未指定具有给定名称的介质。

```
<<BasicSceneBuilder Method Definitions>>+=
void BasicSceneBuilder::MakeNamedMedium(const std::string &name,
        ParsedParameterVector params, FileLoc loc) {
    <<Issue error if medium name is multiply defined>>
    <<Create ParameterDictionary for medium and call AddMedium()>>
}
```

假定该介质没有被重复定义，那么只需将一个 #raw("MediumSceneEntity") 传递给 #raw("BasicScene")。在这种情况下可以立即完成，因为解析过程中无法再对其进行更改。

```
<<Create ParameterDictionary for medium and call AddMedium()>>=
ParameterDictionary dict(std::move(params), graphicsState.mediumAttributes,
                         graphicsState.colorSpace);
scene->AddMedium(MediumSceneEntity(name, std::move(dict), loc,
                                   RenderFromObject()));
```

其他对象规格方法大体遵循相同的形式，不过 #raw("BasicSceneBuilder::Shape()") 方法比其余方法更复杂。它不仅需要检查是否存在活动的 #raw("AreaLight") 规格，并在存在时调用 #raw("BasicScene::AddAreaLight()")，还需要区分带有动画变换的形状和不带动画变换的形状，并视情况创建 #raw("AnimatedShapeSceneEntity") 或 #raw("ShapeSceneEntity")。

== C.3 BasicScene 与最终对象的创建

#raw("BasicScene") 的职责很明确：它接收场景实体对象，并提供将这些对象转换为渲染对象的方法。不过，有两个因素使其实现并非完全简单。首先，如 C.2 节所述，如果在场景规格中使用 #raw("Import") 指令，就可能有多个 #raw("BasicSceneBuilder") 同时调用 #raw("BasicScene") 方法。因此，实现必须使用互斥机制来确保正确运行。

第二个考虑因素是性能：我们希望尽量缩短执行 #raw("BasicScene") 方法所花费的时间，因为这些时间会推迟场景描述其余部分的解析。系统启动时间是值得关注的性能方面，因此 #raw("BasicScene") 使用 B.6.6 节介绍的异步作业功能，在条件允许时一边解析一边创建场景对象。

```
<<BasicScene Definition>>=
class BasicScene {
  public:
    <<BasicScene Public Methods>>
    <<BasicScene Public Members>>
  private:
    <<BasicScene Private Methods>>
    <<BasicScene Private Members>>
};
```

```
<<BasicScene Method Definitions>>=
void BasicScene::SetOptions(SceneEntity filter, SceneEntity film,
                            CameraSceneEntity camera, SceneEntity sampler,
                            SceneEntity integ, SceneEntity accel) {
    <<Store information for specified integrator and accelerator>>
    <<Immediately create filter and film>>
    <<Enqueue asynchronous job to create sampler>>
    <<Enqueue asynchronous job to create camera>>
}
```

调用 #raw("SetOptions()") 时，场景中几何体和光源的规格尚未解析完成。因此，此时还无法创建积分器（它需要光源）或加速结构（它需要几何体）。所以，解析器会先将它们的规格保存在成员变量中，待解析完成后再使用。

```
<<Store information for specified integrator and accelerator>>=
integrator = integ;
accelerator = accel;
```

```
<<BasicScene Public Members>>=
SceneEntity integrator, accelerator;
```

不过，可以开始创建 #raw("Sampler")、#raw("Camera")、#raw("Filter") 和 #raw("Film")。虽然可以在 #raw("SetOptions()") 方法中依次创建它们，但这里改为使用 #raw("RunAsync()") 启动多个作业来分别完成这些工作。这样，#raw("SetOptions()") 方法就能迅速返回并恢复解析；只要有可用的 CPU 核心，这些对象就可以在解析进行的同时并行创建。虽然这些对象通常只需很短时间就能初始化，但有时并非如此：在当前 CPU 上，#raw("RealisticCamera") 需要大约一秒来计算出瞳边界，而 #raw("HaltonSampler") 初始化其随机置换大约需要 0.1 秒。如果这些工作能与场景解析并发进行，渲染就能更早开始。

```
<<Enqueue asynchronous job to create sampler>>=
samplerJob = RunAsync([sampler, this]() {
    Allocator alloc = threadAllocators.Get();
    Point2i res = this->film.FullResolution();
    return Sampler::Create(sampler.name, sampler.parameters, res,
                           &sampler.loc, alloc);
});
```

#raw("RunAsync()") 返回的 #raw("AsyncJob *") 保存在一个成员变量中。#raw("BasicScene") 的构造函数还会初始化 #raw("threadAllocators")，以便根据场景对象应存储在 CPU 内存还是 GPU 内存中，提供适当的内存分配器。

```
<<BasicScene Private Members>>=
AsyncJob<Sampler> *samplerJob = nullptr;
mutable ThreadLocal<Allocator> threadAllocators;
```

暂时离开 #raw("BasicScene") 的实现，我们来看一下在创建 #raw("Sampler") 的作业中调用的 #raw("Sampler::Create()") 方法。（该方法与其余 #raw("Sampler") 代码一起定义在文件 #raw("samplers.cpp") 中。）它会将给定的采样器名称与它所知道的所有采样器名称进行比较，找到匹配项时调用相应的对象专用创建方法；如果找不到匹配项，则报告错误。因此，如果要向系统添加新的采样器，这里是代码中第二个必须登记该新采样器存在的位置。

传递给对象构造函数的大多数值，都是在各个对象专用的 #raw("Create()") 方法中从 #raw("ParameterDictionary") 提取的；不过，有些值不在可用的参数列表中（例如这里的未裁剪图像分辨率），会直接作为参数传递给 #raw("Create()") 方法。

```
<<Sampler Method Definitions>>=
Sampler Sampler::Create(const std::string &name,
        const ParameterDictionary &parameters, Point2i fullRes,
        const FileLoc *loc, Allocator alloc) {
    Sampler sampler = nullptr;
    if (name == "zsobol")
        sampler = ZSobolSampler::Create(parameters, fullRes, loc, alloc);
    <<Create remainder of Sampler types>>
    return sampler;
}
```

处理其余采样器类型的代码片段 \<\<创建其余的 #raw("Sampler") 类型\>\> 未在此列出。

所有其他基础接口类，如 #raw("Light")、#raw("Shape")、#raw("Camera") 等，都提供相应的 #raw("Create()") 方法，而且这些方法大体形式相同。

#raw("BasicScene") 还提供了返回这些异步创建对象的方法。这些方法的形式都很相似：如有需要，会先获取互斥锁，再从异步作业中取得结果。调用方应尽可能推迟调用这些方法，并在此之前完成尽可能多的独立工作，以提高异步作业已经完成的可能性，从而避免 #raw("AsyncJob::GetResult()") 调用发生阻塞。

```
<<BasicScene Public Methods>>=
Sampler GetSampler() {
    samplerJobMutex.lock();
    while (!sampler) {
        pstd::optional<Sampler> s = samplerJob->TryGetResult(&samplerJobMutex);
        if (s)
            sampler = *s;
    }
    samplerJobMutex.unlock();
    return sampler;
}
```

```
<<BasicScene Private Members>>+=
std::mutex samplerJobMutex;
Sampler sampler;
```

#raw("Medium") 的创建同样基于 #raw("RunAsync()") 的异步作业功能，不过在这种情况下会维护一个由作业组成的 #raw("std::map")，每个介质对应一个作业。请注意，将 #raw("RunAsync()") 返回的 #raw("AsyncJob *") 存入 #raw("mediumJobs") 时必须持有互斥锁，因为如果使用 #raw("Import") 语句进行多线程解析，多个线程可能会并发调用该方法。

```
<<BasicScene Method Definitions>>+=
void BasicScene::AddMedium(MediumSceneEntity medium) {
    <<Define create lambda function for Medium creation>>
    std::lock_guard<std::mutex> lock(mediaMutex);
    mediumJobs[medium.name] = RunAsync(create);
}
```

```
<<BasicScene Private Members>>+=
std::mutex mediaMutex;
std::map<std::string, AsyncJob<Medium> *> mediumJobs;
```

每个 #raw("Medium") 的创建过程与 #raw("Sampler") 的创建类似，不过这里要创建的介质类型是从参数列表中获取的；成员变量 #raw("MediumSceneEntity::name") 保存用户提供的、与该介质关联的名称。

```
<<Define create lambda function for Medium creation>>=
auto create = [medium, this]() {
    std::string type = medium.parameters.GetOneString("type", "");
    <<Check for missing medium “type” or animated medium transform>>
    return Medium::Create(type, medium.parameters,
                          medium.renderFromObject.startTransform,
                          &medium.loc, threadAllocators.Get());
};
```

场景中指定的所有介质都通过一个从名称到 #raw("Medium") 对象的映射提供给调用者。

```
<<BasicScene Method Definitions>>+=
std::map<std::string, Medium> BasicScene::CreateMedia() {
    mediaMutex.lock();
    if (!mediumJobs.empty()) {
        <<Consume results for asynchronously created Medium objects>>
    }
    mediaMutex.unlock();
    return mediaMap;
}
```

异步创建的 #raw("Medium") 对象通过调用 #raw("AsyncJob::TryGetResult()") 来消费：如果结果可用则直接返回；否则先解锁互斥量，执行一部分已入队的并行工作，然后重新加锁再返回。这样，即使某个线程持有 #raw("mediaMutex") 时发现结果尚未就绪，转而去处理已入队的并行工作，而那些工作最终又试图获取 #raw("mediaMutex")，也不会有死锁的风险。

```
<<Consume results for asynchronously created Medium objects>>=
for (auto &m : mediumJobs) {
    while (mediaMap.find(m.first) == mediaMap.end()) {
        pstd::optional<Medium> med = m.second->TryGetResult(&mediaMutex);
        if (med)
            mediaMap[m.first] = *med;
    }
}
mediumJobs.clear();
```

```
<<BasicScene Private Members>>+=
std::map<std::string, Medium> mediaMap;
```

其他场景对象也尽可能以类似方式通过 #raw("RunAsync()") 创建。光源很容易处理，而在解析阶段就开始创建图像纹理尤其有益，因为从磁盘读取图像文件格式对于包含大量此类纹理的场景来说可能成为瓶颈。不过，由于存在针对已读取图像的纹理缓存（第 10.4.1 节），需要额外注意。如果磁盘上的同一图像文件被多个纹理使用，#raw("BasicScene") 会确保不会让多个作业重复读取同一图像，而是只由一个作业读取，其余作业等待。随后创建这些纹理时，所需的图像可以高效地从缓存中返回。

作为这种异步对象创建所增加的复杂性的回报，我们发现对于复杂场景，这一版本的 #raw("pbrt") 能够比之前的版本提前多达 4 倍的速度开始渲染，这并不罕见。

== C.4 添加新的对象实现

为总结散布在多个章节中的各种细节，为 #raw("pbrt") 的某个接口类型添加新实现需要以下三个主要步骤：

+ 包含其实现的源文件需要添加到 #raw("pbrt") 顶层 #raw("CMakeLists.txt") 文件的适当位置，或者添加到某个合适的既有源文件中，以便编译进 #raw("pbrt") 二进制文件。

+ 应将该类型的名称添加到传给对应接口类型所继承的 #raw("TaggedPointer") 的类型列表中；这可以通过编辑 #raw("base/") 目录中相应的头文件来完成。

+ 应修改接口类型的 #raw("Create()") 方法，以便在场景描述中指定了新类型时创建其实例。



在新类型中实现一个接受 #raw("ParameterDictionary") 等参数的 #raw("static") #raw("Create()") 方法，以与现有类相同的方式指定对象参数，可能是个好主意，但这并非强制要求。

== 延伸阅读

#raw("pbrt") 的场景文件格式是自定义的，这使我们能够量身定制它以呈现系统的全部功能，但也使得从其他系统导入场景更具挑战性，需要一个转换步骤。（若干此类转换器的链接见 #raw("pbrt") 网站。）

这些文件格式几乎没有标准化；许多 3D 图形文件格式被开发出来，部分原因是图形系统的需求随时间变化，部分原因是材质和纹理模型缺乏标准化。除了自身的文本格式外，#raw("pbrt") 还支持用于指定多边形网格的 PLY 格式，该格式最初由 Greg Turk 在 20 世纪 90 年代开发。PLY 同时提供文本和二进制编码；后者可以相当高效地解析。Pixar 的 #emph[RenderMan] 接口（Upstill 1989；Apodaca and Gritz 2000）在过去几十年中获得了一定的采用，而名字雄心勃勃的 #emph[Universal Scene Description]（USD）格式目前在电影制作中被广泛使用（Pixar Animation Studios 2020）。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Apodaca, A. A., and L. Gritz. 2000. #emph[Advanced RenderMan: Creating CGI for Motion Pictures.] San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pixar Animation Studios. 2020. Universal Scene Description. https://graphics.pixar.com/usd/docs/index.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Upstill, S. 1989. #emph[The RenderMan Companion]. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walt Disney Animation Studios. 2018. #emph[Moana Island Scene]. https://www.disneyanimation.com/resources/moana-island-scene.]]

#v(0.25em)

== 习题

+ #raw("pbrt") 将解析、图形状态管理和场景对象创建分离的方式有一个优点：与把这些职责全部放在单个类中相比，替换或扩展系统的这些组件会更容易。研究 #raw("pbrt") 在处理具有数 GB 的 #raw("*.pbrt") 场景描述文件时的解析性能（Disney 的 #emph[Moana Island] 场景（Walt Disney Animation Studios 2018）是个不错的选择），并为 #raw("pbrt") 开发一种解析效率更高的场景描述格式。例如，你可以考虑一种紧凑的二进制格式。利用 #raw("ParserTarget") 接口编写一个从 #raw("pbrt") 当前场景文件格式到你的格式的转换器，然后实现调用 #raw("ParserTarget") 接口方法的新解析例程。使用性能分析器测量修改前后解析所花费的时间。你的表示方式带来了多大的性能收益？文件大小能缩小多少？

+ 推广 #raw("pbrt") 的动画指定机制；当前实现只允许用户在固定时间范围的起点和终点提供两个变换矩阵。对于指定更复杂的运动，更灵活的方法可能更有用。一种改进是允许用户指定任意数量的#emph[关键帧]变换，每个关键帧关联任意时间。更一般地，系统可以扩展为支持作为时间显式函数的变换。例如，可以用形如 #raw("Rotate (time * 2 + 1) 0 0 1") 的表达式来描述绕 $z$ 轴随时间变化的旋转。扩展 #raw("pbrt") 以支持更通用的矩阵动画方案，并渲染出当前实现无法实现的图像。对于包含动画对象但不需要你的改进所提供的通用性的场景，你的修改是否会带来性能开销？

+ 扩展 #raw("pbrt") 使其具备一些保留模式语义，从而无需为每一帧重新指定整个场景就能渲染动画图像序列。确保可以做到：从场景中移除某些对象、添加其他对象、逐帧修改对象的材质和变换等等。测量你的方法相对于当前实现的性能收益。渲染速度的快慢会如何影响这一收益？

+ 在 #raw("pbrt") 的当前实现中，当使用 CPU 进行渲染时，会为每个带动画变换的 #raw("Shape") 创建一个唯一的 #raw("TransformedPrimitive")。如果许多图元恰好具有完全相同的动画变换，这其实是一个糟糕的选择。考虑一下带动画变换的一百万三角形网格与一百万个独立三角形（它们恰好都具有相同的动画变换）之间的差别。在第一种情况下，网格中的所有三角形都存储在单个带动画变换的 #raw("TransformedPrimitive") 实例中。如果一条光线与包围该物体整个帧时间运动范围的包围盒相交，那么它会根据光线时刻插值得到的变换被变换到网格的物体空间。此时，求交计算与对静态图元的求交测试并无不同；动画带来的唯一开销来自更大的包围盒、命中包围盒但未命中动画图元的光线，以及矩阵插值和根据每条光线的时间对其进行一次变换的额外计算。在第二种情况下，每个三角形都存储在各自的 #raw("TransformedPrimitive") 中，而所有这些实例恰好具有相同的 #raw("AnimatedTransform")。每个 #raw("TransformedPrimitive") 实例都会有一个很大的包围盒来涵盖每个三角形的运动，这给加速结构带来了一组难以处理的输入：许多包围盒高度重叠的图元。这对光线—图元求交效率的影响会非常大：光线会被同一个重新计算的插值变换冗余地变换多次，而且由于包围盒很大，还会执行许多次求交测试。其性能会远差于第一种情况。为解决这一问题，请修改创建图元的代码，使得当独立图元具有相同的动画变换时，将它们全部收集到一个使用单一动画变换的加速结构中。对于上述最坏情况，性能能提升多少？是否存在当前实现反而是更好选择的情形？


