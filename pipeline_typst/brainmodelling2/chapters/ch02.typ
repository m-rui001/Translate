// 第 2 章 颅内区室网格生成
#import "../template.typ": *
#import "refs_ch02.typ": refs-ch02

= 第 2 章　颅内区室网格生成：小脑、大脑、脑干与脑脊液

#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Lars Magnus Valnes、Kent-Andre Mardal]
]

#notebox[
  #text(weight: "bold", fill: c-main-d)[摘要]　计算建模可以帮助研究者进一步理解人脑内部及其周围的机制。然而，个体之间的脑几何形状存在显著差异，因此宏观模型可能需要个体化的网格。为此，我们将逐步介绍如何从 T1 加权磁共振图像制作患者个体的体积网格。所得网格将包含小脑、蛛网膜下腔、枕大池和枕骨大孔等结构。
]

== 2.1　引言

过去十年，脑与周围流体之间的输运和交换一直是研究热点，尤其是在类淋巴系统被提出并揭示其与痴呆的相关性之后（Jessen et al., 2015）。蛛网膜下腔（SAS）中的脑脊液（CSF）流动似乎对脑内溶质转移至关重要（Hornkjøl et al., 2022），并且在不同疾病之间差异显著（Eide et al., 2021）。然而，正如近年来日益清楚的那样，流体过程十分复杂，并且在蛛网膜下腔中呈现区室化分布（Mestre et al., 2018; Møllgård et al., 2023）。此外，除心搏外，还存在若干不同频率的搏动，例如睡眠波（Bojarskaite et al., 2022; Fultz et al., 2019）和呼吸（Vinje et al., 2019）。因此，我们的目标是构建软件工具，用于个体化的多物理场问题仿真，其中脑（包括小脑与脑干）、CSF 和脑膜之间的相互作用由科学计算方法来模拟。

Mardal 等（2022）讨论了为基于 FEniCS（Alnæs et al., 2015）的仿真生成表面和网格的技术。其主要关注点是基于 FreeSurfer（Fischl, 2012）提供的默认表面重建进行网格生成，即大脑灰质与白质表面以及相应的单物理场仿真。这里我们扩展了该方法，还考虑了 SAS、枕大池、中脑导水管与枕骨大孔的 CSF，以及脑干和小脑。此外，我们描述了用于标记体积、表面和界面的工具，以及在上颈部颈颅交界等处为设置边界条件所需的光滑切割工具。我们特别希望提供用于类淋巴系统（Jessen et al., 2015）全脑仿真的软件工具，其中 CSF 的黏性流与内部的孔隙弹性脑组织相互作用，并可能考虑人脑的多个区室（Piersanti et al., 2023）。

我们还将简要介绍 Surface Volume Meshing Toolkit（SVM-Tk）2.0.0 版的新功能。它是一个基于 Python 的前端界面，封装了计算几何算法库（CGAL）（Fabri et al., 2000）。SVM-Tk 将用于修复表面的缺陷和不完美之处，其函数针对脑解剖结构设计，并提供相对稳健的网格生成流程。自 Mardal 等（2022）介绍以来，它已被用于多种出版物（例如，Corti et al., 2023; Hornkjøl et al., 2022; Jzsa et al., 2023; Vinje et al., 2023）。SVM-Tk#footnote[见 https://github.com/SVMTK/SVMTK。] 的文档包括安装说明、依赖列表和 API。

本章分为三节，分别描述创建体积网格工作流程的不同部分：

#glistx((
  [使用 FreeSurfer 对颅内区室进行分割，以修正和/或补充大脑分割（如 Mardal 等（2022）所述）。],
  [为网格生成构建并修复表面，并简要介绍 SVM-Tk 的更新。],
  [创建具有尖锐边缘和唯一界面标签的网格，用于颈颅交界处的边界条件。],
))

我们鼓励读者下载并安装本章相关的数据集与工具，以便边跟随步骤边进行测试。数据集 mri2femii-chp2-dataset 可从 Zenodo 下载（Valnes and Mardal, 2024），同时还有本章的配置文件。代码与安装步骤见 Valnes（2024）。不过请注意，FreeSurfer 需要免费许可证才能运行。#footnote[见 https://surfer.nmr.mgh.harvard.edu/registration.html。]

== 2.2　颅内区室的分割

在本节中，我们将解释如何手动或借助 T2 加权磁共振成像（MRI）对 CSF 空间（中脑导水管、SAS、枕大池）进行分割，同时介绍脑干、小脑和上段脊髓的分割。

=== 2.2.1　初始分割

FreeSurfer 是一款广泛用于神经科学的开源 MRI 分析软件。#footnote[见 https://surfer.nmr.mgh.harvard.edu/。] 我们这里关心的是脑结构与区域的半自动分割。作为起点的初始分割通常由 FreeSurfer 命令 `recon-all` 提供。不熟悉的读者可参阅 Mardal 等（2022）的简要介绍；更详细的 FreeSurfer 内容推荐阅读 Fischl（2012）的综述。

`recon-all` 命令通常耗时，可能需要长达 24 小时，而且分割结果可能需要人工修正。这里不涉及这些修正，因为该主题内容相当丰富，而且 FreeSurfer 已有现成的教程与课程。#footnote[见 https://surfer.nmr.mgh.harvard.edu/fswiki/FsTutorial]

FreeSurfer 分割与表面已包含在数据集中（Valnes and Mardal, 2024）。我们可以通过执行以下命令检查数据集文件夹中的 FreeSurfer 输出：

```bash
$ export SUBJECT_DIRS=<path_to_dataset>
$ freeview --recon Gonzo
```

这将打开图形用户界面 Freeview，用于查看分割文件。以下是一些有用的 Freeview 快捷键：

#glist(
  [`PgUp` 与 `PgDn` 可用于在图像中滚动。],
  [`Alt+C` 在已加载的图像之间循环切换。],
  [`Alt+X`、`Alt+Y`、`Alt+Z` 与 `Alt+3` 分别选择矢状位、冠状位、轴位和 3D 作为主视图。],
)

图 2.1 显示了初始分割、白质分割以及构建的半球表面。此外，我们可以将光标悬停在区域上并读取名称来检查不同区域。这样便能更简单地检查分割，因为可以借此找到小脑、脑干和脑室。

#figimg("2.1", [此图显示 Freeview 图形用户界面（GUI），悬停在区域上时可读出标签与图像强度。黄色和红色曲线表示 FreeSurfer 输出的白质表面和软脑膜表面。脑的各个视图分别对应矢状位（左）、冠状位（右上）、轴位（右中）以及三维表示（右下）。], "figures/fig2_1.png", width: 80%)

=== 2.2.2　修正 FreeSurfer 分割

FreeSurfer 提供的表面是：1）CSF 与灰质交界处的软脑膜表面；2）灰质与白质之间的界面（大脑两个半球均有）。任何需要特定标签的其他表面都必须由用户创建。下面我们讨论内部 CSF 空间（脑室与中脑导水管）、外部 SAS 的 CSF 空间、脑干和小脑的表面创建。注意，各种 CSF 空间往往很薄，因此分割颇具挑战。

=== 2.2.3　中脑导水管

中脑导水管是一个感兴趣区域，特别是对特发性正常压力脑积水患者而言，因为该区域的 CSF 流速通常用相位对比 MRI 评估（Ringstad et al., 2017; Lindstrøm et al., 2018）。然而，尽管某些节段清晰可见，要获得完整、连续的中脑导水管仍颇具挑战，尤其是在年轻人中。导水管的大小因人而异，其截面积在 0.2 到 1.8 mm² 之间（Cinalli et al., 2011）。与 FreeSurfer 分割默认使用的 1 mm³ 体素分辨率相比，中脑导水管可能太小而无法自动分割。此外，中脑导水管在 FreeSurfer 分割中没有自己的标签值，可能被包含为与第三脑室相连的第四脑室的一部分。因此，如果它缺失，第三与第四脑室在分割中就会显得互不连通，如图 2.3 所示。

缺失的导水管通常可以通过在 `recon-all` 命令中加入一幅补充的 T2 加权图像来修复，前提是该图像质量与分辨率足够。否则，我们可以用 Freeview 手动分割中脑导水管。下面概述这两种方案。

*中脑导水管的手动编辑*　我们将直接在分割文件中编辑中脑导水管。因此，用以下命令在 Freeview 中打开分割与 T1 加权 MRI：

```bash
$ freeview aseg.mgz:colormap=lut:opacity=0.5 orig.mgz
```

将光标导航至脑干中的第四脑室，并用左键单击放置标记。我们选择操作 `Voxel Edit`，并可选择 `1x1` 与 `axial` 使视图只显示轴位 MRI 切片（见图 2.2）。选择 `Voxel Edit` 会打开一个窗口，我们可在其中将画笔值设为 15，即第四脑室的标签值。

#figimg("2.2", [此图显示用于手动编辑中脑导水管的 Freeview GUI 设置，光标指示步骤位置，红色十字标记中脑导水管。], "figures/fig2_2.png", width: 80%)

现在设置完成，可以开始用左键单击标记体素，并可用 `CTRL + Z` 撤销。我们要标记的体素在图像中显示为暗色，位于连接第三与第四脑室的脑干分割内部。

*T2 加权图像的配准与归一化*　在数据集 MRI2FEMii（Valnes and Mardal, 2024）中，有一幅 T2 加权图像可用于补充分割。不过，首先必须把 T2 加权图像配准到 T1 加权图像。

这可以在初始化时自动完成，也可以使用 FreeSurfer 的单独命令完成（用 `--T2` 选项指定传给 `recon-all` 的 T2 加权图像）。

如果尚未完成，以下命令执行配准：

```bash
# Convert the T2 image to size 256^3 with voxel size 1 mm^3
mri_convert -odt float -c T2.original.mgz T2.conformed.mgz
# bbregister perform within-subject cross-modal registration
bbregister --s ${SUBJECT} --mov T2.original.mgz --lta \
  transforms/T2raw.lta --init-fsl --T2
# Apply transformation to the conformed T2 image.
mri_vol2vol --mov T2.conformed.mgz --targ orig.mgz --lta \
  T2raw.lta --o T2.registered.mgz
```

首先，我们将 T2 加权图像重采样到 FreeSurfer 的 conformed 空间。然后使用 `bbregister` 进行配准。此外，需要把 FreeSurfer 环境文件夹 `SUBJECTS_DIR` 改为包含 FreeSurfer 输出的文件夹。配准以 `lta` 后缀的文件提供变换，我们将其应用于 T2 加权图像，使其与 FreeSurfer 输出对齐。

另外还可以执行两个步骤来归一化 T2 加权图像中的数值，从而得到文件 `T2.norm.mgz`：

```bash
# Rescale the T2 image.
mri_nu_correct.mni --i T2.registered.mgz --o T2.nu.mgz
mri_normalize T2.nu.mgz T2.norm.mgz
```

这些步骤尤其推荐用于建立可应用于许多患者的半自动流程。FreeSurfer 常用一种归一化#footnote[见 https://surfer.nmr.mgh.harvard.edu/fswiki/normalization。]方式，把 T1 加权图像中白质的峰值归一化到约 110。该归一化过程不能直接照搬到 T2 加权图像，但会把强度归一化到 0 到 255 的范围。另外注意，如果使用带 `-T2` 的 `recon-all`，归一化会有所不同。因此，建议用户对 `recon-all` 生成的 `T2.prenorm.mgz` 调用 `mri_normalize`。

*用 T2 加权图像增强中脑导水管*　含 CSF 的导水管被误标为脑干（标签 16）是常见问题。不过，若有一幅好的 T2 加权图像，导水管（作为 CSF）会给出强信号，因而容易识别。以下脚本在脑干区域内搜索 T2 加权图像中信号强（大于 40，假定按上述方式归一化）的体素，并把它们的标签设为第四脑室（标签 15）：

```bash
# Creates a mask of the brainstem segmentation
mri_binarize --i aseg.mgz --match 16 --o brainstem.mgz
# Creates a mask of the CSF inside the brainstem mask.
mri_binarize --i T2.norm.mgz --min 40 --mask brainstem.mgz \
  --o cerebral.aqueduct.mgz
# Categorize different voxel clusters of the mask
mri_volcluster --in cerebral.aqueduct.mgz --thmin 1 --ocn \
  aqueduct.clusters.mgz
# Create a mask of the largest voxel cluster and set the \
  value to 15
mri_binarize --i aqueduct.clusters.mgz --match 1 --o \
  cerebral.aqueduct.mgz --binval 15
# Combine the mask voxels with the freesurfer segmentation
mri_mask -transfer 15 aseg.modified.mgz cerebral.aqueduct.mgz \
  aseg.modified.mgz
```

注意这里使用了聚类过程（`mri_volcluster`）以确保体素连通。结果见图 2.3。

#figimg("2.3", [左图显示被误标为脑干的中脑导水管（用红圈高亮）。右图显示 T2 加权修正后的中脑导水管。], "figures/fig2_3.png", width: 80%)

*用 T2 加权图像分割 SAS*　分割 SAS 的方法与用 T2 加权图像分割中脑导水管类似。不过，建议通过目视检查确认分割所用阈值是否合适。具体方法如下。对 T1 与 T2 加权图像进行人工检查，可按如下方式方便地完成（见图 2.4）：

```bash
$ freeview -v T1.mgz \
  T2.norm.mgz:colormap=nih:colorscale=40,200
```

为确定最佳阈值，我们可在 Freeview 左侧调整色标。预设色图 `nih` 只显示色标范围内的数值。因此，可通过调整色标的 `min` 参数来考察不同阈值。把 `min` 参数设为 40 似乎包含了 SAS 中大部分 CSF，如图 2.4 所示。然后我们对归一化的 T1 加权图像（FreeSurfer 输出中的 `T1.mgz`）采用相同方法，但改为调整 `max` 参数，发现其约为 65。

确认阈值后，我们使用 `mri_binarize` 基于归一化 T2 图像为 SAS 的 CSF 创建初始掩膜。接着利用该命令的输出，再次通过 `mri_binarize` 去除含组织或颅骨的体素。由于 SAS 空间很薄且被褶皱分隔，它可能包含大量小的孤立簇。因此，我们用 `mri_binarize` 将 SAS 与 `aseg.mgz` 提供的脑分割合并。这将确保小的 SAS 簇与脑分割相连，从而可以利用 `mri_volcluster` 去除其他较小的簇，例如玻璃体（眼的一部分）。脑与 SAS 分割的组合可能并不完全吻合，因此在掩膜内部或边缘可能存在未标记的体素。我们用 `mri_morphology` 填充这些未标记的体素，以避免表面出现凹坑。这会覆盖原来的边界掩膜 `dura.mgz`。这些步骤由以下脚本完成：

```bash
# Create a mask of CSF in T2-weighted image.
mri_binarize --i T2.norm.mgz --min 110 --o T2.threshold.mgz
# Subtract any voxels with tissue or skull based on \
  T1-weighted image.
mri_binarize --i T1.mgz --max 65 --mask T2.threshold.mgz --o \
  SAS.mgz
# Merge mask with freesurfer segmentation.
mri_binarize --i aseg.mgz --min 1 --o dura.mgz --merge SAS.mgz
# Categorize different voxel clusters of the mask.
mri_volcluster --in dura.mgz --thmin 1 --ocn Dura.clusters.mgz
# Create a mask of the largest voxel cluster.
mri_binarize --i Dura.clusters.mgz --match 1 --o dura.mgz
# Closes any holes/concave region in the mask.
mri_morphology dura.mgz close 4 dura.mgz
```

#figimg("2.4", [归一化的 T2 加权图像，背景为归一化的 T1 加权图像。], "figures/fig2_4.png", width: 80%)

=== 2.2.4　将脑干分割扩展到脊髓

脑干及相关 CSF 空间存在两个问题：1）FreeSurfer 分割不包含完整的脑干或脊髓，如图 2.5（左）所示；2）为了得到准确的仿真结果，最好有一个光滑的界面来施加边界条件，如图 2.5（右）所示。我们注意到，切口最好垂直于预期的流动方向。

第一个问题与前面所述的导水管问题类似，即如果某个区域位于周围的掩膜之内，就应根据特定信号值对其进行扩展。具体而言，我们首先使用 `T1.mgz` 的阈值提取 2.2.3 节创建的 `dura.mgz` 掩膜内包含组织的体素。然后去除已在 FreeSurfer 分割中的体素（使用 `mri_binarize`），接着去除不连通的体素（使用 `mri_volcluster`）。我们把掩膜值设为 16（标记为脑干），并用 `mri_mask` 把这些体素转移到名为 `aseg.extended.mgz` 的 FreeSurfer 分割文件中。下面给出生成此类修正的脚本：

```bash
# Creates a mask of tissue inside the dura mask.
mri_binarize --i T1.mgz --min 65 --mask dura.mgz --o \
  brainstem.extended.mgz
# Subtracts the freesurfer segmentation from the previous mask
mri_binarize --i aseg.mgz --match 0 --mask \
  brainstem.extended.mgz --o brainstem.extended.mgz
# Categorize different voxel clusters of the mask
mri_volcluster --in brainstem.extended.mgz --thmin 1 --ocn \
  brainstem.clusters.mgz
# Create a mask of the largest voxel cluster and set the \
  value to 16
mri_binarize --i brainstem.clusters.mgz --match 1 --o \
  brainstem.extended.mgz --binval 16
# Closes any holes/concave region in the mask.
mri_morphology brainstem.extended.mgz close 4 \
  brainstem.extended.mgz
# Combine the mask voxels with the freesurfer segmentation
mri_mask -transfer 16 aseg.mgz brainstem.extended.mgz \
  aseg.modified.mgz
```

#figimg("2.5", [左图显示脑干未与脊髓相连；右图显示脑干已与脊髓相连。], "figures/fig2_5.png", width: 80%)

== 2.3　基于图像分割构建表面

借助增强后的 FreeSurfer 分割，下一步是对各个带标签的结构创建表面三角剖分。此过程我们将使用 FreeSurfer 命令 `mri_binarize`，它可生成二值体积图像和/或表面三角剖分。

我们采用表面平滑来避免尖锐边缘，其中 `--surf-smooth 0` 对应提取体素化表面。平滑会使表面不再与分割吻合，因为它在局部凸处收缩、在局部凹处扩张。在合并表面时这可能引发问题，因为它们可能不再连通。

=== 2.3.1　提取 SAS 边界表面

SAS 由狭窄通道网络组成，平滑时容易塌陷。因此，我们不基于 SAS 分割创建表面，而是利用 SAS 存在于 `dura.mgz` 边界掩膜内这一事实来创建边界表面。这意味着 SAS 可以定义为边界表面与脑分割表面之差。

```bash
# Extracting bounding surface based on the inner dura mask.
mri_binarize --i Dura.mgz --match 1 --surf-smooth 5 --surf \
  ./bounding_surface.stl
```

=== 2.3.2　提取小脑与脑干表面

小脑皮层具有精细的表面，带有亚分辨率的沟和回。我们忽略亚分辨率特征，把表面视为光滑。因此使用 FreeSurfer 命令 `mri_binarize` 创建小脑掩膜。我们把第四脑室也包含进来，这样下一步与脑干做表面并集时会更简单。然后填充掩膜中任何可能的空腔，以避免体积非单连通所带来的问题。

```bash
# Creating a mask of the cerebellum and the fourth ventricle.
mri_binarize --i aseg.modified.mgz --match 7 46 8 47 15 --o \
  cerebellum.mgz
# Fill holes that can result in surface errors.
mri_morphology cerebellum.mgz fill_holes 5 cerebellum.mgz
# Extracting cerebellum surface
mri_binarize --i cerebellum.mgz --match 1 --surf-smooth 5 \
  --surf ./cerebellum.stl
```

我们可以采用与上面相同的方法，但还会使用脑干和脑室的额外分割标签。

```bash
# Creating a mask of the brainstem, with thalamus and ventral \
  diencephalon of each hemisphere.
mri_binarize --i aseg.modified.mgz --match 10 28 16 15 14 60 \
  49 --o brainstem.mgz
# Fill holes that can result in surface errors.
mri_morphology brainstem.mgz fill_holes 5 brainstem.mgz
# Extracting brainstem surface
mri_binarize --i brainstem.mgz --match 1 --surf-smooth 5 \
  --surf ./brainstem.stl
```

以下把全部命令收集到一个 bash 脚本中：

```bash
$ bash get_surface --cerebellum --brainstem
```

== 2.4　使用 SVM-Tk 创建网格

用 FreeSurfer 创建的表面是一组没有一致取向的三角形。SVM-Tk 利用 CGAL 中的工具自动强制一致取向（Gueziec et al., 1998）。

为避免有限元仿真中出现非物理行为，我们要求所有单元通过面（而不仅是通过顶点或边）相连。我们利用 `validate_mesh` 函数检查构建的体积网格中是否存在危险的连接。然而，去除这些连接可能产生连锁效应，因此更可取的做法是在创建体积网格之前先准备好合适的表面网格。下面详细介绍修复表面的技术。

在 2.3 节中，我们用命令 `get_surface` 创建了三个名为 `brainstem.stl`、`cerebellum.stl` 和 `dura.stl` 的表面。可以用 `--white`、`--pial` 与 `--ventricles` 选项运行该命令，创建以下表面：`lhwhite.stl`、`rhwhite.stl`、`lhpial.stl`、`rhpial.stl` 与 `ventricles.stl`。

表面 `.stl` 文件可按如下方式载入 SVM-Tk：

```python
import SVMTK as svm
<name> = svm.Surface("<name>.stl")
```

=== 2.4.1　SVM-Tk 中的表面修复

FreeSurfer 生成的表面常见若干问题：

#glistx((
  [多个表面互不连通。],
  [表面可能缺失三角形。],
  [三角形长宽比变化很大。],
))

为解决第一个问题，我们假定面积最大的表面是主表面并应保留，用 `keep_largest_connected_component` 去除其他表面。然后，为解决第二个问题，我们调用 `fill_holes` 函数确保表面中没有缺失的面。最后，利用 `isotropic_remeshing` 函数解决第三个问题，它按给定的边长对表面重新三角剖分。还建议使用 `smooth_taubin` 对表面进行平滑，这是 Mardal 等（2022，第 3 章）引入的保体积平滑器。这些函数将确保我们得到一个封闭表面。不过，表面中可能存在自交，可用 `repair_self_intersection` 函数修复。该函数相当复杂，细节请参阅 SVM-Tk 的文档与示例。

=== 2.4.2　SVM-Tk 中的表面调整

如前所述，构建的体积网格可能因为非相邻/不连通顶点之间的短距离而出现危险连接，这常发生在脑表面的褶皱中。可以通过提高网格分辨率或先在较低分辨率下预处理表面来解决。第一种方案自然会增加计算成本。因此，本节关注第二种方案，即把表面调整到与网格分辨率相匹配（见图 2.6）。

#figimg("2.6", [左图显示在较高分辨率下处理的软脑膜表面，右图显示在较低分辨率下处理的软脑膜表面。右图中褶皱之间的间隙更大，因为较低分辨率下的处理会造成更大的分离。以与体积网格相同的分辨率处理表面，将降低出现坏边和坏顶点的可能性。], "figures/fig2_6.png", width: 80%)

作为预处理步骤，我们会用比 2.4.1 节更大的边长调用 `isotropic_remeshing`。接着，如 Mardal 等（2022，第 3 章）所示，利用 `separate_narrow_gaps` 函数把褶皱之间的距离分开。该函数的工作方式是沿表面法向的相反方向逐步分离非相邻顶点，直到最近的顶点由一条边相连。

上一节和本节中的函数已合并为一个 Python 函数（Valnes, 2024）。

=== 2.4.3　表面的并集（白质、脑干和小脑）

为了获得包住脑室系统的表面，我们合并小脑、脑干和白质表面。合并过程按顺序取并集（见图 2.7）。由于小脑与白质表面互不相交，我们先取小脑与脑干的并集，然后再加入白质。注意，`union` 命令会修改表面对象，之后应使用 2.4.1 节中的函数进行修复。我们在相关代码中提供了用于这种顺序并集的实用函数 `sequential_union`（Valnes, 2024）：

```python
brainstem.union(cerebellum)
white.union(brainstem)
```

有时脑室表面没有被合并后的表面所包裹。因此，2.4.4 节将介绍修复该问题的方法。

#figimg("2.7", [此图展示将多个表面合并为单一表面的过程。], "figures/fig2_7.svg", width: 80%)

=== 2.4.4　解剖学正确性

我们前面创建并修复了若干相邻表面，原则上可用这一方法生成网格。然而，这些表面是独立创建的，彼此之间没有信息。因此，可能存在明显不符合解剖学的重叠或交叉表面。

此类缺陷的例子如下：

#glist(
  [软脑膜表面与硬脑膜边界表面重叠/交叉。],
  [小脑与软脑膜表面重叠/交叉。],
  [小脑与硬脑膜边界表面重叠/交叉。],
  [脑室表面通过除枕大池以外的通道与 SAS 相连。],
)

这些缺陷可以通过在不同情形下使用 SVM-Tk 函数 `enclose`、`embed` 与 `expose` 来修复。如图 2.8 所示，`enclose` 会逐步扩张直到包住另一个表面，`embed` 会逐步收缩直到嵌入另一个表面，`expose` 会逐步收缩直到表面互不相交。这些函数还会继续逐步处理，直到表面之间至少相隔一条边，从而把表面分开。

#figimg("2.8", [最左图显示两个圆的初始状态，其余各图显示对红色棋盘格圆分别应用 `enclose`、`embed` 与 `expose` 函数后的结果。这些图仅用于说明这些函数的作用。], "figures/fig2_8.svg", width: 72%)

我们建议采用以下方法：第一种缺陷通常由边界表面的平滑造成，使软脑膜表面突出。下面用 `enclose` 在局部扩张硬脑膜表面来修复：

```python
svm.enclose(dura, lhpial)
svm.enclose(dura, rhpial)
```

类似地，为解决第二和第三种缺陷，我们先用 `expose` 把小脑与软脑膜表面分开：

```python
svm.expose(cerebellum, lhpial)
svm.expose(cerebellum, rhpial)
```

然后，用 `embed` 把小脑表面从硬脑膜表面移开，以确保小脑周围有 CSF 通路：

```python
svm.embed(cerebellum, dura)
```

最后，我们可能发现脑室系统通过枕大池以外的更多位置与 SAS 相连。在某些情况下，脑室表面可能远远延伸到白质表面之外，例如在侧脑室颞角附近（见图 2.9）。我们先取脑室系统与白质表面的并集，然后同时使用 `enclose` 和 `embed`：

```python
white.union(ventricles)
svm.enclose(white, ventricles)
svm.embed(ventricles, white)
```

#figimg("2.9", [此图显示侧脑室表面（蓝色），它延伸到小脑、脑干与白质合并后的表面之外。], "figures/fig2_9.png", width: 80%)

=== 2.4.5　创建枕大池流体通路

为避免 SAS 与脑室系统之间出现非预期的通路，我们使用 `enclose` 和 `embed` 函数在表面之间强制分隔。前面的表面操作确保 SAS 与脑室系统之间没有非预期的 CSF 通路。然而，枕大池可能已被阻塞，因此需要重新构建枕大池通路。我们使用实用函数 `make_cisterna_magna`，它会在脑室表面与白质表面之间创建一个连接圆柱。然后，从白质表面中减去枕大池，从而形成一条从 SAS 到脑室的流体通路。

```python
cisterna_magna = make_cisterna_magna(ventricles, white, radius)
white.difference(cisterna_magna)
```

== 2.5　为边界条件创建平面表面

Monro–Kellie 学说（Mokri, 2001）指出颅内容积保持恒定，这意味着动脉与静脉中搏动性血流引起的体积变化由 CSF 流动来平衡（Baldent, 2014）。近来，呼吸对静脉—CSF 耦合的作用也被提出作为 CSF 流动的主要驱动力（Vinje et al., 2019）。无论如何，通过枕骨大孔的流动至关重要，通常将作为边界条件包含在内。

创建垂直于流动的边界是有利的，这样可以避免边界伪影。因此，我们希望用一个垂直于中心线的平面同时裁剪脑干表面与硬脑膜表面。为避免中心线差异造成误差，我们仅使用较小的脑干表面来定义垂直平面，然后用该平面裁剪两个表面。这通过 `get_foramen_magnum` 完成，它要求我们定义一个 $z$ 平面。我们把 $z$ 平面定义得比小脑表面在 $z$ 方向低 10 个单位。

```python
z0 = cerebellum.span(2)[0] - 10
foramen_magnum = get_foramen_magnum(brainstem, z0)
```

我们可以把裁剪表面保存为 `.stl` 文件，供以后使用。用 `clip` 函数以该平面裁剪网格，如下面的代码片段所示：

```python
dura.clip(foramen_magnum)
white.clip(foramen_magnum)
```

=== 2.5.1　构建具有尖锐边界的网格

我们构造一个 `Domain` 对象来构建体积网格：

```python
surfaces = [dura, lhpial, rhpial, white, ventricles]
domain = svm.Domain(surfaces, smap)
```

变量 `smap` 是一个 `SubdomainMap` 对象，用于在网格构建过程中设置子域标签。详细说明见 Mardal 等（2022，第 3 章）以及 SVM-Tk 的文档。

SVM-Tk 中默认的网格构建不保留尖锐边界，因为我们的脑中本来不存在这样的边界。然而，在人工边界（如上面所述的枕骨大孔）处，保持尖锐性是一个优点。因此，我们将展示如何在网格中以不同复杂程度保留尖锐边界。做法是保留尖锐边，即相邻面法向之间夹角超过阈值角（设定在约 60–90 度）的边。

在 SVM-Tk 中，有两种向网格构建添加边的主要方法，即 `Domain` 类的函数 `add_sharp_border_edges` 和 `add_border`。`add_border` 很直接，它通过添加表示相连边的一列点来纳入网格。它还会检查新边界是否与先前添加的边界重叠，因为重叠可能导致构建崩溃。

函数 `add_sharp_border_edges` 以表面和阈值角为主要输入，其工作方式是找出表面中超过阈值的边，然后用 `add_border` 函数添加这些尖锐边。随着几何体变得更复杂，我们可能会失去对潜在尖锐边界的追踪。因此，我们也可以选择只包含给定平面或表面附近的尖锐边，只需将其作为参数传给 `add_sharp_border_edges`。这样便能更简单地保留由 `clip` 函数创建的边。我们使用 60 度的阈值角，并将 `mesh_resolution` 设为 84。

```python
domain.add_sharp_border_edges(white, foramen_magnum, 60)
domain.add_sharp_border_edges(dura, foramen_magnum, 60)
domain.create_mesh(84)
```

变量 `mesh_resolution` 用于除以表面的最小包围半径，以得到网格构建中单元尺寸的上界。

=== 2.5.2　检查网格质量

我们简要讨论了网格质量这一主题，但如何衡量它呢？有多种评估网格质量的方法。例如，ParaView 提供了范围广泛的检查，可用于获取更多信息。这里，我们会把网格中每个四面体的二面角作为网格质量度量。二面角是四面体中两个三角形平面之间的夹角。作为粗略的起点，我们希望二面角在 10 到 70 度之间。具有尖锐角的单元通常称为薄片（sliver），已知它们会导致仿真不稳定。

当薄片是满足网格划分准则的唯一可能构型时，就会产生薄片。因此，我们添加的约束（即表面与尖锐边）越多，出现薄片的可能性就越大。这可以通过使用 `exude`、`lloyd`、`perturb` 和 `odt` 等网格优化函数来缓解，SVM-Tk 为相应的 CGAL 实现提供了 Python 封装（Cheng et al., 2000; Du et al., 1999; Du and Wang, 2003; Tournois et al., 2009）。

在图 2.10（左）中，我们绘制了二面角的初始分布，以及随后分别进行 `odt` 和 `exude` 优化后的分布。可以看到优化函数带来了显著变化，但优化也可能移除有问题的四面体，导致体积网格中缺失四面体，如图 2.10（右）所示。函数 `dihedral_angles` 给出体积网格中每个单元的最小二面角。

#figimg("2.10", [左图蓝色为初始二面角分布，红色为 `odt` 优化与 `exude` 优化后的分布。右图显示由于优化（即移除而非重构）而缺失的四面体。], "figures/fig2_10.svg", width: 80%)

=== 2.5.3　边界分割

我们希望给枕骨大孔标记不同的边界标签，以便更简单地设置边界条件。这可以用 `boundary_segmentation` 函数完成，它将根据尖锐边对构建网格的给定表面进行分割。表面可以用指示包住该子域的子域标签来指定，也可以用表示两个子域之间界面的元组来指定（0 表示非网格边界）。该方法应在导出网格之前应用，因为优化可能会移除界面标签。

```python
domain.boundary_segmentations((1, 0), 60)
```

得到的分割见图 2.11。

#figimg("2.11", [左图显示子域标记，其中 SAS 设置为较低不透明度；右图显示平面边界具有与 SAS 边界不同的边界标签。], "figures/fig2_11.png", width: 80%)

== 2.6　结语

在本章中，我们扩展了 Mardal 等（2022）的工作，把小脑、脑干和脑脊液也纳入个体化网格。该方法包括为不同子域与界面添加标记，使网格适用于多物理场仿真。我们还提出了处理合并来自 MRI 的多个表面时常遇问题的方法与工具，因为这些表面常常重叠，产生非物理特征。最后，所得网格可以转换为不同格式，并载入 FEniCS 等有限元软件。

== 参考文献

#reflist(refs-ch02)
