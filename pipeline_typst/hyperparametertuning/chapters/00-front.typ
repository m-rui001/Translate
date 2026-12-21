#import "../style.typ": *
// 前置部分：序言、贡献者、缩略语

#pagebreak(weak: true)
#block(above: 0.6cm, below: 1.0cm, {
  set par(first-line-indent: 0pt, justify: false)
  text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[序言]
})
#block(width: 88%, inset: (x: 6%), {
  set par(first-line-indent: 2em, leading: 0.88em, spacing: 0.85em)
  set text(size: 10.2pt)
  [
  超参数调优？这在实际中真的重要吗？它难道只是一种学术上的小把戏？后一种说法并不成立，这一点多年来早已为人所知。然而，它在实践中究竟表现为怎样，人们大多并不清楚。哪些流程依赖于哪些超参数？这些流程对其超参数的不同设置有多敏感？而这又是否取决于可用的数据情形？用户在调优时如何才能培养“走在正确轨道上”的良好感觉？不仅为了按最优方式完成调优本身，而且为了使调优过程透明化——即回答“为什么最终选择了这种而不是那种超参数组合”——人们都期待上述问题的答案。

  本书给出了这些问题的答案，其中一部分是在德国联邦统计局资助的一项研究中汇编而成的。书中的案例研究及相关脚本也使实践者能够复现所描述的调优过程并自行应用。书中所呈现的洞见、交叉引用、经验与建议将有助于更好地理解机器学习中的超参数调优，并提升其透明度。
  ]
})
#v(1.2em)
#block(width: 88%, inset: (x: 6%), {
  set par(first-line-indent: 0pt, justify: false, leading: 0.8em)
  set text(size: 9.8pt)
  [
    Florian Dumpert\
    德国威斯巴登，2022 年 3 月
  ]
})

// ---------------- 贡献者 ----------------
#pagebreak(weak: true)
#block(above: 0.4cm, below: 0.9cm, {
  set par(first-line-indent: 0pt, justify: false)
  text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, weight: "bold", fill: accent)[贡献者]
})
#let _contrib(name, aff) = block(
  width: 100%, above: 5pt, below: 5pt, {
    set par(first-line-indent: 0pt, leading: 0.76em, spacing: 0.4em, justify: true)
    set text(size: 9.6pt)
    [#text(weight: "bold")[#name]#h(0.6em)#aff]
  },
)
#_contrib([Eva Bartz], [Bartz & Bartz GmbH，德国古默斯巴赫])
#_contrib([Thomas Bartz-Beielstein], [数据科学、工程与分析研究所，科隆应用技术大学（TH Köln），德国古默斯巴赫、科隆])
#_contrib([Sowmya Chandrasekaran], [数据科学、工程与分析研究所，科隆应用技术大学（TH Köln），德国古默斯巴赫、科隆])
#_contrib([Florian Dumpert], [德国联邦统计局，德国威斯巴登])
#_contrib([Olaf Mersmann], [数据科学、工程与分析研究所，科隆应用技术大学（TH Köln），德国古默斯巴赫])
#_contrib([Frederik Rehbach], [数据科学、工程与分析研究所，科隆应用技术大学（TH Köln），德国古默斯巴赫、科隆])
#_contrib([Elena Schmidt], [德国联邦统计局，德国威斯巴登])
#_contrib([Martin Zaefferer], [Bartz & Bartz GmbH，暨科隆应用技术大学（TH Köln）数据科学、工程与分析研究所，德国古默斯巴赫；巴登-符腾堡双元制大学拉芬斯堡分校，德国拉文斯堡])

// ---------------- 缩略语 ----------------
#pagebreak(weak: true)
#block(above: 0.4cm, below: 0.8cm, {
  set par(first-line-indent: 0pt, justify: false)
  text(font: ("Noto Sans SC", "Times New Roman"), size: 18pt, weight: "bold", fill: accent)[缩略语]
})
#let _abbrs = (
  ("ADAM", "自适应矩估计算法"),
  ("AI", "人工智能"),
  ("APCS", "近似正确选择概率"),
  ("API", "应用程序编程接口"),
  ("AUC", "受试者工作特征曲线下面积"),
  ("AutoDL", "自动深度学习"),
  ("AutoHAS", "自动超参数与架构搜索"),
  ("AutoML", "自动机器学习"),
  ("BBOB", "黑箱优化基准"),
  ("BCE", "二元交叉熵"),
  ("BFGS", "Broyden–Fletcher–Goldfarb–Shanno 算法"),
  ("BO", "贝叶斯优化"),
  ("BOHB", "贝叶斯优化 HyperBand"),
  ("CART", "分类与回归树"),
  ("CASH", "组合算法选择与超参数优化"),
  ("CDF", "累积分布函数"),
  ("CFD", "计算流体力学"),
  ("CG", "共轭梯度"),
  ("CID", "Census-Income（KDD）数据集"),
  ("CIFAR-10", "加拿大高等研究院 10 类图像数据集"),
  ("CM", "共识方法"),
  ("CMA-ES", "协方差矩阵自适应进化策略"),
  ("CNN", "卷积神经网络"),
  ("CPPS", "信息物理生产系统"),
  ("CRAN", "综合 R 档案网络"),
  ("CSV", "逗号分隔值"),
  ("CV", "交叉验证"),
  ("DACE", "计算机试验设计与分析"),
  ("DDPG", "深度确定性策略梯度"),
  ("DE", "差分进化"),
  ("DeepOBS", "深度学习优化器基准套件"),
  ("DL", "深度学习"),
  ("DNN", "深度神经网络"),
  ("DOE", "试验设计"),
  ("DT", "决策树"),
  ("EA", "进化算法"),
  ("EC", "进化计算"),
  ("EDA", "探索性数据分析"),
  ("EGC", "电梯群控"),
  ("EGO", "高效全局优化"),
  ("EI", "期望改进"),
  ("EN", "弹性网（Elastic Net）"),
  ("ES", "进化策略"),
  ("GB", "梯度提升"),
  ("GP", "高斯过程"),
  ("HB", "Hyperband"),
  ("HDF", "层次数据格式"),
  ("HPC", "高性能计算"),
  ("HPO", "超参数优化"),
  ("HPT", "超参数调优"),
  ("IIA", "无关备选方案独立性"),
  ("IID", "独立同分布"),
  ("ILS", "迭代局部搜索"),
  ("IOH", "迭代优化启发式"),
  ("IOHanalyzer", "迭代优化启发式分析器"),
  ("IOHexperimenter", "迭代优化启发式实验器"),
  ("IOHprofiler", "迭代优化启发式剖析器"),
  ("IRACE", "迭代竞赛（Iterative Racing）"),
  ("KNN", "K 近邻"),
  ("LHD", "拉丁超立方设计"),
  ("LHS", "拉丁超立方抽样"),
  ("LOOCV", "留一交叉验证"),
  ("MAE", "平均绝对误差"),
  ("MAMP", "多算法多问题"),
  ("MASP", "多算法单问题"),
  ("MC", "蒙特卡洛"),
  ("ML", "机器学习"),
  ("MLE", "最大似然估计"),
  ("MMCE", "平均误分类误差"),
  ("MOO", "多目标优化"),
  ("MSE", "均方误差"),
  ("NACE", "欧洲共同体经济活动统计命名法"),
  ("NADAM", "Nesterov 加速自适应矩估计"),
  ("NAS", "神经架构搜索"),
  ("NIID", "正态独立同分布"),
  ("NLP", "自然语言处理"),
  ("NM", "Nelder–Mead 单纯形算法"),
  ("NN", "神经网络"),
  ("OCBA", "最优计算预算分配"),
  ("OpenML", "开放机器学习平台"),
  ("PDF", "概率分布函数"),
  ("PI", "改进概率"),
  ("R", "用于统计计算与图形的 R 软件环境"),
  ("RF", "随机森林"),
  ("RL", "强化学习"),
  ("RMSE", "均方根误差"),
  ("RMSProp", "均方根传播"),
  ("RNG", "随机数生成器"),
  ("RNN", "循环神经网络"),
  ("RS", "随机搜索"),
  ("RSM", "响应面方法"),
  ("SAMP", "单算法多问题"),
  ("SASP", "单算法单问题"),
  ("SGD", "随机梯度下降"),
  ("SMAC", "通用算法配置的序列基于模型优化"),
  ("SMBO", "基于代理模型的优化"),
  ("SPO", "序列参数优化"),
  ("SPOT", "序列参数优化工具箱"),
  ("SPOTMisc", "序列参数优化工具箱——杂项函数"),
  ("SVM", "支持向量机"),
  ("TF", "TensorFlow"),
  ("THK", "科隆应用技术大学（Technische Hochschule Köln）"),
  ("TPE", "Parzen 估计器树"),
  ("UCI", "加州大学欧文分校"),
  ("XGBoost", "极端梯度提升"),
)
#block(width: 100%, {
  set text(size: 8.8pt)
  set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.7em,
    row-gutter: 2.6pt,
    align: (left + top, left + top),
    .._abbrs.map(((a, b)) => (text(weight: "bold")[#a], b)).flatten()
  )
})
