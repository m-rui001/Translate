#import "../template.typ": *
// ============================================================
//  第 9 章　突触结构
// ============================================================

== 第 9 章　突触结构

突触是使神经系统中神经元之间能够通信的关键结构。突触主要有两种类型：电突触通过物理连接允许离子直接流动；化学突触则利用神经递质跨越突触间隙传递信号。这些机制确保了高效而多样的神经元信号传递，支持神经系统的各项重要功能。

=== 突触

在突触处，突触前细胞的末梢与突触后神经元的细胞膜紧密接触。

#figimg("9.1", [突触接触的形成。突触前末梢与突触后细胞形成突触接触（绿色），通过释放神经递质实现神经元间的通信。], "figures/FoN_OER_1-8_Presynaptic-Terminal.svg")

=== 突触类型

突触有两种类型：电突触和化学突触。

==== 电突触

#keypoint[在发育中的神经系统里，电突触的数量多于化学突触。]

电突触是神经元之间的物理连接。称为连接子的细胞膜蛋白在神经元之间形成间隙连接。间隙连接形成孔道，允许离子在神经元之间流动，因此当动作电位在突触前神经元中传播时，内流的钠可以直接进入突触后神经元并使细胞去极化。突触后细胞的反应几乎是即刻发生的，突触前与突触后神经元之间的信号传递几乎没有延迟。电突触在神经系统发育中发挥重要作用，但在发育成熟的神经系统中也存在，只是数量远少于化学突触。

#animblock("9.1", [连接子蛋白连接相邻细胞膜之间的间隙，形成开放的间隙连接通道。这种结构连接使钠离子能够直接从突触前神经元进入突触后神经元，确保信号即时传递。], "https://openbooks.lib.msu.edu/app/uploads/sites/6/2026/05/FoN_OER_8-1_IonFlowElectricalSynapse.mp4")

由于间隙连接允许离子无障碍地扩散，信号可以通过电突触双向流动。电化学梯度决定离子流动的方向。

#animblock("9.2", [由于间隙连接通道从两侧看结构相同，它们没有固定方向。钠离子可以沿任一方向通过孔道，净移动完全取决于当时的电化学梯度。], "https://openbooks.lib.msu.edu/app/uploads/sites/6/2026/05/FoN_OER_8-2_ElectricalSynapseBidirectional.mp4")

此外，ATP 或第二信使等小分子也可以通过间隙连接。这些信号分子在细胞机制中发挥重要作用，我们将在后面的章节中看到。

#animblock("9.3", [电突触中的小分子转移。间隙连接允许 ATP 和第二信使等小信号分子通过，除电耦合外还能使相连神经元之间实现代谢和生化耦合。], "https://openbooks.lib.msu.edu/app/uploads/sites/6/2026/05/FoN_OER_8-3_ElectricalSynapseSmallMolecules.mp4")

==== 化学突触

#keypoint[在发育成熟的神经系统里，化学突触的数量多于电突触。]

化学突触是发育成熟神经系统中的主要突触类型，突触前与突触后神经元之间不形成物理连接。相反，突触前末梢与突触后膜之间存在一个称为突触间隙的间隙。

#figcetz("9.2", [化学突触的神经元之间没有直接物理接触。神经递质储存在突触前末梢的突触小泡中，释放后扩散通过突触间隙，与嵌入突触后膜的受体结合。], canvas({
  import draw: *
  // 突触前末梢（上方）与突触后神经元（下方）
  rect((1.10, 3.00), (5.10, 6.00), radius: 0.28, fill: rgb("#eef5f8"), stroke: 1.1pt + c-main)
  rect((1.10, 0.30), (5.10, 2.05), radius: 0.22, fill: c-soft2, stroke: 0.9pt + c-line)
  // 动作电位到达末梢的示意箭头
  content((3.10, 7.55), text(size: 8.6pt, weight: "bold", fill: c-main-d)[动作电位传入], anchor: "center")
  line((3.10, 7.25), (3.10, 6.10), stroke: 1.3pt + c-main, mark: (end: ">", fill: c-main, scale: 0.55))
  content((3.10, 5.62), text(size: 9.0pt, weight: "bold", fill: c-main-d)[突触前末梢], anchor: "center")
  content((3.10, 1.15), text(size: 9.0pt, weight: "bold", fill: c-main-d)[突触后神经元], anchor: "center")
  // 突触前膜与突触后膜
  line((1.35, 3.00), (4.85, 3.00), stroke: 2.2pt + c-main)
  line((1.25, 2.05), (4.95, 2.05), stroke: 2.2pt + c-accent)
  // 突触小泡：内含神经递质分子；下方两枚已停靠在活性区
  let ves = ((2.00, 4.98), (2.98, 5.02), (3.98, 4.92), (2.26, 4.18), (3.38, 4.22), (4.36, 4.12), (2.05, 3.33), (3.40, 3.33))
  for (x, y) in ves {
    circle((x, y), radius: 0.27, fill: rgb("#eaf6f4"), stroke: 1.0pt + c-accent)
    for (dx, dy) in ((-0.08, 0.07), (0.09, 0.06), (-0.05, -0.09), (0.10, -0.07)) {
      circle((x + dx, y + dy), radius: 0.048, fill: c-accent, stroke: none)
    }
  }
  // 释放到突触间隙中的神经递质
  for (x, y) in ((1.80, 2.78), (2.32, 2.64), (2.86, 2.76), (3.30, 2.58), (3.78, 2.72), (4.22, 2.58), (4.62, 2.74), (3.60, 2.44)) {
    circle((x, y), radius: 0.070, fill: c-accent, stroke: none)
  }
  // 突触后膜上的受体；两个受体已与神经递质结合
  for rx in (1.80, 2.50, 3.20, 3.90, 4.55) {
    rect((rx - 0.13, 1.84), (rx + 0.13, 2.26), radius: 0.06, fill: rgb("#c68045"), stroke: 0.5pt + rgb("#8a4f12"))
  }
  for (x, y) in ((1.80, 2.38), (3.20, 2.38)) {
    circle((x, y), radius: 0.075, fill: c-accent, stroke: none)
  }
  // 图例：神经递质
  circle((6.30, 7.15), radius: 0.075, fill: c-accent, stroke: none)
  content((6.50, 7.15), text(size: 8.6pt, fill: c-main-d)[神经递质], anchor: "west")
  // 右侧中文标注与指示线
  let lab = (size: 8.6pt, weight: "bold", fill: c-main-d)
  content((6.30, 6.25), text(..lab)[突触小泡], anchor: "west")
  line((6.15, 6.12), (4.30, 5.20), stroke: 0.6pt + luma(125), mark: (end: ">", fill: luma(115), scale: 0.45))
  content((6.30, 5.12), text(..lab)[突触前膜], anchor: "west")
  line((6.15, 5.05), (4.88, 3.18), stroke: 0.6pt + luma(125), mark: (end: ">", fill: luma(115), scale: 0.45))
  content((6.30, 3.95), text(..lab)[突触间隙], anchor: "west")
  line((6.15, 3.88), (4.78, 2.70), stroke: 0.6pt + luma(125), mark: (end: ">", fill: luma(115), scale: 0.45))
  content((6.30, 2.75), text(..lab)[突触后膜], anchor: "west")
  line((6.15, 2.68), (5.05, 2.18), stroke: 0.6pt + luma(125), mark: (end: ">", fill: luma(115), scale: 0.45))
  content((6.30, 1.55), text(..lab)[受体], anchor: "west")
  line((6.15, 1.62), (4.72, 2.00), stroke: 0.6pt + luma(125), mark: (end: ">", fill: luma(115), scale: 0.45))
}))

在化学突触处，动作电位到达突触前末梢引起的去极化促使神经递质释放，神经递质作用于突触后神经元细胞膜上的特化受体。化学突触的结构和功能使其比电突触慢，并且只能单向传递信号。

#animblock("9.4", [在化学突触处，到达突触前末梢的动作电位触发突触小泡与膜融合，将神经递质释放到突触间隙。神经递质扩散通过间隙，与突触后膜上的受体结合。], "https://openbooks.lib.msu.edu/app/uploads/sites/6/2026/05/FoN_OER_8-4_ChemicalSynapseNeurotransmitterRelease.mp4")

=== 突触位置

讨论突触传递时，我们主要关注轴树突触，即突触前末梢与突触后细胞的树突形成突触。但突触也可以位于末梢与突触后细胞胞体之间，称为轴体突触；甚至可以位于末梢与突触后细胞轴突之间，称为轴轴突触。

#figimg("9.3", [突触按其突触后靶点位置分类。A）轴树突触接触树突，是最常见的构型。B）轴体突触接触胞体。C）轴轴突触接触轴突，可直接调节动作电位的传播。], "figures/FoN_OER_8-3_Chemical-Synapse-Types.svg")

=== 小结

电突触和化学突触在神经通信中都发挥重要作用。电突触提供快速、双向的信号传递，在发育和某些成年过程中很重要。化学突触较慢且单向，允许更复杂的信号调节与整合，是发育成熟神经系统中的主要通信方式。

#takeaway-box[
  #glist(
    [电突触通过连接子形成的间隙连接，使离子直接在神经元之间流动，实现快速、双向的通信。],
    [化学突触依靠神经递质跨越突触间隙，实现较慢的单向信号传递。],
    [电突触中的间隙连接还允许 ATP 和第二信使等小分子通过，有助于细胞间通信。],
    [化学突触根据突触后连接部位的不同，有多种形式，如轴树突触、轴体突触和轴轴突触。],
    [与电突触相比，化学突触较慢的信号传递允许更大程度的调节和复杂性。],
  )
]

#terms-box(
  "轴轴突触", "轴树突触", "轴体突触", "化学突触", "连接子", "电突触", "间隙连接", "突触间隙",
)

#quiz-box(prompt: [多次尝试测验可获得不同题目！])[
  #text(size: 9.2pt)[本章自测题在原书在线版本中以互动测验形式提供，可在网页版中作答。]
]

#video-block("第 9 章——突触结构", "https://www.youtube.com/embed/UjeF3YVYGds?list=PL003npd2UuCCEZiz8hC2usBKV-4dS2eaE")
