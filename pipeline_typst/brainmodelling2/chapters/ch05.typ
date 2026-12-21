// 第 5 章 脑内脑脊液示踪剂浓度的定量
#import "../template.typ": *
#import "refs_ch05.typ": refs-ch05

= 第 5 章　脑内脑脊液示踪剂浓度的定量

#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Bastian Zapf、Lars Magnus Valnes、Kent-Andre Mardal、Ludmil Zikatanov]
]

#notebox[
  #text(weight: "bold", fill: c-main-d)[摘要]　近年来，利用对比示踪剂的医学成像使人们对活体脑内分子输运的动力学与通路——即类淋巴系统——有了新的认识。在人类中，鞘内注射对比增强磁共振成像（MRI）已成为类淋巴系统临床研究的主要工具。这类图像序列虽然带来了新的定性见解，但定量分析需要细致的图像预处理。本章解释从公开可得的脑脊液对比增强 MRI 时间序列中获取定量信息所需的计算步骤。所有步骤都配有代码片段，便于读者复现所呈现的结果。最后，我们展示如何把预处理后的数据纳入人脑分子输运的物理仿真。
]

== 5.1　引言

近年来，对鞘内注射的脑脊液（CSF）示踪剂进行成像，使人们对脑内分子输运有了新的认识，无论是在小鼠中（Iliff et al., 2013; Yang et al., 2013）还是在人类中（Eide et al., 2018; Ringstad et al., 2017; Ringstad and Eide, 2020）。作为一个示例，图 5.1 中的图像表明，在约 50 小时的成像期内，CSF 示踪剂到达了脑的所有区域。

然而，迄今只有少数研究（Filippi and Watts, 2022; Valnes et al., 2020; Vinje et al., 2023）对脑内 CSF 示踪剂浓度进行了定量。部分原因是示踪剂定量原则上需要产生称为 T1 图的 MR 图像的特殊磁共振（MR）序列（Filippi and Watts, 2022）。或者，也可以利用 MR 成像（MRI）采集所用序列的参数并手动归一化图像，从 T1 加权 MR 图像中得到示踪剂浓度的估计（Valnes et al., 2020; Vinje et al., 2023）。

这两类图像的区别在于：T1 图图像中的体素值直接对应一个物理量，即构成给定体素中组织的原子核的（体素平均）纵向弛豫时间（也称为 $T_1$ 时间）；而在 T1 加权图像中，体素值以 MRI 采集序列参数所定义的非线性方式与该量相关。更详细的描述可参阅，例如，Pooley（2005）和 Taylor 等（2016）。

在本章中，我们描述从注射后采集的任一类型图像时间序列中估计脑内 CSF 示踪剂浓度所需的全部步骤、假设与软件工具。具体而言，我们展示如何使用 FreeSurfer 7.1.0 版（Fischl, 2012）和 Python 脚本完成以下工作：

#glist(
  [把一系列输入图像重采样到 FreeSurfer 标准，即 $256^3$ 个体素、大小为 $1 "mm" times 1 "mm" times 1 "mm"$。],
  [创建配准模板，并把所有图像配准到该模板。],
  [从 T1 图估计 CSF 示踪剂浓度。],
  [从 T1 加权图像估计 CSF 示踪剂浓度。],
  [把示踪剂估计值纳入有限元仿真。],
)

#figimg("5.1", [图像显示示例受试者鞘内注射 CSF 示踪剂后采集的 T1 加权 MR 图像。富含示踪剂的区域在图像上显得更亮。], "figures/fig5_1.png", width: 84%)

== 5.2　预备知识：软件配置

为使本章给出的 MRI 处理代码可以执行，我们假定已安装 FreeSurfer（安装说明见 Mardal 等（2022，第 2 章））。本章所述脚本可通过克隆 Zapf 等（2024a）链接的 GitHub 仓库获得，该仓库还提供安装与使用说明。

本章中，我们假定所有路径均相对于 `csftracermodeling` 目录；也就是说，在执行本章所述任何命令之前，先运行 `cd csftracermodeling`。接下来，我们假定已对 MRI 数据运行 FreeSurfer，并且基线与对比增强 MR 图像已从 DICOM 格式提取到 `./data/freesurfer/PREREG/` 文件夹中，格式为 `.mgz`。我们进一步假定 FreeSurfer 输出文件夹 `./data/freesurfer/mri/` 包含分割文件 `aseg.mgz`。这些数据可供下载，说明见 Zapf 等（2024a）的 README 文件。为方便起见，执行本章所有步骤时创建的最终输出文件（CSF 示踪剂浓度、有限元网格）也包含在（Zapf et al., 2024b）的数据源中。

== 5.3　MRI 时间序列的配准

由于受试者在 MRI 设备中的位置在不同采集之间有所差异，我们需要对齐所有图像，使得比较不同时间点图像中索引为 $(i, j, k)$ 的体素强度是有意义的。这一过程称为配准，FreeSurfer 提供了程序 `mri_robust_register`#footnote[见 https://surfer.nmr.mgh.harvard.edu/fswiki/mri_robust_register。]（Reuter et al., 2010）来执行此任务。该算法寻找仿射变换（即刚性平移与旋转），当它作用于给定输入图像时，使与给定目标图像的不匹配最小化。这里我们只限于仿射映射，因为这是同一受试者在短时间跨度内成像。

原则上，该算法可以用于把时间序列中的所有图像配准到一幅基线图像（对比前）。然而，与基线相比，CSF 示踪剂会导致颅腔大部分区域的 MR 信号显著增强。虽然 FreeSurfer 配准算法（Reuter et al., 2010）在配准过程中使用归一化来考虑输入与目标图像之间的信号差异，但 CSF 示踪剂引起的不寻常信号差异仍可能导致配准问题。因此，我们创建一个无偏配准模板，以减小纵向研究中的偏差（Reuter et al., 2012）。该模板由时间序列中所有图像的逐体素中位数构建，并进行配准，使所有图像都能尽可能好地配准到该模板。

不过，首先我们把所有图像重采样到 FreeSurfer 标准格式（$256^3$ 体素），因为有些 MR 图像分辨率更高，会显著增加配准算法的计算时间，而另一些分辨率可能较低。我们把配准所需的全部命令收集到一个脚本中，位于 `./scripts/data-processing/register.sh`。下面详细描述该脚本中的关键步骤。

首先，我们遍历输入文件夹中所有 `.mgz` 格式的图像，并使用 FreeSurfer 的 `mri_convert`#footnote[见 https://surfer.nmr.mgh.harvard.edu/fswiki/mri_convert。] 把图像重采样到 FreeSurfer 标准：

```bash
for inputfile in ${INPUTFOLDER}/*.mgz; do
    filename=$(basename $inputfile)
    outputfile=${OUTPUTFOLDER}/${filename}
    mri_convert --conform -odt float ${inputfile} ${outputfile}
done
```

使用选项 `--conform`，图像被重采样到 FreeSurfer 标准体素大小 $1 "mm"^3$。标志 `-odt` 是 `--out_data_type` 的简写，之所以需要它，是因为重采样后的体素强度不再是整数值。

现在，可以使用 FreeSurfer 命令 `mri_robust_template`#footnote[见 https://surfer.nmr.mgh.harvard.edu/fswiki/mri_robust_template。] 创建配准模板。该程序计算所有输入图像的中位数图像，以避免对某一特定图像的偏向。这是一个迭代过程，需要计算若干次配准，因此程序可能需要数分钟才能完成。

命令用法如下：

```bash
mri_robust_template --mov ${RESAMPLED_IMAGES} --maxit 10 \
  --template ${TEMPLATE} --satit --inittp 1 --fixtp
```

选项 `--satit` 告知 FreeSurfer 自动确定配准过程中应如何处理离群体素。使用 `--inittp 1` 时，算法把第一幅图像（对比前）作为模板的初始值；而使用 `--fixtp` 时，所有其他图像都配准到这幅图像。这很有用，因为我们已用基线图像（对比前）运行了 FreeSurfer 命令 `recon-all`（见 Mardal 等（2022，第 3 章）），因此 FreeSurfer 生成的所有分割文件和表面都与该图像对齐。使用 `--inittp 1 --fixtp` 时，配准模板会自动与分割及表面文件对齐。

配准是一个迭代过程，我们用 `--maxit 10` 指定最大迭代次数。把该值设得高于默认的六次迭代可以提高配准精度。

最后需要指出，如果时间序列中图像很多，该程序可能需要比个人计算机可用内存更多的内存。在这种情况下，可以使用标志 `--subsample 200` 把图像重采样到 $200^3$ 体素（必要时更低）的分辨率。这会降低程序所需内存，使我们能在普通笔记本电脑上运行。

现在，我们可以使用 FreeSurfer 的 `mri_robust_register` 程序把所有图像配准到模板：

```bash
for inputfile in ${INPUTFOLDER}/*.mgz; do
    filename=$(basename $inputfile)
    mri_robust_register --mov ${inputfile} --dst ${TEMPLATE} \
      --mapmov ${OUTPUTFOLDER}/${filename} --maxit 10 --lta \
      ./data/freesurfer/LTA/${filename}.lta --iscale --satit
done
```

该命令把输入图像 `--mov ${inputfile}` 与目标图像 `--dst ${TEMPLATE}` 对齐，并保存到 `--mapmov ${OUTPUTFOLDER}/${filename}`。参数 `--lta` 指定存储仿射配准矩阵的路径，这对后续分析可能有用。为了目视检查配准结果，可在 Freeview 中打开所有图像，检查它们是否与模板对齐良好：

```bash
$ freeview ${OUTPUTFOLDER}/*
```

强烈建议始终目视检查配准输出，以确保图像已正确配准到基线图像。

== 5.4　从对比增强 MRI 定量示踪剂

CSF 示踪剂的存在会降低富集区域的旋转—晶格弛豫时间 $T_1$。在 T1 加权图像中，这会增强富集体素的 MR 信号，使其在图像中显得更亮。

在 CSF 示踪剂注入后，体素 $(i, j, k)$ 在时刻 $t$ 的弛豫时间 $T_1((i, j, k), t)$ 随对比剂浓度 $c((i, j, k), t)$（mmol/L）增加而降低（例如，Taylor et al., 2016），如下所示：

#eq("5.1", $ 1 / (T_1((i, j, k), t)) = 1 / (T_1((i, j, k), 0)) + r_1 c((i, j, k), t), $)

其中 $T_1((i, j, k), 0)$ 表示基线（注射前）的 $T_1$ 弛豫时间。弛豫率常数 $r_1$ 因示踪剂而异，并取决于温度、磁场强度等其他因素。这里考虑的成像序列使用 CSF 示踪剂钆布醇（gadobutrol）在 3 T 磁场强度下采集。对于这些参数，我们可以采用 Rohrer 等（2005）在 37 °C 水中测得的数值 $r_1 = 3.2 "L"/( "mmol" dot.op "s" )$。

=== 5.4.1　从 T1 图定量示踪剂

重排 (5.1) 可得，若在所有时间点都有 T1 测量值（如 Watts et al. (2019) 那样），则每个体素中的示踪剂浓度为

#eq("5.2", $ c((i, j, k), t) = 1/r_1 (1 / (T_1((i, j, k), t)) - 1 / (T_1((i, j, k), 0))). $)

在这种情况下，假设 `./data/freesurfer/REGISTERED` 中的文件是 T1 图，我们就可以方便地用 Python 脚本 `estimatec.py` 计算浓度，其说明见 Zapf 等（2024a）中 `scripts/data-processing` 下的 README 文件。默认情况下，脚本假定文件按 `YYYYMMDD_HHMMSS.mgz` 约定命名，并通过对输入文件夹中的文件排序来找到基线图 $T_1((i, j, k), 0)$。确认提示会要求用户确认该选择；若不正确，可用可选参数 `--baseline` 手动指定基线。为方便起见，脚本会把创建的文件重命名为 `HH.MM.mgz` 格式，其中 HH 与 MM 分别表示相对于基线图像采集后的小时数与分钟数。

然而，T1 图所用的 MRI 协议并不总是包含在人类 CSF 示踪剂临床研究中（Vinje et al., 2023）。作为补救，下一节给出从 T1 加权图像估计示踪剂浓度的方法，因为这类图像在此类研究中通常可得。

=== 5.4.2　从 T1 加权图像定量示踪剂

尽管名为 T1 加权图像，该图像中体素 $(i, j, k)$ 的 MR 信号 $S((i, j, k), t)$ 并不是弛豫时间 $T_1$ 的定量度量。MR 信号 $S((i, j, k), t)$ 与弛豫时间 $T_1((i, j, k), t)$ 之间的关系是非线性的，并取决于图像采集所用 MRI 协议的细节。作为补救，我们按照 Vinje 等（2023）描述如何继续，从相对于基线图像归一化的 T1 加权体素强度 $S((i, j, k), t)$ 估计注射示踪剂后的弛豫时间 $T_1((i, j, k), t)$。我们首先展示如何用人工定义的感兴趣区（ROI）归一化图像。我们还需要基线 T1 图 $T_1((i, j, k), 0)$。若不可得，我们先展示如何基于文献值创建合成基线图 $T_1((i, j, k), 0)$。

*用 Freeview 定义归一化区域*　由于 MRI 设备随时间存在变化，即使在没有预期组织物理变化的脑区，T1 加权 MR 信号也可能随时间改变。为补偿这一效应，我们使用脑中的一个 ROI，其中组织在成像期间可假定不发生变化。然后我们用该区域的中位 MR 信号对每幅图像进行归一化。

为创建 ROI，我们首先在 Freeview 中打开基线图像（`./data/freesurfer/REGISTERED/` 文件夹中的第一幅图像）：

```bash
$ freeview ./data/freesurfer/REGISTERED/20230213_073508.mgz
```

我们选择眶后部（眼后）的脂肪，因为可以假定该组织不会因 CSF 示踪剂而富集，并且在约三天的成像期内不发生改变（Eide et al., 2021）。首先，我们在 Freeview 的 3D 窗口中移动红色、绿色和蓝色平面，使它们都与脂肪组织相交（见图 5.2 右侧的 3D 面板）。对于所考虑的 MRI，把光标定位在如图 5.2 所示的体素索引 (92, 128, 168) 处是一个可行选择，因为该处所有平面都穿过眶后部。

要开始标记参考 ROI，点击 `File→New Volume`，保留默认选项，并把新卷命名为 `refroi`。创建好这个空卷后，MR 图像被覆盖；我们把卷 `refroi` 的色图改为 “Heat” 或 “Jet”，并把 “Maximum” 设为 1，以便 ROI 能显示在 MR 图像之上。接着点击 `Action→Voxel edit` 并把 “Brush value” 设为 1。在每个切片窗口中，我们标记眶后部的若干明亮白色体素；见图 5.2。注意，ROI 不应覆盖神经纤维，它们在 ROI 附近显示为黑色，由图 5.2 中的蓝色箭头指示。最后，点击 `File→Save Volume` 把卷保存到 `./data/freesurfer/mri/refroi.mgz`。

#figimg("5.2", [此图以黄色显示眶后部的 ROI，以及基线图像（用 Freeview 可视化）。蓝色箭头指示视神经，我们不希望将其纳入 ROI。], "figures/fig5_2.png", width: 84%)

*归一化*　使用上一小节创建的 ROI，我们以该 ROI 中的中位 MR 信号归一化每幅图像：

#eq("5.3", $ S((i, j, k), t) = (I((i, j, k), t)) / (op("median")_((a,b,c) in "ROI") {I((a, b, c), t)}), $)

其中 $I((i, j, k), t)$ 表示体素 $(i, j, k)$ 在时刻 $t$ 的 T1 加权图像信号，$S((i, j, k), t)$ 为归一化后的 T1 加权信号。(5.3) 在 Python 脚本 `./scripts/data-processing/normalize.py` 中实现，可用于自动归一化时刻 $t$ 的所有图像。运行该脚本还会在终端打印基线图像和后续图像的中位 T1 加权 MR 信号值。当 ROI 存于 `./data/freesurfer/mri/refroi.mgz` 时，可以看到中位值从基线的 90,157 变化到后续成像时间点的 75,767、74,486、71,435 和 69,087。这些变化说明了归一化图像的必要性。

*创建脑掩膜与合成 T1 图*　作为一阶近似，我们假定弛豫时间 $T_1$ 在整个脑实质中为常数。为确定哪些图像体素被视为属于脑，我们使用 FreeSurfer 分割输出文件 `./data/freesurfer/mri/aseg.mgz`。分割出的区域以彩色显示，图 5.3 左侧为基线 T1 加权图像。该图像中的整数体素值表示把体素分配给该受试者的 44 个不同脑区。标签与解剖区域的对应关系可在 FreeSurfer 文档中找到#footnote[见 https://surfer.nmr.mgh.harvard.edu/fswiki/FsTutorial/AnatomicalROI/FreeSurferColorLUT。]，从中可以看到标签 4、5、14、15、24、43 和 44 标识脑室等 CSF 区室。由于所有其他非零标签都表示脑组织，我们可以通过识别哪些体素带有这些数字标签来创建脑实质的二值掩膜。我们把这些体素赋值 0，并把所有其他标签设为 1，从而创建实质组织的二值掩膜。以同样方式，我们还可以给非 CSF 体素赋予取自文献的 $T_1$ 替代值，创建合成 T1 图。我们在 Python 脚本 `make_brainmask.py` 中实现这一点，使用说明见 Zapf 等（2024a）中 `scripts/data-processing` 下的 README 文件。运行该脚本会把脑掩膜以及在脑内取常数值 $T_1 = 1 "s"$ 的合成 T1 图存储到 `./data/freesurfer/mri/`。

#figimg("5.3", [左：脑的 FreeSurfer 分割（彩色）。右：通过排除标记为 CSF 的体素（例如左图中紫色的侧脑室）所创建的二值掩膜（黄色）。], "figures/fig5_3.png", width: 82%)

*从 T1 加权图像估计 $T_1$*　借助 5.4.2 节创建的合成基线 T1 图，我们已具备估计鞘内注射示踪剂后成像时刻 $t$ 未知弛豫时间 $T_1((i, j, k), t)$ 所需的一切。遵循 Valnes 等（2020），我们使用关系式

#eq("5.4", $ T_1((i, j, k), t) = f^(-1) ( (S((i, j, k), t)) / (S((i, j, k), 0)) f(T_1((i, j, k), 0)) ), $)

其中 $S(i, 0)$ 表示注射示踪剂前归一化的 MR 信号强度，函数 $f$ 则取决于所用 MRI 采集协议。这里考虑的 T1 加权 MR 图像使用磁化准备快速采集梯度回波（文献中也称为 MPRAGE）序列获得，对这些图像可在 $T_1 in [0.2 "s", 4.5 "s"]$ 范围内使用近似 $f(T_1) = A exp(-b T_1)$，其中 $A = 0.95$，$b = 1.48 "s"^(-1)$。#footnote[这些 $A$、$b$ 数值是通过把 $f(T)$ 在 $T in [0.2 "s", 4.5 "s"]$ 上拟合到 Valnes 等（2020）的补充式 (S11) 得到的。] 利用这一近似，我们可以把 (5.4) 简化为

#eq("5.5", $ T_1((i, j, k), t) = T_1((i, j, k), 0) - 1/b log (S((i, j, k), t)) / (S((i, j, k), 0)). $)

由于我们主要关心计算 CSF 示踪剂浓度，并不单独计算和存储 $T_1$ 估计值，而是在下一节的浓度计算中把 (5.5) 作为一个步骤来求值。

*从 T1 加权图像计算浓度*　我们把 (5.2) 与 (5.5) 组合成一个 Python 函数，利用 numpy 高效计算所有图像体素中的浓度。不过必须小心，因为计算 (5.5) 可能由于 T1 加权 MRI 中的噪声而得到不合理的高或低 $T_1$ 估计。如 Valnes 等（2020）所做，我们把区间 $[0.2, 4.5] "s"$ 之外的 $T_1$ 值视为不合理并归因于噪声，分别把高于/低于阈值的值设为上/下区间界。完整脚本见 `./scripts/data-processing/estimatec.py`，调用方式见 Zapf 等（2024a）中 `scripts/data-processing` 下的 README 文件。图 5.4 比较了注射后三个时间点上归一化 MR 信号与用常数 $T_1$ 值计算得到的 CSF 示踪剂浓度。

== 5.5　MRI 信息驱动的示踪剂建模

我们现在要问：上一节计算得到的全脑 CSF 示踪剂分布，在多大程度上可以用偏微分方程形式的基于物理的模型来描述？为此，我们重新审视 Mardal 等（2022，第 1 章）引入的脑内分子动力学模型，把模型简化为仅包含扩散的溶质输运：

#eq("5.6a", $ u_t - "div"(D nabla u) = 0 quad "in" (0, T] times Omega, $, above: 0.5em, below: 0.12em)
#eq("5.6b", $ u = u_d quad "on" (0, T] times partial Omega, $, above: 0.12em, below: 0.12em)
#eq("5.6c", $ u(0, dot.op) = u_0 quad "in" Omega, $, above: 0.12em, below: 0.5em)

其中 $u_0$ 表示初始条件，$u_d$ 为边界条件，$D$ 为 CSF 示踪剂的扩散张量。若有基线扩散张量图像，可用它来估计示踪剂的扩散张量，如 Valnes 等（2020）所述。这里我们做一个简化假设，对脑中的水使用标量扩散系数 $D_w = 10^(-3) "mm"^2 "s"^(-1)$，它对应 CSF 示踪剂钆布醇的 $D = 1.3 times 10^(-4) "mm"^2 "s"^(-1)$（Valnes et al., 2020）。

求解这些方程需要同时指定 $u_0$ 与 $u_d$。Mardal 等（2022，第 6 章）展示了在建模假设 $u_0 = 0$、$u_d = 1$ 且区域 $Omega$ 为整个左半球时如何求解这些方程。利用上一节得到的浓度数据，我们现在可以改进这些假设，并把边界条件定义为图像采集时刻之间的线性插值：

#eq("5.7", $ u_d(x, t) = c(x, t_i) + (c(x, t_(i+1)) - c(x, t_i)) / (t_(i+1) - t_i) (t - t_i) quad "for" quad t_i <= t <= t_(i+1), $)

其中 $t_i = {0, ..., T}$ 为图像采集时刻（相对于注射后第一幅图像），$c(x, t_i)$ 为 CSF 示踪剂浓度。这里考虑的时段从 $t = 0$（注射前图像）到注射后约 $T approx 2$ 天采集的图像。此时初始条件简单地取 $Omega$ 中 $u_0 = 0$。

我们按 Mardal 等（2022，第 3 章）所述用有限元方法数值求解方程 (5.6)。这要求安装 FEniCS（说明见随附代码仓库 Zapf et al. (2024a)）。我们使用位于 `./data/freesurfer/meshes/lh.xml` 的有限元网格。该网格按 Mardal 等（2022，第 4 章）所述生成。#footnote[为方便起见，我们在 `./scripts/mesh-generation/` 下提供了生成该网格的脚本及说明。] 由于我们希望复用 Zapf 等（2024c）的仿真代码，可以采用面向对象的编程方式，把仿真代码封装到一个类中。我们把这个类称为 `Model`，(5.6) 的数值仿真可通过类函数 `Model.forward()` 计算。

边界条件 (5.7) 在类方法 `Model.boundary_condition()` 中实现。其中，描述测量浓度 $c(x, t_(i+1))$、$c(x, t_i)$ 的有限元函数通过网格坐标（RAS 空间）与体素索引（T1 空间）之间的变换得到。Python 中的做法在脚本 `./examples/mri2fenics.py` 中有简要描述。把定义在脑网格上的任意 FEniCS 函数映射回 MRI 体积格式的逆操作，在 Zapf 等（2024a）的 `/examples` 中有描述。

现在可以通过执行仿真脚本 `./scripts/forward-model/diffusion.py` 进行仿真。默认情况下，该脚本使用注射后头三天内的所有图像作为边界条件来进行仿真。仿真完成后，可运行以下命令检查结果：

```bash
$ paraview simulation_outputs/movie.pvd
```

存储的成像时刻 $i$ 的 FEniCS 函数 $c(x, t_i)$ 可按 `./scripts/forward-model/README.md`（Zapf et al., 2024a）所述转换为 MRI 格式。图 5.4 展示了模拟浓度的矢状切片与数据的对比。虽然仿真在约 7 小时处低估了数据，但模型在约 26 小时后明显高估了浓度。这表明仅靠扩散这一种输运机制不足以解释数据，更详细的模型由 Zapf 等（2024c）研究。

== 5.6　结语

本章描述了一种从定性 MR 图像获得 CSF 示踪剂定量图的方法。该方法使我们能够估计大约四分之一的注入示踪剂实际进入了脑（Vinje et al., 2023），为本文所述基于物理的定量建模开辟了可能。在这项研究中，我们手动定义归一化区域，使预处理步骤带有主观性且耗时。这是因为我们处理的 MR 图像富含示踪剂，使现有归一化工具难以一致地使用。开发自动归一化算法——也许通过把 FreeSurfer 等工具与数据驱动的机器学习方法相结合——是未来研究的一个有趣方向。鉴于人类 CSF 示踪剂增强 MRI 能提供独特见解，预计未来几年会有更多研究组采用这一技术。用于归一化和处理这些研究所采集图像的自动算法将显著简化数据分析，并增强可从图像中获得的科学见解。

#figimg("5.4", [图像显示鞘内注射 CSF 示踪剂后不同时间点的情况，从左到右依次为：T1 加权 MRI、用合成 T1 图计算的左半球 CSF 示踪剂浓度，以及用扩散方程和个体化边界条件模拟得到的浓度。该可视化由 Freeview 获得。], "figures/fig5_4.png", width: 92%)

== 参考文献

#reflist(refs-ch05)
