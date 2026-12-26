#import "../template.typ": *
#ch-title[第 4 章　软件构建模块：从 Python 到版本控制]
#chapinfo([Damith Herath#super[1]、Adam Haskard#super[2] 和 Niranjan Shukla#super[3]], [(1)Collaborative Robatics Lab, University of Canberra, Canberra, ACT, Australia \\ (2)Bluerydge, Canberra, ACT, Australia \\ (3)Accenture, Canberra, ACT, Australia \\ Damith Herath（通讯作者）邮箱：Damith.Herath\@Canberra.edu.au \\ Adam Haskard 邮箱：Adam.Haskard\@blurydge.com])
#sec[4.1　学习目标]
软件是机器人学不可或缺的一部分。本章将介绍编程中的一些关键概念，以及我们在机器人学中使用的若干工具。学完本章后，你将能够：

#blist([熟悉机器人学中常用的编程语言], [了解基本的编程构造，并运用 Python 编程语言加以实践], [理解版本控制的重要性，并掌握 Git 中基本命令的用法], [选择合适的工具与技术，以高效地开发和部署代码])

#sec[4.2　引言]
无论是使用工业级机器人，还是搭建自己的爱好者机器人，都很难绕开编程。编码或编程是指示机器人执行任务的方式。在机器人学中，你会遇到许多不同的编程语言，包括 C++、Python 等编程语言，以及 MATLAB® 这类科学计算语言。本书中的许多示例将使用 Python，但也会有一些地方采用 C/C++ 或 MATLAB® 代码示例。尽管本书不假定读者具备任何编程基础，但以往的编程经验无疑会帮助你更快进步。下一节将简要概述一些基本编程结构。无论如何，这既非详尽无遗，也非面面俱到。它只是向你介绍一些基础编程概念；如果你尚无编程经验，这些概念将有助于入门。我们将从流程图和伪代码等几种基本编程工具开始，然后扩展到编程中的基本构件。如果你已有一些编程经验，可以跳过本节。在后续各节中，我们将讨论两种对机器人编程极为有用的重要软件工具：版本控制与容器化。尽管这些都是很好的起点，但建立信心和技能的最佳方式莫过于实践并深入编码。因此，我们将在全书中介绍许多案例研究并提供代码片段供你跟随尝试，并在书末提供一套综合项目。一旦有了一定信心，你就必须探索新的问题来编写代码，以提升自己的技能。

#subsec[4.2.1　思考编程]
你可能已经注意到，我们将编程与编码互换使用，二者都指以合乎逻辑的方式指示机器人做某事。在开始编程之前，务必理解你要解决的问题，并制定如何构建代码的行动计划。流程图和伪代码是两项有用的工具，可帮助你完成这一规划阶段。一旦有了程序的大致轮廓，就需要为任务选择合适的编程语言。对于执行速度至关重要或涉及底层硬件的任务，通常使用 C 或 C++ 之类的语言。然而，如果目的是快速原型开发，Python 之类的语言就非常方便。机器人学研究人员还倾向于使用 MATLAB® 这类面向数学编程的语言。MATLAB® 是由 MathWorks#footnote[#link("https://www.mathworks.com/")[https:\/\/www.mathworks.com/]。] 开发的专有语言，提供一套包含常用算法的工具箱和数据可视化工具，使人能以最少的编码测试复杂算法。除这类基于代码的语言外，Max/MSP/Jitter、Simulink、LabVIEW、LEGO NXT-G 等若干可视化编程语言也常被机器人学家、艺术家和爱好者用于为机器人及机器人系统编程。无论使用哪种语言，基本编程结构都是相同的。

无论使用哪种编程语言，通常都会把程序视为一组输入，经处理后产生期望的输出（图 4.1）。在机器人学中，也使用类似的框架，称为感知—思考—行动循环，我们将在第 7 章进一步探讨。

#fig("figures/472420_1_En_4_Fig1_HTML.png", "4.1", [简单程序从输入出发，经中间处理后得到输出], w: 82%)

#subsubsec[4.2.1.1　流程图]
流程图是思考和可视化程序流程与逻辑的良好方式。它们是由箭头连接的几何图形（见图 1 和图 2）。几何图形表示可执行的各种活动，箭头表示操作顺序（流程线）。通常，流程图按从上到下、从左到右的方向展开。对于刚开始学习编程的人来说，流程图是一个很方便的工具。它们能直观呈现程序，而无需顾虑特定语言的语法。不过，在大型程序中使用流程图会比较繁琐。

#fig("figures/472420_1_En_4_Fig2_HTML.png", "4.2", [常见流程图元素], w: 82%)

在以下各节中，我们将进一步探讨这些符号的含义。

#subsubsec[4.2.1.2　伪代码]
伪代码是另一种可用于规划代码的工具。可以将其理解为：只需把上一节流程图中讨论的几何图形替换为基于简单英语语句的指令即可。顾名思义，伪代码是不依附于特定编程语言的编程代码。因此，伪代码非常适合以类似代码的方式书写编程步骤，而不必参照任何特定语言。例如，输入、处理、输出的思路可以用简单的伪代码形式表示，如图 4.3 所示。在这个示例中，我们扩展了前面的程序，将读取、处理、输出块纳入一个重复循环结构；本章后文会讨论这种结构。在这个程序变体中，输入、处理、输出序列会不断重复，直到用户退出程序。等效流程图如图 4.4 所示。

#fig("figures/472420_1_En_4_Fig3_HTML.png", "4.3", [带重复读取、处理、输出循环的简单伪代码示例], w: 82%)

#fig("figures/472420_1_En_4_Fig4_HTML.svg", "4.4", [简单读取、处理、输出循环的流程图], w: 48%)

#sec[4.3　Python 与编程基础]
Python#footnote[#link("https://www.python.org/")[https:\/\/www.python.org/]。] 最初于 20 世纪 90 年代发布，是一种高级编程语言。Python 是解释型语言，即在执行时进行处理；相比之下，编译型语言需要先处理再执行。Python 已成为机器人编程的常用语言。这或许是因为它语言易读、代码视觉上简洁清晰且具有动态类型特性，以及有许多现成可用的库，可提供数学函数等常见功能。当你希望快速构建原型时，Python 很有用，因为它只需少量代码即可实现复杂任务。作为带垃圾回收的语言，它还缓解了初学者编程时的另一大烦恼。垃圾回收是程序管理并使用内存的自动过程。Python 使用缩进（在代码行开头插入空格或制表符）来标识代码块。与使用花括号 {} 分隔代码块的 C/C++ 和 Java 等语言不同，在 Python 中必须保持正确的缩进，代码才能正常运行。这一要求还提升了代码的可读性和美观性。现在，我们以 Python 作为示例语言，来探讨一些常见的编程结构。

#subsec[4.3.1　变量、字符串与赋值语句]
Python 是一种动态类型语言，这意味着变量不是静态类型的（例如字符串、浮点数、整数）。因此，开发者无需在使用变量之前声明它们，也无需声明其类型。在 Python 中，所有变量都是对象。许多其他编程语言的一个典型特征是变量从一开始就声明为特定的数据类型，并且在其生命周期内赋给它的任何值都必须始终具有该类型。Python 的易用性特征之一就是其变量不受这一限制。在 Python 中，一个变量可以先被赋予一种类型的值，之后再重新赋予另一种类型的值。Python 中的每个值都有数据类型。Python 中的其他数据类型包括数值（Numbers）、字符串（Strings）、字典（Dictionary）等等。变量可以通过任意名称甚至字母来快速声明，例如 a、ab、abc 等等。#emph[字符串]是 Python 中一种有用且广泛使用的数据类型。我们通过将字符括在引号中来创建它们。Python 对单引号和双引号一视同仁。创建字符串就像给变量赋值一样简单。例如，

#codeblock("text", "var1 = 'Hello World!'\nvar2 = 'Banana Robot'")

在上面的示例中，我们看到由“var1”和“var2”标签表示的两个变量。一种简单的理解方式是将变量视为附加到特定对象上的名称。要创建变量，只需给它赋一个值，然后就可以开始使用它。赋值通过单个等号（=）完成。

#subsec[4.3.2　关系运算符与逻辑运算符]
为了管理任何程序的流程，在包括 Python 在内的每一种编程语言中，都需要条件。关系运算符和逻辑运算符定义了这些条件。举例来说，结合上下文，当有人问你 3 是否大于 2 时，回答是肯定的。在编程中，同样的逻辑也适用。当向编译器提供基于某个#emph[表达式]的条件时，它会计算该表达式，并根据表达式的输出执行该条件。对于关系表达式和逻辑表达式，答案始终是#emph[True]或#emph[False]。运算符是将#emph[操作数]组合起来形成表达式的常规符号。因此，运算符和操作数是决定输出的因素。关系运算符用于定义两个操作数之间的关系。例如小于、大于或等于运算符。Python 理解这些类型的运算符，并相应地返回输出，输出可以是 True 或 False。

#codeblock("text", "1 < 10\nTrue")

1 小于 10，因此返回的输出为 True。

最常见运算符的简表：

#nlist([#strong[小于] → 使用 \<], [#strong[大于] → 使用 \>], [#strong[等于] → 使用 = =], [#strong[不等于] → 使用 ! =], [小于或等于 → 使用 \<=], [大于或等于 → 使用 \>=])

逻辑运算符用于操作数为 True 或 False 的表达式中。逻辑表达式中的操作数可以是求值时返回 True 或 False 的表达式。

逻辑运算符有三种基本类型：

#nlist([#strong[AND]：对于 AND 运算，当且仅当两个操作数均为 True 时，结果为 True。该运算符使用的关键字是 and#strong[。]], [#strong[OR]：对于 OR 运算，只要任一操作数为 True，结果即为 True。该运算符使用的关键字是 or。], [#strong[NOT]：如果操作数为 False，则结果为 True。该运算符使用的关键字是 not。])

#subsec[4.3.3　决策结构]
决策结构使程序能够对变量求值并按预设方式作出响应。其核心在于，决策过程是对程序执行期间出现的条件作出响应，并根据这些条件采取相应操作。基本决策结构会对一系列表达式求值，这些表达式输出 TRUE 或 FALSE。Python 编程语言提供以下类型的决策序列。

#nlist([#strong[if] 语句：if 语句由一个布尔表达式后跟一条或多条语句组成。], [#strong[if…else] 语句：if 语句后面可以跟一个可选的 else 语句；当布尔表达式为 FALSE 时，执行该 else 语句。], [#strong[嵌套 if] 语句：可以在一个 if 或 else if 语句内部使用另一个 if 或 else if 语句。])

下面是一行式 if 子句的示例：

#codeblock("python", "# this is a comment (beginning with the # symbol).\n# Comments are important documentation element in programming\nvar = 1300#a variable assignment\nif (var == 1300): print 'Value of expression is 1300' #decision structure in a single line\nprint 'Bye!'#display the word Bye!")

运行上述代码时，输出如下：

#codeblock("text", "Value of expression is 1300\nBye!")

一般而言，语句按顺序执行。函数中的第一条语句最先执行，接着执行第二条，依此类推。将代码看作一组指令是有益的，这与喜爱的烹饪食谱并无太大不同。有时需要多次执行一个代码块。循环语句允许我们多次执行一条语句或一组语句。

#subsec[4.3.4　循环]
在 Python 中，执行循环通常有三种方式。它们提供的功能类似，但在语法和条件检查时机上有所不同。

#nlist([#strong[While 循环]：当给定条件为 TRUE 时，重复执行一条语句或一组语句。它在执行循环体之前先检查条件。], [#strong[For 循环]：多次执行一组语句，并简化管理循环变量的代码。], [#strong[嵌套循环]：可以在任何另一个 while、for 或 do..while 循环中使用一个或多个循环。])

#codeblock("python", "# while loop.\ncount = 0.\nwhile (count < 3):\n    count = count + 1#note the indentation to indicate this section of the code is inside the loop.\n    print('Hello Robot')")

运行上述代码时，预计会看到以下输出。

#codeblock("text", "Hello Robot\nHello Robot\nHello Robot")

#subsec[4.3.5　函数]
函数是为执行单一操作而设计的可重用代码块。函数为应用程序提供模块化能力，并提供高度可复用的代码块。构建良好的函数库可显著缩短开发时间。例如，Python 提供 print() 等函数，但用户也可以开发自己的函数。这些函数称为用户自定义函数。例如：

#codeblock("python", "def robot_function():\nprint('Robot function executed')\n# You can then call this function in a different part of your program;\nrobot_function()")

执行代码时，将显示以下内容。

#codeblock("text", "Robot function executed")

可以将外部信息作为参数传递给函数。参数列在函数名后面的圆括号内。例如：

#codeblock("python", "def robot_function(robot_name):\nprint('Robot function executed for robot named ' + robot_name)")

我们修改了前一个函数，加入一个名为 robot\_name 的参数。现在调用新函数时，可以将机器人名称作为参数传入：

#codeblock("text", "robot_function('R2–D2')\nwhich will result in the following output.\nRobot function executed for robot named R2-D2")

#subsec[4.3.6　回调函数]
回调（callback）函数是一种特殊函数，可作为参数传递给另一个函数。后一个函数在其定义中设计为调用前一个回调函数。但回调函数仅在需要时执行。在机器人学中，你会发现这类函数有许多用途。特别是在使用 ROS 时，你会看到使用回调函数向机器人硬件读写各种信息，而这些操作可能异步发生。一个简单的示例说明了回调函数实现的主要要素。

#codeblock("python", "def callbackFunction(robot_status):\nprint('Robot's current status is ' + robot_status)\ndef displayRobotStatus(robot_name, callback):\n# This function takes robot_name and a callback function as arguments\n# The code to read the robot status (stored in the variable robot_status) goes here\n# the read status is then passed to the callback function\ncallback(robot_status)")

现在可以在主程序中调用 displayRobotStatus 函数。

#codeblock("text", "if __name__ == '__main__':\ndisplayRobotStatus ('R2-D2', callbackFunc)")

#sec[4.4　面向对象编程]
#emph[面向对象编程]（OOP）是一种基于“对象”概念的编程范式。对象可以以字段的形式包含数据（字段通常称为属性），并以过程的形式包含代码（过程通常称为方法）。可以通过一个简单的方式来理解这一概念：

#nlist([一个人就是一个对象，具有身高、性别和年龄等特定属性。], [人这个对象还具有移动、说话和奔跑等具体方法。])

#emph[对象]——面向对象编程的基本单元，将数据和函数组合为一个整体。#emph[类]——定义一个类就是为一个对象定义蓝图。它描述类名的含义、该类的对象由什么组成，以及可对此类对象执行哪些操作。类相当于为对象设定了空白画布的初始参数。

面向对象编程有四个基本概念：

#nlist([#strong[抽象]——只提供必要的信息，并隐藏其背景细节。例如，在应用上订购披萨时，用户看不到该交易的后台处理过程。], [#strong[封装]——封装是将变量和函数绑定为单一单元的过程。它也是一种限制访问某些属性或组件的方式。封装最好的例子是生成一个新类。], [#strong[继承]——从现有类创建新类称为继承。利用继承，我们可以从父类创建子类，使其继承父类的属性和方法，并可以拥有自己额外的属性和方法。例如，如果我们有一个具有 model 和 type 等属性的 robot 类，就可以基于这两个属性创建 Mobile\_robot 和 Drone\_robot 两个类，并为它们添加各自特有的属性，使 Mobile\_robot 具有车轮数量，而 Drone\_robot 具有旋翼数量。方法也是如此。], [#strong[多态]——多态的定义是拥有多种形式。当存在类层次结构，并且这些类通过继承相互关联时，就会发生多态。])

#sec[4.5　错误处理]
Python 程序一旦遇到错误就会终止。在 Python 中，错误可以是语法（拼写）错误或异常。当 Python 解析器检测到不正确的语句时，就会发生语法错误。请看以下示例：

#codeblock("python", ">>> print( 0 / 0 ))\n1^\nSyntaxError: invalid syntax")

箭头字符指向解析器遇到#strong[语法错误]的位置。在此示例中，括号多了一个。将其删除后，代码即可无错误地运行：

#codeblock("python", ">>> print( 0 / 0)\nTraceback (most recent call last):\nFile '<stdin>', line 1, in <module>\nZeroDivisionError: integer division or modulo by zero")

这一次，Python“抛出”了一个#strong[异常]#strong[错误]。每当正确的 Python 代码产生错误时，就会出现此类错误。消息的最后一行指出了所抛出的异常错误类型。在本例中，是 ZeroDivisionError。Python 具有内置异常。此外，还可以创建用户自定义异常。

#sec[4.6　安全编码]
编写安全代码对于保护数据和维持软件的正确行为至关重要。编写安全代码是一门相对较新的学科，因为通常交给开发者的任务是编写实现功能和输出的代码，而不一定采用安全的方式。然而，鉴于漏洞利用十分普遍，开发者从一开始就融入可靠的安全实践非常重要。

Python 开发中应考虑的安全实践：

#nlist([#strong[使用最新版本的 Python：]过时的版本后来已通过漏洞更新得到修复。如果不将这些更新纳入 Python 环境，漏洞就会一直可被利用。], [#strong[在沙箱环境中构建代码库：]使用沙箱环境可以防止恶意 Python 依赖包被推入生产环境。如果 Python 环境中存在恶意软件包，使用虚拟环境可以避免生产代码库中出现相同的软件包，因为它是隔离的。], [#strong[正确导入软件包：]使用外部或内部 Python 模块时，确保用正确的路径导入它们。Python 中有两种导入路径，即绝对导入和相对导入。此外，相对导入又分为两种类型：隐式导入和显式导入。隐式导入不指定相对于当前模块的资源路径，而显式导入则指定要导入模块的确切路径。隐式导入自 Python 3 起已被弃用并移除，因为如果指定的模块在系统路径中找到，它就会被导入，这可能非常危险——开源库中可能存在同名的恶意模块并进入系统路径。如果恶意模块先于真实模块被找到，它就会被导入并用于利用其依赖树中的应用程序。请确保使用绝对导入或显式相对导入，因为它能保证导入的是真实且预期的模块。], [#strong[谨慎使用 Python HTTP 请求：]发送 HTTP 请求时，最好谨慎行事，了解你所用的库如何处理安全问题，以防出现安全漏洞。当你使用像 Requests 这样的常见 HTTP 请求库时，不应在 requirements.txt 中把版本号固定下来，因为随着时间推移，这会安装过时的模块版本。为防止这种情况，请确保使用该库的最新版本，并确认该库是否处理了源的 SSL 验证#strong[。]], [识别被利用的软件包和恶意软件包。])

软件包可以节省你的时间，因为你无需每次从头构建产物。软件包可以通过 #emph[Pip] 包安装器轻松安装。Python 软件包在大多数情况下会发布到 PyPI#footnote[#link("https://pypi.org/")[https:\/\/pypi.org/]。]，它本质上是 Python 软件包的代码仓库，不受安全审查或检查的约束。这意味着 PyPI 很容易发布恶意代码。验证你导入的每个 Python 软件包，以防止代码中出现被利用的软件包。此外，在环境中使用安全工具扫描你的 Python 依赖项，以筛除被利用的软件包。

#sec[4.7　案例研究——编写你的第一个 Python 程序]
要开始尝试使用 Python，你可以从 Python 网站安装当前版本的 Python 程序。#footnote[#link("https://www.python.org/downloads/")[https:\/\/www.python.org/downloads/]。] 按照该网站上的说明，下载推荐用于你的操作系统的当前版本。安装完成后，你可以调用 Python（命令行）shell 以获得交互式编程环境（见图 4.5）。

#fig("figures/472420_1_En_4_Fig5_HTML.png", "4.5", [Python 命令行], w: 82%)

在任何编程语言中，Hello World 程序都是所有程序员之间的共同纽带。你可以动手制作自己的“hello world”程序。看看下面的经典示例。注意 \# 符号表示注释行，这意味着 Python 不会将其作为要执行的代码来读取。相反，它是面向人类读者的，以便程序员可以轻松看出每一行代码应该做什么。良好且经常地添加注释是良好协作和开发规范的关键。

#codeblock("python", "# This program prints Hello, world!\nprint('Hello, world!')")

输出。

#codeblock("text", "Hello, world!")

#subsec[4.7.1　关于从 MATLAB® 迁移到 Python 的说明]
随着你深入学习机器人编程和算法编写，你会注意到许多示例是用 MATLAB® 编写的，尤其是在学术界，原因如前所述。不过，使用 Python 而不是 MATLAB 这类专有语言也有充分的理由。其中一个主要原因是获取 MATLAB 及相关工具箱的成本。Python 让你可以轻松分发代码，而不必担心最终用户需要购买 MATLAB® 许可证才能运行你的代码。此外，Python 作为通用编程语言，能为面向广泛使用和部署受众的项目提供更好的开发环境。

如果你正在考虑将代码从 MATLAB® 迁移到 Python，好消息是这两种语言“非常相似”。这使得从 MATLAB 迁移到 Python 相对容易。MATLAB 广受欢迎的关键原因之一是，它拥有由该领域专家精心打造的大量工具箱。例如，有许多与机器人学相关的常用工具箱，包括 Peter Corke 开发的 Robotics Toolbox。#footnote[#link("https://petercorke.com/toolboxes/robotics-toolbox/")[https:\/\/petercorke.com/toolboxes/robotics-toolbox/]。]这些工具箱提供专门的数学函数，可减少在为机器人构建或测试新想法时开发新代码所需的时间。Python 也通过 Python 包提供了类似的扩展机制。例如，MATLAB 的强大特性之一是其原生支持矩阵和数组运算（顺便说一句：矩阵和数组在机器人编程中会发挥重要作用！）。Python 作为通用语言，并未内置这一能力。但 Python 中一个名为 NumPy#footnote[#link("https://numpy.org/")[https:\/\/numpy.org/]。]的包通过多维数组解决了这一问题，使你能够编写与 MATLAB 相当的高速、高效且简洁的矩阵运算。随着你在机器人学和编程方面的知识日益成熟，花些时间探索两种语言的异同，并理解何时该选用哪一种，会是一项值得的投资。图 4.7 展示了我们那个简朴的 Hello world 程序在 MATLAB® 命令行窗口中的执行情况。你能看出它与图 4.6 中 Python 示例的语法有哪些不同吗？

#fig("figures/472420_1_En_4_Fig6_HTML.png", "4.6", [在 Python 命令行窗口中交互执行的 Hello, World 程序], w: 82%)

#fig("figures/472420_1_En_4_Fig7_HTML.png", "4.7", [在 MATLAB 命令行窗口中交互执行的 Hello, World 程序], w: 82%)

#sec[4.8　版本控制基础]
#emph[版本控制]是对代码库随时间变化进行管理的实践，也可能涉及同一项目上的多名开发者之间的协作。它也被称为源代码控制。版本控制提供开发过程的快照，并跟踪代码的#emph[提交]。它还提供合并来自多个来源的代码贡献的功能，包括管理合并冲突。版本控制系统（或源代码管理系统）为开发者提供一整套功能，用于跟踪代码更改并切换到代码库的先前版本。此外，它还为团队协作提供平台，同时让你能够独立工作，直到准备好提交自己的成果。版本控制系统旨在帮助你简化工作，同时为代码提供一个集中式存放位置。版本控制对于确保经过测试和批准的代码包部署到生产环境至关重要。

#subsec[4.8.1　Git]
#emph[Git] 是一款强大的开源分布式版本控制系统。#footnote[#link("https://git-scm.com/")[https:\/\/git-scm.com/]。] 其他版本控制系统把版本控制视为一系列基于文件的更改，而 Git 则把其数据看作一系列微型文件系统的快照。快照表示某一时刻所有文件的状态。Git 将快照的引用作为其版本管理的一部分加以存储。由于 Git 采用分布式且易于访问的模型，开发团队会以不同方式使用 Git。对于团队如何使用 Git，并没有统一规定。不过，项目通常会形成自己的流程和策略。唯一必须做到的是，团队要理解并承诺遵循这样的工作流程：它能最大限度地提高频繁提交代码的能力，并尽量减少合并冲突。一个由 Git 管理版本的项目包含三个区域：#emph[工作区]、#emph[暂存区]和 #emph[Git 目录]。在工作过程中，你通常先把提交暂存到暂存区，然后将其提交到 Git 目录（或仓库）。任何时候，你都可以从 Git 目录中#emph[检出]你的更改。

#subsubsec[4.8.1.1　安装 Git]
要检查 Git 是否已随操作系统一起捆绑安装，请在命令提示符下运行以下命令：

#codeblock("text", "git --version")

要安装 Git，请前往下载站点#footnote[#link("https://git-scm.com/download/")[https:\/\/git-scm.com/download/]。]，选择适合你操作系统的版本，并按照说明操作。

#subsubsec[4.8.1.2　设置 Git 仓库]
要在文件系统的项目文件夹中初始化 Git 仓库，请在该文件夹的根目录下执行以下命令：

#codeblock("text", "git init")

或者，要将远程 Git 仓库克隆到你的文件系统，请执行以下命令：

#codeblock("text", "git clone <remote_repository_url>")

Git 仓库提供格式为 git\@host:user\_name/repository\_name 的 SSH URL。Git 提供若干命令，用于与远程仓库同步：#emph[git remote]：该命令用于管理与远程仓库的连接，即创建、查看、更新、删除与远程仓库的连接。此外，它还提供一个别名，用来引用这些连接，而不必使用完整的 URL。下面这条命令会列出到所有远程仓库的连接及其 URL。

#codeblock("text", "git remote -v")

以下命令创建一个到远程仓库的新连接。

#codeblock("text", "git remote add <repo_name> <repo_url>")

以下命令移除到远程仓库的连接。

#codeblock("text", "git remote rm <repo_name>")

以下命令将远程连接从 repo\_name\_1 重命名为 repo\_name\_2。

#codeblock("text", "git remote rename <repo_name_1> <repo_name_2>")

克隆远程仓库后，指向该远程仓库的连接称为 origin。要从远程仓库拉取更改，可使用 #emph[git fetch] 或 #emph[git pull]。要从远程仓库获取特定分支，请执行以下命令：

#codeblock("text", "git fetch <repo_url> <branch_name>")

其中 repo\_url 是远程仓库的名称，branch\_name 是分支的名称。或者，要获取所有分支，请使用以下命令：

#codeblock("text", "git fetch —all")

要从远程仓库拉取更改，请执行以下命令：

#codeblock("text", "git pull <repo_url>")

上述命令将获取远程仓库中当前分支的副本，并将更改合并到你的当前分支。如果希望详细查看这一过程，请使用 verbose 标志，如下所示：

#codeblock("text", "git pull —verbose")

由于 git pull 默认采用合并（merge）策略，如果你希望改用变基（rebase），请执行以下命令：

#codeblock("text", "git pull —rebase <repo_url>")

要将更改推送到远程仓库，请使用 git push，如下所述：

#codeblock("text", "git push <repo_name> <branch_name>")

其中 repo\_name 是远程仓库的名称，branch\_name 是本地分支的名称。

#subsubsec[4.8.1.3　Git SSH]
SSH 密钥是安全外壳（Secure Shell）网络协议的一种访问凭据。SSH 使用一对密钥在远程双方之间发起安全握手——公钥和私钥。

SSH 密钥使用公钥密码算法生成。

#nlist([要在 Mac 上生成 SSH 密钥，请执行以下命令：])

#codeblock("text", "ssh-keygen -t rsa -b 4096 -C 'your_email@domain'")

#nlist([当提示输入文件路径时，请输入你希望存储该密钥的文件路径。], [输入一个安全的密码短语。], [将生成的 SSH 密钥添加到 ssh-agent 中])

#codeblock("text", "ssh-add -K <file_path_from_step_2>")

#subsubsec[4.8.1.4　Git 归档]
要将 Git 项目导出为归档文件，请执行以下命令：

#codeblock("text", "git archive --output=<output_archive_name> --format=tar HEAD")

上述命令从仓库的当前 HEAD 生成归档。HEAD 指的是当前提交。

#subsubsec[4.8.1.5　保存更改]
当你对本地代码库进行更改时，例如功能开发或缺陷修复，你会希望将这些更改暂存。为此，请对每个要添加到暂存区的文件执行以下命令：

#codeblock("text", "git add <file_name>\ngit commit -m <commit_message>\"")

第一条命令将你的更改放入暂存区，第二条命令创建这些更改的快照，之后可将快照推送到远程仓库。如果希望一次性添加所有文件，可考虑使用带 --all 选项的 git add 变体。文件一旦添加到暂存区，便会被跟踪。

#subsubsec[4.8.1.6　同步]
在将更改提交到本地仓库后，就该用本地仓库中的提交更新 Git 远程仓库了。请参考本节开头列出的同步命令。

#subsubsec[4.8.1.7　创建拉取请求]
拉取请求用于通知开发团队有更改，例如新功能或缺陷修复，以便开发团队（或指定的审阅者）审阅代码更改（或提交），并完全批准/拒绝这些更改，或要求进一步修改。

作为该过程的一部分：

#nlist([团队成员创建一个新的本地分支（或基于现有远程分支创建本地分支），并在该分支中提交其更改。], [在最终完成更改后，该成员将这些更改推送到远程仓库中自己的远程分支。], [该成员通过版本控制系统创建拉取请求。在此过程中，他们选择源分支和目标分支，并指派一些审阅者。], [被指派的审阅者使用集成到版本控制系统中的协作平台，在团队内讨论代码更改，最终全部或部分接受或拒绝这些更改。], [上述第 4 步可能会经历更多轮次或审阅。], [在完成审阅过程后，当所有更改均被接受（或批准）时，该成员将远程分支合并到代码仓库中，并关闭拉取请求（图 4.8）。图 4.8　拉取请求示例])

#subsubsec[4.8.1.8　常用 Git 命令]
下表列出了一些值得记住的常用 Git 命令。图 4.9 展示了其中部分命令的相对执行方向。

#fig("figures/472420_1_En_4_Fig9_HTML.png", "4.9", [常用 git 命令及相对执行方向], w: 82%)

#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[使用 Git 配置用户名和电子邮件地址]], [git config –global user.name “\<user\_name\>”]),
    [#strong[初始化 Git 仓库]],
    [git init],
    [#strong[克隆 Git 仓库]],
    [git clone \<repo\_url\>],
    [#strong[连接到远程 Git 仓库]],
    [git remote add origin \<remote\_server\>],
    [#strong[将文件添加到 Git 仓库]],
    [git add \<file\_name\>],
    [#strong[检查文件状态]],
    [git status],
    [#strong[将更改提交到本地仓库]],
    [git commit –m ''\<message\>''],
    [#strong[将更改推送到远程仓库]],
    [git push origin master],
    [#strong[在分支间切换]],
    [git checkout –b \<branch\_name\> git checkout\<branch\_name\> git branch git branch –d \<branch\_name\>],
    [#strong[从远程仓库更新]],
    [git pull git merge \<branch\_name\> git diff],
    [#strong[覆盖本地更改]],
    [git checkout -- \<file\_name\> git reset --hard origin/master])
]

#sec[4.9　应用容器化]
库版本的细微差异可能会改变应用程序的功能，从而导致非预期的结果。幸运的是，应用容器化可以使其无论在何种工作区或计算机上部署，都以相同的方式运行。你可以将容器化视为虚拟机的一种高效替代方案。#emph[Docker]#footnote[#link("https://www.docker.com/")[https:\/\/www.docker.com/]。] 是容器化方面值得考虑的优秀工具。开发社区之所以采用 Docker，一个关键原因在于：如果你将应用程序容器化，并把镜像传输到队友的环境中，该应用程序在两台设备上的性能也将保持一致。这是因为容器包含了应用程序所需的全部依赖项。

#sec[4.10　本章小结]
本章首先介绍了编程中的常见结构，并以 Python 作为示例语言进行讨论。其目的是为不熟悉编程基础的读者提供一个起点，或为那些在实践中有段时间未编程、如今重新拾起代码的读者提供快速复习。我们还讨论了一些有助于计算思维的工具，例如流程图和伪代码。随后，我们涵盖了几个重要概念，包括面向对象编程（OOP）、错误处理、安全编码和版本控制。任何称职的机器人学程序员都必须精通这些方面。同样，我们旨在为你提供关键概念的指引，以便进一步探索和拓展。最后，我们讨论了容器化，将其作为一种在多个平台和操作系统上部署代码的高效方式。本书的项目部分将提供更多练习和深入探索这些理念的机会。

#sec[4.11　复习题]
#nlist([机器人学中常用的一些编程语言有哪些？], [要求在屏幕上显示如下图案。请为这一任务编写合适算法的伪代码。])

#codeblock("text", "*\n* *\n* * *\n* * * *\n* * * * *")

#nlist([将上述第 2 题中编写的伪代码转换为 Python 实现。], [面向对象编程（OOP）的四个基本概念是什么？], [什么是 Git？它为什么重要？])

#sec[4.12　延伸阅读]
本章涵盖的主题众多，相关的在线资源和优秀书籍数不胜数，因此很难为本章推荐一套合适的阅读材料。你可以访问本书网站获取最新的资源列表。以下资源在撰写本章时曾作为有用的在线参考：

#blist([Python 编程（Phython.org，2019；Python 应用，2021；Python 异常，2021；Python 安全，2020；Python 教程，2021）], [Git（Atlassian，2021）], [容器化（Docker，2013）])

#oanote[#strong[开放获取] 本章依据知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by-nc-nd/4.0/")[http:\/\/creativecommons.org/licenses/by-nc-nd/4.0/]）的条款授权，允许以任何媒介或格式进行任何非商业性使用、分享、分发和复制，前提是您适当署名原作者和来源、提供该知识共享许可协议的链接，并说明是否修改了许可材料。根据本许可，您无权分享由本章或其部分内容改编而来的材料。本章中的图片或其他第三方材料均包含在本章的知识共享许可范围内，除非在材料署名行中另有说明。如果某材料未包含在本章的知识共享许可范围内，而您拟进行的用途未获法定法规许可或超出许可使用范围，则需直接向版权持有人取得许可。]
#sec[参考文献]
#reflist([Atlassian. #emph[Git Tutorials and Training | Atlassian Git Tutorial]. Atlassian. #link("https://www.atlassian.com/git/tutorials")[https:\/\/www.atlassian.com/git/tutorials] (Accessed 2021, December 22).], [Docker, #emph[What is a Container? | Docker]. Docker. (2013). #link("https://www.docker.com/resources/what-container")[https:\/\/www.docker.com/resources/what-container]], [How to Containerize a Python Application. #emph[Engineering Education (EngEd) Program | Section]. #link("https://www.section.io/engineering-education/how-to-containerize-a-python-application/")[https:\/\/www.section.io/engineering-education/how-to-containerize-a-python-application/] (Accessed 2021, December 22).], [Python Exceptions: #emph[An Introduction—Real Python.]#link("https://realpython.com/python-exceptions")[https:\/\/realpython.com/python-exceptions] (Accessed 2021, December 22).], [Python Security Practices You Should Maintain. #emph[SecureCoding]. (2020, May 18). #link("https://www.securecoding.com/blog/python-security-practices-you-should-maintain/")[https:\/\/www.securecoding.com/blog/python-security-practices-you-should-maintain/]], [Python Tutorial. #link("http://www.tutorialspoint.com")[www.tutorialspoint.com]. #link("https://www.tutorialspoint.com/python")[https:\/\/www.tutorialspoint.com/python]. (Accessed 2021, December 22).], [Welcome to Python.org. (2019, May 29). #link("https://www.python.org/")[https:\/\/www.python.org/]])
#biohead()
#authorname[Damith Herath]
堪培拉大学机器人与艺术方向副教授。Damith 是一位屡获殊荣的创业者和机器人学家，拥有二十余年领导多学科研究团队的经验，主持过复杂的机器人集成、工业与研究项目。他于 2011 年创办了澳大利亚首家协作机器人初创公司，并于 2014 年入选澳大利亚最具创新力的年轻科技公司之一。他带领的团队于 2015 年和 2016 年连续入围备受瞩目的亚马逊机器人挑战赛（Amazon Robotics Challenge）决赛，并在 2016 年获得某一类别的十强——该赛事是机器人研究精英之间以产业为导向的竞赛。此外，Damith 还主持过多场机器人与艺术的国际研讨会，并担任《机器人与艺术：探索一种看似不可能的共生》（Robots and Art: Exploring an Unlikely Symbiosis）一书的主编，这是首部将顶尖机器人学家与艺术家共同汇聚于机器人艺术领域的重量级著作。

#authorname[Adam Haskard]
是一位网络安全与技术专业人士，在国防部拥有超过 16 年的工作经验。Adam 曾以 DIE ITSM 的身份，在国防网关运营、JP2047、AIR6000、1771 和 L4125 中领导 GRC 与安全工程工作。Adam 对信息系统、跨域解决方案、认证与认可流程以及军事和更广泛的技术格局有着深刻理解。他在敏感而复杂的网络安全活动中领导多学科团队，积累了深入的技术与 GRC 经验。Adam 通过在澳大利亚国防军（ADF）和业界担任网络安全专业人士、工程师和网络安全管理员等多种职务，获得了丰富的工作经验，并由此培养了自己的网络安全与 ICT 技能。他于 2006—2013 年间服役于 ADF，期间接受了信息系统（CIS）和领导力方面的培训并逐步晋升。Adam 的专长包括评估、设计、监控、管理和实施网络安全系统、防护措施与能力。

#authorname[Niranjan Shukla]
拥有 15 年担任软件工程师、团队负责人和技术架构师的先前经验，涉足数据驱动开发、API 设计、前端技术、数据可视化、虚拟现实和云计算。他在业余时间通过数字艺术实践设计思维。

