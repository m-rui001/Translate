#import "../template.typ": *

#appendix("A", "Python 基础", "Python Basics")

#sec("A.1", "Jupyter Notebook")

#lead("内容提要")[Python 需要另一个软件平台来使用，该平台是 Jupyter notebook。本节将学习 Jupyter notebook 的一些基础知识。我们将做四方面工作：首先弄清 Jupyter notebook 在 Python 背景下的作用；然后研究如何安装该软件，以及如何启动新文件编写代码；接着学习一些便于编写 Python 代码的有用界面；最后介绍编写和执行代码时常用的若干快捷键。]

#lead2([什么是 Jupyter notebook？])[Jupyter notebook 是编写和运行 Python 代码的强大工具。如下所示，该工具的关键优势在于能够执行每一行代码而不是整个代码。因此特别受益于易于调试，尤其是代码很长时。]

#code("a=1\nb=2\na+b\n# 输出：3")

使用 Jupyter notebook 有两种典型方式：第一种在服务器（或云端）机器上运行代码；第二种通过本地机器。这里介绍第二种。

#lead2([安装与启动])[使用本地机器需要安装流行软件工具 Anaconda。可以通过如下地址下载并安装最新版本：`https://www.anaconda.com/products/individual`。]

可以根据机器操作系统选择 Anaconda 安装程序之一，三个版本见图 A.1。安装过程中可能遇到一些错误。一个常出现的错误与“non-ascii character”有关。要解决该错误，应确保 Anaconda 目标文件夹路径名不包含任何非 ASCII 字符（如韩文）。另一个可能看到的错误信息与访问指定路径的权限有关。为避免该问题，在“以管理员身份运行”模式下运行 Anaconda 安装程序；右键单击下载的执行文件即可看到该模式。

#fig("A.1", [三个版本的 Anaconda 安装程序。], image("../figures/fig-A.1.png", width: 62%))

为启动 Jupyter notebook，可以使用 Anaconda Prompt（Windows）或终端（Mac 和 Linux）。工作方式很简单：在提示符中输入 `jupyter notebook` 然后按 Enter。随后会弹出 Jupyter notebook 窗口。如果窗口没有自动出现，可以复制并粘贴 URL（图 A.2 中箭头所示）到 Web 浏览器中手动打开。如果正常工作，应能看到图 A.3 所示窗口。

#fig("A.2", [如何在 Anaconda Prompt 中启动 Jupyter notebook。], image("../figures/fig-A.2.png", width: 55%))

#fig("A.3", [成功启动的 Jupyter notebook 的 Web 浏览器界面。], image("../figures/fig-A.3.png", width: 62%))

创建新 notebook 文件也很简单：首先导航到想保存 notebook 文件的文件夹；然后点击右上角的 New 标签（蓝色框标出），再点击 Python 3 标签（红色框标出）。标签位置见图 A.4。

#fig("A.4", [如何在 Web 浏览器中创建 Jupyter notebook 文件。], image("../figures/fig-A.4.png", width: 60%))

#fig("A.5", [内核（Kernel）是运行代码的计算引擎。Kernel 标签下有若干相关功能。], image("../figures/fig-A.5.png", width: 45%))

#lead2([界面])[在 Jupyter notebook 中，运行代码需要两个关键组件。第一个是执行代码的计算引擎，称为内核（Kernel），可以通过 Kernel 标签中提供的若干功能控制。细节见图 A.5。]

第二个组件是一个实体，称为单元格（cell），可以在其中编写脚本。单元格有两种模式。第一种称为编辑模式，允许输入：（i）运行程序的代码脚本；或像普通文本编辑器一样的任意文本。代码脚本可在 Code 标签（红色框标出）下编写，如图 A.6 所示；文本编辑可在 Markdown 标签（蓝色框标出）下完成。另一种模式称为命令模式。在此模式下可以整体编辑 notebook，例如复制或删除某些单元格、在单元格之间移动。

#fig("A.6", [如何在编辑模式下选择 Code 或 Markdown 选项。], image("../figures/fig-A.6.png", width: 52%))

#lead2([快捷键])[有许多快捷键在编辑和导航 notebook 时很有用。这里强调三类常用快捷键。第一类是编辑模式与命令模式之间切换的快捷键：按 Esc 从编辑模式切换到命令模式；按 Enter 反向切换。第二类是插入或删除单元格：快捷键 `a` 在当前单元格上方插入新单元格；快捷键 `b` 类似，但在当前单元格下方插入；`d+d` 删除单元格。注意这些快捷键需在命令模式下输入才有效。最后一类是执行单元格：方向键用于在单元格之间移动；`Shift + Enter` 运行当前单元格（并移动到下一个单元格）；若想停留在当前单元格（即使执行后），改用 `Ctrl + Enter`。]

#sec("A.2", "Python 基本语法")

#lead("内容提要")[本节将学习编写本书关注的凸优化问题脚本所需的一些 Python 基本语法。特别强调三个基本概念：（i）类；（ii）包；（iii）函数。还将介绍一组与优化相关的 Python 包。]

#subsec("A.2.1　数据结构")

Python 中有两个突出的数据结构组件：（i）列表；（ii）集合。

#lead2([（i）列表])[列表是一种内置数据类型，允许在单个变量中存储多个元素。元素按顺序排列，列表允许重复。下面是一些常见用法。]

#code("x = [1, 2, 3, 4]\nprint(x) # [1, 2, 3, 4]\nx.append(5) # 添加元素\nprint(x) # [1, 2, 3, 4, 5]\nx.pop() # 删除最后一个元素\nprint(x) # [1, 2, 3, 4]\nif 3 in x:\n  print(True) # True\nif 5 in x:\n  print(True)\nelse:\n  print(False) # False\n# 单行构造列表\ny = [x for x in range(1,10)]\nprint(y) # [1, 2, 3, 4, 5, 6, 7, 8, 9]\n# 通过 for 循环遍历\nfor i in x:\n  print(i)")

#lead2([（ii）集合])[集合是另一种内置数据类型，作用与列表类似。两个关键区别是：（i）无序；（ii）不允许重复。下面是一些用法示例。]

#code("x = set({1, 2, 3})\nprint(f\"x: {x}, type of x: {type(x)}\")\n# x: {1, 2, 3}, type of x: <class 'set'>\nx.add(1) # 添加已存在元素\nprint(x) # {1, 2, 3}\nx.add(4) # 添加新元素\nprint(x) # {1, 2, 3, 4}\nif 1 in x:\n  print(True) # True\nif 5 in x:\n  print(True)\nelse:\n  print(False) # False\nfor i in x:\n  print(i)")

#subsec("A.2.2　包")

我们将研究五个流行包，它们在为凸优化问题编写代码时特别有用：（i）math；（ii）random；（iii）itertools；（iv）numpy；（v）scipy.stats。

#lead2([（i）math])[该模块提供一组有用的数学表达式，如指数、对数、平方根和幂。相关示例见下。]

#code("import math\nmath.exp(1) # 2.718281828459045\nprint(math.log(1, 10)) # 0.0\nprint(math.log(math.exp(20))) # 20.0\nprint(math.log2(4)) # 2.0\nprint(math.log10(1000)) # 3.0\nprint(math.sqrt(16)) # 4.0\nprint(math.pow(2,4)) # 16.0\nprint(2**4) # 16\nprint(math.cos(math.pi)) # -1.0\nprint(math.dist([1,2],[3,4])) # 2.8284271247461903\ndef phi(x): # 标准高斯分布的 CDF\n  return (1.0 + math.erf(x/math.sqrt(2.0)))/2.0\nphi(1) # 0.8413447460685428")

#lead2([（ii）random])[该模块用于生成随机数。示例见下。]

#code("import random\nrandom.randrange(start=1, stop=10, step=1)\nrandom.randrange(10) # 0 到 9 的整数\nrandom.randint(1, 10) # 返回 a<=n<=b 的随机整数")

#lead2([（iii）itertools])[该包提供一种简洁方式，可在许多组合相关场景中搜索所有可能情形。对暴力求解布尔问题（1.5 节）特别有用。]

#code("from itertools import permutations, combinations\np = permutations([1, 2, 3])\nfor i in p:\n  print(i)\n# (1,2,3) (1,3,2) (2,1,3) (2,3,1) (3,1,2) (3,2,1)\nc = combinations([1, 2, 3], 2)\nfor i in c:\n  print(i)\n# (1,2) (1,3) (2,3)\nc = combinations([1, 2, 3, 4, 5], 3)\nfor i in c:\n  print(i)\n# (1,2,3) ... (3,4,5)")

#lead2([（iv）numpy])[Numpy 是处理矩阵和向量最流行的包，提供许多有用函数。下面列出几个常用函数。]

#lead2([（a）numpy.array()])[`numpy.array()` 是 numpy 中专门的数组数据结构，与 Python 数据类型 `array()` 不同。]

#code("import numpy as np\nnp.array([1, 2, 3]) # array([1, 2, 3])\nnp.array([[1, 2], [3, 4]]) # 2D 数组\nx = np.ones((2,2)) # 2x2 全 1 矩阵\nx = np.zeros((2,2)) # 2x2 全 0 矩阵\nprint(np.ones_like(x)) # 与输入形状和类型相同的全 1 矩阵\nprint(np.zeros_like(x)) # 与输入形状和类型相同的全 0 矩阵")

#lead2([（b）numpy.random()])[该模块用于从各种概率分布中随机采样。下面列出几个流行示例；更多信息见 `https://numpy.org/doc/1.16/reference/routines.random.html`。]

#code("import numpy as np\nnp.random.normal(loc = 0, scale = 1) # loc:均值, scale:标准差\nnp.random.randn() # 作用相同\nnp.random.normal(0, 1, size = (2, 2)) # size 决定输出形状\nnp.random.randn(2,2)\nnp.random.rand(2,2) # [0,1] 上的均匀分布")

#lead2([（c）numpy.linalg])[该包提供许多有用的线性代数相关函数，下面列出几个。]

#code("from numpy import linalg\nx = np.random.randn(2,2)\nprint(linalg.det(x)) # 行列式\nprint(linalg.inv(x)) # 逆矩阵\nprint(linalg.norm(x)) # 矩阵或向量范数\nprint(linalg.svd(x)) # 奇异值分解\nprint(linalg.eig(x)) # 特征值分解")

#lead2([（d）调整形状])[调整形状常用于把一种维数转换为另一种。]

#code("x = np.random.randn(4,4,1)\ny = x.view(dtype=np.float_).reshape(-1,2) # '-1' 可由上下文推断\nprint(y)\nz = x.squeeze()\nprint(z.shape) # (4, 4)")

#lead2([（v）scipy.stats])[该模块提供大量概率分布及相关统计量。下面只展示几个。更多信息见 `https://docs.scipy.org/doc/scipy/reference/stats.html`。]

#code("from scipy import stats\nX = stats.norm(loc = 0, scale = 1) # 标准高斯随机变量\nprint(X.cdf(np.array([-1, 0, 1]))) # [0.15865525 0.5 0.84134475]\nprint(X.rvs(size = 3)) # 生成随机变量序列\nY = stats.uniform(loc = 0, scale = 1) # [loc, loc+scale] 上的均匀分布\nprint(Y.cdf(np.array([-1, 0, 0.5, 1]))) # [0. 0. 0.5 1.]\nprint(Y.rvs(size = 3))")

#subsec("A.2.3　可视化")

最流行的绘图函数是 `matplotlib.pyplot`。使用方法如下。

#code("import matplotlib.pyplot as plt\nx_value = [x for x in range(10)]\ny_value = [y for y in range(10, 20)]\nplt.plot(x_value, y_value)\nplt.xlabel('x')\nplt.ylabel('y')\nplt.show() # 在 jupyter notebook 中无需调用 show()")

#fig("A.7", [通过 matplotlib.pyplot 绘制简单函数。], image("../figures/fig-A.7.png", width: 55%))

#code("x = [x for x in range(10)]\ny_1 = [3*y for y in range(10)]\ny_2 = [2*y for y in range(10)]\nplt.plot(x, y_1)\nplt.plot(x, y_2)\nplt.xlabel('x')\nplt.ylabel('y')\nplt.legend(['y=3x', 'y=2x'])")

#fig("A.8", [多个函数与图例。], image("../figures/fig-A.8.png", width: 55%))
