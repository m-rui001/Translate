#import "template.typ": *

#[
#set par(spacing: 0.62em)

= 附录 B Drake

Drake 是本书使用的主要软件工具箱，而它实际上很大程度上正是源于 MIT
的#link("https://underactuated.mit.edu")[欠驱动机器人学]课程。Drake
网站是获取信息和文档的主要来源。本章的目标是提供一些补充信息，帮助你顺利上手本书中提供的示例和习题。

== B.1 Pydrake

Drake 本质上是一个 C++
库，具有严格的编码标准和足够成熟、旨在支持工业专业应用的成熟度。为了提供更平缓的入门并方便快速原型开发，我完全用
Python 编写了这些讲义，使用 Drake 的 Python
绑定（pydrake）。这些绑定不如 C++
后端成熟；非常欢迎你的反馈（甚至贡献）。它仍在快速改进。

特别是，虽然 C++ API 文档很出色，但自动生成的 Python
文档仍在完善中。我目前建议使用
#link("https://drake.mit.edu/doxygen_cxx/")[C++ 文档]
找到所需内容，然后只在需要了解类或方法在 pydrake 中如何拼写时才查看
#link("https://drake.mit.edu/pydrake/")[Python 文档]。

Drake
中还有许多#link("https://github.com/RobotLocomotion/drake/tree/master/tutorials")[教程]可以帮助你入门。

== B.2 在线 Jupyter 笔记本

我将以 #link("http://jupyter.org/")[Jupyter Notebook]
的形式提供几乎所有示例和习题，以便利用（免费）云资源相对近期的出色可用性。

=== B.2.1 在 Google Colab 上运行

跟随示例旁边的 “Open in Colab”
链接并按顺序运行单元格。第一个代码单元安装所需包。如果想保留修改，请在
Google Drive 中保存副本。

许多笔记本使用 Meshcat 进行交互式可视化。运行 `StartMeshcat()`
后，点击“Open Meshcat in a separate
window”，并在使用查看器时保持笔记本打开。要把查看器嵌入当前单元格旁，请运行：

```python
from manipulation.meshcat_utils import DisplayMeshcat
DisplayMeshcat(meshcat)
```

=== B.2.2 启用需要许可证的求解器

如果你有许可证（大多数对学术界免费），可以为 `MathematicalProgram`
启用更强大的求解器。请参见
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1solvers_1_1_mosek_solver.html")[MOSEK]
和
#link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1solvers_1_1_gurobi_solver.html")[Gurobi 文档]
获取说明。

== B.3 在你自己的机器上运行

随着你越来越进阶，你很可能想在自己机器上运行（并扩展）这些示例。在
#link("https://drake.mit.edu/installation.html")[Drake 支持的平台/配置]上（使用系统默认
Python 版本的最新两个 Mac 和 Ubuntu 发行版），最简单的安装方式是通过
`pip`；我通常建议使用虚拟环境：

```bash
python3 -m venv venv
source venv/bin/activate
python -m pip install "manipulation[all]" jupyterlab
```

然后从
#link("https://github.com/RussTedrake/manipulation/tree/master/book")[GitHub 上的 book 目录]
下载笔记本，用 `jupyter lab` 运行它们（或开发你自己的笔记本）。

Drake
网站还提供许多替代#link("https://drake.mit.edu/installation.html")[安装选项]，包括预编译二进制文件和
Docker 实例。如果你从源码构建（很棒！），请确保也构建 Python
绑定。最后确保 Drake 安装在你的 `PYTHONPATH` 中。

如果你想一次性下载所有笔记本，可以 `git clone`
#link("https://github.com/RussTedrake/manipulation")[课程讲义仓库]。你大概会想从仓库根目录开始。然后用以下命令启动笔记本：

```bash
jupyter notebook
```

每个有示例的章节，其示例会在与该章 html 文件并排的 `.ipynb`
文件中，笔记本习题都放在 `exercises` 子目录中。

== B.4 获取帮助

如果使用 Drake
遇到问题，请遵循#link("https://drake.mit.edu/getting_help.html")[这里]的建议。如果使用
manipulation
仓库遇到问题，可以#link("https://github.com/RussTedrake/manipulation/issues")[在这里]查看已知问题（并可能提交新问题）。
]
