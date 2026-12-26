#import "../template.typ": *

#[

#counter("chap").update(16)
#counter(math.equation).update(0)
= 第 16 章　报告和再现性 <reporting-reproducibility>

#fig-block((image("../figures/ch16_ch16-0002_reporting.jpg", width: 100%),), none)

在前面的章节中，我们讨论了可用于在 #emph[R] 中进行荟萃分析的各种技术、方法和策略。然而，在实践中，运行统计分析仅占整个荟萃分析“过程”的一小部分。 “在野外”，常见的是：

- 我们在 #emph[R] 代码中发现了一个错误，因此必须通过一些更改来重做部分分析。
- 合作者或审阅者建议使用不同的方法或模型，或进行额外的敏感性分析。
- 我们需要将分析的某些部分委托给我们的一位合作者，并且必须向她发送我们工作的当前状态。
- 我们不得不停止我们的项目工作一段时间，这意味着当我们继续工作时我们已经忘记了很多事情。
- 我们希望与项目合作者分享我们的分析结果，但他们不知道#emph("R")并且没有安装R Studio。

这些只是一些场景，但它们说明了在 #emph[R] 中进行元分析时#strong[可重复的工作流程]对您和与您一起工作的人有益。以可重复性为目标也是#strong[开放科学]实践的基石。完全可重复的荟萃分析使其对其他人尽可能透明地了解我们如何得出结果。

R Studio 是创建可重复工作流程并促进合作的最佳工具。在本章中，我们介绍了三种工具来重现、报告和传播我们的分析：#emph[R] Projects、#strong[R Markdown] 和 #strong[开放科学框架]。


== 16.1　使用 #emph[R] 项目

开始分析的一个好方法是首先在 R Studio 中设置一个 #emph[R] #strong[项目]。 #emph[R] 项目在我们计算机上的文件夹中创建一个新环境。在此文件夹中，保存了分析所需的所有数据和#emph("R")代码。在 #emph[R] 项目中进行分析意味着我们创建的所有对象都会临时保存在项目环境中，并且在下次重新打开它时可以访问。要创建新的#emph("R")项目，我们可以单击R Studio窗口右上角的#strong[R项目]字段，然后单击下拉菜单中的#strong[新建项目...]。

#fig-block((image("../figures/ch16_ch16-0013_0_rproj1_col.png", width: 60%),), [图 16.1　R 项目创建界面])

然后我们在电脑上创建一个#strong[New Directory]，一个新文件夹，它将成为项目的工作目录。

#fig-block((image("../figures/ch16_ch16-0015_0_rproj2_col.png", width: 45%),), [图 16.2　R 项目目录设置界面])

然后，我们点击#strong[新建项目]。

#fig-block((image("../figures/ch16_ch16-0017_0_rproj3_col.png", width: 45%),), [图 16.3　R 项目文件结构界面])

我们将我们的新项目命名为“元分析项目”。项目文件夹将存储在 #strong[~Documents/R] 中。

#fig-block((image("../figures/ch16_ch16-0019_0_rproj4_col.png", width: 45%),), [图 16.4　R 项目加载完成界面])

点击#strong[创建项目]后，#emph[R 项目就设置好了。 R] 项目的一大特点是我们不必对要引用的文件使用#strong[绝对路径]。我们仅使用文件名，或者，如果文件位于（子）文件夹中，则使用文件夹和文件名。假设我们将数据集 #strong[data.xlsx] 存储在子文件夹“data”中。使用 #strong[openxlsx] 包（第 2.4 节），我们可以使用相对路径导入数据集。

#r-code("read_excel(\"data/data.xlsx\")")


== 16.2　使用 R Markdown 编写可重现的报告

#strong[Markdown] 是一种用于文本格式化的简单标记语言。 #strong[R Markdown] @xie2018r#h(0pt) 是 Markdown 的扩展，可以轻松地将纯文本、#emph[R] 代码和 #emph[R] 输出组合到一个文档中。这使得 R Markdown 成为一个非常有用的报告工具。使用 R Markdown，我们可以创建 HTML 或 PDF 文件，其中包含分析中使用的所有代码、代码生成的输出，并且可以添加有关我们在每个分析步骤中所做的操作的详细信息。

在 R Studio 中构建 R Markdown 文件非常容易。我们只需单击 R Studio 窗口左上角带有绿色“加号”的白色符号即可。然后，在下拉菜单中，我们单击 #strong[R Markdown...]。

#v(2.0mm)

#fig-block((image("../figures/ch16_ch16-0026_0_rmd1_col.png", width: 35%),), [图 16.5　R Markdown 文档编辑界面])

#v(2.0mm)

定义新的 R Markdown 文档的名称后，它应该会在 R Studio 窗口的左上角弹出。

#v(2.0mm)

#fig-block((image("../figures/ch16_ch16-0030_0_rmd2_col.png", width: 55%),), [图 16.6　R Markdown 代码块运行界面])

#v(2.0mm)

该文件已经包含一些示例性内容，我们可以删除这些内容，除了前六行：

---
标题：《分析》
作者：“作者姓名”
日期：“2020 年 10 月 16 日”
输出：html\_document
---

这部分就是所谓的#strong[YAML] header。它控制文档的标题、作者、日期和导出格式。我们为文档选择的输出格式是`html_document`，这意味着文档在渲染后将导出为 HTML 页面。

所有 #emph[R Markdown 文档] 均由两部分组成：纯 Markdown 文本和所谓的 #strong[R 块]，以灰色显示。我们不会详细介绍 R Markdown 文档中的文本部分是如何格式化的，但是有一个在线 #link("https://rstudio.com/wp-content/uploads/2015/02/rmarkdown-cheatsheet.pdf")[cheatsheet]，这是开始学习 Markdown 语法的一个很好的资源（这应该只需要大约二十分钟）。另一方面，#emph[R] 代码块仅包含我们通常在控制台中输入的所有代码。通过单击文档右上角的#strong[插入]字段，我们可以添加新的代码块。可以通过单击每个块上方的绿色小三角形来运行该代码。

#v(2.0mm)

#fig-block((image("../figures/ch16_ch16-0037_0_rmd3_col.png", width: 25%),), [图 16.7　R Markdown 文档渲染界面])

#v(2.0mm)

完成文档编写后，我们可以通过单击左上角的 #strong[Knit] 符号将其导出为 HTML、PDF 或 MS Word 文档。这将呈现文档，包括所有文本、代码和输出，并以定义的格式导出。最终文档会自动保存在我们的项目文件夹中。

#v(2.0mm)

#fig-block((image("../figures/ch16_ch16-0041_0_rmd4_col.png", width: 40%),), [图 16.8　R Markdown 输出结果界面])


== 16.3　OSF 存储库 <osf>

#strong[开放科学框架] (#link("https://www.osf.io")[OSF]) 是一个开源在线平台，旨在促进研究中的协作和可重复性。 OSF 包括一个在线#strong[存储库]，研究人员可以在其中存储他们的研究材料以进行协作并使研究过程的所有步骤（更加）透明。 OSF 是开放科学运动的先锋，该运动在过去十年中势头强劲。

我们鼓励所有元分析师通过提供对收集的数据和用于分析的 #emph[R] 代码的开放访问，使他们的研究和分析过程对公众透明。 OSF 是一个很好的工具来做到这一点——默认情况下，您为自己创建的所有存储库都是私有的，由您决定是否公开、何时公开以及公开哪些内容。下面，我们将向您展示如何在#emph("R")中设置OSF存储库、上传和下载文件以及如何添加协作者。


=== 16.3.1　访问令牌

要开始使用 OSF，我们首先必须在 #link("https://osf.io/register")[网站] 上创建一个个人帐户。创建帐户后，我们还必须生成#strong[访问令牌]，以便我们可以使用 #emph[R] 直接操作我们的存储库。要获取访问令牌，我们必须导航到 #strong[配置文件] \> #strong[设置] \> #strong[个人访问令牌]。在那里，我们点击#strong[创建令牌]。

#v(4.0mm)

#fig-block((image("../figures/ch16_ch16-0048_0_osf1_col.png", width: 60%),), [图 16.9　OSF 项目创建界面])

#v(4.0mm)

然后，在 #strong[Scopes] 下，我们选中所有复选框，然后再次单击 #strong[Create token]。之后，我们的个人访问令牌应该出现。我们复制令牌并保存以供以后使用。

#v(4.0mm)

#fig-block((image("../figures/ch16_ch16-0052_0_osf2_col.png", width: 60%),), [图 16.10　OSF 项目设置界面])


=== 16.3.2　#strong[osfr] 包和身份验证

要通过 #emph[R] 直接访问我们的 OSF 存储库，我们可以使用 #strong[osfr] 包 @osfr#h(0pt)。在使用此包的功能之前，我们首先必须使用访问令牌进行身份验证。为此，我们使用 `osf_auth` 函数，为其提供我们刚刚收到的访问令牌（下面显示的令牌是虚构的）：

#r-code("library(osfr)\nosf_auth(\"AtmuMZ3pSuS7tceSMz2NNSAmVDNTzpm2Ud87\")")


=== 16.3.3　存储库设置

使用 #strong[osfr]，我们现在可以使用 #emph[R] 初始化 OSF 存储库。想象一下，我们正在开发一个新的元分析项目，并且希望将数据以及 R Markdown 脚本上传到 OSF 存储库。存储库的名称应该是“元分析项目”。

要创建新存储库，可以使用`osf_create_project` 函数。我们将新的 OSF 存储库保存在 #emph[R] 中，名称为 `meta_analysis_project`。

#v(2.0mm)

#r-code("meta_analysis_project <- osf_create_project(\"Meta-Analysis Project\")")

使用`osf_open`功能，我们可以在线访问新创建的存储库：

#v(2.0mm)

#r-code("osf_open(meta_analysis_project)")

#fig-block((image("../figures/ch16_ch16-0064_0_osf3_col.png", width: 60%),), [图 16.11　OSF 组件与文件管理界面])

现在存储库已创建，我们可以继续向其添加#strong[组件]。在 OSF 中，组件的工作方式类似于计算机上的文件夹。假设我们想要创建两个组件：一个用于我们的数据集，另一个用于我们的 R Markdown 脚本。为此，我们可以使用 `osf_create_component` 函数。我们必须为函数提供 #emph[R] 存储库对象 (`meta_analysis_project`)，然后设置新组件的标题。

#r-code("scripts <- osf_create_component(meta_analysis_project, \n                                title = \"Analysis Scripts\")\ndatasets <- osf_create_component(meta_analysis_project, \n                                 title = \"Datasets\")")

现在当我们进入存储库的在线页面时，我们看到这两个组件已被添加。


=== 16.3.4　上传和下载

要将数据上传到OSF存储库，我们可以使用`osf_upload`函数。该函数要求我们指定要添加文件的组件，以及要上传的文件的路径。假设我们要上传一个名为“Analysis.rmd”的 R Markdown 脚本，该脚本当前保存在我们的 #emph[R] 项目子文件夹“scripts”中。要上传，我们可以使用以下代码：

#r-code("osf_upload(scripts, \"scripts/Analysis.rmd\")")

要查看文件是否已成功上传，我们可以使用`osf_ls_files`函数访问组件的内容。

#r-code("osf_ls_files(scripts)")

#r-output("## # A tibble: 2 x 3\n##   name            id                       meta            \n##   <chr>           <chr>                    <list>          \n## 1 Analysis.rmd    1db74s7bfcf91f0012567572l <named list [3]>")

我们在输出中看到上传成功。要下载文件，我们可以从`osf_ls_files`函数输出中选择一行，并在`osf_download`函数中使用它来将文件下载回我们计算机上的项目文件夹中。

#r-code("osf_download(osf_ls_files(scripts)[1,])")


=== 16.3.5　协作、开放获取和预注册 <pre-registration>

在 OSF 存储库网站上，我们还可以在 #strong[Contributors] 字段下添加协作者。

#fig-block((image("../figures/ch16_ch16-0078_0_osf4_col.png", width: 65%),), [图 16.12　OSF 文件上传界面])

任何时候，都可以通过单击网站右上角的 #strong[公开] 按钮将存储库设为 #strong[公开]。

#fig-block((image("../figures/ch16_ch16-0080_0_osf5.png", width: 40%),), [图 16.13　OSF 仓库页面])

在第 1.4.2 节中，我们讨论了分析计划和预注册是高质量荟萃分析的重要组成部分。 OSF 还可以非常方便地为我们的项目创建可公开访问的预注册。我们只需单击顶部的#strong[注册]按钮，然后创建#strong[新注册]。这将引导我们访问 #strong[OSF 注册中心] 网站，在这里我们可以提供有关我们计划研究的详细信息，包括我们的分析计划。

#v(2.0mm)

#fig-block((image("../figures/ch16_ch16-0083_0_osf6_col.png", width: 57%),), [图 16.14　OSF 项目协作与版本界面])

指定所有必需的详细信息后，即可注册研究。这将创建一个可以通过唯一 ID 访问的寄存器条目（例如 #strong[osf.io/q2jp7]）。注册完成后，将无法再更改规定的检索计划、假设和/或分析策略。

#align(right)[#text(fill: accent)[■]]
]
