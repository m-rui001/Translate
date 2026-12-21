#import "../template.typ": *

#h1[索引]
#block(above: 0.2em, below: 0.75em, {
  set par(first-line-indent: 0pt, leading: 0.76em)
  text(size: 9.3pt, fill: luma(90))[下列词条按原书索引主题顺序编排，并改用本书章节号、节号及附录编号标注；便于按主题查阅相关内容。]
})

#let idx-group(letter, items) = block(above: 0.65em, below: 0.1em, breakable: false, {
  block(below: 0.2em, text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold", size: 10pt, fill: accent)[#letter])
  set par(first-line-indent: 0pt, justify: false, leading: 0.95em, spacing: 0.2em)
  set text(size: 9.1pt)
  for (i, it) in items.enumerate() {
    if i > 0 { linebreak() }
    it
  }
})

#let idx-main(term, refs) = [#term#h(0.35em)#text(fill: luma(80), refs)]
#let idx-sub(term, refs) = [#h(0.9em)#term#h(0.35em)#text(fill: luma(80), refs)]
#let idx-see(term, target) = [#term, #text(style: "italic")[见] #target]

#[
#set par(first-line-indent: 0pt, leading: 0.85em, spacing: 0.25em)

#idx-group("A", (
  [ADRC 变体],
  idx-sub([连续时间域], []),
  [ #h(1.6em)不可实现传递函数形式　4.2, A.2],
  [ #h(1.6em)状态空间形式　3.1, A.1],
  [ #h(1.6em)传递函数形式　4.2, A.3],
  idx-sub([离散时间域], []),
  [ #h(1.6em)双反馈传递函数形式　8.3, A.7],
  [ #h(1.6em)状态空间形式　8.1, A.5],
  [ #h(1.6em)传递函数形式　8.2, A.6],
  idx-see([基于误差的 ADRC 变体], [基于误差的 ADRC 变体]),
  idx-see([抗积分饱和], [控制器输出限幅，幅值限制]),
  [应用实例],
  [ #h(0.9em)DC-DC 变换器电压控制　11.2],
  [ #h(0.9em)加热器温度控制　11.1],
))

#idx-group("B", (
  idx-see([带宽参数化], [整定，带宽参数化]),
  idx-main([无扰切换], [9.2]),
))

#idx-group("C", (
  [计算占用量],
  [ #h(0.9em)比较　8.5],
  [ #h(0.9em)最小占用形式　8.3],
  [概念],
  [ #h(0.9em)临界增益参数　5.1],
  [ #h(0.9em)扰动抑制　3.1],
  [ #h(0.9em)扩张状态观测器　3.1],
  [ #h(0.9em)积分器链　3.1],
  [ #h(0.9em)归一化对象　3.1],
  [ #h(0.9em)对象增益求逆　3.1],
  [ #h(0.9em)状态反馈控制器　3.1],
  idx-see([总扰动], [建模，扰动模型，总扰动]),
  [控制器输出限幅],
  [ #h(0.9em)幅值限制　9.1],
  [ #h(0.9em)速率限制　9.1],
  idx-main([烹饪配方], [12.2, 表 12.1]),
))

#idx-group("D", (
  idx-main([纯滞后], [9.4]),
  [离散化],
  [ #h(0.9em)当前观测器　8.1],
  [ #h(0.9em)零阶保持离散化　8.1],
))

#idx-group("E", (
  [基于误差的 ADRC 变体],
  idx-sub([连续时间域], []),
  [ #h(1.6em)状态空间形式　6.4, A.4.1],
  [ #h(1.6em)传递函数形式　6.4, A.4.2],
  idx-sub([离散时间域], []),
  [ #h(1.6em)双反馈传递函数形式　8.4, A.8.3],
  [ #h(1.6em)状态空间形式　8.4, A.8.1],
  [ #h(1.6em)传递函数形式　8.4, A.8.2],
  [实例],
  idx-sub([应用实例], [见应用实例]),
  [ #h(0.9em)引言式一阶示例　2.1],
  [ #h(0.9em)引言式二阶示例　2.2],
  [ #h(0.9em)标称闭环示例　5.2],
  idx-see([扩张状态观测器], [概念，扩张状态观测器]),
))

#idx-group("F", (
  [反馈控制器　4.2, 6.4],
  [前馈　4.2],
))

#idx-group("H", (
  idx-see([半增益整定], [整定，半增益整定]),
))

#idx-group("I", (
  [实现],
  [ #h(0.9em)MATLAB/Simulink],
  [ #h(1.6em)ADRC 模块　B.1],
  [ #h(1.6em)ADRC Toolbox　B.2],
  [ #h(1.6em)自定义实现　10.1],
  [ #h(1.6em)Linear ADRC Blockset　B.3],
  [ #h(0.9em)源代码],
  [ #h(1.6em)状态空间形式　10.2],
  [ #h(1.6em)传递函数形式　10.2],
  idx-see([积分器链], [概念，积分器链]),
))

#idx-group("L", (
  [文献综述　7],
  idx-see([Luenberger 观测器], [观测器]),
))

#idx-group("M", (
  idx-see([MATLAB], [实现，MATLAB/Simulink]),
  idx-main([测量噪声], [9.3]),
  [建模],
  idx-sub([扰动模型], []),
  [ #h(1.6em)默认扰动模型　5.1],
  [ #h(1.6em)非恒定扰动　6.1],
  [ #h(1.6em)总扰动　3.1, 5.1],
  idx-sub([对象模型], [5.1]),
  [ #h(1.6em)临界增益参数　5.1],
  [ #h(1.6em)参数不确定性　5.4],
  [ #h(1.6em)对象阶次　5.1],
  [ #h(1.6em)结构不确定性　5.4],
  [ #h(1.6em)利用额外对象模型信息　6.1],
))

#idx-group("N", (
  idx-see([噪声], [测量噪声]),
  [非线性 ADRC　6.3],
  [ #h(0.9em)控制器　6.3],
  [ #h(0.9em)观测器　6.3],
  [ #h(0.9em)跟踪微分器　6.3],
))

#idx-group("O", (
  idx-main([观测器], [3.1, 4.1]),
))

#idx-group("P", (
  idx-see([极点配置], [整定，极点配置]),
  idx-main([预滤波器], [4.2, 6.4]),
))

#idx-group("S", (
  idx-see([Simulink], [实现，MATLAB/Simulink]),
  idx-see([源代码], [实现，源代码]),
))

#idx-group("T", (
  idx-main([轨迹生成器], [6.2]),
  [整定],
  [ #h(0.9em)带宽参数化　3.2],
  [ #h(0.9em)性能分析　5.3],
  [ #h(0.9em)离散与连续时间整定比较　8.1],
  idx-sub([控制器], []),
  [ #h(1.6em)连续时间域　3.2],
  [ #h(1.6em)离散时间域　8.1],
  [ #h(1.6em)调节时间　3.2],
  [ #h(0.9em)半增益整定　9.3],
  idx-sub([观测器], []),
  [ #h(1.6em)连续时间域　3.2],
  [ #h(1.6em)离散时间域　8.1],
  [ #h(0.9em)六重分析　5.3],
  [ #h(0.9em)极点配置　3.2],
))

#idx-group("V", (
  idx-main([虚拟对象], [4.1]),
))

#idx-group("W", (
  idx-see([抗积分饱和保护], [控制器输出限幅，幅值限制]),
))
]
