// 附录 A Drake
#import "template.typ": *

#pagebreak(weak: true)

= 附录 A Drake

Drake 是本书使用的主要软件工具箱，而它实际上在很大程度上正是源于 MIT 的欠驱动课程。Drake 官网是获取信息和文档的主要来源。本章的目标是提供一些补充信息，帮助你顺利上手这些讲义中提供的示例和习题。

== A.1 Pydrake

Drake 本质上是一个 C++ 库，具有严格的编码规范和足够成熟的水平，甚至可以支持工业界的专业应用。为了提供更平缓的入门体验，并便于快速原型开发，我在编写这些讲义时完全使用了 Python，借助 Drake 的 Python 绑定（pydrake）。这些绑定尚不如 C++ 后端成熟；非常欢迎你提供反馈（甚至贡献代码）。它仍在快速改进之中。

特别需要说明的是，虽然 C++ API 文档非常出色，但自动生成的 Python 文档仍在完善中。我目前建议先查阅 #link("https://drake.mit.edu/doxygen_cxx/")[C++ 文档]找到所需内容，只有在需要了解某个类或方法在 pydrake 中的拼写时，再去查看 #link("https://drake.mit.edu/pydrake/")[Python 文档]。

Drake 中还有许多#link("https://github.com/RobotLocomotion/drake/tree/master/tutorials")[教程]，可以帮助你入门。

== A.2 在线 Jupyter 笔记本

我会以 #link("http://jupyter.org/")[Jupyter 笔记本]的形式提供几乎所有示例和习题，以便充分利用（免费的）云端资源这一令人惊叹且相对较新的便利条件。

=== A.2.1 在 Google Colab 上运行

点击示例旁的”Open in Colab”链接，按顺序运行各个单元格。第一个代码单元格会安装所需的软件包。如果想保留你的修改，请在 Google Drive 中保存一份副本。

许多笔记本使用 Meshcat 进行交互式可视化。运行 `StartMeshcat()` 之后，点击”Open Meshcat in a separate window”，并在使用查看器时保持笔记本处于打开状态。若要将查看器嵌入到当前单元格旁边，请运行：

```python
from underactuated.meshcat_utils import DisplayMeshcat
DisplayMeshcat(meshcat)
```

=== A.2.2 启用商业授权求解器

如果你有许可证（对学术界大多免费），可以为 `MathematicalProgram` 启用更强大的求解器。请参阅 #link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1solvers_1_1_mosek_solver.html")[MOSEK] 和 #link("https://drake.mit.edu/doxygen_cxx/classdrake_1_1solvers_1_1_gurobi_solver.html")[Gurobi 文档]了解具体操作。

== A.3 在自己的机器上运行

当你更加熟练之后，你可能会想在自己的机器上运行（并扩展）这些例子。Drake 支持#link("https://drake.mit.edu/installation.html")[一些平台/配置]（使用系统默认 Python 版本的最新两个版本的 Mac 和 Ubuntu）。最简单的安装方式是通过 `pip`；我通常建议使用虚拟环境：

复制代码

```bash
python3 -m venv venv
source venv/bin/activate
python -m pip install "underactuated[all]" jupyterlab
        
```

然后你可以从 #link("https://github.com/RussTedrake/underactuated/tree/master/book")[GitHub 上的本书目录]下载笔记本并在本地运行（或者开发你自己的笔记本）。

Drake 网站还提供了多种其他#link("https://drake.mit.edu/installation.html")[安装选项]，包括预编译的二进制文件和 Docker 实例。

如果你想一次性下载所有笔记本，可以 `git clone` 这个#link("https://github.com/RussTedrake/underactuated")[课程笔记仓库]。你很可能需要从仓库的根目录开始。然后用以下命令启动你的笔记本：

复制代码

```bash
jupyter notebook
```

各章节的例子（如果有的话）位于 `book` 下该章节子目录中的 .ipynb 文件里，笔记本习题则全部位于 `exercises` 子目录中。

== A.4 获取帮助

如果你在使用 Drake 时遇到问题，请遵循#link("https://drake.mit.edu/getting_help.html")[这里]的建议。如果你在使用 underactuated 仓库时遇到问题，可以在#link("https://github.com/RussTedrake/underactuated/issues")[这里]查看已知问题（并可以提交新问题）。

