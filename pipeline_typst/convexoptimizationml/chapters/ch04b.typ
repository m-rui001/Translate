#import "../template.typ": *

#appendix("B", "CVXPY 基础", "CVXPY Basics")

#lead("内容提要")[有几个专门用于求解凸优化问题的高级软件包。一个非常方便且用户友好的包是 CVX，由 Michael Grant 和 Stephen P. Boyd 开发。虽然它很直观因而易学，但构建在非开源平台 MATLAB 之上，需要许可证才能使用。相比之下，还有两个在开源平台 Python 上运行的包：CVXPY 和 scipy.optimize。二者中本书聚焦于 CVXPY 的使用，我们认为它更友好，并且正由许多研究者和工程师的贡献不断发展。本节将涵盖 CVXPY 的四个非常基础的内容。首先介绍如何在 Python 中安装 CVXPY 库。编写 CVXPY 脚本包括三个关键过程：（i）定义优化问题；（ii）为问题调用求解器；（iii）获得解。因此第二部分将基于一些已知概念（迄今学过的），如变量、约束和目标，弄清如何定义优化问题；然后研究如何相应求解问题。为便于说明，将通过一个简单例子演示整个过程。]

#lead2([安装])[使用 CVXPY 需要安装 Python 3。对于 Python 3，可以依赖虚拟环境工具，如我们在 A.1 节描述的 Anaconda 进行安装。]

安装 CVXPY 库非常简单，可以使用库管理器 pip：

#code("pip install cvxpy")

安装过程会收集并安装 `ecos`、`scs`、`osqp`、`qdldl` 等依赖。命令 `pip list` 可以检查 CVXPY 是否成功安装；在列出的包中可以找到 `cvxpy 1.2.0`。

或者，可以尝试导入 CVXPY 库：

#code("import cvxpy")

没有任何错误即可使用。若遇到此处未提及的其他错误，可参阅安装指南：`https://www.cvxpy.org/install/index.html`。

#lead2([如何定义优化问题])[在 CVXPY 中，优化问题由四个组件构成：（i）变量；（ii）约束；（iii）目标；（iv）参数。下面深入如何定义它们。]

#li([1.], [*变量*：变量指我们一直使用的优化变量。通过 `cp.Variable()` 定义标量变量；在括号中放入大小构造向量；也可以指示两个数字创建矩阵。但变量不能超过二维矩阵，因此不能是三维或四维张量。例如：])
#code("import cvxpy as cp\nx = cp.Variable() # 标量优化变量\ny = cp.Variable()\nz = cp.Variable(3) # 3x1 向量\nw = cp.Variable((2,3)) # (2,3) 矩阵")
#li([2.], [*约束*：约束有两种类型：（i）等式约束；（ii）不等式约束。我们不依赖 1.2 节学习的标准形式，从而允许更灵活的描述。使用 `==`、`<=` 和 `>=` 符号实现。例如：])
#code("constraints = [x+y == 10, x-y <= 3]")
#li([3.], [*目标*：目标指我们希望最小化或最大化的目标函数。根据 min 与 max 的优化类型，使用以下两种之一：])
#code("obj_min = cp.Minimize((x-3*y)**2)\nobj_max = cp.Maximize((x-3*y)**2)")
#li([4.], [*参数*：参数表示用于扰动优化问题的量。例如引入参数 $a$，在上述最小化中它在 $y$ 前起乘法作用，即 `cp.Minimize((x-a*y)**2)`。引入参数的方式很简单：])
#code("a = cp.Parameter(nonneg=True)\na.value = 3 # 为 a 赋值 3")
#pit([], [这里 `nonneg=True` 表示参数的非负性质。若为非正，可输入 `nonpos=True`。使用参数的好处是改变优化问题不需要从头重新定义。])

一旦按上述方式定义了变量、约束、目标和参数，最后一步是通过 `cp.Problem()` 构造问题对象：

#code("prob = cp.Problem(obj_min, constraints)")

#lead2([如何求解优化问题])[可以通过调用求解器求解已表述的问题。实现非常简单，只需一行代码：]

#code("prob.solve() # 求解 prob 并打印最优值\n# 16.0")

命令 `prob.status` 可以检查所得解是否最优。最优值和相应变量也可通过 `prob.value`、`x.value` 和 `y.value` 获取。

#code("print('status: ', prob.status)\nprint('optimal value: ', prob.value)\nprint('optimal variables: ', x.value, y.value)\n# status: optimal\n# optimal value: 16.0\n# optimal variables: 6.5 3.5")

下面是在目标 `cp.Minimize((x-a*y)**2)` 中纳入参数 $a$ 的完整代码脚本：

#code("x = cp.Variable()\ny = cp.Variable()\nconstraints = [x+y == 10, x-y <= 3]\na = cp.Parameter(nonneg=True)\na.value = 3\nobj_min = cp.Minimize((x-a*y)**2)\nprob = cp.Problem(obj_min, constraints)\nprob.solve()\nprint('status: ', prob.status)\nprint('optimal value: ', prob.value)\nprint('optimal variables: ', x.value, y.value)\n# status: optimal\n# optimal value: 16.0\n# optimal variables: 6.5 3.5")

注意我们得到的解与之前完全相同。不同的 `a.value=5` 会得到不同解：

#code("# status: optimal\n# optimal value: 121.0\n# optimal variables: 6.5 3.5")
