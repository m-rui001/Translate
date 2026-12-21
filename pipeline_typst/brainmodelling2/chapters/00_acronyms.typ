#import "../template.typ": *
// 缩略语表
#pagebreak()
#fmhead[缩略语]
#set par(first-line-indent: 0pt, justify: false)
#block(width: 92%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #grid(
    columns: (3.4em, 12.8em, 1fr),
    column-gutter: (0.55em, 0.5em),
    row-gutter: 0.52em,
    align: (left + top, left + top, left + top),
    ..(
      ("BBB", "Blood–brain barrier", "血脑屏障"),
      ("CNN", "Convolutional neural network", "卷积神经网络"),
      ("CSF", "Cerebrospinal fluid", "脑脊液"),
      ("CSG", "Constructive solid geometry", "构造实体几何"),
      ("DTI", "Diffusion tensor image", "扩散张量成像"),
      ("EEG", "Electroencephalogram", "脑电图"),
      ("fMRI", "Functional magnetic resonance imaging", "功能磁共振成像"),
      ("ICP", "Intracranial pressure", "颅内压"),
      ("iNPH", "Idiopathic normal pressure hydrocephalus", "特发性正常压力脑积水"),
      ("ISF", "Interstitial fluid", "间质液（组织间液）"),
      ("MPRAGE", "Magnetization prepared rapid acquisition gradient echo", "磁化准备快速采集梯度回波序列"),
      ("MRE", "Magnetic resonance elastography", "磁共振弹性成像"),
      ("OCD", "Optimal convection–diffusion", "最优对流—扩散"),
      ("OMT", "Optical flow and optimal mass transport", "光流与最优质量输运"),
      ("rOCD", "Reduced optimal convection–diffusion", "约化最优对流—扩散"),
      ("ROI", "Region of interest", "感兴趣区"),
      ("SAS", "Subarachnoid space", "蛛网膜下腔"),
      ("SGD", "Stochastic gradient descent", "随机梯度下降"),
      ("SIR", "Signal increase ratio", "信号增强比"),
      ("SLYM", "Subarachnoid lymphatic-like membrane", "蛛网膜下淋巴样膜"),
      ("TBI", "Traumatic brain injury", "创伤性脑损伤"),
    ).map(((a, b, c)) => (
      text(font: "Times New Roman", weight: "bold", fill: c-main-d, size: 9.6pt)[#a],
      text(font: "Times New Roman", size: 9.4pt)[#b],
      text(size: 9.6pt)[#c],
    )).flatten()
  )
]
