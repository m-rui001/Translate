// =====================================================================
// 图 4.24 —— 手性环丙烷产物的不对称合成路线
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_24.png（761×251 px）
//
// 有机骨架全部用社区专业化学库 typed-smiles（SMILES → 骨架式）绘制，
// 手性中心用 [C@H]/[C@@H] 编码（1,2-反式取代环丙烷：虚线楔键 / 实线楔键），
// 其余加号、反应箭头、条件文字、收率与底部 CP 说明用 CeTZ 按原图坐标摆放。
//
// 各 SMILES 对应分子：
//   反应物 1：手性助剂 CP 的丙烯酸酯 CP-CH2-O-C(=O)-CH=CH2
//             SMILES: {CP}COC(=O)C=C（{CP} 为自定义原子标签）
//   反应物 2：α-溴代酮 R-C(=O)-CH2-Br
//             SMILES: {R}C(=O)CBr（{R} 为自定义基团标签）
//   产  物 ：反式-2,3-二取代环丙烷
//             CP-CH2-O-C(=O)-[环丙烷]-C(=O)-R
//             SMILES: {CP}COC(=O)[C@@H]1C[C@H]1C(=O){R}
//             （两个手性碳一虚一实楔键，互为反式）
//   底部 CP：3,4,5-三(十八烷氧基)苯基（波浪键为连接点）
//             SMILES: { }!sc1cc({C_(18)H_(37)>O})c({C_(18)H_(37)>O})c({OC_(18)H_(37)})c1
//             （!s 为波浪键，{ } 为空标签作为连接端点；>O 指定经 O 原子连接）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：按原图 761:251 比例，宽 18 cm
#let W = 18
#let u = W / 761
#set page(width: W * 1cm, height: 251 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#101010")
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, fill: c-ink, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 缩放后的分子：bond = 键长（cm），(x, y) 为分子中心（原图像素坐标）
#let molecule(smi, x, y, bond: 0.33, fs: 10pt, rot: 0deg, mir: none) = {
  draw.group({
    draw.scale(bond, origin: P(x, y))
    smiles-cetz(
      smi, origin: P(x, y), color: false, font-size: fs,
      rotation: rot, mirror: mir,
    )
  })
}

#context canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(761, 251), fill: white, stroke: none)

  // ===================================================================
  // 1. 左侧反应物一：CP-CH2-O-C(=O)-CH=CH2（手性助剂丙烯酸酯）
  //    原图：CP 在左、C=O 朝下、乙烯基向右上；垂直镜像得到该朝向
  // ===================================================================
  molecule("{CP}COC(=O)C=C", 64, 64, bond: 0.45, fs: 10.5pt, mir: "vertical")

  // 加号
  draw.content(P(171, 64), text(size: 13pt, weight: "bold")[+], anchor: "center")

  // ===================================================================
  // 2. 左侧反应物二：R-C(=O)-CH2Br（α-溴代酮）
  //    原图：R 在左下、C=O 朝上、CH2Br 向右
  // ===================================================================
  molecule("{R}C(=O)CBr", 246, 67, bond: 0.45, fs: 10.5pt)

  // ===================================================================
  // 3. 反应箭头与条件（上方：碱/催化剂；下方：溶剂/时间）
  // ===================================================================
  draw.line(P(336, 62), P(546, 62), stroke: 1.6pt)
  draw.line(P(546, 62), P(534, 56), stroke: 1.6pt)
  draw.line(P(546, 62), P(534, 68), stroke: 1.6pt)
  // 箭头上方条件
  draw.content(P(441, 20), text(size: 12pt, weight: "bold")[1,4-diazabicyclo octane], anchor: "center")
  draw.content(P(441, 44), text(size: 12pt, weight: "bold")[Cs#sub[2]CO#sub[3]], anchor: "center")
  // 箭头下方条件
  draw.content(P(441, 91), text(size: 12pt, weight: "bold")[cyclohexane/MeCN], anchor: "center")
  draw.content(P(441, 116), text(size: 12pt, weight: "bold")[24 h, reflux], anchor: "center")

  // ===================================================================
  // 4. 右侧产物：反式-2,3-二取代环丙烷（虚线楔键 / 实线楔键）
  //    rot: 100deg 使环丙烷顶点朝上、酯基经虚线楔键在左下、
  //    酮羰基经实线楔键在右下，与原图一致
  // ===================================================================
  molecule(
    "{CP}COC(=O)[C@@H]1C[C@H]1C(=O){R}",
    650, 63, bond: 0.46, fs: 10.5pt, rot: 100deg,
  )

  // 产率标注
  draw.content(P(654, 131), text(size: 11.5pt, weight: "bold")[Y = >90%], anchor: "center")

  // ===================================================================
  // 5. 底部：CP 基团（3,4,5-三(十八烷氧基)苯基，波浪键为连接点）
  //    rot: -120deg 使波浪键指向右下、三个烷氧基位于上方与左侧
  // ===================================================================
  draw.content(P(334, 205), text(size: 11pt, weight: "bold")[CP:], anchor: "west")
  molecule(
    "{ }!sc1cc({C_(18)H_(37)>O})c({C_(18)H_(37)>O})c({OC_(18)H_(37)})c1",
    481, 187, bond: 0.6, fs: 9pt, rot: -120deg,
  )
})
