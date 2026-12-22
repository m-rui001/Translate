#import "../template.typ": *


= 第 2 章　初识 R <discovering-R>

#fig-block((image("../figures/ch02_ch02-0002_discover.jpg", width: 100%),), none)

在本章中，我们将开启探索 #emph[R] 世界的旅程。也许这是你第一次接触编程，你可能会感到有些紧张。这可以理解，但完全不必担心。在过去二十年里，世界各地成千上万聪明的人贡献了各种方法，让 #emph[R] 用户的工作变得更加轻松便捷。我们还将认识一款功能极为强大的计算机程序，借助它，编写和运行 #emph[R] 代码会省事得多。

尽管如此，与你以前可能用过的其他数据分析软件相比，使用 #emph[R] 仍然更难一些。#emph[R] 社区最重要的人物之一 Hadley Wickham 曾强调，#emph[R] 与基于#strong[图形用户界面]（GUI）的统计软件有着根本的不同 @grolemund2014hands[前言]#h(0pt)。GUI 让你只需点击几个按钮就能完成数据分析，但你最终只能局限于开发者认为重要的那些功能。

而 #emph[R] 则没有这些限制，但可能需要更多的背景知识。和任何语言一样，#emph[R] 需要学习，也需要通过练习才能成为熟练用户。挫败感是这一过程中令人不快、却又自然而然的一部分。在前言中，你可以找到一整节内容，我们在其中介绍了几种遇到困难时的应对方法。

我们想向你保证，学习 #emph[R] #strong[确实]值得。#emph[R] 是用途最广泛、功能最全面、使用最频繁的统计编程语言。#emph[R] 社区每年都在迅速壮大，#emph[R] 的魅力之大，甚至连《纽约时报》都认为它具有新闻价值而对其进行了报道 @vance2009data#h(0pt)。

无论你是在学术界还是在企业工作，你在 #emph[R] 中能做的事情常常会让旁人觉得像是一种超能力。但只要付出一些时间和努力，这种超能力人人都能学会。话虽如此，是时候开始行动了。


== 2.1　安装 #emph[R] 和 R Studio <install-R>

在开始之前，我们必须先下载并准备好一个计算机程序，让我们能够以便捷的方式使用 #emph[R] 进行统计分析。就目前而言，最好的选择可能是 #link("https://rstudio.com/")[#strong[R Studio]]。这个程序为我们提供了一个用户界面，使我们能够更轻松地处理数据、包和输出结果。最棒的是，R Studio 完全免费，随时都可以从互联网上下载。最近，R Studio 还#link("https://rstudio.cloud/")[发布了]一个在线版本，可以通过网页浏览器为你提供基本相同的界面和功能。不过，本书将重点介绍直接安装在电脑上的 R Studio 版本。

#callout("boxinfo", [提示])[
在本章中，我们将重点介绍如何#strong[在计算机上]安装#strong[ #emph[R] 和 R Studio。如果您已经在计算机上安装了 R Studio，并且您是经验丰富的 #emph[R] 用户，]这些对您来说可能都不陌生。那么你可以跳过这一章。如果您以前从未使用过#emph("R")，请耐心等待。
]

下面让我们逐步完成设置 #emph[R] 和 R Studio 的必要步骤，为我们的首次编码尝试做好准备。

+ R Studio 是一个让我们能够轻松编写和运行 #emph[R] 代码的界面。但 R Studio 并不等同于 #emph[R]，它要求你的电脑上已经安装了 #emph[R] 软件。因此，我们首先要安装最新版本的 #emph[R]。与 R Studio 一样，#emph[R] 也完全免费，可以从 #strong[Comprehensive `R` Archive Network]（即 CRAN）网站下载。你需要下载哪种类型的 #emph[R]，取决于你使用的是 #link("https://cran.r-project.org/bin/windows/base/")[Windows PC] 还是 #link("https://cran.r-project.org/bin/macosx/")[Mac]。关于 #emph[R] 的一个重要细节是它的#strong[版本]。#emph[R] 会定期更新，也就是说会有新版本发布。当你的 #emph[R] 版本过于陈旧时，可能会出现某些功能无法正常使用的情况。因此，建议定期更新 #emph[R] 版本，比如大约每年通过重新安装 #emph[R] 来更新一次。本书使用的是 #emph[R] 4.0.3 版本。等你安装 #emph[R] 时，可能已经有更高的版本可用，建议始终安装最新版本。
+ 下载并安装好 #emph[R] 之后，你就可以从 #link("https://rstudio.com/products/rstudio/download/")[R Studio 网站]下载"R Studio Desktop"。R Studio 也有一些需要购买许可证的版本，但我们的目的完全不需要这些。只需下载并安装免费版的 R Studio Desktop 即可。
+ 第一次打开 RStudio 时，界面看起来很可能与 图 2.1 中所示相差无几。RStudio 中有三个窗格。右上角是 #strong[Environment]（环境）窗格，其中显示我们在 #emph[R] 内部定义（即保存）的对象。右下角是 #strong[Files, Plots, Packages and Help]（文件、绘图、包和帮助）窗格。这个窗格有多种用途，例如显示电脑中的文件、展示图形和已安装的包，以及访问帮助页面。不过，RStudio 的核心在左侧，也就是 #strong[Console]（控制台）。所有 #emph[R] 代码都在控制台中输入并运行。

#fig-block((image("../figures/ch02_ch02-0016_0_rstudio_1_col_sep.png", width: 100%),), [图 2.1　RStudio 中的窗格。])

+ RStudio 中还有第四个窗格，它在初始状态下通常不会显示，这就是 #strong[source]（源代码编辑器）窗格。点击菜单栏中的 #strong[File] \> #strong[New File] \> #strong[R Script] 即可打开 source 窗格。此时左上角会打开一个新窗格，其中包含一个空的 #emph[R] #strong[脚本]（script）。#emph[R] 脚本是将代码集中存放在一处的好方法；你还可以将其保存为扩展名为 “.R” 的文件（例如 #strong[myscript.R]）存储在电脑上。要运行 #emph[R] 脚本中的代码，先用光标拖选所有相关行，然后点击右侧的 “Run” 按钮。代码随后会被发送到控制台中进行求值。相应的快捷键是 Ctrl + R（Windows）或 Cmd + R（Mac）。


== 2.2　包 <packages>

现在，我们将使用 #emph[R] 代码安装几个#strong[包]。包是 #emph[R] 功能如此强大的主要原因之一。借助包，世界各地的专家可以开发出各种#strong[函数]集合，供他人下载后在 #emph[R] 中使用。函数是 #emph[R] 的核心要素；通过函数，我们可以执行某种预先定义好的操作，操作对象通常是我们自己的数据。

函数的数学表达形式 $f(x)$ 与 #emph[R] 中函数的定义方式之间存在对应关系。在 #emph[R] 中，函数的写法是：先写出函数名，后面跟上括号，括号中包含该函数的输入和/或相关设定（即所谓的#strong[参数]）。

假设我们想知道 9 的平方根是多少。在 #emph[R] 中，我们可以使用 `sqrt` 函数来计算。只需将 `9` 作为输入提供给该函数，就能得到结果。你可以自己试一试：在控制台中小箭头（`>`）的后面输入 `sqrt(9)`，然后按下回车键。让我们看看会发生什么。

#r-code("sqrt(9)")

我们现在收到了来自 #emph[R] 的第一个#strong[输出]。它告诉我们 9 的平方根是 3。尽管 #emph[R] 中还有比这复杂得多的函数，但它们都遵循同一个原则：你向函数提供其所需的参数信息，函数利用这些信息进行计算，最终向你输出结果。

在 #emph[R] 中，我们同样使用一个名为 `install.packages` 的函数来#strong[安装包]。我们只需告诉这个函数想要安装的包的名称即可。目前，有三个包需要安装，因为它们在后面会派上用场。

- #strong[{tidyverse}]。#strong[{tidyverse}] 包 @tidyverse#h(0pt) 并不是单个包，而实际上是一组包的集合，这些包让在 #emph[R] 中操作和可视化数据变得十分容易。当我们安装 #strong[{tidyverse}] 包时，会同时获得 #strong[{ggplot2}]、#strong[{dplyr}]、#strong[{tidyr}]、#strong[{readr}]、#strong[{purrr}]、#strong[{stringr}] 和 #strong[{forcats}] 这些包。tidyverse 中包含的函数近年来在 #emph[R] 社区中变得非常流行，被众多研究者、程序员和数据科学家所使用。如果你想进一步了解 tidyverse，可以访问其#link("https://www.tidyverse.org/")[网站]。
- #strong[{meta}]。这个包包含一些函数，可以轻松运行不同类型的元分析 @meta#h(0pt)。在本指南中，我们将主要使用这个包，因为它易于使用、文档完善，而且功能非常多样。关于 #strong[{meta}] 包的更多信息，可以在其#link("http://www.imbi.uni-freiburg.de/lehre/lehrbuecher/meta-analysis-with-r")[网站]上找到。
- #strong[{metafor}]。#strong[{metafor}] 包 @urviecht#h(0pt) 同样专用于开展元分析，就功能而言堪称真正的强大工具。由于我们会在后面的章节中不时用到这个包，而且 #strong[{meta}] 包在许多应用中也会调用 #strong[{metafor}]，因此最好将其安装。#strong[{metafor}] 包还针对各种元分析相关主题提供了出色的#link("http://www.metafor-project.org/doku.php/metafor")[文档]。

`install.packages` 函数只需要我们将想要安装的包的名称作为输入。逐个安装这些包，我们的代码应该如下所示：

#r-code("install.packages(\"tidyverse\")\ninstall.packages(\"meta\")\ninstall.packages(\"metafor\")")

只需将上面的代码输入控制台，然后按 Enter 键即可开始安装（见 图 2.1）。

#fig-block((image("../figures/ch02_ch02-0031_0_rstudio_2_col.png", width: 75%),), [图 2.2　安装包。])

#callout("boximportant", [重要提示])[
不要忘记将包名放入#strong[引号]中（`""`），否则会出现错误信息。
]

按下回车键后，#emph[R] 就会开始安装该包，并输出一些有关安装进度的信息。当 `install.packages` 函数运行完毕后，这个包就可以使用了。已安装的包会被添加到 #emph[R] 的#strong[系统库]中。该系统库可以在 RStudio 界面左下角的 #strong[Packages] 窗格中访问。每当我们想使用某个已安装的包时，都可以使用 `library` 函数将其从库中加载。让我们来试一试，加载 #strong[{tidyverse}] 包。

#r-code("library(tidyverse)")


== 2.3　#strong[{dmetar}] 包 <dmetar>

在本指南中，我们希望让作为研究者的您能够尽可能轻松便捷地开展元分析。尽管有 #strong[{meta}] 和 #strong[{metafor}] 这样出色的包可以替您完成大部分繁重的工作，但元分析中仍有一些我们认为十分重要的方面，目前在 #emph[R] 中还不太容易实现，尤其是当您没有编程或统计学背景时。

为了填补这一空白，我们开发了 #strong[{dmetar}] 包，作为本书的配套 #emph[R] 包。#strong[{dmetar}] 包有自己的文档，可以#link("https://dmetar.protectlab.org/")[在线]查阅。#strong[{dmetar}] 包中的函数为 #strong[{meta}] 和 #strong[{metafor}] 包（以及其他一些更高级的包）提供了额外的功能，我们会在本指南中频繁使用这些包。#strong[{dmetar}] 包中包含的大多数函数，以及它们如何改善您的元分析工作流程，都将在全书各章节中详细介绍。我们在本指南中使用的大多数示例数据集也包含在 #strong[{dmetar}] 中。

#callout("boxinfo", [提示])[
尽管我们强烈建议安装 #strong[{dmetar}] 包，但要完成本指南的学习，#strong[并非必须]安装该包。对于该包中的每个函数，我们也会提供相应的源代码，您可以用它将这些函数保存到自己的计算机上；同时还会提供这些函数所依赖的其他 #emph[R] 包。对于包中包含的数据集，我们也会提供补充下载链接。

不过，事先安装 #strong[{dmetar}] 包要方便得多，因为这样可以将所有函数和数据集预先安装到您的计算机上。
]

要安装 #strong[{dmetar}] 包，您计算机上的 #emph[R] 版本必须为 3.6 或更高。如果您最近（重新）安装过 #emph[R]，那么很可能已经满足这一要求。要检查您的 #emph[R] 版本是否足够新，可以将这行代码粘贴到控制台（Console）中，然后按回车键。

#r-code("R.Version()$version.string")

这将显示你当前使用的 #emph[R] 版本。如果 #emph[R] 版本低于 3.6，你就必须对其进行更新。互联网上有一些不错的#link("https://www.linkedin.com/pulse/3-methods-update-r-rstudio-windows-mac-woratana-ngarmtrakulchol/")[博客文章]，提供了关于如何更新的指导。

如果你想安装 #strong[{dmetar}]，首先需要在电脑上安装好另一个包。这个包叫作 #strong[{devtools}]。因此，如果你的电脑上还没有 #strong[{devtools}]，可以按照我们之前的方法安装它。

#r-code("install.packages(\"devtools\")")

然后，你就可以使用下面这行代码来安装 #strong[{dmetar}]：

#r-code("devtools::install_github(\"MathiasHarrer/dmetar\")")

这将启动安装过程。安装可能需要一些时间，因为要让 #strong[{dmetar}] 包正常运行，还必须同时安装其他几个包。在安装过程中，安装管理器可能会询问你是否要更新电脑上已有的 #emph[R] 包。输出可能类似于下面这样：

#r-output("## These packages have more recent versions available.\n## Which would you like to update?\n## \n## 1: All                          \n## 2: CRAN packages only            \n## 3: None                          \n## 4: ggpubr (0.2.2 -> 0.2.3) [CRAN]\n## 5: zip    (2.0.3 -> 2.0.4) [CRAN]\n## \n## Enter one or more numbers, or an empty line to skip updates:")

当你看到这条消息时，最好告诉安装管理器不要更新任何包。在我们的示例中，这意味着将 `3` 粘贴到控制台中，然后按回车键。同样，当安装管理器提出以下问题时：

#r-output("## There are binary versions available but the source versions are later:\n##  \n##  [...]\n##  \n##   Do you want to install from sources the package which needs compilation?\n##   y/n:")

最好选择 `n`（no，即“否”）。如果采用这种策略时安装失败（也就是说你得到了一个 `Error`），请再次运行安装，但这次要更新所有包。

在撰写本书和开发该包的过程中，我们已确保每个人都能无误地安装它。尽管如此，该包在第一次尝试安装时仍有可能会失败。如果安装问题依然存在，你可以查看本书前言中的“联系我们”部分。


== 2.4　数据准备与导入 <data-prep-R>

本章将介绍如何使用 RStudio 将数据导入 #emph[R]。数据准备有时可能既繁琐又累人，但它却是后续所有步骤的基石。因此，在继续下一步之前，我们必须格外注意把数据整理成正确的格式。

通常，导入 #emph[R] 的数据会先存储在 #strong[Microsoft Excel] 电子表格中。我们建议将数据保存在 Excel 里，因为这样可以让导入变得非常简单。在 #emph[Excel] 中准备数据时，有一些“该做与不该做”的事项。

- 电子表格中各列的命名方式非常重要。如果你已经在 #emph[Excel] 中为工作表的各列取好了恰当的名称，之后便能节省大量时间，因为无需再用 #emph[R] 对数据进行转换。所谓给电子表格的列“命名”，只是把变量名写在该列的第一行；随后 #emph[R] 便会自动识别出这是列名。
- 列名中不应包含任何空格。如果需要在列名中分隔两个单词，可以使用下划线或点号（例如 “column\_name”）。
- 各列在 #emph[Excel] 电子表格中的排列顺序#strong[并不]重要，只需正确标注列名即可。
- 同样也#strong[没有]必要以任何方式对列进行格式设置。只要在工作表的第一行输入列名，#emph[R] 就会自动将其识别为列名。
- 还有一点需要知道：导入过程可能会使 ä、ü、ö、á、é、ê 等特殊字符发生变形。在继续之前，你或许应该先把它们转换成“普通”字母。
- 请确保你的 #emph[Excel] 文件只包含一个工作表。
- 如果您有一个或多个曾经包含过数据的空行或空列，请务必将这些列/行彻底删除，因为 #emph[R] 可能会认为这些列中包含（缺失）数据，从而将它们一并导入。

让我们从一个示例数据集开始。假设您计划开展一项关于自杀预防项目的元分析。您在研究中想要关注的结局是自杀意念的严重程度（即个体在多大程度上想到、考虑或计划结束自己的生命），通过问卷进行评估。您已经完成了研究检索和数据提取，现在想要将您的元分析数据导入 #emph[R]。

因此，接下来的任务是准备一个包含所有相关数据的 #emph[Excel] 表格。表 2.1 展示了我们要导入的全部数据。该表的第一行还根据我们上面列出的规则，显示了如何在 #emph[Excel] 文件中为各列命名。可以看到，该电子表格将每项研究列在一行中。对于每项研究，均包含干预组和对照组的样本量（$n$）、均数和标准差（$ "SD" $）。这就是计算效应量所需的结局数据，我们将在 第 3 章 中对此进行详细介绍。接下来的三列包含我们稍后想在元分析中分析的变量。

我们已经为您准备了一个名为 #strong["SuicidePrevention.xlsx"] 的 #emph[Excel] 文件，其中恰好包含这些数据。该文件可以从#link("https://protectlab.org/en/datasets/suicide-prevention/")[互联网]下载。

#tbl-block([
#set par(first-line-indent: 0pt)
#set text(size: 8.4pt)
#table(columns: 10, stroke: 0.45pt + luma(185), inset: (x: 4.5pt, y: 3.2pt), align: left, table.header(table.cell(fill: rgb("#eef4f8"))[#strong[‘作者’]], table.cell(fill: rgb("#eef4f8"))[#strong[‘n.e’]], table.cell(fill: rgb("#eef4f8"))[#strong[‘mean.e’]], table.cell(fill: rgb("#eef4f8"))[#strong[‘sd.e’]], table.cell(fill: rgb("#eef4f8"))[#strong[‘n.c’]], table.cell(fill: rgb("#eef4f8"))[#strong[‘mean.c’]], table.cell(fill: rgb("#eef4f8"))[#strong[‘sd.c’]], table.cell(fill: rgb("#eef4f8"))[#strong[‘pubyear’]], table.cell(fill: rgb("#eef4f8"))[#strong[‘年龄组’]], table.cell(fill: rgb("#eef4f8"))[#strong[‘控制’]], table.cell(fill: rgb("#eef4f8"))[#strong[#h(0.2em)]], table.cell(colspan: 3, fill: rgb("#eef4f8"))[#strong[干预组]], table.cell(colspan: 3, fill: rgb("#eef4f8"))[#strong[对照组]], table.cell(colspan: 3, fill: rgb("#eef4f8"))[#strong[子组]], table.cell(fill: rgb("#eef4f8"))[#strong[作者]], table.cell(fill: rgb("#eef4f8"))[#strong[N]], table.cell(fill: rgb("#eef4f8"))[#strong[平均值]], table.cell(fill: rgb("#eef4f8"))[#strong[SD]], table.cell(fill: rgb("#eef4f8"))[#strong[N]], table.cell(fill: rgb("#eef4f8"))[#strong[平均值]], table.cell(fill: rgb("#eef4f8"))[#strong[SD]], table.cell(fill: rgb("#eef4f8"))[#strong[年份]], table.cell(fill: rgb("#eef4f8"))[#strong[年龄组]], table.cell(fill: rgb("#eef4f8"))[#strong[对照组]]), [Berry 等人。], [90], [14.98], [3.29], [95], [15.54], [4.41], [2006], [一般], [WLC], [DeVries 等人。], [77], [16.21], [5.35], [69], [20.13], [7.43], [2019], [老年人], [无干预], [Fleming 等人。], [30], [3.01], [0.87], [30], [3.13], [1.23], [2006], [一般], [无干预], [Hunt & Burke], [64], [19.32], [6.41], [65], [20.22], [7.62], [2011], [一般], [WLC], [McCarthy 等人。], [50], [4.54], [2.75], [50], [5.61], [2.66], [1997], [一般], [WLC], […], […], […], […], […], […], […], […], […], […])
],
[表 2.1　自杀预防数据集。])

要在 RStudio 中导入我们的 #emph[Excel] 文件，首先必须设置一个#strong[工作目录]。工作目录是您计算机上的一个文件夹，#emph[R] 可以从中读取数据，输出也会保存在其中。要设置工作目录，您首先需要在计算机上创建一个文件夹，用于保存您的所有元分析数据和结果。您还应该将我们要导入的 #strong["SuicidePrevention.xlsx"] 文件保存在该文件夹中。

然后启动 RStudio，并在左下角的 #strong[Files] 窗格中打开您新建的文件夹。打开文件夹后，您刚保存在其中的 #emph[Excel] 文件应该会显示出来。接着，点击该窗格顶部的小齿轮图标，然后在弹出菜单中点击 #strong[Set as working directory]（设为工作目录），即可将此文件夹设置为工作目录。这样，当前打开的文件夹就会成为工作目录。

#fig-block((image("../figures/ch02_ch02-0071_0_wd_col_sep.png", width: 100%),), [图 2.3　设置工作目录；数据集已加载到 R 环境中。])

现在我们可以继续将数据导入 #emph[R] 了。在 #strong[Files] 窗格中，只需点击 #strong["SuicidePrevention.xlsx"] 文件，然后点击 #strong[Import Dataset...]。这时会弹出一个导入助手，同时还会加载数据预览。这一步有时比较耗时，因此如果愿意，可以跳过这一步，直接点击 #strong[Import]。

随后，你的数据集就会以 `SuicidePrevention` 这个名称显示在右上方的 #strong[Environment] 窗格中。这表明数据已经加载完毕，可以被 #emph[R] 代码使用了。像我们刚刚导入的这种表格型数据集，在 #emph[R] 中被称为#strong[数据框]（`data.frame`）。数据框就是由列和行组成的数据集，就像我们刚刚导入的 #emph[Excel] 电子表格一样。

#callout("boxinfo", [#strong[{openxlsx}]])[
#v(4.0mm)

也可以直接通过代码来导入数据文件。为此可以使用一个很不错的包，叫做 #strong[{openxslx}] @openxlsx#h(0pt)。与所有 #emph[R] 包一样，必须先安装它。然后就可以使用 `read.xlsx` 函数来导入 #emph[Excel] 工作表。

#v(2.0mm)

如果文件已保存在你的工作目录中，只需向该函数提供文件名，并将导入的数据赋值给 #emph[R] 中的一个对象即可。例如，如果我们想让数据集在 #emph[R] 中命名为 `data`，可以使用以下代码：

`library(openxlsx)` `data <- read.xlsx("SuicidePrevention.xlsx")`
]


== 2.5　数据操作 <data-manip-R>

既然我们已经使用 RStudio 导入了第一个数据集，接下来就让我们对它做一些操作。#strong[数据整理]（data wrangling），指的是对数据进行转换，使其能够用于进一步的分析，它是所有数据分析工作中不可或缺的一部分。有些职业（比如数据科学家）会把大部分时间花在将原始的、“不整洁”的数据转化为“整洁”的数据集上。#strong[{tidyverse}] 中的函数为数据整理提供了一个极佳的工具箱。如果你还没有从库中加载这个包，那么为了接下来的示例，现在就应该先加载它。

#r-code("library(tidyverse)")


=== 2.5.1　类别转换 <class-conversion>

首先，我们应该看一眼上一章导入的 `SuicidePrevention` 数据集。为此，我们可以使用 #strong[{tidyverse}] 提供的 `glimpse` 函数。

#r-code("glimpse(SuicidePrevention)")

我们可以看到，它给出了数据集中每一列所存储数据类型的详细信息。不同的缩写代表不同的数据类型。在 #emph[R] 中，它们被称为#strong[类]（classes）。

- `<num>` 代表#strong[数值型]（numeric）。这是指所有以数字形式存储的数据（例如 1.02）。
- `<chr>` 代表#strong[字符型]（character）。这是指所有以文字形式存储的数据。
- `<log>` 代表#strong[逻辑型]（logical）。这类变量是二元的，也就是说，它们表示某个条件要么为 `TRUE`，要么为 `FALSE`。
- `<factor>` 代表#strong[因子]（factor）。因子以数字形式存储，每个数字代表变量的一个不同水平。一个变量可能的因子水平可以是 1 = "low"、2 = "medium"、3 = "high"。

我们也可以使用 `class` 函数来查看某一列的类。要直接访问数据框中的某一列，可以在数据框名称后面加上 `$` 运算符，再接上列名。我们来实际操作一下。首先，我们让 #emph[R] 显示 `n.e` 列中包含的数据。之后，我们查看这一列的类。

#r-code("SuicidePrevention$n.e\n\nclass(SuicidePrevention$n.e)")

可以看到，包含干预组样本量的 `n.e` 列的类是 `character`。但等等，这是一个错误的类！在导入时，这一列被错误地判定为 `character` 变量，而它实际上应该属于 `numeric` 类。这会对后续的分析步骤产生影响。例如，如果我们想计算平均样本量，就会得到如下警告：

#r-code("mean(SuicidePrevention$n.e)")

要使数据集可用，我们通常需要先将各列转换为正确的类。为此，我们可以使用一组都以 "`as.`" 开头的函数：`as.numeric`、`as.character`、`as.logical` 和 `as.factor`。下面我们来看几个例子。

在前面 `glimpse` 函数的输出结果中，我们可以看到有几列被赋予了 `character` 类，而它们本应是 `numeric` 类。这涉及 `n.e`、`mean.e`、`sd.e`、`mean.c` 和 `sd.c` 这几列。我们还可以看到，发表年份 `pubyear` 的类是 `<dbl>`。它代表#strong[双精度型]（double），意思是这一列是一个数值向量。在 #emph[R] 中，`double` 和 `numeric` 都被用来指代数值型数据类型，这是一种历史遗留的异常现象。不过，这通常不会产生任何实际影响。

然而，我们的数据集中有些数值被编码成了#strong[字符]，这会在后续处理中带来问题，因此我们应该使用 `as.numeric` 函数来更改其类别。我们将想要更改的列提供给该函数，然后使用#strong[赋值运算符]（`<-`）将输出保存回原来的位置。由此得到以下代码。

#r-code("SuicidePrevention$n.e <- as.numeric(SuicidePrevention$n.e)\nSuicidePrevention$mean.e <- as.numeric(SuicidePrevention$mean.e)\nSuicidePrevention$sd.e <- as.numeric(SuicidePrevention$sd.e)\nSuicidePrevention$n.c <- as.numeric(SuicidePrevention$n.c)\nSuicidePrevention$mean.c <- as.numeric(SuicidePrevention$mean.c)\nSuicidePrevention$sd.c <- as.numeric(SuicidePrevention$sd.c)\nSuicidePrevention$n.c <- as.numeric(SuicidePrevention$n.c)")

从 `glimpse` 的输出中我们还可以看到，数据中的亚组 `age_group` 和 `control` 被编码成了字符。但实际上，更合适的做法是将它们编码为因子，每个因子各包含两个因子水平。我们可以使用 `as.factor` 函数来更改其类别。

#r-code("SuicidePrevention$age_group <- as.factor(SuicidePrevention$age_group)\nSuicidePrevention$control <- as.factor(SuicidePrevention$control)")

使用 `levels` 和 `nlevels` 函数，我们还可以查看因子的标签以及因子中水平的数量。

#r-code("levels(SuicidePrevention$age_group)\nnlevels(SuicidePrevention$age_group)")

我们还可以使用 `levels` 函数来更改因子标签的名称。我们只需为原始标签赋予新名称即可。在 #emph[R] 中要做到这一点，需要使用#strong[拼接]（concatenate）函数，即 `c` 函数。该函数可以将两个或多个单词或数字连接在一起，生成一个元素。让我们来试一试。

#r-code("new.factor.levels <- c(\"gen\", \"older\")\nnew.factor.levels")

很好。现在我们可以使用新创建的 `new.factor.levels` 对象，并将其赋值给 `age_group` 列的因子标签。

#r-code("levels(SuicidePrevention$age_group) <- new.factor.levels")

让我们检查一下重命名是否成功。

#r-code("SuicidePrevention$age_group")

我们也可以使用 `as.logical` 来创建逻辑值。假设我们想对 `pubyear` 列进行重新编码，使其只显示某项研究是否在 2009 年之后发表。为此，我们需要通过代码定义一个是/否规则。我们可以使用“大于或等于”运算符 `>=` 来实现这一点，然后将其作为 `as.logical` 函数的输入。

#r-code("SuicidePrevention$pubyear\nas.logical(SuicidePrevention$pubyear >= 2010)")

可以看到，这样会根据发表年份是否大于或等于 2010，将 `pubyear` 中的每个元素编码为 `TRUE` 或 `FALSE`。


=== 2.5.2　数据切片 <data-slicing>

在 #emph[R] 中，有多种方法可以从数据框中提取子集。我们已经介绍过其中一种，即 `$` 运算符，它可以用来提取列。从数据集中提取切片（slice）的一种更通用的方法是使用方括号。使用方括号时需要遵循的一般形式是 `data.frame[rows, columns]`。我们总是可以按照行和列在数据集中所处的序号来提取它们。例如，我们可以使用下面的代码来提取数据框第二行中的数据。

#r-code("SuicidePrevention[2,]")

我们还可以更加具体，告诉 #emph[R] 我们只想要第二行第一列中的信息。

#r-code("SuicidePrevention[2, 1]")

要选择特定的切片，我们需要再次使用 concatenate（`c`）函数。例如，如果我们想提取第 2 行和第 3 行以及第 4 列和第 6 列，可以使用以下代码。

#r-code("SuicidePrevention[c(2,3), c(4,6)]")

通常只能按序号来选择行；但对于列来说，除了序号之外，也可以提供列的#strong[名称]。

#r-code("SuicidePrevention[, c(\"author\", \"control\")]")

另一种方法是根据行的取值来#strong[筛选]（filter）数据集。我们可以使用 `filter` 函数来实现。在该函数中，我们需要指定数据集的名称以及筛选逻辑。一个比较简单的例子是筛选出所有 `n.e` 小于或等于 50 的研究。

#r-code("filter(SuicidePrevention, n.e <= 50)")

但也可以按名称进行筛选。假设我们想提取作者为 #strong[Meijer] 和 #strong[Zaytsev] 的研究。为此，我们需要使用 `%in%` 运算符和 concatenate 函数来定义筛选逻辑。

#r-code("filter(SuicidePrevention, author %in% c(\"Meijer et al.\",\n                                        \"Zaytsev et al.\"))")

相反，我们也可以通过在过滤逻辑前面加上感叹号来提取除 #strong[Meijer] 和 #strong[Zaytsev] 的研究之外的所有研究。

#r-code("filter(SuicidePrevention, !author %in% c(\"Meijer et al.\", \n                                         \"Zaytsev et al.\"))")


=== 2.5.3　数据转换 <data-transform>

当然，我们也可以更改 #emph[R] 数据框中的特定取值，或者对其进行扩展。要更改保存在 #emph[R] 内部的数据，我们必须使用#strong[赋值运算符]（assignment operator）。让我们运用之前学到的数据切片知识，来更改数据集中的某个特定取值。假设我们犯了一个错误：#strong[DeVries et al.] 这项研究的发表年份被误记为 2019 年，而实际上应该是 2018 年。我们可以先对数据集进行相应的切片，然后赋以新值来更改这个取值。请记住，#strong[DeVries et al.] 的结果记录在数据集的第二行中。

#r-code("SuicidePrevention[2, \"pubyear\"] <- 2018\nSuicidePrevention[2, \"pubyear\"]")

#r-output("## [1] 2018")

也可以一次修改多个值。例如，如果想给数据集中每个干预组的均值都加上 5，我们可以用下面的代码来实现。

#r-code("SuicidePrevention$mean.e + 5")

我们还可以使用两列或更多列进行计算。一个具有实际意义的例子是：我们可能想为每项研究计算干预组均值与对照组均值之间的#strong[均数差]。与其他编程语言相比，这在 #emph[R] 中简单得出奇。

#r-code("SuicidePrevention$mean.e - SuicidePrevention$mean.c")

如你所见，这一操作会取每项研究的干预组均值，然后减去对照组均值，每次都使用同一行的值。假设我们稍后想使用这个均数差，那么就需要把它保存为一个名为 `md` 的额外对象，并将其作为新的一列添加到我们的 `SuicidePrevention` 数据框中。借助赋值运算符，这两件事都很容易做到。

#r-code("md <- SuicidePrevention$mean.e - SuicidePrevention$mean.c\n\nSuicidePrevention$md <- SuicidePrevention$mean.e - \n                            SuicidePrevention$mean.c")

最后要向大家介绍的是#strong[管道运算符]。在 #emph[R] 中，管道写作 `%>%`。管道的本质在于，它让我们能够把函数应用于某个对象，而不必在函数调用中直接写出对象名称。我们只需用管道运算符把对象和函数连接起来即可。来看一个简单的例子：如果想计算对照组样本量的均值，我们可以像下面这样结合使用 `mean` 函数和管道运算符：

#r-code("SuicidePrevention$n.c %>% mean()")

诚然，在这个例子中，很难看出这种管道能带来什么额外的好处。管道的独特优势在于，它允许我们把许多函数#strong[串联]在一起。假设我们想知道对照组平均样本量的平方根，但只针对 2009 年之后发表的研究。有了管道，我们就能方便地一步完成。

#r-code("SuicidePrevention %>% \n  filter(pubyear > 2009) %>% \n  pull(n.c) %>% \n  mean() %>% \n  sqrt()")

在这个管道中，我们用到了一个之前尚未介绍的函数，即 `pull` 函数。该函数可以视为 `$` 运算符在管道中的等价形式。它只是把我们在函数中指定的变量“提取”出来，以便将其继续传递给管道的下一部分。

#callout("boxinfo", [#strong[查阅 #emph[R] 文档]])[
#v(2.0mm)

#emph[R] 中的许多函数都需要若干参数，我们不可能记住所有函数的正确用法。所幸，我们也无需把每个函数的用法都牢记于心。R Studio 让我们能够轻松访问 #emph[R] 文档，其中每个函数都有一个详细的说明页面。

查找函数文档页面有两种方法。第一种是打开 RStudio 左下角的 #strong[Help]（帮助）面板，然后使用搜索栏查找某个特定函数的相关信息。更便捷的方法是直接在控制台中运行 `?` 加上函数名，例如 `?mean`。这样就会自动打开该函数的文档条目。

函数的 #emph[R] 文档通常至少包含 #strong[Usage]（用法）、#strong[Arguments]（参数）和 #strong[Examples]（示例）几个部分。其中，#strong[Arguments] 和 #strong[Examples] 部分对于理解函数的使用方法往往特别有帮助。
]


=== 2.5.4　保存数据 <saving-data>

当我们对数据完成转换并将其保存在 #emph[R] 内部之后，总需要在某个时候将其#strong[导出]。保存 #emph[R] 数据框时，我们建议使用两种文件格式：#emph[.rda] 和 #emph[.csv]。

文件扩展名 #emph[.rda] 代表 #emph[R] #strong[Data]（数据）。这是一种专门为 #emph[R] 设计的文件类型，优缺点兼备。#emph[.rda] 文件的优点在于可以轻松地在 #emph[R] 中重新打开，而且数据在导出过程中不会有失真的风险。这种文件还非常灵活，可以保存不适合电子表格格式的数据。缺点则是只能在 #emph[R] 中打开；不过对某些项目而言，这就足够了。

要将对象保存为 #emph[.rda] 数据文件，可以使用 `save` 函数。在该函数中，你需要提供：(1) 对象的名称，以及 (2) 你希望文件具有的#strong[确切]名称，包括文件扩展名。运行该函数后，文件就会被保存到你的工作目录中。

#r-code("save(SuicidePrevention, file = \"suicideprevention.rda\")")

文件扩展名 #emph[.csv] 代表#strong[逗号分隔值]（comma-separated values）。这是数据文件最常用的格式之一，可以被许多程序打开，包括 #emph[Excel]。你可以使用 `write.csv` 函数将数据保存为 #emph[.csv] 文件。其代码结构和行为与 `save` 几乎完全相同，但所提供的对象#strong[必须]是数据框或其他表格型数据对象。当然，你还需要指定文件类型 ".csv"。

#r-code("write.csv(SuicidePrevention, file = \"suicideprevention.csv\")")

以上只是对 #emph[R] 中数据操作策略的简要概述。从零开始学习 #emph[R] 有时会让人感到疲惫，尤其是当我们面对数据操作这种看似简单的事情时。不过，习惯 #emph[R] 工作方式的最佳方法就是多加练习。假以时日，常用的 #emph[R] 命令就会成为你的第二天性。

继续学习的一个好方法是阅读 Hadley Wickham 和 Garrett Grolemund 的著作 #strong[R for Data Science] @wickham2016r#h(0pt)。与本指南一样，这本书也可以在线#link("https://r4ds.had.co.nz/transform.html")[免费]完整阅读。此外，我们还在下一页收集了一些练习，你可以用它们来操练这里所学的内容。

#align(right)[#text(fill: accent)[■]]


== 2.6　问题与解答

#callout("boxquestion", [#strong[数据操作练习]])[
#v(2.0mm)

在这些练习中，我们将使用一个名为 `data` 的新数据集。你可以使用下面的代码直接在 #emph[R] 中创建这个数据集：
]

data \<- data.frame("Author" = c("Jones", "Goldman", "Townsend", "Martin", "Rose"), "TE" = c(0.23, 0.56, 0.78, 0.23, 0.33), "seTE" = c(0.324, 0.235, 0.394, 0.275, 0.348), "subgroup" = c("one", "one", "two", "two", "three"))

以下是针对该数据集的练习。

+ 显示变量 `Author`。

#v(-2.0mm)

+ 将 `subgroup` 转换为因子。

#v(-2.0mm)

+ 选取 "Jones" 和 "Martin" 研究的全部数据。

#v(-2.0mm)

+ 将研究 "Rose" 的名称改为 "Bloom"。

#v(-2.0mm)

+ 用 `TE` 减去 `seTE`，创建一个新变量 `TE_seTE_diff`，并将结果保存在 `data` 中。

#v(-2.0mm)

+ 使用管道依次完成以下操作：(1) 筛选出 `subgroup` 中为 "one" 或 "two" 的所有研究；(2) 选择变量 `TE_seTE_diff`；(3) 计算该变量的均值，然后对其应用 `exp` 函数。查阅 #emph[R] 文档，了解 `exp` 函数的作用。

#v(4.0mm)

#strong[这些问题的答案列于本书末尾的#link("https://bookdown.org/MathiasHarrer/Doing_Meta_Analysis_in_R/qanda.html#qanda2")[附录 A]中。]

\</br\>

\#\# 小结

#emph[ #emph[R] 已成为当今世界上最强大、使用最频繁的统计编程语言之一。

] #emph[R] 并不是一个带有图形用户界面和预定义功能的计算机程序。它是一门完整的编程语言，世界各地的人们都可以为其贡献免费开放的扩展组件，即所谓的#strong[包]。

#emph[ R Studio 是一个计算机程序，它让我们能够以便捷的方式使用 #emph[R] 进行统计分析。

] #emph[R] 的基本构建单元是函数。其中许多函数可以通过包导入，而这些包可以从互联网上安装。

\* 在 #emph[R] 中，函数可用于导入、处理、分析和保存数据。
