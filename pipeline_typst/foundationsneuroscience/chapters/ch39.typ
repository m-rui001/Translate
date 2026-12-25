#import "../template.typ": *
// ============================================================
//  第 39 章　下丘脑-垂体-肾上腺轴
// ============================================================

== 第 39 章　下丘脑-垂体-肾上腺轴

当面对应激源时，脑激活下丘脑-垂体-肾上腺（HPA）轴，启动激素反应。

=== 下丘脑

下丘脑位于丘脑下方，整合来自中枢神经系统许多区域的信息，在维持机体稳态中发挥关键作用。下丘脑调节体温、饥饿、口渴、血容量和血压、睡眠与觉醒、生殖功能以及应激和恐惧反应。

#figimg("39.1", [下丘脑在正中矢状切面中显示为蓝色，位于显示为橙色的丘脑下方。], "figures/HypothalamusSagittal-1024x462.svg")

可使用 #link("https://www.brainfacts.org/3d-brain#intro=false&focus=Brain-limbic_system-hypothalamus")[BrainFacts.org 3D 脑模型] 查看下丘脑。

=== 垂体

下丘脑通过垂体释放激素来调控机体对应激的反应。垂体位于下丘脑下方。垂体分为两叶：腺垂体（前叶）和神经垂体（后叶）。这两个区域负责释放不同的激素，并受下丘脑以不同方式调控。

#figimg("39.2", [垂体在正中矢状切面中显示为绿色，位于显示为蓝色的下丘脑正下方。], "figures/HypothalamusPituitary-1024x462.svg")

可使用 #link("https://www.brainfacts.org/3d-brain#intro=true&focus=Brain-pituitary_gland")[BrainFacts.org 3D 脑模型] 查看垂体。

=== 激素释放

应激反应依赖腺垂体的功能。下丘脑含有两类向垂体分泌激素的神经元：小细胞神经分泌细胞和大细胞神经分泌细胞。小细胞比大细胞神经元更小（拉丁语 parvus 意为“小”）。在 HPA 轴中，小细胞神经分泌细胞将一种称为促肾上腺皮质激素释放激素（CRH）的激素释放到下丘脑与垂体之间的特化毛细血管系统——垂体门脉循环中。当 CRH 到达腺垂体时，它促使垂体内分泌细胞将促肾上腺皮质激素（ACTH）释放入体循环。

#figimg("39.3", [应激时，下丘脑小细胞神经分泌神经元将促肾上腺皮质激素释放激素（CRH）释放入垂体门脉循环，促使腺垂体中的激素释放内分泌细胞释放促肾上腺皮质激素（ACTH）。], "figures/CRHAndACTHRelease-1024x626.svg")

ACTH 经循环系统运输，可作用于肾上腺皮质——位于肾上方的腺体。肾上腺皮质将糖皮质激素皮质醇释放入血流。皮质醇遍布全身，具有多种效应，使机体为逃离或对抗应激源做好准备。它促进肝内的糖异生，确保葡萄糖的稳定供应，尤其是对脑。在肌肉和脂肪组织中，皮质醇抑制葡萄糖摄取，同时促进蛋白质和脂肪分解以提供替代能源。它还通过抑制炎症和降低免疫活性来调节免疫系统。皮质醇长期升高（如长期应激时）可导致肌肉消耗、脂肪重新分布、胰岛素抵抗、高血压和免疫抑制，增加患病易感性。

#figimg("39.4", [位于肾上方的肾上腺在腺垂体释放 ACTH 后，将皮质醇释放入血流。], "figures/HPAAxis-1024x562.svg")

=== 激素作用

皮质醇是一种类固醇激素；类固醇激素由胆固醇合成，具有脂溶性，因此能够穿过磷脂双分子层。糖皮质激素受体位于全身多种细胞类型的细胞质中。皮质醇结合后，受体发生二聚化，二聚体移动到细胞核，在那里改变 DNA 转录。

#animblock("39.1", [皮质醇能够穿过磷脂双分子层并与糖皮质激素受体结合。受体二聚化、移动到细胞核并与 DNA 相互作用，改变某些基因的转录。], "https://openbooks.lib.msu.edu/app/uploads/sites/6/2020/10/CortisolAction.mp4")

=== 负反馈

一旦应激反应启动、皮质醇进入循环，皮质醇本身就能作用于下丘脑和垂体，抑制 CRH 和 ACTH 的产生。这称为负反馈环路：活跃的激素（皮质醇）能够关闭自身的产生。负反馈之所以可能，是因为下丘脑和垂体中的神经元表达可被皮质醇激活的糖皮质激素受体。

#figcetz("39.5", [肾上腺皮质释放的皮质醇通过负反馈环路抑制下丘脑和垂体分别合成与释放 CRH 和 ACTH。], canvas({
  import draw: *
  let red = rgb("#b33a2b")
  // 左侧：人体轮廓示意，标出脑与肾上腺的位置
  circle((1.70, 6.95), radius: 0.52, fill: luma(250), stroke: 1.0pt + luma(80))
  rect((1.40, 6.98), (2.02, 7.36), radius: 0.18, fill: rgb("#9ec5e8"), stroke: none)
  rect((0.98, 2.55), (2.42, 6.10), radius: 0.85, fill: luma(249), stroke: 1.0pt + luma(80))
  line((1.00, 5.55), (0.52, 4.15), stroke: 1.0pt + luma(80))
  line((2.40, 5.55), (2.88, 4.15), stroke: 1.0pt + luma(80))
  line((1.35, 2.55), (1.28, 0.95), stroke: 1.0pt + luma(80))
  line((2.05, 2.55), (2.12, 0.95), stroke: 1.0pt + luma(80))
  // 双侧肾脏（浅棕色）与位于肾上方的肾上腺（橙色）
  rect((1.32, 3.30), (1.68, 3.90), radius: 0.16, fill: rgb("#d9b6a1"), stroke: 0.5pt + luma(120))
  rect((1.76, 3.30), (2.12, 3.90), radius: 0.16, fill: rgb("#d9b6a1"), stroke: 0.5pt + luma(120))
  rect((1.32, 3.92), (1.68, 4.12), radius: 0.08, fill: rgb("#e08a2e"), stroke: none)
  rect((1.76, 3.92), (2.12, 4.12), radius: 0.08, fill: rgb("#e08a2e"), stroke: none)
  content((3.02, 7.25), text(size: 8.4pt, weight: "bold", fill: c-main-d)[脑], anchor: "center")
  line((2.84, 7.22), (2.08, 7.15), stroke: 0.6pt + luma(125), mark: (end: ">", fill: luma(115), scale: 0.45))
  content((3.18, 4.44), text(size: 8.2pt, weight: "bold", fill: c-main-d)[肾上腺], anchor: "center")
  line((2.72, 4.32), (2.18, 4.10), stroke: 0.6pt + luma(125), mark: (end: ">", fill: luma(115), scale: 0.45))
  // 右侧：HPA 轴流程与皮质醇负反馈（红色）
  rect((4.05, 0.55), (14.55, 7.95), radius: 0.22, fill: rgb("#fbfcfd"), stroke: 0.9pt + luma(165))
  content((9.30, 7.55), text(size: 9.0pt, weight: "bold", fill: c-main-d)[下丘脑—垂体—肾上腺（HPA）轴], anchor: "center")
  rect((5.45, 5.65), (8.55, 6.70), radius: 0.16, fill: rgb("#dbe9f5"), stroke: 1.0pt + c-main)
  content((7.00, 6.32), text(size: 10.0pt, weight: "bold", fill: c-main-d)[下丘脑], anchor: "center")
  content((7.00, 5.96), text(size: 7.8pt, fill: luma(75))[室旁核], anchor: "center")
  rect((5.45, 3.72), (8.55, 4.70), radius: 0.16, fill: c-accent-l, stroke: 1.0pt + c-accent)
  content((7.00, 4.31), text(size: 10.0pt, weight: "bold", fill: c-main-d)[腺垂体], anchor: "center")
  content((7.00, 3.95), text(size: 7.8pt, fill: luma(75))[分泌 ACTH], anchor: "center")
  rect((5.45, 1.62), (8.55, 2.62), radius: 0.16, fill: c-amber-l, stroke: 1.0pt + c-amber)
  content((7.00, 2.28), text(size: 10.0pt, weight: "bold", fill: c-main-d)[肾上腺皮质], anchor: "center")
  content((7.00, 1.93), text(size: 7.8pt, fill: luma(75))[释放皮质醇], anchor: "center")
  rect((10.35, 1.62), (13.55, 2.62), radius: 0.16, fill: rgb("#fbe9e7"), stroke: 1.0pt + red)
  content((11.95, 2.28), text(size: 10.0pt, weight: "bold", fill: c-main-d)[皮质醇], anchor: "center")
  content((11.95, 1.92), text(size: 7.6pt, fill: luma(75))[进入血液循环], anchor: "center")
  // 正向通路：下丘脑释放 CRH，腺垂体释放 ACTH，肾上腺皮质释放皮质醇
  line((7.00, 5.65), (7.00, 4.76), stroke: 1.4pt + c-main, mark: (end: ">", fill: c-main, scale: 0.6))
  content((7.20, 5.20), text(size: 8.2pt, weight: "bold", fill: c-main-d)[CRH], anchor: "west")
  content((8.04, 5.20), text(size: 7.4pt, fill: luma(75))[促肾上腺皮质激素释放激素], anchor: "west")
  line((7.00, 3.72), (7.00, 2.68), stroke: 1.4pt + c-main, mark: (end: ">", fill: c-main, scale: 0.6))
  content((7.20, 3.18), text(size: 8.2pt, weight: "bold", fill: c-main-d)[ACTH], anchor: "west")
  content((8.14, 3.18), text(size: 7.4pt, fill: luma(75))[促肾上腺皮质激素], anchor: "west")
  line((8.55, 2.12), (10.28, 2.12), stroke: 1.4pt + c-amber, mark: (end: ">", fill: c-amber, scale: 0.6))
  content((9.42, 2.38), text(size: 7.4pt, fill: luma(75))[释放入血], anchor: "center")
  // 负反馈环路：皮质醇抑制下丘脑 CRH 与腺垂体 ACTH 的合成和释放
  line((12.00, 2.62), (12.00, 6.15), (8.57, 6.15), stroke: 1.3pt + red, mark: (end: ">", fill: red, scale: 0.6))
  line((12.00, 4.15), (8.57, 4.15), stroke: 1.3pt + red, mark: (end: ">", fill: red, scale: 0.6))
  circle((9.15, 6.15), radius: 0.16, fill: white, stroke: 1.0pt + red)
  content((9.15, 6.15), text(size: 10.0pt, weight: "bold", fill: red)[−], anchor: "center")
  circle((9.15, 4.15), radius: 0.16, fill: white, stroke: 1.0pt + red)
  content((9.15, 4.15), text(size: 10.0pt, weight: "bold", fill: red)[−], anchor: "center")
  content((12.22, 4.95), text(size: 8.6pt, weight: "bold", fill: red)[皮质醇负反馈], anchor: "west")
}))

=== 慢性应激

虽然这种皮质醇应激反应在某些情境下（如危险时刻）尤为重要，但慢性应激是一种不健康的状态，可使人们面临心脏病和其他疾病的风险。长期暴露于皮质醇可引起参与 HPA 轴控制的皮层区域发生结构和功能改变，如细胞死亡或树突分支的改变。

#takeaway-box[
  #glist(
    [下丘脑通过控制腺垂体的激素释放直接控制应激反应。],
    [下丘脑释放促肾上腺皮质激素释放激素（CRH）。],
    [腺垂体释放促肾上腺皮质激素（ACTH）。],
    [肾上腺皮质释放皮质醇。],
    [皮质醇与受体结合并改变 DNA 转录。],
    [皮质醇可通过负反馈环路关闭自身的产生。],
  )
]

#video-block("第 39 章——HPA 轴", "https://www.youtube.com/embed/zWWjHsiiZdk?list=PL003npd2UuCCgYjhhGVUlRAwhqWpQucTj")
