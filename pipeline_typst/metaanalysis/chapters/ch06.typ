#import "../template.typ": *


#counter("chap").update(6)
#counter(math.equation).update(0)
= 第 6 章　森林图 <forest>

#fig-block((image("../figures/ch06_ch06-0002_forest2.jpg", width: 100%),), none)

在最后几章中，我们学习了如何在 #emph[R] 中汇集效应大小，以及如何评估荟萃分析中的异质性。现在我们进入荟萃分析中更令人愉快的部分，在其中我们可视化在之前步骤中获得的结果。

可视化荟萃分析的最常见方法是通过#strong[森林图]。此类图提供了观察到的效果、置信区间以及每项研究的权重的图形显示。它们还显示了我们在荟萃分析中计算出的汇总效应。总体而言，这使得其他人能够快速检查纳入研究的精度和传播范围，以及汇总效应与观察到的效应大小之间的关系。

#strong[meta] 包有一个内置函数，可以很容易地直接在 #emph[R] 中生成美丽的森林图。该函数具有广泛的功能，允许人们根据需要更改绘图的外观。这个森林图函数，以及我们如何在实践中使用它，将是本章的主要焦点。此外，我们还将简要讨论一种可视化荟萃分析结果的替代方法。


== 6.1　什么是森林图？

图 6.1 显示森林图的主要组成部分。左侧，森林图显示荟萃分析中包含的每项研究的名称。对于每项研究，都会提供效应大小的图形表示，通常位于图的中心。该可视化显示了 x 轴上研究的点估计。该点估计由一条线补充，该线代表为观察到的效应大小计算的置信区间的范围。通常，点估计值被正方形包围。该正方形的大小由效应大小的权重 (第 4.1.1 节) 决定：权重较大的研究具有较大的正方形，而权重较低的研究具有较小的正方形。

按照惯例，森林图还应包含用于执行荟萃分析的效应大小数据。这为其他人提供了复制我们的结果所需的数据。

#fig-block((image("../figures/ch06_ch06-0009_0_forest_sep.png", width: 100%),), [图 6.1　森林图的关键要素。])

在图的底部，菱形代表平均效果。菱形的长度表示 x 轴上汇总结果的置信区间。通常，森林图还包括一条垂直的#strong[参考线]，它指示 x 轴上的点等于无影响。正如我们将在接下来的示例中看到的，森林图还可以通过显示异质性度量（例如 $I^2$ 或 $τ^2$）来增强。

森林图中的效应大小和置信区间通常以线性比例显示。然而，当汇总度量是#strong[比率]（例如比值比或风险比）时，通常在 x 轴上使用#strong[对数] 刻度。这意味着 1 附近的值比远低于或高于 1 的值更接近。

这对于比率来说是有意义的，因为这些效应大小指标不能以“线性”方式解释（即 RR = 0.50 的“相反”是 2，而不是 1.5；参见 第 3.3.2 节）。此类效应大小的参考线通常为 1，表示没有效应。


== 6.2　#emph[R] 中的森林图 <forest-R>

我们可以使用 `meta::forest` 函数为任何类型的 #strong[meta] 元分析对象（例如 `metagen`、`metacont` 或 `metabin` 的结果）生成森林图#footnote[在本章中，我们在调用时总是附加 `meta::` `forest`功能。这并不是绝对必要的，但实际上有时可能有助于避免错误消息（以及相关的混乱），因为 `metafor` 包中还有另一个 `forest` 函数，我们在此不介绍它。]。我们只需向 `meta::forest` 提供我们的 #strong[meta] 对象，然后就会创建一个绘图。通常，这些森林图在默认情况下看起来已经非常好，但该函数还有无数额外的参数来进一步调整外观。所有这些参数都在函数文档中描述（可以通过运行`?meta::forest`访问）。以下是更重要的列表：

- #strong[`sortvar`]。荟萃分析数据集中的变量，研究在森林图中按该变量进行排序。例如，如果我们想按效果大小对结果进行排序，我们可以使用代码`sortvar = TE`。
- #strong[`comb.fixed`]。逻辑性，指示固定效应模型估计是否应包含在图中。
- #strong[`comb.random`]。逻辑性，指示随机效应模型估计是否应包含在图中。
- #strong[`text.fixed`]。根据固定效应模型的汇总效应的#strong[标签]。默认情况下，打印`"Fixed effect model"`。
- #strong[`text.random`]。根据随机效应模型的汇总效应的标签。默认情况下，打印`"Random effects model"`。
- #strong[`prediction`]。逻辑，指示是否应将预测区间添加到图中。
- #strong[`label.left`] 和 #strong[`label.right`]。添加到森林图左侧和右侧的标签。例如，这可用于指定这一侧的效果有利于治疗（例如`label.left = "Favors treatment"`）。
- #strong[`smlab`]。显示在图顶部的标签。这可用于显示使用了哪种效果大小指标。
- #strong[`xlim`]。 x 轴的限制，或用于生成对称森林图的字符 `“s”`。当您的结果明显偏离零时，或者如果您还想描述异常值时，这一论点尤其重要。例如，如果我们希望x轴的范围为0到2，则代码为`xlim = c(0,2)`。
- #strong[`ref`]。图中的参考线。根据我们使用的汇总度量，默认为 0 或 1。
- #strong[`leftcols`] 和 #strong[`rightcols`]。在这里，您可以指定哪些变量应显示在森林图的左侧和右侧。该函数默认使用一些内置元素。例如，`"studlab"`代表研究标签，`"effect"`代表观察到的效应大小，#strong[`effect.ci`]代表效应大小及其置信区间。还可以添加用户定义的列，只要这些列包含在我们最初提供给 #strong[meta] 函数的 `data.frame` 中即可。在这种情况下，我们只需将列的名称添加为字符串即可。
- #strong[`leftlabs`] 和 #strong[`rightlabs`]。应用于森林图左侧和右侧显示的列的标签。
- #strong[`print.I2`] 和 `print.I2.ci`。逻辑，指示是否应打印$I^2$值及其置信区间。默认为`TRUE`。
- #strong[`print.tau2`] 和 #strong[`print.tau`]。逻辑，指示是否应打印$τ^2$和$τ$值。默认打印$τ^2$的值。
- #strong[`col.square`]、#strong[`col.diamond`] 和 #strong[`col.predict`]。分别是正方形、菱形和预测区间的颜色（例如`"blue"`）。

是时候生成我们的第一个森林图了。在此示例中，我们绘制了在前面的示例中也使用的 `m.gen` 对象。我们按效应大小对森林图中的研究进行排序，在左侧添加预测区间和用户定义的标签。 `meta::forest`函数默认打印$τ^2$值，我们在这里不希望这样，所以我们将`print.tau2`设置为`FALSE`。

这就是我们的代码最终的样子：

#r-code("meta::forest(m.gen, \n             sortvar = TE,\n             prediction = TRUE, \n             print.tau2 = FALSE,\n             leftlabs = c(\"Author\", \"g\", \"SE\"))")

#fig-block((image("../figures/ch06_ch06-0033_0_unnamed-chunk-165-1.png", width: 88%),), [图 6.2　森林图])

`meta::forest` 为我们提供的情节看起来已经相当不错了。我们还看到图中添加了一条黑线，代表我们的汇总效应周围的预测区间。

我们可以通过添加显示每项研究的偏倚风险的列来增强绘图。我们用来生成`m.gen`的`ThirdWave`数据集包含一个名为`RiskOfBias`的列，其中存储了每项研究的偏倚评估风险。

当我们使用`metagen`计算荟萃分析（第 4.2.1 节）时，该函数自动将该数据保存在`m.gen`内。因此，我们可以使用 `leftcols` 参数将列添加到图中。结果如下：

#r-code("meta::forest(m.gen, \n             sortvar = TE,\n             prediction = TRUE, \n             print.tau2 = FALSE,\n             leftcols = c(\"studlab\", \"TE\", \"seTE\", \"RiskOfBias\"),\n             leftlabs = c(\"Author\", \"g\", \"SE\", \"Risk of Bias\"))")

#fig-block((image("../figures/ch06_ch06-0038_0_unnamed-chunk-167-1.png", width: 88%),), [图 6.3　森林图])

我们看到，现在每项研究的偏倚风险信息都已添加到森林图中。

#v(4.0mm)


=== 6.2.1　布局类型

`meta::forest` 函数有两个“预打包”布局，我们可以使用它们将森林图转换为特定格式，而无需指定大量参数。其中之一是`"JAMA"`布局，它根据#strong[美国医学会杂志]的指导方针为我们提供了一个森林图。如果您想在医学期刊上发表荟萃分析，则可以使用此布局。

#v(2.0mm)

#r-code("meta::forest(m.gen, layout = \"JAMA\")")

#fig-block((image("../figures/ch06_ch06-0045_0_unnamed-chunk-169-1.png", width: 75%),), [图 6.4　森林图])

另一种布局是`"RevMan5"`，它生成的森林图类似于 Cochrane 的 #strong[Review Manager 5] 生成的森林图。

#r-code("meta::forest(m.gen, layout = \"RevMan5\")")

#fig-block((image("../figures/ch06_ch06-0048_0_unnamed-chunk-171-1.png", width: 75%),), [图 6.5　森林图])


=== 6.2.2　保存森林图

`meta::forest` 生成的森林图可以保存为 PDF、PNG 或 #strong[可缩放矢量图形] (SVG) 文件。与通过 base #emph[R] 或 #strong[ggplot2] 包生成的其他图相比，当我们将其保存为文件时，`meta::forest` 的输出不会自动重新缩放。这意味着森林图有时会在两侧或四侧被切断，我们必须手动调整宽度和高度，以便一切都可见。

`pdf`、`png` 和 `svg` 函数可用于通过 #emph[R] 代码保存绘图。我们必须从调用这些函数之一开始，它告诉#emph("R")以下代码的输出应该保存在文档中。然后，我们添加对 `meta::forest` 函数的调用。在最后一行，我们必须包含`dev.off()`，它将生成的输出保存到我​​们上面指定的文件中。

所有三个函数都要求我们指定 `file` 参数，该参数应包含文件的名称。然后该文件会自动以该名称保存在工作目录中。此外，我们可以使用 `width` 和 `height` 参数来控制绘图的大小，这在输出被切断时很有帮助。

假设我们想将初始森林图保存在“forestplot”名称下，我们可以使用以下代码生成 PDF、PNG 和 SVG 文件。

#v(2.0mm)

#strong[PDF]

#r-code("pdf(file = \"forestplot.pdf\", width = 8, height = 7)\n\nmeta::forest(m.gen, \n             sortvar = TE,\n             prediction = TRUE, \n             print.tau2 = FALSE,\n             leftlabs = c(\"Author\", \"g\", \"SE\"))\n\ndev.off()")

#v(2.0mm)

#strong[PNG]

#r-code("png(file = \"forestplot.png\", width = 2800, height = 2400, res = 300)\n\nmeta::forest(m.gen, \n             sortvar = TE,\n             prediction = TRUE, \n             print.tau2 = FALSE,\n             leftlabs = c(\"Author\", \"g\", \"SE\"))\n\ndev.off()")

#v(2.0mm)

#strong[SVG]

#r-code("svg(file = \"forestplot.svg\", width = 8, height = 7)\n\nmeta::forest(m.gen, \n             sortvar = TE,\n             prediction = TRUE, \n             print.tau2 = FALSE,\n             leftlabs = c(\"Author\", \"g\", \"SE\"))\n\ndev.off()")


== 6.3　窗帘图 <drapery>

到目前为止，森林图是可视化荟萃分析的最常见方法。大多数发表的荟萃分析都包含森林图，许多研究人员了解如何解释它们。建议您在荟萃分析报告中也包含一份，因为森林图提供了您的发现的全面且易于理解的摘要。

然而，森林图并不是说明我们结果的唯一方法。荟萃分析也可以可视化，例如通过#strong[窗帘图]@rucker2020beyond#h(0pt)。森林图的一个缺点是它们只能显示假设固定显着性阈值（通常为 $p<$ 0.05）的置信区间。研究人员根据这些置信区间来决定效果是否显着。

近年来，关于$p$值@wellek2017critical#h(0pt)的使用存在争议，有些人认为基于$p$值的假设检验导致了许多研究领域@nuzzo2014statistical#h(0pt)的“复制危机”。

窗帘图基于 $p$-#strong[值函数]。提出这样的$p$值函数是为了防止我们在解释分析@infanger2019p#h(0pt)的结果时仅仅依赖$p$\<0.05显着性阈值。

因此，$p$值函数不是仅计算 95% 置信区间，而是提供一条连续曲线，显示 $p$ 不同值的置信区间。在平铺图中，为每项研究以及平均效果绘制了一条置信曲线。 x 轴显示效应大小指标，y 轴显示假定的 $p$ 值。

窗帘图可以通过#strong[meta]中的`drapery`函数生成。与 `meta::forest` 一样，一旦我们为其提供 #strong[meta] 元分析对象，该函数就会自动生成绘图。还有一些额外的论点，其中最重要的是：

- #strong[`type`]：定义要在 y 轴上绘制的值的类型。这可以是检验统计量的 `"zvalue"`（默认值），或 $p$ 值 (`"pvalue"`)。
- #strong[`study.results`]：逻辑，指示每项研究的结果是否应包含在图中。如果`FALSE`，则只打印摘要效果。
- #strong[`labels`]：当我们将此参数设置为`"studlab"`时，研究标签将包含在图中。
- #strong[`legend`]：逻辑，指示是否应打印图例。
- #strong[`pos.legend`]。传说中的位置。 `"bottomright"`、`"bottom"`、`"bottomleft"`、`"left"`、`"topleft"`、`"top"`、`"topright"`、`"right"` 或 `"center"`。

让我们使用 `m.gen` 元分析对象在示例中尝试 `drapery` 函数。

#r-code("drapery(m.gen, \n        labels = \"studlab\",\n        type = \"pval\", \n        legend = FALSE)")

#fig-block((image("../figures/ch06_ch06-0077_0_unnamed-chunk-176-1.png", width: 88%),), [图 6.6　帷幕图])

生成的图包含每个效应大小的 $p$ 值曲线，全部呈倒 V 形状。粗线表示根据随机效应模型的平均效应。我们在图中看到的阴影区域代表预测区间，它比合并效应的置信区间要宽得多。

$p$ 值函数的“峰值”代表我们荟萃分析中效应大小的精确值。当我们沿着 y 轴向下移动时，$p$ 值变得越来越小，置信区间越来越宽，直到达到传统的显着性阈值（由水平虚线表示）。

根据该图，我们可以看到，当 $p$ 已经非常非常小（\<0.01）时，粗线在 x 轴上达到零，因此我们可以非常有信心地认为合并效应大小大于零。

Rücker 等人。 @rucker2020beyond#h(0pt) 建议除了森林地块外，还应主要使用帷幔地块。简单地用窗帘图替换森林可能不是一个好主意，因为后者不包含其他人重现我们的结果可能需要的大量效应大小信息。

#align(right)[#text(fill: accent)[■]]


== 6.4　问题与解答

#callout("boxquestion", [#strong[测试您的知识！]])[
#v(4.0mm)

+ 森林图的关键组成部分是什么？

#v(-2.0mm)

+ 呈现我们的荟萃分析的森林图有哪些优点？

#v(-2.0mm)

+ 森林地块有哪些限制，帷幔地块如何克服这一限制？

#v(4.0mm)

#strong[这些问题的答案列在本书末尾的#link("https://bookdown.org/MathiasHarrer/Doing_Meta_Analysis_in_R/qanda.html#qanda6")[附录A]中。]
]


== 6.5　总结

- 通常通过森林图来可视化荟萃分析的结果。
- 森林图包含每个研究的效应大小和置信区间的图形表示，并且还显示计算的总体效应。此外，它们还包含用于合并的效应大小数据。
- 还可以向森林图添加其他类型的信息，例如每项研究收到的质量评级。
- 森林图只能显示假设固定显着性阈值的结果，通常为 $p<$ 0.05。为了可视化结果如何随不同显着性阈值变化，还可以生成平铺图。
