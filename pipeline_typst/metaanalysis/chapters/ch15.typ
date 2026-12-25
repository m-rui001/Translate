#import "../template.typ": *

#[

#counter("chap").update(15)
#counter(math.equation).update(0)
= 第 15 章　偏差图风险 <risk-of-bias-plots>

#strong[作者：Luke A. McGuinness]

#fig-block((image("../figures/ch15_ch15-0003_traffic_light.svg", width: 100%),), none)

#callout("boxempty", [#strong[请将本章引用为：]])[
McGuinness，L. A. (2021)。偏差图的风险。参见 Harrer, M.、Cuijpers, P.、Furukawa, T.A. 和 Ebert, D.D.，#emph[使用 R 进行元分析：实践指南]（在线版本）。 bookdown.org/MathiasHarrer/Doing\_Meta\_Analysis\_in\_R/rob-plots.html。
]

在本章中，我们将描述如何使用 #strong[robvis] 包在 #emph[R] 中创建偏差风险图。


== 15.1　简介

作为系统评价和荟萃分析的一部分，您可能还想使用相关的#link("https://handbook-5-1.cochrane.org/chapter_8/8_3_1_types_of_tools.htm")[基于领域的偏倚风险评估工具] 检查纳入研究的内部有效性（偏倚风险），并以图形格式呈现此评估的结果。

Cochrane 手册推荐了两种类型的图表：总结条形图，显示每个领域内具有给定偏倚判断风险的研究的比例，以及红绿灯图，显示每个研究的领域级别判断。

然而，研究人员在创建这些数字时可用的选择是有限的。虽然 RevMan 具有创建绘图的功能，但许多研究人员不使用它来进行系统审查，因此将相关数据复制到系统中是一种低效的解决方案。

同样，使用 MS PowerPoint 等软件手动生成图表非常耗时，并且意味着如果需要更改，必须手动更新图表。此外，期刊通常要求图表具有出版质量（高于约 300-400dpi），而从 RevMan 导出偏差风险图表或手动创建图表时，这可能很难实现。

#fig-block((image("../figures/ch15_ch15-0012_0_robsummaryrevman.svg", width: 75%),), [图 15.1　RevMan 输出示例。])

为了避免所有这些，您现在可以使用 #strong[robvis] 包 @mcguinness2020risk#h(0pt)；@robvis#h(0pt) 在 R Studio 中自己轻松绘制偏差风险数字，该包提供将偏差风险评估汇总表转换为汇总图或红绿灯图的功能。


=== 15.1.1　加载 #strong[robvis]

假设您已经安装了 #strong[dmetar] 软件包（参见 第 2.3 节），请使用以下方法加载 #strong[robvis] 软件包：

#r-code("library(robvis)")


=== 15.1.2　导入偏差风险汇总表数据

要生成绘图，我们首先必须将偏差风险评估结果从 #strong[Excel] 导入到#emph("R")。请注意，#strong[robvis] 需要您提供的数据的某些事实，因此在 Excel 中设置表格时请务必遵循以下指导：

+ 第一列标记为“研究”，包含研究标识符（例如 #strong[Anthony et al, 2019]）
+ 倒数第二列标记为“总体”，包含总体偏倚风险判断
+ 最后一列标记为“权重”，包含一些研究精度的衡量标准，例如荟萃分析中分配给每项研究的权重，或者如果未进行荟萃分析，则为每项研究的样本量）。更多详情请参见第 4.1.1 节。
+ 所有其他列均包含特定领域的偏倚风险评估结果。

为了详细说明上述指导，请考虑具有 5 个域的 ROB2 工具作为示例。 #strong[robvis] 对该工具期望的结果数据集将有 8 列：

- #strong[第 1 列]：研究标识符
- #strong[第 2-6 列]：每列一个 RoB2 域
- #strong[第 7 列]：整体偏倚风险判断
- #strong[第 8 列]：权重。

在 Excel 中，这种偏差风险汇总表如下所示：

#fig-block((image("../figures/ch15_ch15-0029_0_rob_excel.png", width: 75%),), [图 15.2　偏倚风险数据录入模板示例])

#callout("boximportant", [#strong[列名称]])[
对于四个工具模板中的三个（ROB2、ROBINS-I、QUADAS-2），您对包含域级判断的列的命名并不重要，因为 robvis 中的模板将使用正确的特定于工具的标题重新标记每个域。
]

将在 Excel 中创建的表格作为逗号分隔文件（例如“robdata.csv”）保存到工作目录后，您可以使用以下命令以编程方式将该文件读入 #emph[R] 或通过“导入助手”方法（如 第 2.4 节 中所述）。

#r-code("my_rob_data <- read.csv(\"robdata.csv\", header = TRUE)")


=== 15.1.3　模板

#strong[robvis] 通过使用您提供的数据填充特定于您使用的偏倚风险评估工具的模板数字来生成偏倚风险数字。目前，#strong[robvis] 包含以下三个工具的模板：

- #strong[ROB2]，用于随机对照试验的新 Cochrane 偏倚风险工具；
- #strong[ROBINS-I]，非随机研究中的偏倚风险 - 干预工具；
- #strong[QUADAS-2]，诊断准确性研究的质量和适用性，第 2 版。

#strong[robvis] 还包含一个特殊的通用模板，标记为 ROB1。它设计用于与原始 Cochrane 偏倚风险工具一起用于随机对照试验，还可以用于可视化使用未包含在上面列表中的其他基于领域的工具进行的评估结果。有关使用此模板时所需的附加步骤的更多信息，请参阅第 15.4 节。


=== 15.1.4　示例数据集

#strong[robvis] 包包含上述每个模板的示例数据集。这些数据存储在以下对象中：

- `data_rob2`：ROB2 工具的示例数据
- `data_robins`：ROBINS-I 工具的示例数据
- `data_quadas`：QUADAS-2 工具的示例数据
- `data_rob1`：RoB-1 工具的示例数据。

您可以使用`glimpse`函数探索这些数据集（请参阅第 2.5.1 节）。例如，使用 `library(robvis)` 加载包后，可以通过运行以下命令来查看 ROBINS-I 示例数据集：

#r-code("glimpse(data_robins)")

这些示例数据集用于创建本指南其余部分中呈现的绘图。


== 15.2　汇总图


=== 15.2.1　基础知识

一旦我们成功地将偏差风险汇总表导入#emph("R")，创建偏差风险数字就非常简单了。

首先，通过运行以下代码，使用 ROB2 示例数据集 (`data_rob2`) 创建一个简单的加权汇总条形图：

#r-code("rob_summary(data = data_rob2, \n            tool = \"ROB2\")")

#fig-block((image("../figures/ch15_ch15-0054_0_unnamed-chunk-474-1.svg", width: 90%),), [图 15.3　偏倚风险汇总图])


=== 15.2.2　修改绘图

`rob_summary` 函数具有以下参数：

- `data`。包含摘要（域）级别偏倚风险评估的数据框，第一列包含研究详细信息，第二列包含评估的第一个域，最后一列包含分配给每个研究的权重。该函数假设数据包含总体偏倚风险列。例如，ROB2.0 数据集将有 8 列（按顺序 1 列用于研究详细信息，5 列用于领域级别判断，1 列用于总体判断，1 列用于权重）。
- `tool`。使用的偏倚风险评估工具。目前支持 RoB2.0 (`"ROB2"`)、`"ROBINS-I"` 和 `"QUADAS-2"`。
- `overall`。可以选择在图中添加一个额外的总体偏差风险栏。默认为`FALSE`。
- `weighted`。用于指定是否应在条形图中使用权重的选项。默认值为 `TRUE`，符合当前 Cochrane 协作指南。
- `colour`。用于指定绘图颜色方案的参数。默认为 `"cochrane"`，它使用无处不在的 Cochrane 颜色，同时还提供色盲友好调色板的预设选项 (`colour = "colourblind"`)。
- `quiet`。安静地生成情节而不显示它的逻辑选项。默认为`FALSE`。

每个参数的功能示例如下所述。


==== 工具

用于定义您要使用的工具模板的参数。在上面的示例中，使用了 ROB2 模板。另外两个主要模板 - ROBINS-I 和 QUADAS-2 模板 - 如下所示：

#r-code("rob_summary(data = data_robins, \n            tool = \"ROBINS-I\")")

#fig-block((image("../figures/ch15_ch15-0066_0_unnamed-chunk-475-1.svg", width: 90%),), [图 15.4　偏倚风险汇总图])

#r-code("rob_summary(data = data_quadas, \n            tool = \"QUADAS-2\")")

#fig-block((image("../figures/ch15_ch15-0067_0_unnamed-chunk-476-1.svg", width: 90%),), [图 15.5　偏倚风险汇总图])


==== 总体

默认情况下，表示偏差判断总体风险的附加条形不包含在图中。如果您想包含此内容，请设置 `overall = TRUE`。例如：

#r-code("rob_summary(data = data_rob2, \n            tool = \"ROB2\", \n            overall = TRUE)")

#fig-block((image("../figures/ch15_ch15-0070_0_unnamed-chunk-477-1.svg", width: 90%),), [图 15.6　偏倚风险汇总图])


==== 加权或未加权条形图

默认情况下，条形图通过某种研究精度度量进行加权，以便条形图显示信息的比例，而不是存在特定偏倚风险的研究的比例。这种方法符合#link("https://training.cochrane.org/handbook/current/chapter-07#section-7-4")[Cochrane 手册]。

您可以通过设置 `weighted = FALSE` 关闭此选项以创建未加权条形图。例如，比较以下两个图：

#r-code("rob_summary(data = data_rob2, \n            tool = \"ROB2\")")

#fig-block((image("../figures/ch15_ch15-0074_0_unnamed-chunk-478-1.svg", width: 90%),), [图 15.7　偏倚风险汇总图])

#r-code("rob_summary(data = data_rob2, \n            tool = \"ROB2\",\n            weighted = FALSE)")

#fig-block((image("../figures/ch15_ch15-0075_0_unnamed-chunk-479-1.svg", width: 90%),), [图 15.8　偏倚风险汇总图])


==== 配色方案

#callout("boximportant", [#strong[英式英语拼写]])[
请注意 #strong[colour] 的非美国英语拼写！
]

两个绘图函数的 `colour` 参数允许用户从两个预定义的颜色方案 `"cochrane"`（默认）或 `"colourblind"` 中进行选择，或者通过提供 #strong[十六进制代码] 的向量来定义自己的调色板。例如，要使用预定义的`"colourblind"`调色板：

#r-code("rob_summary(data = data_rob2, \n            tool = \"ROB2\", \n            colour = \"colourblind\")")

#fig-block((image("../figures/ch15_ch15-0080_0_unnamed-chunk-481-1.svg", width: 90%),), [图 15.9　偏倚风险汇总图])

以及定义自己的配色方案：

#r-code("rob_summary(data = data_rob2, \n            tool = \"ROB2\", \n            colour = c(\"#f442c8\",\"#bef441\",\"#000000\"))")

#fig-block((image("../figures/ch15_ch15-0082_0_unnamed-chunk-482-1.svg", width: 90%),), [图 15.10　偏倚风险汇总图])

在定义自己的配色方案时，必须确保离散判断的数量（例如“低”、“中等”、“高”、“临界”）与指定的颜色数量相同。此外，必须按照偏差风险升序指定颜色（例如“低”到“严重”），第一个十六进制对应于“低”偏差风险。


== 15.3　交通灯图

通常，研究人员希望为每项评估的研究提供每个领域的偏倚风险。生成的图通常称为交通灯图，可以通过 `rob_traffic_light` 函数使用 #strong[robvis] 生成。


=== 15.3.1　基础知识

首先，通过运行以下代码来创建使用 ROB2 示例数据集 (`data_rob2`) 的交通灯图：

#r-code("rob_traffic_light(data = data_rob2, \n                  tool = \"ROB2\")")

#fig-block((image("../figures/ch15_ch15-0088_0_unnamed-chunk-483-1.svg", width: 65%),), [图 15.11　偏倚风险交通灯图])


=== 15.3.2　修改绘图

`rob_summary` 函数具有以下参数：

- `data`。包含摘要（域）级别偏倚风险评估的数据框，第一列包含研究详细信息，第二列包含评估的第一个域，最后一列包含分配给每个研究的权重。该函数假设数据包含总体偏倚风险列。例如，ROB2.0数据集将有8列（按顺序1列用于研究细节，5列用于领域级别判断，1列用于总体判断，1列用于权重）。
- `tool`。使用的偏倚风险评估工具。目前支持 RoB2.0 (`"ROB2"`)、`"ROBINS-I"` 和 `"QUADAS-2"`。
- `colour`。用于指定绘图颜色方案的参数。默认为 `"cochrane"`，它使用无处不在的 Cochrane 颜色，同时还提供色盲友好调色板的预设选项 (`"colourblind"`)。
- `psize`。更改“交通灯”点大小的选项。默认为`20`。
- `quiet`。安静地生成情节而不显示它的逻辑选项。默认为`FALSE`。


==== 工具

用于定义您要使用的工具模板的参数。演示了 ROB2 模板，另外两个主要模板 - ROBINS-I 和 QUADAS-2 模板 - 显示如下：

#r-code("rob_traffic_light(data = data_robins, \n                  tool = \"ROBINS-I\")")

#fig-block((image("../figures/ch15_ch15-0098_0_unnamed-chunk-484-1.svg", width: 65%),), [图 15.12　偏倚风险交通灯图])

#r-code("rob_traffic_light(data = data_quadas, \n                  tool = \"QUADAS-2\")")

#fig-block((image("../figures/ch15_ch15-0099_0_unnamed-chunk-485-1.svg", width: 65%),), [图 15.13　偏倚风险交通灯图])


==== 配色方案

#callout("boximportant", [#strong[英式英语拼写]])[
请注意 #strong[颜色] 的非美国英语拼写！
]

两个绘图函数的 `colour` 参数允许用户从两个预定义的颜色方案 `"cochrane"`（默认）或 `"colourblind"` 中进行选择，或者通过提供十六进制代码向量来定义自己的调色板。

例如，要使用预定义的 `"colourblind"` 调色板：

#r-code("rob_traffic_light(data = data_rob2, \n                  tool = \"ROB2\", \n                  colour = \"colourblind\")")

#fig-block((image("../figures/ch15_ch15-0105_0_unnamed-chunk-487-1.svg", width: 65%),), [图 15.14　偏倚风险交通灯图])

并定义您自己的配色方案：

#r-code("rob_traffic_light(data = data_rob2, \n                  tool = \"ROB2\", \n                  colour = c(\"#f442c8\",\"#bef441\",\"#000000\"))")

#fig-block((image("../figures/ch15_ch15-0107_0_unnamed-chunk-488-1.svg", width: 65%),), [图 15.15　偏倚风险交通灯图])

在定义自己的配色方案时，必须确保离散判断的数量（例如“低”、“中”、“高”、“临界”）和指定的颜色数量相同。此外，必须按照偏差风险升序指定颜色（例如“低”到“严重”），第一个十六进制对应于“低”偏差风险。


==== 点大小

有时，当执行了大量偏差风险评估时，生成的交通灯图可能太长而无用。用户可以通过将`rob_traffic_light`函数的`psize`参数修改为较小的数字（默认为`20`）来解决此问题。例如：

#r-code("# Create bigger dataset (18 studies)\nnew_rob2_data <- rbind(data_rob2, data_rob2)\nnew_rob2_data$Study <- paste(\"Study\", seq(1:length(new_rob2_data$Study))) \n\n# Plot bigger dataset, reducing the psize argument from 20 to 8\nrob_traffic_light(data = new_rob2_data, \n                  tool = \"ROB2\", \n                  psize = 8)")

#fig-block((image("../figures/ch15_ch15-0111_0_unnamed-chunk-489-1.svg", width: 45%),), [图 15.16　偏倚风险交通灯图])


== 15.4　“ROB1”通用模板 <rob1-template>


=== 15.4.1　动机

此模板为绘图中包含的域提供了更高的灵活性。它可以处理任意数量的域（参见具有一定数量域的其他工具模板），并使用用户定义的列标题作为结果图中的域标题。


=== 15.4.2　不同数量的域

“ROB1”模板 (`tool = "ROB1"`) 可以处理不同数量的列。它最初是为与 ROB1 评估工具一起使用而设计的，该工具经常添加或删除域。 #strong[虽然此模板可用于呈现使用其他工具（ROB2、QUADAS-2、ROBINS-I）的调整版本执行的评估结果，但我们强烈建议作者不要这样做]。使用其他已发布工具的作者应使用前面章节中介绍的更严格的模板，以确保它们符合指南。


=== 15.4.3　域名

对于前面几节列出的其他工具，包含域级偏倚判断风险的列名称并不重要。例如，它们通常被命名为_D1_、#emph[D2]、_D3_等。但是，使用`"ROB1"`模板时，情况并非如此。

比较 data\_rob2 和 data\_rob1 的列标题（此处水平显示以便于比较）：

#tbl-block([
#set par(first-line-indent: 0pt)
#set text(size: 7.8pt)
#table(columns: 3, stroke: 0.45pt + luma(185), inset: (x: 4.5pt, y: 3.2pt), align: left, table.header(table.cell(align: right, fill: rgb("#eef4f8"))[#strong[编号]], table.cell(fill: rgb("#eef4f8"))[#strong[data\_rob2]], table.cell(fill: rgb("#eef4f8"))[#strong[data\_rob1]]), table.cell(align: right)[1], [研究], [研究], table.cell(align: right)[2], [D1], [随机序列生成。], table.cell(align: right)[3], [D2], [分配.隐藏。], table.cell(align: right)[4], [D3], [参与者和人员的盲法。], table.cell(align: right)[5], [D4], [结果盲化评估], table.cell(align: right)[6], [D5], [不完整的结果数据], table.cell(align: right)[7], [总体], [选择性报告。], table.cell(align: right)[8], [权重], [其他偏差来源。], table.cell(align: right)[9], [.], [总体], table.cell(align: right)[10], [.], [权重])
],
[表 15.1　data\_rob2（左）和 data\_rob1（右）数据集中的列名称比较。])

ROB2 示例数据集中的域列（第 2-6 列）已被赋予任意名称 #emph[D1] - #emph[D5]，因为它们将被工具覆盖以对应于 ROB2 指南给出的正确域标题。

相反，ROB1 示例数据集中的域列（第 2-8 列）被正确标记，因为这些将在 `rob_summary` 和 `rob_traffic_light` 生成的图中使用。

例如，假设我们将“Random.sequence. Generation”列的名称更改为“This is a test”。在 `rob_summary` 图中，第一个栏的标题已更改，而在 `rob_traffic_light` 图中，标题已更新以反映此更改。

#r-code("# Create copy of the data_rob1 dataset \nnew_rob1_data <- data_rob1\n\n# Change the column heading for the first domain\ncolnames(new_rob1_data)[2] <- \"This is a test\"\n\n# Create the summary barplot\nrob_summary(data = new_rob1_data, tool = \"ROB1\")")

#fig-block((image("../figures/ch15_ch15-0124_0_unnamed-chunk-491-1.svg", width: 90%),), [图 15.17　偏倚风险汇总图])

#r-code("# Create the traffic light plot\nrob_traffic_light(data = new_rob1_data, \n                  tool = \"ROB1\")")

#fig-block((image("../figures/ch15_ch15-0125_0_unnamed-chunk-492-1.svg", width: 65%),), [图 15.18　偏倚风险交通灯图])


== 15.5　服装化和保存


=== 15.5.1　#strong[ggplot2] 包

两个 #strong[robvis] 函数（`rob_summary` 和 `rob_traffic_light`）都会生成 `ggplot` 对象，因此可以使用 #strong[ggplot2] 包中的函数进行自定义和保存。使用以下代码加载此包：

#r-code("library(ggplot2)")


=== 15.5.2　修改您的绘图

您可以使用 #strong[ggplot2] 函数对绘图进行一系列后期制作修改。一个有用的例子是向绘图添加标题：

#r-code("# Make sure you have the ggplot2 package installed and loaded\nrob_summary(data_rob2, \"ROB2\") +\n  ggtitle(\"Your custom title\")")

#fig-block((image("../figures/ch15_ch15-0132_0_unnamed-chunk-494-1.svg", width: 90%),), [图 15.19　偏倚风险汇总图])


=== 15.5.3　保存绘图

为了避免绘图出现偏差的风险，我们首先使用 \<- 运算符将其分配给一个对象，然后使用 #strong[ggplot2] 包的 `ggsave` 函数保存它。

保存摘要条形图时，我们建议使用以下代码，并使用默认的高度和宽度值。

#r-code("# Create your plot, and assign it to an object\nrob_barplot <- rob_summary(data_rob2, \"ROB2\")\n\n# Save your plot\nggsave(plot = rob_barplot,        # Plot object to save\n       filename = \"robplot2.png\", # Destination file\n       width = 8,                 # Width of image (recommended)\n       height = 2.41,             # Height of image (recommended)\n       dpi = 1000)                # Resolution of image")

保存红绿灯图时，方法是一样的。但是，`width` 和 `height` 参数没有推荐值，因为随着纳入研究的数量和名称的变化，这些参数的最佳值会因图而异。


=== 15.5.4　以不同格式保存

使用上述功能，只需更改文件名的扩展名（例如从“.png”到“.pdf”）即可将绘图保存为多种格式。可接受的格式包括 .png、.pdf、.tiff 和 .svg#footnote[此格式需要您安装并加载 #strong[svglite] 包：`install.packages("svglite")`； `library(svglite)`.]。

例如，要将上面创建的条形图 (`rob_barplot`) 保存为 PDF：

#r-code("# Save your plot\nggsave(plot = rob_barplot,                  \n       filename = \"robplot2.pdf\", # File extension now \".pdf\"\n       width = 8,                           \n       height = 2.41,                       \n       dpi = 1000)")


== 15.6　Web 应用程序

为了让用户快速探索 robvis 的功能，创建了一个 Web 应用程序，它为 #strong[robvis] 包提供图形界面。

网络应用程序可在#link("https://mcguinlu.shinyapps.io/robvis")[此处]使用。下面介绍了一个简短的指导演练。


=== 15.6.1　登陆页面

#fig-block((image("../figures/ch15_ch15-0146_0_robvis-app-landingpage.svg", width: 90%),), [图 15.20　robvis 在线应用首页])

该页面提供了前面章节中的指南的简明版本，特别是与设置数据集相关的指南。更重要的是，用户可以将每个工具的示例数据集下载为 CSV 文件，并使用它们与应用程序交互并探索其功能。


=== 15.6.2　交通灯绘图页面

单击第二个选项卡将带您进入下面显示的屏幕。

#fig-block((image("../figures/ch15_ch15-0150_0_robvis-app-traffic-light.svg", width: 45%),), [图 15.21　robvis 在线应用交通灯图示例])

此菜单充当`rob_traffic_light` 功能的图形界面：

- 单击“浏览...”并导航到您存储 CSV 文件的位置，上传您的偏差风险汇总表。
- 使用下拉框选择用于执行偏倚风险评估的工具。

基本的交通灯图现在应该出现在窗口的右侧。您可以使用以下选项自定义绘图：

- 选择您要使用的配色方案（“Cochrane”或“色盲友好”）
- 修改点大小（当您希望在单个交通灯图上绘制大量研究时有用）
- 修改文本大小。

一旦您对绘图感到满意，您可以通过选择所需的格式（.png、.jpg、.tiff、.eps）并单击“下载绘图”按钮来下载它。请注意，如果您不首先选择格式，您将收到下载错误。


=== 15.6.3　概要情节页面

单击第三个选项卡将带您进入下面显示的屏幕。

#fig-block((image("../figures/ch15_ch15-0161_0_robvis-app-summary-plot.svg", width: 45%),), [图 15.22　robvis 在线应用汇总图示例])

#strong[此菜单充当`rob_summary` 功能的图形界面：]

- 单击“浏览...”并导航到您存储 CSV 文件的位置，上传您的偏差风险汇总表。
- 使用下拉框选择用于执行偏倚风险评估的工具。

基本加权摘要条形图现在应该出现在窗口的右侧。

#strong[您可以使用以下选项自定义绘图：]

- 选择在创建图形时是否使用权重
- 包含一个表示偏差判断总体风险分布的附加条形
- 选择您希望使用的配色方案（“Cochrane”或“色盲友好”）

与交通灯图选项卡一样，您可以通过选择所需的格式并单击“下载图”按钮来下载图。

#align(right)[#text(fill: accent)[■]]
]
