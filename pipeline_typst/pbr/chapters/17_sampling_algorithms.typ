// A Sampling Algorithms
#import "../cetz_figs.typ": *
= 附录 A 采样算法

第 2 章介绍了 #raw("pbrt") 中最广泛使用的采样与蒙特卡洛积分原理。然而，还有一些只是偶尔使用的采样技术——别名法、蓄水池采样和拒绝采样——未在那里介绍。本附录将逐一介绍这些技术，最后用两节内容进一步应用反演法，为多种有用的分布推导采样技术。

== A.1 别名法

如果需要从离散分布中生成大量样本，那么采用 #raw("SampleDiscrete()") 函数中实现的方法会造成浪费：每生成一个样本都需要进行 $O (n)$ 计算。可以先计算一次累积分布函数（CDF）表，再通过二分查找生成每个样本，从而将这种方法改进到 $O (log n)$ 时间；但还有一种效率更高的选择，每个样本只需 $O (1)$ 时间，这就是#emph[别名方法]。#footnote[注意，此处“alias（别名）”的用法与 8.1.3 节讨论的图像走样（aliasing）无关。]

要理解别名方法的工作原理，首先考虑从 $n$ 个等概率的离散结果中采样的任务。在这种情况下，计算 $floor(n xi)$ 会得到一个均匀分布在 0 到 $n - 1$ 之间的索引，随后即可选择相应的结果——不需要任何额外工作。如果各结果具有任意概率 $p_(i)$，别名方法同样可以采用类似的无搜索采样方法。

别名方法的基础是创建 $n$ 个箱，每个结果对应一个箱。采样时先均匀地选择一个箱，再利用每个箱中存储的两个值生成最终样本：如果采样到第 $i$ 个箱，那么 $q_(i)$ 给出了采样到第 $i$ 个结果的概率，否则就选择#emph[别名]；别名是某个唯一替代结果的索引。虽然这里不给出证明，但可以证明这种表示方式——第 $i$ 个箱与第 $i$ 个结果相关联，且每个箱至多只有一个别名——足以表示任意离散概率分布。

使用别名方法时，如果所有概率都相同，那么每个箱的概率 $q_(i)$ 都为 1，此时它退化为前面讨论的均匀概率示例。否则，对于概率 $p_(i)$ 大于平均概率的结果 $i$，结果 $i$ 将作为别名存储在一个或多个其他箱中。对于相关概率 $p_(i)$ 小于平均概率的结果 $i$，$q_(i)$ 将小于 1，而其别名会指向某个概率较高的结果。

作为一个具体示例，考虑概率 $p_(i) = {1 / 2 , 1 / 4 , 1 / 8 , 1 / 8}$。表 A.1 给出了相应的别名表。例如可以看到，第一个样本被选中的概率为 $1 / 2$：选择表中第一项的概率为 $1 / 4$，此时总是会选择第一个样本。否则，选择表中第二项和第三项的概率为 $1 / 4$，而对这两项中的每一项，都有 $1 / 2$ 的概率选择其别名，因此选择第一个样本的总概率额外增加了 $1 / 4$。其他概率也可以用类似方式验证。

#figure(
  [
#text(size: 8.5pt)[
#table(
  columns: (1fr, 1fr, 1fr,),
  align: (left + horizon,)*3,
  inset: 4pt,
  stroke: 0.4pt + luma(180),
  table.header([#strong[索引]], [#strong[$q_(i)$]], [#strong[别名索引]]),
  [1], [$1$], [不适用],
  [2], [$0.5$], [1],
  [3], [$0.5$], [1],
  [4], [$0.5$], [2],
)
]
  ],
  caption: [表 A.1：一个简单的别名表。该别名表可以从离散概率分布 ${1 / 2 , 1 / 4 , 1 / 8 , 1 / 8}$ 中生成样本。生成样本时，首先以均匀概率选择一项。给定一项 $i$，以概率 $q_(i)$ 选择其对应的样本，并以概率 $1 - q_(i)$ 选择与其别名索引对应的样本。],
  numbering: none,
  gap: 8pt,
)

理解别名表的一种方式是，将每个箱视为表示总概率质量函数的 $1 / n$。如果先将各结果分配到对应的箱中，那么大于 $1 / n$ 的结果的多余概率质量就必须分配给其他关联概率小于 $1 / n$ 的箱。图 A.1 说明了这一思想，它对应于表 A.1 中的示例。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf01.svg", width: 105.5pt)
  ],
  caption: [图 A.1：表 A.1 中别名表的图形表示。每个结果分配一个箱，并填入该结果的概率，直至达到 $1 / n$。超出的概率则分配给其他概率小于 $1 / n$、因而仍有多余空间的箱。],
  numbering: none,
  gap: 8pt,
)

#raw("AliasTable") 类实现了生成别名表以及从别名表中采样的算法。与其他采样代码一样，其实现位于 #raw("util/sampling.h") 和 #raw("util/sampling.cpp") 中。

```
<<AliasTable Definition>>=
class AliasTable {
  public:
    <<AliasTable Public Methods>>
  private:
    <<AliasTable Private Members>>
};
```

它的构造函数接受一个权重数组，这些权重不一定经过归一化，用来给出各可能结果的相对概率。

```
<<AliasTable Method Definitions>>=
AliasTable::AliasTable(pstd::span<const Float> weights, Allocator alloc)
    : bins(weights.size(), alloc) {
    <<Normalize weights to compute alias table PDF>>
    <<Create alias table work lists>>
    <<Process under and over work item together>>
    <<Handle remaining alias table work items>>
}
```

#raw("Bin") 结构表示别名表中的一个箱。它存储概率 $q$、对应结果的概率 $p$ 以及一个别名。

```
<<AliasTable Private Members>>=
struct Bin {
    Float q, p;
    int alias;
};
pstd::vector<Bin> bins;
```

我们发现，当结果数量很多，尤其是各权重的大小差异显著时，必须使用双精度来计算它们的总和，才能保证别名表初始化算法正确运行。因此，这里的 #raw("std::accumulate") 以双精度值 #raw("0.") 作为初始值，这进而使其所有计算都以双精度进行。得到权重总和后，即可计算归一化概率。

```
<<Normalize weights to compute alias table PDF>>=
Float sum = std::accumulate(weights.begin(), weights.end(), 0.);
for (size_t i = 0; i < weights.size(); ++i)
    bins[i].p = weights[i] / sum;
```

别名表初始化算法的第一阶段，是将结果划分为概率低于平均值的一组和概率高于平均值的一组。这里使用了两个 #raw("Outcome") 结构的 #raw("std::vector")。

```
<<Create alias table work lists>>=
struct Outcome {
    Float pHat;
    size_t index;
};
std::vector<Outcome> under, over;
for (size_t i = 0; i < bins.size(); ++i) {
    <<Add outcome i to an alias table work list>>
}
```

在这里以及初始化阶段的其余部分中，我们将各个概率乘以箱的数量 $n$，从而以 $hat(p)_(i) = p_(i) n$ 为单位进行计算。这样，平均的 $hat(p)$ 值就是 1，这在后续计算中会很方便。

```
<<Add outcome i to an alias table work list>>=
Float pHat = bins[i].p * bins.size();
if (pHat < 1)
    under.push_back(Outcome{pHat, i});
else
    over.push_back(Outcome{pHat, i});
```

初始化别名表时，从 #raw("under") 中取出一个结果，并从 #raw("over") 中取出另一个结果。利用这两个结果，可以初始化 #raw("bins") 中与来自 #raw("under") 的结果相对应的元素。该箱初始化完成后，来自 #raw("over") 的结果仍有一部分尚未反映在 #raw("bins") 中的多余概率。将其加入适当的工作列表，然后再次执行循环，直至 #raw("under") 和 #raw("over") 都为空。该算法的运行时间为 $O (n)$。

这种方法能否成功初始化别名表，以及它是否必然终止，并非一目了然。这里不做严格证明，但可以非正式地看到：开始时，除非所有结果具有相同的概率（此时初始化很简单），否则每个工作列表中都必须至少有一个元素。随后，每次循环都会初始化一个箱，并消耗 $hat(p) = 1$ 的概率质量。由于待初始化的箱少了一个，需要分配的概率也相应减少，剩余箱的平均概率保持不变。于是我们又回到了与初始条件相同的情形：除非所有剩余元素都等于平均值，否则列表中必然有一些元素高于平均值，另一些元素低于平均值。

```
<<Process under and over work item together>>=
while (!under.empty() && !over.empty()) {
    <<Remove items un and ov from the alias table work lists>>
    <<Initialize probability and alias for un>>
    <<Push excess probability on to work list>>
}
```

```
<<Remove items un and ov from the alias table work lists>>=
Outcome un = under.back(), ov = over.back();
under.pop_back();
over.pop_back();
```

#raw("un") 的概率 $hat(p)_(upright("un"))$ 必须小于 1。可以用 $hat(p)_(upright("un"))$ 初始化其所在箱的 #raw("q")，因为这等于该箱被选中时它应当被采样的概率。为了分配该箱剩余的概率质量，别名被设为 #raw("ov")。由于 $hat(p)_(upright("ov")) ≥ 1$，它显然有足够的概率填满该箱的剩余部分——我们只需要其中的 $1 - hat(p)_(upright("un"))$。

```
<<Initialize probability and alias for un>>=
bins[un.index].q = un.pHat;
bins[un.index].alias = ov.index;
```

在初始化 #raw("bins[un.index]") 时，我们已经消耗了经过缩放的概率质量中的 $hat(p) = 1$。剩余部分 #raw("un.pHat + ov.pHat -\n1") 是 #raw("ov.index") 尚未分配的概率；根据剩余量的多少，它会被加入适当的工作列表。

```
<<Push excess probability on to work list>>=
Float pExcess = un.pHat + ov.pHat - 1;
if (pExcess < 1)
    under.push_back(Outcome{pExcess, ov.index});
else
    over.push_back(Outcome{pExcess, ov.index});
```

由于浮点舍入误差，两个工作列表中可能有一个列表仍有剩余的工作项，而另一个列表为空。这些项的概率略小于或略大于一，在别名表中应赋予概率 $q = 1$。处理这一情况的代码片段 \<\<Handle remaining alias table work items\>\> 未包含在本书中。

给定一个已初始化的别名表，采样就很简单了。如前所述，以均匀概率选择一个条目，然后返回对应的样本或其别名。与 #raw("SampleDiscrete()") 函数一样，可以选择性地返回一个由原始随机样本派生出的新的均匀随机样本。

```
<<AliasTable Method Definitions>>+=
int AliasTable::Sample(Float u, Float *pmf, Float *uRemapped) const {
    <<Compute alias table offset and remapped random sample up>>
    if (up < bins[offset].q) {
        <<Return sample for alias table at offset>>
    } else {
        <<Return sample for alias table at alias[offset]>>
    }
}
```

所选条目的索引通过将随机样本乘以条目数得到。由于 #raw("u") 仅用于选择初始条目这一离散采样决策，因此可以从它派生出一个新的均匀随机样本。这里执行该计算，得到一个独立的均匀样本 #raw("up")，用于决定是否采样当前条目处的别名。

```
<<Compute alias table offset and remapped random sample up>>=
int offset = std::min<int>(u * bins.size(), bins.size() - 1);
Float up = std::min<Float>(u * bins.size() - offset, OneMinusEpsilon);
```

如果选择了初始条目，则各个返回值都很容易计算。

```
<<Return sample for alias table at offset>>=
if (pmf)
    *pmf = bins[offset].p;
if (uRemapped)
    *uRemapped = std::min<Float>(up / bins[offset].q, OneMinusEpsilon);
return offset;
```

否则返回别名的相应值。

```
<<Return sample for alias table at alias[offset]>>=
int alias = bins[offset].alias;
if (pmf)
    *pmf = bins[alias].p;
if (uRemapped)
    *uRemapped =
        std::min<Float>((up - bins[offset].q) /
                        (1 - bins[offset].q), OneMinusEpsilon);
return alias;
```

除采样之外，能够查询表的大小以及某个给定结果的概率也很有用。这两个操作都很容易提供。

```
<<AliasTable Public Methods>>=
size_t size() const { return bins.size(); }
Float PMF(int index) const { return bins[index].p; }
```

== A.2 蓄水池采样

要执行采样操作，#raw("SampleDiscrete()") 和别名表都需要在内存中存储被采样的结果数量以及所有结果的概率。这通常不成问题，但当我们想从大量事件中抽取样本，或每个事件需要占用大量内存时，能够不一次性存储所有样本而生成样本就很有用了。

一类基于 #emph[蓄水池采样]（reservoir sampling）技术的算法使之成为可能：它逐个接收候选样本流，并以随机方式只保留其中一个，同时确保被保留的样本来自迄今为止已见样本所定义的分布。蓄水池采样算法可追溯到计算机磁带驱动器的早期年代，那时数据只能顺序访问，且数据量往往超出主存的容量。蓄水池采样使得只需读取磁带一次就能从存储在磁带上的数据中抽取随机样本。

基本的蓄水池采样算法很容易表述。每个候选样本以等于一除以已考虑候选样本数的概率被存入蓄水池：

#align(center)[$ mat(delim: #none, align: #left, , upright("reservoir") ← ∅ , n ← 0; , "while" upright("sample") ← "GetSample" () :; , n ← n + 1; , "若" xi < 1 / n; , upright("reservoir") ← upright("sample")) $]

该算法的正确性可以用归纳法证明。对于基础情形，显然如果只有一个样本，它会被存入蓄水池，此时蓄水池已成功地以适当的概率从样本分布中抽取了一个样本。

现在考虑已考虑了 $n$ 个样本的情形，并假设蓄水池中存储的样本是以概率 $1 / n$ 被保留的。当考虑一个新样本时，它将以概率 $1 / (n + 1)$ 被保留，这显然是它的正确概率。已有样本以概率 $n / (n + 1)$ 被保留；保留已有样本的概率与其被存入蓄水池的概率的乘积同样给出正确的概率 $1 / (n + 1)$。

#emph[加权蓄水池采样]算法对基本算法进行了推广，使每个样本可以关联一个非负权重。样本被保留的概率由其权重与迄今为止所有已见候选样本权重之和的比值给出。#raw("WeightedReservoirSampler") 类实现了这一算法。它以待采样对象的类型 #raw("T") 为模板参数。

```
<<WeightedReservoirSampler Definition>>=
template <typename T>
class WeightedReservoirSampler {
  public:
    <<WeightedReservoirSampler Public Methods>>
  private:
    <<WeightedReservoirSampler Private Members>>
};
```

#raw("WeightedReservoirSampler") 存储一个 #raw("RNG") 对象，该对象提供用于决定是否将每个样本加入蓄水池的随机数。相应地，构造函数接受一个种子值，并传递给 #raw("RNG")。

```
<<WeightedReservoirSampler Public Methods>>=
WeightedReservoirSampler() = default;
WeightedReservoirSampler(uint64_t rngSeed) : rng(rngSeed) {}
```

```
<<WeightedReservoirSampler Private Members>>=
RNG rng;
```

如果分配了一个 #raw("WeightedReservoirSampler") 数组，则会运行默认构造函数。在这种情况下，各个采样器中的 #raw("RNG") 可以通过 #raw("Seed()") 方法来设置种子。

```
<<WeightedReservoirSampler Public Methods>>+=
void Seed(uint64_t seed) { rng.SetSequence(seed); }
```

#raw("Add()") 方法接受单个样本和一个非负权重值，并更新蓄水池，使得存储的样本来自期望的分布。

```
<<WeightedReservoirSampler Public Methods>>+=
void Add(const T &sample, Float weight) {
    weightSum += weight;
    <<Randomly add sample to reservoir>>
}
```

```
<<WeightedReservoirSampler Private Members>>+=
Float weightSum = 0;
```

给定 #raw("weightSum")，将候选样本存入蓄水池的概率 #raw("p") 很容易求得。

```
<<Randomly add sample to reservoir>>=
Float p = weight / weightSum;
if (rng.Uniform<Float>() < p) {
    reservoir = sample;
    reservoirWeight = weight;
}
```

蓄水池中存储样本的权重保存在 #raw("reservoirWeight") 中；计算被保留样本的概率质量函数（PMF）的值时需要用到它。

```
<<WeightedReservoirSampler Private Members>>+=
Float reservoirWeight = 0;
T reservoir;
```

第二个 #raw("Add()") 方法接受一个返回样本的回调函数。只有当样本要被存入蓄水池时才会调用该函数。这一变体在样本的权重可以独立于其值计算、而其值计算代价相对较高的情形下很有用。包含其实现的代码片段 \<\<Process weighted reservoir sample via callback\>\> 在其他方面与第一个 #raw("Add()") 方法结构相同，故此处不再列出。

```
<<WeightedReservoirSampler Public Methods>>+=
template <typename F>
void Add(F func, Float weight) {
    <<Process weighted reservoir sample via callback>>
}
```

若干方法提供了对样本以及它被存入蓄水池的概率的访问。

```
<<WeightedReservoirSampler Public Methods>>+=
int HasSample() const { return weightSum > 0; }
const T &GetSample() const { return reservoir; }
Float SampleProbability() const { return reservoirWeight / weightSum; }
Float WeightSum() const { return weightSum; }
```

有时需要重置一个 #raw("WeightedReservoirSampler") 并用新的样本流从头开始；#raw("Reset()") 方法负责这一任务。

```
<<WeightedReservoirSampler Public Methods>>+=
void Reset() { reservoirWeight = weightSum = 0; }
```

值得注意的是，可以将两个蓄水池合并为一个，使得存储的样本被保留的概率，与单个蓄水池考虑了两者所见全部样本时的概率相同。合并两个蓄水池的做法是：以第二个蓄水池的样本权重之和除以两个蓄水池样本权重之和的概率，随机选取第二个蓄水池存储的样本，而这正是 #raw("Add()") 方法所做的事情。

```
<<WeightedReservoirSampler Public Methods>>+=
void Merge(const WeightedReservoirSampler &wrs) {
    if (wrs.HasSample())
        Add(wrs.reservoir, wrs.weightSum);
}
```

== A.3 拒绝法

许多函数无法通过积分来归一化以求得其 PDF。即使给定了 PDF，通常也无法通过求逆相应的 CDF 来用反演法生成样本。在这些情况下，#emph[拒绝法]（rejection method）会很有用：它是一种无需执行上述任一步骤、即可按照某函数的分布生成样本的技术。假设我们想从某个函数 $f (x)$ 抽取样本，并且存在某个 PDF $p (x)$ 满足对于常数 $c$ 有 $f (x) < c p (x)$，再假设我们确实知道如何从 $p$ 采样。拒绝法如下：

#align(center)[$ mat(delim: #none, align: #left, , "loop" "forever" :; , "sample" X ∼ p; , "若" xi < f (X) / (c p (X)) "则"; , "return" X) $]

该过程反复选取一对随机变量 $(X , xi)$。如果点 $(X , xi c p (X))$ 位于 $f (X)$ 之下，则接受样本 $X$；否则拒绝它并选取新的样本对。这一思想如图 A.2 所示；它适用于任意维数。显然，该方案的效率取决于 $c p (x)$ 对 $f (x)$ 的包络紧密程度。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf02.svg", width: 175.6pt)
  ],
  caption: [图 A.2：拒绝采样即使当 $f$ 的 PDF 未知或其 CDF 无法求逆时，也能按照函数 $f (x)$ 的分布生成样本。若已知某个分布 $p (x)$ 和一个标量常数 $c$ 满足 $f (x) < c p (x)$，则可以从 $p (x)$ 中抽取样本，并以随机接受的方式使被接受的样本服从 $f$ 的分布。$c p (x)$ 与 $f (x)$ 拟合得越接近，该过程的效率就越高。],
  numbering: none,
  gap: 8pt,
)

例如，假设我们想在单位圆盘内选取一个均匀分布的点。使用拒绝法，我们只需在外接正方形内随机选取一个 $(x , y)$ 位置，若它落在圆盘内则返回该点。这一过程如图 A.3 所示。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf03.svg", width: 87.4pt)
  ],
  caption: [图 A.3：对圆盘进行拒绝采样。在单位圆盘内寻找均匀点的一种方法是在单位正方形内采样均匀随机点，并拒绝所有位于圆盘之外的点（红点）。剩余的点将均匀分布在圆盘内。],
  numbering: none,
  gap: 8pt,
)

函数 #raw("RejectionSampleDisk()") 实现了这一算法。类似的方法也适用于在任何复杂形状内部生成均匀分布的样本，只要该形状具有内外判定测试即可。

```
<<Sampling Function Definitions>>+=
Point2f RejectionSampleDisk(RNG &rng) {
    Point2f p;
    do {
        p.x = 1 - 2 * rng.Uniform<Float>();
        p.y = 1 - 2 * rng.Uniform<Float>();
    } while (Sqr(p.x) + Sqr(p.y) > 1);
    return p;
}
```

一般而言，拒绝采样的效率取决于预期被拒绝的样本比例。对于 #raw("RejectionSampleDisk()")，这很容易计算：即圆盘面积除以正方形面积，为 $frac(pi, 4) ≈ 78.5%$。然而，若将该方法用于一般 $n$ 维情形下的超球体采样，$n$ 维超球体的体积会随 $n$ 的增大而趋于 0，因此该方法会变得越来越低效。

#raw("pbrt") 目前实现的蒙特卡洛算法中并未使用拒绝采样。我们通常更倾向于寻找与目标函数相似且可直接采样的分布，以便 $[0 , 1)^(n)$ 中分布良好的样本点能够映射为同样分布良好的样本点。尽管如此，拒绝采样仍是一项值得了解的重要技术，尤其是在调试蒙特卡洛实现时。例如，若怀疑使用求逆法从某分布抽取样本的代码中存在缺陷，可以用基于拒绝法的直接实现替换它，然后检验蒙特卡洛估计量是否收敛到相同的值。当然，在这种情况下需要抽取大量样本，以免估计量的方差掩盖错误。

== A.4 一维函数的采样

在 #raw("pbrt") 的整个实现过程中，我们发现从各种各样的函数中抽取样本非常有用。因此，本节将给出更多一维采样函数的实现，以补充 2.3.2 节中的那些函数。它们全部基于求逆法，且大多数都引入了实用的采样技巧，这些技巧在推导新的采样算法时很有帮助。

=== A.4.1 采样帐篷函数

#raw("SampleTent()") 使用 #raw("SampleLinear()") 来采样半径为 $r$ 的“帐篷”函数，

#align(center)[$ f (x) = cases(r - abs(x) & abs(x) < r, 0 & "否则" .) $]

该采样算法首先使用传入的均匀样本 #raw("u") 和 #raw("SampleDiscrete()") 函数来选择采样大于零还是小于零的值，两种可能的概率相等。注意这里利用了 #raw("SampleDiscrete()") 返回新的均匀随机样本的能力，从而覆盖了 #raw("u") 的原始值。随后对两个线性函数之一进行采样，并对结果进行缩放，使得采样的区间为 $[-r , r]$。

该函数中有一点值得注意：各分支和表达式都经过精心设计，使得 #raw("u==0") 映射到 #raw("-r")，并且随着 #raw("u") 的增大，采样值单调递增，直到 #raw("u==1") 映射到 #raw("r")，中间没有任何跳变或反转。这一性质有助于保持样本点的良好分布（例如，当样本点具有低差异特性时）。

```
<<Sampling Inline Functions>>+=
Float SampleTent(Float u, Float r) {
    if (SampleDiscrete({0.5f, 0.5f}, u, nullptr, &u) == 0)
        return -r + r * SampleLinear(u, 0, 1);
    else
        return r * SampleLinear(u, 1, 0);
}
```

帐篷函数很容易归一化以求得其 PDF。

```
<<Sampling Inline Functions>>+=
Float TentPDF(Float x, Float r) {
    if (std::abs(x) >= r)
        return 0;
    return 1 / r - std::abs(x) / Sqr(r);
}
```

求逆函数基于 #raw("InvertLinearSample()")。

```
<<Sampling Inline Functions>>+=
inline Float InvertTentSample(Float x, Float r) {
    if (x <= 0)
        return (1 - InvertLinearSample(-x / r, 1, 0)) / 2;
    else
        return 0.5f + InvertLinearSample(x / r, 1, 0) / 2;
}
```

=== A.4.2 采样指数分布

在渲染包含参与介质的图像时，对透射率函数的采样常常需要从分布 $p (x) ∝ upright(e)^(- a x)$ 中抽取样本。与之前一样，第一步是找到一个常数 $c$ 对该分布进行归一化，使其积分等于一。这里我们暂时假设希望生成的样本覆盖的取值范围 $x$ 为 $[0 , ∞)$ 而非 $[0 , 1]$，于是

#align(center)[$ c integral_(0)^(∞) upright(e)^(- a x) upright(d) x = - frac(c, a) upright(e)^(- a x) |_(0)^(∞) = frac(c, a) = 1 . $]

因此，$c = a$，我们的 PDF 为 $p (x) = a upright(e)^(- a x)$。

```
<<Sampling Inline Functions>>+=
Float ExponentialPDF(Float x, Float a) {
    return a * std::exp(-a * x);
}
```

我们可以积分求出 $P (x)$：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ P (x) = integral_(0)^(x) a upright(e)^(- a x') upright(d) x' = 1 - upright(e)^(- a x) , $, text(size: 8.5pt)[( A.17 )])

由此得到一个易于求逆的函数：

#align(center)[$ P^(-1) (x) = - frac(ln (1 - x), a) . $]

因此，我们可以使用下式抽取样本：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ X = - frac(ln (1 - xi), a) . $, text(size: 8.5pt)[( A.17 )])

```
<<Sampling Inline Functions>>+=
Float SampleExponential(Float u, Float a) {
    return -std::log(1 - u) / a;
}
```

人们可能想把对数项从 $ln (1 - xi)$ 简化为 $ln xi$，理由是既然 $xi ∈ [0 , 1)$，二者实际上等价，从而可以省去一次减法。这种想法的问题在于 $xi$ 可以取值 0，但永远不会取值 1。经过简化后，我们可能会尝试对 0 取对数，而这是未定义的；第一种写法则避免了这一危险。#footnote[这是本书前两版的作者未曾注意到的一个微妙之处。] 虽然 $xi$ 取值为 0 看似极不可能，但它是可能的，尤其是在浮点运算而非实数的世界中。基于根式反演函数（8.6.1 节）的样本生成算法特别容易生成 0 值。

与之前一样，逆采样函数可通过计算 $P (x)$ 得到。

```
<<Sampling Inline Functions>>+=
Float InvertExponentialSample(Float x, Float a) {
    return 1 - std::exp(-a * x);
}
```

=== A.4.3 采样高斯函数

高斯函数由其中心 $mu$ 和标准差 $sigma$ 参数化：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ g (x) = frac(1, sqrt(2 pi sigma^(2))) upright(e)^(- frac((x - mu)^(2), 2 sigma^(2))) . $, text(size: 8.5pt)[( A.17 )])

它所定义的概率分布称为#emph[正态分布]。高斯函数已经是归一化的，因此 PDF 可直接写出。

```
<<Sampling Inline Functions>>+=
Float NormalPDF(Float x, Float mu = 0, Float sigma = 1) {
    return Gaussian(x, mu, sigma);
}
```

然而，高斯函数的 CDF 无法用初等函数表示。它是

#align(center)[$ P (x) = frac(1, 2) (1 + e r f (frac(x - mu, sigma sqrt(italic(2))))) , $]

其中 $e r f italic((x))$ 为误差函数。若令 $xi = P (x)$ 并求解，可得：

#align(center)[$ x = mu + sqrt(2) sigma e r f^(-italic(1)) italic((italic(2) xi - italic(1))) italic(.) $]

逆误差函数 $e r f^(-italic(1))$ 可以用多项式很好地近似，进而得到一种采样技术。

```
<<Sampling Inline Functions>>+=
Float SampleNormal(Float u, Float mu = 0, Float sigma = 1) {
    return mu + Sqrt2 * sigma * ErfInv(2 * u - 1);
}
```

#raw("InvertNormalSample()")（此处未列出）用于计算 $P (x)$。

#emph[Box-Muller 变换]是正态分布的另一种采样技术；它接收一对随机样本并返回一对正态分布的样本。它利用了如下事实：若将两个正态分布的变量视为一个 2D 点并变换到 2D 极坐标 $(r , theta)$，则 $r^(2) = - 2 ln xi_(1)$ 且 $theta = 2 pi xi_(2)$。

```
<<Sampling Inline Functions>>+=
Point2f SampleTwoNormal(Point2f u, Float mu = 0, Float sigma = 1) {
    Float r2 = -2 * std::log(1 - u[0]);
    return {mu + sigma * std::sqrt(r2 * std::cos(2 * Pi * u[1])),
            mu + sigma * std::sqrt(r2 * std::sin(2 * Pi * u[1]))};
}
```

=== A.4.4 采样 Logistic 函数

#emph[逻辑斯蒂函数]的形状与高斯函数相似，但可以直接采样。因此，当需要与高斯函数类似的分布而又不需要精确的高斯分布时，它很有用。（例如，#raw("pbrt") 的毛发散射模型实现中就使用了它。）以原点为中心的逻辑斯蒂函数为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f (x) = frac(upright(e)^(- abs(x) / s), s (1 + upright(e)^(- abs(x) / s))^(2)) , $, text(size: 8.5pt)[( A.17 )])

其中，$s$ 是控制其下降速率的参数，作用类似于高斯函数中的 $sigma$。图 A.4 给出了逻辑斯蒂函数和高斯函数的曲线，其中参数值的选取使两条曲线具有相近的形状。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf04.svg", width: 224.5pt)
  ],
  caption: [图 A.4：逻辑斯蒂函数（方程 (A.17)，参数为 $s = 0.603$）和高斯函数（方程 (A.17)，参数为 $sigma = 1$）的曲线图。（$s$ 通过最小二乘拟合求得，以最小化图示定义域内的误差。）],
  numbering: none,
  gap: 8pt,
)

逻辑斯蒂函数按其定义已经归一化，因此可以直接得到 PDF 求值函数。

```
<<Sampling Inline Functions>>+=
Float LogisticPDF(Float x, Float s) {
    x = std::abs(x);
    return std::exp(-x / s) / (s * Sqr(1 + std::exp(-x / s)));
}
```

它的 CDF，

#align(center)[$ P (x) = frac(1, 1 + upright(e)^(-x / s)) , $]

很容易求得，并且可以对其求逆以推导采样例程。结果在 #raw("SampleLogistic()") 中实现。

```
<<Sampling Inline Functions>>+=
Float SampleLogistic(Float u, Float s) {
    return -s * std::log(1 / u - 1);
}
```

与一维采样中通常的做法一样，采样反演法通过计算 CDF 来实现。

```
<<Sampling Inline Functions>>+=
Float InvertLogisticSample(Float x, Float s) {
    return 1 / (1 + std::exp(-x / s));
}
```

=== A.4.5 区间上的函数采样

有时需要在指定区间 $[a , b]$ 上按照函数的分布进行采样。如果能够计算该函数的 CDF，那么这件事其实很容易做到。这里将以逻辑斯蒂函数为例，不过其底层技术适用于更一般的情况。

首先考虑求函数限制在区间 $p_([a , b]) (x)$ 上后的 PDF：我们需要对它重新归一化。为此，需要能够对 $p (x)$ 积分，也就是求它的 CDF：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, p_([a , b]) (x), = frac(p (x), integral_(a)^(b) p (x) upright(d) x); , = frac(p (x), P (b) - P (a)) .) $, text(size: 8.5pt)[( A.17 )])

用于计算 PDF 的函数可以直接写出。这里，我们将对 #raw("InvertLogisticSample()") 的调用封装在一个简单的 lambda 表达式中，以便更清楚地体现它与方程 (A.17) 的关系。

```
<<Sampling Inline Functions>>+=
Float TrimmedLogisticPDF(Float x, Float s, Float a, Float b) {
    if (x < a || x > b) return 0;
    auto P = [&](Float x) { return InvertLogisticSample(x, s); };
    return Logistic(x, s) / (P(b) - P(a));
}
```

接下来考虑使用反演法进行采样。根据 $p_([a , b]) (x)$ 的定义可知，与 $p_([a , b]) (x)$ 对应的 CDF 为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ P_([a , b]) (x) = integral_(a)^(x) p_([a , b]) (x') upright(d) x' = frac(P (x) - P (a), P (b) - P (a)) . $, text(size: 8.5pt)[( A.17 )])

令 $xi = P_([a , b]) (X)$，并解出 $X$，得到

#align(center)[$ X = P^(-1) (xi (P (b) - P (a)) + P (a)) . $]

因此，如果先用 $xi$ 在 $P (a)$ 和 $P (b)$ 之间进行线性插值，计算出一个新的 $xi$ 值（这里略微滥用了记号，该值并不在 0 和 1 之间），然后应用原来的采样算法，就会从区间 $[a , b]$ 上的分布中生成一个样本。

```
<<Sampling Inline Functions>>+=
Float SampleTrimmedLogistic(Float u, Float s, Float a, Float b) {
    auto P = [&](Float x) { return InvertLogisticSample(x, s); };
    u = Lerp(u, P(a), P(b));
    Float x = SampleLogistic(u, s);
    return Clamp(x, a, b);
}
```

反演例程可以直接由方程 (A.17) 得到。

```
<<Sampling Inline Functions>>+=
Float InvertTrimmedLogisticSample(Float x, Float s, Float a, Float b) {
    auto P = [&](Float x) { return InvertLogisticSample(x, s); };
    return (P(x) - P(a)) / (P(b) - P(a));
}
```

=== A.4.6 不可求逆的 CDF 的采样

无法对正态分布的 CDF 求逆来推导采样技术，因此那里使用了逆 CDF 的多项式近似。在这类情况下，另一种选择是使用数值求根技术。下面以 #emph[smoothstep] 函数为例演示这种方法。

#emph[smoothstep] 函数基于三次多项式定义了一条 S 形曲线，该曲线从点 $a$ 开始由 0 变化到 1，并在点 $b$ 结束。当取值为 $x < a$ 时它为 0，当取值为 $x > b$ 时它为 1。在其他情况下，它定义为

#align(center)[$ f (x) = 3 t^(2) - 2 t^(3) , $]

其中 $t = (x - a) / (b - a)$。在 #raw("pbrt") 中，smoothstep 函数用于定义聚光灯边缘的衰减。

我们考虑在范围 $[a , b]$ 内对该函数进行采样的任务。首先，很容易证明其 PDF 为

#align(center)[$ p (x) = frac(2 f (x), b - a) . $]

```
<<Sampling Inline Functions>>+=
Float SmoothStepPDF(Float x, Float a, Float b) {
    if (x < a || x > b) return 0;
    return (2 / (b - a)) * SmoothStep(x, a, b);
}
```

对该 PDF 积分也很容易；所得 CDF 为

#align(center)[$ P (x) = frac(2 t^(3) - t^(4), b - a) . $]

对 $f$ 进行采样的难点显而易见：这需要求解一个四次多项式。

采样任务可以表述为求零点问题：为了应用反演法，我们需要解方程 $xi = P (X)$，求出 $X$。这等价于寻找使 $P (X) - xi = 0$ 成立的 $X$ 值。下面的 #raw("SampleSmoothStep()") 函数使用第 B.2.10 节定义的牛顿-二分求解器来完成这一任务。该函数接受一个回调，用于返回给定位置处的函数值及其导数；根据目前推导出的方程，这些值很容易计算。

```
<<Sampling Inline Functions>>+=
Float SampleSmoothStep(Float u, Float a, Float b) {
    auto cdfMinusU = [=](Float x) -> std::pair<Float, Float> {
        Float t = (x - a) / (b - a);
        Float P = 2 * Pow<3>(t) - Pow<4>(t);
        Float PDeriv = SmoothStepPDF(x, a, b);
        return {P - u, PDeriv};
    };
    return NewtonBisection(a, b, cdfMinusU);
}
```

采样反演可以采用与前面方程 (A.17) 中对区间上的逻辑斯蒂函数所采用的相同方法来完成。

```
<<Sampling Inline Functions>>+=
Float InvertSmoothStepSample(Float x, Float a, Float b) {
    Float t = (x - a) / (b - a);
    auto P = [&](Float x) { return 2 * Pow<3>(t) - Pow<4>(t); };
    return (P(x) - P(a)) / (P(b) - P(a));
}
```

=== A.4.7 分段常值一维函数的采样

反演法同样可以应用于表格化函数；本节将考虑定义在 $[0 , 1]$ 上的分段常值函数。这里描述的算法将为采样分段常值二维函数奠定基础，后者用于 #raw("pbrt") 的多个部分，以从图像所定义的分布中进行采样。

假设将这个一维函数的定义域划分为 $n$ 个大小均为 $upright(Delta) = 1 / n$ 的等长区间。这些区域以点 $x_(i) = i upright(Delta)$ 为起点和终点，其中 $i$ 的取值范围为 0 到 $n$，包含两端。在每个区域内，函数值 $f (x)$ 为常数（图 A.5(a)）。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf05.svg", width: 324.8pt)
  ],
  caption: [图 A.5：(a) 分段常值一维函数的概率密度函数；(b) 由该 PDF 定义的累积分布函数。],
  numbering: none,
  gap: 8pt,
)

于是，$f (x)$ 的值为

#align(center)[$ f (x) = cases(v_(0) & x_(0) ≤ x < x_(1), v_(1) & x_(1) ≤ x < x_(2), ⋮) . $]

函数本身不一定处处非负，但其 PDF 必须非负。因此，取函数的绝对值来定义其 PDF。积分 $integral abs(f (x)) upright(d) x$ 为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ c = integral_(0)^(1) abs(f (x)) upright(d) x = sum_(i = 0)^(n - 1) abs(v_(i)) upright(Delta) = sum_(i = 0)^(n - 1) frac(abs(v_(i)), n) , $, text(size: 8.5pt)[( A.17 )])

因此，很容易将 $f (x)$ 的 PDF $p (x)$ 构造为 $abs(f (x)) / c$。直接应用相关公式可知，CDF $P (x)$ 是一个分段线性函数，它在各点 $x_(i)$ 处定义为

#align(center)[$ mat(delim: #none, align: #left, P (x_(0)), = 0; P (x_(1)), = integral_(x_(0))^(x_(1)) p (x) upright(d) x = frac(abs(v_(0)), c n) = P (x_(0)) + frac(abs(v_(0)), c n); P (x_(2)), = integral_(x_(0))^(x_(2)) p (x) upright(d) x = integral_(x_(0))^(x_(1)) p (x) upright(d) x + integral_(x_(1))^(x_(2)) p (x) upright(d) x = P (x_(1)) + frac(abs(v_(1)), c n); P (x_(i)), = P (x_(i - 1)) + frac(abs(v_(i - 1)), c n) .) $]

在两个点 $x_(i)$ 和 $x_(i + 1)$ 之间，CDF 以斜率 $abs(v_(i)) / c$ 线性递增。

回顾一下，为了对 $f (x)$ 进行采样，我们需要对 CDF 求逆，从而找到满足以下条件的值 $x$：

#align(center)[$ xi = integral_(0)^(x) p (x') upright(d) x' = P (x) . $]

由于 CDF 单调递增，$x$ 的值必定位于满足 $P (x_(i)) ≤ xi < P (x_(i + 1))$ 的 $x_(i)$ 与 $x_(i + 1)$ 之间。给定一个由 CDF 值组成的数组，可以通过二分查找高效地找到这对 $P (x_(i))$ 值。

#raw("PiecewiseConstant1D") 类将这些思想结合起来，为这一类函数提供了高效的采样和 PDF 计算方法。

```
<<PiecewiseConstant1D Definition>>=
class PiecewiseConstant1D {
  public:
    <<PiecewiseConstant1D Public Methods>>
    <<PiecewiseConstant1D Public Members>>
};
```

#raw("PiecewiseConstant1D") 构造函数接受在范围 $[mono("min") , mono("max")]$ 上定义的分段常数函数 #raw("f") 的 #raw("n") 个值。（将其推广到非 $[0 , 1]$ 区间时，只需把返回的样本重新映射到指定范围，并根据区间长度重新归一化 PDF。）

```
<<PiecewiseConstant1D Public Methods>>=
PiecewiseConstant1D(pstd::span<const Float> f, Float min, Float max,
                    Allocator alloc = {})
    : func(f.begin(), f.end(), alloc), cdf(f.size() + 1, alloc),
      min(min), max(max) {
    <<Take absolute value of func>>
    <<Compute integral of step function at
x Subscript i








>>
    <<Transform step function integral into CDF>>
}
```

构造函数会自行复制函数值，并计算该函数的 CDF。注意，构造函数为 #raw("cdf") 数组分配了 #raw("n+1") 个 #raw("Float")，因为如果 $f (x)$ 有 $n$ 个阶梯值，那么定义 CDF 需要 $n + 1$ 个值 $P (x_(i))$。存储最终的 CDF 值 1 是冗余的，但这样可以简化后面的采样代码。

```
<<PiecewiseConstant1D Public Members>>=
pstd::vector<Float> func, cdf;
Float min, max;
```

由于指定的函数可能为负，这里首先取其绝对值。（在 #raw("PiecewiseConstant1D") 的实现中，后续不再需要原始函数。）

```
<<Take absolute value of func>>=
for (Float &f : func) f = std::abs(f);
```

接下来，使用公式 (A.17) 计算 $abs(f (x))$ 在每个点 $x_(i)$ 处的积分，结果暂时存储在 #raw("cdf") 数组中。

```
<<Compute integral of step function at x Subscript i >>=
cdf[0] = 0;
size_t n = f.size();
for (size_t i = 1; i < n + 1; ++i)
    cdf[i] = cdf[i - 1] + func[i - 1] * (max - min) / n;
```

将积分值存储在 #raw("cdf[n]") 中后，可以把该值复制到 #raw("funcInt")，并用所有条目除以该值来归一化 CDF。函数值全为零的情况通过定义一个线性 CDF 来处理，这会得到均匀采样。由于在对分段常数的二维函数进行采样时会用到这个类，因此这种情况比人们预想的更常见；当它用于图像时，值为零的扫描线会在这里产生值为零的函数。

```
<<Transform step function integral into CDF>>=
funcInt = cdf[n];
if (funcInt == 0)
    for (size_t i = 1; i < n + 1; ++i)
        cdf[i] = Float(i) / Float(n);
else
    for (size_t i = 1; i < n + 1; ++i)
        cdf[i] /= funcInt;
```

```
<<PiecewiseConstant1D Public Members>>+=
Float funcInt = 0;
```

函数绝对值的积分可通过一个方法获得，而 #raw("size()") 方法返回表格化值的数量。

```
<<PiecewiseConstant1D Public Methods>>+=
Float Integral() const { return funcInt; }
size_t size() const { return func.size(); }
```

#raw("PiecewiseConstant1D::Sample()") 方法使用给定的随机样本 #raw("u") 从其分布中进行采样。它返回相应的值 $x$ 以及 PDF 的值 $p (x)$。如果可选参数 #raw("offset") 不为 #raw("nullptr")，它还会返回函数值数组中的偏移量，即 CDF 小于或等于 #raw("u") 的最大索引。（换言之，即 #raw("cdf[*offset] <= u < cdf[*offset+1]")。）

```
<<PiecewiseConstant1D Public Methods>>+=
Float Sample(Float u, Float *pdf = nullptr, int *offset = nullptr) const {
    <<Find surrounding CDF segments and offset>>
    <<Compute offset along CDF segment>>
    <<Compute PDF for sampled offset>>
    <<Return
x






 corresponding to sample>>
}
```

将 #raw("u") 映射到满足上述条件的区间，是通过 #raw("FindInterval()") 中实现的高效二分查找完成的。

```
<<Find surrounding CDF segments and offset>>=
int o = FindInterval((int)cdf.size(),
                     [&](int index) { return cdf[index] <= u; });
if (offset)
    *offset = o;
```

给定一对跨越 #raw("u") 的 CDF 值后，就可以计算 $x$。首先，确定 #raw("u") 在 #raw("cdf[o]") 与 #raw("cdf[o+1]") 之间所处的位置。我们用 #raw("du") 表示这个值，其中当 #raw("u ==\ncdf[o]") 时，#raw("du") 为 0；当 #raw("u == cdf[o+1]") 时，它增大到 1。由于 CDF 是分段线性的，样本值 $x$ 在 $x_(i)$ 与 $x_(i + 1)$ 之间具有相同的偏移比例（图 A.5(b)）。

```
<<Compute offset along CDF segment>>=
Float du = u - cdf[o];
if (cdf[o + 1] - cdf[o] > 0)
    du /= cdf[o + 1] - cdf[o];
```

这个样本 $p (x)$ 的 PDF 很容易计算，因为我们已经得到了函数在 #raw("funcInt") 中的积分。（注意，计算 CDF 数组中的偏移量 #raw("o") 时采用了这样一种方式：#raw("func[o]") 给出了样本所在 CDF 区间内的函数值。）

```
<<Compute PDF for sampled offset>>=
if (pdf)
    *pdf = (funcInt > 0) ? func[o] / funcInt : 0;
```

最后，计算并返回合适的 $x$ 值。这里会将 $[0 , 1)$ 中的采样值重新映射到用户指定的范围 $[mono("min") , mono("max"))$。

```
<<Return x corresponding to sample>>=
return Lerp((o + du) / size(), min, max);
```

与目前介绍的其他采样例程一样，#raw("PiecewiseConstant1D") 提供了一个求逆方法，它接受范围 $[mono("min") , mono("max")]$ 内的一个点 $x$，并返回映射到该点的 $[0 , 1)$ 样本值。和前面一样，这只需在给定位置计算 CDF $P (x)$。

```
<<PiecewiseConstant1D Public Methods>>+=
pstd::optional<Float> Invert(Float x) const {
    <<Compute offset to CDF values that bracket
x






>>
    <<Linearly interpolate between adjacent CDF values to find sample value>>
}
```

由于 CDF 在 $[mono("min") , mono("max")]$ 上按固定步长进行了表格化，如果将 $x$ 重新映射到 $[0 , 1)$ 内，再乘以 CDF 值的数量并对结果取整，就得到了 #raw("cdf") 数组中位于 $x$ 之前的那个条目的偏移量。

```
<<Compute offset to CDF values that bracket x >>=
if (x < min || x > max)
    return {};
Float c = (x - min) / (max - min) * func.size();
int offset = Clamp(int(c), 0, func.size() - 1);
```

给定这两个点后，在它们的值之间进行线性插值，即可计算 CDF。

```
<<Linearly interpolate between adjacent CDF values to find sample value>>=
Float delta = c - offset;
return Lerp(delta, cdf[offset], cdf[offset + 1]);
```

== A.5 多维函数采样

多维采样在 #raw("pbrt") 中也很常见，最常见的用途是在形状表面对点进行采样，以及在散射发生后对方向进行采样。因此，本节将推导并实现若干实用多维域中的采样算法。其中一些算法涉及可分离的 PDF，即每个维度都可以独立采样；另一些则采用第 2.4.2 节介绍的从边缘密度函数和条件密度函数进行采样的方法。

=== A.5.1 单位圆盘采样

对单位圆盘进行均匀采样可能并不容易，因为一种直观上似乎正确的解法实际上是错误的。错误的方法看似显而易见，即对极坐标进行均匀采样：$r = xi_(1) , theta = 2 pi xi_(2)$。尽管由此得到的点既是随机的，又位于圆盘内，但它#emph[并非]均匀分布；实际上，样本会聚集在圆盘中心附近。图 A.6(a) 展示了将这种映射用于一组均匀随机样本 $(xi_(1) , xi_(2))$ 时，在单位圆盘上得到的样本分布。图 A.6(b) 展示了采用以下正确方法后得到的均匀分布样本。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf06.svg", width: 250.8pt)
  ],
  caption: [图 A.6：(a) 使用将均匀随机变量映射到圆盘上各点的显而易见但错误的方法时，所得分布并不均匀，样本更可能靠近圆盘中心。(b) 正确的映射会得到均匀的点分布。],
  numbering: none,
  gap: 8pt,
)

由于我们希望按面积均匀采样，PDF $p (x , y)$ 必须为常数。根据归一化约束，有 $p (x , y) = 1 / pi$。如果变换到极坐标，根据第 2.4.1 节公式 (2.22) 中推导出的笛卡尔坐标与极坐标概率密度之间的关系，可以得到 $p (r , theta) = r / pi$。

现在可以计算边缘密度和条件密度：

#align(center)[$ mat(delim: #none, align: #left, p (r), = integral_(0)^(2 pi) p (r , theta) upright(d) theta = 2 r; p (theta | r), = frac(p (r , theta), p (r)) = frac(1, 2 pi) .) $]

由于圆盘具有对称性，$p (theta | r)$ 为常数这一点应当很容易理解。通过积分并求逆来得到 $P (r)$、$P^(-1) (r)$、$P (theta)$ 和 $P^(-1) (theta)$，可以发现，在圆盘上生成均匀分布样本的正确解法是

#align(center)[$ mat(delim: #none, align: #left, r, = sqrt(xi_(1)); theta, = 2 pi xi_(2) .) $]

对 $xi_(1)$ 开平方实际上会把样本推回圆盘边缘，从而抵消前面提到的样本聚集现象。

```
<<Sampling Inline Functions>>+=
Point2f SampleUniformDiskPolar(Point2f u) {
    Float r = std::sqrt(u[0]);
    Float theta = 2 * Pi * u[1];
    return {r * std::cos(theta), r * std::sin(theta)};
}
```

求逆方法 #raw("InvertUniformDiskPolarSample()") 很直接，这里不再给出。

虽然这种映射解决了当前问题，但它会扭曲圆盘上的面积；单位正方形中的区域被映射到圆盘时会被拉长或压缩（图 A.7）。这种扭曲会使各层不够紧凑，从而降低分层采样模式的效果。避免这一问题的更好方法，是从单位正方形到单位圆盘的“同心”映射。同心映射通过将同心正方形均匀映射到同心圆，把正方形 $[-1 , 1]^(2)$ 中的点映射到单位圆盘（图 A.8）。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf07.svg", width: 108.0pt)
  ],
  caption: [图 A.7：#raw("SampleUniformDiskPolar()") 中实现的从二维随机样本到圆盘上各点的映射会严重扭曲面积。这里圆盘的每个区域面积相等，并且代表每个方向上均匀随机样本的单位正方形的 $frac(1, 8)$。一般而言，我们更希望采用一种能更好地将相近的 $(xi_(1) , xi_(2))$ 值映射到圆盘上相近点的映射。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf08.svg", width: 107.4pt)
  ],
  caption: [图 A.8：同心映射将正方形映射到圆，与前面介绍的用于在单位圆盘上均匀采样点的第一种方法相比，它产生的畸变更小。该方法基于将单位正方形的三角形楔形区域映射到圆盘的扇形楔形区域，如下图所示。],
  numbering: none,
  gap: 8pt,
)

该映射将正方形的楔形区域变换为圆盘的扇形切片。例如，图 A.8 中阴影区域内的点通过下式被映射到 $(r , theta)$：

#align(center)[$ mat(delim: #none, align: #left, r, = x; theta, = frac(y, x) frac(pi, 4) .) $]

参见图 A.9。其余七个楔形区域采用类似方式处理。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf09.svg", width: 162.9pt)
  ],
  caption: [图 A.9：在 #raw("SampleUniformDiskConcentric()") 函数中，正方形的三角形楔形区域被映射为圆盘扇形切片中的 $(r , theta)$ 对。],
  numbering: none,
  gap: 8pt,
)

```
<<Sampling Inline Functions>>+=
Point2f SampleUniformDiskConcentric(Point2f u) {
    <<Map u to
left-bracket negative 1 comma 1 right-bracket squared



















 and handle degeneracy at the origin>>
    <<Apply concentric mapping to point>>
}
```

在接下来的内容中，随机样本会被映射到 $[-1 , 1]^(2)$ 正方形。$(0 , 0)$ 点会被特殊处理，这样下面的代码就无需避免除以零。

```
<<Map u to left-bracket negative 1 comma 1 right-bracket squared and handle degeneracy at the origin>>=
Point2f uOffset = 2 * u - Vector2f(1, 1);
if (uOffset.x == 0 && uOffset.y == 0)
    return {0, 0};
```

所有其他点都通过计算它们的 $(r , theta)$ 极坐标，使用从正方形楔形到圆盘切片的映射进行变换。下面的实现经过精心设计，使映射在相邻切片之间保持连续。

```
<<Apply concentric mapping to point>>=
Float theta, r;
if (std::abs(uOffset.x) > std::abs(uOffset.y)) {
    r = uOffset.x;
    theta = PiOver4 * (uOffset.y / uOffset.x);
} else {
    r = uOffset.y;
    theta = PiOver2 - PiOver4 * (uOffset.x / uOffset.y);
}
return r * Point2f(std::cos(theta), std::sin(theta));
```

相应的逆变换函数 #raw("InvertUniformDiskConcentricSample()") 未在正文中给出。

=== A.5.2 半球与球的均匀采样

单位半球的面积为 $2 pi$，因此均匀采样的 PDF 必须为 $p (omega) = 1 / (2 pi)$。

我们将使用球坐标来推导采样算法。根据 2.4.1 节的式 (2.23)，我们有 $p (theta , phi.alt) = sin theta / (2 pi)$。该密度函数是可分离的。由于 $phi.alt$ 的取值范围是 0 到 $2 pi$，且必须具有恒定的 PDF，因此 $p (phi.alt) = 1 / (2 pi)$，从而 $p (theta) = sin theta$。两个 CDF 如下：

#align(center)[$ mat(delim: #none, align: #left, P (theta), = integral_(0)^(theta) sin theta' upright(d) theta' = 1 - cos theta; P (phi.alt), = integral_(0)^(phi.alt) frac(1, 2 pi) upright(d) phi.alt' = frac(phi.alt, 2 pi) .) $]

对这些函数求逆很简单，此时我们可以通过将 $1 - xi$ 替换为 $xi$ 来整理结果，得到

#align(center)[$ mat(delim: #none, align: #left, theta, = cos^(-1) xi_(1); phi.alt, = 2 pi xi_(2) .) $]

转换回笛卡尔坐标，我们得到最终的采样公式：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, x, = sin theta cos phi.alt = cos (2 pi xi_(2)) sqrt(1 - xi_(1)^(2)); y, = sin theta sin phi.alt = sin (2 pi xi_(2)) sqrt(1 - xi_(1)^(2)); z, = cos theta = xi_(1) .) $, text(size: 8.5pt)[( A.17 )])

该采样策略在下面的代码中实现。#raw("u") 中提供了两个均匀随机数，函数返回半球上的一个向量。

```
<<Sampling Inline Functions>>+=
Vector3f SampleUniformHemisphere(Point2f u) {
    Float z = u[0];
    Float r = SafeSqrt(1 - Sqr(z));
    Float phi = 2 * Pi * u[1];
    return {r * std::cos(phi), r * std::sin(phi), z};
}
```

对于每个 PDF 求值函数，明确所求值的是哪个 PDF 非常重要——例如，我们已经见过方向概率既用立体角表示，也用 $(theta , phi.alt)$ 表示。对于半球（以及 #raw("pbrt") 中所有其他方向采样），这些函数返回的是关于立体角的概率。因此，均匀半球 PDF 函数非常简单，不需要传入方向。

```
<<Sampling Inline Functions>>+=
Float UniformHemispherePDF() { return Inv2Pi; }
```

逆采样方法可以从式 (A.17) 出发推导。

```
<<Sampling Inline Functions>>+=
Point2f InvertUniformHemisphereSample(Vector3f w) {
    Float phi = std::atan2(w.y, w.x);
    if (phi < 0)
        phi += 2 * Pi;
    return Point2f(w.z, phi / (2 * Pi));
}
```

对整个球在其面积上均匀采样的推导几乎完全相同，此处从略。最终结果是

#align(center)[$ mat(delim: #none, align: #left, x, = cos (2 pi xi_(2)) sqrt(1 - z^(2)) = cos (2 pi xi_(2)) 2 sqrt(xi_(1) (1 - xi_(1))); y, = sin (2 pi xi_(2)) sqrt(1 - z^(2)) = sin (2 pi xi_(2)) 2 sqrt(xi_(1) (1 - xi_(1))); z, = 1 - 2 xi_(1) .) $]

```
<<Sampling Inline Functions>>+=
Vector3f SampleUniformSphere(Point2f u) {
    Float z = 1 - 2 * u[0];
    Float r = SafeSqrt(1 - Sqr(z));
    Float phi = 2 * Pi * u[1];
    return {r * std::cos(phi), r * std::sin(phi), z};
}
```

PDF 为 $1 / (4 pi)$，即单位球表面积的倒数。

```
<<Sampling Inline Functions>>+=
Float UniformSpherePDF() { return Inv4Pi; }
```

采样求逆方法也同样可以直接得出。

```
<<Sampling Inline Functions>>+=
Point2f InvertUniformSphereSample(Vector3f w) {
    Float phi = std::atan2(w.y, w.x);
    if (phi < 0)
        phi += 2 * Pi;
    return Point2f((1 - w.z) / 2, phi / (2 * Pi));
}
```

=== A.5.3 余弦加权半球采样

正如在重要性采样（2.2.2 节）的讨论中所见，从与被估计的被积函数形状相似的分布中采样往往很有用。许多光传输积分中都包含余弦因子，因此有必要有一种方法能按照半球上的余弦加权分布生成方向。这种方法生成的样本更可能靠近半球的顶部（余弦项取值较大处），而不是靠近底部（余弦项较小处）。

从数学上讲，这意味着我们希望从如下 PDF 中采样方向 $omega$：

#align(center)[$ p (omega) ∝ cos theta . $]

照常进行归一化，

#align(center)[$ mat(delim: #none, align: #left, integral_(cal(H)^(2)) p (omega) upright(d) omega, = 1; integral_(0)^(2 pi) integral_(0)^(frac(pi, 2)) c cos theta sin theta upright(d) theta upright(d) phi.alt, = 1; c_(2) pi integral_(0)^(pi / 2) cos theta sin theta upright(d) theta, = 1; c, = frac(1, pi) .) $]

因此，

#align(center)[$ p (theta , phi.alt) = frac(1, pi) cos theta sin theta . $]

我们可以像之前那样计算边缘密度和条件密度，但也可以使用一种称为 #emph[Malley 方法] 的技术来生成这些余弦加权点。Malley 方法背后的思想是：如果我们从单位圆盘上均匀选取点，然后将这些点向上投影到其上方的半球上以生成方向，所得的方向分布将是余弦加权的（图 A.10）。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf10.svg", width: 220.1pt)
  ],
  caption: [图 A.10：Malley 方法。要从余弦加权分布中采样方向向量，可在单位圆盘上均匀采样点，然后将它们向上投影到单位半球上。],
  numbering: none,
  gap: 8pt,
)

为什么这可行？设 $(r , phi.alt)$ 为在圆盘上所选点的极坐标（注意这里我们用 $phi.alt$ 而不是通常的 $theta$ 表示极角）。由 A.5.1 节可知，联合密度 $p (r , phi.alt) = r / pi$ 给出了在圆盘上采样点的密度。

现在，我们将该点映射到半球上。垂直投影给出 $sin theta = r$，从图 A.10 中很容易看出。为了完成 $(r , phi.alt) = (sin theta , phi.alt) → (theta , phi.alt)$ 变换，我们需要雅可比行列式

#align(center)[$ abs(J_(T)) = mat(delim: "|", cos theta, 0; 0, 1) = cos theta . $]

因此，

#align(center)[$ p (theta , phi.alt) = abs(J_(T)) p (r , phi.alt) = cos theta frac(r, pi) = frac(cos theta sin theta, pi) , $]

这正是我们想要的结果！我们用变换方法证明了 Malley 方法生成的方向服从余弦加权分布。注意，该技术适用于任何均匀圆盘采样方法，因此我们既可以使用前面的同心映射，也可以使用更简单的 $(r , theta) = (sqrt(xi_(1)) , 2 pi xi_(2))$ 方法。

```
<<Sampling Inline Functions>>+=
Vector3f SampleCosineHemisphere(Point2f u) {
    Point2f d = SampleUniformDiskConcentric(u);
    Float z = SafeSqrt(1 - Sqr(d.x) - Sqr(d.y));
    return Vector3f(d.x, d.y, z);
}
```

由于 #raw("pbrt") 中的方向 PDF 是关于立体角定义的，因此 PDF 函数返回值 $cos theta / pi$。

```
<<Sampling Inline Functions>>+=
Float CosineHemispherePDF(Float cosTheta) {
    return cosTheta * InvPi;
}
```

最后，方向样本可以纯粹根据其在圆盘上的 $(x , y)$ 坐标进行求逆。

```
<<Sampling Inline Functions>>+=
Point2f InvertCosineHemisphereSample(Vector3f w) {
    return InvertUniformDiskConcentricSample({w.x, w.y});
}
```

=== A.5.4 圆锥内采样

有时，在锥形方向范围内均匀采样光线会很有用。该分布在 $(theta , phi.alt)$ 上是可分离的，其中 $p (phi.alt) = 1 / (2 pi)$，因此我们需要推导一种方法，在锥体的最大角度 $theta_(upright("max"))$ 范围内采样方向 $theta$。结合公式 (4.8) 中单位球面测度里的 $sin theta$ 项，我们得到

#align(center)[$ mat(delim: #none, align: #left, 1, = c integral_(0)^(theta_(upright("max"))) sin theta upright(d) theta; , = c (1 - cos theta_(upright("max"))) .) $]

于是 $p (theta) = sin theta / (1 - cos theta_(upright("max")))$ 且 $p (omega) = 1 / (2 pi (1 - cos theta_(upright("max"))))$。

```
<<Sampling Inline Functions>>+=
Float UniformConePDF(Float cosThetaMax) {
    return 1 / (2 * Pi * (1 - cosThetaMax));
}
```

对该 PDF 积分可得 CDF，$theta$ 的采样技术如下：

#align(center)[$ cos theta = (1 - xi) + xi cos theta_(upright("max")) . $]

以下代码在以 $(0 , 0 , 1)$ 轴为轴的标准锥体内进行采样；可以使用 #raw("Frame") 类将该样本变换到其他朝向的锥体。

```
<<Sampling Inline Functions>>+=
Vector3f SampleUniformCone(Point2f u, Float cosThetaMax) {
    Float cosTheta = (1 - u[0]) + u[0] * cosThetaMax;
    Float sinTheta = SafeSqrt(1 - Sqr(cosTheta));
    Float phi = u[1] * 2 * Pi;
    return SphericalDirection(sinTheta, cosTheta, phi);
}
```

求逆函数 #raw("InvertUniformConeSample()") 此处不再列出。

=== A.5.5 分段常数二维分布

在 A.4.7 节中分段常数一维分布采样方法的基础上，我们可以应用边缘-条件方法来对分段常数二维分布进行采样。我们将考虑如下情形：二维函数定义在用户指定的定义域上，由一个包含 $n_(u) × n_(v)$ 个采样值的二维数组给出。这一情形对于从图像贴图和环境贴图定义的分布中生成样本特别有用。

考虑一个由 $n_(u) × n_(v)$ 个值 $f [u_(i) , v_(j)]$ 定义的二维函数 $f (u , v)$，其中 $u_(i) ∈ [0 , 1 , … , n_(u) - 1]$、$v_(j) ∈ [0 , 1 , … , n_(v) - 1]$，且 $f [u_(i) , v_(j)]$ 给出 $f$ 在范围 $[i / n_(u) , (i + 1) / n_(u)) × [j / n_(v) , (j + 1) / n_(v))$ 上的常数值。给定连续值 $(u , v)$，我们用 $(tilde(u) , tilde(v))$ 表示对应的离散 $(u_(i) , v_(j))$ 索引，其中 $tilde(u) = floor(n_(u) u)$ 且 $tilde(v) = floor(n_(v) v)$，从而 $f (u , v) = f [tilde(u) , tilde(v)]$。

$f$ 的积分是 $f [u_(i) , v_(j)]$ 之和，例如，$f$ 在整个定义域上的积分为

#align(center)[$ I_(f) = integral integral f (u , v) upright(d) u upright(d) v = frac(1, n_(u) n_(v)) sum_(i = 0)^(n_(u) - 1) sum_(j = 0)^(n_(v) - 1) f [u_(i) , v_(j)] . $]

利用 PDF 的定义以及 $f$ 的积分，我们可以求出 $f$ 的 PDF：

#align(center)[$ p (u , v) = frac(f (u , v), integral integral f (u , v) upright(d) u upright(d) v) = frac(f [tilde(u) , tilde(v)], 1 / (n_(u) n_(v)) sum_(i = 0)^(n_(u) - 1) sum_(j = 0)^(n_(v) - 1) f [u_(i) , v_(j)]) . $]

回顾公式 (2.24)，边缘密度 $p (v)$ 可以通过将 $f [u_(i) , v_(j)]$ 值求和得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p (v) = integral p (u , v) upright(d) u = frac((1 / n_(u)) sum_(i = 0)^(n_(u) - 1) f [u_(i) , tilde(v)], I_(f)) . $, text(size: 8.5pt)[( A.17 )])

由于该函数只依赖于 $tilde(v)$，因此它本身就是一个由 $n_(v)$ 个值定义的分段常数一维函数 $p [tilde(v)]$。A.4.7 节中的一维采样机制可用于从其分布中采样。

给定一个 $v$ 样本，条件密度 $p (u | v)$ 即为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p (u | v) = frac(p (u , v), p (v)) = frac(f [tilde(u) , tilde(v)] / I_(f), p [tilde(v)]) . $, text(size: 8.5pt)[( A.17 )])

注意，给定特定的 $tilde(v)$ 值，$p [tilde(u) | tilde(v)]$ 是关于 $tilde(u)$ 的分段常数一维函数，可以用常规的一维方法采样。共有 $n_(v)$ 个这样不同的一维条件密度，每个可能的 $tilde(v)$ 值对应一个。

综合以上内容，#raw("PiecewiseConstant2D") 类提供的功能与 #raw("PiecewiseConstant1D") 类似，区别在于它从分段常数二维分布中生成样本。

```
<<PiecewiseConstant2D Definition>>=
class PiecewiseConstant2D {
  public:
    <<PiecewiseConstant2D Public Methods>>
  private:
    <<PiecewiseConstant2D Private Members>>
};
```

它的构造函数有两个任务。首先，它使用公式 (A.17) 为 $n_(v)$ 个单独的 $tilde(v)$ 值分别计算一维条件采样密度 $p [tilde(u) | tilde(v)]$。然后，它使用公式 (A.17) 计算边缘采样密度 $p [tilde(v)]$。（#raw("PiecewiseConstant2D") 还提供了多种此处未列出的其他构造函数，包括接受 #raw("Array2D") 来指定数值的版本。详见 #raw("pbrt") 的源代码。）

```
<<PiecewiseConstant2D Public Methods>>=
PiecewiseConstant2D(pstd::span<const Float> func, int nu, int nv,
                    Bounds2f domain, Allocator alloc = {})
    : domain(domain), pConditionalV(alloc), pMarginal(alloc) {
    for (int v = 0; v < nv; ++v)
        <<Compute conditional sampling distribution for
v overTilde








>>
    <<Compute marginal sampling distribution
p left-bracket v overTilde right-bracket
















>>
}
```

```
<<PiecewiseConstant2D Private Members>>=
Bounds2f domain;
```

#raw("PiecewiseConstant1D") 可以直接从 $n_(u)$ 函数值的 $n_(v)$ 行中计算各自的 $p [tilde(u) | tilde(v)]$ 分布，因为它们在内存中是线性排列的。公式 (A.17) 中的 $I_(f)$ 和 $p [tilde(v)]$ 项无需包含在传给 #raw("PiecewiseConstant1D") 的值中，因为它们对所有 $n_(u)$ 值都相同，只是一个常数缩放因子，不会影响 #raw("PiecewiseConstant1D") 计算出的归一化分布。

```
<<Compute conditional sampling distribution for v overTilde >>=
pConditionalV.emplace_back(func.subspan(v * nu, nu), domain.pMin[0],
                           domain.pMax[0], alloc);
```

```
<<PiecewiseConstant2D Private Members>>+=
pstd::vector<PiecewiseConstant1D> pConditionalV;
```

得到每个 $tilde(v)$ 值的条件密度后，我们就可以求出用于采样各值的一维边缘密度 $p [tilde(v)]$。由于 #raw("PiecewiseConstant1D") 类提供了计算其函数积分的方法，只需将这些值复制到 #raw("marginalFunc") 缓冲区，使其在内存中线性存储，供 #raw("PiecewiseConstant1D") 构造函数使用。

```
<<Compute marginal sampling distribution p left-bracket v overTilde right-bracket >>=
pstd::vector<Float> marginalFunc;
for (int v = 0; v < nv; ++v)
    marginalFunc.push_back(pConditionalV[v].Integral());
pMarginal = PiecewiseConstant1D(marginalFunc, domain.pMin[1],
                                domain.pMax[1], alloc);
```

```
<<PiecewiseConstant2D Private Members>>+=
PiecewiseConstant1D pMarginal;
```

函数在 $[0 , 1]^(2)$ 定义域上的积分可通过 #raw("Integral()") 方法获得。由于边缘分布是一个维度上的积分，其积分值即为函数的完整积分。

```
<<PiecewiseConstant2D Public Methods>>+=
Float Integral() const { return pMarginal.Integral(); }
```

如前所述，为了从该二维分布中采样，首先从 $p [tilde(v)]$ 边缘分布中抽取一个样本，以确定样本的 $v$ 坐标。被采样函数值的偏移量给出整数 $tilde(v)$ 值，该值决定应使用哪个预先计算的条件分布来采样 $u$ 值。图 A.11 以一幅低分辨率图像为例说明了这一思想。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf11.svg", width: 314.4pt)
  ],
  caption: [图 A.11：高动态范围环境贴图的分段常数采样分布。(a) 原始环境贴图。(b) 边缘密度函数 $p [hat(v)]$ 的低分辨率版本以及图像各行的条件分布。首先使用一维边缘分布选择一个 $v$ 值，从而确定要采样的一行图像。包含较亮像素的行被采样的概率更高。然后，给定一行，从该行的一维分布中采样一个值 $u$。],
  numbering: none,
  gap: 8pt,
)

```
<<PiecewiseConstant2D Public Methods>>+=
Point2f Sample(Point2f u, Float *pdf = nullptr,
               Point2i *offset = nullptr) const {
    Float pdfs[2];
    Point2i uv;
    Float d1 = pMarginal.Sample(u[1], &pdfs[1], &uv[1]);
    Float d0 = pConditionalV[uv[1]].Sample(u[0], &pdfs[0], &uv[0]);
    if (pdf)
        *pdf = pdfs[0] * pdfs[1];
    if (offset)
        *offset = uv;
    return Point2f(d0, d1);
}
```

给定样本值的 PDF 值计算为采样该值的条件 PDF 与边缘 PDF 的乘积。

```
<<PiecewiseConstant2D Public Methods>>+=
Float PDF(Point2f pr) const {
    Point2f p = Point2f(domain.Offset(pr));
    int iu = Clamp(int(p[0] * pConditionalV[0].size()), 0,
                   pConditionalV[0].size() - 1);
    int iv = Clamp(int(p[1] * pMarginal.size()), 0, pMarginal.size() - 1);
    return pConditionalV[iv].func[iu] / pMarginal.Integral();
}
```

#raw("Invert()") 方法（此处未列出）对给定的样本求逆：先利用边缘分布对 $v$ 样本求逆，再通过相应的条件分布对 $u$ 求逆。

=== A.5.6 加窗分段常数二维分布

#raw("WindowedPiecewiseConstant2D") 对 #raw("PiecewiseConstant2D") 类进行了推广，允许调用者指定一个窗口，将采样定义域限制为其某个给定的矩形子集。（这一能力对 12.5.3 节中 #raw("PortalImageInfiniteLight") 的实现至关重要。）在介绍其实现之前，我们先介绍 #raw("SummedAreaTable") 类，它提供了一些便于实现的功能。我们将这些功能封装在一个独立的类中，因为它们在其他场景中也很有用。

在二维情形下，#emph[求和面积表]（summed-area table）是一个二维数组，其中每个元素 $(x , y)$ 存储另一个数组 $a$ 中若干值的和：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ s (x , y) = sum_(x' = 0)^(x - 1) sum_(y' = 0)^(y - 1) a (x' , y') , $, text(size: 8.5pt)[( A.17 )])

这里我们使用了 C++ 从零开始的数组下标约定。

求和面积表可以在常数时间内计算原数组中任意矩形区域上数组值的和。如果将数组 $a$ 解释为某个函数的采样值，求和面积表就能以类似方式高效计算任意矩形区域上的积分。（因此求和面积表有时也被称为#emph[积分图像]。）它可以直观地推广到更高维度，不过对于 #raw("pbrt") 的需求，二维就足够了。

```
<<SummedAreaTable Definition>>=
class SummedAreaTable {
  public:
    <<SummedAreaTable Public Methods>>
  private:
    <<SummedAreaTable Private Methods>>
    <<SummedAreaTable Private Members>>
};
```

构造函数接受一个二维数组，用于初始化其保存相应和值的 #raw("sum") 数组。第一个元素很简单：就是所给 #raw("values") 数组中的 $(0 , 0)$ 元素。

```
<<SummedAreaTable Public Methods>>=
SummedAreaTable(const Array2D<Float> &values, Allocator alloc = {})
    : sum(values.XSize(), values.YSize(), alloc) {
    sum(0, 0) = values(0, 0);
    <<Compute sums along first row and column>>
    <<Compute sums for the remainder of the entries>>
}
```

```
<<SummedAreaTable Private Members>>=
Array2D<double> sum;
```

#raw("sum") 中其余所有元素都可以增量计算。最简单的做法是先计算 $x$ 随 $y = 0$ 变化时的和，反之亦然。

```
<<Compute sums along first row and column>>=
for (int x = 1; x < sum.XSize(); ++x)
    sum(x, 0) = values(x, 0) + sum(x - 1, 0);
for (int y = 1; y < sum.YSize(); ++y)
    sum(0, y) = values(0, y) + sum(0, y - 1);
```

其余的和通过将所给数组中的对应值加到之前的两个和上、再减去第三个和来增量计算。可以用公式 (A.17) 的定义验证该表达式给出的是期望值，但也可以从几何角度理解；见图 A.12。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf12.svg", width: 200.4pt)
  ],
  caption: [图 A.12：基于先前的和计算求和面积表中的值。(a) 位置 $(x , y)$（实心圆）处的和的起始值由 $(x - 1 , y)$（阴影区域）处的和给出。在此值的基础上，还需要加上所提供数组在 $(x , y)$ 处的值。(b) 剩下的是 $(x , y)$ 下方列中各值的和（较浅的阴影区域）；该值可以通过取 $(x , y - 1)$ 处的和并减去 $(x - 1 , y - 1)$ 处的和（较深的阴影区域）得到。],
  numbering: none,
  gap: 8pt,
)

```
<<Compute sums for the remainder of the entries>>=
for (int y = 1; y < sum.YSize(); ++y)
    for (int x = 1; x < sum.XSize(); ++x)
        sum(x, y) = (values(x, y) + sum(x - 1, y) + sum(x, y - 1) -
                     sum(x - 1, y - 1));
```

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf13.svg", width: 116.9pt)
  ],
  caption: [图 A.13：#raw("sum") 数组值的解释。如果将样本数组 #raw("values") 解释为在 $[0 , 1]^(2)$ 上定义的分段常数函数，那么存储在 #raw("sum") 中的值就表示每个分段常数区域右上角处的和。沿 $x = 0$ 和 $y = 0$ 的和均为 0，因此不存储。],
  numbering: none,
  gap: 8pt,
)

我们会发现，将该和视为定义在 $[0 , 1]^(2)$ 上的连续函数是很有用的。这样做时，我们的实现实际上将最初提供的值数组视为对一个分段常数函数的定义。按照这种解释，存储的 #raw("sum") 值实际上表示该函数在域被离散化后形成的各个盒状区域上角处的值。（参见图 A.13。）

这个 #raw("Lookup()") 方法返回给定连续坐标值处的插值和。

```
<<SummedAreaTable Private Methods>>=
Float Lookup(Float x, Float y) const {
    <<Rescale
left-parenthesis x comma y right-parenthesis














 to table resolution and compute integer coordinates>>
    <<Bilinearly interpolate between surrounding table values>>
}
```

相对于数组维度来表示坐标会更加方便，因此该方法首先相应地缩放所提供的坐标。注意，这种重新映射不包含 $0.5$ 的偏移，而在索引像素值时会包含这样的偏移（回想一下第 8.1.4 节对此主题的讨论）；这是因为 #raw("sum") 定义的是函数在离散化区域上角处的值，而不是在其中心处的值。

```
<<Rescale left-parenthesis x comma y right-parenthesis to table resolution and compute integer coordinates>>=
x *= sum.XSize();
y *= sum.YSize();
int x0 = (int)x, y0 = (int)y;
```

围绕查找点的四个值按通常方式进行双线性插值，使用 #raw("LookupInt()") 查找给定整数坐标处的和值。

```
<<Bilinearly interpolate between surrounding table values>>=
Float v00 = LookupInt(x0, y0), v10 = LookupInt(x0 + 1, y0);
Float v01 = LookupInt(x0, y0 + 1), v11 = LookupInt(x0 + 1, y0 + 1);
Float dx = x - int(x), dy = y - int(y);
return (1 - dx) * (1 - dy) * v00 + (1 - dx) * dy * v01 +
            dx  * (1 - dy) * v10 +      dx *  dy * v11;
```

#raw("LookupInt()") 返回给定整数坐标处的和值。具体而言，它负责处理与 #raw("sum") 数组将和存储在域中各分层区域上角处相关的细节。

```
<<SummedAreaTable Private Methods>>+=
Float LookupInt(int x, int y) const {
    <<Return zero at lower boundaries>>
    <<Reindex
left-parenthesis x comma y right-parenthesis














 and return actual stored value>>
}
```

如果任一坐标的值为零，则查找点位于域的某条下边界上（或位于原点）。在这种情况下，返回和值 0。

```
<<Return zero at lower boundaries>>=
if (x == 0 || y == 0)
    return 0;
```

否则，从每个坐标中减去 1，使得对 #raw("sum") 数组进行索引时能够考虑到未存储在 #raw("sum") 中的下边界处零和。

```
<<Reindex left-parenthesis x comma y right-parenthesis and return actual stored value>>=
x = std::min(x - 1, sum.XSize() - 1);
y = std::min(y - 1, sum.YSize() - 1);
return sum(x, y);
```

求和面积表计算任意矩形区域上的和与积分的方式，与最初初始化内部和值的方式类似。这里也可以通过代数方法验证这一计算，但几何解释可能更加直观；参见图 A.14。

#figure(
  [
#image("/figures/Sampling_Algorithms__phaaaf14.png", width: 455.0pt)
  ],
  caption: [图 A.14：计算任意矩形区域的和。给定表示矩形区域两个角点的点 $(x_(0) , y_(0))$ 和 $(x_(1) , y_(1))$，可以根据各子区域的和求出该矩形区域内各值的和。(a) $(x_(1) , y_(1))$ 处的和给出了所需结果，但同时也包含了更多内容。(b) 减去 $(x_(0) , y_(1))$ 的和会消除一部分多余部分，同时留下待移除区域下方的区域。(c) 减去 $(x_(1) , y_(0))$ 的和会消除多余部分，但也会多减去一些；此时阴影区域已被减去了两次。(d) 加上阴影区域的和，即 $(x_(0) , y_(0))$ 处的和，可以修正多减去的部分，从而得到所需结果。],
  numbering: none,
  gap: 8pt,
)

#raw("SummedAreaTable") 类通过其 #raw("Integral()") 方法提供这一功能，该方法返回分段常数函数在二维包围盒上的积分。这里，通过除以函数在域上各分层区域的大小，将区域内函数值的和转换为积分。为了提高最终求和的精度，我们在这里使用了双精度：尤其是在每个维度上都有数千个值时，这些和的量级可能很大，因此对它们求差可能会导致灾难性抵消。

```
<<SummedAreaTable Public Methods>>+=
Float Integral(Bounds2f extent) const {
    double s = (((double)Lookup(extent.pMax.x, extent.pMax.y) -
                 (double)Lookup(extent.pMin.x, extent.pMax.y)) +
                ((double)Lookup(extent.pMin.x, extent.pMin.y) -
                 (double)Lookup(extent.pMax.x, extent.pMin.y)));
    return std::max<Float>(s  / (sum.XSize() * sum.YSize()), 0);
}
```

鉴于 #raw("SummedAreaTable") 能够高效计算分段常数函数定义域中矩形区域上的积分，#raw("WindowedPiecewiseConstant2D") 类得以提供可在调用者指定的任意区域上运行的采样函数和 PDF 求值函数。

```
<<WindowedPiecewiseConstant2D Definition>>=
class WindowedPiecewiseConstant2D {
  public:
    <<WindowedPiecewiseConstant2D Public Methods>>
  private:
    <<WindowedPiecewiseConstant2D Private Methods>>
    <<WindowedPiecewiseConstant2D Private Members>>
};
```

构造函数既会复制所提供的函数值，也会用这些值初始化求和面积表。

```
<<WindowedPiecewiseConstant2D Public Methods>>=
WindowedPiecewiseConstant2D(Array2D<Float> f, Allocator alloc = {})
    : sat(f, alloc), func(f, alloc) {}
```

```
<<WindowedPiecewiseConstant2D Private Members>>=
SummedAreaTable sat;
Array2D<Float> func;
```

有了 #raw("SummedAreaTable") 之后，现在可以将各个部分组合起来，实现 #raw("Sample()") 方法。由于指定边界内可能不存在有效样本（例如函数值为零时），因此这里使用可选返回值来表示这类情况。

```
<<WindowedPiecewiseConstant2D Public Methods>>+=
pstd::optional<Point2f> Sample(Point2f u, Bounds2f b, Float *pdf) const {
    <<Handle zero-valued function for windowed sampling>>
    <<Define lambda function Px for marginal cumulative distribution>>
    <<Sample marginal windowed function in
x






>>
    <<Sample conditional windowed function in
y






>>
    <<Compute PDF and return point sampled from windowed function>>
}
```

第一步是检查函数在指定边界上的积分是否为零。这可能是由于退化的 #raw("Bounds2f")，也可能是由于函数在其定义域相应部分上只是一个普通的零值函数。在这种情况下，无法返回有效样本。

```
<<Handle zero-valued function for windowed sampling>>=
if (sat.Integral(b) == 0)
    return {};
```

如第 2.4.2 节所述，多维分布可以通过以下方式进行采样：先积分消去除一个维度之外的所有维度，对所得函数进行采样，然后利用该样本值对相应的条件分布进行采样。#raw("WindowedPiecewiseConstant2D") 采用了完全相同的思路，并利用求和面积表能够按需高效计算所需积分这一事实。

对于定义在从 $(x_(0) , y_(0))$ 到 $(x_(1) , y_(1))$ 的矩形域上的二维连续函数 $f (x , y)$，$x$ 中的边缘分布定义为

#align(center)[$ p (x) = frac(integral_(y_(0))^(y_(1)) f (x , y') upright(d) y', integral_(x_(0))^(x_(1)) integral_(y_(0))^(y_(1)) f (x' , y') upright(d) x' upright(d) y') , $]

该边缘分布的累积分布为

#align(center)[$ P (x) = frac(integral_(x_(0))^(x) integral_(y_(0))^(y_(1)) f (x' , y') upright(d) x' upright(d) y', integral_(x_(0))^(x_(1)) integral_(y_(0))^(y_(1)) f (x' , y') upright(d) x' upright(d) y') . $]

$P (x)$ 的分子和分母中的积分都可以使用求和面积表计算。下面的 lambda 函数计算 $P (x)$，并使用缓存的归一化因子作为 #raw("bInt") 中的分母以提高性能，因为为了从该分布中采样，需要反复计算 #raw("Px")。

```
<<Define lambda function Px for marginal cumulative distribution>>=
Float bInt = sat.Integral(b);
auto Px = [&, this](Float x) -> Float {
    Bounds2f bx = b;
    bx.pMax.x = x;
    return sat.Integral(bx) / bInt;
};
```

采样使用一个单独的工具方法 #raw("SampleBisection()") 来完成，该方法在对 $y$ 中的条件密度进行采样时也会很有用。

```
<<Sample marginal windowed function in x >>=
Point2f p;
p.x = SampleBisection(Px, u[0], b.pMin.x, b.pMax.x, func.XSize());
```

#raw("SampleBisection()") 通过应用二分法，在指定范围 $[mono("min") mono(,) mono("max")]$ 上求解关于 $x$ 的方程 $u = P (x)$，从而从所提供的 CDF #raw("P") 所描述的密度中抽取样本。（它要求 $P (x)$ 在 #raw("min") 处的值为 0，在 #raw("max") 处的值为 1。）该函数内置了一个假设，即 CDF 在 $[0 , 1]$ 上由 $n$ 个大小相等的分段构成分段线性函数。这与 #raw("SummedAreaTable") 完全吻合，但这也意味着若要在其他上下文中使用 #raw("SampleBisection()")，就需要对其进行修改。

```
<<WindowedPiecewiseConstant2D Private Methods>>=
template <typename CDF>
static Float SampleBisection(CDF P, Float u, Float min, Float max, int n) {
    <<Apply bisection to bracket u>>
    <<Find sample by interpolating between min and max>>
}
```

初始的 #raw("min") 和 #raw("max") 值将解夹在中间。因此，二分法可以通过在它们的中点处反复计算 $P$，然后更新其中一个端点以保持解被夹住来继续进行。这个过程会一直持续，直到两个端点都位于同一个宽度为 $1 / n$ 的函数离散化分层区域内。

```
<<Apply bisection to bracket u>>=
while (pstd::ceil(n * max) - pstd::floor(n * min) > 1) {
    Float mid = (min + max) / 2;
    if (P(mid) > u) max = mid;
    else min = mid;
}
```

一旦两个端点位于同一分层区域内，就可以利用 $P$ 已知为分段线性函数这一事实，以闭式求出 $x$ 的值。

```
<<Find sample by interpolating between min and max>>=
Float t = (u - P(min)) / (P(max) - P(min));
return Clamp(Lerp(t, min, max), min, max);
```

给定样本 $x$，现在需要从条件分布中抽取一个样本

#align(center)[$ p (y | x) = frac(f (x , y), integral_(y_(0))^(y_(1)) f (x , y') upright(d) y') , $]

该条件分布的 CDF 为

#align(center)[$ P (y | x) = frac(integral_(y_(0))^(y) f (x , y') upright(d) y', integral_(y_(0))^(y_(1)) f (x , y') upright(d) y') . $]

尽管 #raw("SummedAreaTable") 类并未提供直接计算一维积分的能力，但由于该函数是分段常数函数，我们可以等价地计算一个二维积分，其中 $x$ 的范围仅覆盖被采样的 $x$ 值所在的分层。

```
<<Sample conditional windowed function in y >>=
<<Compute 2D bounds bCond for conditional sampling>>
<<Define lambda function for conditional distribution and sample
y






>>
```

#raw("bCond") 存储了潜在 $y$ 值范围以及 $x$ 采样所在分层的包围盒。需要检查函数在这些边界上的积分是否为零：从数学上讲这不应发生，但可能因浮点舍入误差而出现。在这种罕见情况下，无法进行条件采样，必须返回一个无效采样。

```
<<Compute 2D bounds bCond for conditional sampling>>=
int nx = func.XSize();
Bounds2f bCond(Point2f(pstd::floor(p.x * nx) / nx, b.pMin.y),
               Point2f(pstd::ceil(p.x * nx) / nx, b.pMax.y));
if (bCond.pMin.x == bCond.pMax.x) bCond.pMax.x += 1.f / nx;
if (sat.Integral(bCond) == 0)
    return {};
```

与边缘累积分布函数 $P (x)$ 类似，我们可以定义一个 lambda 函数来计算条件累积分布函数 $P (y | x)$。同样，预先计算归一化因子是值得的，因为在采样过程中 #raw("Py") 会被多次求值。

```
<<Define lambda function for conditional distribution and sample y >>=
Float condIntegral = sat.Integral(bCond);
auto Py = [&, this](Float y) -> Float {
    Bounds2f by = bCond;
    by.pMax.y = y;
    return sat.Integral(by) / condIntegral;
};
p.y = SampleBisection(Py, u[1], b.pMin.y, b.pMax.y, func.YSize());
```

PDF 值的计算方式是：在被采样点 #raw("p") 处对函数求值，再用它在 #raw("b") 上的积分进行归一化，而该积分已保存在 #raw("bInt") 中。

```
<<Compute PDF and return point sampled from windowed function>>=
*pdf = Eval(p) / bInt;
return p;
```

#raw("Eval()") 方法封装了查找与给定二维点对应的函数值的所有细节。

```
<<WindowedPiecewiseConstant2D Private Methods>>+=
Float Eval(Point2f p) const {
    Point2i pi(std::min<int>(p[0] * func.XSize(), func.XSize() - 1),
               std::min<int>(p[1] * func.YSize(), func.YSize() - 1));
    return func[pi];
}
```

PDF 方法实现的计算与 #raw("Sample()") 方法中用于计算 PDF 的计算相同。

```
<<WindowedPiecewiseConstant2D Public Methods>>+=
Float PDF(Point2f p, const Bounds2f &b) const {
    Float funcInt = sat.Integral(b);
    if (funcInt == 0)
        return 0;
    return Eval(p) / funcInt;
}
```

== 延伸阅读

拒绝采样由 von Neumann（1951）在蒙特卡洛方法发明后不久提出。

别名法由 Walker（1974, 1977）提出。我们在 #raw("AliasTable") 类中实现的生成别名表的算法出自 Vose（1991）。关于别名表及相关技术的实现，Schwarz 的文章（2011）提供了详尽的信息。

Vitter（1985）描述了多种蓄水池采样算法，不过他将我们在 A.2 节开头概述的基本算法归功于 Alan Waterman。#raw("pbrt") 的 #raw("WeightedReservoirSampler") 类中的加权蓄水池采样算法出自 Chao（1982）。

A.5.1 节中的方形到圆盘映射由 Shirley 和 Chiu（1997）提出。这里的实现得益于 Dave Cline 以及评论者“franz”在 Shirley 2011 年博客中的观察：原算法的逻辑可以大幅简化（Shirley 2011）。Shirley 及其合作者的文章描述了多种将均匀随机数变换为渲染中有用分布的实用方法（Shirley 1992; Shirley et al. 2019）。

summed-area table（求和面积表）数据结构由 Crow（1984）提出。Bitterli 等人（2015）展示了如何用它高效地采样图像的任意矩形区域。

针对表格化多维分布，人们还开发了许多额外的采样技术。Steigleder 和 McCool（2003）利用 Hilbert 曲线将二维及更高维的定义域线性化为一维，然后在该一维定义域上用一维采样进行采样；得益于 Hilbert 曲线保持空间连贯性的特性，采样分布仍保有理想的分层特性。McCool 和 Harwood（1997）以及 Clarberg 等人（2005）描述了一种基于四叉树的图像采样方法，该方法反复变换均匀采样值，直到它们匹配目标分布。

Lawrence 等人（2005）描述了一种表格化累积分布函数的自适应表示方法，其中累积分布函数用分段线性函数来近似，其顶点数量更少且间距不规则。这种方法可以显著减少存储需求并提高查找效率，其依据是累积分布函数的大段区间可以用单个线性函数高效近似。

从表格化分布采样时搜索累积分布函数所花费的时间可以通过辅助数据结构来减少。Chen 和 Asau（1974）提出了#emph[引导表法]（guide table method），即用一个额外的偏移量数组为搜索提供起点。Cline 等人（2009）将该方法引入图形学，并提出了一种将逆累积分布函数近似为 $xi$ 的分段线性函数的方法，从而以一定精度损失为代价实现常数时间查找。Binder 和 Keller（2020）提出了可在 GPU 上高效运行的构建表格化分布并从中采样的算法。Morrical 和 Zellmann（2021）描述了另一种从这类累积分布函数采样的创新方法，他们展示了如何利用硬件光线追踪能力来完成这一任务。Vitsas 等人（2021）对晴空环境贴图的采样分布拟合高斯混合模型，并展示了一种无需表搜索的采样算法，显著降低了内存占用。

算术编码提供了另一种从分布采样的有趣思路（MacKay 2003, p. 118; Piponi 2012）。假设我们有一组离散概率，希望从中生成采样，一种处理方式是将累积分布函数编码为一棵二叉树：每个节点在某个位置划分 $[0 , 1)$ 区间，给定随机采样 $xi$ 时，我们通过遍历这棵树直到到达其采样值对应的叶节点，来确定它对应哪个采样值。理想情况下，我们希望表示更高概率的叶节点位于树中更高的位置，这样找到它们所需的遍历步数更少（从而那些更频繁生成的采样可以被更快找到）。从这个角度审视该问题，可以证明这样一棵树的最优结构由 Huffman 编码给出，而 Huffman 编码通常用于压缩。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Binder, N., and A. Keller. 2020. Massively parallel construction of radix tree forests for the efficient sampling of discrete or piecewise constant probability distributions. #emph[Monte Carlo and Quasi-Monte Carlo Methods (MCQMC 2018)]. arXiv: 1902.05942 \[cs\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bitterli, B., J. Novák, and W. Jarosz. 2015. Portal-masked environment map sampling. #emph[Computer Graphics Forum (Proceedings of the 2015 Eurographics Symposium on Rendering)] #emph[34] (4), 13–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chao, M. T. 1982. A general purpose unequal probability sampling plan. #emph[Biometrika] #emph[69] (3), 653–56.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chen, H. C., and Y. Asau. 1974. On generating random variates from an empirical distribution. #emph[AIIE Transactions] #emph[6] (2), 163–66.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Clarberg, P., W. Jarosz, T. Akenine-Möller, and H. W. Jensen. 2005. Wavelet importance sampling: Efficiently evaluating products of complex functions. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2005)] #emph[24] (3), 1166–75.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cline, D., A. Razdan, and P. Wonka. 2009. A comparison of tabular PDF inversion methods. #emph[Computer Graphics Forum] #emph[28] (1), 154–60.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Crow, F. C. 1984. Summed-area tables for texture mapping. #emph[Computer Graphics (Proceedings of SIGGRAPH ’84)] #emph[18], 207–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lawrence, J., S. Rusinkiewicz, and R. Ramamoorthi. 2005. Adaptive numerical cumulative distribution functions for efficient importance sampling. #emph[Rendering Techniques 2005: 16th Eurographics Workshop on Rendering], 11–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[MacKay, D. 2003. #emph[Information Theory, Inference, and Learning Algorithms]. Cambridge: Cambridge University Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[McCool, M. D., and P. K. Harwood. 1997. Probability trees. #emph[Proceedings of Graphics Interface ’97], 37–46.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Morrical, N., and S. Zellmann. 2021. Inverse transform sampling using ray tracing hardware. In Marrs, A., P. Shirley, and I. Wald (eds.), #emph[Ray Tracing Gems II], 625–41. Berkeley: Apress.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Piponi, D. 2012. Lossless decompression and the generation of random samples. http://blog.sigfpe.com/2012/01/lossless-decompression-and-generation.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schwarz, K. 2011. Darts, dice, and coins: Sampling from a discrete distribution. http://www.keithschwarz.com/darts-dice-coins/.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P. 1992. Nonuniform random point sets via warping. In D. Kirk (ed.), #emph[Graphics Gems III], 80–83. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P. 2011. Improved code for concentric map. http://psgraphics.blogspot.com/2011/01/improved-code-for-concentric-map.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P., and K. Chiu. 1997. A low distortion map between disk and square. #emph[Journal of Graphics Tools] #emph[2] (3), 45–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P., S. Laine, D. Hart, M. Pharr, P. Clarberg, E. Haines, M. Raab, and D. Cline. 2019. Sampling transformations zoo. In E. Haines and T. Akenine-Möller (eds.), #emph[Ray Tracing Gems], 223–46. Berkeley: Apress.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Steigleder, M., and M. McCool. 2003. Generalized stratified sampling using the Hilbert curve. #emph[Journal of Graphics Tools] #emph[8] (3), 41–47.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vitsas, N., K. Vardis, and G. Papaioannou. 2021. Sampling clear sky models using truncated Gaussian mixtures. #emph[Proceedings of the Eurographics Symposium on Rendering], 35–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vitter, J. S. 1985. Random sampling with a reservoir. #emph[ACM Transactions on Mathematical Software], #emph[11] (1), 37–57.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[von Neumann, J. 1951. Various techniques used in connection with random digits. #emph[Journal of Research of the National Bureau of Standards, Applied Mathematics Series] #emph[12], 36–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vose, M. D. 1991. A linear algorithm for generating random numbers with a given distribution. #emph[IEEE Transactions on Software Engineering] #emph[17] (9), 972–75.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walker, A. J. 1974. New fast method for generating discrete random numbers with arbitrary frequency distributions. #emph[Electronics Letters] #emph[10] (8): 127–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walker, A. J. 1977. An efficient method for generating discrete random variables with general distributions. #emph[ACM Transactions on Mathematical Software] #emph[3] (3), 253–56.]]

#v(0.25em)

== 习题

+ 证明 #raw("WeightedReservoirSampler::Merge()") 方法最终留在蓄水池中的采样，确实以等于其权重除以两个蓄水池中所有采样权重之和的概率被存储。

+ 修改 #raw("PiecewiseConstant1D") 的实现，改用 Lawrence 等人（2005）描述的自适应累积分布函数表示，并实验探究在不引起图像瑕疵的前提下，累积分布函数表示可以压缩到何种程度。（合适的测试场景包括使用 #raw("ImageInfiniteLight") 的场景，它们使用 #raw("PiecewiseConstant2D")，进而使用 #raw("PiecewiseConstant1D") 进行采样。）你能测出由于在近似累积分布函数中搜索更高效而带来的渲染速度提升吗？

+ 扩展 #raw("SummedAreaTable")，提供能高效计算沿每个维度的一维积分的方法，然后修改 #raw("WindowedPiecewiseConstant2D") 类的 #raw("Sample()") 方法，利用这一能力对条件累积分布函数 $P (y | x)$ 进行采样。在渲染使用 #raw("PortalImageInfiniteLight") 的场景时，你的修改对整体渲染性能有何影响？对 #raw("pbrt") 进行性能分析，并测量你的修改对 #raw("Sample()") 方法性能的影响。你能从结果中得出什么结论？


