#import "../template.typ": *

= 第 8 章　脊髓无创电刺激与磁刺激的建模研究

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Sofia Rita Fernandes、Ricardo Salvador、Mamede de Carvalho、Pedro Cavaleiro Miranda]]

== 1　无创脊柱刺激建模研究的相关性

脊髓 (SC) 是一组复杂的神经通路和神经核，在其中产生基本的反射反应，并在周围器官和大脑中心之间进行感觉信息和运动指令的传输。脊髓损伤（SCI）、肌萎缩侧索硬化症（ALS）和中风等各种疾病引起的脊柱功能障碍会导致运动能力和感觉知觉下降，导致痉挛、疼痛和肌肉无力\[1\]。电流已被应用于脊髓以治疗慢性疼痛，尤其是由外伤或炎症性疾病引起的脊髓损伤引起的慢性疼痛。然而，该手术通常涉及通过手术将电极引入硬膜外腔，这通常会导致患者感染风险和医疗费用较高\[2\]。非侵入性电和磁脊柱刺激可以以与皮质刺激技术类似的方式调节脊髓通路反应，例如经颅直流电刺激 (tDCS) 和经颅磁刺激 (TMS) \[3, 4\]。自 2008 年以来，使用经皮脊髓直流电刺激 (tsDCS) 对人类进行的探索性临床研究显示了脊髓伤害性和运动回路反应神经调节的证据（例如 \[5, 6\]）。重复脊髓磁刺激（重复 tsMS 或 r-tsMS）也已应用于 SCI 患者的腰部区域，观察到对运动脊髓功能的影响 \[7, 8\]。

计算模型研究是了解皮质和脊髓刺激的生物物理学并预测可能的临床结果的强大工具。中枢神经系统电磁刺激的作用主要依赖于神经组织中感应的电场（EF）。这些 EF 可能有助于抑制或促进神经元反应，并由刺激传递特性决定。在tDCS和tsDCS中，空间分布受到电极数量、位置、设计（形状和结构）、电流强度和极性（阳极/阴极）的影响；这同样适用于 TMS 和 tsMS 中的线圈位置、形状、方向和刺激参数 \[9, 10\]。使用真实人体模型预测 EF 和电流分布有助于优化刺激方案，以解决与特定临床功能障碍相关的神经目标 \[11,12,13,14,15,16,17\]。这些预测的准确性将取决于诸如体积元素的类型（六面体或四面体）、组织几何形状和刺激源几何形状（电极、线圈）表示的准确性以及所考虑的组织生物物理特性的准确性等因素。

关于 tsDCS 期间 EF 空间分布的计算研究很少。这些研究采用基于不同年龄健康志愿者的高分辨率磁共振成像 (MRI) 的真实人体模型，并测试了胸椎和腰椎 SC 的不同电极组合 \[18,19,20\]。这些模型主要假设简单的电极几何形状和各向同性组织，并且大多基于六面体网格，不涉及复杂的组织界面处理，需要在计算便利性和缺乏边界精度之间进行权衡。在过去的 5 年里，我们开发了基于四面体的人体躯干模型，并研究了 tsDCS 和 tsMS 脊髓中的电流密度和 EF 分布。我们还引入了脊髓白质和肌肉组织的各向异性特性 \[21, 22\]。本章描述了模型设计步骤和仿真方法。总结了 tsDCS 和 tsMS 预测的主要 EF 特征，并最终讨论了建模结果与 tsDCS 临床应用的相关性。

== 2　创建逼真的人体体积指挥模型

与皮质建模研究类似，用于脊柱刺激研究的准确人体模型需要高分辨率磁共振成像 (MRI) 来正确分割脊髓及其周围组织的内部结构。每个方向的分辨率应优于 1 × 1 × 1 mm #super[3]，以便区分脊髓白质 (spinal-WM) 和脊髓灰质 (spinal-GM)，因为平均横向直径仅为 6–13 mm \[23\]。分割会产生不同的组织掩模，这些组织掩模将被转换并处理成三角表面网格。所有表面网格都必须组装成一个完整的模型，并通过称为非流形组装的过程识别每个组织边界，该过程为每个组织及其界面生成不同的壳。在此操作之后，每个壳可以在体积网格创建指定的过程中转变为填充有四面体体积单元的域。六面体网格的生成速度比四面体网格更快，因为它们直接基于构成每个组织掩模的原始像素。然而，这些类型的网格可能会在组织之间的界面处的电流和电场 (EF) 的预测值中引入误差，正如在 tDCS 中观察到的那样 \[24\]。因此，基于四面体网格的模型可以更好地了解组织间界面的刺激效果，特别是在脊髓 CSF/WM 和 WM/GM 界面中。图 1 总结了获得基于四面体网格的真实人体模型的基本步骤。

#figimg("1", [人体逼真模型设计的基本步骤], "figures/ch08_fig1.jpg", width: 92%)

获取用于真实人体脊柱模型的全身 MRI 是一个困难且耗时的过程。然而，网络上有全身模型，可以提供可用于生成表面和体积网格的组织掩模，例如虚拟群体 (ViP) 系列 \[25\]。ViP 是一组根据人类健康志愿者的 MRI 数据创建的详细高分辨率解剖模型。其中包含针对使用有限元方法 (FEM) 进行建模而优化的简化 CAD 文件 \[25\]。这些模型用于上述基于六面体网格的建模研究。

前面描述的研究中使用的四面体模型是根据 ViP 模型 Duke 中选定的组织掩模设计的，对应于一名 34 岁男性。所考虑的组织面罩是靠近 SC 和刺激源的组织面罩。选择14种组织：皮肤、脂肪（包括皮下脂肪组织，SAT）、肌肉、骨骼、心脏、肺、内脏（由胃、肝脏、胰腺、小肠、大肠组成）、椎骨、椎间盘、硬脑膜、脑脊液（CSF）、小脑、脑干和SC \[21, 22\]。考虑到 SC 解剖学的一般知识 \[26\] 以及使用国家医学图书馆 (NLM) 的 Visible Human Data Set (VHD) 和 Visible Human Project® (www.nlm.nih.gov/research/visible/visible\_ human.html) 对每个 SC 节段 GM 宽度和形状的相对测量，设计了脊柱 GM 组织并将其添加到模型中。使用 Mimics 软件 (v16) 将选定的掩模转换为表面网格，如图 2 所示。使用 3-matic 模块执行表面网格优化程序，以获得适合成功创建四面体体积网格的所有组织的非流形组件，考虑到最小单元质量为 0.3。对于 tsDCS，仅在并入电极后才获得体积网格。全身模型在大腿水平和肘部上方被截断，以缩短计算时间。最终模型产生了大约 2000 万个四面体体积单元，在配备两个主频为 3.2 GHz 和 48 GB RAM 的四核 Intel® Xeon® 处理器的计算机上大约需要 6-7 小时才能生成。

#figimg("2", [顶行：人体模型中使用的表面网格。底行：每个脊柱区域中 WM 和 GM 体积网格的 2D 轴向视图。], "figures/ch08_fig2.jpg", width: 84%)

== 3　无创脊柱刺激（NISS）中的电场计算

非侵入性脊柱刺激 (NISS) 计算 EF 的方法包括图 3 中总结的四个步骤：模型中电极和线圈的设计和放置、为组织和电极材料分配电导率（对于 tsDCS）、使用有限元方法 (FEM) 计算 EF 以及 EF 预测分析。

#figimg("3", [在 NISS 中计算 EF 的程序步骤], "figures/ch08_fig3.jpg", width: 92%)

=== 3.1　tsDCS 中的电极模型和刺激参数

电极型号。第一个 tsDCS 建模研究中假设的电极模型是凝胶或海绵的矩形棱柱，具有上部矩形等电位面 \[18,19,20\]。tDCS 研究考虑了具有较高复杂性的电极模型，导致电极连接器附近的皮质 EF 出现轻微的空间变化 \[27\]。因此，添加到我们的人体模型中的电极具有更复杂的设计：电极被建模为与矩形凝胶层接触的导电橡胶矩形棱柱。每个垫中的金属连接器表示为橡胶垫上表面上的矩形，反映了我们实验实验室中可用电极的尺寸（图 4a）\[21\]。

#figimg("4", [研究中考虑的电极几何形状：(a) 凝胶、橡胶垫和连接器尺寸；(b) 用人体模型模拟的电极组合 \[21, 22\]], "figures/ch08_fig4.jpg", width: 84%)

将电极放置在椎骨棘突 (s.p.) 上以及不位于 SC 上方的区域：右三角肌 (rD)、脐 (U)、右髂嵴 (rIC) 和颈颏角 (CMA)。总共对 11 个不同的电极组合进行了建模，如图 4b 所示。电极组合 T10-rD、T10-U、C7-rD、C7-CMA 和 C4-CMA 已用于实验研究 \[5,28,29,30,31,32\]。电极组合 T10-rIC、T8-U、T8-rIC、L2-rD 和 L2-T8 尚未应用。由于有利的建模预测，我们小组在实验研究中使用了 Montage C3-T3 \[22\]。

测定材料的电导率。对生物组织的电特性进行了文献综述。表 1 列出了基于本综述的直流电流的各向同性电导率值。文献中报道了多种数值；优选在体温不低于 36°C 且死后 24 小时内使用四点电导率测量法在人体组织中以低于 10 kHz（低频范围）的频率确定的值。

#tab("1", [人体躯干模型中组织的各向同性电导率 (σ) \[ 21 , 22 \]], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*3,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[组织]], [#strong[σ（S/米）]], [#strong[参考文献]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [皮肤],
  [0.435],
  [\[33\]],
  [脂肪],
  [0.040],
  [\[34\]],
  [肌肉],
  [0.355（平均）],
  [\[35\]],
  [肺],
  [0.046（平均）],
  [\[35\]],
  [心],
  [0.535（平均）],
  [\[34, 36\]],
  [内脏（肝脏、胰腺、胃、小肠和大肠、空气）],
  [0.123（AV）],
  [\[34, 36, 37\]],
  [椎骨/骨],
  [0.006],
  [\[34\]],
  [椎间盘],
  [0.200],
  [\[34\]],
  [硬脑膜],
  [0.030],
  [\[38\]],
  [脑脊液],
  [1.790],
  [\[39\]],
  [脑干],
  [0.154],
  [\[34\]],
  [小脑],
  [0.290（平均）],
  [\[34\]],
  [脊髓WM],
  [0.143],
  [\[34\]],
  [脊髓GM],
  [0.333],
  [\[34\]],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

一些各向同性电导率 (σ) 被确定为平均值：

#glist(
  [σ #sub[肌肉] 被确定为横向和纵向值的算术平均值（分别为 0.043 和 0.667 S/m，来自 Rush 等人 \[35\]）。],
  [σ #sub[lungs] 也由 Rush 等人确定。\[35\]，使用狗肺的直流测量（在文献检索中未找到人类值），考虑通货膨胀（0.042 S/m）和通货紧缩（0.051 S/m）之间的平均值。],
  [σ #sub[heart] 是心肌 (0.461 S/m \[36\]) 和心腔（被认为充满血液，σ #sub[blood] = 0.625 S/m \[34\]）电导率的体积加权平均值，使用模型中这些组织的体积。],
  [σ #sub[viscera] 是模型中存在的所有内脏组织电导率的体积加权平均值：肝脏 (0.123 S/m \[36\])、胰腺 (0.130 S/m \[37\])、胃以及大肠和小肠（被视为软组织 – 0.200 S/m \[34\]）。],
  [σ #sub[小脑] 是皮质 WM 和 GM 电导率的体积加权平均值，考虑了 Damasceno 等人的小脑 WM 和 GM 相对体积。\[40\]。])

脊髓 WM 是一种由于其纤维方向而具有相当大的各向异性的组织，沿尾-吻方向具有较高的电导率。脊髓-WM 电导率由张量表示，该张量使用有关纤维的空间取向以及纵向和横向电导率之间的比率的信息。脊柱轴是根据沿 SC 尾-吻方向的一组 1 毫米厚的圆柱形切片的质心点确定的。这组点的 x 和 y 坐标分别拟合为七项和六项的傅里叶级数，作为 z 的函数。这些解析表达式用于确定脊柱轴的切线方向。这构成了 SC 的纵向（长）方向，也定义了横向（trans）平面，由两个正交方向 trans1（右-左，rl）和 trans2（腹侧-背侧，vd）组成。接下来，考虑体积约束 $upright(bold(4)) / upright(bold(3)) bold(pi) bold(sigma)_(bold(l o n g)) (bold(sigma)_(bold(t r a n s)))^(upright(bold(2))) = upright(bold(4)) / upright(bold(3)) bold(pi) bold(sigma)_(bold(i s o t r o p i c))^(upright(bold(3)))$ \[54\]，确定脊柱 WM 的纵向和横向电导率值，其中 σ #sub[long] = 10 σ #sub[trans]，导致 σ #sub[long] = 0.664 S/m 和 σ #sub[trans] = 0.066 S/m。在局部坐标系中分配初始对角电导率矩阵，对角线元素等于电导率值 σ #sub[trans1]、σ #sub[trans2] 和 σ #sub[long]，其中 σ #sub[trans1] = σ #sub[trans2] = σ #sub[trans]。然后根据方程式使用变换矩阵 S 在参考坐标系中旋转该矩阵。(1) 对于每个网格节点。

#eq("1", $ mat(delim: "[", sigma_(bold(x x)), sigma_(bold(x y)), sigma_(bold(x z));  sigma_(bold(y x)), sigma_(bold(y y)), sigma_(bold(y z));  sigma_(bold(z x)), sigma_(bold(z y)), sigma_(bold(z z))) = bold(S) mat(delim: "[", bold(sigma)_(bold(t r a n s) upright(bold(1))), upright(bold(0)), upright(bold(0));  upright(bold(0)), bold(sigma)_(bold(t r a n s) upright(bold(2))), upright(bold(0));  upright(bold(0)), upright(bold(0)), bold(sigma)_(bold(l o n g))) bold(S)^(- upright(bold(1))) $)

变换矩阵是由与先前确定的脊柱轴的纵向和横向方向对齐的向量构建的。使用 MATLAB 脚本（MATLAB v2015b 软件）计算每个网格节点中的电导率矩阵。该电导率矩阵的每个组成部分都经过平滑处理，以尽量减少不连续性。使用零相位数字滤波器进行平滑。在 COMSOL（COMSOL Multiphysics，版本 4.3b）中对电导率矩阵分量进行插值，以获得每个体积元素的电导率张量。

还考虑了肌肉的各向异性特性：确定了靠近刺激源和 SC 的肌肉群的电导率张量。根据解剖学已知的肌纤维方向，为这些肌肉分配不同的横向和纵向电导率（σ #sub[trans] = 0.043 S/m，σ #sub[long] = 0.667 S/m，\[35\]）。为每个肌肉网格节点分配一个对角电导率矩阵，其中对角矩阵系数的值根据纤维方向而定：颈部、三角肌和腹部肌肉的 σ #sub[xx] = σ #sub[yy] = σ #sub[trans] 和 σ #sub[zz] = σ #sub[long]，以及 σ #sub[yy] = σ #sub[zz] = σ #sub[trans] 和 σ #sub[xx] = σ #sub[long]胸肌和背部肌肉。没有进行肌肉电导率张量的旋转。

我们模型中考虑的凝胶是我们实验实验室中可用的凝胶 - Signa 凝胶（Parker Laboratories, Inc.），根据 Minhas 等人的说法，其电导率为 σ #sub[gel] = 4 ± 1 S/m。\[41\]。使用四点探针测量橡胶垫电阻，将橡胶垫视为有限材料层并遵循 Smits \[42\] 中描述的方法，其电导率估计为 σ #sub[橡胶] = 44 ± 1 S/m。

=== EF 计算

使用有限元法对人体体积导体模型进行生物物理计算。使用 COMSOL Multiphysics 4.3b 中的 AC/DC 模块计算模型中表示的生物组织和电极材料中感应的电流密度和 EF，该模块求解拉普拉斯方程，得到电势 ψ，∇.(σ∇ψ) = 0。边界条件根据 Miranda 等人的方法实现。\[15\]：所有内部边界中电流密度的法向分量、外部边界中的电绝缘以及作为等势面的电极连接器的连续性。根据之前发表的研究（例如 \[5\]），使用 COMSOL 的浮动电位边界条件调整阳极和阴极之间的电位差，以便通过电极注入的电流为 2.5 mA。通过采用电势 Φ、$arrow(bold(E)) = - upright(bold(nabla)) bold(phi.alt)$ 的梯度，计算网格单元所有节点中的 EF ($arrow(bold(E))$)。电流密度 ($arrow(bold(J))$) 使用欧姆定律 $arrow(bold(J)) = bold(sigma) arrow(bold(E))$ 确定，其中 σ 是相应组织的电导率。假设所有组织都是纯电阻性的，具有单位相对介电常数 (ε #sub[r])。在腰部电极组合中，第一个电极被定义为阳极，第二个电极被定义为阴极（例如，在 L2-T8 电极组合中，L2 是阳极，T8 是阴极），而在颈部电极组合中，则相反（例如，在 C3-T3 电极组合中，C3 是阴极，T3 是阳极）。反转极性会反转 EF 的方向，但不会影响其幅度或其分量的幅度 \[43\]。

考虑到脊柱 WM 和肌肉的各向异性，对 11 个电极组合进行了模拟。对于七个胸椎和腰椎电极组合，还考虑所有组织各向同性或仅考虑脊柱 WM 的各向异性进行模拟，总共 7 × 3 + 4 = 25 次模拟。每个模型都有 2.6 × 10 #super[7] 自由度，在配备两个主频为 3.2 GHz 和 48 GB RAM 的四核 Intel® Xeon® 处理器的计算机上，每次模拟的求解时间约为 150 分钟。

=== EF分析

使用 MATLAB 脚本对从 COMSOL 导出的结果进行后处理进行分析。关于神经调节效应预测做出以下假设：之前的 tDCS 临床研究报告，当向头皮施加 1 mA 的连续电流时，人类运动皮层的神经兴奋性会发生持久且极性依赖性的变化 \[44\]。米兰达等人。\[15\] 预测，当向头皮施加 1 mA 电流并重现 tDCS 临床试验中提到的相同条件时，运动皮层手柄中的平均 EF 幅度高于 0.15 V/m。该研究中计算的 EF 值与其他研究预测的值非常一致 \[例如13、27\]。因此，只要脊髓 GM 或 WM 中的平均 EF 超过 0.15 V/m，就认为可能发生神经调节作用。

EF根据三个相关方向分解为三个正交向量：

#glist(
  [$arrow(bold(E))_(bold(l o n g))$ – 与上一节中定义的 SC 纵轴相切，从尾侧指向喙侧],
  [$arrow(bold(E))_(bold(v d))$ – 垂直于第一个，包含在 yz 平面内并从腹侧指向背侧],
  [$arrow(bold(E))_(bold(r l))$ – 垂直于前两个并从右向左指向])

在脊髓 WM 和脊髓 GM 中研究了 EF 幅度及其沿 SC 长度的分量的空间分布，考虑了 1 毫米厚的轴向切片（垂直于 z 轴）的平均值。SC 中 EF 的空间变化总是以 SC 节段来报告，其位置并不总是与具有相同名称的椎骨的位置一致，特别是在腰椎和骶椎节段的情况下，它们远离具有相同名称的椎骨。

=== 3.2　tsMS 中的线圈模型和刺激参数

=== 线圈型号

图 8 线圈（Magstim 的双 70 mm 线圈）是根据图 5 使用 MATLAB 脚本进行建模的 \[9\]。该脚本需要一个包含人体模型所有节点的输入文件，并通过 GUI 计算线圈中心的位置，用户可以在 GUI 中设置预期位置。线圈的中心（顶点）放置在两个位置上（图 5）：

#glist(
  [T12 s.p.，根据感应 EF 有两个线圈方向，距离皮肤表面 24 mm \[45\]：感应 EF 指向上下方向 (T12-IS)；感应 EF 指向左右方向 (T12-LR)],
  [C5 s.p.，线圈距离皮肤表面 32 mm，感应场指向 IS 方向 (C5-IS)])

#figimg("5", [tsMS 模拟中考虑的线圈位置和方向。从左到右：T12-IS、T12-LR、C5-IS], "figures/ch08_fig5.jpg", width: 84%)

=== EF计算与分析

tsMS 中诱导的 EF 来自两个分量的总和。第一项是初级 EF (d $arrow(bold(A))$ /dt)，它仅取决于线圈的几何形状，因为准静磁近似适用于这种情况 \[46\]。第二项是次级 EF (− $arrow(nabla)$ Φ)，它取决于模型的几何形状、初级 EF 和组织的电特性。主要 EF 是使用 MATLAB 脚本确定的，如 Salvador 等人所述。\[9\]。考虑到用于评估运动皮层反应的单脉冲 TMS 中使用的标准值，引入了刺激参数：频率 f = 3.5 kHz 的正弦电流和 2.8 kA 的电流幅度，导致最大 dI/dt = 61.54 A/μs，这对应于手部肌肉激活的平均阈值 \[47\]。

将初级 EF 值导入 COMSOL，以使用 COMSOL Multiphysics AC/DC 模块 (v5.2a) 计算次级 EF。组织的电特性被认为与 tsDCS 模拟中的相同，因为所考虑的刺激位于低频区域 (\< 10 kHz)。准静电近似被认为与应用于 tsDCS 的边界条件相同。总 EF 由这两个分量的矢量和得出。tsMS 模拟包含 2.7 × 10 #super[7] 自由度，在配备两个主频为 3.2 GHz 的四核 Intel® Xeon® 处理器和 48 GB RAM 的计算机上大约需要 60 分钟才能求解。

EF 分析应用了先前为 tsDCS 描述的方法，用于计算 E #sub[long]、E #sub[vd] 和 E #sub[rl] 分量及其沿 SC 长度的空间分布。

== 4　NISS 电场的主要特征

NISS 过程中产生的 EF 可能会引起沿 EF 方向定向的脊髓神经元跨膜电位的变化，就像皮质刺激技术一样 \[9,48,49\]。这些变化将决定脊髓回路中此类刺激的神经调节潜力。在非侵入性脊柱刺激的背景下，迄今为止发表的建模研究仅涉及 tDCS，并在 EF 空间分布方面报告了类似的结果。大部分电流密度沿着位于电极和 SC 目标段之间的皮肤、脂肪和肌肉区域传播。SC 和周围组织（椎骨、椎间盘、脑脊液和硬脊膜）的形状和形态似乎有助于局部最大值的存在 \[19,20,21\]。我们的 NISS 模型中预测的 EF 的主要特征以及它如何随组织特征和建模假设而变化，将在以下部分中讨论。

=== 4.1　tsDCS 中的预测

迄今为止在人体模型中发表的所有研究中，预计 SC 中 tsDCS 产生的 EF 幅度在位于刺激电极之间的区域的脊柱节段中达到最大值 \[18,19,20,21,22\]。我们的四面体模型也预测了同样的情况。图 6 显示了脊柱 WM 中 EF 幅度的分布，考虑到颈椎、胸椎或腰椎 SC 上至少有一个电极的电极组合。EF 在位于电极位置之间的 SC 段中达到最大值。EF 幅度及其分量的值在脊髓 WM 和 GM 中 1 毫米厚的切片上取平均值，如第 1 节中所述。3.1.表 2 显示了每个电极组合的最大平均值和预测发生的相应脊柱节段。它还介绍了 EF 高于 0.15 V/m 的段范围。EF 最大值通常位于脊髓-GM 和脊髓-WM 的相同节段。在胸部和腰部电极组合中，脊柱-GM 和脊柱-WM 中的 EF 最大值大致相同，而在颈椎电极组合中，脊柱-WM 中的 EF 最大值更高。这可能是因为与椎管的其他部分相比，C3 和 C6 节段之间的区域中高导电性 CSF 的体积小两到三倍，从而导致更大的电流集中在这些区域，从而影响相邻 WM 节段中的 EF。L2-T8 和 T8-rIC 是使腰部区域 EF 最大化的电极组合，腰部区域是与下肢感觉运动功能相关的大多数脊髓回路的所在地。因此，这些电极组合可能会导致下肢感觉运动反应产生更大的神经调节结果。考虑到上肢感觉运动功能，这同样适用于 C3-T3。

#figimg("6", [脊髓-WM 中的 EF 幅度：顶行，颈部电极组合；底行，胸椎和腰椎电极组合。相应的色标表示在每行末尾的右侧，但 C7-rD 除外，它表示在相应分布的右侧。每个绘图的矢状平面中的椎骨、椎间盘和电极位置以黑色和灰色表示], "figures/ch08_fig6.jpg", width: 84%)

#tab("2", [EF最大绝对值和最大区域位置对应的脊柱节段], [
  #set text(size: 8.0pt)
  #table(
  columns: (1fr,)*7,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[电极组合]], [#strong[脊髓GM]], [#strong[脊髓WM]], [#strong[]], [#strong[]], [#strong[]], [#strong[]], [#strong[EF 最大 (V/m)]], [#strong[最大位置]], [#strong[EF\>0.15V/m]], [#strong[EF 最大 (V/m)]], [#strong[最大位置]], [#strong[EF\>0.15V/m]], [#strong[]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [C7-rD],
  [0.16; 0.17],
  [C6; T3],
  [C6-C7、T2-T5],
  [0.17; 0.19],
  [C7; T3],
  [C6-C7、T2-T5],
  [C7-CMA],
  [0.24],
  [C7],
  [C5-T1],
  [0.38],
  [C7],
  [C4-T1],
  [C4-CMA],
  [0.14],
  [C4],
  [–],
  [0.29],
  [C5],
  [C2-T1],
  [C3-T3],
  [0.44],
  [C6],
  [C1-T4],
  [0.49],
  [C7],
  [C1-T5],
  [T8-U],
  [0.30],
  [L3],
  [T11-Filum],
  [0.30],
  [L3],
  [T11-Filum],
  [T8-rIC],
  [0.36],
  [L3],
  [T10-Filum],
  [0.36],
  [L3],
  [T10-Filum],
  [T10-U],
  [0.27],
  [L5],
  [L1-丝],
  [0.27],
  [L5],
  [L1-丝],
  [T10-rIC],
  [0.34],
  [L5],
  [L1-丝],
  [0.33],
  [L5],
  [L1-丝],
  [T10-rD],
  [0.29],
  [T9],
  [T5-T12],
  [0.31],
  [T9],
  [T5-T12],
  [L2-rD],
  [0.29],
  [L1],
  [T6-Filum],
  [0.30],
  [L1],
  [T6-Filum],
  [L2-T8],
  [0.37],
  [L3],
  [T10-Filum],
  [0.37],
  [L3],
  [T10-Filum],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

图 7 显示了脊髓 GM 和脊髓 WM 中沿 SC 长度归一化为最大值的平均 EF 幅度的分布图。两种组织中的分布非常相似，并且具有一个共同电极的电极组合在平均幅度分布中具有相似的模式。电极之间达到最大 EF 值，并且预计在具有靠近最大 EF 区域远端边缘的椎骨电极的电极组合中出现最小值。

#figimg("7", [颈椎电极组合（顶行）和胸腰椎电极组合（中行和底行）沿 SC 长度的 EF #sub[mag] 轮廓标准化为脊柱-GM（左）和脊柱-WM（右）中的最大值。电极的位置由垂直的灰色条表示，脊柱节段的位置在每个轮廓的右侧以灰色表示。rIC 电极位于 SC 尾端下方，因此未显示], "figures/ch08_fig7.jpg", width: 84%)

SC 中沿纵向 (E #sub[long])、腹侧背侧 (E #sub[vd]) 和左右 (E #sub[rl]) 方向的 EF 分量在所研究的电极组合中具有不同的幅度和对总幅度的相对贡献，特别是在将胸部和腰部电极组合与 CMA 电极组合进行比较时。在胸部和腰部电极组合中，E #sub[long] 比其他组件大三到六倍（图 8，左）。在颈部电极组合中，E #sub[long] 可以比 EF 震级最大区域中的其他组件大 10-20 倍，除了背腹位置，即 C4-CMA 和 C7-CMA（图 8，右侧，灰线）。在 CMA 电极组合中，E #sub[vd] 与 E #sub[long] 相当，甚至对总 EF 幅度具有更高的贡献 (\> 0.60 E #sub[max])，但在电极之间的脊柱 WM 段中。先前的研究还预测了具有优先纵向方向的 EF \[18, 20\]。这可以通过脑脊液的高电导率（比周围组织大一个数量级）以及 SC 电缆形状的解剖结构来解释。

#figimg("8", [所选电极组合中 EF 分量轮廓标准化为脊柱 WM 中的最大值：左，T8-U、T8-rIC、T10-U 和 T10-rIC 中的 E #sub[long] /E #sub[max]；右，宫颈电极组合中的 E #sub[vd] /E #sub[max]。电极的位置由垂直的灰色条表示，脊柱节段的位置也在每个轮廓的右侧以灰色表示。rIC 电极位于 SC 尾端下方，因此未显示], "figures/ch08_fig8.jpg", width: 84%)

电极位置会影响 EF 及其成分的分布。对于 SC 上方有电极的电极组合，E #sub[long] 的符号在远离电极之间区域的电极边缘附近发生变化，导致幅度急剧下降（图 8，左）。CMA 电极组合的腹背放置特征导致电极之间存在较大的 E #sub[vd] 分量（图 8，右）。

=== SC 解剖结构对 EF 的影响

解剖结构似乎会影响 tsDCS 在 SC 中诱导的 EF。图 7 中显示的 EF 曲线具有出现在相同位置的局部峰值，而与电极组合无关。这肯定是由于两个主要原因：首先，相邻组织之间电导率的差异导致界面处EF的较大变化；其次，由于椎骨骨边缘、椎间盘侵入，以及由于其高导电性而导致电流集中在脑脊液中，可能会导致脑脊液变窄。图 9 显示了所选胸椎、腰椎和颈椎电极组合的常见 EF 热点位置。考虑到沿 z 轴 1 毫米厚切片中 EF 幅度与 CSF 体积的分布，对于 EF 高于 0.15 V/m 的区域中的所有电极组合，EF 幅度随着 CSF 体积的减小而增加。这种关系可以用胸椎和腰椎电极组合的负斜率线性拟合函数和颈椎电极组合的逆拟合函数来量化，确定系数大于0.5 \[21, 22\]。Fiocchi 等人也预测了 CSF 体积和 EF 值之间的反比关系。\[19\]。

#figimg("9", [EF 幅度的体积图显示了胸腰椎 (a) 和颈椎 (b) 脊柱 WM 选定区域的局部最大值。在每幅图下方，将 EF 最大值和相关解剖特征（脑脊液体积最小值、椎骨和椎间盘体积最大值）绘制为 z 坐标的函数。每个图中都标有标签，标记了最大位置], "figures/ch08_fig9.jpg", width: 84%)

=== 电导率假设对 EF 的影响

针对 T10-U 电极组合进行了另外两项研究，以量化在考虑以下因素时预测中引起的变化：研究 (1)，完全各向同性模型与脊柱 WM 和肌肉的各向异性，以及研究 (2)，不同的各向同性电导率值。选择这个电极组合是因为它在 LS 段中呈现出更高的 EF，并且可以与 Parazzini 等人之前的研究进行比较。\[18\]。

图 10 总结了在考虑脊柱 WM 和肌肉的各向异性（各向异性 2）、仅脊柱 WM 的各向异性（各向异性 1）和所有组织的各向同性（各向同性）时对 EF 幅度的影响。各向异性对脊柱 WM 中 EF 的影响是增加电极之间脊柱节段的幅度。各种各向异性设置之间的差异由图 10（左图）中的红线表示。各向异性 1 和各向异性 2 差异很小，平均值≤0.024 V/m，表明肌肉各向异性对脊柱 EF 的影响较小。肌肉组织与 SC 不相邻：椎骨、硬脊膜、硬膜外脂肪和脑脊液位于肌肉和 SC 之间的电流路径中，这些组织的电导率和形状的组合可能有助于减少由于肌肉各向异性而对 EF 的影响。各向异性还在 CSF/WM 和 WM/GM 界面引入局部最大值热点。这在选定脊柱节段的横向切片上的 EF 分布中很容易观察到，也如图 10（右图）所示。各向异性 1 和 2 在 L2 和 L5 段的 CSF/WM 界面以及 S2 段的 GM 角附近呈现小热点区域，这些区域在各向同性模型中没有出现 \[21\]。

#figimg("10", [左图，研究 1 的 T10-U 中的平均 EF 幅度分布，考虑了三种电导率考虑因素：各向同性、各向异性 1、各向异性 2。电极的位置由垂直灰色条表示，脊柱节段的位置也用灰色表示。右图：T10-U 的三种不同电导率模型中选定片段的 SC 横向切片。色标与图6相同，从0到0.5 V/m], "figures/ch08_fig10.jpg", width: 84%)

所有电极组合中各向同性和两个各向异性模型之间的最大和平均差异是在 EF 幅度高于 0.15 V/m 的区域确定的。Anisotropic 2 呈现总 EF 震级的最高值，正如 T10-U 所见。对于总 EF、E #sub[long] 和 E #sub[vd] 幅度，模型之间的平均差异约为 0.01 V/m，但 T10-rIC 和 T8-rIC 中 E #sub[long] 分量的各向异性 1 和各向同性之间的差异最大可达 0.131 V/m。对于所有电极组合，E #sub[rl] 在各向同性模型中可以忽略不计。

研究 2 考虑两组电导率值：各向同性 1（四面体模型中使用的值）和各向同性 2（Parazzini 等人在 tsDCS 建模研究中考虑的值）。\[18\]，菲奥基等人。\[19\] 和库克等人。\[20\]。各向同性 1 值取自表 1。各向同性 2 值如下：σ #sub[skin] = 0.100 S/m；σ#sub[脂肪] = 0.078 S/m；σ #sub[肌肉] = 0.160 S/m；σ #sub[骨/椎骨] = 0.020 S/m；σ #sub[肺] = 0.076 S/m；σ #sub[心] = 0.534 S/m (av); σ #sub[内脏] = 0.0254 S/m; σ #sub[磁盘] = 0.161 S/m；σ #sub[SC/神经] = σ #sub[SC/硬脑膜] = 0.017 S/m；σ#sub[CSF] = 1.59 S/m；σ #sub[延髓/中脑/脑桥] = σ #sub[脑干] = 0.0276 S/m。图 11 显示了每个电导率组中标准化为最大值的脊柱 WM 上的平均 EF 幅度分布。这种归一化被认为是为了评估由于电极位置和解剖特征而导致的电导率对 EF 的影响。

#figimg("11", [对于 T10-U 电极组合，对于各向同性 1 和各向同性 2 组电导率值，沿 z 方向标准化到脊柱 WM 中的最大值的平均 EF 幅度分布。两个分布之间的差异也由虚线表示。T10 电极位置以灰色表示。字母“A”标记连接器位置。右侧的垂直灰色条表示每个 SC 段的位置], "figures/ch08_fig11.jpg", width: 84%)

各向同性的 2 组值导致脊柱 WM 和 GM 中的 EF 提高了 2 倍。这两个分布几乎重叠，具有相同的峰值位置，但 T10 连接器附近除外，此处差异较大 (0.23 E #sub[mag] /E #sub[max])。对于脊髓 GM 和 EF 组件也观察到类似的结果，各向同性 2 在脊髓 GM 的 LS 区域中呈现出更大的 E #sub[long]、E #sub[vd] 和 E #sub[rl] 分别为 2、4 和 5 倍，而在脊髓 -WM 中则全部为 2 倍。在两个模型中 E #sub[rl] 几乎为零。改变电导率值将影响 EF 幅度，但不会影响其空间分布，保留解剖形态引起的特征。

=== 4.2　tsMS 中的预测

SC 中的 EF 分布是针对 tsMS 计算的，考虑了两个线圈放置位置，一个放置在颈部 C5 s.p 上。具有下-上导向的诱导 EF (C5-IS)，另一个位于腰椎 SC 上，在 T12 s.p. 中。在腰椎放置中，考虑了两种线圈排列，产生左右方向的感应 EF (T12-LR) 和上下方向的感应 EF (T12-IS)。图 12 显示了三个 tsMS 模拟的 EF 幅度。在所有情况下，靠近线圈的后 SC 区域的 EF 较高。对于脊髓 WM 和 GM，C5-IS tsMS 最大平均 EF 值在 T1 段中分别为 14.6 V/m 和 11.0 V/m，比 C3-T3（具有更高 EF 值的 tsDCS 电极组合）高 30 倍。T12-LR tsMS 在 L3 段的脊髓 WM 和 GM 中分别达到最大平均值 14.4 V/m 和 5.4 V/m，T12-IS tsMS 在 L1 段的脊髓 WM 和 GM 中分别达到最大平均值 20.5 V/m 和 20.4 V/m。T12-LR 和 T12-IS tsMS 产生的最大 EF 分别比在腰部区域（即 T8-rIC 和 L2-T8）最大化 EF 的 tsDCS 电极组合中达到的值高 30 倍和 60 倍。

#figimg("12", [tsMS 中 C5-IS（左中）、T12-IS（右中）和 T12-LR（右）线圈放置的脊髓 WM 中的 EF 幅度分布。左图显示了颈椎 tsMS（红线）和腰椎 LR 和 IS tsMS（蓝线）的选定脊髓区域。相应的色标位于每个图的右侧], "figures/ch08_fig12.jpg", width: 84%)

线圈的方向将对 SC 中的 EF 方向产生强烈影响。当放置线圈以感应 IS 取向的 EF 时，EF 具有较大的纵向分量，并且 E #sub[long] 对总 EF 的贡献最高。这可以在脊柱 GM 和脊柱 WM 轮廓中观察到，如图 13（顶行和底行）所示。在 C5-IS 中，E #sub[vd] 分量也有很大的贡献，该分量在脊柱 GM 中不存在，可能是由于脊柱 WM 各向异性，因为与腰部区域相比，颈部区域呈现出具有较大背腹方向的部分。LR 方向产生强 E #sub[rl] 分量，该分量占总 EF 幅度的大部分。

#figimg("13", [在 C5-IS tsMS（顶行）、T12-LR tsMS（中行）和 T12-IS tsMS（底行）中，EF 成分轮廓标准化为脊髓 GM 和脊髓 WM 中的最大值。线圈顶点的位置用黑色圆圈表示，脊柱节段的位置也在每个轮廓的右侧用灰色表示], "figures/ch08_fig13.jpg", width: 62%)

与 tsDCS 相比，tsMS 的影响随着距源距离的增加而降低得更快。这与皮质刺激的建模研究一致，该模型显示使用图 8 线圈的 TMS 具有更高的 EF 焦点和更小的皮质深度 \[50\]。这种效应可以在局部峰附近选定脊柱节段的横向切片中的 C3-T3 tsDCS 和 C5-IS tsMS 的 EF 幅度中观察到（图 14）。当比较 C3 和 T1 节段中的 EF 时，tsMS 中最大值和最小值之间的相对差异总是较高，并且 SC 中 EF 幅度从背侧到腹侧区域减小的模式在 tsDCS 的任何脊柱节段中都没有看到。

#figimg("14", [对于 C3-T1 SC 段，C3-T3 tsDCS 和 C5-IS tsMS 期间切片中局部最大值处的 EF 幅度。在右侧，每个切片中 EF 幅度的百分比变化以条形图的形式呈现，每个条形上方都有脊髓 GM 和脊髓 WM 中的值。色标和切片方向显示在右列中 \[51\]], "figures/ch08_fig14.jpg", width: 62%)

解剖结构也可能对 tsMS 局部热点中的 EF 产生影响，因为图 13 中的轮廓呈现出在 tsDCS 和 tsMS 中具有相同位置的局部最大值。这些效应也在 tsDCS、tDCS 和 TMS 的其他建模研究中观察到 \[10,15,21\]。在图14所示的切片中，震级热点出现在背角和腹角附近，在所有表示的节段中tsDCS和tsMS的相同区域中，这表明由于CSF变窄以及CSF/WM和WM/GM界面处的电导率不连续而产生的解剖学影响。

=== 4.3　建模结果对 NISS 临床应用的影响

这里介绍的所有 tsDCS 和 tsMS 建模研究在不同脊柱区域的 SC 值均高于 0.15 V/m。这表明不同的电极组合和线圈位置可以实现 SC 中特定目标区域的神经调节。颈部和胸部 tsDCS 在健康人类志愿者中的应用显示了上肢和下肢运动和感觉反应的脊髓神经调节的证据，具体取决于椎骨电极的放置 \[6,28,31\]。最近的腰椎重复 tsMS 应用于脊柱病变患者的实验研究观察到刺激后痉挛减少，膀胱功能改善 \[7, 8\]。表 3 总结了每个 tsDCS 电极组合和 tsMS 线圈位置 E \> 0.15 V/m 的脊柱节段以及相应的相关功能区域。这些刺激技术被认为是运动康复计划的可能辅助手段\[6,20,22\]。已知 EF 会根据神经元相对于电场的方向改变神经元静息电位，从而促进或抑制其放电能力。例如，在 tsMS-LR 中，具有较大神经调节效应的神经元将是定向于左右方向的神经元。NISS 神经调节选择性不仅取决于电极之间或线圈附近的片段，还取决于相对于所获得的场的神经元方向，正如之前的皮质刺激建模和实验研究中所观察到的那样 \[10\]。

#tab("3", [tsDCS 与 tsMS 设置和可能临床目标之间的对应关系], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*4,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[tsDCS 刺激]], [#strong[]], [#strong[]], [#strong[]], [#strong[电极组合]], [#strong[EF \> 0.15 V/m 的脊柱节段]], [#strong[相关感觉运动功能区]], [#strong[]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [C7-rD],
  [C6-C7、T2-T5],
  [上肢、上胸部],
  [],
  [C7-CMA],
  [C4-T1],
  [肩胛带、上肢],
  [],
  [C4-CMA],
  [C2-T1],
  [颈部、膈肌、肩胛带、上肢],
  [],
  [C3-T3],
  [C1-T5],
  [颈部、膈肌、肩胛带、上肢、上胸部],
  [],
  [T8-U],
  [T11-终丝],
  [腹部器官、骨盆带、下肢、盆底],
  [],
  [T8-rIC],
  [T10-终丝],
  [骨盆带、下肢、盆底],
  [],
  [T10-U],
  [L1-终丝],
  [骨盆带、下肢、盆底],
  [],
  [T10-rIC],
  [L1-终丝],
  [骨盆带、下肢、盆底],
  [],
  [T10-rD],
  [T5-T12],
  [中、下胸廓],
  [],
  [L2-rD],
  [T6-终丝],
  [腹部器官、骨盆带、下肢、盆底],
  [],
  [L2-T8],
  [T10-终丝],
  [腹部器官、骨盆带、下肢、盆底],
  [],
  [tsMS 刺激],
  [],
  [],
  [],
  [C5-IS],
  [C5-T3],
  [膈肌、肩胛带、上肢、上胸部],
  [],
  [T12-LR],
  [L2-S3],
  [骨盆带、下肢],
  [],
  [T12-IS],
  [T10-终丝],
  [腹部器官、骨盆带、下肢、盆底],
  [],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

尽管 tsMS 预测的 EF 幅度比 tsDCS 高出约 30 倍，但比较磁刺激和电刺激的有效性并不简单。与 DC 刺激不同，tsMS 诱导具有更复杂时间曲线的 EF，其中包含以低频重复的短暂刺激。需要进一步的实验研究来了解这两种技术的相对生理有效性及其背后的生物物理机制。此外，tsDCS 的一个主要优点是便携性和更容易获得刺激设备，这使其对家庭治疗很有吸引力，而且副作用可能更少 \[4\]。

NISS 还可能诱导神经再生。麦凯格等人。\[52\]观察到硬膜外刺激后 SCI 动物模型中脊髓轴突再生的指导，当应用 0.3-0.4 V/m 的纵向 EF 时，这与 tsDCS 电极组合模型预测的 EF 相似。此外，上述 tsMS 实验研究中看到的功能恢复的一种可能解释是脊髓轴突再生 \[7, 8\]。尽管人类 SC 再生的 EF 值可能与动物中测定的值不同，但轴突再生应被视为非侵入性脊髓刺激的可能临床效果。

由于不同的电极和线圈位置会导致不同的目标脊柱区域，并且由于 EF 空间分布和方向的变化，因此建议 NISS 应用采用组合建模-实验方法，根据预期的脊柱临床目标预测刺激条件和参数的适当选择。

== 5　非侵入性脊髓刺激建模研究的前景

非侵入性脊柱刺激建模研究可以为这些技术的临床应用提供有用的指导，旨在恢复经常因脊柱病变或神经退行性疾病导致的轴突变性和神经元死亡而受损的脊髓回路。然而，人们对电磁刺激如何改变神经元功能和再生方式知之甚少。了解神经元刺激背后的生物物理学对于微调 NISS 技术预期结果的模型预测非常有用。

特别是对于 tsDCS，实验研究在脊髓运动反应的测量中呈现出不同的结果，特别是在颈椎 SC 中。未来的研究应该模拟 tsDCS 期间和之后 EF 对脊髓神经元跨膜电位的影响，考虑不同的区域（颈椎、胸椎和腰椎）和不同的脊髓反射回路，考虑到不同的电极几何形状和位置，以检查 EF 分布的差异是否可以解释观察到的结果的变异性。脊髓神经元建模也可能有助于推断刺激特定目标的最佳电极设置和电极组合。在定义特定脊髓细胞目标的神经调节所需的电流和 EF 模式后，可以使用反问题方法优化电极组合。最近，这已被用于皮质刺激\[53\]。

正如之前的研究所观察到的那样，受试者间的变异性是脊髓刺激 EF 分布的决定因素 \[18, 20\]。建模结果表明，解剖学特征（例如椎管形状和电导率的异质性）会影响 SC 中 EF 热点的位置。为了测试这一点，我们重复了 C5-IS tsMS 和 C3-T3 tsDCS 计算，模型中所有生物组织的电导率为 0.2 S/m（软组织电导率）（图 15）：平均 EF 曲线中的峰值不会出现在均质模型中；因此，这些峰值是由于组织的不同电导率与解剖形态相结合造成的。由于我们的四面体网格仅基于一种人体模型，因此未来的工作应该比较不同模型中的 EF 分布，以解决 EF 空间剖面中解剖特征的影响。帕拉齐尼等人。\[18\]使用六面体网格在四种不同的模型中提出了 tsDCS 后的 EF 预测：在这项研究中，电流密度和 EF 分布在儿童模型中呈现更大的值，这也表明与年龄和体型相关的效应。

#figimg("15", [沿着脊柱-WM 长度的平均 EF 幅度分布在 C5-IS tsMS（左图）和 C3-T3 tsDCS（右图）中标准化为最大值。线圈顶点的位置用黑色圆圈表示，电极的位置用垂直的灰色条表示，脊柱节段的位置在每个轮廓的右侧用灰色表示], "figures/ch08_fig15.jpg", width: 84%)

这些观察结果证明了个性化建模的相关性。未来的生物医学研究应该致力于开发使用管道对 MRI 图像进行半自动分割的软件，这将有助于创建个体模型。这些模型可应用于 NISS 计算研究，使用神经元电路模型和互易原理，根据每个患者的需求优化 tsDCS 临床方案，告知电极数量、几何形状和位置、电流和电荷传输。MRI 中组织的精确分割需要高空间分辨率，因为 SC 结构的尺寸为 1 毫米或更小，例如脊髓根和背根神经节。这里提出的模型基于 1.5 T 扫描仪上健康志愿者的 MRI 分割，使用可以优化图像对比度和分辨率的序列来进行分割，以尽可能缩短采集时间。分辨率从 0.5 × 0.5 × 1.0 mm #super[3] 到 0.9 × 0.9 × 2.0 mm #super[3] 体素尺寸变化，导致总扫描时间约为 6 小时 \[25\]。对于临床环境中的大多数患者来说，长时间和频繁的 MRI 采集可能难以忍受。3-7 T 的 MRI 扫描仪可以在更短的扫描时间内提供更高的分辨率，并有助于优化全身模型。因此，模型的改进将与提高 MRI 分辨率和采集时间的策略共同发展。

模型研究应通过实验研究进行验证，以推断安全限度和不良影响，并确定康复所需的长期效果所需的频率和刺激时间。tsDCS 中针对人类患者和健康对照的实验研究有所增加，并且应用 tsMS 的研究很少，但结果的高度可变性表明需要更多的临床研究，以增加可为验证 NISS 建模结果提供金标准的证据。体外和体内研究也与确定脊髓回路的神经调节和受损脊髓神经元的轴突再生的阈值 EF 相关，通过应用于细胞培养物和动物模型的电生理技术进行测量。

无创脊柱刺激是一个采用多学科方法的新兴研究领域。它可以成为治疗许多脊髓感觉运动功能障碍的强大辅助疗法。建模和实验方法的结合对于针对每个患者的需求优化脊柱临床目标的 NISS 应用至关重要。

== 参考文献

#reflist((
  [Pierrot-Deseilligny, A., & Burke, D. (2012). The Circuitry of the Human Spinal Cord: Spinal and Corticospinal mechanisms of movement. Cambridge, UK: Cambridge University Press.],
  [Molnar, G., & Barolat, G. (2014). Principles of cord activation during spinal cord stimulation. Neuromodulation, 17 (Suppl 1), 12–21.],
  [Nitsche, M. A., et al. (2008). Transcranial direct current stimulation: State of the art 2008. Brain Stimulation, 1 (suppl 3), 206–223.],
  [Rossi, S., et al. (2009). Safety, ethical considerations, and application guidelines for the use of transcranial magnetic stimulation in clinical practice and research. Clinical Neurophysiology, 120 (suppl 12), 2008–2039.],
  [Cogiamanian, F., et al. (2008). Effect of spinal transcutaneous direct current stimulation on somatosensory evoked potentials in humans. Clinical Neurophysiology, 119, 2636–2640.],
  [Hubli, M., et al. (2013). Modulation of spinal neuronal excitability by spinal direct currents and locomotion after spinal cord injury. Clinical Neurophysiology, 124 (suppl 6), 1187–1195.],
  [Krause, P., et al. (2004). Lumbar repetitive magnetic stimulation reduces spastic tone increase of the lower limbs. Spinal Cord, 42, 67–72.],
  [Niu, T., et al. (2018). A Proof-of-Concept Study of Transcutaneous Magnetic Spinal Cord Stimulation for Neurogenic Bladder. Scientific Reports, 8 (suppl 1), 12549.],
  [Salvador, R., et al. (2011). Determining which mechanisms lead to activation in the motor cortex: a modeling study of transcranial magnetic stimulation using realistic stimulus waveforms and sulcal geometry. Clinical Neurophysiology, 122, 748–758.],
  [Thielscher, A., et al. (2014). Impact of the gyral geometry on the electric field induced by transcranial magnetic stimulation. NeuroImage, 54 (suppl 1), 234–243.],
  [Bikson, M., & Datta, A. (2012). Guidelines for precise and accurate computational models of tDCS. Brain Stimulation, 5 (3), 430–431.],
  [Datta, A., et al. (2009). Gyri-precise head model of transcranial direct current stimulation: Improved spatial focality using a ring electrode versus conventional rectangular pad. Brain Stimulation, 2 (4), 201–207.],
  [Dmochowski, J. P., et al. (2011). Optimized multi-electrode stimulation increases focality and intensity at target. Journal of Neural Engineering, 8 (4), 046011.],
  [Edwards, D., et al. (2013). Physiological and modeling evidence for focal transcranial electrical brain stimulation in humans: a basis for high-definition tDCS. NeuroImage, 74, 266–275.],
  [Miranda, P. C., et al. (2013). The electric field in the cortex during transcranial current stimulation. NeuroImage, 70, 48–58.],
  [Opitz, A., et al. (2015). Determinants of the electric field during transcranial direct current stimulation. NeuroImage, 109, 140–150.],
  [Ruffini, G., et al. (2014). Optimization of multifocal transcranial current stimulation for a weighted cortical pattern targeting from realistic modeling of electric fields. NeuroImage, 89, 216–225.],
  [Parazzini, M., et al. (2014). Modelling the current density generated by transcutaneous spinal direct current stimulation (tsDCS). Clinical Neurophysiology, 125 (suppl 11), 2260–2270.],
  [Fiocchi, S., et al. (2016). Cerebellar and Spinal Direct Current Stimulation in Children: Computational Modeling of the Induced Electric Field. Frontiers in Human Neuroscience, 10, 522.],
  [Kuck, A., et al. (2017). Modeling trans-spinal direct current stimulation for the modulation of the lumbar spinal motor pathways. Journal of Neural Engineering, 4 (suppl 5), 056014.],
  [Fernandes, S. R., et al. (2018). Transcutaneous spinal direct current stimulation of the lumbar and sacral spinal cord: a modelling study. Journal of Neural Engineering, 15 (suppl 3), 036008.],
  [Fernandes, S. R., et al. (2019a). Cervical Trans-Spinal Direct Current Stimulation: a modelling-experimental approach. Journal of Neuroengineering and Rehabilitation, 16 (1), 123.],
  [Frostell, A., et al. (2016). A Review of the Segmental Diameter of the Healthy Human Spinal Cord. Frontiers in Neurology, 7, 238.],
  [Salvador, R., et al. (2017). Tetrahedral vs hexahedral meshes in tCS realistic head modelling. Brain Stimulation, 10 (2), 436–443.],
  [Christ, A., et al. (2010). The Virtual Family - development of surface-based anatomical models of two adults and two children for dosimetric simulations. Physics in Medicine and Biology, 55 (suppl 2), N23–N38.],
  [Standring, S., et al. (2008). Grey’s anatomy: the Anatomical Basis of Clinical Practice 40 #super[th] edition. London: Churchill Livingston Elsevier.],
  [Saturnino, G. B., et al. (2015). On the importance of electrode parameters for shaping electric field patterns generated by tDCS. NeuroImage, 120, 25–35.],
  [Cogiamanian, F., et al. (2011). Transcutaneous spinal cord direct current stimulation inhibits the lower limb nociceptive flexion reflex in human beings. Pain, 152 (2), 370–375.],
  [Dongés, S. C., et al. (2017). Concurrent electrical cervicomedullary stimulation and cervical transcutaneous spinal direct current stimulation result in a stimulus interaction. Experimental Physiology, 102 (10), 1309–1320.],
  [Vergari, M., et al. (2012). Additive After-Effects of Spinal and Cortical DC Stimulation on Human Flexion Reflex Pathways. Journal of the Peripheral Nervous System, 17, S57–S57.],
  [Bocci, T., et al. (2014). Cathodal transcutaneous spinal direct current stimulation (tsDCS) improves motor unit recruitment in healthy subjects. Neuroscience Letters, 578, 75–79.],
  [Nierát, M., et al. (2014). Does Trans-Spinal Direct Current Stimulation Alter Phrenic Motoneurons and Respiratory Neuromechanical Outputs in Humans? A Double-Blind, Sham-Controlled, Randomized, Crossover Study. Journal of Neuroscience, 34 (43), 14420–14429.],
  [Geddes, L. A., & Baker, L. E. (1967). Specific Resistance of Biological Material-a Compendium of Data for Biomedical Engineer and Physiologist. Medical & Biological Engineering, 5 (3), 271–292.],
  [Haueisen, J., et al. (1997). Influence of tissue resistivities on neuromagnetic fields and electric potentials studied with a finite element model of the head. IEEE Transactions on Biomedical Engineering, 44 (8), 727–735.],
  [Rush, S., et al. (1963). Resistivity of body tissues at low frequencies. Circulation Research, 12, 40–50.],
  [Surowiec, A., et al. (1987). Invitro Dielectric-Properties of Human-Tissues at Radiofrequencies. Physics in Medicine and Biology, 32 (5), 615–621.],
  [Osswald, K. (1937). Measurement of the conductivity and dielectric constants of biological tissues and liquids by microwave. Hochfrequentz Tech. Elektroakustik, 49, 40–49.],
  [Struijk, J. J., et al. (1993). Excitation of dorsal root fibers in spinal cord stimulation: a theoretical study. IEEE Transactions on Biomedical Engineering, 40 (7), 632–639.],
  [Baumann, S. B., et al. (1997). The electrical conductivity of human cerebrospinal fluid at body temperature. IEEE Transactions on Biomedical Engineering, 44 (3), 220–223.],
  [Damasceno, A., et al. (2014). The Clinical Impact of Cerebellar Grey Matter Pathology in Multiple Sclerosis. PLoS One, 9 (5), e96193.],
  [Minhas, P., et al. (2010). Electrodes for high-definition transcutaneous DC stimulation for applications in drug-delivery and electrotherapy, including tDCS. Journal of Neuroscience Methods, 190 (2), 188–197.],
  [Smits, F. M. (1958). Measurement of Sheet Resistivities with the Four-Point Probe. The Bell System Technical Journal, 37, 711–718.],
  [Ruffini, G., et al. (2013). Transcranial Current Brain Stimulation (tCS): Models and Technologies. IEEE Transactions on Neural Systems and Rehabilitation Engineering, 21 (3), 333–345.],
  [Nitsche, M. A., & Paulus, W. (2000). Excitability changes induced in the human motor cortex by weak transcranial direct current stimulation. The Journal of Physiology, 527 (Pt 3), 633–639.],
  [Fernandes, S. R., et al. (2016). Electric Field Distribution in the Lumbar Spinal Cord during Trans-Spinal Magnetic Stimulation. Clinical Neurophysiology, 128, e48–e50.],
  [Haus, H. A., & Melcher, J. R. (1989). Electromagnetic fields and energy. Englewood Cliffs, NJ: Prentice-Hall.],
  [Kammer, T., et al. (2001). Motor thresholds in humans: a transcranial magnetic stimulation study comparing different pulse waveforms, current directions and stimulator types. Clinical Neurophysiology, 112, 250–258.],
  [Silva, S., et al. (2008). Elucidating the mechanisms and loci of neuronal excitation by transcranial magnetic stimulation using a finite element model of a cortical sulcus. Clinical Neurophysiology, 119 (10), 2405–2413.],
  [Rahman, A., et al. (2013). Cellular effects of acute direct current stimulation: somatic and synaptic terminal effects. The Journal of Physiology, 591 (10), 2563–2578.],
  [Deng, Z., et al. (2013). Electric field depth–focality trade-off in transcranial magnetic stimulation: simulation comparison of 50 coil designs Brain Stimulation, 6 (suppl 1), 1–13.],
  [Fernandes, S. R. et al. (2019b). Electric Field Distribution during Non-Invasive Electric and Magnetic Stimulation of the Cervical Spinal Cord. Conference Proceedings IEEE Engineering in Medicine and Biology Society 2019.],
  [McCaig, C. D., et al. (2009). Electrical dimensions in cell science. Journal of Cell Science, 122, 4267–4276.],
  [Fernández-Corazza, M., et al. (2016). Transcranial Electrical Neuromodulation Based on the Reciprocity Principle. Frontiers in Psychiatry, 7, 87.],
  [Wolters, C. (2003). Influence of tissue conductivity inhomogeneity and anisotropy on EEG/MEG based source localization in the human brain (PhD). No. 39 in MPI series in cognitive neuroscience. MPI of Cognitive Neuroscience, Leipzig]))
