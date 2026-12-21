#import "../style.typ": *

#pagebreak(weak: true)
#heading(level: 1, outlined: true, bookmarked: true)[附录　软件安装]

执行本书代码所用的是 CRAN 上可用的 SPOT 版本 2.11.14 与 SPOTMisc 版本 1.19.40。这些软件包的最新版本可从 #link("https://www.spotseven.de/spot/") 下载。

== A.1　安装 SPOT 与 SPOTMisc

以下命令可用于从 CRAN 安装最新版本的序列参数优化工具箱（SPOT）以及附加包序列参数优化工具箱–杂项函数（SPOTMisc）：

```r
install.packages("SPOT")
install.packages("SPOTMisc")
```

关于最新 SPOT 版本的更多信息将发布在 #link("https://www.spotseven.de/spot/")。

== A.2　安装 Python

=== A.2.1　在项目中创建并激活 Python 环境

建议每个实验使用一个 Python 虚拟环境。使用以下命令进入项目目录：

```bash
cd <project-dir>
```

使用以下命令在项目目录内名为 `python` 的文件夹中创建新的虚拟环境：

```bash
python3 -m venv python
```

可在终端中使用以下命令激活该 virtualenv：

```bash
source python/bin/activate
```

要在终端中验证激活了正确版本的 Python，可执行：

```bash
which python
```

=== A.2.2　在环境中安装 Python 包

可以使用 `pip install` 在 Python 虚拟环境中安装 `tensorflow-datasets`、`numpy`、`pandas`、`matplotlib` 等 Python 包：

```bash
python -m pip install -U pip
python -m pip install tensorflow tensorflow-datasets numpy pandas matplotlib
```

=== A.2.3　安装并配置 reticulate 以使用正确的 Python 版本

在 R 控制台（例如在 RStudio 中）使用以下命令安装 `reticulate` 包：

```r
install.packages("reticulate")
```

要把 `reticulate` 配置为指向上述虚拟环境 `python` 中的 Python 可执行文件，在项目目录中创建名为 `.Rprofile` 的文件，内容如下：

```r
Sys.setenv(RETICULATE_PYTHON = "../python/bin/python")
```

必须重启 R 统计计算与图形软件环境（R）（或 RStudio），设置才会生效。要检查 `reticulate` 是否配置为正确版本的 Python，可在 R（或 RStudio）控制台中使用以下命令：

```r
reticulate::py_config()
```

== A.3　安装 Keras

要开始使用 Keras，必须安装 Keras R 包、核心 Keras 库以及后端张量引擎（例如 TensorFlow（TF））。可以在 R（或 RStudio）中如下完成：

```r
install.packages("tensorflow")
install.packages("keras")
library("keras")
install_keras()
```

== A.4　安装 SPOT

以下命令可用于从 CRAN 安装最新版本的序列参数优化工具箱（SPOT）与附加包 SPOTMisc：

```r
install.packages("SPOT")
install.packages("SPOTMisc")
```

关于最新 SPOT 版本的更多信息将发布在 #link("https://www.spotseven.de/spot/")。

== A.5　在 ARM Mac 上安装

以下信息基于 #link("https://gist.github.com/juliasilge/035d54c59436604d6142ebebf29aa224")。

```bash
brew install --cask R
curl -OL https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-MacOSX-arm64.sh
chmod +x Miniforge3-MacOSX-arm64.sh
sh Miniforge3-MacOSX-arm64.sh -b
source ~/miniforge3/bin/activate
conda update -y -n base conda
conda create -y --name tf-2.6 python=3.9
conda activate tf-2.6
conda install -y -c apple tensorflow-deps
python -m pip install tensorflow-macos
python -m pip install tensorflow-metal
echo "export RETICULATE_PYTHON=~/miniforge3/envs/tf-2.6/bin/python" >> ~/.Renviron
```
