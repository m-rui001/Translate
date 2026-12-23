#import "../template.typ": *
#import "refs_ch13.typ": refs-ch13

#import "@preview/cetz:0.5.3": draw
#let _tri(x, y, s, col) = draw.line((x, y - s), (x + s, y + s), (x - s, y + s), close: true, fill: col, stroke: (paint: col, thickness: 0pt))
#let _sq(x, y, s, col) = draw.rect((x - s, y - s), (x + s, y + s), fill: col, stroke: (paint: col, thickness: 0pt))
#let _ci(x, y, s, col) = draw.circle((x, y), radius: s, fill: col, stroke: (paint: col, thickness: 0pt))

= 第 13 章　社会与情感神经科学中的脑成像方法：#box[机器学习视角]

#authorline[Lucas R. Trambaiolli、Claudinei E. Biazoli Jr、João R. Sato]

#abstractbox(keywords: [
  脑成像方法 · 机器学习 · 神经科学机器学习 · 情绪／情感解码 · 神经反馈
])[
  机器学习（ML）是人工智能的一个子领域，它使用归纳方法基于先前经验进行学习，并对新输入作出结论（Mitchell, 1997）。在过去的几十年里，使用 ML 方法分析神经影像数据吸引了越来越广泛的关注（Pereira et al., 2009; Lemm et al., 2011）。特别是近来在情感与社会神经科学中一些有趣的应用，包括情感状态解码、探索神经与精神障碍的潜在生物标志物、预测治疗反应，以及开发实时神经反馈与脑机接口方案。在本章中，我们回顾最常用神经影像技术的基础、ML 的基本概念，以及它如何应用于神经影像数据。我们还描述一些近期将基于 ML 的神经影像数据分析应用于社会与情感神经科学问题的实例。最后，我们讨论这些新兴方法的主要伦理问题与未来展望。
]

== 13.1　引言

机器学习（ML）是人工智能的一个子领域，它使用归纳方法基于先前经验进行学习，并对新输入作出结论（Mitchell, 1997）。在过去的几十年里，使用 ML 方法分析神经影像数据吸引了越来越广泛的关注（Pereira et al., 2009; Lemm et al., 2011）。特别是近来在情感与社会神经科学中一些有趣的应用，包括情感状态解码、探索神经与精神障碍的潜在生物标志物、预测治疗反应，以及开发实时神经反馈与脑机接口方案。在本章中，我们回顾最常用神经影像技术的基础、ML 的基本概念，以及它如何应用于神经影像数据。我们还描述一些近期将基于 ML 的神经影像数据分析应用于社会与情感神经科学问题的实例。最后，我们讨论这些新兴方法的主要伦理问题与未来展望。

== 13.2　脑成像方法

人类社会与情感神经科学中的大多数神经影像实验基于两类技术（图 13.1）（Min et al., 2010）。第一类包括测量与神经元集群电生理活动相关的电学或磁学特征。这一类包括脑电图（EEG）与脑磁图（MEG）数据采集。另一方面，第二类包括测量与神经活动间接相关的代谢或血流动力学特征。第二类神经影像技术包括功能磁共振成像（fMRI）、功能性近红外光谱（fNIRS）与正电子发射断层扫描（PET）。

#figcetz("13.1", [基于电磁的成像方法（左）使用电学或磁学传感器捕捉神经元与突触活动的电磁结果。基于血流动力学的方法（右）使用光学或磁学传感器测量脑血流量与耗氧水平。], {
  canvas({
    import draw: *
    // ---- 左侧：电磁方法 ----
    content((0.1, 4.35), anchor: "start", text(10pt, weight: "bold", fill: c-main-d)[电磁方法])
    let skull = range(26).map(i => {
      let a = i * 180deg / 25
      (1.7 + 1.3 * calc.cos(a), 1.05 + 1.35 * calc.sin(a))
    })
    line(..skull, close: true, fill: rgb("#f6f2e8"), stroke: (paint: luma(70), thickness: 1.2pt))
    for k in range(4) {
      let x = 0.95 + k * 0.47
      line((x, 1.05), (x, 1.72), stroke: (paint: luma(95), thickness: 1.0pt))
      for j in range(3) {
        line((x, 1.72 - j * 0.17), (x - 0.12, 1.95 - j * 0.17), stroke: (paint: luma(95), thickness: 0.7pt))
        line((x, 1.72 - j * 0.17), (x + 0.12, 1.95 - j * 0.17), stroke: (paint: luma(95), thickness: 0.7pt))
      }
      line((x + 0.15, 1.26), (x + 0.15, 2.0), stroke: (paint: c-rose, thickness: 0.9pt), mark: (end: "stealth", fill: c-rose, scale: 0.4))
    }
    for k in range(4) {
      let x = 0.95 + k * 0.47
      let yy = 1.05 + 1.35 * calc.sqrt(1 - calc.pow((x - 1.7) / 1.3, 2))
      rect((x - 0.11, yy - 0.06), (x + 0.11, yy + 0.08), fill: c-main, stroke: none)
    }
    content((0.25, 3.45), anchor: "start", text(8.6pt, fill: c-main)[脑电（EEG）])
    content((0.25, 3.05), anchor: "start", text(8.6pt, fill: c-accent)[脑磁（MEG）])
    content((3.30, 2.02), anchor: "west", text(8.2pt, fill: luma(45))[头皮])
    content((3.30, 1.55), anchor: "west", text(8.2pt, fill: luma(45))[偶极子])
    content((3.30, 1.08), anchor: "west", text(8.2pt, fill: luma(45))[锥体神经元])
    line((3.25, 2.02), (2.60, 2.02), stroke: (paint: luma(130), thickness: 0.6pt))
    line((3.25, 1.55), (2.0, 1.5), stroke: (paint: luma(130), thickness: 0.6pt))
    line((3.25, 1.08), (1.92, 0.96), stroke: (paint: luma(130), thickness: 0.6pt))
    content((0.1, 0.42), anchor: "start", text(8.1pt, fill: luma(55))[记录头皮表面电位与磁场])
    // ---- 右侧：血流动力学方法 ----
    content((5.15, 4.35), anchor: "start", text(10pt, weight: "bold", fill: c-main-d)[血流动力学方法])
    let skull2 = range(22).map(i => {
      let a = 15deg + i * 150deg / 21
      (7.35 + 1.3 * calc.cos(a), 1.15 + 1.55 * calc.sin(a))
    })
    line(..skull2, stroke: (paint: luma(70), thickness: 1.8pt))
    let vessel(x0, y0, x1, y1, col) = line((x0, y0), (x1, y1), stroke: (paint: col, thickness: 1.5pt))
    vessel(6.6, 1.05, 6.6, 2.0, rgb("#c0392b"))
    vessel(6.6, 1.45, 6.25, 2.05, rgb("#c0392b"))
    vessel(6.6, 1.3, 6.98, 2.05, rgb("#c0392b"))
    vessel(7.25, 1.05, 7.25, 2.12, rgb("#2a6fb0"))
    vessel(7.25, 1.5, 7.62, 2.12, rgb("#2a6fb0"))
    vessel(7.25, 1.3, 6.87, 2.12, rgb("#2a6fb0"))
    for k in range(4) {
      let x = 6.2 + k * 0.65
      rect((x - 0.07, 2.68), (x + 0.07, 2.82), fill: c-accent, stroke: none)
    }
    content((5.2, 3.60), anchor: "start", text(8.6pt, fill: c-main)[功能近红外（fNIRS）])
    content((5.2, 3.28), anchor: "start", text(7.6pt, fill: luma(55))[光极测量浅层皮层的血流动力学])
    content((8.85, 2.10), anchor: "start", text(7.6pt, fill: rgb("#c0392b"))[含氧])
    content((8.85, 1.75), anchor: "start", text(7.6pt, fill: rgb("#2a6fb0"))[脱氧])
    content((5.15, 0.86), anchor: "start", text(8.2pt, fill: c-main)[功能磁共振／正电子发射断层（fMRI/PET）])
    content((5.15, 0.42), anchor: "start", text(7.4pt, fill: luma(55))[fMRI 用内源性脱氧血红蛋白对比；PET 用外源性示踪剂])
  })
}, width: 98%)

在电磁方法中，EEG 使用置于头皮上的电极记录兴奋性与抑制性突触后电位之和，其产生的偶极子垂直于头皮排列（Niedermeyer & da Silva, 2005）。因此，其空间分辨率有限，并因容积传导效应而进一步受损。然而，其简便、低成本与高时间分辨率（在现代系统中可达千赫兹量级）使其成为社会与情感实验中最常用的技术之一。类似地，MEG 信号源自顶树突突触后电流产生的磁场（主要是与颅骨相切的那些）（Hansen et al., 2010）。尽管存在与 EEG 类似的某些定位限制，MEG 具有更好的空间分辨率，但仅限于浅表皮层沟的活动。此外，与 EEG 相比更高的成本和更少的可用性导致使用该技术的人类情感神经科学研究相对较少（Min et al., 2010）。

PET 扫描是开创性的代谢与血流动力学成像方法。该技术使用注射的放射性示踪剂来追踪脑组织血流量与局部神经活动相关的代谢特征的变化（Maquet, 2000）。然而，随着不依赖外源性示踪剂的无创 fMRI 方案的出现，PET 实验在当前研究中变得相对不那么常见。fMRI 利用脱氧血红蛋白分子的顺磁特性（其作为内源性示踪剂）测量血氧水平依赖（BOLD）对比效应（Ogawa et al., 1990）。PET 与 fMRI 采集都提供脑成像方法中最高的空间分辨率，允许评估与社会行为及情感状态相关的皮层与皮层下结构（Liu et al., 2015）。MRI 扫描仪在临床环境中的全球可用性使其在过去二十年成为使用最多的神经影像技术。在情感与社会过程研究中，与其他方法相比，fMRI 的主要限制是较低的时间分辨率、扫描仪噪声以及限制运动的装置（Doi et al., 2013）。因此，fMRI 采集不允许更自然主义的、实验室之外的方案。作为面向更自然主义情境的互补性血流动力学技术，fNIRS 具有可携带、低成本以及相对较好的时间—空间比等优势（Doi et al., 2013）。该技术测量局部神经活动期间脑组织浅层中含氧血红蛋白与脱氧血红蛋白分子对近红外光的吸收（Ferrari & Quaresima, 2012）。然而，与 MEG 的情况一样（Min et al., 2010），fNIRS 采集仅覆盖靠近头皮的大脑层，且其稀疏表征受光极排列的限制。

总之，每种神经影像模态都有优势与不足，选择特定技术应基于具体研究问题。最近，多模态设置的使用作为神经影像领域一种有前景的方法出现。这些方法使用两种或更多神经影像技术，旨在结合其优势并提供关于潜在神经现象的互补且汇聚的信息（Liu et al., 2015）。最常见的组合涉及至少一种电磁方法与一种血流动力学方法，如 EEG-fMRI、EEG-fNIRS 或 EEG-fNIRS-fMRI。然而，同一类技术内部的组合也是可能的，如 EEG-MEG 与 fNIRS-fMRI。

== 13.3　机器学习的基本概念

机器学习算法的主要目标是从原始数据集（训练集）中学习（即提取知识），在独立数据集（验证集）中验证其作出预测的能力，然后在新样本（测试集）中作出决策或预测（Mitchell, 1997）。在学习过程中，决策模型基于在训练集样本特征上观察到的模式得出结论。此类特征例如可能包括特定任务期间神经活动的频率、特定刺激集的事件特异电位，或不同脑区之间的连接水平（Rubinov & Sporns, 2010; Sakkalis, 2011）。

=== 13.3.1　学习过程

根据每个样本（即数据集中的实例或被试）是否存在标签，可以使用三种主要方法来指导学习过程（图 13.2）。第一种方法（本章的重点）是监督学习，其中每个实例都有对应的标签（如患者或健康被试）。在这种情况下，目标是开发能够以最小误差预测所需标签的模型（Larranaga et al., 2006）。因此，在学习过程中，算法不断评估与调整决策模型，直到达到接近最优的性能（Kuhn & Johnson, 2013）。另一方面，在无监督程序中，学习过程中不提供标签。这里的目标是完全基于特征组之间的相似性提取模式（通常根据这些度量对样本分组）（Larranaga et al., 2006）。最后，第三种方法融合了前两种方法的特征。在这种所谓的半监督方法中，学习过程同时使用有标签与无标签样本。这种方法利用了有标签训练更高的精度以及无标签训练更低的计算成本（Cohen et al., 2004）。

#figcetz("13.2", [监督学习方法使用有标签样本从数据中学习，而无监督学习方法使用无标签输入从数据中提取模式。近来提出的半监督方法则在训练过程中同时结合有标签与无标签输入。], {
  canvas({
    import draw: *
    let red = rgb("#c0392b")
    let blue = rgb("#2a6fb0")
    let green = rgb("#2e8b57")
    let ar(st, en) = line(st, en, stroke: (paint: luma(80), thickness: 1.0pt), mark: (end: "stealth", fill: luma(80), scale: 0.6))
    // 左侧：有标签与无标签数据
    content((0.25, 6.25), anchor: "south", text(9.2pt, weight: "bold", fill: c-main-d)[有标签数据])
    for (x, y, k) in ((0.4, 5.65, -1), (0.95, 5.82, 1), (1.5, 5.6, -1), (0.55, 5.3, 1), (1.12, 5.35, -1), (1.65, 5.25, 1)) {
      if k == -1 { _tri(x, y, 0.13, red) } else { _sq(x, y, 0.12, blue) }
    }
    content((0.25, 4.80), anchor: "south", text(9.2pt, weight: "bold", fill: c-main-d)[无标签数据])
    for (x, y) in ((0.42, 4.28), (0.95, 4.45), (1.45, 4.22), (0.68, 3.92), (1.18, 4.0), (1.68, 3.9)) { _ci(x, y, 0.10, green) }
    // 中间：椭圆
    let oval(y, txt) = {
      rect((2.55, y - 0.27), (4.85, y + 0.27), fill: c-soft, stroke: (paint: c-main, thickness: 0.9pt), radius: 0.27)
      content((3.7, y), anchor: "center", text(8.8pt, weight: "bold", fill: c-main-d, txt))
    }
    oval(5.55, [监督学习])
    oval(4.20, [半监督学习])
    oval(2.85, [无监督学习])
    ar((1.95, 5.55), (2.5, 5.55))
    ar((1.95, 5.35), (2.5, 4.32))
    ar((1.95, 4.15), (2.5, 4.08))
    ar((1.95, 5.15), (2.5, 2.95))
    ar((1.95, 3.95), (2.5, 2.78))
    // 右侧模型框
    let sign(x, y, k) = { if k == -1 { _tri(x, y, 0.11, red) } else { _sq(x, y, 0.10, blue) } }
    let mbox(y, title, mix) = {
      rect((5.65, y - 0.68), (9.25, y + 0.68), fill: rgb("#fbfcfd"), stroke: (paint: c-line, thickness: 0.6pt), radius: 0.05)
      content((7.45, y + 0.50), anchor: "center", text(8.8pt, weight: "bold", fill: c-main-d, title))
      if mix == 0 {
        for k in range(3) { sign(6.35 + k * 0.38, y - 0.22 + calc.rem(k, 2) * 0.3, -1) }
        for k in range(3) { sign(8.05 + calc.rem(k, 2) * 0.34, y + 0.22 - k * 0.3, 1) }
        line((7.45, y + 0.25), (7.45, y - 0.42), stroke: (paint: luma(140), thickness: 0.6pt, dash: "dashed"))
      } else if mix == 1 {
        sign(6.35, y - 0.2, -1); sign(6.75, y - 0.32, -1)
        sign(8.35, y + 0.18, 1); sign(8.65, y - 0.02, 1)
        for (dx, dy) in ((7.05, 0.05), (7.3, -0.22), (7.55, 0.18), (7.85, -0.18), (7.25, 0.28)) { _ci(dx, y + dy, 0.085, green) }
        line((7.48, y + 0.3), (7.48, y - 0.42), stroke: (paint: luma(140), thickness: 0.6pt, dash: "dashed"))
      } else {
        for (dx, dy) in ((6.15, -0.03), (6.55, 0.13), (6.48, -0.31), (6.2, -0.49), (6.75, -0.13)) { _ci(dx, y + dy, 0.085, green) }
        for (dx, dy) in ((8.15, -0.03), (8.55, 0.13), (8.48, -0.31), (8.2, -0.49), (8.75, -0.13)) { _ci(dx, y + dy, 0.085, green) }
        let c1 = range(20).map(i => { let a = i * 360deg / 20; (6.46 + 0.44 * calc.cos(a), y - 0.16 + 0.40 * calc.sin(a)) })
        let c2 = range(20).map(i => { let a = i * 360deg / 20; (8.46 + 0.44 * calc.cos(a), y - 0.16 + 0.40 * calc.sin(a)) })
        line(..c1, close: true, stroke: (paint: luma(100), thickness: 0.8pt, dash: "dashed"))
        line(..c2, close: true, stroke: (paint: luma(100), thickness: 0.8pt, dash: "dashed"))
      }
    }
    mbox(5.55, [监督模型], 0)
    mbox(4.20, [半监督模型], 1)
    mbox(2.85, [无监督模型], 2)
    ar((4.9, 5.55), (5.6, 5.55))
    ar((4.9, 4.20), (5.6, 4.20))
    ar((4.9, 2.85), (5.6, 2.85))
  })
}, width: 96%)

=== 13.3.2　验证程序

为了在学习过程中收敛到最优决策，决策模型用第二个数据集（即验证集）持续检验，并在必要时使用训练集重新建模（Kuhn & Johnson, 2013）。该程序的最佳方法是尽可能使用更多数据训练与验证模型。然而，由于实验设计约束或样本量有限，这项任务通常使用次优的数据集完成（Lemm et al., 2011）。关键的是，为避免方差与偏差，模型的训练、验证与测试过程不应在同一数据上进行（Pereira et al., 2009）。为克服使用有限数据集带来的问题，人们提出了不同的验证方法。使用监督学习的实验中一种流行的策略是交叉验证方法（Lemm et al., 2011）。在这种方法中，首先将数据集的一小部分样本划出作为测试集，其余部分进一步划分为训练集与验证集（图 13.3a）。这一划分程序重复多次，以为每次迭代创建不同样本（Lemm et al., 2011）。

可采用不同的划分方案进行这种分割。例如，在 k 折交叉验证中（图 13.3b），数据集被划分为 k 个等大的不相交子集。然后，用 k−1 折训练模型，剩余一折用于验证。最后一步重复 k 次，直到所有子集都被用作验证集（Pereira et al., 2009）。另一种流行的方法是留一交叉验证（图 13.3c），它是 k 折交叉验证的一个特例，其中 k 等于样本数。

最后，在蒙特卡洛交叉验证中（Kuhn & Johnson, 2013）（图 13.3d），训练集与验证集由固定数量的样本组成（例如 X% 用于训练，100−X% 用于验证）。然后随机选择样本形成每个集合。该程序可重复直到所有组合都被检验（计算成本高），或重复到预定的排列次数。

#figcetz("13.3", [数据划分的不同步骤与方法。(a) 验证过程的第一步是选择样本子集用于测试。然后使用交叉验证方法将剩余数据划分为训练子集与验证子集。(b) 在 k 折交叉验证中，数据被划分为 k 个长度相近的折。然后算法被验证 k 次，直到所有折都用作验证子集。(c) 留一交叉验证是 k 折交叉验证的特例，其中每一折对应单个样本。(d) 蒙特卡洛交叉验证执行预定次数的组合，其中验证子集由固定数量随机选择的样本组成。], {
  canvas({
    import draw: *
    let train = rgb("#c0392b")
    let val = rgb("#2a6fb0")
    let test = luma(170)
    let cell(x, y, col, s: 0.13) = rect((x - s, y - s), (x + s, y + s), fill: col, stroke: none)
    let row(x, y, cols, n) = { for k in range(n) { cell(x + k * 0.30, y, cols.at(k)) } }
    let ar(st, en) = line(st, en, stroke: (paint: luma(80), thickness: 0.9pt), mark: (end: "stealth", fill: luma(80), scale: 0.55))
    // (a)
    content((0.15, 6.95), anchor: "start", text(9.4pt, weight: "bold", fill: c-main-d)[(a) 原始数据与划分])
    row(0.4, 6.45, (test, test, train, train, train, val, val, train, val, val, train, val), 12)
    content((0.4, 6.22), anchor: "north", text(7.4pt, fill: luma(55))[原始数据集（灰＝测试，红＝训练，蓝＝验证）])
    ar((1.0, 5.92), (1.0, 5.62))
    line((0.18, 6.40), (0.18, 4.78), (0.42, 4.78), stroke: (paint: luma(80), thickness: 0.9pt), mark: (end: "stealth", fill: luma(80), scale: 0.55))
    row(0.4, 5.42, (train, train, train, val, val, train, val, train, train, val), 10)
    content((0.4, 5.19), anchor: "north", text(7.4pt, fill: luma(55))[交叉验证用训练／验证子集])
    row(0.6, 4.78, (test, test), 2)
    content((1.3, 4.78), anchor: "west", text(7.4pt, fill: luma(55))[测试子集（不参与训练与验证）])
    // (b)
    content((4.95, 6.95), anchor: "start", text(9.4pt, weight: "bold", fill: c-main-d)[(b) k 折交叉验证])
    let kb = ((val, train, train, train, train), (train, val, train, train, train), (train, train, val, train, train))
    for r in range(3) {
      row(4.95, 6.45 - r * 0.30, kb.at(r), 5)
      content((6.85, 6.45 - r * 0.30), anchor: "west", text(7.4pt)[#(r + 1) 次迭代])
    }
    content((6.4, 5.60), anchor: "center", text(9pt)[⋮])
    row(4.95, 5.40, (train, train, train, train, val), 5)
    content((6.85, 5.40), anchor: "west", text(7.4pt)[第 k 次迭代])
    content((4.95, 4.88), anchor: "start", text(7.4pt, fill: luma(55))[每个子集轮流作验证集；每折含相同样本数])
    cell(4.98, 4.45, train); content((5.18, 4.45), anchor: "west", text(7.4pt)[训练子集])
    cell(6.25, 4.45, val); content((6.45, 4.45), anchor: "west", text(7.4pt)[验证子集])
    cell(7.55, 4.45, test); content((7.75, 4.45), anchor: "west", text(7.4pt)[测试子集])
    // (c)
    content((0.15, 4.00), anchor: "start", text(9.4pt, weight: "bold", fill: c-main-d)[(c) 留一交叉验证])
    for r in range(3) {
      row(0.4, 3.50 - r * 0.30, (train, train, train, train, train, train), 6)
      cell(0.4 + r * 0.30, 3.50 - r * 0.30, val)
      content((2.3, 3.50 - r * 0.30), anchor: "west", text(7.4pt)[#(r + 1) 次迭代])
    }
    row(0.4, 2.45, (train, train, train, train, train, train), 6)
    content((2.3, 2.45), anchor: "west", text(7.4pt)[第 k 次迭代])
    content((0.4, 1.95), anchor: "north", text(7.4pt, fill: luma(55))[每次仅留一个样本作验证])
    // (d)
    content((4.95, 4.00), anchor: "start", text(9.4pt, weight: "bold", fill: c-main-d)[(d) 蒙特卡洛交叉验证])
    let kd = ((val, train, val, train, train), (train, val, train, val, train), (train, train, val, train, val))
    for r in range(3) {
      row(4.95, 3.50 - r * 0.30, kd.at(r), 5)
      content((6.85, 3.50 - r * 0.30), anchor: "west", text(7.4pt)[#(r + 1) 次迭代])
    }
    content((6.4, 2.65), anchor: "center", text(9pt)[⋮])
    row(4.95, 2.45, (train, val, train, train, val), 5)
    content((6.85, 2.45), anchor: "west", text(7.4pt)[第 k 次迭代])
    content((4.95, 1.95), anchor: "north", text(7.4pt, fill: luma(55))[随机选取验证样本，重复预定次数])
  })
}, width: 96%)

=== 13.3.3　降维

与有限的样本数量形成对比的是，监督模型通常有大量与之相关的特征。所评估特征日益丰富，与脑成像技术的改进以及新特征提取方法的发展有关。然而，与常见观念相反，神经影像数据集维度越来越高并不必然带来 ML 模型的改进。事实上，这些新特征中有许多是冗余的或与模型设计无关的，甚至可能导致性能下降（Guyon & Elisseeff, 2003）。考虑到这一点，降维策略成为模型构建的基本步骤（Lemm et al., 2011）。

与学习方法一样，特征选择（FS）方法可以分为无监督与监督两类。共空间模式（CSP）是监督方法的一个例子，它使用类别标签搜索最优且缩减的特征子集，在其中保留最大量的相关信息（Lemm et al., 2011）。另一方面，主成分分析（PCA）与独立成分分析（ICA）等无监督方法主要用于基于投影到更相关因子或基于效应分组的降维与去噪（Lemm et al., 2011）。然而，与监督类别不同，无监督方法通常需要人工选择相关因子或组。

在过去几十年中，监督 FS 方法在神经科学中变得流行（Huang, 2015）。为选择这些最优特征子集，应确定一些主题，如搜索策略以及与 ML 算法的交互水平。

关于搜索策略，根据子集构成可以有两种主要方法。对于第一种策略，所有特征根据某些相关性标准排序。然后只选择排名较高的特征构成子集（Huang, 2015）。另一种策略是用原始特征集中的随机特征创建子组。然后根据这些子集描述整个数据集的能力对其进行评估（Huang, 2015）。理想的 FS 算法会探索所有可用组合来构成特征子集（即执行穷举搜索）（Guyon & Elisseeff, 2003）。然而，由于问题的复杂性及计算限制，通常会设定停止标准来定义算法何时为某个特征子集作出决定（例如，当模型达到特定性能阈值时，或当子集达到特定数量的特征时）（Guyon & Elisseeff, 2003）。

根据与 ML 模型的交互水平，特征选择算法还可以分为三种方法（Kohavi & John, 1997）（图 13.4）：过滤法、包装法与嵌入法。过滤法是最常用的程序。在其中，特征选择在模型归纳之前且独立于模型归纳进行（图 13.4a）。对于包装法，每个特征集都被提交给 ML 算法，并使用模型性能评估所选子集（图 13.4b）。最后，嵌入法将特征选择与模型归纳步骤合并，子集由 ML 模型内部创建（图 13.4c）。

#figcetz("13.4", [特征选择算法与分类器之间的交互水平。(a) 在过滤法中，特征选择在分类器之前且与其分开进行。(b) 在包装法中，每个特征子集都被提交给分类器，并使用分类性能评估该样本。(c) 在嵌入法中，特征选择与分类器算法合并并同时发生。], {
  scale(x: 130%, y: 130%, reflow: true, canvas({
    import draw: *
    let box(x, y, w, h, txt, fillc: rgb("#eef3f7")) = {
      rect((x, y), (x + w, y + h), fill: fillc, stroke: (paint: c-main, thickness: 0.8pt), radius: 0.04)
      content((x + w / 2, y + h / 2), anchor: "center", text(8.0pt, fill: c-ink, txt))
    }
    let ar(st, en) = line(st, en, stroke: (paint: luma(70), thickness: 1.0pt), mark: (end: "stealth", fill: luma(70), scale: 0.55))
    let mat(x, y) = {
      for i in range(16) { for j in range(6) {
        let c = if calc.rem(i + j * 2, 3) == 0 { rgb("#e0b06a") } else if calc.rem(i, 4) == 0 { rgb("#9a5a1f") } else { rgb("#c98a3a") }
        rect((x + i * 0.075, y + j * 0.10), (x + i * 0.075 + 0.065, y + j * 0.10 + 0.09), fill: c, stroke: none)
      } }
    }
    let flow(y, label, fb: false) = {
      content((0.1, y + 1.02), anchor: "south", text(9.4pt, weight: "bold", fill: c-main-d, label))
      mat(0.35, y - 0.30)
      content((0.35, y - 0.46), anchor: "north", text(7.2pt, fill: luma(55))[原始特征集])
      box(2.0, y - 0.28, 1.7, 0.56, [生成特征子集])
      box(4.2, y - 0.28, 1.45, 0.56, [学习算法])
      box(6.35, y - 0.28, 1.35, 0.56, [性能评估], fillc: rgb("#e6f2ef"))
      ar((1.9, y), (1.97, y))
      ar((3.73, y), (4.17, y))
      ar((5.68, y), (6.32, y))
      if fb {
        line((7.02, y - 0.30), (7.02, y - 0.68), (2.85, y - 0.68), (2.85, y - 0.30), stroke: (paint: luma(70), thickness: 0.9pt), mark: (end: "stealth", fill: luma(70), scale: 0.55))
        rect((1.9, y - 0.78), (5.82, y + 0.40), stroke: (paint: c-rose, thickness: 0.9pt, dash: "dashed"), radius: 0.05)
      }
    }
    flow(5.30, [A　过滤法])
    flow(3.10, [B　包装法], fb: true)
    flow(0.90, [C　嵌入法], fb: true)
  }))
}, width: 94%)

== 13.4　分类器的类型

不同类型的分类器根据学习过程中所作的特定假设而定义（Pereira et al., 2009）。例如，基于逻辑的算法创建连续的层，其中实例根据单个特征的值进行分类。这些算法可以描述为由节点与分支组成的决策树（图 13.5a）。每个节点有一条特定规则，根据相应特征值把实例分到不同分支（Murthy, 1998）。树的第一个节点是最能分离训练数据的特征，其后节点按预测力递减排序，直到不再需要更多规则来正确分类数据集。这类算法在处理类别特征时往往表现更好（Kotsiantis, 2007）。

在基于感知机的算法中，感知机计算输入特征的线性组合，并进一步将所有加权输入求和以作出决定。当结果高于指定阈值时，实例被标记为类别 A，否则标记为类别 B（Mitchell, 1997）。这些权重最初随机确定，但在学习过程中被优化，直到达到接近最优的预测（Mitchell, 1997）。然而，感知机方法只能分类线性可分的输入（Kotsiantis, 2007）。为了执行非线性判别，人们提出了使用人工神经网络（ANN）。在其中，多个感知机组合成复杂网络，其中单个感知机的输出可用作其他若干感知机的输入（图 13.5b）（Zhang, 2000）。

与其他分类器不同，基于统计的算法提供所评估实例属于任一给定类别的概率（Kotsiantis, 2007）。这组算法的经典例子是线性判别分析（LDA），它探索最能将实例标记到所需类别的特征线性组合（图 13.5c）（Balakrishnama & Ganapathiraju, 1998）。

最后，支持向量机（SVM）构成了一种受基于统计方法启发的非概率方法。在这种情况下，数据由一个超平面分为两类（Vapnik, 1995）。该超平面的定义试图最大化其到任一类实例的距离（间隔）（图 13.5d），从而降低预期的泛化误差（Cristianini & Shawe-Taylor, 2000）。对于不可分数据的分类，可以使用核方法把数据集映射到更高维空间以应用 SVM 设计的超平面（关于核方法的更多细节，请参见 Cristianini & Shawe-Taylor, 2000）。

尽管前面列出的分类器已构建了多分类方法，二元分类（例如任务对静息态）仍然是研究中最常用的方法，并且可以组合以执行多分类（例如患者亚型或不同情感状态之间的判别）。

#figcetz("13.5", [神经影像研究中常用分类器的示例。(a) 决策树，(b) 人工神经网络，(c) 线性判别分析，(d) 支持向量机。], {
  canvas({
    import draw: *
    let red = rgb("#c0392b")
    let blue = rgb("#2a6fb0")
    // (a) 决策树
    content((0.2, 5.65), anchor: "start", text(9.2pt, weight: "bold", fill: c-main-d)[(a) 决策树])
    let oval(x, y, txt) = {
      rect((x - 0.55, y - 0.20), (x + 0.55, y + 0.20), fill: rgb("#eef3f7"), stroke: (paint: c-main, thickness: 0.8pt), radius: 0.18)
      content((x, y), anchor: "center", text(7.6pt, txt))
    }
    oval(1.45, 4.90, [规则 1])
    oval(0.75, 4.05, [规则 2])
    oval(2.15, 4.05, [规则 3])
    line((1.28, 4.75), (0.9, 4.25), stroke: (paint: luma(80), thickness: 0.8pt))
    line((1.62, 4.75), (2.0, 4.25), stroke: (paint: luma(80), thickness: 0.8pt))
    let leaf(x, parentx, k) = {
      line((parentx, 3.88), (x, 3.50), stroke: (paint: luma(80), thickness: 0.7pt))
      if k == 1 { _tri(x, 3.42, 0.11, red) } else { _sq(x, 3.42, 0.10, blue) }
    }
    leaf(0.30, 0.75, 1); leaf(0.75, 0.75, 0); leaf(1.20, 0.75, 0)
    leaf(1.70, 2.15, 1); leaf(2.15, 2.15, 0); leaf(2.60, 2.15, 0)
    _tri(2.45, 4.90, 0.11, red); content((2.65, 4.90), anchor: "west", text(7.4pt)[类别 A])
    _sq(2.45, 4.58, 0.10, blue); content((2.65, 4.58), anchor: "west", text(7.4pt)[类别 B])
    // (b) 人工神经网络
    content((4.25, 5.70), anchor: "start", text(9.2pt, weight: "bold", fill: c-main-d)[(b) 人工神经网络])
    let li = (4.55, 4.85, 5.15)
    let lh = (4.15, 4.50, 4.85, 5.20, 5.55)
    let lo = (4.65, 5.05)
    for a in li { for b in lh { line((4.41, a), (5.24, b), stroke: (paint: luma(155), thickness: 0.5pt)) } }
    for a in lh { for b in lo { line((5.46, a), (6.29, b), stroke: (paint: luma(155), thickness: 0.5pt)) } }
    for y in li { circle((4.30, y), radius: 0.11, fill: rgb("#eef3f7"), stroke: (paint: c-main, thickness: 0.8pt)) }
    for y in lh { circle((5.35, y), radius: 0.11, fill: rgb("#eef3f7"), stroke: (paint: c-main, thickness: 0.8pt)) }
    for y in lo { circle((6.40, y), radius: 0.11, fill: rgb("#eef3f7"), stroke: (paint: c-main, thickness: 0.8pt)) }
    content((4.30, 4.02), anchor: "north", text(7.0pt)[输入层])
    content((5.35, 4.02), anchor: "north", text(7.0pt)[隐藏层])
    content((6.40, 4.02), anchor: "north", text(7.0pt)[输出层])
    _tri(7.05, 5.05, 0.11, red); content((7.22, 5.05), anchor: "west", text(7.4pt)[类别 A])
    _sq(7.05, 4.65, 0.10, blue); content((7.22, 4.65), anchor: "west", text(7.4pt)[类别 B])
    // (c) 线性判别分析
    content((0.2, 2.85), anchor: "start", text(9.2pt, weight: "bold", fill: c-main-d)[(c) 线性判别分析])
    for (x, y) in ((0.75, 2.25), (1.05, 2.42), (0.95, 2.02), (1.35, 2.15), (1.2, 1.82), (1.55, 1.98)) { _tri(x, y, 0.11, red) }
    for (x, y) in ((2.35, 2.25), (2.65, 2.42), (2.55, 2.02), (2.95, 2.15), (2.8, 1.82), (3.15, 1.98)) { _sq(x, y, 0.10, blue) }
    line((0.55, 1.55), (3.35, 2.55), stroke: (paint: c-main-d, thickness: 1.4pt))
    line((0.8, 1.33), (1.8, 1.65), stroke: (paint: c-main-d, thickness: 1.2pt), mark: (end: "stealth", fill: c-main-d, scale: 0.55))
    content((0.55, 1.12), anchor: "start", text(7.8pt, weight: "bold", fill: c-main-d)[判别函数])
    // (d) 支持向量机
    content((4.25, 2.85), anchor: "start", text(9.2pt, weight: "bold", fill: c-main-d)[(d) 支持向量机])
    for (x, y) in ((4.65, 2.25), (4.95, 2.42), (4.85, 2.02), (5.25, 2.15), (5.1, 1.82), (5.45, 1.98)) { _tri(x, y, 0.11, red) }
    for (x, y) in ((6.25, 2.25), (6.55, 2.42), (6.45, 2.02), (6.85, 2.15), (6.7, 1.82), (7.05, 1.98)) { _sq(x, y, 0.10, blue) }
    line((4.45, 1.45), (7.25, 2.65), stroke: (paint: c-main-d, thickness: 1.4pt))
    line((4.58, 1.38), (7.38, 2.58), stroke: (paint: luma(110), thickness: 0.7pt, dash: "dashed"))
    line((4.32, 1.52), (7.12, 2.72), stroke: (paint: luma(110), thickness: 0.7pt, dash: "dashed"))
    line((5.62, 2.60), (6.08, 1.52), stroke: (paint: c-rose, thickness: 1.0pt), mark: (start: "stealth", end: "stealth", fill: c-rose, scale: 0.5))
    content((5.75, 1.12), anchor: "west", text(7.4pt, fill: c-rose)[最大间隔])
    content((4.55, 1.12), anchor: "start", text(7.8pt, weight: "bold", fill: c-main-d)[超平面])
    circle((5.25, 2.15), radius: 0.17, stroke: (paint: c-amber, thickness: 1.0pt))
    circle((6.25, 2.25), radius: 0.17, stroke: (paint: c-amber, thickness: 1.0pt))
    circle((7.0, 1.12), radius: 0.08, stroke: (paint: c-amber, thickness: 1.0pt))
    content((7.17, 1.12), anchor: "west", text(7.2pt, fill: luma(55))[支持向量])
  })
}, width: 96%)

== 13.5　评估与解释机器学习模型

评估二元分类器性能的一种简单方法是使用混淆矩阵（或误差矩阵）（Sokolova & Lapalme, 2009）。该矩阵表示实际类别与预测类别之间的关系（图 13.6a）。可以从该矩阵中提取四项主要度量（Sokolova & Lapalme, 2009）。第一项度量称为准确率，是正确预测的样本数（真阳性与真阴性）与可用样本总数之比。第二项称为精确率，是真正例数与预测为正例的样本总数（真阳性与假阳性）之比。敏感度是真正例数与正例总数（真阳性与假阴性）之比，而特异度是真阴性数与负样本总数（真阴性加假阳性）之比。

一般而言，最优模型应表现出高敏感度与高特异度。然而，真实世界数据集往往在这些度量之间表现出不平衡。为评估这一方面，受试者工作特征曲线（ROC 曲线）提供了二元分类器在不同阈值下判别能力的示例图（Fawcett, 2006）。该曲线以分类器敏感度为 y 轴、脱落率（即 1−特异度）为 x 轴绘制（图 13.6b）。因此，ROC 曲线下面积（AUC）描述分类器将随机正例排在随机负例之前的概率（Fawcett, 2006）。换言之，当比较不同分类器的 AUC 时，AUC 越高，分类器的平均判别力越好。

最后，线性分类器如 LDA 与线性 SVM 呈现相对于每个变量的权重。这些权重描述每个变量对识别每个类别有多相关（Sato et al., 2009）。除性能测量外，这些信息还为所研究心理过程的神经基础提供了宝贵线索。例如，某些脑区的特定频率与一种情感状态的关系比另一种更密切，或某个皮层下结构的体积可能是给定精神疾病的预测因子。

除本章列出的评估方法外，还可以根据 ML 算法的特性与实验设计使用其他性能指标。比较性综述请参见 Sokolova 和 Lapalme（2009）。

#figcetz("13.6", [示意的 (a) 混淆矩阵与 (b) 三条不同 ROC 曲线示例，分别代表优秀（点线）、良好（虚线）与较差（实线）性能的分类器。], {
  canvas({
    import draw: *
    // (a) 混淆矩阵
    content((0.15, 4.02), anchor: "start", text(9.2pt, weight: "bold", fill: c-main-d)[(a) 混淆矩阵])
    content((2.15, 3.48), anchor: "center", text(8.4pt, weight: "bold")[实际类别])
    content((0.85, 3.48), anchor: "center", text(8.2pt, weight: "bold")[预测])
    content((1.65, 3.10), anchor: "center", text(8.0pt)[正])
    content((2.75, 3.10), anchor: "center", text(8.0pt)[负])
    content((0.85, 2.45), anchor: "center", text(8.0pt)[正])
    content((0.85, 1.65), anchor: "center", text(8.0pt)[负])
    let cw = 1.10; let ch = 0.80
    let cell(x, y, fillc, txt) = {
      rect((x, y), (x + cw, y + ch), fill: fillc, stroke: (paint: luma(90), thickness: 0.8pt))
      content((x + cw / 2, y + ch / 2), anchor: "center", text(7.4pt, txt))
    }
    cell(1.10, 2.05, rgb("#e6f2ef"), [真阳性 \ （TP）])
    cell(2.20, 2.05, rgb("#f9eef0"), [假阳性 \ （FP）])
    cell(1.10, 1.25, rgb("#f9eef0"), [假阴性 \ （FN）])
    cell(2.20, 1.25, rgb("#e6f2ef"), [真阴性 \ （TN）])
    // (b) ROC 曲线
    content((4.55, 3.95), anchor: "start", text(9.2pt, weight: "bold", fill: c-main-d)[(b) ROC 曲线])
    let ox = 5.1; let oy = 0.72; let W = 2.9; let H = 2.25
    line((ox, oy), (ox + W + 0.15, oy), stroke: (paint: luma(60), thickness: 0.9pt), mark: (end: "stealth", fill: luma(60), scale: 0.5))
    line((ox, oy), (ox, oy + H + 0.15), stroke: (paint: luma(60), thickness: 0.9pt), mark: (end: "stealth", fill: luma(60), scale: 0.5))
    content((ox + W / 2, oy - 0.42), anchor: "north", text(8.2pt)[1−特异度（假阳性率）])
    content((4.65, 3.42), anchor: "start", text(8.2pt)[敏感度])
    for (v, lbl) in ((0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) {
      line((ox + v * W, oy), (ox + v * W, oy + 0.04), stroke: (paint: luma(60), thickness: 0.6pt))
      content((ox + v * W, oy - 0.06), anchor: "north", text(7.0pt)[#lbl])
      line((ox, oy + v * H), (ox + 0.04, oy + v * H), stroke: (paint: luma(60), thickness: 0.6pt))
      content((ox - 0.06, oy + v * H), anchor: "east", text(7.0pt)[#lbl])
    }
    let roc(pts, col, dash: none) = {
      let st = if dash == none { (paint: col, thickness: 1.3pt) } else { (paint: col, thickness: 1.3pt, dash: dash) }
      line(..pts.map(((x, y)) => (ox + x * W, oy + y * H)), stroke: st)
    }
    roc(((0, 0), (0.05, 0.55), (0.12, 0.8), (0.28, 0.92), (0.55, 0.97), (1, 1)), rgb("#2e8b57"), dash: "dotted")
    roc(((0, 0), (0.15, 0.38), (0.32, 0.63), (0.55, 0.8), (0.8, 0.92), (1, 1)), rgb("#2a6fb0"), dash: "dashed")
    roc(((0, 0), (1, 1)), rgb("#c0392b"))
    // 图例（绘图区右侧）
    let lg(y, col, dash: none, txt) = {
      let st = if dash == none { (paint: col, thickness: 1.3pt) } else { (paint: col, thickness: 1.3pt, dash: dash) }
      line((8.25, y), (8.65, y), stroke: st)
      content((8.73, y), anchor: "west", text(7.8pt, txt))
    }
    lg(2.75, rgb("#2e8b57"), dash: "dotted", [优秀])
    lg(2.40, rgb("#2a6fb0"), dash: "dashed", [良好])
    lg(2.05, rgb("#c0392b"), [较差])
  })
}, width: 100%)

== 13.6　机器学习在社会与情感神经科学中的应用

=== 13.6.1　计算机辅助诊断

精神障碍由特定症状群的存在来定义。然而，一些症状是跨障碍共享的，单个患者可能满足多种障碍的标准，或不符合任何精确诊断的要求（Huys et al., 2016）。在这种背景下，ML 在社会与情感神经科学中日益流行的应用是寻找精神障碍的影像生物标志物。这种流行源于近期对个体化医学的关注。虽然经典统计方法在组水平提供生物标志物描述，但医生应针对个体作出临床决策（Orru et al., 2012）。因此，ML 一直是开发潜在计算机辅助个体化诊断方法的活跃研究领域。

从这个角度看，结构 MRI 数据与 ML 方法的结合为更好地理解强迫症（OCD）呈现出有前景的结果。例如，Soriano-Mas 等人（2007）基于脑结构特征成功地将 OCD 患者与健康对照分类，准确率超过 90%。此外，这些数据还被用于预测强迫症状的严重程度（Hoexter et al., 2013），以及使用降维方法列出潜在生物标志物（Trambaiolli et al., 2017）。

在抑郁谱系障碍中，结构 MRI 在分类患者与对照时也达到约 90% 的准确率阈值（Mwangi et al., 2012），而功能 MRI 以类似性能成功区分双相与单相抑郁（Grotegerd et al., 2013）。此外，情感相关脑区（如杏仁核、岛叶与扣带皮层）的结构与功能变化预测了症状严重程度与治疗反应（Siegle et al., 2006; Chen et al., 2007）。类似地，ML 预测方法有效预测了焦虑障碍患者的药物治疗（Whalen et al., 2008）与认知行为治疗（Doehrmann et al., 2013）反应。然而，需要强调的是，这些发现尚未达到临床意义，目前尚未纳入精神科实践。

=== 13.6.2　情绪／情感解码

脑解码是仅基于对某人脑活动的测量识别其心理状态（Haynes & Rees, 2006）。这建立在这样一个观念之上：不同的神经活动模式与不同的心理状态相关。因此，解码这些模式可能对我们理解人类认知的神经基础至关重要（Haynes & Rees, 2006）。在这种背景下，ML 方法识别模式并从中学习的能力使其非常适合情感脑解码。

情绪诱发期间额区上方的频谱功率不对称是 EEG 数据分析报告的经典效应（Balconi et al., 2015）。应用 ML 方法，Wang 等人（2014）在区分积极与消极情感效价时达到超过 80% 的预测准确率。在比较积极或消极情感状态与中性状态时，使用前额叶皮层上方的 fNIRS 记录也报告了类似的分类结果（Trambaiolli et al., 2018a）。此外，即使静息态期间的前额叶活动似乎也与情绪加工相关，因为静息态额叶不对称预测对情感诱发的反应性（Balconi et al., 2015）。

然而，人类情绪涉及由 EEG 或 fNIRS 空间采样与分辨率无法触及的区域组成的复杂网络。使用 fMRI 数据，Baucom 等人（2012）使用内侧与腹外侧前额叶皮层、前扣带与杏仁核等区域的体素，在单被试正负效价分类中达到高达 90% 的准确率。后来，Lindquist 等人（2016）开展了一项元分析研究，汇总 397 项功能研究与不同 ML 学习方法的数据，以考察情感效价诱发期间网络组织的不同假设。他们的证据提示一个由背内侧前额叶皮层、腹外侧前额叶皮层、辅助运动区、前岛叶、杏仁核、腹侧纹状体与丘脑等区域组成的单一网络，该网络对积极与消极效价都有反应，但根据情感状态具有不同的激活模式（Lindquist et al., 2016）。

=== 13.6.3　神经反馈

由于 ML 近来在解码不同心理状态方面的成功，这种方法也被用于开发治疗应用，如神经反馈。神经反馈是一种实时程序，向志愿者提供特定神经基质中神经活动的反馈，旨在实现对这些区域或网络的自我调节（Sitaram et al., 2017）。具体而言，情感神经反馈靶向与情绪加工相关的基质（Trambaiolli et al., 2018b），可能作为精神症状或障碍（如精神分裂症、重性抑郁障碍、注意缺陷多动障碍与强迫症）的非药物治疗有用（Fovet et al., 2015）。

不同成像方法允许不同方式来控制情感网络。一方面，电生理方法通常旨在控制特定电极子集中的特定频带（Begemann et al., 2016; Enriquez-Geppert et al., 2017）。例如，测试了额部电极的 EEG α 不对称以减少抑郁症状，而中央 β 抑制与 θ 增强被用于最小化注意不集中与冲动症状（Begemann et al., 2016）。

另一方面，血流动力学方法使用特定靶点局部血流的上调或下调（Sulzer et al., 2013）。例如，通过基于 fMRI 的神经反馈实现杏仁核自我控制的抑郁患者表现出焦虑指数降低与幸福指数增加（Young et al., 2014），并且神经反馈训练后症状改善与杏仁核功能连接重组之间呈正相关（Young et al., 2018）。

=== 13.6.4　社会神经科学

尽管生活在结构化社会中对人类情感与认知过程具有无可争议的重要性，但人脑在从简单到复杂的社会情境中如何运作仍在很大程度上难以捉摸（Babiloni & Astolfi, 2014）。

在当前社会神经科学中，同时记录两个或更多互动的人脑活动（即超扫描）并对这种互动中涌现的连接（即超连接）进行概念化的可能性获得了动力（Montague et al., 2002）。在这种背景下，ML 算法可用于建模由脑活动互动中介的社会互动中的某种因果关系（Konvalinka & Roepstorff, 2012）。Anders 等人（2011）使用 fMRI 记录来预测浪漫伴侣在体验相同情感感受时的神经活动水平。为此，模型使用一个伴侣的数据训练，并成功估计另一个伴侣的脑功能激活模式。

使用 ML 方法的另一个吸引人的研究问题领域是考察复杂社会偏好与行为（如友谊或对政治意识形态的投入）的神经关联。例如，Kanai 等人（2011）应用分类器区分自述保守或自由政治意识形态的参与者。使用前扣带与右杏仁核的灰质体积作为输入，分类器达到接近 70% 的准确率（Kanai et al., 2011）。在另一项研究中，使用功能 MRI 数据对自由派与保守派参与者进行分类，获得了超过 98% 的显著 AUC 值（Ahn et al., 2014）。

== 13.7　未来展望与伦理问题

在过去十年里，神经影像学界持续努力创建结构化且标准化的公开可用数据集，覆盖广泛的样本与实验（Poldrack & Gorgolewski, 2014）。例如，这一行动对于开发用于计算机辅助诊断的优化模型至关重要。随着样本更大、人群异质性与标准化方案，新的 ML 模型将较少受离群值与噪声影响，并将呈现更高的泛化能力（Schnack & Kahn, 2016）。这些数据集产生的大量信息将允许使用 ML 方法确认或探索关于情感与社会互动神经基础的新方面。

一个有前景的工具演进是可携带成像设备的发展，如可穿戴 EEG 与 fNIRS 系统（Piper et al., 2014; von Lühmann et al., 2017）。该技术允许在实验室环境之外开展研究，从而观察社会脑在真实生活情境中的运作（Balardin et al., 2017）。尽管 ML 算法应加以调整以处理新水平的生理噪声（如运动相关伪迹）与环境噪声（如多样磁场），但将可获得新范围的自然主义反应供分析。可携带设备也将使神经反馈应用受益，有可能实现与位置无关的训练，或被动控制情感驱动的软件或设备。

另一个令人兴奋的前景是使用 ML 发展新的社会互动概念，如所谓的协作脑机接口（BCI）（Wang & Jung, 2011）。遵循神经反馈的思想，在 BCI 中，用户意图仅基于其脑活动控制计算机（Sitaram et al., 2017）。因此，协作 BCI 使用多个用户的脑波控制单个机器，随着参与者数量增加带来任务表现的提升（Wang & Jung, 2011）。此外，在 BCI 背景下，借助 ML 算法还创建了其他社会环境。例如，Rao 等人（2014）提出了人类脑对脑接口，其中一个用户的 EEG 信号用于通过经颅磁刺激（TMS）刺激第二个被试的脑。后来，这一概念扩展为“脑网”（brain-net）思想，其中一些用户（发送者）的信号被协作合并以刺激一个独立参与者（接收者）的脑（Jiang et al., 2018）。

ML 在情感与社会神经科学中应用的进步也引发了一些伦理关切。例如，在临床环境中，ML 算法只有经过仔细评估并在有适当证据表明诊断准确率或治疗疗效改善之后才可能使用。迄今为止，不应仅基于 ML 输出作出结论或临床决策，未来应用必然依赖把 ML 程序与专家知识相整合（Fu & Costafreda, 2013）。解码情感状态是理解人类心理脑基础的必要工具，也是开发神经反馈等治疗方法所必需。然而，关于脑解码应用的一个基本伦理与法律方面是确保数据或解码结果的隐私或未经同意的商业使用（Haynes, 2011）。

== 13.8　结语

在本章中，我们介绍了脑成像与 ML 方法的概念。除了描述学习与验证方法、降维与特征选择方法、性能估计以及目前流行的分类器之外，我们有意识地聚焦于监督方法。这一选择基于这样一个事实：这些是 ML 主题初步概览的最佳示例，也是神经影像研究中最流行的方法。我们还描述了 ML 在社会与情感神经科学问题中的一些用途，从基础研究到临床与治疗应用。我们还提到了有前景的展望，以使读者了解该领域的尖端进展。最后，我们强调了一些在开发 ML 于社会与情感神经科学中的应用时应仔细考虑的伦理方面。

#smalltext[致谢：JRS 感谢圣保罗研究基金会（FAPESP，资助号 #2018/04654-9、#2018/21934-5 与 #2021/05332-8）。]

== 13.9　参考文献
#reflist(refs-ch13)
