// B Utilities
#import "../cetz_figs.typ": *
= 附录 B 工具类

除了到目前为止介绍的所有图形相关代码之外，#raw("pbrt") 还使用了许多通用实用例程和类。尽管它们对 #raw("pbrt") 的运行至关重要，但要使用系统的其余部分，并不需要详细理解其实现。本附录介绍这些例程的接口，包括处理数学基础、错误报告、内存管理、多 CPU 核心并行执行支持以及其他基础架构的例程。其中部分功能的实现——也就是那些足够有趣、值得深入探讨的部分——也会在此讨论。

== B.1 系统启动、清理与选项

#raw("options.h") 头文件中定义的两个结构体表示用户指定的各种选项。这些选项通常不属于场景描述文件，而是通过传给 #raw("pbrt") 的命令行参数指定。#raw("pbrt") 的 #raw("main()") 函数会分配该结构体，然后根据需要覆盖其默认值。

#raw("BasicPBRTOptions") 存储 CPU 和 GPU 渲染管线都会使用的选项。其中大多数选项的用法不言自明，不过 #raw("seed") 值得注意：每当在 #raw("pbrt") 中初始化一个 #raw("RNG") 时，都应将选项中的 #raw("seed") 值纳入传给其构造函数的种子。这样，如果用户通过命令行参数指定不同的 #raw("–seed") 值，渲染器就会生成相互独立的图像。

```
<<BasicPBRTOptions Definition>>=
struct BasicPBRTOptions {
    int seed = 0;
    bool quiet = false;
    bool disablePixelJitter = false, disableWavelengthJitter = false;
    bool disableTextureFiltering = false;
    bool forceDiffuse = false;
    bool useGPU = false;
    bool wavefront = false;
    RenderingCoordinateSystem renderingSpace =
        RenderingCoordinateSystem::CameraWorld;
};
```

```
<<RenderingCoordinateSystem Definition>>=
enum class RenderingCoordinateSystem { Camera, CameraWorld, World };
```

此处未列出的 #raw("PBRTOptions") 结构体继承自 #raw("BasicPBRTOptions")，并增加了许多额外选项。这些选项大多在处理场景描述时使用，而非在渲染期间使用。其中许多选项是 GPU 代码无法访问的 #raw("std::string")。以这种方式拆分选项后，GPU 代码便可以访问一个 #raw("BasicPBRTOptions") 实例，以获取与其相关的特定选项值。

这些选项会传给 #raw("InitPBRT()")，该函数应在使用 #raw("pbrt") 的任何其他类或接口之前调用。它负责系统范围的初始化与配置。渲染完成后，应调用 #raw("CleanupPBRT()")，以便系统平稳关闭。这两个函数都定义在文件 #raw("pbrt.cpp") 中。

```
<<Initialization and Cleanup Function Declarations>>=
void InitPBRT(const PBRTOptions &opt);
void CleanupPBRT();
```

对于仅在 CPU 上运行的代码，可以通过一个全局变量访问这些选项。

```
<<Options Global Variable Declaration>>=
extern PBRTOptions *Options;
```

对于同时在 CPU 和 GPU 上运行的代码，必须通过 #raw("GetOptions()") 函数访问选项。该函数返回选项的一份副本；根据代码所执行的处理器类型，这份副本存储在 CPU 或 GPU 内存中。

```
<<Options Inline Functions>>=
const BasicPBRTOptions &GetOptions();
```

== B.2 数学基础设施

#raw("pbrt") 使用了各种各样的数学例程。大部分相关功能都在文件 #raw("util/math.h") 和 #raw("util/math.cpp") 中实现；本节介绍的所有内容都可在其中找到，少数例外会在遇到时另行说明。

系统通过一个全局变量提供了前 1000 个素数的表。在 #raw("pbrt") 中，它主要用于确定第 8 章中基于根逆的低差异点所使用的基数。

```
<<Prime Table Declarations>>=
static constexpr int PrimeTableSize = 1000;
extern PBRT_CONST int Primes[PrimeTableSize];
```

#raw("NextPrime()") 返回给定素数之后的下一个素数。

```
<<Math Function Declarations>>=
int NextPrime(int x);
```

=== B.2.1 基本代数函数

#raw("Clamp()") 将给定值钳制在 #raw("low") 和 #raw("high") 之间。为方便起见，它允许指定范围的两个值的类型与被钳制值的类型不同（但其实现要求所涉及类型之间的隐式转换合法）。通过这种实现方式，而不是要求所有值具有相同类型，函数便允许使用 #raw("Clamp(floatValue,\n0, 1)") 这样的调用；否则，C++ 的模板类型解析规则会禁止此类调用。

```
<<Math Inline Functions>>+=
template <typename T, typename U, typename V>
constexpr T Clamp(T val, U low, V high) {
    if (val < low)       return T(low);
    else if (val > high) return T(high);
    else                 return val;
}
```

#raw("Mod()") 计算 $a / b$ 的余数。#raw("pbrt") 提供了自己的版本（而不是使用 #raw("%")），以保证负数的模始终为正数或零。从 C++11 开始，#raw("%") 在这种情况下的行为被明确规定为返回负值或零，因此恒等式 #raw("(a/b)*b + a%b == a") 成立。

```
<<Math Inline Functions>>+=
template <typename T>
T Mod(T a, T b) {
    T result = a - (a / b) * b;
    return (T)((result < 0) ? result + b : result);
}
```

针对 #raw("Float") 的特化会调用标准库中的相应函数。

```
<<Math Inline Functions>>+=
template <>
Float Mod(Float a, Float b) { return std::fmod(a, b); }
```

能够对双线性插值函数，即式 (2.25)，求逆是很有用的。由于结果中有两个未知数，因此至少需要对二维值进行双线性插值，才能对该函数求逆。在这种情况下，可以列出两个含两个未知数的方程，进而得到一个二次方程。

```
<<Point2 Inline Functions>>=
Point2f InvertBilinear(Point2f p, pstd::span<const Point2f> v);
```

系统会用到许多常量，其中大多数与 $pi$ 有关；它们的使用频率很高，因此值得让它们便于获取。

```
<<Mathematical Constants>>+=
constexpr Float Pi = 3.14159265358979323846;
constexpr Float InvPi = 0.31830988618379067154;
constexpr Float Inv2Pi = 0.15915494309189533577;
constexpr Float Inv4Pi = 0.07957747154594766788;
constexpr Float PiOver2 = 1.57079632679489661923;
constexpr Float PiOver4 = 0.78539816339744830961;
constexpr Float Sqrt2 = 1.41421356237309504880;
```

下面两个简单的函数用于在以度和弧度表示的角度之间进行转换：

```
<<Math Inline Functions>>+=
Float Radians(Float deg) { return (Pi / 180) * deg; }
Float Degrees(Float rad) { return (180 / Pi) * rad; }
```

使用一条平滑曲线在两个值之间混合通常很有用，因为这种曲线不存在线性插值函数会具有的一阶导数不连续性。#raw("SmoothStep()") 接受一个范围 $[a , b]$ 和一个值 $x$：当 $x ≤ a$ 时返回 0，当 $x ≥ b$ 时返回 1；对于 $x$ 的中间值，则使用三次多项式在 0 和 1 之间平滑混合。在系统的其他用途中，#raw("SpotLight") 使用 #raw("SmoothStep()") 来模拟向其边缘的衰减。

```
<<Math Inline Functions>>+=
Float SmoothStep(Float x, Float a, Float b) {
    if (a == b) return (x < a) ? 0 : 1;
    Float t = Clamp((x - a) / (b - a), 0, 1);
    return t * t * (3 - 2 * t);
}
```

最后，#raw("SafeSqrt()") 返回给定值的平方根；如果舍入误差导致该值略小于零，则将其钳制为零。针对 #raw("double") 的第二个变体实际上与此相同，因此不在此处列出。

```
<<Math Inline Functions>>+=
float SafeSqrt(float x) { return std::sqrt(std::max(0.f, x)); }
```

=== B.2.2 整数幂与多项式

#raw("Sqr()") 计算给定值的平方。虽然直接写出这一运算并不费事，但我们经常发现该函数有助于让公式的实现更加简洁。

```
<<Math Inline Functions>>+=
template <typename T>
constexpr T Sqr(T v) { return v * v; }
```

如果幂是编译期常量，#raw("Pow()") 可以高效地计算一个值的幂。请注意，乘法运算的总数与幂 #raw("n") 呈对数关系。

```
<<Math Inline Functions>>+=
template <int n>
constexpr float Pow(float v) {
    if constexpr (n < 0) return 1 / Pow<-n>(v);
    float n2 = Pow<n / 2>(v);
    return n2 * n2 * Pow<n & 1>(v);
}
```

针对 $n = 1$ 和 $n = 0$ 的特化用于终止模板函数的递归。

```
<<Math Inline Functions>>+=
template <>
constexpr float Pow<1>(float v) { return v; }
template <>
constexpr float Pow<0>(float v) { return 1; }
```

#raw("EvaluatePolynomial()") 使用霍纳法计算给定的多项式，该方法基于以下等价关系

#align(center)[$ c_(0) + c_(1) x + c_(2) x^(2) + ⋯ = c_(0) + x (c_(1) + x (c_(2) + ⋯ .)) $]

这种形式既具有良好的数值精度，也便于使用融合乘加运算。

```
<<Math Inline Functions>>+=
template <typename Float, typename C>
constexpr Float EvaluatePolynomial(Float t, C c) { return c; }
```

```
<<Math Inline Functions>>+=
template <typename Float, typename C, typename... Args>
constexpr Float EvaluatePolynomial(Float t, C c, Args... cRemaining) {
    return FMA(t, EvaluatePolynomial(t, cRemaining...), c);
}
```

=== B.2.3 三角函数

函数 $sin (x) / x$ 在 #raw("pbrt") 的多个位置使用，包括在 #raw("LanczosSincFilter") 的实现中。它在 $x = 0$ 处无定义，并且如果直接计算其附近各点的值，数值精度会很差。考虑其幂级数展开，便可以稳健地计算它的值

#align(center)[$ frac(sin x, x) = 1 - frac(x^(2), 3!) + frac(x^(4), 5!) - … . $]

如果 $x$ 很小且 $1 - x^(2) / 3!$ 舍入为 1，那么 $sin (x) / x$ 也会舍入为 1。下面的函数采用了这一判断的一个略为保守的变体，对我们的用途而言已经足够接近。

```
<<Math Inline Functions>>+=
Float SinXOverX(Float x) {
    if (1 - x * x == 1)
        return 1;
    return std::sin(x) / x;
}
```

与 #raw("SafeSqrt()") 类似，#raw("pbrt") 也提供了反正弦和反余弦函数的“安全”版本。这样，如果给定值略微超出合法范围 $[-1 , 1]$，函数会返回一个合理的结果，而不是非数值结果。在调试构建中，还会执行一项额外检查，以确保给定值没有偏离有效范围太远。

```
<<Math Inline Functions>>+=
float SafeASin(float x) { return std::asin(Clamp(x, -1, 1)); }
float SafeACos(float x) { return std::acos(Clamp(x, -1, 1)); }
```

=== B.2.4 对数与指数运算

由于数学库没有提供以 2 为底的对数函数，我们在这里使用恒等式 $log_(2) (x) = log x / log 2$ 实现了一个。

```
<<Math Inline Functions>>+=
Float Log2(Float x) {
    const Float invLog2 = 1.442695040888963387004650940071;
    return std::log(x) * invLog2;
}
```

如果只需要某个 #raw("float") 的以 2 为底的对数的整数部分，那么该结果几乎可以直接从浮点数表示的指数部分获得。在下面的实现中，我们对这一方法进行了改进：将所提供数值的尾数与当前指数和上一个更高指数之间尾数区间的中点进行比较，并据此判断将指数向上取整还是向下取整能得到更精确的结果。这里没有包含针对 #raw("double") 的对应函数。

```
<<Math Inline Functions>>+=
int Log2Int(float v) {
    if (v < 1) return -Log2Int(1 / v);
    // midsignif = Significand(std::pow(2., 1.5))
    const uint32_t midsignif = 0b00000000001101010000010011110011;
    return Exponent(v) + ((Significand(v) >= midsignif) ? 1 : 0);
}
```

能够计算整数的以 2 为底的对数通常也很有用。与其计算开销昂贵的浮点对数再转换为整数，不如高效地统计该数值的 32 位二进制表示中从最高位到第一个 1 之前的前导零个数，然后用 31 减去该值，从而得到第一个被置位比特的索引，而这正是整数的以 2 为底的对数。（这种高效部分得益于大多数处理器都有用于统计这类零的指令。）

尽管我们通常避免在本书正文中包含针对特定目标的代码，但在此处我们会破例一次，以此说明当必须超越标准库的能力去访问在不同目标上具有不同接口的特性时，常常会产生的混乱。

```
<<Math Inline Functions>>+=
int Log2Int(uint32_t v) {
#ifdef PBRT_IS_GPU_CODE
    return 31 - __clz(v);
#elif defined(PBRT_HAS_INTRIN_H)
    unsigned long lz = 0;
    if (_BitScanReverse(&lz, v))
        return lz;
    return 0;
#else
    return 31 - __builtin_clz(v);
#endif
}
```

偶尔计算整数值的以 4 为底的对数也很有用。利用恒等式 $log_(4) x = (log_(2) x) / 2$ 可以轻松做到这一点。

```
<<Math Inline Functions>>+=
template <typename T>
int Log4Int(T v) { return Log2Int(v) / 2; }
```

指数函数 $upright(e)^(x)$ 的一个高效近似非常实用，尤其是对于需要频繁计算此类数值的体积光传输算法。与 #raw("Log2Int()") 一样，这个值可以通过利用浮点表示来高效计算。

```
<<Math Inline Functions>>+=
float FastExp(float x) {
    <<Compute
x prime








 such that
normal e Superscript x Baseline equals 2 Superscript x prime



















>>
    <<Find integer and fractional components of
x prime








>>
    <<Evaluate polynomial approximation of
2 Superscript f








>>
    <<Scale
2 Superscript f








 by
2 Superscript i








 and return final result>>
}
```

第一步是将问题转化为计算以 2 为底的指数；乘以因子 $1 / log 2$ 即可完成这一步。这一步使得利用计算机原生的浮点表示成为可能。

```
<<Compute x prime such that normal e Superscript x Baseline equals 2 Superscript x prime >>=
float xp = x * 1.442695041f;
```

接下来，该函数将指数拆分为整数部分 $i = floor(x')$ 和小数部分 $f = x' - i$，即 $2^(x') = 2^(i + f) = 2^(i) 2^(f)$。

```
<<Find integer and fractional components of x prime >>=
float fxp = pstd::floor(xp), f = xp - fxp;
int i = (int)fxp;
```

由于 $f$ 位于 0 和 1 之间，$2^(f)$ 可以用多项式精确近似。我们为该函数拟合了一个常数项为 1 的三次多项式，使得 $2^(0)$ 是精确的。下列系数在范围 $f$ 内给出的最大绝对误差小于 $0.0002$。

```
<<Evaluate polynomial approximation of 2 Superscript f >>=
float twoToF = EvaluatePolynomial(f, 1.f, 0.695556856f,
                                  0.226173572f, 0.0781455737f);
```

最后一项任务是应用 $2^(i)$ 缩放。这可以通过直接操作 #raw("twoToF") 值中的指数域来完成。必须确保得到的指数落在 32 位 #raw("float") 的有效指数范围内；如果不满足，则计算要么下溢为 0，要么上溢为无穷大。如果指数有效，则清除现有的指数比特，以便存储最终的指数。（关于加到指数上的值 127 的来源，见式 (6.17)。）

```
<<Scale 2 Superscript f by 2 Superscript i and return final result>>=
int exponent = Exponent(twoToF) + i;
if (exponent < -126) return 0;
if (exponent > 127) return Infinity;
uint32_t bits = FloatToBits(twoToF);
bits &= 0b10000000011111111111111111111111u;
bits |= (exponent + 127) << 23;
return BitsToFloat(bits);
```

=== B.2.5 超越函数与特殊函数

#raw("Gaussian()") 计算高斯函数

#align(center)[$ g (x , mu , sigma) = frac(1, sqrt(2 pi sigma^(2))) upright(e)^(- frac((x - mu)^(2), 2 sigma^(2))) . $]

```
<<Math Inline Functions>>+=
Float Gaussian(Float x, Float mu = 0, Float sigma = 1) {
    return 1 / std::sqrt(2 * Pi * sigma * sigma) *
           FastExp(-Sqr(x - mu) / (2 * sigma * sigma));
}
```

高斯函数在区间 $[x_(0) , x_(1)]$ 上的积分可以用误差函数表示，该函数可从标准库中获得。

```
<<Math Inline Functions>>+=
Float GaussianIntegral(Float x0, Float x1, Float mu = 0, Float sigma = 1) {
    Float sigmaRoot2 = sigma * Float(1.414213562373095);
    return 0.5f * (std::erf((mu - x0) / sigmaRoot2) -
                   std::erf((mu - x1) / sigmaRoot2));
}
```

逻辑斯蒂分布带有一个控制其宽度的尺度因子 $s$：

#align(center)[$ l (x , s) = frac(upright(e)^(-x / s), s (1 + upright(e)^(-x / s))^(2)) . $]

它的形状与高斯分布大体相似——对称且从峰值平滑衰减——但它可以以闭式形式积分。计算逻辑斯蒂函数非常直接，不过当比值 $x / s$ 相对较大时，值得对 $x$ 取绝对值以避免数值不稳定。（该函数关于原点对称，因此这在数学上是等价的。）

```
<<Math Inline Functions>>+=
Float Logistic(Float x, Float s) {
    x = std::abs(x);
    return std::exp(-x / s) / (s * Sqr(1 + std::exp(-x / s)));
}
```

逻辑斯蒂函数经过归一化后即为其自身的概率密度函数（PDF）。通过积分可以很容易地求得其累积分布函数（CDF）。

```
<<Math Inline Functions>>+=
Float LogisticCDF(Float x, Float s) { return 1 / (1 + std::exp(-x / s)); }
```

截断逻辑斯蒂函数是限制在区间 $[a , b]$ 内的逻辑斯蒂函数，然后使用第 A.4.5 节中介绍的技术重新归一化。

```
<<Math Inline Functions>>+=
Float TrimmedLogistic(Float x, Float s, Float a, Float b) {
    return Logistic(x, s) / (LogisticCDF(b, s) - LogisticCDF(a, s));
}
```

#raw("ErfInv()") 是误差函数 #raw("std:erf()") 的反函数，通过多项式近似实现。#raw("I0()") 计算第一类修正贝塞尔函数，#raw("LogI0()") 返回其对数。

```
<<Math Inline Functions>>+=
Float ErfInv(Float a);
Float I0(Float x);
Float LogI0(Float x);
```

=== B.2.6 区间搜索

#raw("FindInterval()") 是一个辅助函数，它模拟 #raw("std::upper_bound()") 的行为，但使用函数对象来获取各个索引处的值，而不需要访问实际数组。这样就可以对以程序化方式生成的数组进行二分查找，例如由点样本插值得到的数组。

它通常返回使 $upright("pred") (i)$ 为真且 $upright("pred") (i + 1)$ 为假的索引 $i$。然而，由于该函数主要用于定位用于线性插值的区间 $(i , i + 1)$，它应用了以下边界条件以防止越界访问，并处理在整个定义域上恒为真或恒为假的谓词：

- 返回的索引 $i$ 不大于 #raw("sz-2")，因此访问元素 $i$ 和 $i + 1$ 总是合法的。

- 如果不存在使谓词为真的索引，则返回 0。

- 如果不存在使谓词为假的索引，则返回 #raw("sz-2")。



```
<<Math Inline Functions>>+=
template <typename Predicate>
size_t FindInterval(size_t sz, const Predicate &pred) {
    using ssize_t = std::make_signed_t<size_t>;
    ssize_t size = (ssize_t)sz - 2, first = 1;
    while (size > 0) {
        <<Evaluate predicate at midpoint and update first and size>>
    }
    return (size_t)Clamp((ssize_t)first - 1, 0, sz - 2);
}
```

```
<<Evaluate predicate at midpoint and update first and size>>=
size_t half = (size_t)size >> 1, middle = first + half;
bool predResult = pred(middle);
first = predResult ? middle + 1 : first;
size = predResult ? size - (half + 1) : half;
```

=== B.2.7 位运算

有一些巧妙的技巧可用于高效判断给定整数是否恰好是 2 的幂，或将整数向上取整到下一个更高（或相等）的 2 的幂。（值得花一分钟自己推敲一下这两个函数是如何工作的。）

```
<<Math Inline Functions>>+=
template <typename T>
bool IsPowerOf2(T v) { return v && !(v & (v - 1)); }
```

```
<<Math Inline Functions>>+=
int32_t RoundUpPow2(int32_t v) {
    v--;
    v |= v >> 1;
    v |= v >> 2;
    v |= v >> 4;
    v |= v >> 8;
    v |= v >> 16;
    return v + 1;
}
```

这里还提供了 #raw("RoundUpPow2()") 针对 #raw("int64_t") 的变体，但未在正文中给出。

整数的比特位可以通过一系列位运算高效地反转。#raw("ReverseBits32()") 函数（用于反转 32 位整数的比特）的第一行将该数值的低 16 位与高 16 位交换。下一行同时将结果的第 1 个 8 位与第 2 个 8 位交换，并将第 3 个 8 位与第 4 个 8 位交换。这个过程一直持续到最后一行，即交换相邻的比特。要理解这段代码，把各个十六进制常数的二进制值写出来会很有帮助。例如，#raw("0xff00ff00") 的二进制表示为 11111111000000001111111100000000；这样一来就很容易看出，与该值进行按位或运算会屏蔽第 1 和第 3 个 8 位组。

```
<<Bit Operation Inline Functions>>=
inline uint32_t ReverseBits32(uint32_t n) {
    n = (n << 16) | (n >> 16);
    n = ((n & 0x00ff00ff) << 8) | ((n & 0xff00ff00) >> 8);
    n = ((n & 0x0f0f0f0f) << 4) | ((n & 0xf0f0f0f0) >> 4);
    n = ((n & 0x33333333) << 2) | ((n & 0xcccccccc) >> 2);
    n = ((n & 0x55555555) << 1) | ((n & 0xaaaaaaaa) >> 1);
    return n;
}
```

64 位数值的比特可以通过分别反转其两个 32 位部分，然后再将它们互换来实现反转。

```
<<Bit Operation Inline Functions>>+=
inline uint64_t ReverseBits64(uint64_t n) {
    uint64_t n0 = ReverseBits32((uint32_t)n);
    uint64_t n1 = ReverseBits32((uint32_t)(n >> 32));
    return (n0 << 32) | n1;
}
```

==== Morton 索引

为了能够计算第 7.3.3 节中介绍的三维 Morton 码，我们首先定义一个辅助函数：#raw("LeftShift3()") 接受一个 32 位值，并返回将第 $i$ 位移动到第 $3 i$ 位的结果，其余比特位置零。图 B.1 说明了这一操作。

#figure(
  [
#image("/figures/Utilities__phabbf01.svg", width: 320.5pt)
  ],
  caption: [图 B.1：用于计算三维 Morton 码的位移。#raw("LeftShift3()") 函数接受一个 32 位整数值，对于低 10 个比特，将第 $i$ 位移到位置 $3 i$——也就是说，将其向左移动 $2 i$ 位。所有其他比特均被置为零。],
  numbering: none,
  gap: 8pt,
)

实现这一操作最显而易见的方法是逐个移动每个位的值，但这并不是最高效的。（总共需要 9 次移位，还需要按位或运算来计算最终值。）相反，我们可以将每个位的移位分解为多次大小为 2 的幂的移位，这些移位共同把该位的值移动到最终位置。这样，所有需要移动某个给定 2 的幂次数的位都可以一起移动。#raw("LeftShift3()") 函数实现了这一计算，图 B.2 展示了其工作方式。

#figure(
  [
#image("/figures/Utilities__phabbf02.svg", width: 320.5pt)
  ],
  caption: [图 B.2：莫顿位移的二次幂分解。为每个三维坐标计算莫顿码所需的位移，是通过一系列大小为 2 的幂的移位完成的。首先，将第 8 位和第 9 位向左移动 16 位。这会把第 8 位放到最终位置。接下来，将第 4 位至第 7 位移动 8 位。再经过移动 4 位和 2 位的操作（并适当使用掩码，确保每个位最终移动正确的位数）后，所有位都处于正确位置。这一计算由 #raw("LeftShift3()") 函数实现。],
  numbering: none,
  gap: 8pt,
)

```
<<Bit Operation Inline Functions>>+=
inline uint32_t LeftShift3(uint32_t x) {
    if (x == (1 << 10))
        --x;
    x = (x | (x << 16)) & 0b00000011000000000000000011111111;
    x = (x | (x << 8)) & 0b00000011000000001111000000001111;
    x = (x | (x << 4)) & 0b00000011000011000011000011000011;
    x = (x | (x << 2)) & 0b00001001001001001001001001001001;
    return x;
}
```

#raw("EncodeMorton3()") 接受一个三维坐标值，其中每个分量都是介于 0 和 $2^(10)$ 之间的浮点值。它先将这些值转换为整数，然后展开三个 10 位量化值，使它们的第 $i$ 位处于位置 $3 i$，再将第 $y$ 位多移动一位，将第 $z$ 位多移动两位，最后对结果执行按位或运算（图 B.3），从而计算出莫顿码。

#figure(
  [
#image("/figures/Utilities__phabbf03.svg", width: 320.5pt)
  ],
  caption: [图 B.3：坐标值的最终交错。给定由 #raw("LeftShift3()") 计算出的 $x$、$y$ 和 $z$ 的交错值，分别将 $y$ 和 $z$ 移动一位和两位，然后对结果执行按位或运算，即可得到最终的莫顿编码值。],
  numbering: none,
  gap: 8pt,
)

```
<<Bit Operation Inline Functions>>+=
uint32_t EncodeMorton3(float x, float y, float z) {
    return (LeftShift3(z) << 2) | (LeftShift3(y) << 1) | LeftShift3(x);
}
```

#raw("EncodeMorton2()") 函数支持二维莫顿编码。它接受一对 32 位整数值，并采用类似的方法，这里不再列出。

=== B.2.8 哈希与随机排列

这里提供了若干哈希函数，它们的实现位于文件 #raw("[EntityList: util/cmd: -:\nhash.h]") 中。

第一个函数 #raw("MixBits()") 接受一个整数值，并对其应用所谓的 #emph[终结器]；这种处理常见于哈希函数实现的末尾。好的哈希函数具有这样的性质：输入中单个位的翻转会以 $1 / 2$ 的概率使结果中的每一位翻转。终结器接收可能不具备这一性质的值，并以提高这种可能性的方式将它们打乱。

#raw("MixBits()") 对于为每个像素计算伪随机数生成器的唯一种子等任务尤其方便：根据随机数生成器的具体实现，将像素坐标转换为索引，再把连续的整数值依次作为种子交给生成器，这种朴素做法可能导致它在相邻像素处生成的值之间存在相关性。先让这样的索引经过 #raw("MixBits()") 处理，可以很好地防止这种情况。

```
<<Hashing Inline Functions>>=
uint64_t MixBits(uint64_t v);
```

此外还提供了适用于任意数据的完整哈希函数。#raw("HashBuffer()") 使用 #emph[MurmurHash64A] 对给定大小的一段内存区域进行哈希；这是一种高效且高质量的哈希函数。

```
<<Hashing Inline Functions>>+=
template <typename T>
uint64_t HashBuffer(const T *ptr, size_t size, uint64_t seed = 0) {
    return MurmurHash64A((const unsigned char *)ptr, size, seed);
}
```

为方便起见，#raw("pbrt") 还提供了一个 #raw("Hash()") 函数，可以向它传入任意值序列，其中所有值都会被一起哈希。

```
<<Hashing Inline Functions>>+=
template <typename... Args>
uint64_t Hash(Args... args);
```

有时需要将哈希值转换为介于 0 和 1 之间的浮点值，#raw("HashFloat()") 函数负责处理其中的细节。

```
<<Hashing Inline Functions>>+=
template <typename... Args>
Float HashFloat(Args... args) { return uint32_t(Hash(args...)) * 0x1p-32f; }
```

#raw("PermutationElement()") 根据给定的种子，返回由 #raw("n") 个值构成的随机排列中的第 #raw("i") 个元素。值得注意的是，它无需显式表示该排列就能做到这一点。其实现的核心思想是：任何针对 $n$ 位的可逆哈希函数都表示从 0 到 $2^(n) - 1$ 的各个值的一个排列，否则它就不可逆。

可以利用元素个数为下一个 2 的幂时的排列，为数量不是 2 的幂的 $n$ 个元素定义一个排列；随后对任何大于 $n$ 的值再次进行置换，直到得到有效值。

```
<<Permutation Inline Function Declarations>>=
int PermutationElement(uint32_t i, uint32_t n, uint32_t seed);
```

=== B.2.9 无误差变换

一种称为 #emph[无误差变换]（EFT）的方法可以提高某些浮点计算的精度。其思路是保留计算所得浮点值中累积的误差，随后利用该误差修正后续计算。例如，我们知道舍入后的浮点值 $a ⊗ b$ 通常不等于真实乘积 $a × b$。使用 EFT 时，我们还会计算一个误差项 $e$，使得

#align(center)[$ a ⊗ b = (a × b) + e . $]

巧妙地使用融合乘加（FMA），无需借助更高精度的浮点数即可计算出 $e$。考虑计算 #raw("FMA(-a, b, a * b)")：表面上看，它计算的是零，即把 $a$ 与 $b$ 的乘积取负后加到该乘积自身上。然而在 FMA 运算中，它给出的是舍入误差，因为 $-a$ 与 $b$ 的乘积在加上经过舍入的 $a ⊗ b$ 之前不会先被舍入。

#raw("TwoProd()") 将两个数相乘并求出误差，然后使用 #raw("CompensatedFloat") 结构返回这两个结果。

```
<<Math Inline Functions>>+=
CompensatedFloat TwoProd(Float a, Float b) {
    Float ab = a * b;
    return {ab, FMA(a, b, -ab)};
}
```

#raw("CompensatedFloat") 是一个小型包装类，用于保存基于 EFT 的计算结果。

```
<<CompensatedFloat Definition>>=
struct CompensatedFloat {
  public:
    <<CompensatedFloat Public Methods>>
    Float v, err;
};
```

它提供了符合预期的构造函数和转换运算符，并使用 #raw("explicit") 对它们加以限定，以迫使调用者明确表达使用它们的意图。

```
<<CompensatedFloat Public Methods>>=
CompensatedFloat(Float v, Float err = 0) : v(v), err(err) {}
explicit operator float() const { return v + err; }
explicit operator double() const { return double(v) + double(err); }
```

对于两个值的浮点加法，也可以计算补偿项 $e$：$a ⊕ b = (a + b) + e$。

```
<<Math Inline Functions>>+=
CompensatedFloat TwoSum(Float a, Float b) {
    Float s = a + b, delta = s - a;
    return {s, (a - (s - delta)) + (b - delta)};
}
```

对于两个以上数值的和或积，通常无法计算出精确的补偿项。不过，即使这些补偿项本身带有一定的舍入误差，仍然保留它们，也能使各种算法的误差低于不使用它们时的误差。

基于 FMA 的类似技巧也可用于计算形如 $a × b - c × d$ 的乘积之差。要理解这一计算所面临的挑战，可以考虑将它计算为 $mono("FMA") mono((mono("a") mono(,) mono("b") mono(,) -mono(c) ⊗ mono("d")))$。其中有两次舍入操作，一次发生在计算 $c × d$ 之后，另一次发生在 FMA 之后。#footnote[下面的论证同样适用于将值计算为 $mono("FMA") mono((-mono(c) mono(,) mono("d") mono(,) mono("a") ⊗ mono("b")))$ 的情况。] 例如，如果 $a$、$b$、$c$ 和 $d$ 均为正数，并且乘积 $a × b$ 和 $c × d$ 的大小相近，就可能发生灾难性抵消：来自 $c ⊗ d$ 的舍入误差相对于乘积 $c × d$ 而言虽然很小，但相对于最终结果而言可能很大。

下面的 #raw("DifferenceOfProducts()") 函数以类似于 #raw("TwoProd()") 的方式使用 FMA，求出乘积之差的初始值以及来自 $c ⊗ d$ 的舍入误差。随后将舍入误差加回返回值，从而在事后修正灾难性抵消。已有研究表明，这样得到的结果与正确值的误差不超过 1.5 ulp；详情参见“延伸阅读”部分。

```
<<Math Inline Functions>>+=
template <typename Ta, typename Tb, typename Tc, typename Td>
inline auto DifferenceOfProducts(Ta a, Tb b, Tc c, Td d) {
    auto cd = c * d;
    auto differenceOfProducts = FMA(a, b, -cd);
    auto error = FMA(-c, d, cd);
    return differenceOfProducts + error;
}
```

#raw("pbrt") 还提供了一个 #raw("SumOfProducts()") 函数，以类似方式可靠地计算 $a × b + c × d$。

补偿还可用于比直接相加更准确地计算多个数之和。#raw("CompensatedSum") 类实现了相应的算法。

```
<<CompensatedSum Definition>>=
template <typename Float>
class CompensatedSum {
  public:
    <<CompensatedSum Public Methods>>
  private:
    Float sum = 0, c = 0;
};
```

加到总和上的值 #raw("delta") 是所提供的值与 #raw("c") 中累积误差之差。执行加法之后，补偿项会相应地更新。

```
<<CompensatedSum Public Methods>>=
CompensatedSum &operator+=(Float v) {
    Float delta = v - c;
    Float newSum = sum + delta;
    c = (newSum - sum) - delta;
    sum = newSum;
    return *this;
}
```

```
<<CompensatedSum Public Methods>>+=
explicit operator Float() const { return sum; }
```

=== B.2.10 求零点

函数 #raw("Quadratic()") 求解二次方程 $a t^(2) + b t + c = 0$ 的根；布尔返回值指示是否找到了解。

```
<<Math Inline Functions>>+=
bool Quadratic(float a, float b, float c, float *t0, float *t1) {
    <<Handle case of
a equals 0










 for quadratic solution>>
    <<Find quadratic discriminant>>
    <<Compute quadratic t values>>
    return true;
}
```

如果 #raw("a") 为零，那么调用者实际上指定的是一个线性函数。这种情况会首先处理，以避免通过常规执行路径生成非数值（not-a-number）。（我们的实现不处理所有系数都为零的情况，此时有无穷多个解。）

```
<<Handle case of a equals 0 for quadratic solution>>=
if (a == 0) {
    if (b == 0) return false;
    *t0 = *t1 = -c / b;
    return true;
}
```

判别式 $b^(2) - 4 a c$ 通过 #raw("DifferenceOfProducts()") 计算，与直接用浮点乘法和减法计算相比，这提高了计算值的精度。如果判别式为负，则不存在实根，函数返回 #raw("false")。

```
<<Find quadratic discriminant>>=
float discrim = DifferenceOfProducts(b, b, 4 * a, c);
if (discrim < 0)
    return false;
float rootDiscrim = std::sqrt(discrim);
```

当 $b ≈ ± sqrt(b^(2) - 4 a c)$ 时，常规形式的二次方程求根公式会因相消误差而给出较差的数值精度。可以通过代数变形将其改写为更稳定的形式：

#align(center)[$ mat(delim: #none, align: #left, t_(0), = frac(q, a); t_(1), = frac(c, q) ,) $]

其中

#align(center)[$ q = cases(- frac(1, 2) (b - sqrt(b^(2) - 4 a c)) & b < 0 ,, - frac(1, 2) (b + sqrt(b^(2) - 4 a c)) & "否则" .) $]

实现中使用 #raw("pstd::copysign()") 代替对 $b$ 条件的 #raw("if") 测试，将判别式平方根的符号设为与 $b$ 相同，二者是等价的。这一微优化对 #raw("pbrt") 的性能没有实质影响，但这是一个值得了解的技巧。

```
<<Compute quadratic t values>>=
float q = -0.5f * (b + pstd::copysign(rootDiscrim, b));
*t0 = q / a;
*t1 = c / q;
if (*t0 > *t1)
    pstd::swap(*t0, *t1);
```

#raw("NewtonBisection()") 使用一种迭代求根技术在指定区间 $[x_(0) , x_(1)]$ 上求任意函数 $f (x)$ 的零点；只要 $[x_(0) , x_(1)]$ 包围了一个根，且 $f (x_(0))$ 与 $f (x_(1))$ 符号相反，该技术就保证收敛到解。

在每次迭代中，二分搜索将区间分成两部分，并丢弃不包围解的那个子区间——这样，它可以被理解为二分查找的连续扩展。该方法的鲁棒性显然是可取的，但其相对较慢的（线性）收敛速度仍有改进空间。因此我们使用 #emph[牛顿-二分法]（Newton-bisection），它将二次收敛但可能不安全的 #footnote[牛顿法可能表现出振荡或发散的行为，只有当初始点足够接近解时才能保证收敛。在实践中，通常很难提供这样的保证；因此我们更倾向于将它与二分搜索无条件安全地结合使用。] 牛顿法与二分搜索作为后备的安全保障相结合。

所提供的函数 #raw("f") 应返回一个 #raw("std::pair<Float,\nFloat>")，其中第一个值是函数值，第二个值是其导数。两个“epsilon”值控制结果的精度：#raw("xEps") 给出包围根的 $x$ 值之间的最小距离，#raw("fEps") 指定 $f (x)$ 距离零多近才算足够。

```
<<Math Inline Functions>>+=
template <typename Func>
Float NewtonBisection(Float x0, Float x1, Func f, Float xEps = 1e-6f,
                      Float fEps = 1e-6f) {
    <<Check function endpoints for roots>>
    <<Set initial midpoint using linear approximation of f>>
    while (true) {
        <<Fall back to bisection if xMid is out of bounds>>
        <<Evaluate function and narrow bracket range [x0, x1]>>
        <<Stop the iteration if converged>>
        <<Perform a Newton step>>
    }
}
```

在迭代开始之前，会先检查某个端点是否本身就是零点。（例如，当指定了一个值为零的函数时就会出现这种情况。）如果是，则无需做任何进一步的工作。

```
<<Check function endpoints for roots>>=
Float fx0 = f(x0).first, fx1 = f(x1).first;
if (std::abs(fx0) < fEps) return x0;
if (std::abs(fx1) < fEps) return x1;
bool startIsNegative = fx0 < 0;
```

通过从一个良好的初始猜测开始，可以减少所需的牛顿-二分法迭代次数。该函数使用一个启发式方法：假设函数是线性的，并求出两端点之间连线与零的交点。

```
<<Set initial midpoint using linear approximation of f>>=
Float xMid = x0 + (x1 - x0) * -fx0 / (fx1 - fx0);
```

内层循环的第一个片段检查当前提议的中点是否位于包围区间 $[x_(0) , x_(1)]$ 之内。否则，将其重置为区间中心，从而执行一个标准的二分步骤（图 B.4）。

#figure(
  [
#image("/figures/Utilities__phabbf04.svg", width: 330.5pt)
  ],
  caption: [图 B.4：牛顿-二分法的鲁棒性。(a) 该函数单调递增，在所示区间上有一个根，但直接应用牛顿法会发散。(b) 鲁棒求根器的二分特性使得程序能够从第三步牛顿迭代中恢复——该步跳到了离根很远的位置（二分区间已高亮显示）。该方法在之后几次迭代内收敛。],
  numbering: none,
  gap: 8pt,
)

```
<<Fall back to bisection if xMid is out of bounds>>=
if (!(x0 < xMid && xMid < x1))
    xMid = (x0 + x1) / 2;
```

现在可以求函数值并细化包围区间。#raw("x0") 或 #raw("x1") 之一被设置为 #raw("xMid")，其方式保持了函数在 $f (x_(0))$ 和 $f (x_(1))$ 处符号相反这一不变量。

```
<<Evaluate function and narrow bracket range [x0, x1]>>=
std::pair<Float, Float> fxMid = f(xMid);
if (startIsNegative == (fxMid.first < 0))
    x0 = xMid;
else
    x1 = xMid;
```

当函数值接近 0，或包围区间已变得足够小时，迭代停止。

```
<<Stop the iteration if converged>>=
if ((x1 - x0) < xEps || std::abs(fxMid.first) < fEps)
    return xMid;
```

如果要继续迭代，则使用一个牛顿步计算更新后的中点。下一轮循环会检测该点位于包围区间之外的情况。

```
<<Perform a Newton step>>=
xMid -= fxMid.first / fxMid.second;
```

=== B.2.11 鲁棒的方差估计

使用式 (2.11) 计算样本方差的一个问题是，这样做需要存储所有样本 $X_(i)$。其存储需求可能是不可接受的——例如，对于一个 #raw("Film") 实现，若要估计每个像素的方差且每个像素有数千个样本。式 (2.9) 提示了另一种可能：如果我们同时累积 $overline(X)$ 和 $sum X_(i)^(2)$ 的估计值，那么样本方差可以估计为

#align(center)[$ frac(1, n - 1) (sum_(i = 1)^(n) X_(i)^(2) - overline(X)^(2)) , $]

这只需要存储两个值。然而，由于 $sum X_(i)^(2)$ 的量级远大于 $overline(X)$，这种方法在数值上是不稳定的。因此，下面的 #raw("VarianceEstimator") 类在不存储所有样本的情况下在线计算方差的估计，它使用了数值稳定的 #emph[Welford 算法]。它在 #raw("pbrt") 中的实现以浮点类型为模板参数，这样即使 #raw("pbrt") 被构建为使用单精度 #raw("Float")，也可以使用双精度。

```
<<VarianceEstimator Definition>>=
template <typename Float = Float>
class VarianceEstimator {
  public:
    <<VarianceEstimator Public Methods>>
  private:
    <<VarianceEstimator Private Members>>
};
```

Welford 算法计算两个量：样本均值 $overline(X)$，以及样本与样本均值之差的平方和 $S = sum (X_(i) - overline(X))^(2)$。进而，$S / (n - 1)$ 给出样本方差。

```
<<VarianceEstimator Private Members>>=
Float mean = 0, S = 0;
int64_t n = 0;
```

这两个量都可以增量式地计算。首先，如果 $overline(X)_(n - 1)$ 是前 $n - 1$ 个样本的样本均值，那么给定一个额外的样本 $X_(n)$，更新后的样本均值 $overline(X)_(n)$ 为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ overline(X)_(n) = frac(overline(X)_(n - 1) (n - 1) + X_(n), n) = overline(X)_(n - 1) + frac(X_(n) - overline(X)_(n - 1), n) . $, text(size: 8.5pt)[( B.18 )])

接下来，如果 $S_(n)$ 是与当前均值之差的平方和，

#align(center)[$ S_(n) = sum_(i = 1)^(n) (X_(i) - overline(X)_(n))^(2) , $]

那么考虑差值 $M_(n) = S_(n) - S_(n - 1)$，即加到 $S_(n - 1)$ 上就得到 $S_(n)$ 的那个量：

#align(center)[$ M_(n) = S_(n) - S_(n - 1) = sum_(i = 1)^(n) (X_(i) - overline(X)_(n))^(2) - sum_(i = 1)^(n - 1) (X_(i) - overline(X)_(n - 1))^(2) . $]

经过一些代数运算，可以证明它等于

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ M_(n) = (X_(n) - overline(X)_(n)) (X_(i) - overline(X)_(n - 1)) , $, text(size: 8.5pt)[( B.18 )])

它由所有都易于获得的量组成。#raw("VarianceEstimator") 的 #raw("Add()") 方法的实现于是只需应用式 (B.18) 和 (B.18)。

```
<<VarianceEstimator Public Methods>>=
void Add(Float x) {
    ++n;
    Float delta = x - mean;
    mean += delta / n;
    Float delta2 = x - mean;
    S += delta * delta2;
}
```

有了这两个量，#raw("VarianceEstimator") 就能提供许多有用的统计量。

```
<<VarianceEstimator Public Methods>>+=
Float Mean() const { return mean; }
Float Variance() const { return (n > 1) ? S / (n - 1) : 0; }
Float RelativeVariance() const {
    return (n < 1 || mean == 0) ? 0 : Variance() / Mean();
}
```

还可以合并两个 #raw("VarianceEstimator")，使得结果存储的均值和方差估计（除微小的浮点舍入误差外）与单个 #raw("VarianceEstimator") 处理过两者所见全部值时的结果相同。这一能力在并行实现中特别有用，因为不同线程可能分别计算样本统计量，之后再进行合并。

#raw("Merge()") 方法实现了这一操作，我们在此不给出其代码；其推导细节参见“延伸阅读”一节。

=== B.2.12 方阵

#raw("SquareMatrix") 类提供了方阵的表示，其维度通过模板参数 #raw("N") 在编译期确定。它既是 #raw("Transform") 类的重要组成部分，也用于 #raw("pbrt") 的色彩空间转换代码。

```
<<SquareMatrix Definition>>=
template <int N>
class SquareMatrix {
  public:
    <<SquareMatrix Public Methods>>
  private:
    Float m[N][N];
};
```

默认构造函数将其初始化为单位矩阵。其他构造函数（此处未列出）允许直接提供矩阵的各个元素值，或通过一个二维数组来提供。此外，#raw("Zero()") 可用于获得零矩阵，而调用 #raw("Diag()") 并传入 #raw("N") 个值则可得到相应的对角矩阵。

```
<<SquareMatrix Public Methods>>=
static SquareMatrix Zero() {
    SquareMatrix m;
    for (int i = 0; i < N; ++i)
        for (int j = 0; j < N; ++j)
            m.m[i][j] = 0;
    return m;
}
```

矩阵之间的所有基本算术运算都有提供，包括矩阵相乘以及与标量值相乘或相除。下面是两个矩阵相加方法的实现。

```
<<SquareMatrix Public Methods>>+=
SquareMatrix operator+(const SquareMatrix &m) const {
    SquareMatrix r = *this;
    for (int i = 0; i < N; ++i)
        for (int j = 0; j < N; ++j)
            r.m[i][j] += m.m[i][j];
    return r;
}
```

#raw("IsIdentity()") 通过对其元素进行简单循环来检查矩阵是否为单位矩阵。

```
<<SquareMatrix Public Methods>>+=
bool IsIdentity() const;
```

这里还提供了索引运算符。由于这些方法返回的是 #raw("span")，多维索引的语法与普通 C++ 数组相同：#raw("m[i][j]")。

```
<<SquareMatrix Public Methods>>+=
pstd::span<const Float> operator[](int i) const { return m[i]; }
pstd::span<Float> operator[](int i) { return pstd::span<Float>(m[i]); }
```

#raw("SquareMatrix") 类基于模板类提供了矩阵–向量乘法函数，用于定义被操作的向量以及结果的类型。它只要求结果类型具有默认构造函数，且两种类型都支持通过 #raw("operator[]") 进行元素索引。因此，例如可以在 #raw("pbrt") 的色彩空间转换代码中使用它，通过形如 #raw("Mul<XYZ>(m, rgb)") 的调用从 #raw("RGB") 转换到 #raw("XYZ")，其中 #raw("m") 是一个 $3 × 3$ #raw("SquareMatrix")，而 #raw("rgb") 的类型为 #raw("RGB")。

```
<<SquareMatrix Inline Functions>>=
template <typename Tresult, int N, typename T>
Tresult Mul(const SquareMatrix<N> &m, const T &v) {
    Tresult result;
    for (int i = 0; i < N; ++i) {
        result[i] = 0;
        for (int j = 0; j < N; ++j)
            result[i] += m[i][j] * v[j];
    }
    return result;
}
```

#raw("Determinant()") 函数使用标准公式返回矩阵行列式的值。针对 $3 × 3$ 和 $4 × 4$ 矩阵的特化版本经过精心编写，在计算矩阵子式的中间结果时使用 #raw("DifferenceOfProducts()")，以在这些常见情况下最大限度地提高结果的精度。

```
<<SquareMatrix Inline Functions>>+=
template <int N>
Float Determinant(const SquareMatrix<N> &m);
```

最后，还有 #raw("Transpose()") 和 #raw("Inverse()") 两个函数。与 #raw("Determinant()") 一样，#raw("Inverse()") 针对 #raw("N") 最高到 4 的情况提供了特化版本，并针对更大维度的矩阵提供了通用实现。

```
<<SquareMatrix Inline Functions>>+=
template <int N>
SquareMatrix<N> Transpose(const SquareMatrix<N> &m);
template <int N>
pstd::optional<SquareMatrix<N>> Inverse(const SquareMatrix<N> &);
```

常规的 #raw("Inverse()") 函数在矩阵不可逆时返回一个未设置的 #raw("optional") 值。如果在这种情况下无法恢复，可以使用 #raw("InvertOrExit()")，它允许调用代码直接访问矩阵结果。

```
<<SquareMatrix Inline Functions>>+=
template <int N>
SquareMatrix<N> InvertOrExit(const SquareMatrix<N> &m) {
    pstd::optional<SquareMatrix<N>> inv = Inverse(m);
    CHECK(inv.has_value());
    return *inv;
}
```

有了 #raw("SquareMatrix") 的定义，就可以轻松实现一个 #raw("LinearLeastSquares()") 函数，用于求出矩阵 $bold(M)$，使一组向量映射到另一组向量时的最小二乘误差最小。该函数被用作 #raw("pbrt") 建模相机响应曲线的基础设施的一部分。

```
<<Math Inline Functions>>+=
template <int N> pstd::optional<SquareMatrix<N>>
LinearLeastSquares(const Float A[][N], const Float B[][N], int rows);
```

=== B.2.13 贝塞尔曲线

贝塞尔曲线最早在第 6.7 节结合 #raw("Curve") 图元介绍过，是图形学中广泛使用的多项式函数。它们由若干控制点 $upright(p)_(i)$ 指定，具有一个有用的性质：曲线会经过第一个和最后一个控制点。由四个控制点指定的三次贝塞尔曲线最为常用。#raw("pbrt") 中处理贝塞尔曲线的函数定义在文件 #raw("util/splines.h") 中。

贝塞尔曲线通常使用称为 #emph[Bernstein 基函数] 的多项式基函数来定义，不过这里我们将通过一种称为 #emph[blossoming（开花）] 的方法来研究它。三次贝塞尔曲线的 blossom $b (u_(0) , u_(1) , u_(2))$ 由三个阶段的线性插值定义，从原始控制点 $upright(p)_(i)$ 开始：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, upright(a)_(i), = (1 - u_(0)) upright(p)_(i) + u_(0) upright(p)_(i + 1) i ∈ [0 , 1 , 2]; upright(b)_(j), = (1 - u_(1)) upright(a)_(j) + u_(1) upright(a)_(j + 1) j ∈ [0 , 1]; b (u_(0) , u_(1) , u_(2)), = (1 - u_(2)) upright(b)_(0) + u_(2) upright(b)_(1) .) $, text(size: 8.5pt)[( B.18 )])

#raw("BlossomBezier()") 实现了这一计算，我们将会看到它有多种用途。控制点的类型 #raw("P") 是一个模板参数，因此只要为某个类型定义了 #raw("Lerp()") 函数，就可以用该类型调用此函数。

```
<<Bezier Inline Functions>>=
template <typename P>
P BlossomCubicBezier(pstd::span<const P> p, Float u0, Float u1, Float u2) {
    P a[3] = { Lerp(u0, p[0], p[1]), Lerp(u0, p[1], p[2]),
               Lerp(u0, p[2], p[3]) };
    P b[2] = { Lerp(u1, a[0], a[1]), Lerp(u1, a[1], a[2]) };
    return Lerp(u2, b[0], b[1]);
}
```

blossom $p (u , u , u)$ 给出曲线在位置 $u$ 处的值。（你可以自行验证：用 $u_(i) = u$ 展开式 (B.18)，化简后与式 (6.16) 比较。）因此，#raw("EvaluateCubicBezier()") 函数的实现非常简单。它同样是一个以控制点类型为参数的模板函数。

```
<<Bezier Inline Functions>>+=
template <typename P>
P EvaluateCubicBezier(pstd::span<const P> cp, Float u) {
    return BlossomCubicBezier(cp, u, u, u);
}
```

#raw("EvaluateCubicBezier()") 的另一个变体还可以选择性地返回曲线在求值点处的导数。这个函数以及后面的贝塞尔函数本也可以基于控制点类型实现为模板函数；然而就 #raw("pbrt") 的用途而言，只需要 #raw("Point3f") 的变体。因此我们基于 #raw("Point3f") 来实现它们，只是为了避免模板变体的冗长和略显晦涩。

```
<<Bezier Inline Functions>>+=
Point3f EvaluateCubicBezier(pstd::span<const Point3f> cp, Float u,
                            Vector3f *deriv) {
    Point3f cp1[3] = { Lerp(u, cp[0], cp[1]), Lerp(u, cp[1], cp[2]),
                       Lerp(u, cp[2], cp[3]) };
    Point3f cp2[2] = { Lerp(u, cp1[0], cp1[1]), Lerp(u, cp1[1], cp1[2]) };
    if (deriv) {
        <<Compute Bézier curve derivative at
u






>>
    }
    return Lerp(u, cp2[0], cp2[1]);
}
```

利用 blossoming，最后两个用于线性插值以计算曲线值的控制点所定义的直线与曲线相切。

这里必须处理一个边界情况：例如，如果前三个控制点重合，那么曲线在 $u = 0$ 处的导数确实为 0。然而在这种情况下返回零导数会有问题，因为 #raw("pbrt") 使用导数来计算曲线的切向量。因此，该函数在这种情况下返回第一个与最后一个控制点之差。

```
<<Compute Bézier curve derivative at u >>=
if (LengthSquared(cp2[1] - cp2[0]) > 0)
    *deriv = 3 * (cp2[1] - cp2[0]);
else
    *deriv = cp[3] - cp[0];
```

#raw("SubdivideCubicBezier()") 将一条贝塞尔曲线拆分为两条贝塞尔曲线，二者合起来等价于原曲线。第一条子曲线的最后一个控制点与第二条子曲线的第一个控制点相同，总共 7 个控制点由 blossoms $(0 , 0 , 0)$、$(0 , 0 , 1 / 2)$、$(0 , 1 / 2 , 1 / 2)$、$(1 / 2 , 1 / 2 , 1 / 2)$、$(1 / 2 , 1 / 2 , 1)$、$(1 / 2 , 1 , 1)$ 和 $(1 , 1 , 1)$ 给出。不过无需调用 #raw("BlossomCubicBezier()") 来求它们，因为每一个都可以化简为现有控制点的简单组合。

```
<<Bezier Inline Functions>>+=
pstd::array<Point3f, 7> SubdivideCubicBezier(pstd::span<const Point3f> cp) {
    return {cp[0],
            (cp[0] + cp[1]) / 2,
            (cp[0] + 2 * cp[1] + cp[2]) / 4,
            (cp[0] + 3 * cp[1] + 3 * cp[2] + cp[3]) / 8,
            (cp[1] + 2 * cp[2] + cp[3]) / 4,
            (cp[2] + cp[3]) / 2,
            cp[3]};
}
```

#figure(
  [
#image("/figures/Utilities__phabbf05.png", width: 455.0pt)
  ],
  caption: [图 B.5：用 Blossoming 求贝塞尔曲线某一段的控制点。式 (B.18) 中的四个 blossom 给出了从 $u_(upright("min"))$ 到 $u_(upright("max"))$ 这段曲线的控制点。Blossoming 提供了一种优雅的方法，可以计算出表示整条曲线某个子集的贝塞尔控制点。],
  numbering: none,
  gap: 8pt,
)

更一般地，参数范围从 $u_(upright("min"))$ 到 $u_(upright("max"))$ 的曲线段的四个控制点由以下 blossoms 给出：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, upright(p)_(0), = upright(p) (u_(upright("min")) , u_(upright("min")) , u_(upright("min"))); upright(p)_(1), = upright(p) (u_(upright("min")) , u_(upright("min")) , u_(upright("max"))); upright(p)_(2), = upright(p) (u_(upright("min")) , u_(upright("max")) , u_(upright("max"))); upright(p)_(3), = upright(p) (u_(upright("max")) , u_(upright("max")) , u_(upright("max")))) $, text(size: 8.5pt)[( B.18 )])

（见图 B.5）。#raw("CubicBezierControlPoints()") 实现了这一计算。

```
<<Bezier Inline Functions>>+=
pstd::array<Point3f, 4>
CubicBezierControlPoints(pstd::span<const Point3f> cp, Float uMin,
                         Float uMax) {
    return { BlossomCubicBezier(cp, uMin, uMin, uMin),
             BlossomCubicBezier(cp, uMin, uMin, uMax),
             BlossomCubicBezier(cp, uMin, uMax, uMax),
             BlossomCubicBezier(cp, uMax, uMax, uMax) };
}
```

#raw("Curve") 的包围盒可以利用#emph[凸包性质]高效计算，该性质指出贝塞尔曲线必定位于其控制点的凸包之内。因此，控制点的包围盒给出了底层曲线的一个保守包围。#raw("BoundCubicBezier()") 函数返回的就是这个包围盒。

```
<<Bezier Inline Functions>>+=
Bounds3f BoundCubicBezier(pstd::span<const Point3f> cp) {
    return Union(Bounds3f(cp[0], cp[1]), Bounds3f(cp[2], cp[3]));
}
```

该函数的另一个变体通过调用 #raw("CubicBezierControlPoints()") 来计算贝塞尔曲线在指定参数范围内的包围盒。

```
<<Bezier Inline Functions>>+=
Bounds3f BoundCubicBezier(pstd::span<const Point3f> cp, Float uMin,
                          Float uMax) {
    if (uMin == 0 && uMax == 1)
        return BoundCubicBezier(cp);
    auto cpSeg = CubicBezierControlPoints(cp, uMin, uMax);
    return BoundCubicBezier(pstd::span<const Point3f>(cpSeg));
}
```

=== B.2.14 伪随机数生成

#raw("pbrt") 使用 PCG 伪随机数生成器（O’Neill 2014）的一种实现来生成伪随机数。该生成器不仅通过了多种严格的随机性统计测试，其实现也极为高效。

我们将其实现封装在一个小型随机数生成器类 #raw("RNG") 中，可在文件 #raw("util/rng.h") 和 #raw("util/rng.cpp") 中找到。随机数生成器的实现是一门深奥的学问，因此这里不包含也不讨论其实现，只描述所提供的接口。

```
<<RNG Definition>>=
class RNG {
  public:
    <<RNG Public Methods>>
  private:
    <<RNG Private Members>>
};
```

#raw("RNG") 类提供了三个构造函数。第一个构造函数不接受任何参数，会将内部状态设置为合理的默认值。另外两个则允许传入用于初始化其状态的值。PCG 随机数生成器实际上允许用户提供两个 64 位值来配置其运行方式：其中一个从 $2^(63)$ 个不同的 $2^(64)$ 随机数序列中进行选择，另一个则实际上用于选择该序列中的起始位置。许多伪随机数生成器只允许第二种配置方式，而仅靠这种方式并不那么有用：使用彼此独立且不重叠的数值序列，而不是在同一个序列中使用不同的起始位置，能够使生成的值具有更好的非均匀性。

```
<<RNG Public Methods>>=
RNG() : state(PCG32_DEFAULT_STATE), inc(PCG32_DEFAULT_STREAM) {}
RNG(uint64_t seqIndex, uint64_t offset) { SetSequence(seqIndex, offset); }
RNG(uint64_t seqIndex) { SetSequence(seqIndex); }
```

不应在 #raw("pbrt") 中使用 #raw("RNG")，除非通过构造函数提供初始序列索引或调用 #raw("SetSequence()") 方法；否则，系统的不同部分可能会在无意中使用相互关联的伪随机值序列，进而导致令人意外的错误。

```
<<RNG Public Methods>>+=
void SetSequence(uint64_t sequenceIndex, uint64_t offset);
void SetSequence(uint64_t sequenceIndex) {
    SetSequence(sequenceIndex, MixBits(sequenceIndex));
}
```

#raw("RNG") 类定义了一个模板方法 #raw("Uniform()")，该方法返回指定类型的均匀分布随机值。针对各种基本算术类型，提供了该方法的多种特化。

```
<<RNG Public Methods>>+=
template <typename T>
T Uniform();
```

#raw("Uniform()") 的默认实现会尽量确保在使用不受支持的类型调用它时给出有用的错误信息。

```
<<RNG Inline Method Definitions>>=
template <typename T>
T RNG::Uniform() { return T::unimplemented; }
```

针对 #raw("uint32_t") 的一个特化使用 PCG 算法生成 32 位值。这里不包含其实现，因为如果不深入讨论它所采用的伪随机数生成方法的细节，这段代码将令人难以理解。

```
<<RNG Inline Method Definitions>>+=
template <>
uint32_t RNG::Uniform<uint32_t>();
```

有了伪随机性来源之后，还可以提供 #raw("Uniform()") 的其他各种特化。例如，可以使用两个 32 位随机数的位来生成一个均匀分布的 64 位无符号整数。

```
<<RNG Inline Method Definitions>>+=
template <>
uint64_t RNG::Uniform<uint64_t>() {
    uint64_t v0 = Uniform<uint32_t>(), v1 = Uniform<uint32_t>();
    return (v0 << 32) | v1;
}
```

生成均匀分布的有符号 32 位整数所需的代码出人意料地棘手。问题在于，在 C++ 中，将一个超出有符号整数可表示范围的值赋给它属于未定义行为。未定义行为不仅意味着结果未定义，而且原则上意味着此后不再对程序的正确执行提供任何保证。因此，下面的代码经过谨慎编写，以避免整数溢出。在实践中，可以预期优秀的编译器会优化掉这些额外工作。

```
<<RNG Inline Method Definitions>>+=
template <>
int32_t RNG::Uniform<int32_t>() {
    uint32_t v = Uniform<uint32_t>();
    if (v <= (uint32_t)std::numeric_limits<int32_t>::max())
        return int32_t(v);
    return int32_t(v - std::numeric_limits<int32_t>::min()) +
           std::numeric_limits<int32_t>::min();
}
```

一个类似的方法返回伪随机的 #raw("int64_t") 值。

给定界限 $b$，生成一个在范围 $[0 , b - 1]$ 内均匀分布的值通常很有用。#raw("pbrt") 的前两个版本实际上通过计算 #raw("Uniform<int32_t>() % b") 来实现这一点。这种方法存在一个不易察觉的缺陷：当 #raw("b") 不能整除 $2^(32)$ 时，子范围 $[0 , 2^(32) upright("mod") b - 1]$ 中的每个值被选中的概率都会更高。

因此，这里的实现首先使用 32 位算术高效地计算上述余数 $2^(32) upright("mod") b$，并将其存储在变量 #raw("threshold") 中。然后，如果 #raw("Uniform()") 返回的值小于 #raw("threshold")，就丢弃该值并重新生成一个新值。这样得到的数值在取模运算后呈均匀分布，从而得到均匀分布的采样值。

返回值那有些棘手的声明确保了 #raw("Uniform()") 的这个变体仅适用于整数类型。

```
<<RNG Public Methods>>+=
template <typename T>
typename std::enable_if_t<std::is_integral_v<T>, T> Uniform(T b) {
    T threshold = (~b + 1u) % b;
    while (true) {
        T r = Uniform<T>();
        if (r >= threshold)
            return r % b;
    }
}
```

针对 #raw("float") 的 #raw("Uniform()") 特化通过将一个 32 位随机值乘以 $2^(-32)$，在半开区间 $[0 , 1)$ 内生成伪随机浮点数。从数学上讲，该值始终小于 1；它最大只能是 $(2^(32) - 1) / 2^(32)$。然而，在使用浮点算术计算时，有些值仍会舍入为 1。这里通过将该值钳制到小于 1 的最大可表示 #raw("float") 来处理这种情况。这样做会引入极小的偏差，但对于渲染应用而言并无实际影响。

```
<<RNG Inline Method Definitions>>+=
template <>
float RNG::Uniform<float>() {
    return std::min<float>(OneMinusEpsilon, Uniform<uint32_t>() * 0x1p-32f);
}
```

这里还提供了适用于 #raw("double") 的等效方法，但未列出其实现。

借助这个随机数生成器，可以在不生成所有中间值的情况下，在序列中向前或向后跳到另一个位置。#raw("Advance()") 方法提供了这一功能。

```
<<RNG Public Methods>>+=
void Advance(int64_t idelta);
```

=== B.2.15 区间算术

区间算术是一种可用于推理函数在某个取值范围内的取值范围的技术，也可用于界定一系列浮点计算所引入的舍入误差。#raw("Interval") 类为这两种用途都提供了相应功能。

为了理解区间算术的基本思想，例如考虑函数 $f (x) = 2 x$。如果有一个取值区间 $[a , b] ⊂ bold(R)$，那么可以看到，在该区间上，$f$ 的取值范围是区间 $[2 a , 2 b]$。换句话说，$f ([a , b]) ⊂ [2 a , 2 b]$。更一般地说，所有基本算术运算都有各自的#emph[区间扩展]，用于描述它们如何作用于数值区间。例如，给定两个区间 $[a , b]$ 和 $[c , d]$，

#align(center)[$ [a , b] + [c , d] ⊂ [a + c , b + d] . $]

换句话说，如果将两个值相加，其中一个位于范围 $[a , b]$ 内，另一个位于范围 $[c , d]$ 内，那么结果必定位于范围 $[a + c , b + d]$ 内。区间算术有一个重要性质，即它给出的区间是保守的。例如，如果 $f ([a , b]) ⊂ [c , d]$ 且 $c > 0$，那么我们可以确定，$[a , b]$ 中没有任何值会使 $f$ 为负。

在浮点算术中实现时，可以定义区间运算，使其所得区间能够界定真实值。给定函数 $upright("RoundDown")$，它将无法精确表示为浮点数的值向下舍入到下一个更小的浮点数；再给定执行类似向上舍入的函数 $upright("RoundUp")$，则区间加法可以定义为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ [a , b] ⊕ [c , d] ⊂ [upright("RoundDown") (a + c) , upright("RoundUp") (b + d)] . $, text(size: 8.5pt)[( B.18 )])

以这种方式执行一系列浮点计算，是第 6.8.1 节所述运行时误差分析的基础。

#raw("pbrt") 使用区间算术来计算与二次曲面求交时的误差界，还使用基于区间的 #raw("Point3i") 类来存储计算得到的表面上光线交点。#raw("AnimatedTransform::BoundPointMotion()")（包含在在线版中）里用于寻找运动包围盒极值的求零方法同样基于区间算术。

#raw("Interval") 类通过运算符重载提供区间算术功能，从而可以相当轻松地将现有的常规浮点计算改为基于区间的计算。

```
<<Interval Definition>>=
class Interval {
  public:
    <<Interval Public Methods>>
  private:
    <<Interval Private Members>>
};
```

在进一步讨论 #raw("Interval") 之前，我们先定义一些辅助工具函数，用于以指定的舍入方式执行基本算术运算。回顾一下，浮点算术的默认做法是将结果舍入到最接近的可表示浮点数；遇到恰好位于两个值正中间的情况时，则舍入到最接近的偶数值，即其有效数最低位为零的值。然而，为了计算像式 (B.18) 中那样的保守区间，有必要为不同的运算指定不同的舍入模式：计算区间下界时向下舍入，计算上界时向上舍入。

IEEE 浮点标准要求具备控制舍入模式的能力，但遗憾的是，在现代 CPU 上更改舍入模式的代价很高。这样做通常需要清空执行流水线，可能耗费数十个周期。因此，#raw("pbrt") 提供了一些实用函数来执行各种算术运算，并将最终结果向上或向下调整到相邻的可表示浮点数。这会使区间略微偏大，有时还会在不必要时进行调整，但对 #raw("pbrt") 而言，这比承担更改舍入模式的代价更可取。

一些 GPU 提供了可直接执行这些不同运算的内建函数，舍入模式作为指令的一部分指定，且不会带来性能开销。这些函数的其他实现未包含在此处，它们会在相关功能可用时使用这些指令。

```
<<Floating-point Inline Functions>>+=
Float AddRoundUp(Float a, Float b) {
    return NextFloatUp(a + b);
}
Float AddRoundDown(Float a, Float b) {
    return NextFloatDown(a + b);
}
```

除加法外，还有分别用于减法、乘法、除法、平方根和 FMA 的对应方法，此处未列出。

区间可以用单个值初始化，也可以用一对值初始化，后者指定一个宽度非零的区间。

```
<<Interval Public Methods>>=
explicit Interval(Float v) : low(v), high(v) {}
Interval(Float low, Float high)
    : low(std::min(low, high)), high(std::max(low, high)) {}
```

```
<<Interval Private Members>>=
Float low, high;
```

区间还可以通过一个值和一个误差界来指定。请注意，该实现使用舍入算术函数来确保得到保守的区间。

```
<<Interval Public Methods>>+=
static Interval FromValueAndError(Float v, Float err) {
    Interval i;
    if (err == 0)
        i.low = i.high = v;
    else {
        i.low = SubRoundDown(v, err);
        i.high = AddRoundUp(v, err);
    }
    return i;
}
```

许多访问器方法可提供有关区间的信息。#raw("operator[]") 的一种实现未包含在此处，它允许对两个边界值进行索引。

```
<<Interval Public Methods>>+=
Float UpperBound() const { return high; }
Float LowerBound() const { return low; }
Float Midpoint() const { return (low + high) / 2; }
Float Width() const { return high - low; }
```

区间可以转换为近似于它的 #raw("Float")，但只能通过显式类型转换来完成。这可确保区间不会在计算过程中被意外缩减为 #raw("Float")，从而导致最终区间不准确。

```
<<Interval Public Methods>>+=
explicit operator Float() const { return Midpoint(); }
```

#raw("InRange()") 方法的实现会检查给定值是否位于区间内，以及两个区间是否重叠。

```
<<Interval Inline Functions>>=
bool InRange(Float v, Interval i) {
    return v >= i.LowerBound() && v <= i.UpperBound();
}
bool InRange(Interval a, Interval b) {
    return a.LowerBound() <= b.UpperBound() &&
           a.UpperBound() >= b.LowerBound();
}
```

区间的取负运算很直接，因为不需要任何舍入。

```
<<Interval Public Methods>>+=
Interval operator-() const { return {-high, -low}; }
```

加法运算符只需采用适当的舍入方式实现式（B.18）。

```
<<Interval Public Methods>>+=
Interval operator+(Interval i) const {
    return {AddRoundDown(low, i.low), AddRoundUp(high, i.high)};
}
```

减法运算符以及 #raw("+=") 和 #raw("-=") 运算符遵循相同的模式，因此正文中未列出。

区间乘法和除法略微复杂：两个区间各自的 #raw("low") 和 #raw("high") 边界中究竟使用哪一个来确定结果的各个边界，取决于相关值的符号。#raw("Interval") 的乘法运算符实现并未承担精确判断应使用哪些组合的额外开销，而是计算所有组合，再取其中的最小值和最大值。

```
<<Interval Public Methods>>+=
Interval operator*(Interval i) const {
    Float lp[4] = { MulRoundDown(low, i.low),  MulRoundDown(high, i.low),
                    MulRoundDown(low, i.high), MulRoundDown(high, i.high)};
    Float hp[4] = { MulRoundUp(low, i.low),  MulRoundUp(high, i.low),
                    MulRoundUp(low, i.high), MulRoundUp(high, i.high)};
    return {std::min({lp[0], lp[1], lp[2], lp[3]}),
            std::max({hp[0], hp[1], hp[2], hp[3]})};
}
```

除法运算符采用类似的形式，但它必须检查除数区间是否跨越零。如果跨越零，就必须返回一个无穷区间。

区间 #raw("Sqr()") 函数不只是简写；与使用 #raw("operator*") 将区间与自身相乘相比，它有时能计算出更紧的边界。要理解原因，可以考虑两个恰好都具有范围 $[-2 , 3]$ 的独立区间。将它们相乘会得到区间 $[-6 , 9]$。然而，如果将一个区间与自身相乘，我们知道其平方不可能为负。因此，如果一个边界为 $[-2 , 3]$ 的区间与自身相乘，就可以改为返回更紧的区间 $[0 , 9]$。

```
<<Interval Inline Functions>>+=
Interval Sqr(Interval i) {
    Float alow = std::abs(i.LowerBound()), ahigh = std::abs(i.UpperBound());
    if (alow > ahigh)
        pstd::swap(alow, ahigh);
    if (InRange(0, i))
        return Interval(0, MulRoundUp(ahigh, ahigh));
    return Interval(MulRoundDown(alow, alow), MulRoundUp(ahigh, ahigh));
}
```

#raw("Interval") 类还提供了多种其他算术运算，包括 #raw("Abs()")、#raw("Min()")、#raw("Max()")、#raw("Sqrt()")、#raw("Floor()")、#raw("Ceil()")、#raw("Quadratic()") 以及各种三角函数。其实现请参见 #raw("pbrt") 的源代码。

#raw("pbrt") 提供了使用 #raw("Interval") 作为坐标值的三维向量类和点类。这里，#raw("Vector3fi") 末尾的“fi”表示“浮点区间”。得益于第 3.2 节中模板化的 #raw("Vector3") 类、#raw("Point3") 类以及底层 #raw("Tuple3") 类，这些类很容易定义。

```
<<Vector3fi Definition>>=
class Vector3fi : public Vector3<Interval> {
  public:
    <<Vector3fi Public Methods>>
};
```

除了常规构造函数外，还可以通过指定一个基准向量和另一个给出各分量误差界的向量来初始化 #raw("Vector3fi")。

```
<<Vector3fi Public Methods>>=
Vector3fi(Vector3f v, Vector3f e)
    : Vector3<Interval>(Interval::FromValueAndError(v.x, e.x),
                        Interval::FromValueAndError(v.y, e.y),
                        Interval::FromValueAndError(v.z, e.z)) {}
```

一些辅助方法会返回向量各分量的误差界，并指出所存储的值是否含有空区间。

```
<<Vector3fi Public Methods>>+=
Vector3f Error() const {
    return {x.Width() / 2, y.Width() / 2, z.Width() / 2};
}
bool IsExact() const {
    return x.Width() == 0 && y.Width() == 0 && z.Width() == 0;
}
```

此处未列出的 #raw("Point3fi") 类同样使用区间作为坐标值，并提供了 #raw("Point3") 的各项功能。它也提供了 #raw("Error()") 和 #raw("IsExact()") 方法。

== B.3 用户交互

许多函数和类都有助于向用户传递信息。除了整合打印进度条等功能外，将用户通信封装在类似此处的小型 API 之后，还能方便地修改通信机制。例如，如果 #raw("pbrt") 被嵌入一个带图形用户界面的应用程序中，错误信息可以通过对话框或由上层应用程序提供的例程来报告。如果 #raw("printf()") 调用遍布整个系统，要让两个系统良好协作就会更加困难。

=== B.3.1 文件操作

一些实用例程使读写磁盘文件变得容易。#raw("ReadFileContents()") 以字符串形式返回文件内容；对于使用 #emph[gzip] 算法压缩的文件，#raw("ReadDecompressedFileContents()") 会先解压再返回其内容。#raw("WriteFileContents()") 将字符串的内容写入文件。请注意，使用 #raw("std::string") 并不意味着文件内容必须是文本：二进制数据，包括空字符，都可以存储在 #raw("std::string") 中。

```
<<File and Filename Function Declarations>>=
std::string ReadFileContents(std::string filename);
std::string ReadDecompressedFileContents(std::string filename);
bool WriteFileContents(std::string filename, const std::string &contents);
```

#raw("pbrt") 中有许多部分需要读取存储浮点值的文本文件，例如读取实测光谱分布的代码。#raw("ReadFloatFile()") 函数可用于此类场景；它会解析由空白字符分隔的数字组成的文本文件，并将解析出的值返回到 #raw("vector") 中。为支持注释，解析代码会忽略井号（#raw("#")）之后直至该行行尾的所有文本。

```
<<File and Filename Function Declarations>>+=
std::vector<Float> ReadFloatFile(std::string filename);
```

=== B.3.2 字符编码与 Unicode

作为一个渲染系统，#raw("pbrt") 对文本处理的关注相对较少。不过，场景描述是以文本形式提供的，用户也可以通过文本形式的命令行参数配置系统，包括指定要解析的场景描述文件以及最终渲染图像的文件名。早期版本的 #raw("pbrt") 隐含地假定所有文本都采用 ASCII 编码，其中每个字符用单个字节表示。ASCII 共有 95 个可打印字符。用十六进制表示时，它们的值从表示空格的 $20_(16)$ 到表示波浪号的 $7 upright(e)_(16)$。

采用 ASCII 意味着这些文本中只能使用从 A 到 Z 的拉丁字母，既不允许使用带重音符号的字母，也不支持用中文、日文或印地语所使用的天城文写成的文本。（表情符号同样无法使用，不过我们不确定能否直接渲染一幅名为 🚒.exr 的图像是否值得投入关注。）

这一版本的 #raw("pbrt") 使用 Unicode（Unicode Consortium 2020）来表示文本。在撰写本书时，Unicode 能够表示近 150,000 个字符，这些字符来自涵盖多种语言的书写系统。（在 Unicode 中，#emph[文字系统]（script）是指某种语言的书写系统所使用的一组字母和符号。）幸运的是，#raw("pbrt") 中处理文本的大部分代码几乎未受这次向 Unicode 迁移的影响；不过，如果要阅读或修改 #raw("pbrt") 中处理字符串的代码，理解其底层原理仍然十分重要。

Unicode 为每个字符关联一个唯一的数字#emph[码点]（code point）；码点记作 U+$n$，其中 $n$ 是一个十六进制整数。#footnote[对于已经熟悉 Unicode 的读者，我们承认本节中“字符”一词的用法并不严格；Unicode 区分了#emph[抽象字符]、#emph[编码字符]和#emph[用户感知字符]，它们各自有明确的定义，且都与#emph[字形]（glyph）不同——字形是字体为显示而定义的形状。在本书中，我们通常将码点等同于字符，但需要说明的是，这种等同并不总是成立。]ASCII 字符的码点与 ASCII 编码一致，因此“#raw("~")”既对应 ASCII 的 $7 upright(e)_(16)$，也对应 U+007e。字母 ü 的码点是 U+00fc，汉字“光”的码点是 U+5149。

Unicode 还定义了若干种#emph[编码]（encoding），用于将码点映射为字节值序列。最简单的是 UTF-32，它用 4 个字节（32 位）表示每个码点。UTF-32 的优点是所有码点占用相同的存储空间，这使得诸如查找字符串中第 $n$ 个码点之类的操作变得容易；但它表示 ASCII 字符所需的存储空间是 ASCII 编码的四倍，如果文本以 ASCII 为主，这就是一个缺点。

UTF-8 使用可变数量的字节来表示每个码点。ASCII 字符用一个字节表示，其值等于该字符的码点值，因此纯 ASCII 文本天然就是 UTF-8 编码的。U+007f 之后的码点则根据其大小用 2、3 或 4 个字节编码。因此，在没有辅助数据结构的情况下，查找第 $n$ 个码点需要从字符串开头开始扫描。（不过，这一操作在 #raw("pbrt") 中并不重要。）

UTF-16 处于一个尴尬的中间地带；它用两个字节编码大多数码点，但对于无法用两个字节表示的码点则需要四个字节。它兼具 UTF-32 的缺点（若文本以 ASCII 为主则会浪费空间），却几乎没有换来什么好处。不过，Windows API 使用了 UTF-16，因此我们不得不了解它。

#raw("pbrt") 没有支持多种编码，而是统一采用 UTF-8。它使用 #raw("std::string") 来表示 UTF-8 编码的字符串，这不会带来任何问题，因为在 C++ 中 #raw("std::string") 本质上就是字节数组。然而，需要牢记的是：对 #raw("std::string") 中第 $n$ 个元素进行索引并不一定返回字符串的第 $n$ 个字符，而且 #raw("size()") 方法返回的是字符串中存储的字节数，而不一定是它所包含的字符数。

既然选择了 UTF-8，我们就必须确保：用户以其他编码输入的任何内容都要转换为 UTF-8，并且在调用系统库函数时使用的字符串都要转换为这些函数所采用的字符编码。例如，OSX 和大多数版本的 Linux 现在都将系统区域设置（locale）设为 UTF-8 编码，这使得命令行 shell 会将程序的命令行参数编码为 UTF-8。因此在这些系统上，#raw("pbrt") 假定传递给 #raw("main()") 函数的 #raw("argv") 参数已经是 UTF-8 编码的。而在 Windows 上，命令行参数以 ASCII 或 UTF-16 形式提供；#raw("pbrt") 采用后者并将其转换为 UTF-8。

#raw("GetCommandLineArguments()") 函数负责处理这些细节，它将提供的命令行参数以 UTF-8 编码的形式返回到一个 #raw("std::string") 向量中。

```
<<Command-line Argument Utility Functions>>=
std::vector<std::string> GetCommandLineArguments(char *argv[]);
```

#raw("pbrt") 提供了两个函数，用于在 UTF-8 与 UTF-16 编码之间进行双向转换，其中 UTF-16 使用由 16 位值组成的字符串 #raw("std::u16string")。这两个函数都是对 C++ 标准库所提供功能的简单封装。

```
<<String Utility Function Declarations>>=
std::string UTF8FromUTF16(std::u16string str);
std::u16string UTF16FromUTF8(std::string str);
```

Windows 还带来了额外的复杂性：它使用类型 #raw("std::wchar_t") 作为 UTF-16 编码字符串的元素类型。在 Windows 上该类型为 16 位，但 C++ 标准并未规定其大小。因此，#raw("pbrt") 在 Windows 上还提供了额外的函数，用于与以 #raw("std::wchar_t") 存储元素的 UTF-16 编码 #raw("std::wstring") 相互转换。

```
<<String Utility Function Declarations>>+=
#ifdef PBRT_IS_WINDOWS
std::wstring WStringFromUTF8(std::string str);
std::string UTF8FromWString(std::wstring str);
#endif // PBRT_IS_WINDOWS
```

文件名同样需要注意。在 Linux 上，文件名可以是任意字节串，只有用于分隔路径组件的正斜杠“/”和作为 C 语言字符串结束标记的 U+0000 除外。因此，UTF-8 编码的文件名（斜杠除外）无需额外处理即可支持，尽管非有效 UTF-8 字符串的文件名也是允许的。OSX 和 Windows 都使用 Unicode 表示文件名，分别采用 UTF-8 和 UTF-16 编码。

因此，前面介绍的 #raw("ReadFileContents()") 和 #raw("WriteFileContents()") 函数都会在 Windows 上将文件名转换为 UTF-16，从而允许调用者直接向它们传入 UTF-8 编码的字符串。#raw("pbrt") 还进一步提供了 #raw("FOpenRead()") 和 #raw("FOpenWrite()") 函数，它们封装了 #raw("fopen()") 的功能。在 Windows 上，这两个函数会先执行 UTF-16 文件名转换，然后调用 #raw("_wfopen()") 来代替 #raw("fopen()")。

得益于 UTF-8 设计中的一个关键特性，#raw("pbrt") 中支持 Unicode 所需的进一步改动很少：不仅 ASCII 字符在 UTF-8 中以单字节表示且值相同，而且可以保证用于编码非 ASCII 码点的任何字节都不会等于某个 ASCII 值。（实际上，这意味着由于 8 位 ASCII 值的最高位为 0，UTF-8 中用于非 ASCII Unicode 字符的任何字节的最高位总是为 1。）

为了理解 UTF-8 这一设计特性的价值，可以考虑解析 #raw("pbrt") 中的场景描述。例如，当解析器遇到一个左双引号 #raw("\"") 时，它会将之后的所有字节复制到一个 #raw("std::string") 中，直到遇到右引号；如果在右引号之前遇到换行符，则报错。在 UTF-8 中，引号 U+0022 被编码为 $22_(16)$，换行符 U+000a 被编码为 $0 upright(a)_(16)$。由于字节值 $22_(16)$ 和 $0 upright(a)_(16)$ 不会被用于编码任何其他码点，解析器可以对 Unicode 完全不加理会，像以前一样将字节复制到字符串中，直到遇到一个 $22_(16)$ 字节。对于解析代码而言，字符串中的字节值表示的是纯 ASCII 还是来自其他文字系统的字符，并无区别。

更一般地说，由于 #raw("pbrt") 在其场景描述格式的定义中不使用任何非 ASCII 字符，解析器可以继续逐字节地工作，而无需关心每个字节是否是多字节 UTF-8 字符的一部分。

=== B.3.3 字符串的打印与格式化

#raw("Printf()") 和 #raw("StringPrintf()") 分别对 C 语言的 #raw("printf()") 和 #raw("sprintf()") 函数进行了改进。二者都支持 #raw("printf()") 和 #raw("sprintf()") 的所有格式化指令，但具有以下改进：

- 使用 #raw("%f") 时，浮点值会以足够多的位数输出，从而精确表示其数值。遗憾的是，这并不是 C 语言例程的默认行为。

- #raw("%d") 指令可直接用于所有整数类型；无需为 #raw("int64_t") 或 #raw("size_t") 等类型的值添加额外的限定符。

- #raw("%s") 可用于任何提供 #raw("ToString()") 方法的类，而 #raw("pbrt") 中几乎所有类都提供了该方法。（它也可用于 #raw("std::string") 以及 C++ 标准库中的许多容器类。）



我们发现，这三项能力中的最后一项对于调试和跟踪系统的运行尤其有用。这些函数实现在 #raw("util/print.h") 和 #raw("util/print.cpp") 中。

#raw("StringPrintf()") 还有一个增强之处：它会以 #raw("std::string") 的形式直接返回结果，使调用者无需担心为结果分配足够大的内存。

```
<<Printing Function Declarations>>=
template <typename... Args>
void Printf(const char *fmt, Args &&... args);
template <typename... Args>
std::string StringPrintf(const char *fmt, Args &&... args);
```

=== B.3.4 错误报告

有几个函数可用于向用户传递信息，它们由文件 #raw("[EntityList: util/cmd: -:\nerror.h]") 和 #raw("util/error.cpp") 提供。这些函数应当用于报告场景描述文件中的错误，或在场景描述缺少光源等情况下发出警告。每个函数都接受一个 #raw("FileLoc") 指针；解析器使用该结构记录特定词元来自哪个文件以及哪一行。在初始化场景描述的过程中，这些指针会传递给对象创建例程，以便错误消息能够包含这些信息。

```
<<Error Reporting Function Declarations>>=
void Warning(const FileLoc *loc, const char *message);
void Error(const FileLoc *loc, const char *message);
[[noreturn]] void ErrorExit(const FileLoc *loc, const char *message);
```

所有这些函数都有调用 #raw("StringPrintf()") 的变体，因此可以使用 #raw("printf") 风格的格式字符串来打印额外参数的值。下面是用于 #raw("Warning()") 的版本：

```
<<Error Reporting Inline Functions>>=
template <typename... Args>
void Warning(const FileLoc *loc, const char *fmt, Args &&... args) {
    Warning(loc, StringPrintf(fmt, std::forward<Args>(args)...).c_str());
}
```

对于无法获得 #raw("FileLoc *") 的情况，还有相应的警告和错误函数，它们只接受格式字符串及其参数。（或者，也可以向上述方法的 #raw("FileLoc *") 参数传入 #raw("nullptr")。）

```
<<Error Reporting Function Declarations>>+=
template <typename... Args>
void Warning(const char *fmt, Args &&... args);
template <typename... Args>
void Error(const char *fmt, Args &&... args);
template <typename... Args>
[[noreturn]] void ErrorExit(const char *fmt, Args &&... args);
```

=== B.3.5 日志记录

文件 #raw("util/log.h") 和 #raw("util/log.cpp") 提供了记录程序执行过程的机制。这些机制旨在用于调试以及其他面向程序员的任务；输出的日志会包含发出日志调用的源文件和行号、调用发生的日期和时间，以及发出调用的线程等信息。

其中最重要的是 #raw("LOG_VERBOSE()")、#raw("LOG_ERROR()") 和 #raw("LOG_FATAL()")。它们都接受一个带有 #raw("printf") 风格格式化指令的格式字符串，后接数量可变的参数来提供相应的值。它们的实现最终都会调用 #raw("StringPrintf()")，因此可以使用它提供的所有附加功能。

可以通过 #raw("pbrt") 的命令行选项 #raw("–log-level") 控制要打印哪些消息。指定的日志级别由 #raw("LogLevel") 枚举表示，其中一个枚举值存储在全局变量中。如果使用 #raw("–log-file") 选项，则会打开一个 #raw("FILE *") 来存储日志消息。

```
<<LogLevel Definition>>=
enum class LogLevel { Verbose, Error, Fatal, Invalid };
```

```
<<LogLevel Global Variable Declaration>>=
namespace logging {
extern LogLevel logLevel;
extern FILE *logFile;
} // namespace logging
```

下面是 #raw("LOG_VERBOSE()") 的实现；另外两个与之类似。有一点技巧需要注意：该宏谨慎地使用了短路运算符 #raw("&&")，因此它不仅会展开为一条语句，从而可以安全地用在不带花括号的 #raw("if") 语句之后，而且在未指定详细日志记录时，格式字符串之后的参数也不会被求值。这样一来，日志代码可以安全地调用那些可能需要为参数值执行大量计算的函数，同时在不需要其结果时不必付出相应的计算代价。

```
<<Logging Macros>>=
#define LOG_VERBOSE(...)                                             \
    (pbrt::LogLevel::Verbose >= logging::logLevel &&                 \
     (pbrt::Log(LogLevel::Verbose, __FILE__, __LINE__, __VA_ARGS__), \
      true))
```

底层的 #raw("Log()") 函数负责处理日志条目的格式化细节，并在 GPU 执行期间将日志消息存储到内存缓冲区中；此时，这些消息最终会被复制回 CPU 并打印出来。

=== B.3.6 断言与运行时错误检查

文件 #raw("util/check.h") 定义了若干用于在运行时检查意外值的功能。#raw("pbrt") 使用这些功能代替系统提供的 #raw("assert()") 宏，因为它们能在断言失败时提供更多信息，指出是哪些值导致了失败。这些功能只应用于系统无法恢复的错误，并且只能用于系统实现本身造成的错误：用户输入等方面的错误应使用更友好的 #raw("Warning()") 和 #raw("Error()") 函数来检测和报告。

首先，#raw("CHECK()") 取代了 #raw("assert()")，在指定条件不成立时发出致命错误。另一个此处未列出的 #raw("DCHECK()") 宏提供类似的功能，但只在调试构建中启用。

```
<<CHECK Macro Definitions>>=
#define CHECK(x) (!(!(x) && (LOG_FATAL("Check failed: %s", #x), true)))
```

断言的一种常见用途是检查两个值之间的关系，例如二者是否相等，或者其中一个是否严格小于另一个。下面的宏用于执行这些操作，它们都会转而调用一个共用的宏。（同样也有仅用于调试构建、带 #raw("D") 前缀的对应变体。）

```
<<CHECK Macro Definitions>>+=
#define CHECK_EQ(a, b) CHECK_IMPL(a, b, ==)
#define CHECK_NE(a, b) CHECK_IMPL(a, b, !=)
#define CHECK_GT(a, b) CHECK_IMPL(a, b, >)
#define CHECK_GE(a, b) CHECK_IMPL(a, b, >=)
#define CHECK_LT(a, b) CHECK_IMPL(a, b, <)
#define CHECK_LE(a, b) CHECK_IMPL(a, b, <=)
```

#raw("CHECK_IMPL()") 中有三点值得注意。第一，它谨慎地只对所提供的表达式求值一次，并将结果存储在变量 #raw("va") 和 #raw("vb") 中。这保证了当表达式包含副作用时，例如 #raw("var++")，不会引入意外行为。第二，检查失败时，错误消息不仅会包含该检查的源代码形式，还会包含导致失败的值。有时仅凭这些附加信息就足以调试问题。最后，它通过一个只迭代一次的 #raw("do")/#raw("while") 循环实现；因此它是一条单独的 C++ 语句，可以用于不带花括号的 #raw("if") 语句。

```
<<CHECK_IMPL Macro Definition>>=
#define CHECK_IMPL(a, b, op)                                              \
    do {                                                                  \
        auto va = a;                                                      \
        auto vb = b;                                                      \
        if (!(va op vb))                                                  \
            LOG_FATAL("Check failed: %s " #op " %s with %s = %s, %s = %s",\
                      #a, #b, #a, va, #b, vb);                            \
    } while (false) /* swallow semicolon */
```

当 #raw("CHECK") 失败时，不仅会打印错误消息，#raw("pbrt") 还会打印堆栈跟踪，展示程序在该时刻执行状态的一些上下文。此外，#raw("CheckCallbackScope") 类可用于提供有关当前程序状态的附加信息，这些信息会在 #raw("CHECK") 失败时打印出来。

错误处理系统维护着一份活动 #raw("CheckCallbackScope") 对象的列表。如果 #raw("CHECK") 失败，它会对列表中的每个对象调用所提供的回调，以获取错误字符串。

```
<<CheckCallbackScope Public Methods>>=
CheckCallbackScope(std::function<std::string(void)> callback);
```

因此，可以这样使用：

```
Point2i currentPixel; /* Variable that is updated during rendering */
CheckCallbackScope callbackScope([&]() {
    return StringPrintf("The current pixel is %s", currentPixel);
});
// Render...
```

以便在错误输出中包含当前像素坐标。预期 #raw("CheckCallbackScope") 对象会在栈上分配；例如，当函数返回时，它所声明的 #raw("CheckCallbackScope") 会离开作用域，并由其析构函数从活动回调作用域中移除。

在广泛使用随机采样的系统中，尤其可能出现某些允许偶尔发生、但频繁发生就意味着存在错误的异常情况。（微表面分布实现中就有一个这样的例子：入射方向与出射方向恰好相反时，半角向量会退化。渲染器需要在这种情况发生时加以处理，但它应当很少发生。）因此，#raw("pbrt") 还提供了一个 #raw("CHECK_RARE(freq, cond)") 宏，该宏接受允许失败的最大频率以及要检查的条件。程序执行结束时，对于任何条件发生得过于频繁的情况，都会发出错误。

=== B.3.7 显示图像

#raw("pbrt") 支持一种简单的基于套接字的协议，使其能够与可显示图像的外部程序通信，这些程序既可以运行在同一台机器上，也可以运行在 #raw("pbrt") 所在机器之外的远程系统上。#footnote[Thomas Müller 的 #raw("tev") 图像查看器（可从 #emph[https://github.com/Tom94/tev] 获取）支持该协议。] 当命令行中提供 #raw("–display-server") 选项时，调用的正是这一机制。

如果已与这样的显示程序建立了连接，那么有一系列函数可以方便地用它来可视化任意图像数据。这对于调试或理解 #raw("pbrt") 的执行过程尤其有用。

#raw("DisplayStatic()") 会使指定尺寸的图像被显示出来。所指定的图像通道名称的数量决定了图像的通道数。所提供的回调函数会针对整幅图像的各个图块被反复调用，每次调用都会为每个指定的图像通道提供一个单独的缓冲区。这些缓冲区应按扫描线顺序填充给定图块范围内的值。

```
<<DisplayServer Function Declarations>>=
void DisplayStatic(std::string title, Point2i resolution,
    std::vector<std::string> channelNames,
    std::function<void(Bounds2i, pstd::span<pstd::span<Float>>)> getValues);
```

#raw("DisplayDynamic()") 与之类似，但回调函数会在程序执行期间被反复调用，以获取动态数据的最新值。

```
<<DisplayServer Function Declarations>>+=
void DisplayDynamic(std::string title, Point2i resolution,
    std::vector<std::string> channelNames,
    std::function<void(Bounds2i, pstd::span<pstd::span<Float>>)> getValues);
```

还有一些额外的便捷函数，可接受 #raw("Image") 用于静态和动态显示。它们的实现负责提供必要的回调例程，将数据从图像复制到所提供的缓冲区中。

```
<<DisplayServer Function Declarations>>+=
void DisplayStatic(std::string title, const Image &image,
                   pstd::optional<ImageChannelDesc> channelDesc = {});
void DisplayDynamic(std::string title, const Image &image,
                    pstd::optional<ImageChannelDesc> channelDesc = {});
```

=== B.3.8 进度报告

#raw("ProgressReporter") 类向用户反馈任务已完成的部分以及预计还需要多长时间。例如，各种 #raw("Integrator::Render()") 方法的实现通常使用 #raw("ProgressReporter") 来显示渲染进度。其实现会打印一行加号、已用时间以及估计的剩余时间。

```
<<ProgressReporter Definition>>=
class ProgressReporter {
  public:
    <<ProgressReporter Public Methods>>
  private:
    <<ProgressReporter Private Methods>>
    <<ProgressReporter Private Members>>
};
```

构造函数接受要完成的工作单元总数（例如，将要追踪的相机光线总数）以及一个描述所执行任务的简短字符串。如果 #raw("gpu") 参数为 #raw("true")，则跟踪 GPU 上的执行情况。此时，实现必须处理 CPU 与 GPU 操作异步这一事实，其做法是在每次 #raw("Update()") 调用时向 GPU 命令流中添加事件，然后定期确定哪些事件已完成，从而报告相应的进度。详情请参见源代码。

```
<<ProgressReporter Public Methods>>=
ProgressReporter(int64_t totalWork, std::string title, bool quiet,
                 bool gpu = false);
```

一旦创建了 #raw("ProgressReporter")，每次调用其 #raw("Update()") 方法都表示已完成一个工作单元。可以传入一个可选的整数值，表示已完成多个单元。调用 #raw("Done()") 表示所有工作均已完成。最后，自创建 #raw("ProgressReporter") 以来的已用时间可通过 #raw("ElapsedSeconds()") 方法获得。这一量必须为进度更新而跟踪，并且通常也很有用。

```
<<ProgressReporter Public Methods>>+=
void Update(int64_t num = 1);
void Done();
double ElapsedSeconds() const;
```

== B.4 容器与内存管理

文件 #raw("util/containers.h") 中提供了多种容器数据结构，它们是对标准库所提供容器的扩展。

首先是 #raw("InlinedVector")。这里不描述其实现，但要注意它是 #raw("std::vector") 的扩展版本，在类定义中预分配了少量向量元素的存储空间。因此，对于较短的向量，使用它无需承担动态内存分配的开销。例如，它在 #raw("Image") 类中被大量使用。

其类声明的形式如下：

```
template <typename T, int N, class Allocator = /* ... */>
class InlinedVector;
```

#raw("N") 的值指定了通过类定义中的内联分配来处理的元素数量。

尽管 C++ 标准库通过 #raw("std::unordered_map") 提供了哈希表，#raw("pbrt") 还额外提供了一个 #raw("HashMap")，此处同样不包含其代码。它存在的原因有二：其一，标准库中的哈希表被规定为即使表被重新调整大小，指向表中元素的指针也不会改变，这进而要求为每个元素进行动态内存分配。其二，GPU 渲染路径需要一个可以从 GPU 代码中使用的哈希表。其类声明的形式如下：

```
template <typename Key, typename Value, typename Hash = std::hash<Key>,
          typename Allocator = /* ... */>
class HashMap;
```

它的主要方法具有如下签名：

```
void Insert(const Key &key, const Value &value);
bool HasKey(const Key &key) const;
const Value &operator[](const Key &key) const;
```

=== B.4.1 二维数组

虽然对表示二维数组的一维内存缓冲区进行索引并不困难，但拥有一个处理此任务的模板类有助于使系统中其他地方的代码更简洁、更易于验证。#raw("Array2D") 在 #raw("pbrt") 中就扮演着这一角色。

```
<<Array2D Definition>>=
template <typename T> class Array2D {
  public:
    <<Array2D Type Definitions>>
    <<Array2D Public Methods>>
  private:
    <<Array2D Private Members>>
};
```

该数组定义在由 #raw("extent") 指定的二维区域上；其下界不一定必须是 $(0 , 0)$。

```
<<Array2D Private Members>>=
Bounds2i extent;
Allocator allocator;
T *values;
```

#raw("Array2D") 提供了多种构造函数，包括用常量值初始化其条目的构造函数，以及通过起始和结束迭代器初始化的构造函数。下面是对条目进行默认初始化的那个构造函数。

```
<<Array2D Public Methods>>=
Array2D(Bounds2i extent, Allocator allocator = {})
    : extent(extent), allocator(allocator) {
    int n = extent.Area();
    values = allocator.allocate_object<T>(n);
    for (int i = 0; i < n; ++i)
        allocator.construct(values + i);
}
```

可以使用 #raw("Point2i") 对数组进行索引，该点应位于指定的范围内。在将该点平移到包围盒原点之后，执行通常的索引计算来找到对应的值。#raw("Array2D") 还提供了此方法的 #raw("const") 版本，以及一个接受一对整数的 #raw("operator()")。

```
<<Array2D Public Methods>>+=
T &operator[](Point2i p) {
    DCHECK(InsideExclusive(p, extent));
    p.x -= extent.pMin.x;
    p.y -= extent.pMin.y;
    return values[p.x + (extent.pMax.x - extent.pMin.x) * p.y];
}
```

有几个方法给出数组的总大小以及各个维度的大小。

```
<<Array2D Public Methods>>+=
int size() const { return extent.Area(); }
int XSize() const { return extent.pMax.x - extent.pMin.x; }
int YSize() const { return extent.pMax.y - extent.pMin.y; }
```

也可以直接对数组的元素进行迭代。

```
<<Array2D Public Methods>>+=
iterator begin() { return values; }
iterator end() { return begin() + size(); }
```

=== B.4.2 驻留对象

如果内存中存储着同一对象的许多实例，尤其是当对象较大时，#emph[驻留]（interning）技术会很有帮助。采用该技术时，每个唯一对象只存储一份副本，所有对它的使用都引用该副本。（因此该技术通常只对只读数据有用。）#raw("pbrt") 对场景描述中的变换以及 C.2.1 节中定义的场景实体对象中的字符串都使用了驻留技术。对于复杂场景，消除冗余副本所带来的内存节省可能非常可观。

#raw("InternCache") 类管理这样的缓存。它是一个模板类，基于所管理的类型及其哈希函数。由它管理的类型必须提供相等运算符，以便它能够找到匹配项。

```
template <typename T, typename Hash = std::hash<T>>
class InternCache;
```

除构造函数之外，#raw("InternCache") 提供了单个方法 #raw("Lookup()") 的两种变体。它们的签名如下。两者都将所提供对象的单一副本存储在哈希表中，并使用互斥量以允许多线程并发访问。第一个 #raw("Lookup()") 方法使用传递给 #raw("InternCache") 构造函数的分配器为对象本身分配内存，并复制所提供的项来初始化存储在缓存中的对象。第二个方法接受一个用户提供的创建回调函数，其签名如下所示。这允许进行更复杂的对象初始化——例如 #raw("LightBase::LookupSpectrum()") 方法中就用到了这一点。

```
const T *Lookup(const T &item);

/* F: T *create(Allocator alloc, const T &item) */
template <typename F> const T *Lookup(const T &item, F create);
```

注意，#raw("Lookup()") 方法返回指向对象共享实例的指针。对于相等的对象，它们总是返回相同的指针，因此可以使用指针相等性测试来判断与缓存返回值是否相等。对于大型或复杂的对象，更高效的相等性测试是驻留技术的又一好处。

#raw("InternedString") 是一个便捷类，用于存储在 #raw("InternCache") 中的字符串。使用它可以明确表明字符串指针指向的是一个驻留字符串，这有助于使代码更清晰。

```
<<InternedString Definition>>=
class InternedString {
public:
    <<InternedString Public Methods>>
private:
    const std::string *str = nullptr;
};
```

它还提供了一个到 #raw("std::string") 的自动转换运算符，使用户无需自行解引用指针。此外还提供了与字符串以及 #raw("const char *") 的比较运算符。

```
<<InternedString Public Methods>>=
InternedString(const std::string *str) : str(str) {}
operator const std::string &() const { return *str; }
```

=== B.4.3 类型集合

在 #raw("pbrt") 的波前渲染路径中，对类型集合执行各种操作很有用（例如，为每一种可能的 #raw("Material") 类型实例化一个模板函数）。C++ 并不直接支持这类操作，但通过运用一些模板编程技术，可以提供这些能力。

首先，我们定义 #raw("TypePack")。它是一个不包含任何非 #raw("static") 数据的结构体，其用途是定义一种表示类型集合的类型，也就是模板参数包中给出的那些类型。它还提供了一个便捷的 #raw("count") 成员变量，用于给出类型的数量。

```
<<TypePack Definition>>=
template <typename... Ts>
struct TypePack {
    static constexpr size_t count = sizeof...(Ts);
};
```

#raw("IndexOf") 给出某个给定类型在 #raw("TypePack") 所含类型中的索引。下面是其通用模板的结构声明；只有当给定类型实际上不在类型包中时，它才会被实例化。在这种情况下，我们可以利用一个 C++ 技巧来确保输出合理的错误消息：由于只有在给定具体类型 #raw("T") 时，下面 #raw("static_assert") 的条件才能在编译期求值（尽管它显然始终为 #raw("false")），因此只有当这一版本的 #raw("IndexOf") 被实例化时，才会输出该错误消息。

```
<<TypePack Operations>>=
template <typename T, typename... Ts>
struct IndexOf {
    static constexpr int count = 0;
    static_assert(!std::is_same_v<T, T>, "Type not present in TypePack");
};
```

第一个模板特化处理 #raw("TypePack") 中的第一个类型与给定类型 #raw("T") 相匹配的情况。在这种情况下，索引为零。

```
<<TypePack Operations>>+=
template <typename T, typename... Ts>
struct IndexOf<T, TypePack<T, Ts...>> {
    static constexpr int count = 0;
};
```

另一个模板特化处理 #raw("T") 不是第一个类型的情况。最终计数加一，并通过递归模板实例化检查下一个类型。请注意，由于涉及的所有类型在编译期都是已知的，因此最终值是一个编译期常量（#raw("constexpr") 限定符也证明了这一点）。

```
<<TypePack Operations>>+=
template <typename T, typename U, typename... Ts>
struct IndexOf<T, TypePack<U, Ts...>> {
    static constexpr int count = 1 + IndexOf<T, TypePack<Ts...>>::count;
};
```

我们会发现，能够为一组类型中的每一种都套上一个模板类是很有用的。#raw("MapType") 提供了这一操作。其基准情形是仅含一个元素的类型包。

```
<<TypePack Operations>>+=
template <template <typename> class M, typename T>
struct MapType<M, TypePack<T>> {
    using type = TypePack<M<T>>;
};
```

更多类型的情况通过递归来处理。此处未列出的 #raw("Prepend") 会给出将某个给定类型前置到由其他类型构成的 #raw("TypePack") 之后所得到的 #raw("TypePack")。

```
<<TypePack Operations>>+=
template <template <typename> class M, typename T, typename... Ts>
struct MapType<M, TypePack<T, Ts...>> {
    using type = typename Prepend<M<T>,
        typename MapType<M, TypePack<Ts...>>::type>::type;
};
```

最后，我们将定义一个 #raw("ForEachType()") 函数，它会针对 #raw("TypePack") 中的每一种类型调用一次所提供的函数（假定该函数是模板函数）。一般情形会剥离第一个类型并调用所提供的函数，然后对 #raw("TypePack") 中剩余的类型进行递归调用。这里采用了一种略有不同的递归表达方式：使用一个类型为 #raw("TypePack") 的临时变量实例，专门用来记录尚待处理的类型。

```
<<TypePack Operations>>+=
template <typename F, typename T, typename... Ts>
void ForEachType(F func, TypePack<T, Ts...>) {
    func.template operator()<T>();
    ForEachType(func, TypePack<Ts...>());
}
```

空的 #raw("TypePack") 是终止递归的基准情形。

```
<<TypePack Operations>>+=
template <typename F> void ForEachType(F func, TypePack<>) {}
```

=== B.4.4 标记指针

#raw("TaggedPointer") 类是 #raw("pbrt") 处理多态类型的核心。它接收一个指向已知类型对象的指针，并利用指针中多出的位来编码该对象的实际类型，即对其进行#emph[标记]。当需要动态分派或执行其他特定于类型的操作时，可以从指针中提取对象的类型。#footnote[我们的 #raw("TaggedPointer") 实现派生自 Facebook 开源 #emph[folly] 库中的 #raw("DiscriminatedPtr")。] 该类的实现位于文件 #raw("util/taggedptr.h") 中。

#raw("TaggedPointer") 是一个模板类，要求在编译期给出它可能表示的所有类型。请注意，这种方法因此无法在运行时加载新类型的额外类定义，而基于虚函数的常规多态方法则可以做到这一点。

```
<<TaggedPointer Definition>>=
template <typename... Ts>
class TaggedPointer {
  public:
    <<TaggedPointer Public Types>>
    <<TaggedPointer Public Methods>>
  private:
    <<TaggedPointer Private Members>>
};
```

标记指针的所有可能类型都通过一个公开的类型定义给出。

```
<<TaggedPointer Public Types>>=
using Types = TypePack<Ts...>;
```

现代处理器普遍使用 64 位指针，可寻址 $2^(64)$ 字节的内存。如今，几十到几百 GB 的内存容量十分常见，这与 64 位指针能够寻址的#emph[数十亿] GB 内存相去甚远。因此，处理器会以更少的位数来规定其可寻址内存空间的大小。直到不久前，CPU 上普遍采用 48 位地址空间，不过最近已提高到 57 位。虽然单个系统拥有 $2^(57)$ 字节 RAM 仍然难以想象，但大型地址空间在集群计算中很有用，例如许多机器可以呈现统一的地址空间，或者可以将指针映射到离线存储中的数据。

因此，#raw("TaggedPointer") 会占用指针的高位来编码类型。即便采用 57 位地址空间，仍然还剩 7 位，可以表示 $2^(7)$ 种类型，远超 #raw("pbrt") 的需要。

```
<<TaggedPointer Private Members>>=
static constexpr int tagShift = 57;
static constexpr int tagBits = 64 - tagShift;
```

#raw("tagMask") 是一个位掩码，用于提取类型标记所在的位；#raw("ptrMask") 则用于提取原始指针。

```
<<TaggedPointer Private Members>>+=
static constexpr uint64_t tagMask = ((1ull << tagBits) - 1) << tagShift;
static constexpr uint64_t ptrMask = ~tagMask;
```

现在可以实现主要的 #raw("TaggedPointer") 构造函数。给定一个已知类型为 #raw("T") 的指针，它会调用 #raw("TypeIndex()") 方法来获取该类型的整数索引。随后，将原始指针与该整数类型索引组合起来，并把后者移入指针值中未使用的位，以此设置 #raw("bits") 成员。

```
<<TaggedPointer Public Methods>>=
template <typename T>
TaggedPointer(T *ptr) {
    uintptr_t iptr = reinterpret_cast<uintptr_t>(ptr);
    constexpr unsigned int type = TypeIndex<T>();
    bits = iptr | ((uintptr_t)type << tagShift);
}
```

```
<<TaggedPointer Private Members>>+=
uintptr_t bits = 0;
```

#raw("TypeIndex()") 方法的大部分工作由上一节定义的 #raw("IndexOf") 结构完成。不过，还需要一个额外的索引来表示空指针，因此索引 0 用于表示空指针，其余索引都加一。

```
<<TaggedPointer Public Methods>>+=
template <typename T>
static constexpr unsigned int TypeIndex() {
    using Tp = typename std::remove_cv_t<T>;
    if constexpr (std::is_same_v<Tp, std::nullptr_t>) return 0;
    else return 1 + pbrt::IndexOf<Tp, Types>::count;
}
```

#raw("Tag()") 通过提取相关位来返回 #raw("TaggedPointer") 的标记。随后，#raw("Is()") 方法会在运行时检查 #raw("TaggedPointer") 是否表示某个特定类型。

```
<<TaggedPointer Public Methods>>+=
unsigned int Tag() const { return ((bits & tagMask) >> tagShift); }
template <typename T>
bool Is() const { return Tag() == TypeIndex<T>(); }
```

标记的最大值等于所表示类型的数量。

```
<<TaggedPointer Public Methods>>+=
static constexpr unsigned int MaxTag() { return sizeof...(Ts); }
```

#raw("CastOrNullptr()") 返回指定类型的指针。顾名思义，如果 #raw("TaggedPointer") 实际上并未持有类型为 #raw("T") 的对象，它就会返回 #raw("nullptr")。除此之外，#raw("TaggedPointer") 还提供了一个返回 #raw("const T *") 的 #raw("const") 变体，以及若干不安全的 #raw("Cast()") 方法；这些方法总是返回给定类型的指针。只有在完全确定 #raw("TaggedPointer") 所持有的底层类型时，才应使用它们。

```
<<TaggedPointer Public Methods>>+=
template <typename T>
T *CastOrNullptr() {
    if (Is<T>()) return reinterpret_cast<T *>(ptr());
    else return nullptr;
}
```

如果需要原始指针，而 #raw("void") 指针就已足够，可以使用 #raw("ptr()") 方法。它也有一个 #raw("const") 变体。

```
<<TaggedPointer Public Methods>>+=
void *ptr() { return reinterpret_cast<void *>(bits & ptrMask); }
```

最值得关注的 #raw("TaggedPointer") 方法是 #raw("Dispatch()")，它是 #raw("pbrt") 针对多态类型的动态分派机制的核心。它的任务是确定 #raw("TaggedPointer") 所指对象的类型，然后调用所提供的函数，并将转换为正确类型后的对象指针传给该函数。（参见调用 #raw("TaggedPointer::Dispatch()") 的 #raw("Spectrum::operator()") 方法；提供给 #raw("Dispatch()") 的函数如何工作，将在其实现处讨论。）

大部分工作由独立的 #raw("Dispatch()") 函数完成，这些函数定义在 #raw("detail") 命名空间中，表明尽管它们定义在头文件里，却不应由该头文件之外的代码使用。这些函数需要知道所提供函数的返回类型，该类型由辅助模板 #raw("ReturnType") 确定。这里不展示 #raw("ReturnType") 的实现；它利用 C++ 的模板包展开，求出以 #raw("TaggedPointer") 可持有的每一种类型调用 #raw("func") 时的返回类型。如果这些返回类型不完全相同，它就会产生编译期错误，并通过其对 #raw("type") 的定义给出返回类型。#footnote[关于指定 #raw("Dispatch()") 返回类型的 #raw("decltype(auto)")：在 C++ 中，为了实现#emph[完美转发]，这种语法 unfortunately 是必要的。完美转发可确保引用类型以引用形式返回；如果使用普通的 #raw("auto")，它们就会被转换为底层的值类型。]

```
<<TaggedPointer Public Methods>>+=
template <typename F>
PBRT_CPU_GPU decltype(auto) Dispatch(F &&func) {
    using R = typename detail::ReturnType<F, Ts...>::type;
    return detail::Dispatch<F, R, Ts...>(func, ptr(), Tag() - 1);
}
```

#raw("detail::Dispatch()") 可以接收任意数量的待处理类型，具体取决于 #raw("TaggedPointer") 管理的类型数量。这是通过为不同数量的此类类型提供多个模板特化来实现的。

在本版本 #raw("pbrt") 的开发早期，我们实现了一种采用二分查找的分发机制，它根据类型索引进行一系列递归函数调用，直到找到对应的类型。其性能与这里实现的方法相当，且代码行数更少。然而，我们发现它会使调用栈变得杂乱，在调试时颇为麻烦。而采用当前的方法，动态分发只会带来一次函数调用。

作为 #raw("Dispatch()") 函数的一个例子，下面是处理三种类型的那个函数的实现；它由回调函数的类型 #raw("F") 以及其返回类型 #raw("R") 共同参数化。其全部内容就是一个 #raw("switch") 语句，根据从 #raw("TaggedPointer::Dispatch()") 传入的索引，以适当的指针类型调用函数。

```
<<TaggedPointer Helper Templates>>=
template <typename F, typename R, typename T0, typename T1, typename T2>
R Dispatch(F &&func, void *ptr, int index) {
    switch (index) {
      case 0:  return func((T0 *)ptr);
      case 1:  return func((T1 *)ptr);
      default: return func((T2 *)ptr);
    }
}
```

#raw("detail::Dispatch()") 针对最多 8 种类型提供了实现。如果提供了更多类型，则由一个回退实现处理前 8 种，然后对剩余类型以更大的索引递归调用 #raw("detail::Dispatch()")。对于 #raw("pbrt") 的使用场景（类型最多 10 种左右），这种方法效果很好。

#raw("TaggedPointer") 还包含一个以 #raw("const") 限定的分发方法以及 #raw("DispatchCPU()")，这对于只能在 CPU 上运行的方法是必需的。（默认的 #raw("Dispatch()") 方法要求该方法既可以从 CPU 代码也可以从 GPU 代码调用，这是 #raw("pbrt") 中最常见的使用场景。）这两者在 #raw("detail") 命名空间中都有对应的分发函数。

=== B.4.5 三维采样数据

#raw("SampledGrid") 表示 $[0 , 1]^(3)$ 域上的点采样函数。从某种意义上说，它是 #raw("Image") 类的三维推广，尽管它提供的功能要少得多。它在 #raw("pbrt") 中的主要用途是表示用于描述体积介质的 #raw("GridMedium")。它以表示点采样值的类型 #raw("T") 为模板参数。

```
<<SampledGrid Definition>>=
template <typename T>
class SampledGrid {
  public:
    <<SampledGrid Public Methods>>
  private:
    <<SampledGrid Private Members>>
};
```

它还有几个构造函数（此处未列出），用于在指定的各维度采样率 #raw("nx")、#raw("ny") 和 #raw("nz") 下初始化一个值向量。

```
<<SampledGrid Private Members>>=
pstd::vector<T> values;
int nx, ny, nz;
```

#raw("Lookup()") 接收一个点以及一个函数，该函数可用于将内存中存储的类型转换为该方法返回的另一种类型。（例如，#raw("RGBGridMedium") 就用到了这一功能：它存储一个用 #raw("RGBUnboundedSpectrum") 类表示的 RGB 值网格，但希望 #raw("Lookup()") 返回特定波长下对应的 #raw("SampledSpectrum")。）

```
<<SampledGrid Public Methods>>=
template <typename F>
auto Lookup(Point3f p, F convert) const {
    <<Compute voxel coordinates and offsets for p>>
    <<Return trilinearly interpolated voxel values>>
}
```

为了方便内存中类型 #raw("T") 就是需要返回类型的情形，#raw("Lookup()") 的第二个实现（此处未列出）提供了转换函数的默认恒等实现。

#raw("SampledGrid") 遵循与 8.1.4 节中为像素索引定义的离散坐标和连续坐标相同的约定。这里计算的是这 8 个采样点中左下角的离散坐标。

```
<<Compute voxel coordinates and offsets for p>>=
Point3f pSamples(p.x * nx - .5f, p.y * ny - .5f, p.z * nz - .5f);
Point3i pi = (Point3i)Floor(pSamples);
Vector3f d = pSamples - (Point3f)pi;
```

一系列线性插值给出了三线性插值的采样值。它们使用了另一个 #raw("Lookup()") 方法（此处未列出），该方法根据整数坐标返回一个体素采样值。越界的索引会返回默认初始化的值，对于该类型而言通常就是零值。

注意，#raw("SampledGrid") 能够表示任何这样的类：只要为转换函数返回的类型定义了合适的 #raw("Lerp()") 函数即可。此外，请注意 #raw("auto") 的使用，它使得这个方法的实现无需关心 #raw("convert") 返回的是什么类型。

```
<<Return trilinearly interpolated voxel values>>=
auto d00 = Lerp(d.x, Lookup(pi, convert),
                     Lookup(pi + Vector3i(1, 0, 0), convert));
auto d10 = Lerp(d.x, Lookup(pi + Vector3i(0, 1, 0), convert),
                     Lookup(pi + Vector3i(1, 1, 0), convert));
auto d01 = Lerp(d.x, Lookup(pi + Vector3i(0, 0, 1), convert),
                     Lookup(pi + Vector3i(1, 0, 1), convert));
auto d11 = Lerp(d.x, Lookup(pi + Vector3i(0, 1, 1), convert),
                     Lookup(pi + Vector3i(1, 1, 1), convert));
return Lerp(d.z, Lerp(d.y, d00, d10), Lerp(d.y, d01, d11));
```

最后，#raw("MaxValue()") 方法（同样未在此列出）返回插值函数在给定包围范围内的最大值的上界，其计算方式是遍历对这些范围内的网格查询有贡献的所有采样值。它接收一个将内存中类型转换为 #raw("Float") 的函数，然后返回所有这些 #raw("Float") 的最大值。

=== B.4.6 高效的临时内存分配

对于生命周期较短的小对象，C++ 传统的 #raw("new") 和 #raw("delete") 内存分配运算符可能因维护其内部数据结构而带来不必要的开销。在这类情况下，一种被证明行之有效的自定义分配技术是#emph[基于竞技场的分配]（arena-based allocation），即从一个大的连续内存区域中分配对象。在这种方案中，单个对象从不被显式释放；相反，当所有已分配对象的生命周期结束时，整个内存区域被一次性释放。

#raw("ScratchBuffer") 类实现了这种方法。它用于在光线追踪穿越场景的过程中动态分配 #raw("BxDF")、#raw("BSSRDF") 和 #raw("RayMajorantIterator")。它的一部分高效性来自于不允许多个线程并发使用同一个 #raw("ScratchBuffer") 实例；相反，应使用 #raw("pbrt") 的 #raw("ThreadLocal") 功能为每个需要它的线程分配一个独立的 #raw("ScratchBuffer")。

其定义中的一个重要细节是使用了 #raw("alignas")，它通过防止多个线程访问同一缓存行来帮助提升 CPU 缓存性能。（详情请参见 B.6.3 节中关于伪共享的讨论。）

```
<<ScratchBuffer Definition>>=
class alignas(PBRT_L1_CACHE_LINE_SIZE) ScratchBuffer {
  public:
    <<ScratchBuffer Public Methods>>
  private:
    <<ScratchBuffer Private Methods>>
    <<ScratchBuffer Private Members>>
};
```

#raw("ScratchBuffer") 从单个预先分配的内存块中分发指针。如果该块的大小不足，它会被替换为更大的块；这使得默认块大小可以较小，不过如果调用者知道默认大小不够用，也可以指定更大的块。

```
<<ScratchBuffer Public Methods>>=
ScratchBuffer(int size = 256) : allocSize(size) {
    ptr = (char *)Allocator().allocate_bytes(size, align);
}
```

#raw("offset") 维护 #raw("ptr") 之后空闲内存起始位置的偏移量。

```
<<ScratchBuffer Private Members>>=
static constexpr int align = PBRT_L1_CACHE_LINE_SIZE;
char *ptr = nullptr;
int allocSize = 0, offset = 0;
```

为了处理分配请求，分配例程首先根据需要推进 #raw("offset")，使返回的地址满足指定的内存对齐要求。（因此要求 #raw("ptr") 至少具有该对齐。）如果分配会超出已分配缓冲区的末尾，#raw("Realloc()") 会负责分配一个新的更大的缓冲区。对于常见的长寿命 #raw("ScratchBuffer") 而言，这种情况应当很少发生。在空间充足的情况下，即可返回指针，并将 #raw("offset") 递增以记录这次分配。

```
<<ScratchBuffer Public Methods>>+=
void *Alloc(size_t size, size_t align) {
    if ((offset % align) != 0)
        offset += align - (offset % align);
    if (offset + size > allocSize)
        Realloc(size);
    void *p = ptr + offset;
    offset += size;
    return p;
}
```

#raw("ScratchBuffer") 还提供了两个额外的 #raw("Alloc()") 方法（此处未列出）。两者都以被分配对象的类型为模板参数。其中一个分配单个对象，并将提供的参数传递给其构造函数。另一个分配指定长度的对象数组，并对每个对象运行默认构造函数。

如果需要更大的缓冲区，#raw("Realloc()") 会在 #raw("smallBuffers") 中保存指向当前缓冲区及其大小的指针。当前缓冲区在用户之后调用 #raw("ScratchBuffer") 的 #raw("Reset()") 方法之前不能被释放，但届时应将其归还给系统，因为 #raw("ScratchBuffer") 从此不再需要它。

```
<<ScratchBuffer Private Methods>>=
void Realloc(size_t minSize) {
    smallBuffers.push_back(std::make_pair(ptr, allocSize));
    allocSize = std::max(2 * minSize, allocSize + minSize);
    ptr = (char *)Allocator().allocate_bytes(allocSize, align);
    offset = 0;
}
```

```
<<ScratchBuffer Private Members>>+=
std::list<std::pair<char *, size_t>> smallBuffers;
```

对 #raw("Reset()") 的调用非常轻量，通常只是将 #raw("offset") 重置为 0。注意，由于缺乏执行此操作所需的信息，它不会运行已分配对象的析构函数。

```
<<ScratchBuffer Public Methods>>+=
void Reset() {
    for (const auto &buf : smallBuffers)
        Allocator().deallocate_bytes(buf.first, buf.second, align);
    smallBuffers.clear();
    offset = 0;
}
```

== B.5 图像

#raw("Image") 类存储一个由像素值组成的二维数组，其中每个像素存储固定数量的标量值#emph[通道]。（例如，存储 RGB 颜色的图像会有三个通道。）它提供了多种操作，从查找或插值像素值，到缩放等针对整幅图像的操作。它是 #raw("FloatImageTexture") 和 #raw("SpectrumImageTexture") 两个类的核心，也用于 #raw("ImageInfiniteLight") 和 #raw("ProjectionLight") 等光源。此外，#raw("pbrt") 的两个 #raw("Film") 实现都利用了它将图像以多种文件格式写入磁盘的能力。

```
<<Image Definition>>=
class Image {
  public:
    <<Image Public Methods>>
  private:
    <<Image Private Methods>>
    <<Image Private Members>>
};
```

#raw("Image") 定义在文件 #raw("util/image.h") 和 #raw("util/image.cpp") 中。

#raw("Image") 类提供了多个构造函数，以及一个从文件读取图像的方法（将在 B.5.3 节讨论）。这里我们只介绍其中最通用的构造函数；其余构造函数请参见类定义。

这个 #raw("Image") 构造函数接受用于存储像素数据的内存格式 #raw("format")、图像的总体分辨率，以及所有通道的名称。还可以选择提供 #raw("ColorEncoding") 和 #raw("Allocator")；前者指定一种编码定点精度像素值的技术，将在 B.5.6 节讨论。

```
<<Image Public Methods>>=
Image(PixelFormat format, Point2i resolution,
      pstd::span<const std::string> channelNames,
      ColorEncoding encoding = nullptr, Allocator alloc = {});
```

像素通道值支持三种内存格式。注意，#raw("Image") 对所有通道使用相同的编码，不能混用。第一种格式 #raw("U256") 使用 0 到 255 的整数，对 0 到 1 之间的值进行无符号 8 位编码。这种编码节省内存，广泛用于各种图像文件格式，但可表示的范围有限。#raw("Half") 使用 16 位浮点值（已在 6.8.1 节介绍），在保持较高内存效率的同时，提供比 #raw("U256") 大得多的动态范围。最后，#raw("Float") 指定完整的 32 位 #raw("float")。将 #raw("Image") 扩展为同时支持双精度浮点存储并不困难，不过就 #raw("pbrt") 对该类的使用而言，我们尚未发现这样做的必要。

```
<<PixelFormat Definition>>=
enum class PixelFormat { U256, Half, Float };
```

有几个辅助函数用于测试给定的 #raw("PixelFormat") 是否使用特定的存储量。将这些测试独立出来，可以更方便地扩展 #raw("Image")，使其也支持 16 位整数表示，而无须更新那些仅与内存分配相关的逻辑。

```
<<PixelFormat Inline Functions>>=
bool Is8Bit(PixelFormat format) { return format == PixelFormat::U256; }
bool Is16Bit(PixelFormat format) { return format == PixelFormat::Half; }
bool Is32Bit(PixelFormat format) { return format == PixelFormat::Float; }
```

所提供的 #raw("channelNames") 参数的大小决定了图像在每个像素处存储的通道数。#raw("Image") 类不会为通道赋予任何语义，也不会尝试解释其含义；它只是存储这些值，并执行调用方指定的操作。

```
<<Image Private Members>>=
PixelFormat format;
Point2i resolution;
pstd::vector<std::string> channelNames;
ColorEncoding encoding = nullptr;
```

由于这些值存储为私有成员变量，#raw("Image") 提供了相应的访问器方法。

```
<<Image Public Methods>>+=
PixelFormat Format() const { return format; }
Point2i Resolution() const { return resolution; }
int NChannels() const { return channelNames.size(); }
std::vector<std::string> ChannelNames() const;
const ColorEncoding Encoding() const { return encoding; }
```

#raw("Image") 允许指定不含任何像素的图像；#raw("operator bool") 可用于快速检查图像是否非空。

```
<<Image Public Methods>>+=
operator bool() const { return resolution.x > 0 && resolution.y > 0; }
```

以下成员变量之一用于存储像素值。具体使用哪一个，由指定的 #raw("PixelFormat") 决定。

```
<<Image Private Members>>+=
pstd::vector<uint8_t> p8;
pstd::vector<Half> p16;
pstd::vector<float> p32;
```

#raw("PixelOffset()") 方法根据给定的整数像素坐标，返回像素值数组中的偏移量。在调试构建中，会调用一个此处未列出的 #raw("DCHECK()")，以检查所给坐标在每个维度上是否位于 0 与图像分辨率之间。

以下索引计算由几个因素决定：首先，图像坐标系以 $(0 , 0)$ 为图像左上角；随后图像按 $x$ 扫描线顺序排列，而每个像素的各通道值则在内存中依次连续存放。

```
<<Image Public Methods>>+=
size_t PixelOffset(Point2i p) const {
    return NChannels() * (p.y * resolution.x + p.x);
}
```

另一种内存布局会先在内存中连续存储所有像素的第一个通道值，然后存储第二个通道值，依此类推。在 #raw("pbrt") 中，#raw("Image") 最常见的用法需要访问一个像素的所有通道，因此我们所选择的布局具有更好的内存访问相干性，通常能带来更好的缓存性能。

=== B.5.1 处理像素值

#raw("GetChannel()") 方法返回图像单个通道的浮点值，同时负责像素寻址，并将内存中的值转换为 #raw("Float")。注意，如果使用该方法，调用方有责任记录每个通道中存储的内容。

```
<<Image Public Methods>>+=
Float GetChannel(Point2i p, int c,
                 WrapMode2D wrapMode = WrapMode::Clamp) const {
    <<Remap provided pixel coordinates before reading channel>>
    switch (format) {
    case PixelFormat::U256:  { <<Return U256-encoded pixel channel value>>  }
    case PixelFormat::Half:  { <<Return Half-encoded pixel channel value>>  }
    case PixelFormat::Float: { <<Return Float-encoded pixel channel value>>  }
    }
}
```

与后面所有返回像素值的方法一样，传递给 #raw("GetChannel()") 的查找点 #raw("p") 不要求位于图像边界内。这为调用这些方法的代码提供了便利，使它们不必都自行处理边界条件。

#raw("WrapMode") 和 #raw("WrapMode2D") 指定如何处理越界坐标。前三种选项广泛用于纹理映射，分别会返回黑色（零值）结果、将越界坐标钳制到有效边界内，以及按图像分辨率对其取模，从而实际上无限重复图像。最后一种选项 #raw("OctahedralSphere") 考虑了等面积球面映射定义中所用八面体的布局（参见 3.8.3 节），在基于该参数化的图像中查找值时应使用它。

```
<<WrapMode Definitions>>=
enum class WrapMode { Black, Clamp, Repeat, OctahedralSphere };
struct WrapMode2D {
    pstd::array<WrapMode, 2> wrap;
};
```

#raw("RemapPixelCoords()") 函数会根据每个维度的 #raw("WrapMode")，按需修改像素坐标。如果提供了越界坐标且指定了 #raw("WrapMode::Black")，该函数会返回假值；这里通过返回 0 来处理这种情况。该函数的实现未在此列出。

```
<<Remap provided pixel coordinates before reading channel>>=
if (!RemapPixelCoords(&p, resolution, wrapMode))
    return 0;
```

对于有效的像素坐标，#raw("PixelOffset()") 会给出该像素第一个通道的偏移量。只需再按通道索引 #raw("c") 偏移，即可得到该通道的值。对于 #raw("U256") 图像，该值会使用指定的颜色编码（见 B.5.6 节）解码为 #raw("Float")。

```
<<Return U256-encoded pixel channel value>>=
Float r;
encoding.ToLinear({&p8[PixelOffset(p) + c], 1}, {&r, 1});
return r;
```

对于 #raw("Half") 图像，会调用 #raw("Half") 类的 #raw("Float") 转换运算符来获得返回值。

```
<<Return Half-encoded pixel channel value>>=
return Float(p16[PixelOffset(p) + c]);
```

对于 #raw("Float") 图像，这项任务很简单。

```
<<Return Float-encoded pixel channel value>>=
return p32[PixelOffset(p) + c];
```

#raw("Image") 类还提供了一个 #raw("LookupNearestChannel()") 方法，它按照 $[0 , 1]^(2)$ 返回距离给定坐标最近的像素样本的指定通道值。它只是对 #raw("GetChannel()") 的简单封装，因此未在此列出。

实现起来稍有意思的是 #raw("BilerpChannel")，它利用四个图像像素之间的双线性插值来计算通道值。（这等价于使用宽度为一个像素的三角滤波器进行滤波。）

```
<<Image Public Methods>>+=
Float BilerpChannel(Point2f p, int c,
                    WrapMode2D wrapMode = WrapMode::Clamp) const {
    <<Compute discrete pixel coordinates and offsets for p>>
    <<Load pixel channel values and return bilinearly interpolated value>>
}
```

第一步是将所给坐标 #raw("p") 按图像分辨率缩放，从而将它们转换为连续像素坐标。由于这些是连续坐标，而图像中的像素定义在离散像素坐标上，因此必须谨慎地将它们转换为统一的表示形式（8.1.4 节）。这里的计算使用离散坐标完成，并将连续像素坐标映射到离散空间。

例如，考虑一维情形，连续纹理坐标为 $2.4$：该坐标比离散纹素坐标 $2$（对应于连续坐标 $2.5$）小 $0.1$，比离散坐标 $1$（对应于连续坐标 $1.5$）大 $0.9$。因此，如果从连续坐标 $2.4$ 中减去 $0.5$，得到 $1.9$，就可以通过相减正确计算出它到离散坐标 $1$ 和 $2$ 的距离。

```
<<Compute discrete pixel coordinates and offsets for p>>=
Float x = p[0] * resolution.x - 0.5f, y = p[1] * resolution.y - 0.5f;
int xi = pstd::floor(x), yi = pstd::floor(y);
Float dx = x - xi, dy = y - yi;
```

在求出给定坐标之前最后一个整数处像素在各维度上的距离 #raw("dx") 和 #raw("dy") 之后，对这四个像素进行双线性插值。

```
<<Load pixel channel values and return bilinearly interpolated value>>=
pstd::array<Float, 4> v = {GetChannel({xi,     yi},     c, wrapMode),
                           GetChannel({xi + 1, yi},     c, wrapMode),
                           GetChannel({xi,     yi + 1}, c, wrapMode),
                           GetChannel({xi + 1, yi + 1}, c, wrapMode)};
return ((1 - dx) * (1 - dy) * v[0] + dx * (1 - dy) * v[1] +
        (1 - dx) *      dy  * v[2] + dx *      dy  * v[3]);
```

#raw("SetChannel()") 方法用于设置指定像素中某个通道的值，其实现未在本书中给出。

```
<<Image Public Methods>>+=
void SetChannel(Point2i p, int c, Float value);
```

有一些方法可以一次性返回多个像素通道值。这样做可能比反复调用 #raw("GetChannel()") 或 #raw("BilerpChannel()") 这类方法更高效，因为诸如处理 #raw("wrapMode") 之类的常见计算只需进行一次。

#raw("GetChannels()") 一次性返回给定像素的所有通道值。（还有 #raw("LookupNearest()") 和 #raw("Bilerp()") 方法，它们类似地对所有通道执行相应的查找，并使用 #raw("ImageChannelValues") 返回结果。）

```
<<Image Public Methods>>+=
ImageChannelValues GetChannels(Point2i p,
                               WrapMode2D wrapMode = WrapMode::Clamp) const;
```

#raw("GetChannels()") 通过 #raw("ImageChannelValues") 类的一个实例返回通道值，该类的定义此处未给出。#raw("ImageChannelValues") 基本上可以像 #raw("std::vector") 一样进行操作，不过它基于 B.4 节中描述的 #raw("InlinedVector") 类。因此，当只返回少量通道值时，它能够避免 #raw("std::vector") 所需的动态内存分配开销。

对于这类操作，也可以指定通道的特定子集。#raw("GetChannelDesc()") 接受一个或多个图像通道名，并返回 #raw("ImageChannelDesc") 类的一个实例。该类对调用者是不透明的，但会记录每个所请求通道对应的通道索引。它包含一个 #raw("operator bool()") 方法，可以调用该方法来检查所请求的通道是否确实存在于图像中。

```
<<Image Public Methods>>+=
ImageChannelDesc GetChannelDesc(
    pstd::span<const std::string> channels) const;
```

本节中介绍的所有方法都有接受一个 #raw("ImageChannelDesc") 的变体，它们只返回指定通道的值，且顺序与调用 #raw("GetChannelDesc()") 时请求的顺序一致。下面是 #raw("GetChannels()") 的对应版本：

```
<<Image Public Methods>>+=
ImageChannelValues GetChannels(Point2i p, const ImageChannelDesc &desc,
                               WrapMode2D wrapMode = WrapMode::Clamp) const;
```

=== B.5.2 面向整幅图像的操作

#raw("Image") 类还提供了许多作用于整幅图像的操作，同样不关心图像所存储值的语义。

#raw("SelectChannels()") 返回一幅仅包含原图像指定通道的新图像，#raw("Crop()") 则返回一幅包含原图像指定像素子集的图像。

```
<<Image Public Methods>>+=
Image SelectChannels(const ImageChannelDesc &desc,
                     Allocator alloc = {}) const;
Image Crop(const Bounds2i &bounds, Allocator alloc = {}) const;
```

#raw("CopyRectOut()") 和 #raw("CopyRectIn()") 将图像的指定矩形区域复制到提供的缓冲区，或从缓冲区复制到图像中。对于某些对性能敏感的图像处理操作，一次性承担将内存中的图像格式转换为 #raw("float") 的开销是有益的，这样后续操作就可以直接处理 #raw("float") 值。

```
<<Image Public Methods>>+=
void CopyRectOut(const Bounds2i &extent, pstd::span<float> buf,
                 WrapMode2D wrapMode = WrapMode::Clamp) const;
void CopyRectIn(const Bounds2i &extent, pstd::span<const float> buf);
```

有一些方法用于计算图像的聚合统计信息。#raw("Average()") 返回每个指定通道在整个图像上的平均值。

```
<<Image Public Methods>>+=
ImageChannelValues Average(const ImageChannelDesc &desc) const;
```

有两个方法分别用于检查是否存在值为无穷大或非数的像素。

```
<<Image Public Methods>>+=
bool HasAnyInfinitePixels() const;
bool HasAnyNaNPixels() const;
```

有三个方法用于度量误差，它们将图像与提供的参考图像进行比较，参考图像应具有相同的分辨率和命名通道。每个方法都接受一组要纳入误差计算的通道，并返回基于指定度量的误差。可选地，它们还可以返回一个 #raw("Image")，其中每个像素存储其误差值。

#raw("MAE()") 计算平均绝对误差，即与参考图像之差的绝对值。#raw("MSE()") 计算均方误差，#raw("MRSE()") 计算平均相对平方误差，后者基于将平方误差除以参考值。

```
<<Image Public Methods>>+=
ImageChannelValues MAE(const ImageChannelDesc &desc, const Image &ref,
                       Image *errorImage = nullptr) const;
ImageChannelValues MSE(const ImageChannelDesc &desc, const Image &ref,
                       Image *mseImage = nullptr) const;
ImageChannelValues MRSE(const ImageChannelDesc &desc, const Image &ref,
                        Image *mrseImage = nullptr) const;
```

最后，#raw("GetSamplingDistribution()") 返回一个用于重要性采样的标量权重二维数组。这些权重未做归一化，但适合直接传给 #raw("PiecewiseConstant2D") 类的构造函数。调用者可以可选地指定图像的定义域，以及一个函数——当最终采样定义域并非 $[0 , 1]^(2)$ 上的均匀分布时，该函数返回变量替换因子。该因子随后会被纳入采样分布中。

```
<<Image Public Methods>>+=
template <typename F>
Array2D<Float> GetSamplingDistribution(
    F dxdA, const Bounds2f &domain = Bounds2f(Point2f(0, 0), Point2f(1, 1)),
    Allocator alloc = {});
Array2D<Float> GetSamplingDistribution() {
    return GetSamplingDistribution([](Point2f) { return Float(1); });
}
```

=== B.5.3 图像的读取与写入

多年来人们开发了许多图像文件格式，支持其中多种格式是值得的，尤其便于场景描述。#raw("pbrt") 能够读取多种其他图像格式，包括 JPG、TGA、BMP、GIF、PFM、HDR 和 OpenEXR。#footnote[#raw("pbrt") 的 PNG 支持由 Lode Vandevenne 的 #emph[lodepng] 库提供，PFM 支持得益于 Jiawen Chen 的代码，而 JPG、TGA、BMP、GIF 和 HDR 则得益于 Sean Barrett 的 #emph[stb\_image.h] 库。]

对于 #raw("pbrt") 的图像输出需求，我们主要关注那些支持以浮点像素值表示图像的格式。特别是，#raw("pbrt") 生成的图像通常具有很大的动态范围；这类格式对于直接存储计算得到的辐射亮度值至关重要。那些为红、绿、蓝分量各存储 8 位数据、以表示 $[0 , 1]$ 范围内颜色的传统图像文件格式，并不适合基于物理的渲染。

#raw("pbrt") 支持读写两种浮点图像文件格式：OpenEXR 和 PFM。（同时也提供了对 PNG 的读写支持，尽管该格式的动态范围有限。）OpenEXR 是一种浮点文件格式，最初由 Industrial Light and Magic 为电影制作而设计（Kainz 等，2004）。我们选择这种格式是因为它设计简洁、易于使用，并且对浮点图像数据提供一流的支持。读写 OpenEXR 图像的库可以免费获取，许多其他工具也支持该格式。

PFM 是一种基于 PPM 文件格式扩展的浮点格式；它非常易于读写，但不如 OpenEXR 得到广泛支持。与 OpenEXR 不同，它不支持压缩，因此文件可能相当大。

#raw("Image") 的 #raw("Read()") 方法尝试从给定文件中读取图像。它根据文件名末尾的后缀来确定使用哪种图像文件格式读取器。

```
<<Image Public Methods>>+=
static ImageAndMetadata Read(std::string filename, Allocator alloc = {},
                             ColorEncoding encoding = nullptr);
```

#raw("Image::Read()") 返回 #raw("ImageAndMetadata") 结构的一个实例。如果读取图像时发生错误，它会发出错误消息并立即退出，因此调用者无需进行错误处理。

```
<<ImageAndMetadata Definition>>=
struct ImageAndMetadata {
    Image image;
    ImageMetadata metadata;
};
```

一些图像格式可以在像素值之外存储额外的元数据；#raw("ImageMetadata") 是 #raw("pbrt") 用于存放这类信息的容器。OpenEXR 在这方面尤为灵活：用户可以自由地使用多种数据类型添加任意命名的元数据。

```
<<ImageMetadata Definition>>=
struct ImageMetadata {
   <<ImageMetadata Public Methods>>
   <<ImageMetadata Public Members>>
};
```

如果图像带有相应的元数据，#raw("pbrt") 的图像读取例程会初始化以下字段。

```
<<ImageMetadata Public Members>>=
pstd::optional<float> renderTimeSeconds;
pstd::optional<SquareMatrix<4>> cameraFromWorld, NDCFromWorld;
pstd::optional<Bounds2i> pixelBounds;
pstd::optional<Point2i> fullResolution;
pstd::optional<int> samplesPerPixel;
pstd::optional<const RGBColorSpace *> colorSpace;
```

#raw("Write()") 方法根据传入文件名的扩展名，以所支持的某种格式写入图像。在所用图像格式允许的范围内，它会尽可能多地存储提供的元数据。

```
<<Image Public Methods>>+=
bool Write(std::string name, const ImageMetadata &metadata = {}) const;
```

=== B.5.4 图像缩放

图像缩放涉及应用第 8 章中的采样与重建理论：我们有一个已经以某一采样率采样过的图像函数，希望从原始样本重建出连续的图像函数，再在一组新的采样位置上进行重采样。本节将讨论 #raw("Image") 的 #raw("FloatResizeUp()") 方法，它将图像重采样到更高的分辨率。由于这意味着采样率相对于原始采样率有所提高，因此在这一步中无需担心因高频分量采样不足而引入混叠；我们只需重建并直接重采样新的函数。图 B.6 以一维形式说明了这一任务。

#figure(
  [
#image("/figures/Utilities__phabbf06.svg", width: 195.0pt)
  ],
  caption: [图 B.6：为了提高图像分辨率，#raw("Image") 类使用可分离的重建滤波器执行两个一维重采样步骤。(a) 由四个样本（以圆点表示）重建出的一维函数。(b) 为了用更多样本表示同一个图像函数，我们只需重建连续函数，并在新的位置对其进行求值。],
  numbering: none,
  gap: 8pt,
)

这项任务使用可分离的重建滤波器；回顾第 8.8 节，可分离滤波器可以写成两个一维滤波器的乘积：$f (x , y) = f (x) f (y)$。可分离滤波器的一个优点是，如果我们要用它将图像从一种分辨率 $(x , y)$ 重采样到另一种分辨率 $(x' , y')$，就可以把重采样实现为两个一维重采样步骤：先在 $x$ 方向重采样，得到分辨率为 $(x' , y)$ 的图像，再对该图像进行重采样，生成最终分辨率为 $(x' , y')$ 的图像。以这种方式通过两个一维步骤重采样图像，不仅简化了实现，还使最终图像中每个像素所访问的像素数量成为滤波器宽度的线性函数，而不是二次函数。

重建原始图像函数并在新的像素位置对其采样，在数学上等价于将重建滤波器核居中于新的像素位置，并对原始图像中附近的像素赋予适当权重。因此，每个新像素都是原始图像中少量像素的加权平均。

#raw("Image::ResampleWeights()") 方法工具用于确定哪些原始像素会对每个新像素产生贡献，以及每个新像素的贡献权重是多少。它以 #raw("ResampleWeight") 结构数组的形式返回图像中一维行或列上所有像素的这些值。由于在 $x$ 方向重采样时，这些信息对图像的所有行都相同，而在 $y$ 方向重采样时对所有列都相同，因此更高效的做法是在两次处理中各计算一次，然后在每次处理中反复复用。

对于这里使用的重建滤波器，调整大小后每个新像素最多只会受到四个原始像素的贡献，因此 #raw("ResampleWeight") 只需保存四个权重。由于这四个像素是连续的，我们只存储第一个像素的偏移量。

```
<<ResampleWeight Definition>>=
struct ResampleWeight {
    int firstPixel;
    Float weight[4];
};
```

```
<<Image Method Definitions>>=
std::vector<ResampleWeight> Image::ResampleWeights(int oldRes, int newRes) {
    std::vector<ResampleWeight> wt(newRes);
    Float filterRadius = 2, tau = 2;
    for (int i = 0; i < newRes; ++i) {
        <<Compute image resampling weights for ith pixel>>
        <<Normalize filter weights for pixel resampling>>
    }
    return wt;
}
```

这里又是一个需要区分离散像素坐标与连续像素坐标的重要例子。对于重采样图像中的每个像素，该函数首先以源图像的像素坐标为基准计算其连续坐标。这个值存储在 #raw("center") 中，因为它是新像素的重建滤波器中心。接下来，需要找到第一个对新像素有贡献的像素的偏移量。这是一个稍微棘手的计算——在减去滤波器宽度以找到滤波器非零范围的起点之后，还必须在取 floor 之前向连续坐标额外加上一个 $0.5$ 偏移量，才能找到离散坐标。图 B.7 说明了为什么需要这个偏移量。

#figure(
  [
#image("/figures/Utilities__phabbf07.svg", width: 216.0pt)
  ],
  caption: [图 B.7：找到重建滤波器支撑范围内第一个像素的计算稍微有些棘手。考虑一个以连续坐标 2.75 为中心、半径为 2 的滤波器，如此处所示。该滤波器的支撑范围覆盖 $[0.75 , 4.75]$，尽管第零个像素位于滤波器支撑范围之外：在取 floor 以找到离散像素之前，将 $0.5$ 加到下端，得到正确的起始像素，即 1 号像素。],
  numbering: none,
  gap: 8pt,
)

从第一个有贡献的像素开始，该函数遍历四个像素，计算每个像素相对于滤波器核中心的偏移量以及相应的滤波器权重。

```
<<Compute image resampling weights for ith pixel>>=
Float center = (i + .5f) * oldRes / newRes;
wt[i].firstPixel = pstd::floor((center - filterRadius) + 0.5f);
for (int j = 0; j < 4; ++j) {
    Float pos = wt[i].firstPixel + j + .5f;
    wt[i].weight[j] = WindowedSinc(pos - center, filterRadius, tau);
}
```

这四个滤波器权重通常不会恰好加和为一。因此，为了确保重采样后的图像不会比原始图像更亮或更暗，这里会对权重进行归一化。

```
<<Normalize filter weights for pixel resampling>>=
Float invSumWts = 1 / (wt[i].weight[0] + wt[i].weight[1] +
                       wt[i].weight[2] + wt[i].weight[3]);
for (int j = 0; j < 4; ++j)
    wt[i].weight[j] *= invSumWts;
```

给定 #raw("ResampleWeights()")，我们可以继续执行 #raw("FloatResizeUp()")，它将图像调整到更高分辨率并返回结果；无论输入图像采用何种格式，内存中的像素都以 #raw("Float") 的形式存储。

```
<<Image Method Definitions>>+=
Image Image::FloatResizeUp(Point2i newRes, WrapMode2D wrapMode) const {
    Image resampledImage(PixelFormat::Float, newRes, channelNames);
    <<Compute
x






 and
y






 resampling weights for image resizing>>
    <<Resize image in parallel, working by tiles>>
    return resampledImage;
}
```

```
<<Compute x and y resampling weights for image resizing>>=
std::vector<ResampleWeight> xWeights, yWeights;
xWeights = ResampleWeights(resolution[0], newRes[0]);
yWeights = ResampleWeights(resolution[1], newRes[1]);
```

给定滤波器权重后，图像会以并行方式调整大小，其中各个线程处理输出图像的图块。尽管这种并行方案会因需要在图块边界处计算额外的像素值而导致线程之间出现一些重复工作，但它的优点是 $y$ 中的第二次滤波操作具有更紧凑的内存访问模式，从而通过更好的缓存一致性带来性能提升。

```
<<Resize image in parallel, working by tiles>>=
ParallelFor2D(Bounds2i({0, 0}, newRes), [&](Bounds2i outExtent) {
    <<Determine extent in source image and copy pixel values to inBuf>>
    <<Resize image in the
x






 dimension>>
    <<Resize image in the
y






 dimension>>
    <<Copy resampled image pixels out into resampledImage>>
});
```

第一步将计算 #raw("outExtent") 中像素所需的所有像素值从源图像复制到局部缓冲区 #raw("inBuf")。这样做有两个原因（而不是在需要时从输入图像访问像素值）：首先，#raw("CopyRectOut()") 通常比逐个访问像素通道值更高效，因为不仅边界条件只需处理一次，而且任何必要的到 #raw("Float") 的格式转换也会针对每个像素通道一次性批量完成。其次，后续滤波计算将要访问的像素通道值最终会在内存中连续排列，这同样可以改善缓存一致性。

```
<<Determine extent in source image and copy pixel values to inBuf>>=
Bounds2i inExtent(Point2i(xWeights[outExtent.pMin.x].firstPixel,
                          yWeights[outExtent.pMin.y].firstPixel),
                  Point2i(xWeights[outExtent.pMax.x - 1].firstPixel + 4,
                          yWeights[outExtent.pMax.y - 1].firstPixel + 4));
std::vector<float> inBuf(NChannels() * inExtent.Area());
CopyRectOut(inExtent, pstd::span<float>(inBuf), wrapMode);
```

在为经过 $x$ 重采样的图像分配临时缓冲区之后，下面的循环会遍历其中的所有像素，计算它们重采样后的通道值。

```
<<Resize image in the x dimension>>=
<<Compute image extents and allocate xBuf>>
int xBufOffset = 0;
for (int yOut = inExtent.pMin.y; yOut < inExtent.pMax.y; ++yOut) {
    for (int xOut = outExtent.pMin.x; xOut < outExtent.pMax.x; ++xOut) {
        <<Resample image pixel (xOut, yOut)>>
    }
}
```

$x$ 重采样步骤的结果将存储在 #raw("xBuf") 中。请注意，必须在 #raw("inExtent") 的 $y$ 范围内对所有扫描线执行 $x$ 重采样，因为它们的 $x$ 重采样实例将用于 $y$ 重采样步骤。

```
<<Compute image extents and allocate xBuf>>=
int nxOut = outExtent.pMax.x - outExtent.pMin.x;
int nyOut = outExtent.pMax.y - outExtent.pMin.y;
int nxIn = inExtent.pMax.x - inExtent.pMin.x;
int nyIn = inExtent.pMax.y - inExtent.pMin.y;
std::vector<float> xBuf(NChannels() * nyIn * nxOut);
```

所有值都准备就绪后，实际的重采样操作就很直接了——实际上只是归一化滤波器权重与像素通道值的内积。

```
<<Resample image pixel (xOut, yOut)>>=
const ResampleWeight &rsw = xWeights[xOut];
<<Compute inOffset into inBuf for (xOut, yOut)>>
for (int c = 0; c < NChannels(); ++c, ++xBufOffset, ++inOffset)
    xBuf[xBufOffset] = rsw.weight[0] * inBuf[inOffset] +
                       rsw.weight[1] * inBuf[inOffset + NChannels()] +
                       rsw.weight[2] * inBuf[inOffset + 2 * NChannels()] +
                       rsw.weight[3] * inBuf[inOffset + 3 * NChannels()];
```

#raw("(xOut, yOut)") 像素坐标是相对于最终重采样图像整体而言的。然而，只有该图块所需的输入像素被复制到了 #raw("inBuf") 中。因此，需要进行一些重新索引，以计算 #raw("inBuf") 中与第一个将被访问的像素相对应的偏移量，从而计算 #raw("(xOut, yOut)") 的 $x$ 调整大小后的值。

```
<<Compute inOffset into inBuf for (xOut, yOut)>>=
int xIn = rsw.firstPixel - inExtent.pMin.x;
int yIn = yOut - inExtent.pMin.y;
int inOffset = NChannels() * (xIn + yIn * nxIn);
```

片段 \<\<在 $y$ 维度中调整图像大小\>\> 采用了类似的方法，但它沿 $y$ 方向进行滤波，从 #raw("xBuf") 到 #raw("outBuf")。因此这里不再给出。

给定 #raw("outExtent") 的重采样像素后，可以通过 #raw("CopyRectIn()") 将它们批量复制到输出图像中。

```
<<Copy resampled image pixels out into resampledImage>>=
resampledImage.CopyRectIn(outExtent, outBuf);
```

=== B.5.5 图像金字塔

#raw("GeneratePyramid()") 方法会生成一个图像金字塔，其底层存储源图像（如有必要，先将其各维度分辨率调整为 2 的幂）。金字塔的更高层级是通过对下一较低层级在每个维度上按因子 2 进行降采样而逐级得到的。图像金字塔被广泛用于加速图像滤波操作，是 MIP 映射的基石；MIP 映射在 #raw("pbrt") 的 #raw("MIPMap") 类中实现，该类定义于 10.4.3 节。

```
<<Image Method Definitions>>+=
pstd::vector<Image> Image::GeneratePyramid(Image image, WrapMode2D wrapMode,
                                           Allocator alloc) {
    PixelFormat origFormat = image.format;
    int nChannels = image.NChannels();
    ColorEncoding origEncoding = image.encoding;
    <<Prepare image for building pyramid>>
    <<Initialize levels of pyramid from image>>
    <<Initialize top level of pyramid and return it>>
}
```

若原始图像在每个方向上的分辨率恰好是 2 的幂，图像金字塔的实现会更容易；这保证了金字塔层级与该层纹素数量之间存在直接关系。如果用户提供的图像在一个或两个维度上的分辨率不是 2 的幂，那么 #raw("GeneratePyramid()") 方法会先调用 #raw("FloatResizeUp()") 将图像放大到大于原始分辨率的下一个 2 的幂分辨率，然后再构建金字塔。（本章末尾的习题 B.1 描述了一种以非 2 的幂分辨率构建图像金字塔的方法。）

否则，如果所提供的图像的内存格式不是 32 位 #raw("float")，则将其转换为该表示形式。这有助于避免因滤波计算的输入精度不足而在图像金字塔中引入误差。（不过，最终返回的金字塔中的图像仍会采用原始图像的格式，以免不必要地增加内存占用。）

这两项操作说明应将 #raw("Image") 作为 #raw("static") 方法的参数（正如 #raw("GeneratePyramid()") 那样），而不是作为非 #raw("static") 成员函数。这样，就可以在需要时轻松地将新图像重新赋给 #raw("image")。

```
<<Prepare image for building pyramid>>=
if (!IsPowerOf2(image.resolution[0]) || !IsPowerOf2(image.resolution[1]))
    image = image.FloatResizeUp(Point2i(RoundUpPow2(image.resolution[0]),
                                        RoundUpPow2(image.resolution[1])),
                                        wrapMode);
else if (!Is32Bit(image.format))
    image = image.ConvertToFormat(PixelFormat::Float);
```

得到分辨率为 2 的幂的浮点图像后，就可以从最底层（最精细）开始初始化 MIP 映射的各层级。每个更高层级都是通过对上一层级的纹素进行滤波得到的。

```
<<Initialize levels of pyramid from image>>=
int nLevels = 1 + Log2Int(std::max(image.resolution[0],
                                   image.resolution[1]));
pstd::vector<Image> pyramid(alloc);
for (int i = 0; i < nLevels - 1; ++i) {
    <<Initialize
i plus 1










st level from
i






th level and copy
i






th into pyramid>>
}
```

每轮循环中，#raw("image") 一开始是第 $i$ 层已滤波完成的图像，它将被降采样以生成第 $i + 1$ 层的图像。随后为 #raw("image") 向图像金字塔中添加一个新条目，不过使用的是原始像素格式。

```
<<Initialize i plus 1 st level from i th level and copy i th into pyramid>>=
pyramid.push_back(Image(origFormat, image.resolution, image.channelNames,
                        origEncoding, alloc));
<<Initialize nextImage for
i plus 1










st level>>
<<Compute offsets from pixels to the 4 pixels used for downsampling>>
<<Downsample image to create next level and update pyramid>>
```

对于非正方形图像，在金字塔的上层，当较大分辨率的维度仍有降采样要进行时，另一方向的分辨率必须被限制为 1。这由以下 #raw("std::max()") 调用来处理：

```
<<Initialize nextImage for i plus 1 st level>>=
Point2i nextResolution(std::max(1, image.resolution[0] / 2),
                       std::max(1, image.resolution[1] / 2));
Image nextImage(image.format, nextResolution, image.channelNames,
                origEncoding);
```

#raw("GeneratePyramid()") 使用简单的盒式滤波器，对上一层级中的四个纹素取平均，得到当前纹素的值。此处若使用 Lanczos 滤波器会得到稍好的结果，不过这一修改留作本章末尾的习题 B.2。

使用盒式滤波器时，#raw("nextImage") 中的每个像素 $(x , y)$ 由像素 $(2 x , 2 y)$、$(2 x + 1 , 2 y)$、$(2 x , 2 y + 1)$ 和 $(2 x + 1 , 2 y + 1)$ 的平均值给出。这里我们计算从源图像中某个像素到这四个像素的相应偏移量；在此处预先计算，可以在降采样时节省一些像素索引运算。这些偏移量基于 #raw("Image") 数据在内存中按扫描线排列的布局；参考 #raw("Image::PixelOffset()") 的实现可能会使它们的作用更加清晰。

这里也是处理某一维度分辨率仅为单个像素的图像的好时机；在这种情况下，将偏移量设置为使有效像素被使用两次，这样降采样循环就可以始终假定有四个值。

```
<<Compute offsets from pixels to the 4 pixels used for downsampling>>=
int srcDeltas[4] = {0, nChannels, nChannels * image.resolution[0],
                    nChannels * (image.resolution[0] + 1)};
if (image.resolution[0] == 1) {
    srcDeltas[1] = 0;
    srcDeltas[3] -= nChannels;
}
if (image.resolution[1] == 1) {
    srcDeltas[2] = 0;
    srcDeltas[3] -= nChannels * image.resolution[0];
}
```

当前层级的工作是并行执行的，因为每个输出像素的值彼此独立。对于包含大量纹理的场景，MIP 映射的生成可能占 #raw("pbrt") 启动时间的相当一部分，因此值得优化此方法所做的工作，以便更快地开始渲染。每个层级的工作完成后，将下一层级的图像赋给 #raw("image")，使循环得以继续。

```
<<Downsample image to create next level and update pyramid>>=
ParallelFor(0, nextResolution[1], [&](int64_t y) {
    <<Loop over pixels in scanline
y






 and downsample for the next pyramid level>>
    <<Copy two scanlines from image out to its pyramid level>>
});
image = std::move(nextImage);
```

下面的代码片段在 #raw("nextImage") 中计算一条扫描线的降采样像素值。它大量利用了每个像素的各通道在内存中连续存放、且像素按扫描线顺序存储这一事实。因此，它可以从 $x = 0$ 开始计算 $y$ 扫描线在像素数组中的偏移量，并对每个图像通道和每个像素高效地进行增量更新。另请注意，利用从 #raw("srcDeltas") 出发指向相邻像素的偏移量，可以高效地从 #raw("image") 中找到所需的像素值。

```
<<Loop over pixels in scanline y and downsample for the next pyramid level>>=
int srcOffset = image.PixelOffset(Point2i(0, 2 * int(y)));
int nextOffset = nextImage.PixelOffset(Point2i(0, int(y)));
for (int x = 0; x < nextResolution[0]; ++x, srcOffset += nChannels)
    for (int c = 0; c < nChannels; ++c, ++srcOffset, ++nextOffset)
        nextImage.p32[nextOffset] =
            (image.p32[srcOffset] + image.p32[srcOffset + srcDeltas[1]] +
             image.p32[srcOffset + srcDeltas[2]] +
             image.p32[srcOffset + srcDeltas[3]]) / 4;
```

我们利用此处处理是并行进行这一事实，同时将像素值从 #raw("image") 复制到金字塔中的相应位置。在这里这样做还有一个额外好处：这些像素值刚被用作降采样计算的输入，应当仍在缓存中。

由于 #raw("ParallelFor()") 循环是对较低分辨率图像的扫描线进行的，因此这里会复制 #raw("image") 的两条扫描线，除非遇到来自非正方形输入图像、高度仅为单条扫描线的图像这种边缘情况。#raw("Image") 的 #raw("CopyRectIn()") 方法会复制给定边界内的像素，并在必要时将其转换为目标图像像素的格式。

```
<<Copy two scanlines from image out to its pyramid level>>=
int yStart = 2 * y;
int yEnd = std::min(2 * int(y) + 2, image.resolution[1]);
int offset = image.PixelOffset({0, yStart});
size_t count = (yEnd - yStart) * nChannels * image.resolution[0];
pyramid[i].CopyRectIn(Bounds2i({0, yStart}, {image.resolution[0], yEnd}),
                pstd::span<const float>(image.p32.data() + offset, count));
```

循环结束后，还剩一个 $1 × 1$ 图像需要复制到图像金字塔的顶层，然后才能返回。

```
<<Initialize top level of pyramid and return it>>=
pyramid.push_back(Image(origFormat, {1, 1}, image.channelNames,
                        origEncoding, alloc));
pyramid[nLevels - 1].CopyRectIn(Bounds2i({0, 0}, {1, 1}),
                pstd::span<const float>(image.p32.data(), nChannels));
return pyramid;
```

=== B.5.6 颜色编码

颜色空间通常会定义一个#emph[传递函数]（transfer function），用于对以该颜色空间存储的颜色分量值进行编码。传递函数的历史可以追溯到阴极射线管（CRT）显示器：其显示强度与电子枪电压 $V$ 之间呈非线性关系，可用伽马曲线 $V^(gamma)$ 来建模。对于 CRT，将像素存储的 RGB 颜色分量加倍并不会使显示强度加倍——对于一个建立在线性假设之上的渲染过程而言，这种非线性是不希望出现的。因此，需要使用伽马曲线的逆函数对图像像素进行#emph[伽马校正]，使屏幕上的图像在强度与像素值之间呈线性关系。

虽然现代显示器已不再使用电子枪，但对于以量化表示（例如 8 位像素分量）存储的颜色，使用非线性映射仍然是有价值的。#emph[韦伯定律]（Weber's law）给出了一个理由：该定律基于如下观察——刺激值（例如显示的颜色）通常需要增加 1%，人类观察者才能察觉到变化，这就是#emph[最小可觉差]（just noticeable difference）。反过来，为不可察觉的差异分配多个取值的像素编码是低效的，至少对显示而言如此。韦伯定律还提示我们可以采用基于幂律的编码，其思路与伽马校正类似。

#raw("pbrt") 的大部分计算都使用浮点颜色值，因此无须应用颜色编码。（实际上，每当使用这类颜色值进行计算时，都需要先对这种编码求逆。）不过，仍有必要支持颜色编码，以便从 PNG 等非浮点图像格式中解码颜色值，并在以这类格式写入图像之前对颜色值进行编码。

#raw("ColorEncoding") 类定义了 #raw("ColorEncoding") 接口，该接口以多种方式处理颜色的编码与解码。

```
<<ColorEncoding Definitions>>=
class ColorEncoding
    : public TaggedPointer<LinearColorEncoding, sRGBColorEncoding,
                           GammaColorEncoding> {
  public:
    <<ColorEncoding Interface>>
};
```

各个 #raw("ColorEncoding") 必须提供的两个主要方法是 #raw("ToLinear()") 和 #raw("FromLinear()")：前者接收一组编码后的 8 位颜色值，并将其转换为线性 #raw("Float")；后者则执行相反的转换。这两个方法都能一次转换可能包含许多值的缓冲区，与逐个调用它们转换每个值相比，可以节省动态分派开销。

```
<<ColorEncoding Interface>>=
void ToLinear(pstd::span<const uint8_t> vin,
              pstd::span<Float> vout) const;
void FromLinear(pstd::span<const Float> vin,
                pstd::span<uint8_t> vout) const;
```

有时需要以高于 8 位的精度解码数值（例如，PNG 等某些图像格式能够存储 16 位颜色通道）。这类情况由 #raw("ToFloatLinear()") 处理，它接收一个以 #raw("Float") 存储的编码值并对其进行解码。

```
<<ColorEncoding Interface>>+=
Float ToFloatLinear(Float v) const;
```

#raw("LinearColorEncoding") 类非常简单：它将 8 位值除以 255，以将其转换为 #raw("Float")；反向转换时则执行相反的操作。#raw("pbrt") 还提供了 #raw("GammaColorEncoding")，用于应用具有指定指数的纯伽马曲线。本书正文中未包含这两个类。

#raw("sRGBColorEncoding") 实现了 sRGB 色彩空间所规定的编码。它对小数值使用线性段，对较大值使用幂曲线。

```
<<ColorEncoding Definitions>>+=
class sRGBColorEncoding {
  public:
    <<sRGBColorEncoding Public Methods>>
};
```

线性值 $x$ 转换为 sRGB 编码值 $x_(upright(e))$ 的方式为

#align(center)[$ x_(upright(e)) = cases(12.92 x & x ≤ 0.0031308, 1.055 x^(1 / 2.4) - 0.055 & "否则" .) $]

转换工作由 #raw("LinearToSRGB8()") 函数完成，本书未收录该函数。它采用有理多项式近似，以避免在计算编码值时调用 #raw("std::pow()") 所带来的开销。

```
<<ColorEncoding Method Definitions>>=
void sRGBColorEncoding::FromLinear(pstd::span<const Float> vin,
                                   pstd::span<uint8_t> vout) const {
    for (size_t i = 0; i < vin.size(); ++i)
        vout[i] = LinearToSRGB8(vin[i]);
}
```

逆变换为

#align(center)[$ x = cases(frac(x_(upright(e)), 12.92) & x_(upright(e)) ≤ 0.04045, (frac(x_(upright(e)) + 0.055, 1.055))^(2.4) & "否则" .) $]

对于 8 位编码值，#raw("SRGB8ToLinear()") 函数使用一个预先计算的 256 项查找表。另一个 #raw("SRGBToLinear()") 则使用有理多项式近似，处理 0 到 1 之间的任意浮点值。

```
<<ColorEncoding Method Definitions>>+=
void sRGBColorEncoding::ToLinear(pstd::span<const uint8_t> vin,
                                 pstd::span<Float> vout) const {
    for (size_t i = 0; i < vin.size(); ++i)
        vout[i] = SRGB8ToLinear(vin[i]);
}
```

线性编码和 sRGB 编码在系统中使用广泛，因此它们通过 #raw("ColorEncoding") 类中的 #raw("static") 成员变量提供。

```
<<ColorEncoding Interface>>+=
static ColorEncoding Linear;
static ColorEncoding sRGB;
```

== B.6 并行性

过去十五年间，单个处理核心的性能提升逐渐放缓，因此，为了充分释放系统的计算能力，编写并行程序变得日益重要。幸运的是，光线追踪提供了大量相互独立的工作，因而更容易将工作分配到多个处理核心上。本节讨论并行性的一些重要原则，重点关注 CPU，并介绍 #raw("pbrt") 用于实现并行性的各类类和函数。（有关 GPU 上的并行性以及 #raw("pbrt") 如何在这些处理器上实现并行化，请参见第 15.1 节。）

并行光线追踪面临的最大挑战之一，是计算中非并行阶段所带来的影响。例如，与并行化渲染相比，在构建场景时有效并行化多种加速结构的构建并非易事。这看似只是一个小问题，但描述同时包含串行阶段和并行阶段的工作负载所能获得加速比的 #emph[阿姆达尔定律] 指出了其中的挑战。假设有 $n$ 个核心执行计算，而工作负载的总计算量中有比例为 $s$ 的部分 inherently 只能串行执行，那么可能达到的最大加速比为

#align(center)[$ frac(1, s + frac(1, n) (1 - s)) . $]

因此，即使核心数量无限，最大加速比也只能达到 $1 / s$。例如，如果运行时间中看似微不足道的 $5%$ 被用于解析场景文件和构建加速结构等串行阶段，那么无论并行阶段执行得多快，可能达到的最大加速比都只有 $1 / 0.05 = 20 ×$。

在让 #raw("pbrt") 的 GPU 渲染路径真正运行起来的过程中，我们切身感受到了阿姆达尔定律的影响：解析场景描述并为渲染准备场景所花费的时间，往往比渲染图像本身还要长，即使采样率很高也是如此！这促使我们更加重视解析过程以及创建表示场景的对象时的并行化。（有关这一主题的进一步讨论，请参见第 C.3 节。）

=== B.6.1 数据竞争与协调

当 #raw("pbrt") 在 CPU 上运行时，我们假定计算运行在提供#emph[一致性共享内存]的处理器上。一致性共享内存的核心思想是，所有线程都可以读写同一组内存位置，并且一个线程对内存所做的修改最终会被其他线程看到。这些特性极大地简化了系统实现，因为无须在核心之间显式传递数据。

尽管一致性共享内存免除了不同线程之间显式传递数据的需要，但线程仍需#emph[协调]它们对共享数据的访问；一致性共享内存的一个风险是#emph[数据竞争]。如果两个线程在彼此不进行协调的情况下修改同一个内存位置，程序几乎肯定会计算出错误结果，甚至崩溃。考虑两个处理器同时运行以下看似无害的代码的例子，其中 #raw("globalCounter") 的初始值为 2：

```
extern int globalCounter;
if (--globalCounter == 0)
    printf("done\n");
```

由于两个线程没有协调它们对 #raw("globalCounter") 的读写，因此 “done” 可能被打印零次、一次，甚至两次。例如，如果两个线程同时加载 #raw("globalCounter")，在各自的本地寄存器中将其递减，然后同时写回结果，那么两者都会写入值 1，而 “done” 永远不会被打印。#footnote[更一般地说，C++ 将这种未经协调的访问定义为“未定义行为”，这意味着程序后续执行时会发生什么完全未定义。]

这类同步主要使用两种机制：互斥和原子操作。互斥通过 #raw("pbrt") 中的 #raw("std::mutex") 对象实现。可以使用 #raw("std::mutex") 来保护对某项资源的访问，确保同一时刻只有一个线程能够访问该资源：

```
extern int globalCounter;
extern std::mutex globalCounterMutex;
globalCounterMutex.lock();
if (--globalCounter == 0)
    printf("done\n");
globalCounterMutex.unlock();
```

#emph[原子内存操作]（简称#emph[原子操作]）是让多个线程正确执行这类内存更新的另一种选择。原子操作是一些机器指令，它们保证各自的内存更新会在单个事务中完成。（这里的#emph[原子]是指内存更新不可分割。）#raw("pbrt") 中原子操作的实现来自 C++ 标准库。使用原子操作时，上述计算可以改用 #raw("std::atomic<int>") 类型；该类型重载了加、减、自增和自减运算，如下所示：

```
extern std::atomic<int> globalCounter;
if (--globalCounter == 0)
    printf("done\n");
```

#raw("std::atomic") #raw("–") 运算符将给定变量 #raw("globalCounter") 减 1，并返回该变量的新值。使用原子操作可以确保：如果两个线程同时尝试更新该变量，那么变量的最终值不仅会符合预期，而且每个线程得到的返回值都只反映它自身完成的那次更新。因此，在这个例子中，#raw("globalCounter") 最终会如预期那样变为零，并且可以保证其中一个线程从原子减法中得到返回值一，另一个线程得到返回值零。

另一种有用的原子操作是“比较并交换”，C++ 标准库也提供了这种操作。它接受一个内存位置，以及调用者认为该位置当前存储的值。如果在执行原子比较并交换时，该内存位置仍然保存着这个值，就存入一个新值并返回 #raw("true")；否则，内存保持不变并返回 #raw("false")。

比较并交换是一种基础构件，可用来构建许多其他原子操作。例如，下面的代码可以由多个线程执行，以计算所有线程所得值中的最大值。（对于这个特定场景，使用专门的原子最大值函数会更合适，但这个例子有助于说明其用法。）

```
std::atomic<int> maxValue;
int localMax = ...;
int currentMax = maxValue;
while (localMax > currentMax) {
    if (maxValue.compare_exchange_weak(currentMax, localMax))
        break;
}
```

如果只有一个线程在尝试更新该内存位置，并且局部值更大，那么循环第一次执行就会成功；在 #raw("compare_exchange_weak()") 执行时，加载到 #raw("currentMax") 中的值仍然是 #raw("maxValue") 所存储的值，因此 #raw("localMax") 会被成功存入，并返回 #raw("true")。#footnote[比较/交换指令中的“weak”指的是对底层硬件共享内存模型的要求。就我们的用途而言，“weak”所对应的较低要求已经足够，因为在某些架构上，它可能比强序内存模型高效得多。作出这种选择的代价是，比较并交换偶尔可能错误地失败，因此需要像这里这样使用重试循环。] 如果多个线程并发执行，那么在当前线程读取 #raw("maxValue") 与执行 #raw("compare_exchange_weak()") 之间，另一个线程可能更新 #raw("maxValue") 中的值。在这种情况下，比较并交换会失败，内存不会被更新，循环会再执行一轮以重试。发生失败时，#raw("compare_exchange_weak()") 会用 #raw("maxValue") 的新值更新 #raw("currentMax")。

原子比较并交换的一个重要应用是构建数据结构。例如，考虑一种树形数据结构，其中每个节点的子节点指针最初都设为 #raw("nullptr")。如果遍历该树的代码想在某个节点下创建一个新的子节点，可以编写如下代码：

```
// atomic<Type *> node->firstChild
if (!node->firstChild) {
    Type *newChild = new Type ...
    Type *current = nullptr;
    if (node->firstChild.compare_exchange_weak(current, newChild) == false)
        delete newChild;
}
// node->firstChild != nullptr now
```

其思路是：如果子节点的值为 #raw("nullptr")，线程就先推测性地在局部变量中创建并完整初始化子节点，此时该节点对其他线程尚不可见。随后使用原子比较并交换来尝试初始化子节点指针；如果该指针仍为 #raw("nullptr")，就存入新子节点，并使其对所有线程可见。如果子节点指针已不再是 #raw("nullptr")，说明在当前线程首次看到它为 #raw("nullptr") 与之后尝试更新它之间，另一个线程已经初始化了该子节点。在这种情况下，当前线程所做的工作就白费了，但它可以删除在本地创建的子节点，然后使用另一个线程创建的节点继续执行。

这种树构建方法是#emph[无锁]算法的一个例子。与使用单个互斥锁来管理树的更新相比，这种方法有几个优点。首先，常规的树遍历无需承担获取互斥锁的开销。其次，多个线程可以自然地并发更新树的不同部分。本附录末尾的“延伸阅读”部分提供了有关无锁算法的更多信息。

=== B.6.2 原子浮点值

#raw("std::atomic") 模板不能用于浮点类型。不支持对浮点类型执行原子操作的主要原因之一是，浮点运算通常不满足结合律：如第 6.8.1 节所述，采用浮点数计算时，和式 #raw("(a+b)+c") 的值不一定等于和式 #raw("a+(b+c)")。因此，如果多线程计算使用原子浮点加法运算来计算某个值，那么多次运行程序时得到的计算结果可能并不相同。（相比之下，对于整数类型，所有受支持的操作都满足结合律，因此无论各线程以何种顺序执行这些操作，原子运算都会得到一致的结果。）

对于 #raw("pbrt") 的需求而言，这些不一致通常是可以容忍的，而且在某些情况下，能够对 #raw("Float")s 使用原子操作比使用锁更可取。（一个例子是在 #raw("RGBFilm::AddSplat()") 和 #raw("GBufferFilm::AddSplat()") 方法中溅射像素贡献。）为此，我们提供了一个小型的 #raw("AtomicFloat") 类。

```
<<AtomicFloat Definition>>=
class AtomicFloat {
  public:
    <<AtomicFloat Public Methods>>
  private:
    <<AtomicFloat Private Members>>
};
```

#raw("AtomicFloat") 可以由给定的浮点值初始化。在这里的实现中，浮点值实际上以其无符号整数的按位表示来存储，该表示由 #raw("FloatToBits()") 函数返回。

```
<<AtomicFloat Public Methods>>=
explicit AtomicFloat(float v = 0) {
    bits = FloatToBits(v);
}
```

使用整数类型表示该值，使我们能够用 #raw("std::atomic") 类型将它存储在内存中，这又使编译器能够知道内存中的该值正在被原子地更新。

```
<<AtomicFloat Private Members>>=
std::atomic<FloatBits> bits;
```

为其赋值或将它作为 #raw("Float") 返回，只需在无符号整数表示之间进行转换。

```
<<AtomicFloat Public Methods>>+=
operator float() const {
    return BitsToFloat(bits);
}
Float operator=(float v) {
    bits = FloatToBits(v);
    return v;
}
```

原子浮点加法通过原子比较并交换操作实现。在下面的 #raw("do") 循环中，我们将该值在内存中的位表示转换为 #raw("Float")，在 #raw("v") 中加上给定的差值，然后尝试以原子方式存储所得的位模式。如果自从从内存中读取 #raw("bits") 的值以来，内存中的值已被另一个线程更改，该实现就会不断重试，直到内存中的值与预期值（位于 #raw("oldBits") 中）相符，此时原子更新成功。

```
<<AtomicFloat Public Methods>>+=
void Add(float v) {
    FloatBits oldBits = bits, newBits;
    do {
        newBits = FloatToBits(BitsToFloat(oldBits) + v);
    } while (!bits.compare_exchange_weak(oldBits, newBits));
}
```

#raw("pbrt") 目前不需要对 #raw("AtomicFloat")s 执行任何其他操作，因此我们没有提供额外的方法。这里未给出的 #raw("AtomicDouble") 类提供了一个等价的 #raw("Add()") 方法，用于对 #raw("double")s 执行原子加法。

=== B.6.3 内存一致性模型与性能

缓存一致性是所有现代多核 CPU 都具备的特性；有了它，一个处理器执行的内存写入会自动对其他处理器可见。这是一项极其有用的特性；在实现像 #raw("pbrt") 这样的系统时，能够假定存在这一特性，对程序员有很大帮助。不过，理解这一特性的细微之处及其性能特征仍然很重要。

一个潜在的问题是，其他处理器看到的内存写入顺序，可能与执行写入的处理器发出这些写入的顺序不一致。这主要有两个原因：编译器的优化器可能会为了提升性能而重排写入操作，而 CPU 硬件将值写入内存的顺序也可能与所执行的机器指令流不同。当只有一个线程运行时，这两种情况都无害；因为按照设计，编译器和硬件分别确保运行程序的单个执行线程不可能察觉到这些情况的发生。然而，这一保证并不适用于多线程代码；若要提供该保证会带来显著的性能损失，因此硬件架构把在必要时强制这种顺序的责任留给了软件。

#emph[内存屏障]（memory barrier）指令可用于确保屏障之前的所有写指令在任何后续指令执行之前对内存可见。在实践中，我们通常不需要显式地发出内存屏障指令，因为 C++ 原子操作以及用于构建多线程算法的线程同步调用在其操作中都可以包含内存屏障。

尽管缓存一致性对程序员很有帮助，但对于被多个处理器频繁修改和访问的数据，它有时会带来相当大的性能损失。只读数据的损失很小；其副本可以存储在所有访问它的处理器的本地缓存中，使它们都能获得与单线程情形相同的缓存性能收益。要理解对读写数据过度利用缓存一致性的弊端，了解处理器上缓存一致性通常是如何实现的会很有帮助。

CPU 实现了一种#emph[缓存一致性协议]（cache coherence protocol），它负责跟踪所有处理器发出的内存事务，以提供缓存一致性。一个经典的此类协议是 #emph[MESI]，该缩写代表每个缓存行可能处于的四种状态。每个处理器在其本地缓存中为每个缓存行存储当前状态：

- #emph[已修改]（Modified）——当前处理器已写入该内存位置，但结果只存储在缓存中——它是#emph[脏的]（dirty），尚未写回主存。没有其他处理器在其缓存中持有该位置。

- #emph[独占]（Exclusive）——当前处理器是唯一在其缓存中持有对应内存位置数据的处理器。缓存中的值与内存中的值一致。

- #emph[共享]（Shared）——多个处理器的缓存中都持有对应的内存位置，但它们只执行过读操作。

- #emph[无效]（Invalid）——该缓存行不持有有效数据。



在系统启动时，缓存为空，所有缓存行都处于无效状态。处理器第一次读取某个内存位置时，该位置的数据被加载进缓存，其缓存行被标记为“独占”状态。如果另一个处理器读取了某个在其他缓存中处于“独占”状态的内存位置，那么两个缓存都会把对应内存位置的状态记录改为“共享”。

当处理器写入某个内存位置时，写入的性能取决于对应缓存行的状态。如果它处于“独占”状态且已经在执行写入的处理器的缓存中，那么写入的代价很低；数据在缓存中被修改，缓存行的状态被改为“已修改”。（如果它已经处于“已修改”状态，写入同样高效。）在这些情况下，该值最终会被写回主存，此时对应的缓存行恢复为“独占”状态。

然而，如果处理器写入的内存位置在其缓存中处于“共享”状态，或者在另一个处理器的缓存中处于“已修改”或“独占”状态，那么就需要在核心之间进行代价高昂的通信。所有这些均由硬件透明地处理，但仍会产生性能影响。在这种情况下，执行写入的处理器必须发出一次#emph[读以获取所有权]（read for ownership，RFO），它将其他任何处理器缓存中的该内存位置标记为无效；RFO 可能导致数十甚至数百个时钟周期的停顿——对于一次内存写入来说，这是相当大的代价。

因此，总的来说，我们希望避免多个处理器并发写入同一内存位置，以及不必要地读取另一个处理器正在写入的内存。一个需要注意的重要情形是“伪共享”（false sharing），即单个缓存行中既包含一些只读数据，又包含一些被频繁修改的数据。在这种情况下，即使只有一个处理器在写缓存行中被修改的部分，而许多处理器在读只读部分，频繁 RFO 操作的开销也会被不必要地引发。#raw("pbrt") 在渲染期间会被修改且易受伪共享影响的类的声明中使用了 #raw("alignas")，以确保它们独占整个缓存行。一个宏使系统的缓存行大小可用。

```
<<Define Cache Line Size Constant>>=
#ifdef PBRT_BUILD_GPU_RENDERER
#define PBRT_L1_CACHE_LINE_SIZE 128
#else
#define PBRT_L1_CACHE_LINE_SIZE 64
#endif
```

=== B.6.4 线程池与并行作业

尽管 C++ 通过其 #raw("std::thread") 类为 CPU 线程提供了可移植的抽象，但每次有并行工作要做时都创建然后销毁线程通常不是好办法。线程创建需要调用操作系统，操作系统必须分配并更新数据结构来记录每个线程；这些工作会消耗处理周期，而我们更希望把这些周期用于渲染。此外，不加节制地创建线程会使线程数量远超处理器能够并发执行的数量，从而使处理器不堪重负。向它倾倒超出其处理能力的工作，可能会损害其完成这些工作的能力。

解决这两个问题的一种广泛采用的方案是#emph[线程池]（thread pool）。使用线程池时，在系统启动时启动固定数量的线程。它们在程序的整个执行期间持续存在，等待并行工作以便协助处理，在没有工作可做时休眠。在 #raw("pbrt") 中，对 #raw("InitPBRT()") 的调用会创建一个工作线程池（通常每个可用的 CPU 核心一个）。这种实现方式的另一个优点是，向线程提供工作是相当轻量的操作，这鼓励了即使对于细粒度任务也使用线程池。

```
<<ThreadPool Definition>>=
class ThreadPool {
  public:
    <<ThreadPool Public Methods>>
  private:
    <<ThreadPool Private Methods>>
    <<ThreadPool Private Members>>
};
```

#raw("pbrt") 的主执行线程也参与执行并行工作，因此 #raw("ThreadPool") 构造函数启动的线程数比请求的数量少一个。

```
<<ThreadPool Method Definitions>>=
ThreadPool::ThreadPool(int nThreads) {
    for (int i = 0; i < nThreads - 1; ++i)
        threads.push_back(std::thread(&ThreadPool::Worker, this));
}
```

```
<<ThreadPool Private Members>>=
std::vector<std::thread> threads;
```

所有工作线程都会运行 #raw("ThreadPool") 的 #raw("Worker()") 方法。该方法先获取一个互斥锁，然后不断调用 #raw("WorkOrWait()")，直到系统关闭；此时会将 #raw("shutdownThreads") 设置为 #raw("true")，通知工作线程退出。等介绍 #raw("WorkOrWait()") 的实现时，我们会看到，这个互斥锁只会被短暂持有，直到线程能够确定是否还有更多工作需要它完成。

```
<<ThreadPool Method Definitions>>+=
void ThreadPool::Worker() {
    std::unique_lock<std::mutex> lock(mutex);
    while (!shutdownThreads)
        WorkOrWait(&lock, false);
}
```

```
<<ThreadPool Private Members>>+=
mutable std::mutex mutex;
bool shutdownThreads = false;
```

在介绍 #raw("WorkOrWait()") 方法的实现之前，我们先讨论 #raw("ParallelJob") 类。它为线程池执行的工作规定了一个抽象接口，并定义了几个供 #raw("ThreadPool") 用来跟踪工作的成员变量。由于它只用于 CPU 并行，不会在 GPU 上使用，因此实现中将使用普通的虚函数进行动态分派。

```
<<ParallelJob Definition>>=
class ParallelJob {
  public:
    <<ParallelJob Public Methods>>
    <<ParallelJob Public Members>>
  private:
    <<ParallelJob Private Members>>
};
```

#raw("pbrt") 中的所有并行工作都由 #raw("ParallelJob") 管理的单个线程池处理。

```
<<ParallelJob Public Members>>=
static ThreadPool *threadPool;
```

每个作业可以由一个或多个相互独立的任务组成。#raw("ParallelJob") 的实现必须提供两个关键方法：#raw("HaveWork()") 和 #raw("RunStep()")。前者表示是否还有尚未开始的工作；后者被调用时，应当完成一部分剩余工作。实现可以假定，其任何方法都不会被多个线程并发调用——换言之，调用方会使用互斥锁来保证互斥。

调用该方法时，还会向 #raw("RunStep()") 传入一个指向已持有锁的指针。该方法应在返回前释放这把锁。

```
<<ParallelJob Public Methods>>=
virtual bool HaveWork() const = 0;
virtual void RunStep(std::unique_lock<std::mutex> *lock) = 0;
```

#raw("ParallelJob") 还带有几个仅供 #raw("ThreadPool") 使用的成员变量。将它们放在这里的 #raw("ParallelJob") 类中，可以避免线程池为每个作业动态分配任何存储空间。其中一个是 #raw("activeWorkers")，线程池用它来跟踪当前有多少个线程正在处理该作业。

```
<<ParallelJob Private Members>>=
friend class ThreadPool;
int activeWorkers = 0;
```

相应地，只有在已经没有更多工作可以分发，并且没有线程正在处理某个作业时，该作业才算完成。

```
<<ParallelJob Public Methods>>+=
bool Finished() const { return !HaveWork() && activeWorkers == 0; }
```

现在回到 #raw("ThreadPool") 的实现，我们来考虑如何管理待完成的工作。#raw("ThreadPool") 维护着一个作业双向链表，其成员变量 #raw("jobList") 指向链表头。访问 #raw("jobList")，或访问其中所含 #raw("ParallelJob") 对象里存储的值时，必须始终持有 #raw("ThreadPool::mutex")。

```
<<ThreadPool Private Members>>+=
ParallelJob *jobList = nullptr;
```

链接指针以 #raw("ParallelJob") 成员变量的形式存储，仅供 #raw("ThreadPool") 使用，#raw("ParallelJob") 的实现不应访问它们。

```
<<ParallelJob Private Members>>+=
ParallelJob *prev = nullptr, *next = nullptr;
```

#raw("AddToJobList()") 会获取互斥锁，并将传入的作业加入工作列表，然后使用条件变量通知工作线程，使它们唤醒并开始从列表中领取工作。该互斥锁会返还给调用方，以便它继续完成与作业相关的其他设置；调用方可以确信，在释放这把锁之前，工作不会开始。

```
<<ThreadPool Method Definitions>>+=
std::unique_lock<std::mutex> ThreadPool::AddToJobList(ParallelJob *job) {
    std::unique_lock<std::mutex> lock(mutex);
    <<Add job to head of jobList>>
jobListCondition.notify_all();
    return lock;
}
```

作业会被添加到工作列表的前端。这样一来，如果某些并行工作又加入了额外的工作，那么这些额外工作会先于初始工作的后续部分得到处理。如果把相互依赖的作业看作一棵树，这就相当于按深度优先的顺序处理工作，从而可以避免工作列表中的项目数量急剧增长。

```
<<Add job to head of jobList>>=
if (jobList)
    jobList->prev = job;
job->next = jobList;
jobList = job;
```

没有可用工作时，工作线程会在 #raw("jobListCondition") 条件变量上等待。

```
<<ThreadPool Private Members>>+=
std::condition_variable jobListCondition;
```

现在终于可以回到所有线程都会执行的 #raw("WorkOrWait()") 方法。传给它的锁对应于成员变量 #raw("mutex")，因此只要持有这把锁，就可以安全地访问其他 #raw("ThreadPool") 成员。它的第二个参数 #raw("isEnqueuingThread") 用于在线程池被临时禁用时，确保只有提交工作的线程执行计算。（在 #raw("pbrt") 的某些 GPU 代码实现中，有一种颇为晦涩的情况需要用到这一能力，因此这里不再进一步讨论。）

该方法的实现首先遍历作业列表，寻找仍有工作未完成的 #raw("ParallelJob")。

```
<<ThreadPool Method Definitions>>+=
void ThreadPool::WorkOrWait(std::unique_lock<std::mutex> *lock,
                            bool isEnqueuingThread) {
    <<Return if this is a worker thread and the thread pool is disabled>>
    ParallelJob *job = jobList;
    while (job && !job->HaveWork())
        job = job->next;
    if (job) {
        <<Execute work for job>>
    } else
        <<Wait for new work to arrive or the job to finish>>
}
```

如果找到了未完成的作业，就增加其活动工作线程计数，并调用它的 #raw("RunStep()") 方法，同时将锁传递过去。

```
<<Execute work for job>>=
job->activeWorkers++;
job->RunStep(lock);
<<Handle post-job-execution details>>
```

回想一下，#raw("RunStep()") 方法应当在开始实际工作之前释放锁，因此该调用返回时，当前线程不会持有这把锁。所以，在当前线程更新 #raw("activeWorkers") 并检查该作业是否已经完成之前，必须重新获取锁。如果作业已经完成，就必须再次通知条件变量：最初生成该工作的线程可能正在条件变量上等待其他线程完成该作业。

```
<<Handle post-job-execution details>>=
lock->lock();
job->activeWorkers--;
if (job->Finished())
    jobListCondition.notify_all();
```

如果没有工作可做，线程会在条件变量上等待。条件变量的语义是：调用 #raw("wait()") 时会释放锁，但当线程被唤醒而使该调用返回时，它会再次持有这把锁。

```
<<Wait for new work to arrive or the job to finish>>=
jobListCondition.wait(*lock);
```

从列表中移除一个作业时，只需重新连接相邻链表节点的指针（如果存在），并在该作业位于链表头时更新链表头指针。

```
<<ThreadPool Method Definitions>>+=
void ThreadPool::RemoveFromJobList(ParallelJob *job) {
    if (job->prev)
        job->prev->next = job->next;
    else
        jobList = job->next;
    if (job->next)
        job->next->prev = job->prev;
}
```

#raw("ThreadPool::WorkOrReturn()") 方法与 #raw("WorkOrWait()") 非常相似，不同之处在于：它会自行获取互斥锁，而不是要求调用方传入锁；并且在没有可用工作时会直接返回。（因此这里略去了它的实现。）这个方法将在后面介绍的 #raw("AsyncJob") 类中发挥作用；当该类原本会被阻塞时，它会趁机协助完成并行工作。

线程池还提供了一个 #raw("ForEachThread()") 函数，它接受一个函数，并在线程池中的每个线程以及主线程上执行该函数。在 #raw("pbrt") 中，统计系统使用它来收集存储在线程局部变量中的统计数据。

=== B.6.5 并行 for 循环

当 #raw("pbrt") 在 CPU 上运行时，大部分多核并行性都通过使用 #raw("ParallelFor()") 和 #raw("ParallelFor2D()") 函数的并行 #raw("for") 循环来表达，这两个函数实现了 #raw("ParallelJob") 接口。#footnote[我们的实现基于 #emph[Halide] 中的并行 #raw("for") 循环实现，该实现由 Jonathan Ragan-Kelley、Andrew Adams 和 Zalman Stern 编写。] 这些函数以函数的形式接受循环体，并为每次迭代调用该函数，同时接受要执行的循环迭代总数。因此，多个迭代可以在不同的 CPU 核心上并行运行。只有在所有循环迭代都完成后，对这些函数的调用才会返回。

下面是一个使用 #raw("ParallelFor()") 的示例。前两个参数给出循环索引的取值范围，循环体则用一个 C++ lambda 表达式定义；循环索引会作为参数传给它。该 lambda 可以访问局部变量 #raw("array")，并在其函数体中将数组的每个元素翻倍。

```
Float array[1024] = { ... };
ParallelFor(0, 1024, [array](int index) { array[index] *= 2; });
```

虽然也可以向 #raw("ParallelFor()") 传递函数指针，但 lambda 通常方便得多，因为它们能够捕获局部可见的变量，并在函数体中使用这些变量。

#raw("ParallelForLoop1D") 实现了 #raw("ParallelJob") 接口，供 #raw("ParallelFor()") 函数使用。

```
<<ParallelForLoop1D Definition>>=
class ParallelForLoop1D : public ParallelJob {
  public:
    <<ParallelForLoop1D Public Methods>>
  private:
    <<ParallelForLoop1D Private Members>>
};
```

除了用于循环体的回调函数外，构造函数还通过 #raw("startIndex") 和 #raw("endIndex") 参数接收循环应覆盖的取值范围。对于迭代次数相对较多、但每次迭代工作量较小的循环，让执行循环迭代的线程在获取更多工作之前先完成多次迭代可能是值得的。（这样做有助于分摊确定哪些迭代应分配给某个线程所带来的开销。）因此，#raw("ParallelFor()") 还接受一个可选的 #raw("chunkSize") 参数，用于控制将循环迭代映射到处理线程时的粒度。

```
<<ParallelForLoop1D Public Methods>>=
ParallelForLoop1D(int64_t startIndex, int64_t endIndex, int chunkSize,
                  std::function<void(int64_t, int64_t)> func)
    : func(std::move(func)), nextIndex(startIndex), endIndex(endIndex),
      chunkSize(chunkSize) {}
```

#raw("nextIndex") 成员变量记录下一个要执行的循环索引。工作线程在认领要在线程中执行的循环迭代时，会递增该变量。

```
<<ParallelForLoop1D Private Members>>=
std::function<void(int64_t, int64_t)> func;
int64_t nextIndex, endIndex;
int chunkSize;
```

#raw("HaveWork()") 方法很容易实现。

```
<<ParallelForLoop1D Public Methods>>+=
bool HaveWork() const { return nextIndex < endIndex; }
```

#raw("RunStep()") 决定要运行哪些循环迭代，并在释放传入的锁和执行循环迭代之前完成一些内务处理。

```
<<ParallelForLoop1D Method Definitions>>=
void ParallelForLoop1D::RunStep(std::unique_lock<std::mutex> *lock) {
    <<Determine the range of loop iterations to run in this step>>
    <<Remove job from list if all work has been started>>
    <<Release lock and execute loop iterations in [indexStart, indexEnd)>>
}
```

回想一下，只要传入的 #raw("lock") 被持有，#raw("ThreadPool") 就会确保其他线程不会并发调用任何其他的 #raw("ParallelForLoop1D") 方法。因此，这里的方法实现可以自由访问和修改成员变量，而无须担心互斥或原子更新。此时，给定起始迭代和分块大小，确定接下来要运行的迭代范围非常简单。不过要注意，必须在持有锁时将 #raw("nextIndex") 成员变量复制到局部变量中，因为稍后在未持有锁时还会访问该值。

```
<<Determine the range of loop iterations to run in this step>>=
int64_t indexStart = nextIndex;
int64_t indexEnd = std::min(indexStart + chunkSize, endIndex);
nextIndex = indexEnd;
```

如果某个任务的全部工作都已开始，就没有必要再让它留在 #raw("ThreadPool") 维护的未完成任务列表中。因此，在这种情况下，我们会立即将它从列表中移除。请注意，任务不在工作列表中并不意味着它的工作已经完成。

```
<<Remove job from list if all work has been started>>=
if (!HaveWork())
    threadPool->RemoveFromJobList(this);
```

最后，线程可以释放锁，并开始执行指定的循环迭代。

```
<<Release lock and execute loop iterations in [indexStart, indexEnd)>>=
lock->unlock();
func(indexStart, indexEnd);
```

#raw("ParallelFor()") 函数将所有部分整合起来：创建一个 #raw("ParallelForLoop1D") 对象，将它提供给线程池，然后在发起该循环的线程中执行循环迭代。该函数直到所有指定的循环迭代全部完成后才会返回。

```
<<Parallel Function Definitions>>=
void ParallelFor(int64_t start, int64_t end,
                 std::function<void(int64_t, int64_t)> func) {
    if (start == end) return;
    <<Compute chunk size for parallel loop>>
    <<Create and enqueue ParallelForLoop1D for this loop>>
    <<Help out with parallel loop iterations in the current thread>>
}
```

第一步是计算分块大小，即线程每次获取下一块工作时所执行的循环迭代次数。一方面，这个值越大，线程需要获取互斥量以取得更多工作的频率就越低。如果该值过小，工作线程可能会在等待其他线程释放互斥量时停滞，从而抑制并行加速。另一方面，如果该值过大，负载均衡可能会变差：除一个线程外，其他线程可能都已完成可用的工作并处于停滞状态，等待最后一个仍在工作的线程。这里将该值设置为与线程数成反比，以尽量平衡这两个因素。

```
<<Compute chunk size for parallel loop>>=
int64_t chunkSize =
    std::max<int64_t>(1, (end - start) / (8 * RunningThreads()));
```

（书中未收录的 #raw("RunningThreads()") 函数会返回 #raw("pbrt") 可用的线程总数。）

现在可以初始化一个 #raw("ParallelForLoop1D") 对象并将其提供给线程池。由于这个 #raw("ParallelFor()") 调用直到循环的全部工作完成后才会返回，因此可以安全地在栈上分配 #raw("loop")，无需进行动态内存分配。

```
<<Create and enqueue ParallelForLoop1D for this loop>>=
ParallelForLoop1D loop(start, end, chunkSize, std::move(func));
std::unique_lock<std::mutex> lock =
    ParallelJob::threadPool->AddToJobList(&loop);
```

添加任务后，调用 #raw("ParallelFor()") 的线程（无论是主线程还是某个工作线程）便开始执行该循环。通过在允许提交循环的线程继续执行其他工作之前先完成该循环，这种实现限制了已排队工作的数量，并使调用方中的后续代码能够在 #raw("ParallelFor()") 调用返回后确定循环工作已经完成。

由于对 #raw("ThreadPool") 的 #raw("mutex") 所持有的锁会从 #raw("AddToJobList()") 的调用中返回，因此可以安全地调用 #raw("Finished()") 和 #raw("WorkOrWait()")。

```
<<Help out with parallel loop iterations in the current thread>>=
while (!loop.Finished())
    ParallelJob::threadPool->WorkOrWait(&lock, true);
```

#raw("ParallelFor()") 还有第二种变体，它调用的回调函数只接收一个循环索引。对于不关心分块的 #raw("[start, end)") 范围的实现，这可以节省一两行代码。

```
<<Parallel Inline Functions>>=
void ParallelFor(int64_t start, int64_t end,
                 std::function<void(int64_t)> func) {
    ParallelFor(start, end, [&func](int64_t start, int64_t end) {
        for (int64_t i = start; i < end; ++i)
            func(i);
    });
}
```

此处未列出的 #raw("ParallelFor2D()") 接收一个 #raw("Bounds2i") 来指定循环域，然后调用一个接收 #raw("Bounds2i") 的函数，或调用一个接收 #raw("Point2i") 的函数，做法与 #raw("ParallelFor()") 的两种变体类似。

=== B.6.6 异步任务

当并行工作很容易表示为一系列独立迭代的循环时，并行 #raw("for") 循环非常有用；只需修改几行代码，就能将现有的 #raw("for") 循环并行化。#raw("ParallelFor()") 和 #raw("ParallelFor2D()") 会确保所有循环迭代在返回前均已完成，这一点也很有帮助，因为后续代码可以确定循环中设置的任何值都已可用。然而，并非所有工作都适合这种形式。有时，某个执行线程可能会产生一些独立工作，而这些工作可以由另一个线程并发完成。在这种情况下，我们希望能够把这些工作交给线程池，然后继续在当前线程中执行，并在稍后获取这些独立工作的结果。因此，#raw("pbrt") 以#emph[异步任务]的形式提供了第二种并行执行机制，用于执行给定的函数（通常是 lambda 函数）。下面的代码展示了它们的使用示例。

```
extern Result func(float x);
AsyncJob<Result> *job = RunAsync(func, 0.5f);
...
Result r = job->GetResult();
```

#raw("RunAsync()") 函数将一个函数作为第一个参数，并接收该函数所需的任何参数。它向调用方返回一个 #raw("AsyncJob")，调用方随后可以继续执行。之后调用 #raw("AsyncJob") 的 #raw("GetResult()") 方法时，只有在异步函数执行完成后，该调用才会返回；这个函数可能由线程池中的另一个线程执行，也可能由调用线程执行。异步函数的返回值随后会返回给调用方。

#raw("AsyncJob") 类实现了 #raw("ParallelJob") 接口。它以所管理函数的返回类型作为模板参数。

```
<<AsyncJob Definition>>=
template <typename T>
class AsyncJob : public ParallelJob {
public:
    <<AsyncJob Public Methods>>
private:
    <<AsyncJob Private Members>>
};
```

此处未列出的构造函数接收异步函数，并将其存储在 #raw("func") 成员变量中。#raw("started") 用于记录是否已有某个线程开始运行该函数。

```
<<AsyncJob Private Members>>=
std::function<T(void)> func;
bool started = false;
```

一个 #raw("AsyncJob") 表示单个工作单元；只有一个线程能够参与，因此一旦某个线程开始运行该函数，其他线程就没有任何事情可做了。下面是 #raw("ParallelJob") 接口的 #raw("HaveWork()") 方法实现。

```
<<AsyncJob Public Methods>>=
bool HaveWork() const { return !started; }
```

#raw("RunStep()") 方法先进行少量内务处理，然后调用传入的函数；此时值得将 #raw("AsyncJob") 从任务列表中移除，因为其他线程在遍历该列表时已经没有理由再考虑它。

```
<<AsyncJob Public Methods>>+=
void RunStep(std::unique_lock<std::mutex> *lock) {
    threadPool->RemoveFromJobList(this);
    started = true;
    lock->unlock();
    <<Execute asynchronous work and notify waiting threads of its completion>>
}
```

调用异步函数时不会持有 #raw("AsyncJob") 的互斥量，以免其执行阻塞其他可能想快速检查该函数是否已运行完毕的线程；只有在有值可存储到 #raw("result") 中时才会获取该互斥量。还要注意，在设置 #raw("result") 后使用了条件变量：其他等待结果的线程会在该条件变量上等待，因此务必要通知它们。

```
<<Execute asynchronous work and notify waiting threads of its completion>>=
T r = func();
std::unique_lock<std::mutex> ul(mutex);
result = r;
cv.notify_all();
```

使用 #raw("optional") 存储函数的结果，可以简化对函数是否已执行的跟踪。

```
<<AsyncJob Private Members>>+=
pstd::optional<T> result;
mutable std::mutex mutex;
std::condition_variable cv;
```

一个用于指示函数是否已经运行且结果是否可用的便捷 #raw("IsReady()") 方法很容易实现。

```
<<AsyncJob Public Methods>>+=
bool IsReady() const {
    std::lock_guard<std::mutex> lock(mutex);
    return result.has_value();
}
```

#raw("GetResult()") 方法首先调用 #raw("Wait()")，该调用只有在函数的返回值可用时才会返回。因此接下来可以直接返回 #raw("*result") 的值，无需再做任何检查。

```
<<AsyncJob Public Methods>>+=
T GetResult() {
    Wait();
    std::lock_guard<std::mutex> lock(mutex);
    return *result;
}
```

#raw("AsyncJob") 还提供了一个 #raw("TryGetResult()") 方法，它接受一个已加锁的 #raw("std::mutex") 作为参数。如果异步函数的返回值已经可用，它会在保持锁的情况下返回该值；否则它会解锁，通过调用 #raw("DoParallelWork()") 执行一些工作，然后重新对互斥量加锁。（文中未包含 #raw("DoParallelWork()") 的定义；它从并行作业队列中取出一个工作项，执行相应的工作，然后返回。）当多个线程都在等待某个异步函数的返回值时，这一变体非常有用，因为它允许这些线程在等待期间执行其他有用的工作，而不是干等。

只要异步函数尚未完成，#raw("Wait()") 就会调用 #raw("DoParallelWork()") 来帮助处理线程池中排队的任务（在某个时刻，这包括当前的 #raw("AsyncJob")，如果还没有其他线程处理它的话）。如果结果尚不可用且没有可执行的工作，那么必定有其他线程正在运行该异步作业；此时当前线程会等待条件变量被通知。

```
<<AsyncJob Public Methods>>+=
void Wait() {
    while (!IsReady() && DoParallelWork())
        ;
    std::unique_lock<std::mutex> lock(mutex);
    if (!result.has_value())
        cv.wait(lock, [this]() { return result.has_value(); });
}
```

为了使 #raw("AsyncJob") 的实现保持简单，#raw("RunAsync()") 中存在一些复杂度，它负责创建一个 #raw("AsyncJob") 并使其对线程池可用。这一复杂度始于该函数使用可变参数模板来捕获函数的实参值。

```
<<Asynchronous Task Launch Function Definitions>>=
template <typename F, typename... Args>
auto RunAsync(F func, Args &&...args) {
    <<Create AsyncJob for func and args>>
    <<Enqueue job or run it immediately>>
    return job;
}
```

#raw("AsyncJob") 类假定要执行的函数不接受任何参数，而 #raw("RunAsync()") 则允许所提供的函数接受参数。因此，它首先使用 #raw("std::bind()") 创建一个新的可调用对象，其中参数已被绑定，不再有剩余参数。另一种设计方案是将 #raw("AsyncJob") 泛化以允许接受参数，但其带来的额外复杂度我们认为最好留给 #raw("std::bind")。给定新函数 #raw("fvoid") 后，可以求出其返回类型 #raw("R")，从而创建正确类型的 #raw("AsyncJob")。这里的 #raw("AsyncJob") 必须进行动态分配，因为它必须比 #raw("RunAsync()") 的调用存活得更久。

```
<<Create AsyncJob for func and args>>=
auto fvoid = std::bind(func, std::forward<Args>(args)...);
using R = typename std::invoke_result_t<F, Args...>;
AsyncJob<R> *job = new AsyncJob<R>(std::move(fvoid));
```

如果没有线程池（例如，用户指定不使用额外的线程），则会通过调用 #raw("DoWork()")（其实现未在此处给出）立即执行该工作，它会立刻调用该函数并将其结果保存在 #raw("AsyncJob::result") 中。否则，该工作会被加入作业列表。

```
<<Enqueue job or run it immediately>>=
std::unique_lock<std::mutex> lock;
if (RunningThreads() == 1)
    job->DoWork();
else
    lock = ParallelJob::threadPool->AddToJobList(job);
```

=== B.6.7 线程局部变量

让每个执行中的线程都拥有自己的局部数据，并且可以无需考虑与其他线程互斥地访问这些数据，往往是很有用的。例如，1.3.4 节中的 #raw("ImageTileIntegrator") 就使用了每线程的 #raw("Sampler") 和 #raw("ScratchBuffer")。#raw("ThreadLocal") 模板类处理了这类情况的细节，在线程需要时按需创建托管对象类型 #raw("T") 的每线程实例。

```
<<ThreadLocal Definition>>=
template <typename T>
class ThreadLocal {
public:
    <<ThreadLocal Public Methods>>
private:
    <<ThreadLocal Private Members>>
};
```

#raw("ThreadLocal") 使用哈希表来管理这些对象。它为哈希表分配一个固定大小的数组，以避免在运行时调整哈希表大小的复杂度。对于 #raw("pbrt") 的使用场景而言，运行中的线程数量是固定的，这是一种合理的简化。如果调用者提供了一个返回 #raw("T") 类型对象的函数，则用它来创建对象；否则会调用对象的默认构造函数。

```
<<ThreadLocal Public Methods>>=
ThreadLocal()
    : hashTable(4 * RunningThreads()), create([]() { return T(); }) {}
ThreadLocal(std::function<T(void)> &&c)
    : hashTable(4 * RunningThreads()), create(c) {}
```

#raw("Get()") 方法返回与调用线程相关联的对象实例。它负责在需要时分配该对象并将其插入哈希表。

```
<<ThreadLocal Public Methods>>+=
T &Get();
```

能够遍历 #raw("ThreadLocal") 管理的所有每线程对象是很有用的。这一能力由 #raw("ForAll()") 方法提供。

```
<<ThreadLocal Public Methods>>+=
template <typename F>
void ForAll(F &&func);
```

== B.7 统计

收集关于系统运行时行为的数据，可以为了解系统行为以及寻找改进性能的机会提供大量洞见。例如，我们可能想追踪所有光线执行的图元求交测试的平均次数；如果这个数字高得出人意料，那么系统中某处可能存在潜在的缺陷。#raw("pbrt") 的统计系统使得以多种方式测量和汇总这类数据成为可能。统计系统仅在 CPU 渲染器中可用；本附录末尾的一道习题讨论了如何将其移植到 GPU 上。

让添加新的测量项以追踪系统运行时行为尽可能简单是很重要的；这件事越容易，就会有越多的测量项被加入系统，也就越有可能发现“有趣的”数据，从而带来新的洞见和改进。因此，向 #raw("pbrt") 添加新的测量项相当容易。例如，下面几行代码声明了两个计数器，可用于记录相应事件发生的次数。

```
STAT_COUNTER("Integrator/Regular ray intersection tests", nIsectTests);
STAT_COUNTER("Integrator/Shadow ray intersection tests", nShadowTests);
```

在适当的情况下，可以用如下简单语句来递增计数器：

```
++nIsectTests;
```

无需开发者做任何进一步干预，前面的代码就足以让统计系统在渲染完成时自动打印出如下格式良好的结果：

```
Integrator
  Regular ray intersection tests                752982
  Shadow ray intersection tests                4237165
```

统计系统支持以下聚合测量：

- #raw("STAT_COUNTER(\"name\", var)")：对某个事件发生实例数的计数。计数器变量 #raw("var") 可以像普通整型变量一样更新；例如，#raw("++var") 和 #raw("var += 10") 都是合法的写法。

- #raw("STAT_MEMORY_COUNTER(\"name\", var)")：用于记录内存使用情况的专用计数器。特别地，渲染结束时报告的值会根据情况以千字节、兆字节或吉字节为单位。该计数器的更新方式与普通计数器相同：#raw("var += count * sizeof(MyStruct)") 等等。

- #raw("STAT_INT_DISTRIBUTION(\"name\", dist)")：追踪某个值的分布；渲染结束时会报告所提供值的最小值、最大值和平均值。调用 #raw("dist << value") 可将 #raw("value") 纳入该分布。

- #raw("STAT_PERCENT(\"name\", num, denom)")：追踪某个给定事件发生的频率；打印统计信息时，聚合值以百分比 #raw("num/denom") 的形式报告。#raw("num") 和 #raw("denom") 都可以像整数一样递增——例如，可以写成 #raw("if (event) ++num;") 或 #raw("++denom")。

- #raw("STAT_RATIO(\"name\", num, denom)")：追踪某个事件发生的频率，但以比值 #raw("num/denom") 而非百分比的形式报告结果。当 #raw("num") 经常大于 #raw("denom") 时，这种呈现方式往往更有用。（例如，我们可能记录导致相交的光线–三角形求交测试所占的百分比，同时记录三角形求交测试次数与追踪光线总数的比值。）



#figure(
  [
#image("/figures/Utilities__phabbf08.svg", width: 215.5pt)
  ],
  caption: [图 B.8：每个像素平均路径长度的可视化。每个像素的值基于为计算该像素着色值所追踪的光线数量。不仅可以明显看出在具有镜面表面的像素（如桌上的玻璃杯）处追踪了更长的路径，还能看到俄罗斯轮盘赌在较暗表面上更快终止路径的效果。这张图像使用 #raw("STAT_PIXEL_COUNTER") 生成，只需向积分器添加两行代码。#emph[（场景由 Guillermo M. Leal Llaguno 提供。）]],
  numbering: none,
  gap: 8pt,
)

除了汇总整个渲染过程的统计信息外，#raw("pbrt") 还可以测量每个像素处的统计信息，并生成以这些值为内容的图像。支持两种变体：#raw("STAT_PIXEL_COUNTER") 和 #raw("STAT_PIXEL_RATIO")，其用法与相应的汇总统计信息相同。只有向 #raw("pbrt") 提供 #raw("–pixelstats") 命令行选项时，才会测量逐像素统计信息。图 B.8 展示了使用 #raw("STAT_PIXEL_COUNTER") 生成的图像。

所有用于定义统计跟踪器的宏都只能在文件作用域中使用，并且只应在 #raw("*.cpp") 文件中使用（随着我们深入研究它们的实现，其原因会变得明朗）。尤其不应在头文件、函数定义或类定义中使用它们。

还要注意，为每项测量提供的字符串名称应采用“category/statistic”的形式。报告数值时，同一类别下的所有内容会一起报告（如前面的示例所示）。

=== B.7.1 实现

要让统计系统既高效又易于使用，需要克服许多难题。效率方面的挑战源于 #raw("pbrt") 是多线程的：如果没有任何并行性，我们就可以为每项测量关联一个普通的整数或浮点变量，并像更新普通变量一样更新它们。然而，在存在多个并发执行线程的情况下，我们必须确保两个线程不会同时尝试修改这些变量（回顾 B.6.1 节中关于互斥的讨论）。

虽然可以使用 B.6.1 节所述的原子操作，在不使用互斥锁的情况下安全地递增计数器，但多个线程修改内存中的同一位置仍会带来性能影响。回顾 B.6.3 节可知，缓存一致性协议在这种情况下可能引入可观的开销。由于统计测量在渲染过程中更新得极为频繁，我们发现，基于原子操作的实现会使渲染器比下面这种实现慢 10–15%；后者避免了多个线程频繁修改同一内存位置所产生的开销。

这里的实现为每个运行中的线程设置独立的计数器，使计数器无需使用原子操作，也不会产生缓存一致性开销（因为每个线程只递增自己的计数器）。采用这种方法意味着，为了报告统计信息，必须将所有这些逐线程计数器合并为最终的汇总值；接下来我们将看到，只要稍加巧思，这一点是可以做到的。

为了了解其整体工作方式，我们将深入研究常规计数器的实现；其他类型的测量都与之类似。首先是 #raw("STAT_COUNTER") 宏，它的定义中打包了三样不同的内容。

```
<<Statistics Macros>>=
#define STAT_COUNTER(title, var)                                       \
    static thread_local int64_t var;                                   \
    static StatRegisterer STATS_REG##var([](StatsAccumulator &accum) { \
        accum.ReportCounter(title, var);                               \
        var = 0;                                                       \
    });
```

首先，也是最显而易见的一点，该宏定义了一个名为 #raw("var") 的 64 位整数变量，这个名称是传给该宏的第二个参数。变量定义带有 #raw("thread_local") 限定符，表示每个执行线程都应拥有该变量的独立副本。随后便可按需直接递增该变量，以报告结果。不过，有了这些逐线程实例后，我们还需要能够将各线程的值相加，并把所有单独的计数器汇总到程序的最终输出中。

为此，该宏接着定义一个类型为 #raw("StatRegisterer") 的静态变量，其名称由 #raw("var") 派生而来，并且（希望如此！）是唯一的。一个 lambda 函数被传给 #raw("StatRegisterer") 的构造函数，构造函数会保存它的副本。调用该 lambda 时，它会把当前线程的计数器值传给 #raw("ReportCounter()") 方法，然后重置计数器。显然，只需让每个线程都调用这个 lambda，再由 #raw("ReportCounter()") 将传入的值求和并报告即可。（我们将略过 #raw("StatsAccumulator") 类以及 #raw("ReportCounter()") 等方法的实现，因为它们并没有什么特别有趣之处。）

回顾 C++ 的相关知识可知，全局 #raw("static") 对象的构造函数会在程序开始执行时运行；因此，#raw("StatRegisterer") 类的每个 #raw("static") 实例都会在 #raw("main()") 开始运行之前执行其构造函数。这个未在此处给出的构造函数，会将传给它的 lambda 添加到一个 #raw("std::vector") 中；该容器保存了所有统计信息对应的全部此类 lambda。

渲染结束时，使用 #raw("ForEachThread()") 函数让每个线程遍历已注册的 lambda，并逐个调用它们。相应地，当这些调用完成后，#raw("StatsAccumulator") 就会拥有所有汇总值。随后可以调用 #raw("PrintStats()") 函数，打印 #raw("StatsAccumulator") 中累积的全部统计信息。

== 延伸阅读

#emph[Hacker’s Delight]（Warren 2006）妙趣横生且发人深省，深入探讨了位操作算法，本附录中的一些实用例程就采用了这类算法。Sean Anderson（2004）制作了一个网页，其中汇集了各种位操作技巧，包括 #raw("IsPowerOf2()") 和 #raw("RoundUpPow2()") 中使用的那些，网址为 graphics.stanford.edu/\~seander/bithacks.html。

由 #raw("pbrt") 的 #raw("Hash()") 和 #raw("HashBuffer()") 函数封装的 MurmurHash 哈希函数归功于 Appleby（2011）；#raw("MixBits()") 的实现则归功于 Stafford（2011），他通过搜索找到了实现中使用的各个常量值。

#raw("InvertBilinear()") 中实现的逆双线性插值函数归功于 Quilez（2010），而 #raw("SinXOverX()") 则要感谢 Hatch（2003）。

#raw("TwoSum()") 中实现的算法归功于 Møller（1965）和 Knuth（1969），而基于 FMA 的 #raw("TwoProd()") 由 Ogita 等人（2005）开发。#raw("CompensatedSum") 类所采用的方法归功于 Kahan（1965）。#raw("DifferenceOfProducts()") 所采用的方法也归功于 Kahan；Jeannerod 等人（2013）分析了它的误差。

Welford（1962）开发了 #raw("VarianceEstimator") 类所实现的算法。其 #raw("Merge()") 方法基于 Chan 等人（1979）开发的算法。

Atkinson 关于数值分析的著作（1993）讨论了矩阵求逆和求解线性系统的算法。有关区间算术的介绍，请参阅 Moore 的著作（1966）。

Farin 的著作（2001）是学习样条曲线的优秀入门读物。开花法由 Ramshaw（1987）提出；他的报告至今仍是一篇通俗易懂的入门材料。随后发表的一篇论文进一步揭示了它与极形式及相关工作之间的联系（Ramshaw 1989）。

PCG 随机数生成器由 O’Neill（2014）开发。介绍其实现的论文写得非常出色，并且广泛讨论了此前的各种伪随机数生成器，以及它们在通过严格质量测试时所面临的挑战（L’Ecuyer and Simard 2007）。

Radzivilovsky 等人（2012）的文章“UTF-8 Everywhere”是了解 Unicode 的优秀入门材料，同时也为采用 UTF-8 表示法提供了有力论据。#raw("pbrt") 遵循了他们提出的方法，以便与 Windows 基于 UTF-16 的 API 进行互操作。官方 Unicode 规范长达 1000 多页，这多少体现了表示多语言文本所涉及的复杂性（Unicode Consortium 2020）。

伽马校正在计算机图形学中有着悠久的历史。Poynton（2002a, 2002b）就颜色表示和伽马校正相关问题撰写了全面的 FAQ。sRGB 编码由国际电工委员会（1999）描述。关于伽马校正在渲染中的影响以及如何在渲染系统中正确处理它，可参见 Gritz 和 d'Eon（2008）的详细讨论。

McKenney 关于并行编程的书写得非常出色，全面涵盖了底层问题，并提供了许多在 CPU 上进行高性能并行编程的实用技术（2021）。Drepper 的论文（2007）是理解与缓存、缓存一致性以及主存访问相关的性能问题的有用资源，尤其是在多核系统中。

Boehm 的论文《线程无法作为库来实现》（2005）提出了一个引人注目（且令人不安）的观点：如果编译器没有明确知晓程序预期会进行多线程执行，多线程就无法被可靠地实现。Boehm 给出了许多示例，展示了 2005 年前后的编译器以及 C 和 C++ 等不具备线程感知能力的语言标准中相应的危险。幸运的是，C++11 和 C11 标准解决了他所指出的问题。

#raw("pbrt") 基于并行 #raw("for") 循环的多线程方法是一种被广泛使用的多线程编程技术；OpenMP 标准支持类似的构造（以及更多功能）（OpenMP Architecture Review Board 2013）。一种稍微更通用的多核并行模型是#emph[任务系统]（task systems），其中计算被分解为一组可以并发执行的独立任务。该模型通过 #raw("RunAsync()") 得到支持。Blumofe 等人（1996）描述了 Cilk 中的任务调度器，Blumofe 和 Leiserson（1999）描述了工作窃取算法，它是当前许多高性能任务系统的支柱。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Anderson, S. 2004. Bit twiddling hacks. graphics.stanford.edu/ seander/bithacks.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Appleby, A. 2011. MurmurHash3. https://sites.google.com/site/murmurhash/.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Atkinson, K. 1993. #emph[Elementary Numerical Analysis.] New York: John Wiley & Sons.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blumofe, R., and C. Leiserson. 1999. Scheduling multithreaded computations by work stealing. #emph[Journal of the ACM] #emph[46] (5), 720–48.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blumofe, R., C. Joerg, B. Kuszmaul, C. Leiserson, K. Randall, and Y. Zhou. 1996. Cilk: An efficient multithreaded runtime system. #emph[Journal of Parallel and Distributed Computing] #emph[37] (1), 55–69.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Boehm, H.-J. 2005. Threads cannot be implemented as a library. #emph[ACM SIGPLAN Notices] #emph[40] (6), 261–68.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chan, T. F., G. Golub, R. J. LeVeque. 1979. Updating formulae and a pairwise algorithm for computing sample variances. #emph[Technical Report STAN-CS-79-773], Department of Computer Science, Stanford University.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Drepper, U. 2007. What every programmer should know about memory. people.redhat.com/drepper/cpumemory.pdf.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Farin, G. 2001. #emph[Curves and Surfaces for CAGD: A Practical Guide] (5th ed.). San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gritz, L., and E. d’Eon. 2008. The importance of being linear. In H. Nguyen (ed.), #emph[GPU Gems 3], 529–42. Boston, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Guthe, S., and P. Heckbert 2005. Non-power-of-two Mipmap creation. #emph[NVIDIA Technical Report].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hatch, D. 2003. The right way to calculate stuff. http://www.plunk.org/ hatch/rightway.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[International Electrotechnical Commission (IEC). 1999. Multimedia systems and equipment—Colour measurement and management—Part 2-1: Colour management—Default RGB colour space—sRGB. IEC Standard 61966-2-1.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jeannerod, C.-P., N. Louvet, and J.-M. Muller. 2013. Further analysis of Kahan’s algorithm for the accurate computation of $2 × 2$ determinants. #emph[Mathematics of Computation] #emph[82] (284), 2245–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kahan, W. 1965. Further remarks on reducing truncation errors. #emph[Communications of the ACM] #emph[8] (1), 40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kainz, F., R. Bogart, and D. Hess. 2004. The OpenEXR File Format. In R. Fernando (ed.), #emph[GPU Gems], 425–44. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Knuth, D. E. 1969. #emph[The Art of Computer Programming: Seminumerical Algorithms]. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[L’Ecuyer, P., and R. Simard. 2007. TestU01: A C library for empirical testing of random number generators. #emph[ACM Transactions on Mathematical Software] #emph[33] (4), 22:1–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Møller, O. 1965. Quasi double precision in floating-point arithmetic. #emph[BIT Numerical Mathematics] #emph[5], 37–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[McKenney, P. E. 2021. #emph[Is Parallel Programming Hard, and, If So, What Can You Do About It?] https://mirrors.edge.kernel.org/pub/linux/kernel/people/paulmck/perfbook/perfbook.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Moore, R. E. 1966. #emph[Interval Analysis]. Englewood Cliffs, New Jersey: Prentice Hall.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[O’Neill, M. 2014. PCG: A family of simple fast space-efficient statistically good algorithms for random number generation. Unpublished manuscript. http://www.pcg-random.org/paper.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ogita, T., S. M. Rump, and S. Oishi. 2005. Accurate sum and dot product. #emph[SIAM Journal on Scientific Computing] #emph[26] (6), 1955–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[OpenMP Architecture Review Board. 2013. OpenMP Application Program Interface. http://www.openmp.org/mp-documents/OpenMP4.0.0.pdf.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Poynton, C. 2002a. Frequently-asked questions about color. www.poynton.com/ColorFAQ.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Poynton, C. 2002b. Frequently-asked questions about gamma. www.poynton.com/GammaFAQ.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Quilez, I. 2010. Inverse bilinear interpolation. https://www.iquilezles.org/www/articles/ibilinear/ibilinear.htm.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Radzivilovsky, P., Y. Galka, and S. Novgorodov. 2012. UTF-8 everywhere. http://utf8everywhere.org.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ramshaw, L. 1987. Blossoming: A connect-the-dots approach to splines. #emph[Digital Systems Research Center Technical Report].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ramshaw, R. 1989. Blossoms are polar forms. #emph[Computer Aided Geometric Design] #emph[6] (4), 323–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stafford, D. 2011. Better bit mixing—improving on MurmurHash3’s 64-bit finalizer. http://zimbry.blogspot.com/2011/09/better-bit-mixing-improving-on.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Unicode Consortium. 2020. The Unicode Standard: Version 13.0. https://www.unicode.org/versions/Unicode13.0.0/UnicodeStandard-13.0.pdf.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Warren, H. 2006. #emph[Hacker’s Delight]. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Welford, B. P. 1962. Note on a method for calculating corrected sums of squares and products. #emph[Technometrics] #emph[4] (3), 419–20.]]

#v(0.25em)

== 习题

+ 对于分辨率不是 2 的幂的图像，也可以使用图像金字塔和 MIP 映射——具体细节由 Guthe 和 Heckbert（2005）解释。实现这种方法可以节省大量内存：在最坏情况下，#raw("pbrt") 的 #raw("MIPMap") 实现所做的重采样会使内存需求增加四倍。（考虑一个 $513 × 513$ 纹理被重采样为 $1024 × 1024$ 的情况。）在 #raw("pbrt") 中实现这种方法，并比较在多个纹理密集场景中存储纹理数据所使用的内存量。

+ 改进 #raw("Image::GeneratePyramid()") 方法中用于初始化金字塔各层的滤波算法，用 Lanczos 滤波器代替盒式滤波器。修改之后，图 10.16 中的球体测试图像有何变化？在其他使用图像纹理的场景中你是否看到了差异？

+ 尝试 B.7 节中描述的统计系统的几种替代实现，以体会各种方法之间的性能权衡。你可以尝试使用原子操作来更新跨线程共享的单个计数器，或者尝试使用互斥锁来允许多个线程安全地更新共享计数器。测量与 #raw("pbrt") 当前实现相比的性能，并讨论对结果的可能解释。

+ 将统计系统（包括逐像素统计）泛化，使其在 GPU 渲染路径中也可用。你可能需要采用基于原子变量的方法，而不是 CPU 所使用的 #raw("thread_local") 方法。测量你的实现的性能，并与修改前的系统进行比较。性能是否受到显著影响？


